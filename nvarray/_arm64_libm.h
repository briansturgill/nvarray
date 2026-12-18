#pragma once

#if defined(_M_X64) || defined(__x86_64__)
#include "_x64_libm_simd.h"
#define NVARRAY_ARM64_LIBM_TARGET NVARRAY_X64_LIBM_TARGET
#else
#include <arm_neon.h>
#define NVARRAY_ARM64_LIBM_TARGET
#endif
#ifdef _MSC_VER
#ifndef _M_X64
#include <arm64intr.h>
#endif
#include <intrin.h>
#define NVARRAY_ARM64_LIBM_NOINLINE __declspec(noinline)
#else
#define NVARRAY_ARM64_LIBM_NOINLINE __attribute__((noinline))
#endif
#include <cmath>
#include <cstdint>

#include "_arm64_libm_data.h"

// Adapted from the AdvSIMD logarithm, exponential, hyperbolic, and pow kernels in Arm Optimized Routines v26.07.
// https://github.com/ARM-software/optimized-routines/tree/4be260a5117480382690c6d8c300bc784e927d76/math/aarch64/advsimd
// Copyright (c) 2019-2026, Arm Limited. SPDX-License-Identifier: MIT
// See LICENSE for the permission notice.

namespace nvarray_arm64_libm {
#if defined(_M_X64) || defined(__x86_64__)
using namespace nvarray_x64_libm_simd;
#else
NVARRAY_ARM64_LIBM_TARGET static inline bool default_mode() {
#ifdef _MSC_VER
    const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
#else
    uint64_t fpcr;
    __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
#endif
    return !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                     UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)));
}
#endif

NVARRAY_ARM64_LIBM_TARGET static inline bool any(uint64x2_t mask) {
#if defined(_M_X64) || defined(__x86_64__)
    return !_mm_testz_si128(mask, mask);
#else
    return (vgetq_lane_u64(mask, 0) | vgetq_lane_u64(mask, 1)) != 0;
#endif
}

NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t magnitude(float64x2_t x) {
    return vandq_u64(vreinterpretq_u64_f64(x), vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
}

// Use 256 scale values and reduce the residual in two steps.
template <bool compensated>
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t exp_pair(float64x2_t x, float64x2_t tail) {
    const float64x2_t shift = vdupq_n_f64(0x1.8p52);
    const float64x2_t rounded = vfmaq_n_f64(shift, x, 0x1.71547652b82fep8);
    const uint64x2_t encoded = vreinterpretq_u64_f64(rounded);
    const float64x2_t n = vsubq_f64(rounded, shift);
    float64x2_t r = vfmsq_n_f64(x, n, 0x1.62e42fefc0000p-9);
    r = vfmsq_n_f64(r, n, -0x1.c610ca86c3899p-45);
    if (compensated) r = vaddq_f64(r, tail);

    uint64x2_t scale_bits = vdupq_n_u64(exp_scale[vgetq_lane_u64(encoded, 0) & 255]);
    scale_bits = vsetq_lane_u64(exp_scale[vgetq_lane_u64(encoded, 1) & 255], scale_bits, 1);
    const float64x2_t scale = vreinterpretq_f64_u64(vaddq_u64(scale_bits, vshlq_n_u64(encoded, 44)));
    const float64x2_t r2 = vmulq_f64(r, r);
    float64x2_t poly = vfmaq_n_f64(vdupq_n_f64(0x1.5555571d6ef9p-3), r, 0x1.5555576a5adcep-5);
    poly = vfmaq_f64(vdupq_n_f64(0x1.fffffffffffd4p-2), r, poly);
    return vfmaq_f64(scale, scale, vfmaq_f64(r, r2, poly));
}

// Decompose x into 2^k*z and approximate log(z/c) near a table center c.
template <int op = 0>
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t log_pair(float64x2_t x) {
    const uint64x2_t bits = vreinterpretq_u64_f64(x);
    const uint64x2_t offset = vsubq_u64(bits, vdupq_n_u64(UINT64_C(0x3fe6900900000000)));
    const int64x2_t exponent = vshrq_n_s64(vreinterpretq_s64_u64(offset), 52);
    const uint64x2_t scaled = vsubq_u64(bits, vandq_u64(offset, vdupq_n_u64(UINT64_C(0xfff0000000000000))));
    const float64x2_t z = vreinterpretq_f64_u64(scaled);
    const auto &centers = op == 1 ? log10_centers : op == 2 ? log2_centers : log_centers;
    const float64x2_t e0 = vld1q_f64(centers[(vgetq_lane_u64(offset, 0) >> 45) & 127]);
    const float64x2_t e1 = vld1q_f64(centers[(vgetq_lane_u64(offset, 1) >> 45) & 127]);
    const float64x2_t r = vfmaq_f64(vdupq_n_f64(-1.0), z, vuzp1q_f64(e0, e1));
    const float64x2_t r2 = vmulq_f64(r, r);
    if (op == 1) {
        const float64x2_t k = vcvtq_f64_s64(exponent);
        const float64x2_t t = vfmaq_n_f64(vuzp2q_f64(e0, e1), r, 0x1.bcb7b1526e50ep-2);
        const float64x2_t hi = vfmaq_n_f64(t, k, 0x1.34413509f79ffp-2);
        const float64x2_t p = vfmaq_n_f64(vdupq_n_f64(-0x1.bcb7b1526e506p-3), r, 0x1.287a7636be1d1p-3);
        float64x2_t q = vfmaq_n_f64(vdupq_n_f64(-0x1.bcb7b158af938p-4), r, 0x1.63c78734e6d07p-4);
        q = vfmaq_n_f64(q, r2, -0x1.287461742fee4p-4);
        // Preserve UCRT's inexact flag for exact powers of two.
        return vfmaq_n_f64(vfmaq_f64(hi, r2, vfmaq_f64(p, r2, q)), k, -0x1.9dc1da994fd21p-59);
    }
    if (op == 2) {
        const float64x2_t k = vcvtq_f64_s64(exponent);
        const float64x2_t hi = vfmaq_n_f64(vaddq_f64(vuzp2q_f64(e0, e1), k), r, 0x1.71547652b82fep+0);
        const float64x2_t p = vfmaq_n_f64(vdupq_n_f64(-0x1.71547652b83p-1), r, 0x1.ec709dc340953p-2);
        float64x2_t q = vfmaq_n_f64(vdupq_n_f64(-0x1.71547651c8f35p-2), r, 0x1.2777ebe12dda5p-2);
        q = vfmaq_n_f64(q, r2, -0x1.ec738d616fe26p-3);
        // The correction leaves integer powers unchanged and raises UCRT's inexact flag.
        return vfmaq_n_f64(vfmaq_f64(hi, r2, vfmaq_f64(p, r2, q)), k, 0x1p-56);
    }
    const float64x2_t hi = vfmaq_n_f64(vaddq_f64(vuzp2q_f64(e0, e1), r),
                                      vcvtq_f64_s64(exponent), 0x1.62e42fefa39efp-1);
    const float64x2_t p = vfmaq_n_f64(vdupq_n_f64(-0x1.ffffffffffff7p-2), r, 0x1.55555555170d4p-2);
    float64x2_t q = vfmaq_n_f64(vdupq_n_f64(-0x1.0000000399c27p-2), r, 0x1.999b2e90e94cap-3);
    q = vfmaq_n_f64(q, r2, -0x1.554e550bd501ep-3);
    const float64x2_t rounded = vfmaq_f64(hi, r2, vfmaq_f64(p, r2, q));
    // Include the low part of ln(2), in particular for exact powers of two.
    return vfmaq_n_f64(rounded, vcvtq_f64_s64(exponent), 0x1.abc9e3b39803fp-56);
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t log1p_pair(float64x2_t x) {
    const float64x2_t one = vdupq_n_f64(1.0);
    const float64x2_t sum = vaddq_f64(one, x);
    // Recover the part of x rounded away by 1 + x.
    const float64x2_t error = vsubq_f64(x, vsubq_f64(sum, one));
    return vaddq_f64(log_pair(sum), vdivq_f64(error, sum));
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t expm1_pair(float64x2_t x) {
    const float64x2_t n = vrndaq_f64(vmulq_n_f64(x, 0x1.71547652b82fep+0));
    const float64x2_t hi = vfmsq_n_f64(x, n, 0x1.62e42fefa39efp-1);
    const float64x2_t r = vfmsq_n_f64(hi, n, 0x1.abc9e3b39803fp-56);
    const float64x2_t r2 = vmulq_f64(r, r);
    const float64x2_t r4 = vmulq_f64(r2, r2);
    const float64x2_t p01 = vfmaq_n_f64(vdupq_n_f64(0.5), r, 0x1.5555555555559p-3);
    const float64x2_t p23 = vfmaq_n_f64(vdupq_n_f64(0x1.555555555554bp-5), r, 0x1.111111110f663p-7);
    const float64x2_t p45 = vfmaq_n_f64(vdupq_n_f64(0x1.6c16c16c1b5f3p-10), r, 0x1.a01a01affa35dp-13);
    const float64x2_t p67 = vfmaq_n_f64(vdupq_n_f64(0x1.a01a018b4ecbbp-16), r, 0x1.71ddf82db5bb4p-19);
    const float64x2_t p89 = vfmaq_n_f64(vdupq_n_f64(0x1.27e517fc0d54bp-22), r, 0x1.af5eedae67435p-26);
    const float64x2_t p810 = vfmaq_n_f64(p89, r2, 0x1.1f143d060a28ap-29);
    const float64x2_t p03 = vfmaq_f64(p01, r2, p23);
    const float64x2_t p47 = vfmaq_f64(p45, r2, p67);
    const float64x2_t p = vfmaq_f64(p03, r4, vfmaq_f64(p47, r4, p810));
    const uint64x2_t exponent = vreinterpretq_u64_s64(vcvtq_s64_f64(n));
    const float64x2_t scale = vreinterpretq_f64_u64(vaddq_u64(
        vshlq_n_u64(exponent, 52), vdupq_n_u64(UINT64_C(0x3ff0000000000000))));
    return vfmaq_f64(vsubq_f64(scale, vdupq_n_f64(1.0)), scale, vfmaq_f64(r, r2, p));
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t sinh_pair(float64x2_t x) {
    // Let t = expm1(abs(x)); this form avoids cancellation near zero.
    const float64x2_t t = expm1_pair(vabsq_f64(x));
    const float64x2_t signed_half = vbslq_f64(vdupq_n_u64(UINT64_C(0x8000000000000000)),
                                             x, vdupq_n_f64(0.5));
    return vmulq_f64(signed_half, vaddq_f64(t, vdivq_f64(t, vaddq_f64(t, vdupq_n_f64(1.0)))));
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t asinh_small_pair(float64x2_t x) {
    const float64x2_t x2 = vmulq_f64(x, x);
    const float64x2_t x4 = vmulq_f64(x2, x2);
    const float64x2_t p01 = vfmaq_n_f64(vdupq_n_f64(-0x1.55555555554a7p-3), x2, 0x1.3333333326c7p-4);
    const float64x2_t p23 = vfmaq_n_f64(vdupq_n_f64(-0x1.6db6db68332e6p-5), x2, 0x1.f1c71b26fb40dp-6);
    const float64x2_t p45 = vfmaq_n_f64(vdupq_n_f64(-0x1.6e8b8b654a621p-6), x2, 0x1.1c4daa9e67871p-6);
    const float64x2_t p67 = vfmaq_n_f64(vdupq_n_f64(-0x1.c9871d10885afp-7), x2, 0x1.7a16e8d9d2ecfp-7);
    const float64x2_t p89 = vfmaq_n_f64(vdupq_n_f64(-0x1.3ddca533e9f54p-7), x2, 0x1.0becef748dafcp-7);
    const float64x2_t p1011 = vfmaq_n_f64(vdupq_n_f64(-0x1.b90c7099dd397p-8), x2, 0x1.541f2bb1ffe51p-8);
    const float64x2_t p1213 = vfmaq_n_f64(vdupq_n_f64(-0x1.d217026a669ecp-9), x2, 0x1.0b5c7977aaf7p-9);
    const float64x2_t p1415 = vfmaq_n_f64(vdupq_n_f64(-0x1.e0f37daef9127p-11), x2, 0x1.388b5fe542a6p-12);
    const float64x2_t p1617 = vfmaq_n_f64(vdupq_n_f64(-0x1.021a48685e287p-14), x2, 0x1.93d4ba83d34dap-18);
    float64x2_t p = vfmaq_f64(p1415, x4, p1617);
    p = vfmaq_f64(p1213, x4, p);
    p = vfmaq_f64(p1011, x4, p);
    p = vfmaq_f64(p89, x4, p);
    p = vfmaq_f64(p67, x4, p);
    p = vfmaq_f64(p45, x4, p);
    p = vfmaq_f64(p23, x4, p);
    p = vfmaq_f64(p01, x4, p);
    return vfmaq_f64(x, vmulq_f64(x, x2), p);
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t asinh_pair(float64x2_t x) {
    const float64x2_t ax = vabsq_f64(x);
    const float64x2_t one = vdupq_n_f64(1.0);
    const uint64x2_t large = vcgeq_f64(ax, one);
    if (!any(large)) return asinh_small_pair(x);
    const float64x2_t y = log_pair(vaddq_f64(ax, vsqrtq_f64(vfmaq_f64(one, ax, ax))));
    const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    const float64x2_t signed_y = vbslq_f64(sign, x, y);
    if (vgetq_lane_u64(large, 0) & vgetq_lane_u64(large, 1)) return signed_y;
    return vbslq_f64(large, signed_y, asinh_small_pair(x));
}

template <int op>
NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t outside_unary(float64x2_t x) {
    if (op == 3) {
        const auto negative = vcltzq_s64(vreinterpretq_s64_f64(x));
        const auto high = vbslq_u64(negative, vdupq_n_u64(UINT64_C(0x3fec000000000000)), // 0.875
                                              vdupq_n_u64(UINT64_C(0x4040000000000000))); // 32
        return vcgtq_u64(magnitude(x), high);
    }
    if (op >= 4)
        return vcgtq_u64(magnitude(x), vdupq_n_u64(UINT64_C(0x4040000000000000))); // 32
    constexpr uint64_t low = UINT64_C(0x3f50000000000000);  // 2^-10
    constexpr uint64_t high = UINT64_C(0x4090000000000000); // 2^10
    return vcgtq_u64(vsubq_u64(vreinterpretq_u64_f64(x), vdupq_n_u64(low)), vdupq_n_u64(high - low));
}

template <int op>
NVARRAY_ARM64_LIBM_TARGET static bool eligible_unary(const double *source, Py_ssize_t size) {
    uint64x2_t outside = vdupq_n_u64(0);
    Py_ssize_t i = 0;
    for (; i <= size - 4; i += 4) {
        outside = vorrq_u64(outside, vorrq_u64(outside_unary<op>(vld1q_f64(source + i)),
                                              outside_unary<op>(vld1q_f64(source + i + 2))));
        if ((i & 127) == 124 && any(outside)) return false;
    }
    for (; i < size; ++i)
        outside = vorrq_u64(outside, outside_unary<op>(vld1q_dup_f64(source + i)));
    return !any(outside);
}

template <bool reverse>
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t load_pair(const double *source, Py_ssize_t i) {
    if (!reverse) return vld1q_f64(source + i);
    const float64x2_t x = vld1q_f64(source - i - 1);
    return vextq_f64(x, x, 1);
}

#if defined(__APPLE__) || (defined(__linux__) && defined(__x86_64__))
// The positive normal inputs have already passed the applicable domain check.
NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t exact_binary_powers(float64x2_t x) {
    return vceqzq_u64(vandq_u64(vreinterpretq_u64_f64(x),
                                vdupq_n_u64(UINT64_C(0x000fffffffffffff))));
}
#endif

template <int op>
NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t scalar_unary_input(float64x2_t x) {
#ifdef __APPLE__
    // Apple's scalar log2 returns exact integer exponents without inexact.
    if (op == 2) return exact_binary_powers(x);
#endif
    if (op < 3) return vdupq_n_u64(0);
    return vcltq_u64(magnitude(x), vdupq_n_u64(UINT64_C(0x3e80000000000000))); // 2^-23
}

// Keep zeros and tiny values on scalar libm to preserve exception behavior.
template <int op>
NVARRAY_ARM64_LIBM_TARGET static inline double unary_scalar(double x) {
    if (op == 4) return std::exp(x);
    if (op == 9) return std::sinh(x);
    if (op == 2) return std::log2(x);
    if (op == 3) return std::log1p(x);
    if (op == 5) return std::expm1(x);
    if (op == 7) return std::asinh(x);
    return op == 1 ? std::log10(x) : std::log(x);
}

template <int op>
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t unary_pair(float64x2_t x) {
    if (op == 4) return exp_pair<false>(x, vdupq_n_f64(0));
    if (op == 9) return sinh_pair(x);
    if (op == 3) return log1p_pair(x);
    if (op == 5) return expm1_pair(x);
    if (op == 7) return asinh_pair(x);
    return log_pair<op>(x);
}

template <int op, bool reverse>
NVARRAY_ARM64_LIBM_TARGET NVARRAY_ARM64_LIBM_NOINLINE static void scalar_unary_block(const double *source, double *target) {
    for (int j = 0; j < 8; j += 2) {
        const float64x2_t x = load_pair<reverse>(source, j);
        if (!any(scalar_unary_input<op>(x))) {
            vst1q_f64(target + j, unary_pair<op>(x));
        } else if (!any(magnitude(x))) {
            vst1q_f64(target + j, op == 4 ? vdupq_n_f64(1) : x);
        } else {
            target[j] = unary_scalar<op>(vgetq_lane_f64(x, 0));
            target[j + 1] = unary_scalar<op>(vgetq_lane_f64(x, 1));
        }
    }
}

template <int op, bool reverse>
NVARRAY_ARM64_LIBM_TARGET NVARRAY_ARM64_LIBM_NOINLINE static void run_unary(const double *source, double *target, Py_ssize_t size) {
    Py_ssize_t i = 0;
    for (; i <= size - 8; i += 8) {
        const float64x2_t a = load_pair<reverse>(source, i);
        const float64x2_t b = load_pair<reverse>(source, i + 2);
        const float64x2_t c = load_pair<reverse>(source, i + 4);
        const float64x2_t d = load_pair<reverse>(source, i + 6);
        if (any(vorrq_u64(vorrq_u64(scalar_unary_input<op>(a), scalar_unary_input<op>(b)),
                         vorrq_u64(scalar_unary_input<op>(c), scalar_unary_input<op>(d))))) {
            scalar_unary_block<op, reverse>(source + (reverse ? -i : i), target + i);
        } else {
            vst1q_f64(target + i, unary_pair<op>(a));
            vst1q_f64(target + i + 2, unary_pair<op>(b));
            vst1q_f64(target + i + 4, unary_pair<op>(c));
            vst1q_f64(target + i + 6, unary_pair<op>(d));
        }
    }
    for (; i < size; ++i) {
        const double x = source[reverse ? -i : i];
        target[i] = unary_scalar<op>(x);
    }
}

template <bool reverse>
#if defined(_M_X64) || defined(__x86_64__)
NVARRAY_ARM64_LIBM_NOINLINE
#endif
NVARRAY_ARM64_LIBM_TARGET static bool unary(const double *source, double *target, Py_ssize_t size, int op) {
    if (op < 0 || op > 9 || op == 6 || op == 8 || size < 16 || !default_mode()) return false;
    const double *first = reverse ? source - (size - 1) : source;
    if (op <= 2) {
        if (!eligible_unary<0>(first, size)) return false;
        if (op == 0) run_unary<0, reverse>(source, target, size);
        else if (op == 1) run_unary<1, reverse>(source, target, size);
        else run_unary<2, reverse>(source, target, size);
    } else if (op == 3) {
        if (!eligible_unary<3>(first, size)) return false;
        run_unary<3, reverse>(source, target, size);
    } else {
        if (!eligible_unary<4>(first, size)) return false;
        if (op == 4) run_unary<4, reverse>(source, target, size);
        else if (op == 5) run_unary<5, reverse>(source, target, size);
        else if (op == 7) run_unary<7, reverse>(source, target, size);
        else run_unary<9, reverse>(source, target, size);
    }
    return true;
}

// Retain the low part of the logarithm for the multiplication in power.
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t power_log(float64x2_t x, float64x2_t &tail) {
    const uint64x2_t bits = vreinterpretq_u64_f64(x);
    const uint64x2_t offset = vsubq_u64(bits, vdupq_n_u64(UINT64_C(0x3fe6955500000000)));
    const int64x2_t exponent = vshrq_n_s64(vreinterpretq_s64_u64(offset), 52);
    const uint64x2_t scaled = vsubq_u64(bits, vandq_u64(offset, vdupq_n_u64(UINT64_C(0xfff0000000000000))));
    const float64x2_t z = vreinterpretq_f64_u64(scaled);
    const double *e0 = pow_log_centers[(vgetq_lane_u64(offset, 0) >> 45) & 127];
    const double *e1 = pow_log_centers[(vgetq_lane_u64(offset, 1) >> 45) & 127];
    const float64x2_t centers0 = vld1q_f64(e0);
    const float64x2_t centers1 = vld1q_f64(e1);
    const float64x2_t logtail = vsetq_lane_f64(e1[2], vdupq_n_f64(e0[2]), 1);
    const float64x2_t r = vfmaq_f64(vdupq_n_f64(-1.0), z, vuzp1q_f64(centers0, centers1));
    const float64x2_t k = vcvtq_f64_s64(exponent);

    const float64x2_t t1 = vfmaq_n_f64(vuzp2q_f64(centers0, centers1), k, 0x1.62e42fefa3800p-1);
    const float64x2_t t2 = vaddq_f64(t1, r);
    const float64x2_t lo1 = vfmaq_n_f64(logtail, k, 0x1.ef35793c76730p-45);
    const float64x2_t lo2 = vaddq_f64(vsubq_f64(t1, t2), r);
    const float64x2_t ar = vmulq_n_f64(r, -0.5);
    const float64x2_t ar2 = vmulq_f64(ar, r);
    const float64x2_t ar3 = vmulq_f64(ar2, r);
    const float64x2_t hi = vaddq_f64(t2, ar2);
    const float64x2_t lo3 = vfmaq_f64(vnegq_f64(ar2), ar, r);
    const float64x2_t lo4 = vaddq_f64(vsubq_f64(t2, hi), ar2);
    const float64x2_t a12 = vfmaq_n_f64(vdupq_n_f64(-2 * 0x1.555555555556p-2), r,
                                       2 * 0x1.0000000000006p-2);
    const float64x2_t a34 = vfmaq_n_f64(vdupq_n_f64(4 * 0x1.999999959554ep-3), r,
                                       -4 * 0x1.555555529a47ap-3);
    const float64x2_t a56 = vfmaq_n_f64(vdupq_n_f64(-8 * 0x1.2495b9b4845e9p-3), r,
                                       8 * 0x1.0002b8b263fc3p-3);
    const float64x2_t p = vmulq_f64(vfmaq_f64(a12, ar2, vfmaq_f64(a34, ar2, a56)), ar3);
    const float64x2_t lo = vaddq_f64(vaddq_f64(vaddq_f64(vaddq_f64(lo1, lo2), lo3), lo4), p);
    const float64x2_t result = vaddq_f64(hi, lo);
    tail = vaddq_f64(vsubq_f64(hi, result), lo);
    return result;
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t power_from_log(float64x2_t log_x, float64x2_t log_tail,
                                          float64x2_t y) {
    const float64x2_t product = vmulq_f64(y, log_x);
    const float64x2_t product_tail = vfmaq_f64(vnegq_f64(product), y, log_x);
    return exp_pair<true>(product, vfmaq_f64(product_tail, y, log_tail));
}

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t power_pair(float64x2_t x, float64x2_t y) {
    float64x2_t log_tail;
    const float64x2_t log_x = power_log(x, log_tail);
    return power_from_log(log_x, log_tail, y);
}

struct PowerLogCache {
    float64x2_t logs[64];
    float64x2_t tails[64];
    uint64_t ready = 0;
};

NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t power_cached_pair(float64x2_t x, float64x2_t y,
                                             PowerLogCache &cache, Py_ssize_t slot) {
    const uint64_t bit = UINT64_C(1) << slot;
    if (!(cache.ready & bit)) {
        cache.logs[slot] = power_log(x, cache.tails[slot]);
        cache.ready |= bit;
    }
    return power_from_log(cache.logs[slot], cache.tails[slot], y);
}

NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t outside_power_exponent(float64x2_t y) {
    constexpr uint64_t low = UINT64_C(0x3f50000000000000);  // 2^-10
    constexpr uint64_t high = UINT64_C(0x4020000000000000); // 8
    const uint64x2_t bits = magnitude(y);
    const uint64x2_t outside = vcgtq_u64(vsubq_u64(bits, vdupq_n_u64(low)), vdupq_n_u64(high - low));
    return vbicq_u64(outside, vceqzq_u64(bits));
}

NVARRAY_ARM64_LIBM_TARGET static bool eligible_power_exponents(const double *source, Py_ssize_t size) {
    uint64x2_t outside = vdupq_n_u64(0);
    Py_ssize_t i = 0;
    for (; i <= size - 4; i += 4) {
        outside = vorrq_u64(outside, vorrq_u64(outside_power_exponent(vld1q_f64(source + i)),
                                              outside_power_exponent(vld1q_f64(source + i + 2))));
        if ((i & 127) == 124 && any(outside)) return false;
    }
    for (; i < size; ++i)
        outside = vorrq_u64(outside, outside_power_exponent(vld1q_dup_f64(source + i)));
    return !any(outside);
}

// Preserve scalar results for the common exact powers and their floating-point flags.
NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t scalar_exponents(float64x2_t y) {
    return vorrq_u64(vceqq_f64(vrndq_f64(y), y),
                     vceqq_u64(magnitude(y), vdupq_n_u64(UINT64_C(0x3fe0000000000000))));
}

template <bool scalar_left, bool scalar_right>
NVARRAY_ARM64_LIBM_TARGET static inline uint64x2_t scalar_power_lanes(float64x2_t x, float64x2_t y) {
    uint64x2_t lanes = vdupq_n_u64(0);
    if (!scalar_left) {
#if defined(__APPLE__) || (defined(__linux__) && defined(__x86_64__))
        // Scalar pow can return an exact power of two without inexact,
        // including fractional exponents such as pow(16.0, 0.25).
        lanes = exact_binary_powers(x);
#else
        lanes = vceqq_f64(x, vdupq_n_f64(1.0));
#endif
    }
    if (!scalar_right) lanes = vorrq_u64(lanes, scalar_exponents(y));
    return lanes;
}

template <bool scalar>
NVARRAY_ARM64_LIBM_TARGET static inline float64x2_t power_input(const double *source, Py_ssize_t i) {
    return scalar ? vld1q_dup_f64(source) : vld1q_f64(source + i);
}

template <bool scalar_left, bool scalar_right>
NVARRAY_ARM64_LIBM_TARGET NVARRAY_ARM64_LIBM_NOINLINE static void power_mixed_block(const double *left, const double *right,
                                                         double *target) {
    for (int i = 0; i < 4; i += 2) {
        const float64x2_t x = power_input<scalar_left>(left, i);
        const float64x2_t y = power_input<scalar_right>(right, i);
        if (!any(scalar_power_lanes<scalar_left, scalar_right>(x, y))) {
            vst1q_f64(target + i, power_pair(x, y));
        } else {
            target[i] = std::pow(vgetq_lane_f64(x, 0), vgetq_lane_f64(y, 0));
            target[i + 1] = std::pow(vgetq_lane_f64(x, 1), vgetq_lane_f64(y, 1));
        }
    }
}

template <bool scalar_left, bool scalar_right, bool cached = false>
NVARRAY_ARM64_LIBM_TARGET NVARRAY_ARM64_LIBM_NOINLINE static void run_power(const double *left, const double *right,
                                                 double *target, Py_ssize_t size,
                                                 Py_ssize_t pair_period = 0) {
    PowerLogCache cache;
    Py_ssize_t i = 0, slot = 0;
    for (; i <= size - 4; i += 4) {
        const float64x2_t a = power_input<scalar_left>(left, i);
        const float64x2_t b = power_input<scalar_left>(left, i + 2);
        const float64x2_t c = power_input<scalar_right>(right, i);
        const float64x2_t d = power_input<scalar_right>(right, i + 2);
        const uint64x2_t scalar0 = scalar_power_lanes<scalar_left, scalar_right>(a, c);
        const uint64x2_t scalar1 = scalar_power_lanes<scalar_left, scalar_right>(b, d);
        const Py_ssize_t second_slot = slot + 1 == pair_period ? 0 : slot + 1;
        if (any(vorrq_u64(scalar0, scalar1))) {
            power_mixed_block<scalar_left, scalar_right>(
                left + (scalar_left ? 0 : i), right + (scalar_right ? 0 : i), target + i);
        } else if (cached) {
            vst1q_f64(target + i, power_cached_pair(a, c, cache, slot));
            vst1q_f64(target + i + 2, power_cached_pair(b, d, cache, second_slot));
        } else {
            vst1q_f64(target + i, power_pair(a, c));
            vst1q_f64(target + i + 2, power_pair(b, d));
        }
        if (cached) slot = second_slot + 1 == pair_period ? 0 : second_slot + 1;
    }
    for (; i < size; ++i)
        target[i] = std::pow(left[scalar_left ? 0 : i], right[scalar_right ? 0 : i]);
}

#if defined(_M_X64) || defined(__x86_64__)
NVARRAY_ARM64_LIBM_NOINLINE
#endif
NVARRAY_ARM64_LIBM_TARGET static bool power(const double *left, const double *right, double *target, Py_ssize_t size,
                  Py_ssize_t left_step, Py_ssize_t right_step,
                  Py_ssize_t base_period = 0) {
    if (size < 16 || (left_step != 0 && left_step != 1) ||
        (right_step != 0 && right_step != 1) || (left_step == 0 && right_step == 0) ||
        !default_mode()) return false;
    if (left_step == 0) {
        const auto base = vld1q_dup_f64(left);
        if (any(outside_unary<0>(base)) || *left == 1.0 ||
            !eligible_power_exponents(right, size)) return false;
#if defined(__APPLE__) || (defined(__linux__) && defined(__x86_64__))
        if (any(exact_binary_powers(base))) return false;
#endif
        run_power<true, false>(left, right, target, size);
    } else if (right_step == 0) {
        const float64x2_t y = vld1q_dup_f64(right);
        if (any(outside_power_exponent(y)) || any(scalar_exponents(y)) ||
            !eligible_unary<0>(left, size)) return false;
        run_power<false, true>(left, right, target, size);
    } else {
        if (!eligible_unary<0>(left, base_period ? base_period : size) ||
            !eligible_power_exponents(right, size)) return false;

        // Duplicate base bits have already been proved. Retain the original
        // loop for exact-power mixtures concentrated in short scalar blocks.
        bool use_cache = false;
        if (base_period) {
            for (int i = 0; i < 16; i += 4) {
                const auto first = scalar_power_lanes<false, false>(
                    vld1q_f64(left + i), vld1q_f64(right + i));
                const auto second = scalar_power_lanes<false, false>(
                    vld1q_f64(left + i + 2), vld1q_f64(right + i + 2));
                if (!any(vorrq_u64(first, second))) {
                    use_cache = true;
                    break;
                }
            }
        }
        if (use_cache) {
            const Py_ssize_t pair_period = base_period & 1 ? base_period : base_period / 2;
            run_power<false, false, true>(left, right, target, size, pair_period);
        } else {
            run_power<false, false>(left, right, target, size);
        }
    }
    return true;
}
}

#undef NVARRAY_ARM64_LIBM_NOINLINE
#undef NVARRAY_ARM64_LIBM_TARGET

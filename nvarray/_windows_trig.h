#pragma once

#if defined(_M_X64)
#include "_x64_libm_simd.h"
#else
#include <arm_neon.h>
#ifdef _MSC_VER
#include <arm64intr.h>
#else
#include "_arm64_libm.h"
#endif
#endif
#include <cmath>
#include <cstdint>
#ifdef _MSC_VER
#include <intrin.h>
#define NVARRAY_TRIG_NOINLINE __declspec(noinline)
#else
#define NVARRAY_TRIG_NOINLINE __attribute__((noinline))
#endif

// The range reductions and polynomials are adapted from the AdvSIMD sin,
// cos, tan, asin, acos, atan and atan2 routines in Arm Optimized Routines v26.07:
// https://github.com/ARM-software/optimized-routines/tree/4be260a5117480382690c6d8c300bc784e927d76/math/aarch64/advsimd
// Copyright (c) 2019-2026, Arm Limited. SPDX-License-Identifier: MIT
// See LICENSE for the permission notice.

namespace nvarray_windows_trig {
#ifdef _M_X64
using namespace nvarray_x64_libm_simd;
#endif
static inline float64x2_t polynomial_pair(float64x2_t x, double a, double b) {
    return vfmaq_n_f64(vdupq_n_f64(a), x, b);
}

template <bool cosine>
static inline float64x2_t inverse_sine_pair(float64x2_t x) {
    const float64x2_t abs_x = vabsq_f64(x);
    const float64x2_t half = vdupq_n_f64(0.5);
    const uint64x2_t small = vcleq_f64(abs_x, half);
    const float64x2_t z2 = vbslq_f64(small, vmulq_f64(x, x), vfmsq_n_f64(half, abs_x, 0.5));
    const float64x2_t z = vbslq_f64(small, abs_x, vsqrtq_f64(z2));
    const float64x2_t z4 = vmulq_f64(z2, z2);
    const float64x2_t z8 = vmulq_f64(z4, z4);
    const float64x2_t p03 = vfmaq_f64(
        polynomial_pair(z2, 0x1.555555555554ep-3, 0x1.3333333337233p-4), z4,
        polynomial_pair(z2, 0x1.6db6db67f6d9fp-5, 0x1.f1c71fbd29fbbp-6));
    const float64x2_t p47 = vfmaq_f64(
        polynomial_pair(z2, 0x1.6e8b264d467d6p-6, 0x1.1c5997c357e9dp-6), z4,
        polynomial_pair(z2, 0x1.c86a22cd9389dp-7, 0x1.856073c22ebbep-7));
    const float64x2_t p811 = vfmaq_f64(
        polynomial_pair(z2, 0x1.fd1151acb6bedp-8, 0x1.087182f799c1dp-6), z4,
        polynomial_pair(z2, -0x1.6602748120927p-7, 0x1.cfa0dd1f9478p-6));
    const float64x2_t p = vfmaq_f64(p03, z8, vfmaq_f64(p47, z8, p811));
    const float64x2_t core = vfmaq_f64(z, vmulq_f64(z, z2), p);
    const float64x2_t half_pi = vdupq_n_f64(0x1.921fb54442d18p+0);
    const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
    if (!cosine) {
        const float64x2_t angle = vbslq_f64(small, core, vfmsq_n_f64(half_pi, core, 2.0));
        return vbslq_f64(magnitude, angle, x);
    }
    const float64x2_t signed_core = vbslq_f64(magnitude, core, x);
    const float64x2_t pi = vdupq_n_f64(0x1.921fb54442d18p+1);
    const float64x2_t offset = vbslq_f64(vcltzq_f64(x), pi, vdupq_n_f64(0.0));
    const float64x2_t add = vbslq_f64(small, half_pi, offset);
    const float64x2_t mul = vbslq_f64(small, vdupq_n_f64(-1.0), vdupq_n_f64(2.0));
    return vfmaq_f64(add, mul, signed_core);
}

static inline float64x2_t inverse_tangent_pair(float64x2_t x) {
    const float64x2_t x2 = vmulq_f64(x, x);
    const float64x2_t x4 = vmulq_f64(x2, x2);
    const float64x2_t x8 = vmulq_f64(x4, x4);
    const float64x2_t x16 = vmulq_f64(x8, x8);
    const float64x2_t p03 = vfmaq_f64(
        polynomial_pair(x2, -0x1.555555555552ap-2, 0x1.9999999995aebp-3), x4,
        polynomial_pair(x2, -0x1.24924923923f6p-3, 0x1.c71c7184288a2p-4));
    const float64x2_t p47 = vfmaq_f64(
        polynomial_pair(x2, -0x1.745d11fb3d32bp-4, 0x1.3b136a18051b9p-4), x4,
        polynomial_pair(x2, -0x1.110e6d985f496p-4, 0x1.e1bcf7f08801dp-5));
    const float64x2_t p811 = vfmaq_f64(
        polynomial_pair(x2, -0x1.ae644e28058c3p-5, 0x1.82eeb1fed85c6p-5), x4,
        polynomial_pair(x2, -0x1.59d7f901566cbp-5, 0x1.2c982855ab069p-5));
    const float64x2_t p1215 = vfmaq_f64(
        polynomial_pair(x2, -0x1.eb49592998177p-6, 0x1.69d8b396e3d38p-6), x4,
        polynomial_pair(x2, -0x1.ca980345c4204p-7, 0x1.dc050eafde0b3p-8));
    const float64x2_t p1619 = vfmaq_f64(
        polynomial_pair(x2, -0x1.7ea70755b8eccp-9, 0x1.ba3da3de903e8p-11), x4,
        polynomial_pair(x2, -0x1.44a4b059b6f67p-13, 0x1.c4a45029e5a91p-17));
    const float64x2_t p07 = vfmaq_f64(p03, x8, p47);
    const float64x2_t p819 = vfmaq_f64(vfmaq_f64(p811, x8, p1215), x16, p1619);
    const float64x2_t p = vfmaq_f64(p07, x16, p819);
    return vmulq_f64(x, vfmaq_f64(vdupq_n_f64(1.0), x2, p));
}

static inline float64x2_t atan2_pair(float64x2_t y, float64x2_t x) {
    const float64x2_t ax = vabsq_f64(x);
    const float64x2_t ay = vabsq_f64(y);
    const uint64x2_t swap = vcgtq_f64(ay, ax);
    const float64x2_t z = vdivq_f64(vbslq_f64(swap, vnegq_f64(ax), ay),
                                    vbslq_f64(swap, ay, ax));
    const float64x2_t shift_x = vbslq_f64(vcltzq_f64(x), vdupq_n_f64(-2.0), vdupq_n_f64(0.0));
    const float64x2_t shift_swap = vbslq_f64(swap, vdupq_n_f64(1.0), vdupq_n_f64(0.0));
    const float64x2_t angle = vfmaq_n_f64(inverse_tangent_pair(z), vaddq_f64(shift_x, shift_swap),
                                          0x1.921fb54442d18p+0);
    const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    const uint64x2_t quadrant = vandq_u64(sign, veorq_u64(vreinterpretq_u64_f64(x),
                                                         vreinterpretq_u64_f64(y)));
    return vreinterpretq_f64_u64(veorq_u64(vreinterpretq_u64_f64(angle), quadrant));
}

template <int op>
static inline float64x2_t trig_pair(float64x2_t x) {
    if (op == 4) return inverse_sine_pair<true>(x);
    if (op == 6) return inverse_sine_pair<false>(x);
    if (op == 7) return inverse_tangent_pair(x);
    constexpr double inv_pi = 0x1.45f306dc9c883p-2;
    constexpr double pi = 0x1.921fb54442d18p+1;
    if (op == 3) {
        const float64x2_t shift = vdupq_n_f64(0x1.8p52);
        const float64x2_t q = vsubq_f64(vfmaq_n_f64(shift, x, 2 * inv_pi), shift);
        const uint64x2_t odd = vtstq_u64(vreinterpretq_u64_s64(vcvtq_s64_f64(q)), vdupq_n_u64(1));
        float64x2_t r = vfmsq_n_f64(x, q, pi / 2);
        r = vmulq_n_f64(vfmsq_n_f64(r, q, 0x1.1a62633145c07p-54), 0.5);
        const float64x2_t r2 = vmulq_f64(r, r);
        const float64x2_t r4 = vmulq_f64(r2, r2);
        const float64x2_t r8 = vmulq_f64(r4, r4);
        const float64x2_t p12 = vfmaq_n_f64(vdupq_n_f64(0x1.1111111110a63p-3), r2, 0x1.ba1ba1bb46414p-5);
        const float64x2_t p34 = vfmaq_n_f64(vdupq_n_f64(0x1.664f47e5b5445p-6), r2, 0x1.226e5e5ecdfa3p-7);
        const float64x2_t p56 = vfmaq_n_f64(vdupq_n_f64(0x1.d6c7ddbf87047p-9), r2, 0x1.7ea75d05b583ep-10);
        const float64x2_t p78 = vfmaq_n_f64(vdupq_n_f64(0x1.289f22964a03cp-11), r2, 0x1.4e4fd14147622p-12);
        const float64x2_t p = vfmaq_f64(vfmaq_f64(p12, r4, p34), r8, vfmaq_f64(p56, r4, p78));
        const float64x2_t kernel = vfmaq_f64(vdupq_n_f64(0x1.5555555555556p-2), r2, p);
        const float64x2_t half = vfmaq_f64(r, r2, vmulq_f64(kernel, r));
        const float64x2_t numerator = vaddq_f64(half, half);
        const float64x2_t denominator = vfmsq_f64(vdupq_n_f64(1.0), half, half);
        return vdivq_f64(vbslq_f64(odd, vnegq_f64(denominator), numerator),
                         vbslq_f64(odd, numerator, denominator));
    }

    float64x2_t n = op == 1 ? vrndaq_f64(vmulq_n_f64(x, inv_pi))
                             : vrndaq_f64(vfmaq_n_f64(vdupq_n_f64(0.5), x, inv_pi));
    const uint64x2_t odd = vshlq_n_u64(vreinterpretq_u64_s64(vcvtq_s64_f64(n)), 63);
    if (op == 2) n = vsubq_f64(n, vdupq_n_f64(0.5));
    float64x2_t r = vfmsq_n_f64(x, n, pi);
    r = vfmsq_n_f64(r, n, 0x1.1a62633145c06p-53);
    r = vfmsq_n_f64(r, n, 0x1.c1cd129024e09p-106);

    const float64x2_t r2 = vmulq_f64(r, r);
    const float64x2_t r4 = vmulq_f64(r2, r2);
    const float64x2_t p01 = vfmaq_n_f64(vdupq_n_f64(-0x1.555555555547bp-3), r2, 0x1.1111111108a4dp-7);
    const float64x2_t p23 = vfmaq_n_f64(vdupq_n_f64(-0x1.a01a019936f27p-13), r2, 0x1.71de37a97d93ep-19);
    const float64x2_t p45 = vfmaq_n_f64(vdupq_n_f64(-0x1.ae633919987c6p-26), r2, 0x1.60e277ae07cecp-33);
    const float64x2_t p46 = vfmaq_n_f64(p45, r4, -0x1.9e9540300a1p-41);
    const float64x2_t p06 = vfmaq_f64(p01, r4, vfmaq_f64(p23, r4, p46));
    const float64x2_t y = vfmaq_f64(r, vmulq_f64(r2, r), p06);
    return vreinterpretq_f64_u64(veorq_u64(vreinterpretq_u64_f64(y), odd));
}

template <int op>
static inline double trig_scalar(double x) {
    if (op == 1) return std::sin(x);
    if (op == 2) return std::cos(x);
    if (op == 3) return std::tan(x);
    if (op == 4) return std::acos(x);
    if (op == 6) return std::asin(x);
    return std::atan(x);
}

static inline uint64x2_t magnitude_bits(float64x2_t value) {
    return vandq_u64(vreinterpretq_u64_f64(value), vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
}

template <bool allow_zero>
static inline uint64x2_t outside_domain(float64x2_t value, uint64x2_t span) {
    constexpr uint64_t low = UINT64_C(0x3f50000000000000);  // 2^-10
    const uint64x2_t bits = magnitude_bits(value);
    const uint64x2_t outside = vcgtq_u64(vsubq_u64(bits, vdupq_n_u64(low)), span);
    return allow_zero ? vbicq_u64(outside, vceqzq_u64(bits)) : outside;
}

static inline bool any(uint64x2_t mask) {
#ifdef _M_X64
    return !_mm_testz_si128(mask, mask);
#else
    return (vgetq_lane_u64(mask, 0) | vgetq_lane_u64(mask, 1)) != 0;
#endif
}

template <int op>
static inline float64x2_t trig_pair_with_zeros(float64x2_t x, uint64x2_t zeros) {
    if (!any(zeros)) return trig_pair<op>(x);
    if (vgetq_lane_u64(zeros, 0) & vgetq_lane_u64(zeros, 1)) {
        // UCRT returns these exact results for both zero signs and sets no flags.
        if (op == 2) return vdupq_n_f64(1.0);
        if (op == 4) return vdupq_n_f64(0x1.921fb54442d18p+0);
        return x;
    }
    const double first = trig_scalar<op>(vgetq_lane_f64(x, 0));
    const double second = trig_scalar<op>(vgetq_lane_f64(x, 1));
    return vsetq_lane_f64(second, vdupq_n_f64(first), 1);
}

template <bool allow_zero>
static inline bool eligible_magnitude(const double *source, Py_ssize_t size, uint64_t high) {
    const uint64x2_t span = vdupq_n_u64(high - UINT64_C(0x3f50000000000000));
    uint64x2_t outside = vdupq_n_u64(0);
    Py_ssize_t i = 0;
    for (; i <= size - 8; i += 8) {
        outside = vorrq_u64(outside, vorrq_u64(
            outside_domain<allow_zero>(vld1q_f64(source + i), span),
            outside_domain<allow_zero>(vld1q_f64(source + i + 2), span)));
        outside = vorrq_u64(outside, vorrq_u64(
            outside_domain<allow_zero>(vld1q_f64(source + i + 4), span),
            outside_domain<allow_zero>(vld1q_f64(source + i + 6), span)));
        if ((i & 127) == 120 && any(outside)) return false;
    }
    for (; i < size; ++i)
        outside = vorrq_u64(outside, outside_domain<allow_zero>(vld1q_dup_f64(source + i), span));
    return !any(outside);
}

template <bool reverse>
static inline float64x2_t load_pair(const double *source, Py_ssize_t i) {
    if (!reverse) return vld1q_f64(source + i);
    const float64x2_t pair = vld1q_f64(source - i - 1);
    return vextq_f64(pair, pair, 1);
}

template <int op, bool reverse>
NVARRAY_TRIG_NOINLINE static void run_zero_block(const double *source, double *target) {
    for (int i = 0; i < 8; i += 2) {
        const float64x2_t pair = load_pair<reverse>(source, i);
        vst1q_f64(target + i, trig_pair_with_zeros<op>(pair, vceqzq_f64(pair)));
    }
}

template <int op, bool reverse>
NVARRAY_TRIG_NOINLINE static void run(const double *source, double *target, Py_ssize_t size) {
    Py_ssize_t i = 0;
    for (; i <= size - 8; i += 8) {
        const float64x2_t a = load_pair<reverse>(source, i);
        const float64x2_t b = load_pair<reverse>(source, i + 2);
        const float64x2_t c = load_pair<reverse>(source, i + 4);
        const float64x2_t d = load_pair<reverse>(source, i + 6);
        const uint64x2_t zeros = vorrq_u64(
            vorrq_u64(vceqzq_f64(a), vceqzq_f64(b)), vorrq_u64(vceqzq_f64(c), vceqzq_f64(d)));
        if (any(zeros)) {
            run_zero_block<op, reverse>(source + (reverse ? -i : i), target + i);
        } else {
            vst1q_f64(target + i, trig_pair<op>(a));
            vst1q_f64(target + i + 2, trig_pair<op>(b));
            vst1q_f64(target + i + 4, trig_pair<op>(c));
            vst1q_f64(target + i + 6, trig_pair<op>(d));
        }
    }
    for (; i < size; ++i) target[i] = trig_scalar<op>(source[reverse ? -i : i]);
}

#ifndef _M_X64
static inline bool default_mode() {
#ifdef _MSC_VER
    const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
    return !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                     UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)));
#else
    return nvarray_arm64_libm::default_mode();
#endif
}
#endif

template <bool scalar>
static inline float64x2_t atan2_input(const double *source, Py_ssize_t i) {
    return scalar ? vld1q_dup_f64(source) : vld1q_f64(source + i);
}

template <bool scalar_y = false, bool scalar_x = false>
NVARRAY_TRIG_NOINLINE static bool apply_atan2(const double *y, const double *x,
                                            double *target, Py_ssize_t size) {
    constexpr uint64_t high = UINT64_C(0x4090000000000000); // 2^10
    if (!x || size < 16 || !default_mode() || !eligible_magnitude<false>(y, scalar_y ? 1 : size, high) ||
        !eligible_magnitude<false>(x, scalar_x ? 1 : size, high)) return false;
    Py_ssize_t i = 0;
    for (; i <= size - 4; i += 4) {
        vst1q_f64(target + i, atan2_pair(atan2_input<scalar_y>(y, i), atan2_input<scalar_x>(x, i)));
        vst1q_f64(target + i + 2, atan2_pair(atan2_input<scalar_y>(y, i + 2), atan2_input<scalar_x>(x, i + 2)));
    }
    for (; i < size; ++i) target[i] = std::atan2(y[scalar_y ? 0 : i], x[scalar_x ? 0 : i]);
    return true;
}

template <bool reverse>
#ifdef _M_X64
__declspec(noinline)
#endif
static bool apply(const double *source, double *target, Py_ssize_t size, int op) {
    if (op < 1 || op > 7 || op == 5 || size < 16 || !default_mode()) return false;
    const uint64_t high = op <= 3 ? UINT64_C(0x4000000000000000)  // 2
                        : op == 7 ? UINT64_C(0x3ff0000000000000) // 1
                                  : UINT64_C(0x3fefae147ae147ae); // 0.99
    if (!eligible_magnitude<true>(reverse ? source - (size - 1) : source, size, high)) return false;
    if (op == 1) run<1, reverse>(source, target, size);
    else if (op == 2) run<2, reverse>(source, target, size);
    else if (op == 3) run<3, reverse>(source, target, size);
    else if (op == 4) run<4, reverse>(source, target, size);
    else if (op == 6) run<6, reverse>(source, target, size);
    else run<7, reverse>(source, target, size);
    return true;
}
}

#undef NVARRAY_TRIG_NOINLINE

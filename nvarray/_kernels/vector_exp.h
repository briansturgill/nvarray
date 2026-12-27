#pragma once

// Logarithms, exponentials and powers, two float64 at a time.
#include "vector_pairs.h"

#if NVARRAY_VECTOR_MATH
#include "vector_exp_data.h"

// Adapted from the AdvSIMD logarithm, exponential, hyperbolic, and pow kernels in Arm Optimized Routines v26.07.
// https://github.com/ARM-software/optimized-routines/tree/4be260a5117480382690c6d8c300bc784e927d76/math/aarch64/advsimd
// Copyright (c) 2019-2026, Arm Limited. SPDX-License-Identifier: MIT
// See LICENSE for the permission notice.

namespace {

// Use 256 scale values and reduce the residual in two steps.
template <bool compensated>
VECTOR_TARGET inline float64x2_t exp_pair(float64x2_t x, float64x2_t tail) {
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

// Decompose x into 2^k*z and approximate log(z/c) near a table center c. `op` is the
// base, or 0 for the natural logarithm.
template <int op>
VECTOR_TARGET inline float64x2_t log_pair(float64x2_t x) {
    const uint64x2_t bits = vreinterpretq_u64_f64(x);
    const uint64x2_t offset = vsubq_u64(bits, vdupq_n_u64(UINT64_C(0x3fe6900900000000)));
    const int64x2_t exponent = vshrq_n_s64(vreinterpretq_s64_u64(offset), 52);
    const uint64x2_t scaled = vsubq_u64(bits, vandq_u64(offset, vdupq_n_u64(UINT64_C(0xfff0000000000000))));
    const float64x2_t z = vreinterpretq_f64_u64(scaled);
    const auto &centers = op == 10 ? log10_centers : op == 2 ? log2_centers : log_centers;
    const float64x2_t e0 = vld1q_f64(centers[(vgetq_lane_u64(offset, 0) >> 45) & 127]);
    const float64x2_t e1 = vld1q_f64(centers[(vgetq_lane_u64(offset, 1) >> 45) & 127]);
    const float64x2_t r = vfmaq_f64(vdupq_n_f64(-1.0), z, vuzp1q_f64(e0, e1));
    const float64x2_t r2 = vmulq_f64(r, r);
    if (op == 10) {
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

VECTOR_TARGET inline float64x2_t log1p_pair(float64x2_t x) {
    const float64x2_t one = vdupq_n_f64(1.0);
    const float64x2_t sum = vaddq_f64(one, x);
    // Recover the part of x rounded away by 1 + x.
    const float64x2_t error = vsubq_f64(x, vsubq_f64(sum, one));
    return vaddq_f64(log_pair<0>(sum), vdivq_f64(error, sum));
}

VECTOR_TARGET inline float64x2_t expm1_pair(float64x2_t x) {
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

VECTOR_TARGET inline float64x2_t sinh_pair(float64x2_t x) {
    // Let t = expm1(abs(x)); this form avoids cancellation near zero.
    const float64x2_t t = expm1_pair(vabsq_f64(x));
    const float64x2_t signed_half = vbslq_f64(vdupq_n_u64(UINT64_C(0x8000000000000000)),
                                             x, vdupq_n_f64(0.5));
    return vmulq_f64(signed_half, vaddq_f64(t, vdivq_f64(t, vaddq_f64(t, vdupq_n_f64(1.0)))));
}

VECTOR_TARGET inline float64x2_t asinh_small_pair(float64x2_t x) {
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

VECTOR_TARGET inline float64x2_t asinh_pair(float64x2_t x) {
    const float64x2_t ax = vabsq_f64(x);
    const float64x2_t one = vdupq_n_f64(1.0);
    const uint64x2_t large = vcgeq_f64(ax, one);
    if (!any(large)) return asinh_small_pair(x);
    const float64x2_t y = log_pair<0>(vaddq_f64(ax, vsqrtq_f64(vfmaq_f64(one, ax, ax))));
    const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    const float64x2_t signed_y = vbslq_f64(sign, x, y);
    if (vgetq_lane_u64(large, 0) & vgetq_lane_u64(large, 1)) return signed_y;
    return vbslq_f64(large, signed_y, asinh_small_pair(x));
}

// Retain the low part of the logarithm for the multiplication in power.
VECTOR_TARGET inline float64x2_t power_log(float64x2_t x, float64x2_t &tail) {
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

VECTOR_TARGET inline float64x2_t power_from_log(float64x2_t log_x, float64x2_t log_tail,
                                          float64x2_t y) {
    const float64x2_t product = vmulq_f64(y, log_x);
    const float64x2_t product_tail = vfmaq_f64(vnegq_f64(product), y, log_x);
    return exp_pair<true>(product, vfmaq_f64(product_tail, y, log_tail));
}

VECTOR_TARGET inline float64x2_t power_pair(float64x2_t x, float64x2_t y) {
    float64x2_t log_tail;
    const float64x2_t log_x = power_log(x, log_tail);
    return power_from_log(log_x, log_tail, y);
}

}  // namespace
#endif

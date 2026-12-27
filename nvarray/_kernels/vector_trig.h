#pragma once

// Trigonometry, two float64 at a time.
#include "vector_pairs.h"

#if NVARRAY_VECTOR_MATH

// The range reductions and polynomials are adapted from the AdvSIMD sin,
// cos, tan, asin, acos, atan and atan2 routines in Arm Optimized Routines v26.07:
// https://github.com/ARM-software/optimized-routines/tree/4be260a5117480382690c6d8c300bc784e927d76/math/aarch64/advsimd
// Copyright (c) 2019-2026, Arm Limited. SPDX-License-Identifier: MIT
// See LICENSE for the permission notice.

namespace {

VECTOR_TARGET inline float64x2_t polynomial_pair(float64x2_t x, double a, double b) {
    return vfmaq_n_f64(vdupq_n_f64(a), x, b);
}

template <bool cosine>
VECTOR_TARGET inline float64x2_t inverse_sine_pair(float64x2_t x) {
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
    const float64x2_t half_turn = vdupq_n_f64(0x1.921fb54442d18p+1);
    const float64x2_t offset = vbslq_f64(vcltzq_f64(x), half_turn, vdupq_n_f64(0.0));
    const float64x2_t add = vbslq_f64(small, half_pi, offset);
    const float64x2_t mul = vbslq_f64(small, vdupq_n_f64(-1.0), vdupq_n_f64(2.0));
    return vfmaq_f64(add, mul, signed_core);
}

VECTOR_TARGET inline float64x2_t inverse_tangent_pair(float64x2_t x) {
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

VECTOR_TARGET inline float64x2_t atan2_pair(float64x2_t y, float64x2_t x) {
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

constexpr double pi = 0x1.921fb54442d18p+1, inv_pi = 0x1.45f306dc9c883p-2;

VECTOR_TARGET inline float64x2_t tangent_pair(float64x2_t x) {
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

template <bool cosine>
VECTOR_TARGET inline float64x2_t sine_pair(float64x2_t x) {
    float64x2_t n = !cosine ? vrndaq_f64(vmulq_n_f64(x, inv_pi))
                             : vrndaq_f64(vfmaq_n_f64(vdupq_n_f64(0.5), x, inv_pi));
    const uint64x2_t odd = vshlq_n_u64(vreinterpretq_u64_s64(vcvtq_s64_f64(n)), 63);
    if (cosine) n = vsubq_f64(n, vdupq_n_f64(0.5));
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

}  // namespace
#endif

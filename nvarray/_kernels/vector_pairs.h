#pragma once

// Two float64 at a time, by the names ARM gives these operations. On x64 they are
// built from AVX2 and FMA, which vector_ready() checks for.
#include "platform.h"

#if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64)
#define NVARRAY_VECTOR_MATH 1
#include <arm_neon.h>
#define VECTOR_TARGET
#elif NVARRAY_X64_SSE2
#define NVARRAY_VECTOR_MATH 1
#include "avx2.h"
#include <immintrin.h>
#if defined(_MSC_VER) && !defined(__clang__)
#define VECTOR_TARGET
#else
#define VECTOR_TARGET __attribute__((target("avx2,fma")))
#endif
#else
#define NVARRAY_VECTOR_MATH 0
#endif

#if NVARRAY_VECTOR_MATH
#ifdef _MSC_VER
#include <intrin.h>
#define VECTOR_NOINLINE __declspec(noinline)
#else
#define VECTOR_NOINLINE __attribute__((noinline))
#endif
#include <cmath>
#include <cstdint>

namespace {

#if NVARRAY_X64_SSE2
using float64x2_t = __m128d;
using uint64x2_t = __m128i;
using int64x2_t = __m128i;

// The processor has what this needs, and rounds to nearest with nothing trapped.
inline bool vector_ready() {
#ifdef _MSC_VER
    static const bool fma = [] {
        int features[4];
        __cpuid(features, 1);
        return (features[2] & (1 << 12)) != 0;
    }();
#else
    static const bool fma = __builtin_cpu_supports("fma");
#endif
    return fma && nvarray_avx2_supported() && (_mm_getcsr() & 0xffc0) == 0x1f80;
}

VECTOR_TARGET inline __m128d vdupq_n_f64(double x) { return _mm_set1_pd(x); }
VECTOR_TARGET inline __m128i vdupq_n_u64(uint64_t x) { return _mm_set1_epi64x(static_cast<int64_t>(x)); }
VECTOR_TARGET inline __m128d vld1q_f64(const double *x) { return _mm_loadu_pd(x); }
VECTOR_TARGET inline void vst1q_f64(double *x, __m128d a) { _mm_storeu_pd(x, a); }
VECTOR_TARGET inline __m128d vreinterpretq_f64_u64(__m128i x) { return _mm_castsi128_pd(x); }
VECTOR_TARGET inline __m128i vreinterpretq_u64_f64(__m128d x) { return _mm_castpd_si128(x); }
VECTOR_TARGET inline __m128i vreinterpretq_s64_u64(__m128i x) { return x; }
VECTOR_TARGET inline __m128i vreinterpretq_u64_s64(__m128i x) { return x; }
VECTOR_TARGET inline __m128d vaddq_f64(__m128d a, __m128d b) { return _mm_add_pd(a, b); }
VECTOR_TARGET inline __m128d vsubq_f64(__m128d a, __m128d b) { return _mm_sub_pd(a, b); }
VECTOR_TARGET inline __m128d vmulq_f64(__m128d a, __m128d b) { return _mm_mul_pd(a, b); }
VECTOR_TARGET inline __m128d vmulq_n_f64(__m128d a, double b) { return _mm_mul_pd(a, _mm_set1_pd(b)); }
VECTOR_TARGET inline __m128d vdivq_f64(__m128d a, __m128d b) { return _mm_div_pd(a, b); }
VECTOR_TARGET inline __m128d vsqrtq_f64(__m128d a) { return _mm_sqrt_pd(a); }
VECTOR_TARGET inline __m128d vabsq_f64(__m128d a) { return _mm_andnot_pd(_mm_set1_pd(-0.0), a); }
VECTOR_TARGET inline __m128d vnegq_f64(__m128d a) { return _mm_xor_pd(_mm_set1_pd(-0.0), a); }
VECTOR_TARGET inline __m128d vfmaq_f64(__m128d a, __m128d b, __m128d c) { return _mm_fmadd_pd(b, c, a); }
VECTOR_TARGET inline __m128d vfmaq_n_f64(__m128d a, __m128d b, double c) { return _mm_fmadd_pd(b, _mm_set1_pd(c), a); }
VECTOR_TARGET inline __m128d vfmsq_f64(__m128d a, __m128d b, __m128d c) { return _mm_fnmadd_pd(b, c, a); }
VECTOR_TARGET inline __m128d vfmsq_n_f64(__m128d a, __m128d b, double c) { return _mm_fnmadd_pd(b, _mm_set1_pd(c), a); }
VECTOR_TARGET inline __m128i vandq_u64(__m128i a, __m128i b) { return _mm_and_si128(a, b); }
VECTOR_TARGET inline __m128i vorrq_u64(__m128i a, __m128i b) { return _mm_or_si128(a, b); }
VECTOR_TARGET inline __m128i veorq_u64(__m128i a, __m128i b) { return _mm_xor_si128(a, b); }
VECTOR_TARGET inline __m128i vbicq_u64(__m128i a, __m128i b) { return _mm_andnot_si128(b, a); }
VECTOR_TARGET inline __m128i vaddq_u64(__m128i a, __m128i b) { return _mm_add_epi64(a, b); }
VECTOR_TARGET inline __m128i vsubq_u64(__m128i a, __m128i b) { return _mm_sub_epi64(a, b); }
VECTOR_TARGET inline __m128i vceqq_u64(__m128i a, __m128i b) { return _mm_cmpeq_epi64(a, b); }
VECTOR_TARGET inline __m128i vceqzq_u64(__m128i a) { return _mm_cmpeq_epi64(a, _mm_setzero_si128()); }
VECTOR_TARGET inline __m128i vcgtq_u64(__m128i a, __m128i b) {
    const __m128i sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    return _mm_cmpgt_epi64(_mm_xor_si128(a, sign), _mm_xor_si128(b, sign));
}
VECTOR_TARGET inline __m128i vcltzq_s64(__m128i a) { return _mm_cmpgt_epi64(_mm_setzero_si128(), a); }
VECTOR_TARGET inline __m128i vtstq_u64(__m128i a, __m128i b) {
    return _mm_xor_si128(vceqzq_u64(vandq_u64(a, b)), vdupq_n_u64(UINT64_MAX));
}
VECTOR_TARGET inline __m128i vceqq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpeq_pd(a, b)); }
VECTOR_TARGET inline __m128i vcgeq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpge_pd(a, b)); }
VECTOR_TARGET inline __m128i vcgtq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpgt_pd(a, b)); }
VECTOR_TARGET inline __m128i vcleq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmple_pd(a, b)); }
VECTOR_TARGET inline __m128i vcltzq_f64(__m128d a) { return _mm_castpd_si128(_mm_cmplt_pd(a, _mm_setzero_pd())); }
VECTOR_TARGET inline __m128i vbslq_u64(__m128i mask, __m128i a, __m128i b) {
    return _mm_or_si128(_mm_and_si128(mask, a), _mm_andnot_si128(mask, b));
}
VECTOR_TARGET inline __m128d vbslq_f64(__m128i mask, __m128d a, __m128d b) {
    return _mm_castsi128_pd(vbslq_u64(mask, _mm_castpd_si128(a), _mm_castpd_si128(b)));
}
VECTOR_TARGET inline uint64_t vgetq_lane_u64(__m128i a, int lane) {
    return static_cast<uint64_t>(_mm_cvtsi128_si64(lane ? _mm_unpackhi_epi64(a, a) : a));
}
VECTOR_TARGET inline double vgetq_lane_f64(__m128d a, int lane) {
    return _mm_cvtsd_f64(lane ? _mm_unpackhi_pd(a, a) : a);
}
VECTOR_TARGET inline __m128i vsetq_lane_u64(uint64_t value, __m128i a, int lane) {
    const __m128i b = _mm_cvtsi64_si128(static_cast<int64_t>(value));
    return lane ? _mm_unpacklo_epi64(a, b) : _mm_unpacklo_epi64(b, _mm_unpackhi_epi64(a, a));
}
VECTOR_TARGET inline __m128d vsetq_lane_f64(double value, __m128d a, int lane) {
    const __m128d b = _mm_set_sd(value);
    return lane ? _mm_unpacklo_pd(a, b) : _mm_move_sd(a, b);
}
VECTOR_TARGET inline __m128d vuzp1q_f64(__m128d a, __m128d b) { return _mm_unpacklo_pd(a, b); }
VECTOR_TARGET inline __m128d vuzp2q_f64(__m128d a, __m128d b) { return _mm_unpackhi_pd(a, b); }
VECTOR_TARGET inline __m128i vshlq_n_u64(__m128i a, int shift) {
    return _mm_sll_epi64(a, _mm_cvtsi32_si128(shift));
}
VECTOR_TARGET inline __m128i vshrq_n_s64(__m128i a, int shift) {
    const __m128i sign = vcltzq_s64(a);
    return _mm_or_si128(_mm_srl_epi64(a, _mm_cvtsi32_si128(shift)),
                        _mm_sll_epi64(sign, _mm_cvtsi32_si128(64 - shift)));
}
// All integer conversions in the screened math kernels are bounded exponents
// or small range-reduction integers; SSE's 32-bit conversions are sufficient.
VECTOR_TARGET inline __m128d vcvtq_f64_s64(__m128i a) {
    return _mm_cvtepi32_pd(_mm_shuffle_epi32(a, _MM_SHUFFLE(2, 0, 2, 0)));
}
VECTOR_TARGET inline __m128i vcvtq_s64_f64(__m128d a) { return _mm_cvtepi32_epi64(_mm_cvttpd_epi32(a)); }
VECTOR_TARGET inline __m128d vrndq_f64(__m128d a) {
    return _mm_round_pd(a, _MM_FROUND_TO_ZERO | _MM_FROUND_NO_EXC);
}
VECTOR_TARGET inline __m128d vrndaq_f64(__m128d a) {
    const __m128d truncated = vrndq_f64(a);
    const __m128d fraction = vabsq_f64(_mm_sub_pd(a, truncated));
    const __m128d unit = _mm_or_pd(_mm_and_pd(a, _mm_set1_pd(-0.0)), _mm_set1_pd(1.0));
    return _mm_blendv_pd(truncated, _mm_add_pd(truncated, unit), _mm_cmpge_pd(fraction, _mm_set1_pd(0.5)));
}

VECTOR_TARGET inline bool any(uint64x2_t mask) { return !_mm_testz_si128(mask, mask); }

#else
// Rounds to nearest, with nothing trapped and small numbers kept.
inline bool vector_ready() {
#if defined(_MSC_VER) && !defined(__clang__)
    const uint64_t control = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
#else
    uint64_t control;
    __asm__ volatile("mrs %0, fpcr" : "=r"(control));
#endif
    return !(control & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 | UINT64_C(3) << 22 |
                        UINT64_C(3) << 24 | UINT64_C(3)));
}

inline bool any(uint64x2_t mask) {
    return (vgetq_lane_u64(mask, 0) | vgetq_lane_u64(mask, 1)) != 0;
}
#endif

VECTOR_TARGET inline uint64x2_t magnitude(float64x2_t x) {
    return vandq_u64(vreinterpretq_u64_f64(x), vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
}

// Powers of two. The library is exact for them, and raises no flag.
VECTOR_TARGET inline uint64x2_t is_power_of_two(float64x2_t x) {
    return vceqzq_u64(vandq_u64(vreinterpretq_u64_f64(x), vdupq_n_u64(UINT64_C(0x000fffffffffffff))));
}

}  // namespace
#endif

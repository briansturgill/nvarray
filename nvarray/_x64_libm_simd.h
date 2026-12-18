#pragma once

#include <immintrin.h>
#ifdef _MSC_VER
#include <intrin.h>
#define NVARRAY_X64_LIBM_TARGET
#else
#define NVARRAY_X64_LIBM_TARGET __attribute__((target("avx2,fma")))
#endif
#include <cstdint>

// Two-lane operations used by the existing Arm-derived math polynomials.
// Keep the coefficients, range checks, scalar tails and fallback logic shared.
namespace nvarray_x64_libm_simd {
using float64x2_t = __m128d;
using uint64x2_t = __m128i;
using int64x2_t = __m128i;

static inline bool supported() {
#ifdef _MSC_VER
    static const bool available = [] {
        int features[4];
        __cpuid(features, 1);
        constexpr int required = (1 << 12) | (1 << 20) | (1 << 27) | (1 << 28);
        return (features[2] & required) == required && (_xgetbv(0) & 6) == 6;
    }();
    return available;
#else
    return __builtin_cpu_supports("avx2") && __builtin_cpu_supports("fma");
#endif
}

static inline bool default_mode() {
    // Round to nearest, masked exceptions, gradual underflow.
    return supported() && (_mm_getcsr() & 0xffc0) == 0x1f80;
}

NVARRAY_X64_LIBM_TARGET static inline __m128d vdupq_n_f64(double x) { return _mm_set1_pd(x); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vdupq_n_u64(uint64_t x) { return _mm_set1_epi64x(static_cast<int64_t>(x)); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vld1q_f64(const double *x) { return _mm_loadu_pd(x); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vld1q_dup_f64(const double *x) { return _mm_loaddup_pd(x); }
NVARRAY_X64_LIBM_TARGET static inline void vst1q_f64(double *x, __m128d a) { _mm_storeu_pd(x, a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vreinterpretq_f64_u64(__m128i x) { return _mm_castsi128_pd(x); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vreinterpretq_u64_f64(__m128d x) { return _mm_castpd_si128(x); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vreinterpretq_s64_f64(__m128d x) { return _mm_castpd_si128(x); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vreinterpretq_s64_u64(__m128i x) { return x; }
NVARRAY_X64_LIBM_TARGET static inline __m128i vreinterpretq_u64_s64(__m128i x) { return x; }
NVARRAY_X64_LIBM_TARGET static inline __m128d vaddq_f64(__m128d a, __m128d b) { return _mm_add_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vsubq_f64(__m128d a, __m128d b) { return _mm_sub_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vmulq_f64(__m128d a, __m128d b) { return _mm_mul_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vmulq_n_f64(__m128d a, double b) { return _mm_mul_pd(a, _mm_set1_pd(b)); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vdivq_f64(__m128d a, __m128d b) { return _mm_div_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vsqrtq_f64(__m128d a) { return _mm_sqrt_pd(a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vabsq_f64(__m128d a) { return _mm_andnot_pd(_mm_set1_pd(-0.0), a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vnegq_f64(__m128d a) { return _mm_xor_pd(_mm_set1_pd(-0.0), a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vfmaq_f64(__m128d a, __m128d b, __m128d c) { return _mm_fmadd_pd(b, c, a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vfmaq_n_f64(__m128d a, __m128d b, double c) { return _mm_fmadd_pd(b, _mm_set1_pd(c), a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vfmsq_f64(__m128d a, __m128d b, __m128d c) { return _mm_fnmadd_pd(b, c, a); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vfmsq_n_f64(__m128d a, __m128d b, double c) { return _mm_fnmadd_pd(b, _mm_set1_pd(c), a); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vandq_u64(__m128i a, __m128i b) { return _mm_and_si128(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vorrq_u64(__m128i a, __m128i b) { return _mm_or_si128(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i veorq_u64(__m128i a, __m128i b) { return _mm_xor_si128(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vbicq_u64(__m128i a, __m128i b) { return _mm_andnot_si128(b, a); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vaddq_u64(__m128i a, __m128i b) { return _mm_add_epi64(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vsubq_u64(__m128i a, __m128i b) { return _mm_sub_epi64(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vceqq_u64(__m128i a, __m128i b) { return _mm_cmpeq_epi64(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vceqzq_u64(__m128i a) { return _mm_cmpeq_epi64(a, _mm_setzero_si128()); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcgtq_u64(__m128i a, __m128i b) {
    const __m128i sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    return _mm_cmpgt_epi64(_mm_xor_si128(a, sign), _mm_xor_si128(b, sign));
}
NVARRAY_X64_LIBM_TARGET static inline __m128i vcltq_u64(__m128i a, __m128i b) { return vcgtq_u64(b, a); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcltzq_s64(__m128i a) { return _mm_cmpgt_epi64(_mm_setzero_si128(), a); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vtstq_u64(__m128i a, __m128i b) {
    return _mm_xor_si128(vceqzq_u64(vandq_u64(a, b)), vdupq_n_u64(UINT64_MAX));
}
NVARRAY_X64_LIBM_TARGET static inline __m128i vceqq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpeq_pd(a, b)); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vceqzq_f64(__m128d a) { return vceqq_f64(a, _mm_setzero_pd()); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcgeq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpge_pd(a, b)); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcgtq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmpgt_pd(a, b)); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcleq_f64(__m128d a, __m128d b) { return _mm_castpd_si128(_mm_cmple_pd(a, b)); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vcltzq_f64(__m128d a) { return _mm_castpd_si128(_mm_cmplt_pd(a, _mm_setzero_pd())); }
NVARRAY_X64_LIBM_TARGET static inline __m128i vbslq_u64(__m128i mask, __m128i a, __m128i b) {
    return _mm_or_si128(_mm_and_si128(mask, a), _mm_andnot_si128(mask, b));
}
NVARRAY_X64_LIBM_TARGET static inline __m128d vbslq_f64(__m128i mask, __m128d a, __m128d b) {
    return _mm_castsi128_pd(vbslq_u64(mask, _mm_castpd_si128(a), _mm_castpd_si128(b)));
}
NVARRAY_X64_LIBM_TARGET static inline uint64_t vgetq_lane_u64(__m128i a, int lane) {
    return static_cast<uint64_t>(_mm_cvtsi128_si64(lane ? _mm_unpackhi_epi64(a, a) : a));
}
NVARRAY_X64_LIBM_TARGET static inline double vgetq_lane_f64(__m128d a, int lane) {
    return _mm_cvtsd_f64(lane ? _mm_unpackhi_pd(a, a) : a);
}
NVARRAY_X64_LIBM_TARGET static inline __m128i vsetq_lane_u64(uint64_t value, __m128i a, int lane) {
    const __m128i b = _mm_cvtsi64_si128(static_cast<int64_t>(value));
    return lane ? _mm_unpacklo_epi64(a, b) : _mm_unpacklo_epi64(b, _mm_unpackhi_epi64(a, a));
}
NVARRAY_X64_LIBM_TARGET static inline __m128d vsetq_lane_f64(double value, __m128d a, int lane) {
    const __m128d b = _mm_set_sd(value);
    return lane ? _mm_unpacklo_pd(a, b) : _mm_move_sd(a, b);
}
NVARRAY_X64_LIBM_TARGET static inline __m128d vuzp1q_f64(__m128d a, __m128d b) { return _mm_unpacklo_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vuzp2q_f64(__m128d a, __m128d b) { return _mm_unpackhi_pd(a, b); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vextq_f64(__m128d a, __m128d b, int lane) { return lane ? _mm_shuffle_pd(a, b, 1) : a; }
NVARRAY_X64_LIBM_TARGET static inline __m128i vshlq_n_u64(__m128i a, int shift) {
    return _mm_sll_epi64(a, _mm_cvtsi32_si128(shift));
}
NVARRAY_X64_LIBM_TARGET static inline __m128i vshrq_n_s64(__m128i a, int shift) {
    const __m128i sign = vcltzq_s64(a);
    return _mm_or_si128(_mm_srl_epi64(a, _mm_cvtsi32_si128(shift)),
                        _mm_sll_epi64(sign, _mm_cvtsi32_si128(64 - shift)));
}
// All integer conversions in the screened math kernels are bounded exponents
// or small range-reduction integers; SSE's 32-bit conversions are sufficient.
NVARRAY_X64_LIBM_TARGET static inline __m128d vcvtq_f64_s64(__m128i a) {
    return _mm_cvtepi32_pd(_mm_shuffle_epi32(a, _MM_SHUFFLE(2, 0, 2, 0)));
}
NVARRAY_X64_LIBM_TARGET static inline __m128i vcvtq_s64_f64(__m128d a) { return _mm_cvtepi32_epi64(_mm_cvttpd_epi32(a)); }
NVARRAY_X64_LIBM_TARGET static inline __m128d vrndq_f64(__m128d a) {
    return _mm_round_pd(a, _MM_FROUND_TO_ZERO | _MM_FROUND_NO_EXC);
}
NVARRAY_X64_LIBM_TARGET static inline __m128d vrndaq_f64(__m128d a) {
    const __m128d truncated = vrndq_f64(a);
    const __m128d fraction = vabsq_f64(_mm_sub_pd(a, truncated));
    const __m128d unit = _mm_or_pd(_mm_and_pd(a, _mm_set1_pd(-0.0)), _mm_set1_pd(1.0));
    return _mm_blendv_pd(truncated, _mm_add_pd(truncated, unit), _mm_cmpge_pd(fraction, _mm_set1_pd(0.5)));
}
}

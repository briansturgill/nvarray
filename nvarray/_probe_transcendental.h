#pragma once
#include <stddef.h>
#include <stdint.h>
#include <string.h>

enum { NVARRAY_LIBM_CACHE_SLOTS = 512 };

static inline size_t nvarray_libm_cache_index(uint64_t bits) {
    const uint64_t hash = (bits ^ (bits >> 33)) * UINT64_C(0xff51afd7ed558ccd);
    return (hash ^ (hash >> 33)) & (NVARRAY_LIBM_CACHE_SLOTS - 1);
}

#if (defined(__GNUC__) || defined(__clang__)) && (defined(__aarch64__) || defined(__SSE2__))
#define NVARRAY_RESULT_CACHE 1

struct nvarray_cache_entry { uint64_t bits; double result; };

union nvarray_result_cache {
    uint64_t keys[NVARRAY_LIBM_CACHE_SLOTS];
    struct nvarray_cache_entry entries[NVARRAY_LIBM_CACHE_SLOTS];
};

static inline int nvarray_cache_fp_supported(void) {
#if defined(__aarch64__)
    uint64_t fpcr;
    __asm__ volatile("mrs %0, fpcr" : "=r"(fpcr));
    return !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                     UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)));
#else
    uint32_t mxcsr;
    uint16_t x87;
    __asm__ volatile("stmxcsr %0" : "=m"(mxcsr));
    __asm__ volatile("fnstcw %0" : "=m"(x87));
    // Require masked exceptions and nearest rounding on both units.
    // The SSE mask also excludes flush-to-zero and denormals-are-zero.
    return (mxcsr & UINT32_C(0xffc0)) == UINT32_C(0x1f80) &&
           (x87 & UINT16_C(0xc3f)) == UINT16_C(0x3f);
#endif
}

static inline unsigned nvarray_cache_repeats(const double *source, ptrdiff_t step,
                                              ptrdiff_t size, uint64_t mask, uint64_t *keys) {
    unsigned repeats = 0;
    for (ptrdiff_t i = 0; i < size; ++i) {
        uint64_t bits;
        memcpy(&bits, source + i * step, sizeof(bits));
        bits &= mask;
        size_t slot = nvarray_libm_cache_index(bits);
        repeats += keys[slot] == bits;
        keys[slot] = bits;
    }
    return repeats;
}

static inline int nvarray_cache_has_repeats(const double *source, ptrdiff_t size,
                                            ptrdiff_t step, uint64_t mask,
                                            union nvarray_result_cache *cache) {
    if (size < 512 || (step != 1 && step != -1) || !nvarray_cache_fp_supported()) return 0;
    // Two short samples limit the probe cost for arrays with mostly distinct values.
    const ptrdiff_t sample = size < 4096 ? 32 : 128;
    memset(cache->keys, 0xff, sizeof(cache->keys));
    unsigned repeats = nvarray_cache_repeats(source, step, sample, mask, cache->keys);
    repeats += nvarray_cache_repeats(source + (size - sample) * step, step, sample, mask, cache->keys);
    return repeats >= (sample == 32 ? 8u : 80u);
}
#endif

#ifdef __cplusplus
extern "C" {
#endif
int nvarray_reference_common_kernels(void);
double nvarray_reference_log(double x);
double nvarray_reference_log10(double x);
double nvarray_reference_log2(double x);
double nvarray_reference_log1p(double x);
double nvarray_reference_exp(double x);
double nvarray_reference_expm1(double x);
double nvarray_reference_asin(double x);
double nvarray_reference_asinh(double x);
double nvarray_reference_atan(double x);
double nvarray_reference_sinh(double x);
double nvarray_reference_acos(double x);
double nvarray_reference_atan2(double x, double y);
void nvarray_reference_atan2_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep);
double nvarray_reference_pow(double x, double y);
void nvarray_reference_pow_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep);
void nvarray_reference_unary_apply(const double *x, double *out, ptrdiff_t size,
                                  ptrdiff_t step, int op);
#ifdef __cplusplus
}
#endif

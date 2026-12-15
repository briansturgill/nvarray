// Build the same CORE-MATH tangent with hardware FMA for native x86-64.
// The caller checks AVX2, FMA, and OS support for saving YMM registers.
#if !defined(NVARRAY_COMMON_KERNELS) && defined(__x86_64__) && \
    (defined(__GNUC__) || defined(__clang__))
#include <stdint.h>
#include <inttypes.h>
#include <fenv.h>
#include <errno.h>

#if defined(__clang__)
#pragma clang attribute push(__attribute__((target("avx2,fma"))), apply_to=function)
#else
#pragma GCC push_options
#pragma GCC target("avx2,fma")
#endif

#define cr_tan nvarray_cr_tan_fma
#include "_probe_core_tan.c"
#undef cr_tan

#if defined(__clang__)
#pragma clang attribute pop
#else
#pragma GCC pop_options
#endif
#endif

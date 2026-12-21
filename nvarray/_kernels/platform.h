#pragma once

#ifndef NVARRAY_COMMON_KERNELS
#define NVARRAY_COMMON_KERNELS 0
#endif

#if !NVARRAY_COMMON_KERNELS && defined(__aarch64__) && defined(__ARM_NEON)
#define NVARRAY_ARM_NEON 1
#else
#define NVARRAY_ARM_NEON 0
#endif
#if !NVARRAY_COMMON_KERNELS && defined(_MSC_VER) && defined(_M_ARM64)
#define NVARRAY_MSVC_ARM64 1
#else
#define NVARRAY_MSVC_ARM64 0
#endif
#if !NVARRAY_COMMON_KERNELS && defined(_MSC_VER) && defined(_M_X64)
#define NVARRAY_MSVC_X64 1
#else
#define NVARRAY_MSVC_X64 0
#endif

#include <float.h>
#include <limits>
#include <math.h>
#if defined(__APPLE__) && defined(__MACH__)
#include <TargetConditionals.h>
#endif
#if defined(__APPLE__) && defined(__MACH__) && TARGET_OS_OSX && \
    NVARRAY_ARM_NEON && \
    defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ && \
    FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024 && __SIZEOF_DOUBLE__ == 8
#define NVARRAY_DARWIN_ARM64 1
#else
#define NVARRAY_DARWIN_ARM64 0
#endif
#if defined(__STDC_IEC_559__) && defined(__FLOAT_WORD_ORDER__) && \
    defined(__BYTE_ORDER__) && __FLOAT_WORD_ORDER__ == __BYTE_ORDER__ && \
    FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
#define NVARRAY_IEEE_BINARY64 1
#elif defined(__clang__) && (defined(__linux__) || defined(__FreeBSD__) || \
    (defined(__APPLE__) && defined(__MACH__) && TARGET_OS_OSX && defined(__aarch64__))) && \
    (defined(__aarch64__) || defined(__x86_64__)) && defined(__BYTE_ORDER__) && \
    __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ && __SIZEOF_DOUBLE__ == 8 && \
    FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
// Clang can omit __FLOAT_WORD_ORDER__ on these little-endian targets.
static_assert(std::numeric_limits<double>::is_iec559, "expected IEEE binary64");
#define NVARRAY_IEEE_BINARY64 1
#elif defined(_MSC_VER) && (defined(_M_X64) || defined(_M_ARM64)) && \
    FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
/* MSVC does not define __STDC_IEC_559__ or the byte-order macros, but
   x64 and ARM64 Windows use little-endian IEEE binary64 throughout. */
#define NVARRAY_IEEE_BINARY64 1
#else
#define NVARRAY_IEEE_BINARY64 0
#endif
#define NVARRAY_MSVC_SCALAR_LIBM (NVARRAY_MSVC_X64 || NVARRAY_MSVC_ARM64)
#if !NVARRAY_COMMON_KERNELS && (defined(_M_X64) || defined(__x86_64__)) && NVARRAY_IEEE_BINARY64
/* SSE2 is part of the x86-64 baseline on every toolchain. */
#define NVARRAY_X64_SSE2 1
#include <emmintrin.h>
#include <fenv.h>
#else
#define NVARRAY_X64_SSE2 0
#endif

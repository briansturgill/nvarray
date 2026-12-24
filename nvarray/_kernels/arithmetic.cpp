#include "arithmetic.h"
#include "platform.h"
#include "boolean_masks.h"
#include <algorithm>
#include <cmath>
#include <cfenv>
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
#include <arm_neon.h>
#endif
#if NVARRAY_X64_SSE2
#include "avx2.h"
#include "../_x64_libm_simd.h"
#endif

Py_NO_INLINE void nvarray_xor_three_truth_int64(
        const int64_t *source, unsigned char *target, Py_ssize_t size,
        bool first, bool second, bool third) noexcept {
    for (Py_ssize_t i = 0; i < size; i += 3) {
        target[i] = (source[i] != 0) != first;
        target[i + 1] = (source[i + 1] != 0) != second;
        target[i + 2] = (source[i + 2] != 0) != third;
    }
}

template <int mode, bool contiguous>
static void nvarray_scalar_power_loop(const double *source, double *out,
                                       Py_ssize_t size, Py_ssize_t stride) noexcept {
    const Py_ssize_t step = contiguous ? 1 : stride;
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double value = source[i * step];
        if (mode == 3) out[i] = value * value;
        else if (mode == 4) out[i] = 1.0 / value;
        else out[i] = std::sqrt(value);
    }
}

// Keep the selected arithmetic out of the branch that chooses the exponent.
// Clang can otherwise execute unselected operations and set warning flags.
template <int mode>
Py_NO_INLINE static void nvarray_scalar_power_mode(const double *source, double *out,
                                                    Py_ssize_t size, Py_ssize_t step) noexcept {
    if (step == 1) nvarray_scalar_power_loop<mode, true>(source, out, size, step);
    else nvarray_scalar_power_loop<mode, false>(source, out, size, step);
}

void nvarray_scalar_power_arithmetic(const double *source, double *out,
                                            Py_ssize_t size, Py_ssize_t step,
                                            int mode) noexcept {
    if (mode == 3) nvarray_scalar_power_mode<3>(source, out, size, step);
    else if (mode == 4) nvarray_scalar_power_mode<4>(source, out, size, step);
    else nvarray_scalar_power_mode<5>(source, out, size, step);
}

template<int op, bool reverse>
static inline auto nvarray_row_arithmetic_value(double x, double y) noexcept {
    if constexpr (op == 0) return x + y;
    else if constexpr (op == 1) return reverse ? y - x : x - y;
    else if constexpr (op == 2) return x * y;
    else if constexpr (op == 3) return reverse ? y / x : x / y;
    else if constexpr (op == 8) return x < y;
    else if constexpr (op == 9) return x <= y;
    else if constexpr (op == 10) return x == y;
    else if constexpr (op == 11) return x != y;
    else if constexpr (op == 12) return x > y;
    else if constexpr (op == 13) return x >= y;
    else {
        uint64_t xbits, ybits;
        std::memcpy(&xbits, &x, sizeof(xbits));
        std::memcpy(&ybits, &y, sizeof(ybits));
        const bool a = (xbits & UINT64_C(0x7fffffffffffffff)) != 0;
        const bool b = (ybits & UINT64_C(0x7fffffffffffffff)) != 0;
        if constexpr (op == 20) return a & b;
        else if constexpr (op == 21) return a | b;
        else return a != b;
    }
}

#if NVARRAY_X64_SSE2
template<int op>
static inline __m128d nvarray_pair_comparison(__m128d a, __m128d b) noexcept {
    if constexpr (op == 8) return _mm_cmplt_pd(a, b);
    else if constexpr (op == 9) return _mm_cmple_pd(a, b);
    else if constexpr (op == 10) return _mm_cmpeq_pd(a, b);
    else if constexpr (op == 11) return _mm_cmpneq_pd(a, b);
    else if constexpr (op == 12) return _mm_cmpgt_pd(a, b);
    else if constexpr (op == 13) return _mm_cmpge_pd(a, b);
    else {
        const auto magnitude = _mm_set1_epi64x(INT64_MAX);
        const auto zero = _mm_setzero_si128();
        auto za = _mm_cmpeq_epi32(_mm_and_si128(_mm_castpd_si128(a), magnitude), zero);
        auto zb = _mm_cmpeq_epi32(_mm_and_si128(_mm_castpd_si128(b), magnitude), zero);
        za = _mm_and_si128(za, _mm_shuffle_epi32(za, _MM_SHUFFLE(2, 3, 0, 1)));
        zb = _mm_and_si128(zb, _mm_shuffle_epi32(zb, _MM_SHUFFLE(2, 3, 0, 1)));
        if constexpr (op == 20)
            return _mm_castsi128_pd(_mm_xor_si128(_mm_or_si128(za, zb), _mm_set1_epi32(-1)));
        else if constexpr (op == 21)
            return _mm_castsi128_pd(_mm_xor_si128(_mm_and_si128(za, zb), _mm_set1_epi32(-1)));
        else
            return _mm_castsi128_pd(_mm_xor_si128(za, zb));
    }
}
#elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
template<int op>
static inline uint64x2_t nvarray_pair_comparison(float64x2_t a, float64x2_t b) noexcept {
    if constexpr (op == 8) return vcltq_f64(a, b);
    else if constexpr (op == 9) return vcleq_f64(a, b);
    else if constexpr (op == 10) return vceqq_f64(a, b);
    else if constexpr (op == 11) return vreinterpretq_u64_u32(vmvnq_u32(vreinterpretq_u32_u64(vceqq_f64(a, b))));
    else if constexpr (op == 12) return vcgtq_f64(a, b);
    else if constexpr (op == 13) return vcgeq_f64(a, b);
    else {
        const auto magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const auto za = vceqzq_u64(vandq_u64(vreinterpretq_u64_f64(a), magnitude));
        const auto zb = vceqzq_u64(vandq_u64(vreinterpretq_u64_f64(b), magnitude));
        if constexpr (op == 20)
            return vreinterpretq_u64_u32(vmvnq_u32(vreinterpretq_u32_u64(vorrq_u64(za, zb))));
        else if constexpr (op == 21)
            return vreinterpretq_u64_u32(vmvnq_u32(vreinterpretq_u32_u64(vandq_u64(za, zb))));
        else
            return veorq_u64(za, zb);
    }
}
#endif

#if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
template<int op, bool scalar, int width = 0>
static inline void nvarray_paired_compare_block(
        const double *left, const double *right, unsigned char *target,
        Py_ssize_t size, Py_ssize_t target_step = 1) noexcept {
    const Py_ssize_t count = width ? width : size;
    Py_ssize_t i = 0;
#if NVARRAY_X64_SSE2
    const auto bound = scalar ? _mm_set1_pd(*right) : _mm_setzero_pd();
    for (; i + 7 < count; i += 8) {
        __m128 masks[4];
        for (int j = 0; j < 4; ++j) {
            const auto a = _mm_loadu_pd(left + i + 2*j);
            const auto b = scalar ? bound : _mm_loadu_pd(right + i + 2*j);
            masks[j] = _mm_castpd_ps(nvarray_pair_comparison<op>(a, b));
        }
        const auto bytes = _mm_and_si128(nvarray_pack_double_masks_sse2(masks), _mm_set1_epi8(1));
        if (target_step == 1) {
            _mm_storel_epi64(reinterpret_cast<__m128i *>(target + i), bytes);
        } else {
            unsigned char packed[8];
            _mm_storel_epi64(reinterpret_cast<__m128i *>(packed), bytes);
            for (int j = 0; j < 8; ++j) target[(i+j)*target_step] = packed[j];
        }
    }
    for (; i + 1 < count; i += 2) {
        const auto a = _mm_loadu_pd(left + i);
        const auto b = scalar ? bound : _mm_loadu_pd(right + i);
        const unsigned mask = _mm_movemask_pd(nvarray_pair_comparison<op>(a, b));
        target[i*target_step] = mask & 1;
        target[(i+1)*target_step] = mask >> 1;
    }
#else
    const auto bound = scalar ? vdupq_n_f64(*right) : vdupq_n_f64(0.0);
    for (; i + 7 < count; i += 8) {
        uint64x2_t masks[4];
        for (int j = 0; j < 4; ++j) {
            const auto a = vld1q_f64(left + i + 2*j);
            const auto b = scalar ? bound : vld1q_f64(right + i + 2*j);
            masks[j] = nvarray_pair_comparison<op>(a, b);
        }
        if (target_step == 1)
            nvarray_store_bool_masks(target + i, masks);
        else if (target_step == -1)
            nvarray_store_bool_masks<true>(target - i - 7, masks);
        else {
            unsigned char packed[8];
            nvarray_store_bool_masks(packed, masks);
            for (int j = 0; j < 8; ++j) target[(i+j)*target_step] = packed[j];
        }
    }
    for (; i + 1 < count; i += 2) {
        const auto a = vld1q_f64(left + i);
        const auto b = scalar ? bound : vld1q_f64(right + i);
        const auto mask = nvarray_pair_comparison<op>(a, b);
        target[i*target_step] = vgetq_lane_u64(mask, 0) & 1;
        target[(i+1)*target_step] = vgetq_lane_u64(mask, 1) & 1;
    }
#endif
    if (i < count)
        target[i*target_step] = nvarray_row_arithmetic_value<op, false>(
            left[i], right[scalar ? 0 : i]);
}
#endif

template<int width, int op, bool reverse = false, bool column = false>
static inline void nvarray_repeated_row_loop(
        const double *source, double *target, const double *values, Py_ssize_t size) {
    Py_ssize_t row = 0;
    for (Py_ssize_t i = 0; i < size; i += width, ++row) {
        for (int j = 0; j < width; ++j) {
            const double x = source[column ? row : i + j];
            target[i + j] = nvarray_row_arithmetic_value<op, reverse>(x, values[j]);
        }
    }
}

template<int width, bool column>
static inline void nvarray_repeated_row_dispatch(
        const double *source, double *target, const double *values,
        Py_ssize_t size, int op, bool reverse) {
    switch (op) {
    case 0: nvarray_repeated_row_loop<width, 0, false, column>(source, target, values, size); break;
    case 1:
        if (reverse) nvarray_repeated_row_loop<width, 1, true, column>(source, target, values, size);
        else nvarray_repeated_row_loop<width, 1, false, column>(source, target, values, size);
        break;
    case 2: nvarray_repeated_row_loop<width, 2, false, column>(source, target, values, size); break;
    default:
        if (reverse) nvarray_repeated_row_loop<width, 3, true, column>(source, target, values, size);
        else nvarray_repeated_row_loop<width, 3, false, column>(source, target, values, size);
    }
}

Py_NO_INLINE void nvarray_repeated_row_arithmetic(
        const double *source, double *target, const double *values,
        Py_ssize_t size, Py_ssize_t width, int op, bool reverse, bool column) noexcept {
    if (column) {
        switch (width) {
        case 2: nvarray_repeated_row_dispatch<2, true>(source, target, values, size, op, reverse); break;
        case 3: nvarray_repeated_row_dispatch<3, true>(source, target, values, size, op, reverse); break;
        case 4: nvarray_repeated_row_dispatch<4, true>(source, target, values, size, op, reverse); break;
        }
        return;
    }
    switch (width) {
    case 2: nvarray_repeated_row_dispatch<2, false>(source, target, values, size, op, reverse); break;
    case 3: nvarray_repeated_row_dispatch<3, false>(source, target, values, size, op, reverse); break;
    case 4: nvarray_repeated_row_dispatch<4, false>(source, target, values, size, op, reverse); break;
    }
}

#if NVARRAY_X64_SSE2
template<bool reverse>
#if defined(_MSC_VER)
__declspec(noinline)
#else
__attribute__((target("avx2"), noinline))
#endif
static void nvarray_packed_division_avx2(
        const double *source, const double *divisors, double *target,
        Py_ssize_t size, Py_ssize_t target_step) noexcept {
    Py_ssize_t i = 0;
    for (; i + 3 < size; i += 4) {
        const auto x = _mm256_loadu_pd(source + i), y = _mm256_loadu_pd(divisors + i);
        const auto quotient = reverse ? _mm256_div_pd(y, x) : _mm256_div_pd(x, y);
        if (target_step == 1) {
            _mm256_storeu_pd(target + i, quotient);
        } else if (target_step == -1) {
            _mm256_storeu_pd(target - i - 3, _mm256_permute4x64_pd(quotient, 0x1b));
        } else {
            const auto low = _mm256_castpd256_pd128(quotient);
            const auto high = _mm256_extractf128_pd(quotient, 1);
            _mm_store_sd(target + i * target_step, low);
            _mm_storeh_pd(target + (i + 1) * target_step, low);
            _mm_store_sd(target + (i + 2) * target_step, high);
            _mm_storeh_pd(target + (i + 3) * target_step, high);
        }
    }
#if defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    for (; i < size; ++i)
        target[i * target_step] = nvarray_row_arithmetic_value<3, reverse>(source[i], divisors[i]);
}
#endif

#if NVARRAY_X64_SSE2
#if defined(_MSC_VER)
__declspec(noinline)
#else
__attribute__((target("avx2"), noinline))
#endif
static bool nvarray_column_division_avx2(
        const double *source, double *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t value_row) noexcept {
    const unsigned before = _mm_getcsr();
    const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
    const auto zero = _mm256_setzero_si256();
    auto rejected = zero;
    bool scalar_zero = false;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double scalar = values[row * value_row];
        const auto bound = _mm256_set1_pd(scalar);
        const double *src = source + row * width;
        double *dst = target + row * width;
        Py_ssize_t i = 0;
        for (; i + 3 < width; i += 4) {
            const auto x = _mm256_loadu_pd(src + i);
            rejected = _mm256_or_si256(rejected, _mm256_cmpeq_epi64(
                _mm256_and_si256(_mm256_castpd_si256(x), magnitude), zero));
            _mm256_storeu_pd(dst + i, _mm256_div_pd(bound, x));
        }
        for (; i < width; ++i) {
            scalar_zero |= src[i] == 0.0;
            dst[i] = scalar / src[i];
        }
    }
    const bool success = !scalar_zero && !_mm256_movemask_epi8(rejected);
#if defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    if (!success) _mm_setcsr(before);
    return success;
}

template<int op>
#if defined(_MSC_VER)
__declspec(noinline)
#else
__attribute__((target("avx2"), noinline))
#endif
static bool nvarray_column_compare_avx2(
        const double *source, unsigned char *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t value_row) noexcept {
    constexpr int predicate = op == 8 ? _CMP_LT_OS : op == 9 ? _CMP_LE_OS :
        op == 10 ? _CMP_EQ_OQ : op == 11 ? _CMP_NEQ_UQ :
        op == 12 ? _CMP_GT_OS : _CMP_GE_OS;
    const unsigned before = _mm_getcsr();
    auto rejected = _mm256_setzero_pd();
    bool scalar_nan = false;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double scalar = values[row * value_row];
        const auto bound = _mm256_set1_pd(scalar);
        scalar_nan |= std::isnan(scalar);
        const double *src = source + row * width;
        unsigned char *dst = target + row * width;
        Py_ssize_t i = 0;
        for (; i + 7 < width; i += 8) {
            const auto x = _mm256_loadu_pd(src + i), y = _mm256_loadu_pd(src + i + 4);
            rejected = _mm256_or_pd(rejected, _mm256_cmp_pd(x, y, _CMP_UNORD_Q));
            const auto a = _mm256_cmp_pd(x, bound, predicate);
            const auto b = _mm256_cmp_pd(y, bound, predicate);
            const __m128 masks[4] = {
                _mm_castpd_ps(_mm256_castpd256_pd128(a)), _mm_castpd_ps(_mm256_extractf128_pd(a, 1)),
                _mm_castpd_ps(_mm256_castpd256_pd128(b)), _mm_castpd_ps(_mm256_extractf128_pd(b, 1))};
            const auto bytes = _mm_and_si128(nvarray_pack_double_masks_sse2(masks), _mm_set1_epi8(1));
            _mm_storel_epi64(reinterpret_cast<__m128i*>(dst + i), bytes);
        }
        if (i + 3 < width) {
            const auto x = _mm256_loadu_pd(src + i);
            rejected = _mm256_or_pd(rejected, _mm256_cmp_pd(x, x, _CMP_UNORD_Q));
            const unsigned mask = _mm256_movemask_pd(_mm256_cmp_pd(x, bound, predicate));
            const uint32_t bytes = (mask * UINT32_C(0x00204081)) & UINT32_C(0x01010101);
            std::memcpy(dst + i, &bytes, sizeof(bytes));
            i += 4;
        }
        for (; i < width; ++i) {
            scalar_nan |= std::isnan(src[i]);
            dst[i] = nvarray_row_arithmetic_value<op, false>(src[i], scalar);
        }
    }
    const bool success = !scalar_nan && !_mm256_movemask_pd(rejected);
#if defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    if (!success) _mm_setcsr(before);
    return success;
}
#endif

template<int width>
static bool nvarray_column_division_checked(
        const double *source, double *__restrict target, const double *values,
        Py_ssize_t rows, Py_ssize_t value_row) noexcept {
    fenv_t saved;
    if (fegetenv(&saved) != 0) return false;
    unsigned rejected = 0;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double bound = values[row * value_row];
        const double *src = source + row * width;
        double *dst = target + row * width;
        for (Py_ssize_t i = 0; i < width; ++i) {
            uint64_t bits;
            std::memcpy(&bits, src + i, sizeof(bits));
            rejected |= (bits & UINT64_C(0x7fffffffffffffff)) == 0;
            dst[i] = bound / src[i];
        }
    }
    if (rejected) {
        fesetenv(&saved);
        return false;
    }
    return true;
}

template<int width, int op>
static bool nvarray_column_compare_checked(
        const double *source, unsigned char *__restrict target, const double *values,
        Py_ssize_t rows, Py_ssize_t value_row) noexcept {
    constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
    constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
    fenv_t saved;
    if (fegetenv(&saved) != 0) return false;
    unsigned rejected = 0;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double bound = values[row * value_row];
        uint64_t bits;
        std::memcpy(&bits, &bound, sizeof(bits));
        rejected |= (bits & magnitude) > infinity;
        const double *src = source + row * width;
        unsigned char *dst = target + row * width;
        for (Py_ssize_t i = 0; i < width; ++i) {
            std::memcpy(&bits, src + i, sizeof(bits));
            rejected |= (bits & magnitude) > infinity;
            dst[i] = nvarray_row_arithmetic_value<op, false>(src[i], bound);
        }
    }
    if (rejected) {
        fesetenv(&saved);
        return false;
    }
    return true;
}

template<int width>
static bool nvarray_column_compare_checked_dispatch(
        const double *source, unsigned char *target, const double *values,
        Py_ssize_t rows, Py_ssize_t value_row, int op) noexcept {
    switch (op) {
    case 8: return nvarray_column_compare_checked<width, 8>(source, target, values, rows, value_row);
    case 9: return nvarray_column_compare_checked<width, 9>(source, target, values, rows, value_row);
    case 10: return nvarray_column_compare_checked<width, 10>(source, target, values, rows, value_row);
    case 11: return nvarray_column_compare_checked<width, 11>(source, target, values, rows, value_row);
    case 12: return nvarray_column_compare_checked<width, 12>(source, target, values, rows, value_row);
    case 13: return nvarray_column_compare_checked<width, 13>(source, target, values, rows, value_row);
    default: return false;
    }
}

bool nvarray_try_dense_column_broadcast(
        const double *source, void *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t value_row, int op) noexcept {
#if NVARRAY_X64_SSE2
    if (width >= 16 && nvarray_avx2_supported()) {
        if (op == 3)
            return nvarray_column_division_avx2(source, static_cast<double*>(target), values, rows, width, value_row);
        auto *bytes = static_cast<unsigned char*>(target);
        switch (op) {
        case 8: return nvarray_column_compare_avx2<8>(source, bytes, values, rows, width, value_row);
        case 9: return nvarray_column_compare_avx2<9>(source, bytes, values, rows, width, value_row);
        case 10: return nvarray_column_compare_avx2<10>(source, bytes, values, rows, width, value_row);
        case 11: return nvarray_column_compare_avx2<11>(source, bytes, values, rows, width, value_row);
        case 12: return nvarray_column_compare_avx2<12>(source, bytes, values, rows, width, value_row);
        case 13: return nvarray_column_compare_avx2<13>(source, bytes, values, rows, width, value_row);
        }
    }
#endif
    if (op == 3 && width >= 5 && width <= 9) {
        auto *out = static_cast<double*>(target);
        switch (width) {
        case 5: return nvarray_column_division_checked<5>(source, out, values, rows, value_row);
        case 6: return nvarray_column_division_checked<6>(source, out, values, rows, value_row);
        case 7: return nvarray_column_division_checked<7>(source, out, values, rows, value_row);
#if (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64) && !NVARRAY_DARWIN_ARM64
        case 8: return nvarray_column_division_checked<8>(source, out, values, rows, value_row);
        case 9: return nvarray_column_division_checked<9>(source, out, values, rows, value_row);
#endif
        }
    }
    if (op >= 8 && op <= 13) {
        auto *bytes = static_cast<unsigned char *>(target);
        switch (width) {
        case 5: return nvarray_column_compare_checked_dispatch<5>(source, bytes, values, rows, value_row, op);
        case 6: return nvarray_column_compare_checked_dispatch<6>(source, bytes, values, rows, value_row, op);
        case 7: return nvarray_column_compare_checked_dispatch<7>(source, bytes, values, rows, value_row, op);
        }
    }
    return false;
}

// A repeated row can be expanded once into a small block. Traversing that
// block as a single vector exposes contiguous loads and stores to
// the compiler even when the logical row is too short to vectorize.
template<int op, bool reverse, typename Output>
static void nvarray_block_repeated(
        const double *source, Output *__restrict target, const double *values,
        Py_ssize_t size, Py_ssize_t width) noexcept {
    double repeated[512];
    const Py_ssize_t block = (512 / width) * width;
    for (Py_ssize_t i = 0; i < block; i += width)
        std::memcpy(repeated + i, values, width * sizeof(double));
    for (Py_ssize_t base = 0; base < size; base += block) {
        const Py_ssize_t count = std::min(block, size - base);
        const double *src = source + base;
        Output *dst = target + base;
#if NVARRAY_X64_SSE2
        if constexpr (op == 3) {
            if (nvarray_avx2_supported()) {
                nvarray_packed_division_avx2<reverse>(src, repeated, dst, count, 1);
                continue;
            }
        }
#endif
#if NVARRAY_X64_SSE2 || NVARRAY_MSVC_ARM64
        if constexpr (op >= 8) {
            nvarray_paired_compare_block<op, false>(src, repeated, dst, count);
            continue;
        }
#endif
        for (Py_ssize_t i = 0; i < count; ++i)
            dst[i] = nvarray_row_arithmetic_value<op, reverse>(src[i], repeated[i]);
    }
}

template<int op, bool reverse>
Py_NO_INLINE static void nvarray_block_arithmetic(
        const double *source, double *target, const double *values,
        Py_ssize_t size, Py_ssize_t width) noexcept {
    nvarray_block_repeated<op, reverse>(source, target, values, size, width);
}

// Unlike the disjoint broadcast loop, read and write the matrix through
// one pointer. Group short rows so the compiler can divide consecutive
// elements without deinterleaving and reinterleaving the matrix.
template<int width, int group = 1>
static void divide_column_rows(double *__restrict data, const double *divisors,
                               Py_ssize_t rows, Py_ssize_t columns) noexcept {
    const Py_ssize_t count = width ? width : columns;
    Py_ssize_t row = 0;
    if constexpr (group > 1) {
        for (; row <= rows - group; row += group) {
            for (int r = 0; r < group; ++r) {
                const double divisor = divisors[row + r];
                for (int i = 0; i < width; ++i)
                    data[(row + r) * width + i] /= divisor;
            }
        }
    }
    for (; row < rows; ++row) {
        const double divisor = divisors[row];
        for (Py_ssize_t i = 0; i < count; ++i)
            data[row * count + i] /= divisor;
    }
}

void nvarray_divide_inplace_column(double *data, const double *divisors,
                                   Py_ssize_t rows, Py_ssize_t width) noexcept {
    switch (width) {
    case 2: return divide_column_rows<2>(data, divisors, rows, width);
    case 3: return divide_column_rows<3, 2>(data, divisors, rows, width);
    case 4: return divide_column_rows<4, 2>(data, divisors, rows, width);
    case 5: return divide_column_rows<5, 2>(data, divisors, rows, width);
    case 6: return divide_column_rows<6>(data, divisors, rows, width);
    case 7: return divide_column_rows<7, 2>(data, divisors, rows, width);
    case 8: return divide_column_rows<8>(data, divisors, rows, width);
    case 9: return divide_column_rows<9, 2>(data, divisors, rows, width);
    default: return divide_column_rows<0>(data, divisors, rows, width);
    }
}

template<int width, bool blocked, typename Output, typename Binary>
static inline void nvarray_dense_column_rows(
        const double *source, Output *__restrict target, const double *values,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row,
        Py_ssize_t value_row, Py_ssize_t target_row, Binary operation) noexcept {
    const Py_ssize_t count = width ? width : columns;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *src = source + row * source_row;
        Output *dst = target + row * target_row;
        const double bound = values[row * value_row];
        Py_ssize_t j = 0;
        if constexpr (!width && blocked) {
            // A fixed inner block gives the compiler a vectorizable span
            // without specializing each possible matrix width.
            for (; j <= count - 8; j += 8) {
                for (int k = 0; k < 8; ++k)
                    dst[j + k] = operation(src[j + k], bound);
            }
        }
        for (; j < count; ++j)
            dst[j] = operation(src[j], bound);
    }
}

// Walk the physical matrix in contiguous order and compute one bounded
// result block at a time before writing a noncontiguous destination.
template<int op, bool reverse, typename Output>
static void nvarray_block_repeated_strided(
        const double *source, Output *__restrict target, const double *values,
        Py_ssize_t size, Py_ssize_t width, Py_ssize_t source_step,
        Py_ssize_t target_step) noexcept {
    double repeated[512];
    Output results[512];
    const Py_ssize_t block = (512 / width) * width;
    for (Py_ssize_t j = 0; j < width; ++j)
        repeated[j] = values[source_step == 1 ? j : width - j - 1];
    for (Py_ssize_t i = width; i < block; i += width)
        std::memcpy(repeated + i, repeated, width * sizeof(double));
    if (source_step == -1) {
        source -= size - 1;
        target += (size - 1) * target_step;
        target_step = -target_step;
    }
    for (Py_ssize_t base = 0; base < size; base += block) {
        const Py_ssize_t count = std::min(block, size - base);
        const double *src = source + base;
        Output *dst = target + base * target_step;
#if NVARRAY_X64_SSE2
        if constexpr (op == 3) {
            if (nvarray_avx2_supported()) {
                nvarray_packed_division_avx2<reverse>(src, repeated, dst, count, target_step);
                continue;
            }
        }
#endif
#if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if constexpr (op >= 8) {
            nvarray_paired_compare_block<op, false>(src, repeated, dst, count, target_step);
            continue;
        }
#endif
        for (Py_ssize_t i = 0; i < count; ++i)
            results[i] = nvarray_row_arithmetic_value<op, reverse>(src[i], repeated[i]);
        if (target_step == -1) {
            for (Py_ssize_t i = 0; i < count; ++i) dst[-i] = results[i];
        } else {
            for (Py_ssize_t i = 0; i < count; ++i) dst[i * target_step] = results[i];
        }
    }
}

template<int op>
static void nvarray_outer_logical(
        const double *column, unsigned char *__restrict target, const double *row_values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t column_step) noexcept {
    uint64_t packed[64] = {};
    auto *truth = reinterpret_cast<unsigned char*>(packed);
    for (Py_ssize_t j = 0; j < width; ++j)
        truth[j] = nvarray_row_arithmetic_value<20, false>(row_values[j], 1.0);
    const Py_ssize_t words = width / 8, tail = width % 8;
    for (Py_ssize_t i = 0; i < rows; ++i) {
        const bool value = nvarray_row_arithmetic_value<20, false>(column[i * column_step], 1.0);
        const uint64_t mask = (uint64_t(0) - uint64_t(value))
            & (op == 20 ? UINT64_MAX : UINT64_C(0x0101010101010101));
        unsigned char *dst = target + i * width;
        for (Py_ssize_t j = 0; j < words; ++j) {
            uint64_t word;
            if constexpr (op == 20) word = packed[j] & mask;
            else if constexpr (op == 21) word = packed[j] | mask;
            else word = packed[j] ^ mask;
            std::memcpy(dst + 8 * j, &word, sizeof(word));
        }
        if (tail) {
            uint64_t word;
            if constexpr (op == 20) word = packed[words] & mask;
            else if constexpr (op == 21) word = packed[words] | mask;
            else word = packed[words] ^ mask;
            auto *end = dst + 8 * words;
            const auto *bytes = reinterpret_cast<const unsigned char*>(&word);
            switch (tail) {
            case 1: std::memcpy(end, bytes, 1); break;
            case 2: std::memcpy(end, bytes, 2); break;
            case 3: std::memcpy(end, bytes, 3); break;
            case 4: std::memcpy(end, bytes, 4); break;
            case 5: std::memcpy(end, bytes, 5); break;
            case 6: std::memcpy(end, bytes, 6); break;
            default: std::memcpy(end, bytes, 7); break;
            }
        }
    }
}

template<int width, int op, bool reverse, typename Output>
static inline void nvarray_strided_row_loop(
        const double *source, Output *__restrict target, const double *values,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
    if (count <= 512 && rows * count >= 512 && source_column == 1
            && source_row == count && target_column == 1 && target_row == count
            && value_row == 0 && value_column == 1) {
        if constexpr (op < 4)
            nvarray_block_arithmetic<op, reverse>(source, target, values, rows * count, count);
        else
            nvarray_block_repeated<op, reverse>(source, target, values, rows * count, count);
        return;
    }
    if ((op >= 8
#if NVARRAY_X64_SSE2
            || (op == 3 && nvarray_avx2_supported())
#elif NVARRAY_MSVC_ARM64
            || (op == 3 && count > 4)
#elif NVARRAY_DARWIN_ARM64
            || (op == 3 && count > 4 && target_column == 1)
#endif
            ) && count <= 512 && rows * count >= 512
#if NVARRAY_X64_SSE2 && defined(__GNUC__) && !defined(__clang__)
            && (op < 8 || count > 4)
#endif
            && (source_column == 1 || source_column == -1)
            && source_row == count * source_column
            && target_row == count * target_column
            && value_row == 0 && value_column == 1) {
        nvarray_block_repeated_strided<op, reverse>(source, target, values,
            rows * count, count, source_column, target_column);
        return;
    }
    if (source_column == 1 && value_column == 0 && target_column == 1
            && source_row == count && target_row == count) {
#if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if constexpr (op >= 8) {
#if NVARRAY_X64_SSE2 && defined(__GNUC__) && !defined(__clang__)
            if (count > 4 || op < 20) {
#elif NVARRAY_ARM_NEON && defined(__GNUC__) && !defined(__clang__)
            if (count > 4 && op < 20) {
#else
            if (count > 4) {
#endif
                for (Py_ssize_t row = 0; row < rows; ++row)
                    nvarray_paired_compare_block<op, true, width>(
                        source + row * source_row, values + row * value_row,
                        target + row * target_row, count);
                return;
            }
        }
#endif
        const auto operation = [](double value, double bound) {
            return nvarray_row_arithmetic_value<op, reverse>(value, bound);
        };
#if NVARRAY_ARM_NEON && defined(__GNUC__) && !defined(__clang__)
        // GCC ARM64 benefits from explicit blocks for short generic rows.
        if (count >= 8 && (op < 20 || count < 16)) {
            nvarray_dense_column_rows<width, true>(source, target, values, rows, columns,
                source_row, value_row, target_row, operation);
            return;
        }
#elif NVARRAY_MSVC_ARM64
        if constexpr (op >= 20) {
            nvarray_dense_column_rows<width, true>(source, target, values, rows, columns,
                source_row, value_row, target_row, operation);
            return;
        }
#endif
#if (NVARRAY_ARM_NEON || NVARRAY_X64_SSE2) && defined(__GNUC__) && !defined(__clang__)
        if constexpr ((NVARRAY_ARM_NEON && op >= 20) || (NVARRAY_X64_SSE2 && op == 11)) {
            // Preserve GCC's faster dense logical and inequality loops.
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double *src = source + row * count;
                Output *dst = target + row * count;
                const double bound = values[row * value_row];
                for (Py_ssize_t j = 0; j < count; ++j)
                    dst[j] = nvarray_row_arithmetic_value<op, reverse>(src[j], bound);
            }
            return;
        }
#endif
        nvarray_dense_column_rows<width, false>(source, target, values, rows, columns,
            source_row, value_row, target_row, operation);
        return;
    }
    if (source_column == 0 && value_row == 0 && value_column == 1
            && target_column == 1 && target_row == count) {
        // The outer broadcast reads one scalar from the column per row.
        if constexpr (op >= 20) {
            if (count >= 8 && count <= 512 && rows * count >= 512) {
                nvarray_outer_logical<op>(source, target, values, rows, count, source_row);
                return;
            }
        }
        nvarray_dense_column_rows<width, true>(values, target, source, rows, columns,
            0, source_row, target_row, [](double value, double bound) {
                return nvarray_row_arithmetic_value<op, reverse>(bound, value);
            });
        return;
    }
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *src = source + row * source_row;
        const double *rhs = values + row * value_row;
        Output *dst = target + row * target_row;
        for (Py_ssize_t j = 0; j < count; ++j)
            dst[j * target_column] = nvarray_row_arithmetic_value<op, reverse>(
                src[j * source_column], rhs[j * value_column]);
    }
}

template<int width>
static inline void nvarray_broadcast_compare_dispatch(
        const double *source, unsigned char *target, const double *values,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op) noexcept {
    switch (op) {
    case 8: nvarray_strided_row_loop<width, 8, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 9: nvarray_strided_row_loop<width, 9, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 10: nvarray_strided_row_loop<width, 10, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 11: nvarray_strided_row_loop<width, 11, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 12: nvarray_strided_row_loop<width, 12, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 13: nvarray_strided_row_loop<width, 13, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 20: nvarray_strided_row_loop<width, 20, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 21: nvarray_strided_row_loop<width, 21, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 22: nvarray_strided_row_loop<width, 22, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    }
}

void nvarray_strided_broadcast_compare(
        const double *source, unsigned char *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op) noexcept {
    switch (width) {
    case 2: nvarray_broadcast_compare_dispatch<2>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op); break;
    case 3: nvarray_broadcast_compare_dispatch<3>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op); break;
    case 4: nvarray_broadcast_compare_dispatch<4>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op); break;
    default: nvarray_broadcast_compare_dispatch<0>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op); break;
    }
}

void nvarray_clip_repeated_row(const double *source, const double *lower,
                               const double *upper, double *__restrict target,
                               Py_ssize_t size, Py_ssize_t width) noexcept {
    double lows[512], highs[512];
    const Py_ssize_t block = (512 / width) * width;
    for (Py_ssize_t i = 0; i < block; i += width) {
        std::memcpy(lows + i, lower, width * sizeof(double));
        std::memcpy(highs + i, upper, width * sizeof(double));
    }
    for (Py_ssize_t base = 0; base < size; base += block) {
        const Py_ssize_t count = std::min(block, size - base);
        const double *src = source + base;
        double *dst = target + base;
        for (Py_ssize_t i = 0; i < count; ++i) {
            const double value = src[i] > lows[i] ? src[i] : lows[i];
            dst[i] = value < highs[i] ? value : highs[i];
        }
    }
}

template<int width>
static inline void nvarray_strided_row_dispatch(
        const double *source, double *target, const double *values, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op, bool reverse) noexcept {
    switch (op) {
    case 0: nvarray_strided_row_loop<width, 0, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    case 1:
        if (reverse) nvarray_strided_row_loop<width, 1, true>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column);
        else nvarray_strided_row_loop<width, 1, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column);
        break;
    case 2: nvarray_strided_row_loop<width, 2, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column); break;
    default:
        if (reverse) nvarray_strided_row_loop<width, 3, true>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column);
        else nvarray_strided_row_loop<width, 3, false>(source, target, values, rows, columns, source_row, source_column, value_row, value_column, target_row, target_column);
        break;
    }
}

void nvarray_strided_repeated_row_arithmetic(
        const double *source, double *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t source_row,
        Py_ssize_t source_column, Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column,
        int op, bool reverse) noexcept {
    switch (width) {
    case 2: nvarray_strided_row_dispatch<2>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op, reverse); break;
    case 3: nvarray_strided_row_dispatch<3>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op, reverse); break;
    case 4: nvarray_strided_row_dispatch<4>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op, reverse); break;
    default: nvarray_strided_row_dispatch<0>(source, target, values, rows, width, source_row, source_column, value_row, value_column, target_row, target_column, op, reverse); break;
    }
}

#if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
template<int width, int op, bool scalar_left>
static void nvarray_paired_column_extreme(
        const double *matrix, const double *bounds, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_row, Py_ssize_t target_row) noexcept {
    const Py_ssize_t count = width ? width : columns;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *source = matrix + row * matrix_row;
        const double bound = bounds[row * bound_row];
        double *out = target + row * target_row;
        Py_ssize_t j = 0;
#if NVARRAY_X64_SSE2
        const auto repeated = _mm_set1_pd(bound);
        for (; j + 7 < count; j += 8) {
            for (int k = 0; k < 8; k += 2) {
                const auto value = _mm_loadu_pd(source + j + k);
                const auto a = scalar_left ? repeated : value;
                const auto b = scalar_left ? value : repeated;
                _mm_storeu_pd(out + j + k, op == 0 ? _mm_max_pd(a, b) : _mm_min_pd(a, b));
            }
        }
        for (; j + 1 < count; j += 2) {
            const auto value = _mm_loadu_pd(source + j);
            const auto a = scalar_left ? repeated : value;
            const auto b = scalar_left ? value : repeated;
            _mm_storeu_pd(out + j, op == 0 ? _mm_max_pd(a, b) : _mm_min_pd(a, b));
        }
#else
        const auto repeated = vdupq_n_f64(bound);
        for (; j + 7 < count; j += 8) {
            for (int k = 0; k < 8; k += 2) {
                const auto value = vld1q_f64(source + j + k);
                const auto a = scalar_left ? repeated : value;
                const auto b = scalar_left ? value : repeated;
                const auto select = op == 0 ? vcgtq_f64(a, b) : vcltq_f64(a, b);
                vst1q_f64(out + j + k, vbslq_f64(select, a, b));
            }
        }
        for (; j + 1 < count; j += 2) {
            const auto value = vld1q_f64(source + j);
            const auto a = scalar_left ? repeated : value;
            const auto b = scalar_left ? value : repeated;
            const auto select = op == 0 ? vcgtq_f64(a, b) : vcltq_f64(a, b);
            vst1q_f64(out + j, vbslq_f64(select, a, b));
        }
#endif
        for (; j < count; ++j) {
            const double x = scalar_left ? bound : source[j];
            const double y = scalar_left ? source[j] : bound;
#if NVARRAY_MSVC_ARM64
            uint64_t a, b;
            std::memcpy(&a, &x, sizeof(a));
            std::memcpy(&b, &y, sizeof(b));
            const uint64_t mask = uint64_t(0) - uint64_t(op == 0 ? x > y : x < y);
            const uint64_t selected = b ^ ((a ^ b) & mask);
            std::memcpy(out + j, &selected, sizeof(selected));
#else
            out[j] = (op == 0 ? x > y : x < y) ? x : y;
#endif
        }
    }
}
#endif

template<int op, bool scalar_left>
static void nvarray_dense_column_extreme(
        const double *matrix, const double *bounds, double *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_row, Py_ssize_t target_row) noexcept {
#if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
#if NVARRAY_X64_SSE2
    if ((_mm_getcsr() & 0x8040) == 0) {
#endif
    switch (columns) {
    case 2: nvarray_paired_column_extreme<2, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 3: nvarray_paired_column_extreme<3, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 4: nvarray_paired_column_extreme<4, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    case 5: nvarray_paired_column_extreme<5, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 6: nvarray_paired_column_extreme<6, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 7: nvarray_paired_column_extreme<7, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 8: nvarray_paired_column_extreme<8, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 9: nvarray_paired_column_extreme<9, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
#if NVARRAY_MSVC_ARM64
    case 16: nvarray_paired_column_extreme<16, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
    case 17: nvarray_paired_column_extreme<17, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row); return;
#endif
#endif
    default:
#if NVARRAY_MSVC_ARM64
        nvarray_paired_column_extreme<0, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row);
        return;
#elif NVARRAY_ARM_NEON
        break;
#else
        nvarray_paired_column_extreme<0, op, scalar_left>(matrix, bounds, target, rows, columns, matrix_row, bound_row, target_row);
        return;
#endif
    }
#if NVARRAY_X64_SSE2
    }
#endif
#endif
#if NVARRAY_ARM_NEON && defined(__GNUC__) && !defined(__clang__)
    if (columns >= 8) {
        nvarray_dense_column_rows<0, true>(matrix, target, bounds, rows, columns,
            matrix_row, bound_row, target_row, [](double value, double bound) {
                const double x = scalar_left ? bound : value;
                const double y = scalar_left ? value : bound;
                return (op == 0 ? x > y : x < y) ? x : y;
            });
        return;
    }
#endif
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *source = matrix + row * matrix_row;
        const double bound = bounds[row * bound_row];
        double *out = target + row * target_row;
        for (Py_ssize_t j = 0; j < columns; ++j) {
            const double x = scalar_left ? bound : source[j];
            const double y = scalar_left ? source[j] : bound;
#if NVARRAY_MSVC_ARM64
            // Preserve the right operand on equal values, including signed
            // zeros, when MSVC optimizes this variable-width loop.
            uint64_t a, b;
            std::memcpy(&a, &x, sizeof(a));
            std::memcpy(&b, &y, sizeof(b));
            const uint64_t mask = uint64_t(0) - uint64_t(op == 0 ? x > y : x < y);
            const uint64_t selected = b ^ ((a ^ b) & mask);
            std::memcpy(out + j, &selected, sizeof(selected));
#else
            out[j] = (op == 0 ? x > y : x < y) ? x : y;
#endif
        }
    }
}

#if NVARRAY_X64_SSE2
template<int op, bool row_left>
#if defined(_MSC_VER)
__declspec(noinline)
#else
__attribute__((target("avx2"), noinline))
#endif
static Py_ssize_t nvarray_reverse_extreme_avx2(
        const double *source, const double *bounds, double *target, Py_ssize_t size) noexcept {
    Py_ssize_t i = 0;
    for (; i + 3 < size; i += 4) {
        const auto value = _mm256_loadu_pd(source + i);
        const auto bound = _mm256_loadu_pd(bounds + i);
        const auto a = row_left ? bound : value;
        const auto b = row_left ? value : bound;
        const auto selected = op == 0 ? _mm256_max_pd(a, b) : _mm256_min_pd(a, b);
        _mm256_storeu_pd(target - i - 3, _mm256_permute4x64_pd(selected, 0x1b));
    }
#if defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    return i;
}
#endif

template<int op, bool row_left, int direction>
static void nvarray_packed_row_extreme(
        const double *matrix, const double *bounds, double *__restrict target,
        Py_ssize_t size, Py_ssize_t width, Py_ssize_t bound_step) noexcept {
    // Walk physical matrix storage forwards, reversing the repeated bounds
    // and the destination traversal when the matrix has negative strides.
    double repeated[512];
    const Py_ssize_t block = (512 / width) * width;
    for (Py_ssize_t j = 0; j < width; ++j)
        repeated[j] = bounds[(direction == 1 ? j : width - j - 1) * bound_step];
    for (Py_ssize_t i = width; i < block; i += width)
        std::memcpy(repeated + i, repeated, width * sizeof(double));
    if constexpr (direction == -1) {
        matrix -= size - 1;
        target += size - 1;
    }
    for (Py_ssize_t base = 0; base < size; base += block) {
        const Py_ssize_t count = std::min(block, size - base);
        const double *src = matrix + base;
        double *out = target + base * direction;
        Py_ssize_t i = 0;
#if NVARRAY_X64_SSE2
        if constexpr (direction == -1) {
            if ((_mm_getcsr() & 0x8040) == 0) {
                if (nvarray_avx2_supported())
                    i = nvarray_reverse_extreme_avx2<op, row_left>(src, repeated, out, count);
                for (; i + 1 < count; i += 2) {
                    const auto values = _mm_loadu_pd(src + i);
                    const auto bounds = _mm_loadu_pd(repeated + i);
                    const auto a = row_left ? bounds : values;
                    const auto b = row_left ? values : bounds;
                    const auto selected = op == 0 ? _mm_max_pd(a, b) : _mm_min_pd(a, b);
                    _mm_storeu_pd(out - i - 1, _mm_shuffle_pd(selected, selected, 1));
                }
            }
        }
#endif
        for (; i < count; ++i) {
            const double x = row_left ? repeated[i] : src[i];
            const double y = row_left ? src[i] : repeated[i];
            out[i * direction] = (op == 0 ? x > y : x < y) ? x : y;
        }
    }
}

#if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
template<int op, bool row_left, int source_step, int width>
static bool nvarray_stepped_row_extreme_neon(
        const double *matrix, const double *bounds, double *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_step, Py_ssize_t target_row,
        Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
    const Py_ssize_t period = count * (count % 2 ? 2 : 1);
    if (matrix_row != columns * source_step
            || target_row != columns * target_column)
        return false;
    float64x2_t repeated[width ? width * (width % 2 ? 2 : 1) / 2 : 512];
    for (int j = 0; j < period; j += 2) {
        const double first = bounds[(j % count) * bound_step];
        const double second = bounds[((j + 1) % count) * bound_step];
        const double pair[2] = {source_step == 1 ? first : second,
                                source_step == 1 ? second : first};
        repeated[j / 2] = vld1q_f64(pair);
    }
    const Py_ssize_t size = rows * count;
    Py_ssize_t base = 0;
    for (; base <= size - period; base += period) {
        const double *src = matrix + base * source_step;
        double *dst = target + base * target_column;
        for (int i = 0; i < period; i += 2) {
            const auto values = vld1q_f64(src + i * source_step + (source_step == -1 ? -1 : 0));
            const auto bound = repeated[i / 2];
            const auto a = row_left ? bound : values;
            const auto b = row_left ? values : bound;
            const auto select = op == 0 ? vcgtq_f64(a, b) : vcltq_f64(a, b);
            const auto result = vbslq_f64(select, a, b);
            if constexpr (source_step == 1) {
                vst1q_lane_f64(dst + i * target_column, result, 0);
                vst1q_lane_f64(dst + (i + 1) * target_column, result, 1);
            } else {
                vst1q_lane_f64(dst + i * target_column, result, 1);
                vst1q_lane_f64(dst + (i + 1) * target_column, result, 0);
            }
        }
    }
    for (; base < size; ++base) {
        const double x = matrix[base * source_step], y = bounds[(base % count) * bound_step];
        uint64_t a, b, signaling = 0;
        std::memcpy(&a, &x, sizeof(a));
        std::memcpy(&b, &y, sizeof(b));
        const auto selected = nvarray_quiet_extreme_bits(row_left ? b : a, row_left ? a : b,
                                                        op, &signaling);
        std::memcpy(target + base * target_column, &selected, sizeof(selected));
    }
    return true;
}
#endif

#if NVARRAY_X64_SSE2
template<int op, bool row_left, int source_step, int width>
#if defined(_MSC_VER)
__declspec(noinline)
#else
__attribute__((target("avx2"), noinline))
#endif
static bool nvarray_stepped_row_extreme_avx2(
        const double *matrix, const double *bounds, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_step, Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
    const Py_ssize_t period = count * (count % 4 == 0 ? 1 : count % 2 == 0 ? 2 : 4);
    if (matrix_row != columns * source_step || target_row != columns * target_column
            || target_column != 2 || (_mm_getcsr() & 0x8040) != 0)
        return false;
    __m256d repeated[width ? width * (width % 4 == 0 ? 1 : width % 2 == 0 ? 2 : 4) / 4 : 512];
    for (Py_ssize_t j = 0; j < period; j += 4)
        repeated[j / 4] = _mm256_set_pd(bounds[((j + 3) % count) * bound_step],
            bounds[((j + 2) % count) * bound_step], bounds[((j + 1) % count) * bound_step],
            bounds[(j % count) * bound_step]);
    const auto mask = _mm256_set_epi64x(0, -1, 0, -1);
    const Py_ssize_t size = rows * count;
    Py_ssize_t base = 0;
    for (; base <= size - period; base += period) {
        const double *src = matrix + base * source_step;
        double *dst = target + base * 2;
        for (Py_ssize_t i = 0; i < period; i += 4) {
            auto values = _mm256_loadu_pd(src + i * source_step + (source_step == -1 ? -3 : 0));
            if constexpr (source_step == -1) values = _mm256_permute4x64_pd(values, 0x1b);
            const auto bound = repeated[i / 4];
            const auto a = row_left ? bound : values;
            const auto b = row_left ? values : bound;
            const auto selected = op == 0 ? _mm256_max_pd(a, b) : _mm256_min_pd(a, b);
            _mm256_maskstore_pd(dst + i * 2, mask,
                _mm256_permute4x64_pd(selected, _MM_SHUFFLE(1,1,0,0)));
            _mm256_maskstore_pd(dst + i * 2 + 4, mask,
                _mm256_permute4x64_pd(selected, _MM_SHUFFLE(3,3,2,2)));
        }
    }
    for (; base < size; ++base) {
        const double x = matrix[base * source_step], y = bounds[(base % count) * bound_step];
        const double a = row_left ? y : x, b = row_left ? x : y;
        target[base * 2] = (op == 0 ? a > b : a < b) ? a : b;
    }
#if defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    return true;
}
#endif

#if NVARRAY_X64_SSE2
template<int op, bool row_left, int source_step, int width>
static bool nvarray_stepped_row_extreme_sse2(
        const double *matrix, const double *bounds, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_step, Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
    const Py_ssize_t period = count * (count % 2 ? 2 : 1);
    if (matrix_row != columns * source_step || target_row != columns * target_column
            || (_mm_getcsr() & 0x8040) != 0)
        return false;
    __m128d repeated[width ? width * (width % 2 ? 2 : 1) / 2 : 512];
    for (int j = 0; j < period; j += 2) {
        const double first = bounds[(j % count) * bound_step];
        const double second = bounds[((j + 1) % count) * bound_step];
        repeated[j / 2] = source_step == 1 ? _mm_set_pd(second, first) : _mm_set_pd(first, second);
    }
    const Py_ssize_t size = rows * count;
    Py_ssize_t base = 0;
    for (; base <= size - period; base += period) {
        const double *src = matrix + base * source_step;
        double *dst = target + base * target_column;
        for (int i = 0; i < period; i += 2) {
            const auto values = _mm_loadu_pd(src + i * source_step + (source_step == -1 ? -1 : 0));
            const auto bound = repeated[i / 2];
            const auto a = row_left ? bound : values;
            const auto b = row_left ? values : bound;
            const auto result = op == 0 ? _mm_max_pd(a, b) : _mm_min_pd(a, b);
            if constexpr (source_step == 1) {
                _mm_store_sd(dst + i * target_column, result);
                _mm_storeh_pd(dst + (i + 1) * target_column, result);
            } else {
                _mm_storeh_pd(dst + i * target_column, result);
                _mm_store_sd(dst + (i + 1) * target_column, result);
            }
        }
    }
    for (; base < size; ++base) {
        const double x = matrix[base * source_step], y = bounds[(base % count) * bound_step];
        const double a = row_left ? y : x, b = row_left ? x : y;
        target[base * target_column] = (op == 0 ? a > b : a < b) ? a : b;
    }
    return true;
}
#endif

template<int op, bool row_left, int source_step, int width>
static void nvarray_stepped_row_extreme(
        const double *matrix, const double *bounds, double *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_step, Py_ssize_t target_row,
        Py_ssize_t target_column) noexcept {
#if NVARRAY_X64_SSE2
    if (columns >= 5 && nvarray_avx2_supported() &&
        nvarray_stepped_row_extreme_avx2<op, row_left, source_step, width>(
            matrix, bounds, target, rows, columns, matrix_row,
            bound_step, target_row, target_column))
        return;
    if (nvarray_stepped_row_extreme_sse2<op, row_left, source_step, width>(
            matrix, bounds, target, rows, columns, matrix_row,
            bound_step, target_row, target_column))
        return;
#endif
#if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
#if defined(__GNUC__) && !defined(__clang__)
    if constexpr (width != 0) {
#endif
    if (nvarray_stepped_row_extreme_neon<op, row_left, source_step, width>(
            matrix, bounds, target, rows, columns, matrix_row, bound_step,
            target_row, target_column))
        return;
#if defined(__GNUC__) && !defined(__clang__)
    }
#endif
#endif
    const Py_ssize_t count = width ? width : columns;
    double repeated[512];
    for (Py_ssize_t j = 0; j < count; ++j)
        repeated[j] = bounds[j * bound_step];
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *src = matrix + row * matrix_row;
        double *dst = target + row * target_row;
        for (Py_ssize_t j = 0; j < count; ++j) {
            const double x = row_left ? repeated[j] : src[j * source_step];
            const double y = row_left ? src[j * source_step] : repeated[j];
            uint64_t a, b;
            std::memcpy(&a, &x, sizeof(a));
            std::memcpy(&b, &y, sizeof(b));
            // An explicit mask keeps variable-width stepped stores branchless
            // and preserves the selected operand's bits on equal values.
            const uint64_t mask = uint64_t(0) - uint64_t(op == 0 ? x > y : x < y);
            const uint64_t selected = b ^ ((a ^ b) & mask);
            std::memcpy(dst + j * target_column, &selected, sizeof(selected));
        }
    }
}


template<int op, bool row_left, int source_step>
static void nvarray_stepped_row_extreme_width(
        const double *matrix, const double *bounds, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_step, Py_ssize_t target_row,
        Py_ssize_t target_column) noexcept {
    switch (columns) {
    case 2: nvarray_stepped_row_extreme<op, row_left, source_step, 2>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    case 3: nvarray_stepped_row_extreme<op, row_left, source_step, 3>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    case 4: nvarray_stepped_row_extreme<op, row_left, source_step, 4>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    case 8: nvarray_stepped_row_extreme<op, row_left, source_step, 8>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    case 9: nvarray_stepped_row_extreme<op, row_left, source_step, 9>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    default: nvarray_stepped_row_extreme<op, row_left, source_step, 0>(matrix, bounds, target, rows, columns, matrix_row, bound_step, target_row, target_column); break;
    }
}

template<int op, bool row_left>
static void nvarray_stepped_row_extreme_dispatch(
        const double *matrix, const double *bounds, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t matrix_column, Py_ssize_t bound_step, Py_ssize_t target_row,
        Py_ssize_t target_column) noexcept {
    if (matrix_column == 1)
        nvarray_stepped_row_extreme_width<op, row_left, 1>(matrix, bounds, target,
            rows, columns, matrix_row, bound_step, target_row, target_column);
    else
        nvarray_stepped_row_extreme_width<op, row_left, -1>(matrix, bounds, target,
            rows, columns, matrix_row, bound_step, target_row, target_column);
}

template<int op, int width, bool nan_free>
static uint64_t nvarray_strided_extreme_loop(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row,
        Py_ssize_t left_column, Py_ssize_t right_row, Py_ssize_t right_column,
        Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
    uint64_t signaling = 0;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *a = left + row * left_row;
        const double *b = right + row * right_row;
        double *out = target + row * target_row;
        for (Py_ssize_t j = 0; j < count; ++j) {
            if constexpr (nan_free) {
                const double x = a[j * left_column], y = b[j * right_column];
                out[j * target_column] = (op == 0 ? x > y : x < y) ? x : y;
            } else {
                uint64_t abits, bbits;
                std::memcpy(&abits, a + j * left_column, sizeof(abits));
                std::memcpy(&bbits, b + j * right_column, sizeof(bbits));
                const uint64_t bits = nvarray_quiet_extreme_bits(abits, bbits, op, &signaling);
                std::memcpy(out + j * target_column, &bits, sizeof(bits));
            }
        }
    }
    return signaling;
}

template<int op, int step>
static uint64_t nvarray_strided_pair_extreme_loop(
        const double *left, const double *right, double *__restrict target,
        Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step) noexcept {
    const Py_ssize_t astep = step ? step : left_step;
    const Py_ssize_t bstep = step ? step : right_step;
    uint64_t signaling = 0;
    for (Py_ssize_t i = 0; i < size; ++i) {
        uint64_t a, b;
        std::memcpy(&a, left + i * astep, sizeof(a));
        std::memcpy(&b, right + i * bstep, sizeof(b));
        const uint64_t value = nvarray_quiet_extreme_bits(a, b, op, &signaling);
        std::memcpy(target + i, &value, sizeof(value));
    }
    return signaling;
}

template<int op>
static uint64_t nvarray_strided_pair_extreme_dispatch(
        const double *left, const double *right, double *target,
        Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step) noexcept {
    if (left_step == right_step) {
        switch (left_step) {
        case 2: return nvarray_strided_pair_extreme_loop<op, 2>(left, right, target, size, left_step, right_step);
        case 3: return nvarray_strided_pair_extreme_loop<op, 3>(left, right, target, size, left_step, right_step);
        case 4: return nvarray_strided_pair_extreme_loop<op, 4>(left, right, target, size, left_step, right_step);
        default: break;
        }
    }
    return nvarray_strided_pair_extreme_loop<op, 0>(left, right, target, size, left_step, right_step);
}

uint64_t nvarray_strided_pair_extreme(const double *left, const double *right,
                                     double *target, Py_ssize_t size,
                                     Py_ssize_t left_step, Py_ssize_t right_step,
                                     int op) noexcept {
    return op == 0 ? nvarray_strided_pair_extreme_dispatch<0>(left, right, target, size, left_step, right_step)
                   : nvarray_strided_pair_extreme_dispatch<1>(left, right, target, size, left_step, right_step);
}

template<int op, bool nan_free>
static uint64_t nvarray_strided_extreme_dispatch(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row,
        Py_ssize_t left_column, Py_ssize_t right_row, Py_ssize_t right_column,
        Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    if constexpr (nan_free) {
        if (target_column == 1 && left_column == 1 && right_column == 0) {
            nvarray_dense_column_extreme<op, false>(left, right, target, rows, columns, left_row, right_row, target_row);
            return 0;
        }
        if (target_column == 1 && left_column == 0 && right_column == 1) {
            nvarray_dense_column_extreme<op, true>(right, left, target, rows, columns, right_row, left_row, target_row);
            return 0;
        }
        // GCC's x86-64 generic extrema loop already emits efficient
        // conditional selection for stepped destinations.
        if (columns <= 512 && target_column != 1 && rows * columns >= 512
#if NVARRAY_MSVC_ARM64
                && (columns == 2 || columns == 3 || columns == 4 || columns == 8 || columns == 9)
#endif
                ) {
            if ((left_column == 1 || left_column == -1) && right_row == 0) {
                nvarray_stepped_row_extreme_dispatch<op, false>(left, right, target,
                    rows, columns, left_row, left_column, right_column, target_row, target_column);
                return 0;
            }
            if ((right_column == 1 || right_column == -1) && left_row == 0) {
                nvarray_stepped_row_extreme_dispatch<op, true>(right, left, target,
                    rows, columns, right_row, right_column, left_column, target_row, target_column);
                return 0;
            }
        }
        if (columns <= 512 && target_column == 1 && target_row == columns) {
            if (left_row == columns && left_column == 1 && right_row == 0) {
                nvarray_packed_row_extreme<op, false, 1>(left, right, target,
                    rows * columns, columns, right_column);
                return 0;
            }
            if (right_row == columns && right_column == 1 && left_row == 0) {
                nvarray_packed_row_extreme<op, true, 1>(right, left, target,
                    rows * columns, columns, left_column);
                return 0;
            }
            if (rows * columns >= 4096 && left_row == -columns && left_column == -1 && right_row == 0) {
                nvarray_packed_row_extreme<op, false, -1>(left, right, target,
                    rows * columns, columns, right_column);
                return 0;
            }
            if (rows * columns >= 4096 && right_row == -columns && right_column == -1 && left_row == 0) {
                nvarray_packed_row_extreme<op, true, -1>(right, left, target,
                    rows * columns, columns, left_column);
                return 0;
            }
        }
    }
    switch (columns) {
    case 2: return nvarray_strided_extreme_loop<op, 2, nan_free>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    case 3: return nvarray_strided_extreme_loop<op, 3, nan_free>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    case 4: return nvarray_strided_extreme_loop<op, 4, nan_free>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    default: return nvarray_strided_extreme_loop<op, 0, nan_free>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    }
}

uint64_t nvarray_strided_broadcast_extreme(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row,
        Py_ssize_t left_column, Py_ssize_t right_row, Py_ssize_t right_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op, bool nan_free) noexcept {
    if (nan_free) {
        if (op == 0)
            return nvarray_strided_extreme_dispatch<0, true>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
        return nvarray_strided_extreme_dispatch<1, true>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    }
    if (op == 0)
        return nvarray_strided_extreme_dispatch<0, false>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
    return nvarray_strided_extreme_dispatch<1, false>(left, right, target, rows, columns, left_row, left_column, right_row, right_column, target_row, target_column);
}

template<int Width, bool Mean>
static void nvarray_short_column_sum_loop(const double *source, double *target,
                                          Py_ssize_t rows, Py_ssize_t columns,
                                          Py_ssize_t column_step) noexcept {
    const Py_ssize_t width = Width ? Width : columns;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        double total = 0.0;
        for (Py_ssize_t column = 0; column < width; ++column)
            total += source[row + column * column_step];
        if constexpr (Mean) target[row] = total / static_cast<double>(width);
        else target[row] = total;
    }
}

template<bool Mean>
static void nvarray_short_column_sum_dispatch(const double *source, double *target,
                                              Py_ssize_t rows, Py_ssize_t columns,
                                              Py_ssize_t column_step) noexcept {
    switch (columns) {
    case 2: return nvarray_short_column_sum_loop<2, Mean>(source, target, rows, columns, column_step);
    case 3: return nvarray_short_column_sum_loop<3, Mean>(source, target, rows, columns, column_step);
    case 4: return nvarray_short_column_sum_loop<4, Mean>(source, target, rows, columns, column_step);
    case 8: return nvarray_short_column_sum_loop<8, Mean>(source, target, rows, columns, column_step);
    default: return nvarray_short_column_sum_loop<0, Mean>(source, target, rows, columns, column_step);
    }
}

Py_NO_INLINE void nvarray_short_column_sum(const double *source, double *target,
                                           Py_ssize_t rows, Py_ssize_t columns,
                                           Py_ssize_t column_step, bool mean) noexcept {
    if (mean) nvarray_short_column_sum_dispatch<true>(source, target, rows, columns, column_step);
    else nvarray_short_column_sum_dispatch<false>(source, target, rows, columns, column_step);
}

template<int Width, bool All>
static void nvarray_short_column_truth_loop(const double *source, unsigned char *target,
                                            Py_ssize_t rows, Py_ssize_t columns,
                                            Py_ssize_t column_step) noexcept {
    const Py_ssize_t width = Width ? Width : columns;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        bool truth = All;
        for (Py_ssize_t column = 0; column < width; ++column) {
            if ((source[row + column * column_step] != 0.0) != All) {
                truth = !All;
                break;
            }
        }
        target[row] = truth;
    }
}

template<bool All>
static void nvarray_short_column_truth_dispatch(const double *source, unsigned char *target,
                                                Py_ssize_t rows, Py_ssize_t columns,
                                                Py_ssize_t column_step) noexcept {
    switch (columns) {
    case 2: return nvarray_short_column_truth_loop<2, All>(source, target, rows, columns, column_step);
    case 3: return nvarray_short_column_truth_loop<3, All>(source, target, rows, columns, column_step);
    case 4: return nvarray_short_column_truth_loop<4, All>(source, target, rows, columns, column_step);
    case 8: return nvarray_short_column_truth_loop<8, All>(source, target, rows, columns, column_step);
    default: return nvarray_short_column_truth_loop<0, All>(source, target, rows, columns, column_step);
    }
}

Py_NO_INLINE void nvarray_short_column_truth(const double *source, unsigned char *target,
                                             Py_ssize_t rows, Py_ssize_t columns,
                                             Py_ssize_t column_step, bool all) noexcept {
    if (all) nvarray_short_column_truth_dispatch<true>(source, target, rows, columns, column_step);
    else nvarray_short_column_truth_dispatch<false>(source, target, rows, columns, column_step);
}

#if NVARRAY_IEEE_BINARY64
// The proof bounds the exponent and quotient, making each selected
// subtraction exact (Sterbenz's lemma) and keeping nonzero remainders normal.
static inline void nvarray_reduce_modulus(double &rest, double &whole,
                                         double divisor, double factor) noexcept {
    const double multiple = divisor * factor;
    const bool selected = rest >= multiple;
    rest -= selected ? multiple : 0.0;
    whole += selected ? factor : 0.0;
}

template<bool wide, bool quotient, bool preserve_inexact>
static void nvarray_bounded_divmod_block(const double *left, const double *right,
                                        double *__restrict target, Py_ssize_t size) noexcept {
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double x = left[i], y = right[i], divisor = std::fabs(y);
        double rest = std::fabs(x), whole = 0.0;
        if constexpr (wide) {
            nvarray_reduce_modulus(rest, whole, divisor, 64.0);
            nvarray_reduce_modulus(rest, whole, divisor, 32.0);
            nvarray_reduce_modulus(rest, whole, divisor, 16.0);
            nvarray_reduce_modulus(rest, whole, divisor, 8.0);
        }
        nvarray_reduce_modulus(rest, whole, divisor, 4.0);
        nvarray_reduce_modulus(rest, whole, divisor, 2.0);
        nvarray_reduce_modulus(rest, whole, divisor, 1.0);
        const bool opposite = std::signbit(x) != std::signbit(y);
        if constexpr (quotient) {
            if constexpr (preserve_inexact) {
                // Reproduce the scalar quotient's arithmetic when the
                // inexact flag has not already been raised.
                const double signed_rest = std::copysign(rest, x);
                volatile double probe = (x - signed_rest) / y;
                if (whole == 0.0 && (!opposite || rest == 0.0))
                    probe = x / y;
                (void)probe;
            }
            target[i] = opposite ? -(whole + (rest != 0.0 ? 1.0 : 0.0)) : whole;
        } else {
            target[i] = std::copysign(
                opposite && rest != 0.0 ? divisor - rest : rest, y);
        }
    }
}

// When all magnitudes are below their divisors no quotient estimate or
// reduction steps are necessary.
template<bool quotient, bool preserve_inexact>
static void nvarray_below_divisor_block(const double *left, const double *right,
                                       double *__restrict target, Py_ssize_t size) noexcept {
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double x = left[i], y = right[i], rest = std::fabs(x);
        const bool opposite = std::signbit(x) != std::signbit(y);
        if constexpr (quotient) {
            if constexpr (preserve_inexact) {
                if (!opposite || rest == 0.0) {
                    const volatile double probe = x / y;
                    (void)probe;
                }
            }
            target[i] = opposite ? (rest == 0.0 ? -0.0 : -1.0) : 0.0;
        } else {
            target[i] = std::copysign(
                opposite && rest != 0.0 ? std::fabs(y) - rest : rest, y);
        }
    }
}

// In round-to-nearest, division rounded to a representable integer cannot
// underestimate the true truncated quotient. It can overestimate it by one.
// The fused remainder is exact in the proved magnitude and quotient domain.
template<bool quotient, bool preserve_inexact>
#if NVARRAY_X64_SSE2
NVARRAY_X64_LIBM_TARGET
#endif
static void nvarray_fused_divmod_block(const double *left, const double *right,
                                       double *__restrict target, Py_ssize_t size) noexcept {
    double remainders[512], wholes[512];
    Py_ssize_t i = 0;
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    const auto zero = vdupq_n_f64(0.0);
    const auto one = vdupq_n_f64(1.0);
    const auto sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
    for (; i + 1 < size; i += 2) {
        const auto a = vld1q_f64(left + i), b = vld1q_f64(right + i);
        const auto x = vabsq_f64(a), y = vabsq_f64(b);
        auto whole = vrndq_f64(vdivq_f64(x, y));
        auto rest = vfmsq_f64(x, whole, y);
        const auto overshot = vcltq_f64(rest, zero);
        rest = vaddq_f64(rest, vbslq_f64(overshot, y, zero));
        whole = vsubq_f64(whole, vbslq_f64(overshot, one, zero));
        if constexpr (preserve_inexact) {
            vst1q_f64(remainders + i, rest);
            if constexpr (quotient) vst1q_f64(wholes + i, whole);
        } else {
            const auto opposite = vcltq_s64(
                vreinterpretq_s64_u64(veorq_u64(vreinterpretq_u64_f64(a),
                                               vreinterpretq_u64_f64(b))),
                vdupq_n_s64(0));
            const auto nonzero = vmvnq_u32(vreinterpretq_u32_u64(vceqzq_f64(rest)));
            const auto correction = vandq_u64(opposite, vreinterpretq_u64_u32(nonzero));
            if constexpr (quotient) {
                const auto adjusted = vaddq_f64(whole, vbslq_f64(correction, one, zero));
                vst1q_f64(target + i, vbslq_f64(opposite, vnegq_f64(adjusted), whole));
            } else {
                // Avoid a speculative inexact subtraction on same-sign lanes.
                const auto adjusted = vsubq_f64(vbslq_f64(correction, y, rest),
                                                vbslq_f64(correction, rest, zero));
                const auto signed_rest = vorrq_u64(vreinterpretq_u64_f64(vabsq_f64(adjusted)),
                    vandq_u64(vreinterpretq_u64_f64(b), sign));
                vst1q_f64(target + i, vreinterpretq_f64_u64(signed_rest));
            }
        }
    }
#elif NVARRAY_X64_SSE2
    const auto zero = _mm256_setzero_pd();
    const auto one = _mm256_set1_pd(1.0);
    const auto sign = _mm256_set1_pd(-0.0);
    for (; i + 3 < size; i += 4) {
        const auto a = _mm256_loadu_pd(left + i), b = _mm256_loadu_pd(right + i);
        const auto x = _mm256_andnot_pd(sign, a), y = _mm256_andnot_pd(sign, b);
        auto whole = _mm256_round_pd(_mm256_div_pd(x, y), _MM_FROUND_TO_ZERO | _MM_FROUND_NO_EXC);
        auto rest = _mm256_fnmadd_pd(whole, y, x);
        const auto overshot = _mm256_cmp_pd(rest, zero, _CMP_LT_OQ);
        rest = _mm256_add_pd(rest, _mm256_and_pd(overshot, y));
        whole = _mm256_sub_pd(whole, _mm256_and_pd(overshot, one));
        if constexpr (preserve_inexact) {
            _mm256_storeu_pd(remainders + i, rest);
            if constexpr (quotient) _mm256_storeu_pd(wholes + i, whole);
        } else {
            const auto opposite = _mm256_xor_pd(a, b);
            const auto correction = _mm256_and_pd(opposite, _mm256_cmp_pd(rest, zero, _CMP_NEQ_OQ));
            if constexpr (quotient) {
                const auto adjusted = _mm256_add_pd(whole, _mm256_blendv_pd(zero, one, correction));
                _mm256_storeu_pd(target + i, _mm256_blendv_pd(whole, _mm256_xor_pd(sign, adjusted), opposite));
            } else {
                const auto adjusted = _mm256_sub_pd(_mm256_blendv_pd(rest, y, correction),
                                                     _mm256_blendv_pd(zero, rest, correction));
                _mm256_storeu_pd(target + i, _mm256_or_pd(_mm256_andnot_pd(sign, adjusted),
                                                        _mm256_and_pd(sign, b)));
            }
        }
    }
#endif
    for (; i < size; ++i) {
        const double x = std::fabs(left[i]), y = std::fabs(right[i]);
        double whole = std::trunc(x / y);
        double rest = std::fma(-whole, y, x);
        const bool overshot = rest < 0.0;
        rest += overshot ? y : 0.0;
        whole -= overshot ? 1.0 : 0.0;
        if constexpr (preserve_inexact) {
            remainders[i] = rest;
            if constexpr (quotient) wholes[i] = whole;
        } else {
            const bool opposite = std::signbit(left[i]) != std::signbit(right[i]);
            if constexpr (quotient)
                target[i] = opposite ? -(whole + (rest != 0.0 ? 1.0 : 0.0)) : whole;
            else
                target[i] = std::copysign(opposite && rest != 0.0 ? y - rest : rest, right[i]);
        }
    }
#if NVARRAY_X64_SSE2 && defined(_MSC_VER)
    _mm256_zeroupper();
#endif
    if constexpr (preserve_inexact) {
        // Only inexact can arise from the speculative quotient estimate in
        // the screened domain. Reproduce the original arithmetic afterward.
        feclearexcept(FE_INEXACT);
        for (Py_ssize_t i = 0; i < size; ++i) {
            const double x = left[i], y = right[i], rest = remainders[i];
            const bool opposite = std::signbit(x) != std::signbit(y);
            if constexpr (quotient) {
                const double whole = wholes[i];
                volatile double probe = (x - std::copysign(rest, x)) / y;
                if (whole == 0.0 && (!opposite || rest == 0.0))
                    probe = x / y;
                (void)probe;
                target[i] = opposite ? -(whole + (rest != 0.0 ? 1.0 : 0.0)) : whole;
            } else {
                target[i] = std::copysign(
                    opposite && rest != 0.0 ? std::fabs(y) - rest : rest, y);
            }
        }
    }
}

template<int width>
static void nvarray_pack_broadcast_column(const double *source, double *packed,
                                       Py_ssize_t rows, Py_ssize_t row_step) noexcept {
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double value = source[row * row_step];
        for (int j = 0; j < width; ++j)
            packed[row * width + j] = value;
    }
}

static const double *nvarray_pack_broadcast_operand(
        const double *source, double *packed, Py_ssize_t rows,
        Py_ssize_t width, Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
    const Py_ssize_t size = rows * width;
    if (column_step == 1 && row_step == width) return source;
    if (!row_step) {
        // The same operand row is invariant throughout this block.
        for (Py_ssize_t j = 0; j < width; ++j)
            packed[j] = source[j * column_step];
        Py_ssize_t filled = width;
        while (filled < size) {
            const Py_ssize_t count = std::min(filled, size - filled);
            std::memcpy(packed + filled, packed, count * sizeof(double));
            filled += count;
        }
    } else if (!column_step) {
        switch (width) {
        case 2: nvarray_pack_broadcast_column<2>(source, packed, rows, row_step); break;
        case 3: nvarray_pack_broadcast_column<3>(source, packed, rows, row_step); break;
        case 4: nvarray_pack_broadcast_column<4>(source, packed, rows, row_step); break;
        default:
            for (Py_ssize_t row = 0; row < rows; ++row)
                std::fill_n(packed + row * width, width, source[row * row_step]);
            break;
        }
    } else if (row_step == width * column_step) {
        if (column_step == -1)
            for (Py_ssize_t i = 0; i < size; ++i)
                packed[i] = source[-i];
        else
            for (Py_ssize_t i = 0; i < size; ++i)
                packed[i] = source[i * column_step];
    } else {
        for (Py_ssize_t row = 0; row < rows; ++row)
            for (Py_ssize_t j = 0; j < width; ++j)
                packed[row * width + j] = source[row * row_step + j * column_step];
    }
    return packed;
}
#endif

bool nvarray_bounded_broadcast_divmod(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t left_row, Py_ssize_t left_col,
        Py_ssize_t right_row, Py_ssize_t right_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool quotient) noexcept {
#if NVARRAY_IEEE_BINARY64 && (defined(__GLIBC__) || NVARRAY_DARWIN_ARM64 || defined(_MSC_VER))
    const Py_ssize_t size = rows * width;
    if (!size || size > 512) return false;
#if NVARRAY_X64_SSE2
    if ((_mm_getcsr() & (_MM_MASK_MASK | _MM_ROUND_MASK)) != _MM_MASK_MASK)
        return false;
#endif
#if NVARRAY_ARM_NEON
    // The prior transposed traversal remains useful for narrow stepped
    // destinations. Allocating results use the packed block.
#if defined(__GNUC__) && !defined(__clang__)
    if (target_col != 1 && width <= 4 && left_row == 0 && right_row < 0) return false;
    if (target_col != 1 && width <= 4 && !quotient && right_row == 0 && left_row < 0) return false;
#else
    if (width <= 4 && left_row == 0 && right_row < 0) return false;
#endif
#endif
    double packed_left[512], packed_right[512], packed_target[512];
    left = nvarray_pack_broadcast_operand(left, packed_left, rows, width, left_row, left_col);
    right = nvarray_pack_broadcast_operand(right, packed_right, rows, width, right_row, right_col);
    constexpr uint64_t sign = UINT64_C(0x8000000000000000);
    constexpr uint64_t low = UINT64_C(0x37f0000000000000);
    constexpr uint64_t high = UINT64_C(0x47f0000000000000);
#if NVARRAY_X64_SSE2
    const bool fused = nvarray_avx2_supported() && nvarray_x64_libm_simd::supported();
#elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    constexpr bool fused = true;
#else
    constexpr bool fused = false;
#endif
    // The fused quotient proof also covers larger representable integer
    // quotients, while the portable subtraction loop has seven stages.
    const uint64_t limit_scale = fused ? UINT64_C(0x0140000000000000)
                                       : UINT64_C(0x0070000000000000);
    unsigned outside = 0, wide = 0, reduction = 0, mixed = 0;
    for (Py_ssize_t i = 0; i < size; ++i) {
        uint64_t x, y;
        std::memcpy(&x, left + i, sizeof(x));
        std::memcpy(&y, right + i, sizeof(y));
        mixed |= (x ^ y) >> 63;
        x &= ~sign;
        y &= ~sign;
        outside |= ((x != 0) & (x - low > high - low)) | (y - low > high - low)
            | (x >= y + limit_scale);
        wide |= x >= y + UINT64_C(0x0030000000000000);
        reduction |= x >= y;
        if ((i & 63) == 63 && outside) return false;
    }
    if (outside) return false;
    bool inexact = fetestexcept(FE_INEXACT) != 0;
#if defined(_MSC_VER)
    // UCRT can set inexact in fmod itself. Probe actual operands and use
    // the bounded loop only once that flag is sticky.
    if (!inexact) {
        for (Py_ssize_t i = 0; i < size; i += std::max<Py_ssize_t>(1, size / 16)) {
            const volatile double rest = std::fmod(left[i], right[i]);
            (void)rest;
            if (fetestexcept(FE_INEXACT)) break;
        }
        inexact = fetestexcept(FE_INEXACT) != 0;
        if (!inexact) return false;
    }
#endif
    const bool packed = target_col == 1 && target_row == width
        && target != left && target != right;
    double *out = packed ? target : packed_target;
    if (!reduction && !mixed) {
        if (quotient) {
            if (!inexact) {
                const Py_ssize_t prefix = std::min<Py_ssize_t>(8, size);
                for (Py_ssize_t i = 0; i < prefix; ++i) {
                    const volatile double probe = left[i] / right[i];
                    (void)probe;
                }
                if (!fetestexcept(FE_INEXACT))
                    for (Py_ssize_t i = prefix; i < size; ++i) {
                        const volatile double probe = left[i] / right[i];
                        (void)probe;
                    }
            }
            std::memset(out, 0, size * sizeof(double));
        } else {
            std::memcpy(out, left, size * sizeof(double));
        }
    } else if (!reduction) {
        if (quotient) {
            if (inexact) nvarray_below_divisor_block<true, false>(left, right, out, size);
            else nvarray_below_divisor_block<true, true>(left, right, out, size);
        } else {
            nvarray_below_divisor_block<false, false>(left, right, out, size);
        }
    }
#if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
    else if (fused) {
        if (quotient) {
            if (inexact) nvarray_fused_divmod_block<true, false>(left, right, out, size);
            else nvarray_fused_divmod_block<true, true>(left, right, out, size);
        } else {
            if (inexact) nvarray_fused_divmod_block<false, false>(left, right, out, size);
            else nvarray_fused_divmod_block<false, true>(left, right, out, size);
        }
    }
#endif
    else if (quotient) {
        if (inexact) {
            if (wide) nvarray_bounded_divmod_block<true, true, false>(left, right, out, size);
            else nvarray_bounded_divmod_block<false, true, false>(left, right, out, size);
        } else {
            if (wide) nvarray_bounded_divmod_block<true, true, true>(left, right, out, size);
            else nvarray_bounded_divmod_block<false, true, true>(left, right, out, size);
        }
    } else {
        if (wide) nvarray_bounded_divmod_block<true, false, false>(left, right, out, size);
        else nvarray_bounded_divmod_block<false, false, false>(left, right, out, size);
    }
    if (!packed) {
        if (target_col == 1 && target_row == width)
            std::memcpy(target, out, size * sizeof(double));
        else if (target_row == width * target_col)
            for (Py_ssize_t i = 0; i < size; ++i)
                target[i * target_col] = out[i];
        else
            for (Py_ssize_t row = 0; row < rows; ++row)
                for (Py_ssize_t col = 0; col < width; ++col)
                    target[row * target_row + col * target_col] = out[row * width + col];
    }
    return true;
#else
    return false;
#endif
}

bool nvarray_bounded_mixed_divmod(
        const double *floating, const int64_t *integer, double *target,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t float_row, Py_ssize_t float_col,
        Py_ssize_t int_row, Py_ssize_t int_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool quotient, bool integer_left) noexcept {
    if (rows <= 0 || width <= 0 || rows > 512 / width) return false;
    double converted[512];
    const Py_ssize_t packed_rows = int_row ? rows : 1;
    const Py_ssize_t packed_columns = int_col ? width : 1;
    const Py_ssize_t packed_row = int_row ? packed_columns : 0;
    const Py_ssize_t packed_column = int_col ? 1 : 0;
    // Restrict the speculative conversion to exactly representable integers.
    // Wide integers use the existing ordered scalar conversion and division.
    constexpr uint64_t bias = UINT64_C(1) << 53;
    unsigned outside = 0;
    for (Py_ssize_t row = 0; row < packed_rows; ++row)
        for (Py_ssize_t col = 0; col < packed_columns; ++col)
            outside |= uint64_t(integer[row * int_row + col * int_col]) + bias > 2 * bias;
    if (outside) return false;
    for (Py_ssize_t row = 0; row < packed_rows; ++row)
        for (Py_ssize_t col = 0; col < packed_columns; ++col)
            converted[row * packed_columns + col] = double(integer[row * int_row + col * int_col]);
    if (integer_left)
        return nvarray_bounded_broadcast_divmod(converted, floating, target, rows, width,
            packed_row, packed_column, float_row, float_col, target_row, target_col, quotient);
    return nvarray_bounded_broadcast_divmod(floating, converted, target, rows, width,
        float_row, float_col, packed_row, packed_column, target_row, target_col, quotient);
}

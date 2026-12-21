#include "arithmetic.h"
#include <cmath>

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
        if constexpr (op == 20) return a && b;
        else if constexpr (op == 21) return a || b;
        else return a != b;
    }
}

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

template<int width, int op, bool reverse, typename Output>
static inline void nvarray_strided_row_loop(
        const double *source, Output *target, const double *values,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column) noexcept {
    const Py_ssize_t count = width ? width : columns;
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

template<int op, bool scalar_left>
static void nvarray_dense_column_extreme(
        const double *matrix, const double *bounds, double *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t matrix_row,
        Py_ssize_t bound_row, Py_ssize_t target_row) noexcept {
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *source = matrix + row * matrix_row;
        const double bound = bounds[row * bound_row];
        double *out = target + row * target_row;
        for (Py_ssize_t j = 0; j < columns; ++j) {
            const double x = scalar_left ? bound : source[j];
            const double y = scalar_left ? source[j] : bound;
            out[j] = (op == 0 ? x > y : x < y) ? x : y;
        }
    }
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

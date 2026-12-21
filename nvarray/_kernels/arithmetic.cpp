#include "arithmetic.h"
#include <cmath>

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

template<int width, int op, bool reverse = false>
static inline void nvarray_repeated_row_loop(
        const double *source, double *target, const double *values, Py_ssize_t size) {
    for (Py_ssize_t i = 0; i < size; i += width) {
        for (int j = 0; j < width; ++j) {
            if constexpr (op == 0) target[i + j] = source[i + j] + values[j];
            else if constexpr (op == 1)
                target[i + j] = reverse ? values[j] - source[i + j] : source[i + j] - values[j];
            else if constexpr (op == 2) target[i + j] = source[i + j] * values[j];
            else target[i + j] = reverse ? values[j] / source[i + j] : source[i + j] / values[j];
        }
    }
}

template<int width>
static inline void nvarray_repeated_row_dispatch(
        const double *source, double *target, const double *values,
        Py_ssize_t size, int op, bool reverse) {
    switch (op) {
    case 0: nvarray_repeated_row_loop<width, 0>(source, target, values, size); break;
    case 1:
        if (reverse) nvarray_repeated_row_loop<width, 1, true>(source, target, values, size);
        else nvarray_repeated_row_loop<width, 1>(source, target, values, size);
        break;
    case 2: nvarray_repeated_row_loop<width, 2>(source, target, values, size); break;
    default:
        if (reverse) nvarray_repeated_row_loop<width, 3, true>(source, target, values, size);
        else nvarray_repeated_row_loop<width, 3>(source, target, values, size);
    }
}

Py_NO_INLINE void nvarray_repeated_row_arithmetic(
        const double *source, double *target, const double *values,
        Py_ssize_t size, Py_ssize_t width, int op, bool reverse) noexcept {
    switch (width) {
    case 2: nvarray_repeated_row_dispatch<2>(source, target, values, size, op, reverse); break;
    case 3: nvarray_repeated_row_dispatch<3>(source, target, values, size, op, reverse); break;
    case 4: nvarray_repeated_row_dispatch<4>(source, target, values, size, op, reverse); break;
    }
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

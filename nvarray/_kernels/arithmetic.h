#pragma once

#include <Python.h>
#include <cstdint>
#include <cstring>

inline uint64_t nvarray_quiet_extreme_bits(uint64_t abits, uint64_t bbits,
                                           int op, uint64_t *signaling) noexcept {
    constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
    constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
    const uint64_t nan_a = (abits & magnitude) > infinity;
    const uint64_t nan_b = (bbits & magnitude) > infinity;
    const uint64_t unordered = uint64_t(0) - (nan_a | nan_b);
    const uint64_t safe_a = abits & ~unordered, safe_b = bbits & ~unordered;
    double x, y;
    std::memcpy(&x, &safe_a, sizeof(x));
    std::memcpy(&y, &safe_b, sizeof(y));
    const uint64_t select_a = uint64_t(0) - (uint64_t(op == 0 ? x > y : x < y) | nan_a);
    const uint64_t selected = (abits & select_a) | (bbits & ~select_a);
    *signaling |= (nan_a | nan_b) & ((selected & UINT64_C(0x0008000000000000)) == 0);
    return selected;
}

void nvarray_scalar_power_arithmetic(const double *source, double *out,
                                            Py_ssize_t size, Py_ssize_t step,
                                            int mode) noexcept;

void nvarray_repeated_row_arithmetic(const double *source, double *target,
                                      const double *values, Py_ssize_t size,
                                      Py_ssize_t width, int op, bool reverse, bool column) noexcept;

void nvarray_divide_inplace_column(double *data, const double *divisors,
                                   Py_ssize_t rows, Py_ssize_t width) noexcept;

void nvarray_strided_repeated_row_arithmetic(
        const double *source, double *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t source_row,
        Py_ssize_t source_column, Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column,
        int op, bool reverse) noexcept;

bool nvarray_try_dense_column_broadcast(
        const double *source, void *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t value_row, int op) noexcept;

void nvarray_strided_broadcast_compare(
        const double *source, unsigned char *target, const double *values,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t source_row, Py_ssize_t source_column,
        Py_ssize_t value_row, Py_ssize_t value_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op) noexcept;

void nvarray_xor_three_truth_int64(const int64_t *source, unsigned char *target,
                                  Py_ssize_t size, bool first, bool second, bool third) noexcept;

void nvarray_clip_repeated_row(const double *source, const double *lower,
                               const double *upper, double *target,
                               Py_ssize_t size, Py_ssize_t width) noexcept;

uint64_t nvarray_strided_pair_extreme(const double *left, const double *right,
                                     double *target, Py_ssize_t size,
                                     Py_ssize_t left_step, Py_ssize_t right_step,
                                     int op) noexcept;

uint64_t nvarray_strided_broadcast_extreme(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row,
        Py_ssize_t left_column, Py_ssize_t right_row, Py_ssize_t right_column,
        Py_ssize_t target_row, Py_ssize_t target_column, int op, bool nan_free) noexcept;

void nvarray_short_column_sum(const double *source, double *target,
                              Py_ssize_t rows, Py_ssize_t columns,
                              Py_ssize_t column_step, bool mean) noexcept;
void nvarray_short_column_truth(const double *source, unsigned char *target,
                                Py_ssize_t rows, Py_ssize_t columns,
                                Py_ssize_t column_step, bool all) noexcept;

bool nvarray_bounded_broadcast_divmod(
        const double *left, const double *right, double *target,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t left_row, Py_ssize_t left_col,
        Py_ssize_t right_row, Py_ssize_t right_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool quotient) noexcept;

bool nvarray_bounded_mixed_divmod(
        const double *floating, const int64_t *integer, double *target,
        Py_ssize_t rows, Py_ssize_t width, Py_ssize_t float_row, Py_ssize_t float_col,
        Py_ssize_t int_row, Py_ssize_t int_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool quotient, bool integer_left) noexcept;

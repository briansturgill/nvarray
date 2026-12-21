#pragma once

#include <Python.h>
#include <cstdint>
#include <vector>

struct nvarray_sort_scratch {
    std::vector<int64_t> values;
    std::vector<int64_t> positions;
};

static inline int nvarray_sort_bit_length(uint64_t bits) noexcept {
#if defined(__GNUC__) || defined(__clang__)
    return 64 - __builtin_clzll(bits);
#else
    int length = 0;
    while (bits) { ++length; bits >>= 1; }
    return length;
#endif
}

int nvarray_sort_direction(const void *source, Py_ssize_t stride,
                                  Py_ssize_t count, int kind);

void nvarray_small_sort_indices(const void *source, Py_ssize_t stride,
                                 Py_ssize_t count, int kind, int64_t *out, bool descending) noexcept;

void nvarray_sort_float_triplets(const double *source, void *target,
        Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t column_step,
        bool descending, bool indices) noexcept;

void nvarray_sort_indices(const void *source, Py_ssize_t stride,
        Py_ssize_t count, int kind, int64_t *out, bool descending,
        nvarray_sort_scratch &scratch, bool float_radix);

void nvarray_sort_integer_values(const int64_t *source, Py_ssize_t stride,
        Py_ssize_t count, int64_t *out, Py_ssize_t output_stride,
        int64_t *work, bool descending, nvarray_sort_scratch &scratch) noexcept;

void nvarray_sort_boolean_values(const unsigned char *source, Py_ssize_t stride,
        Py_ssize_t count, unsigned char *out, Py_ssize_t output_stride,
        bool descending) noexcept;

bool nvarray_sort16_columns(const void *source, void *target,
        Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
        int kind, bool indices) noexcept;

bool nvarray_sort_columns(const char *source, char *target,
        Py_ssize_t count, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
        Py_ssize_t first, Py_ssize_t last, int kind, bool indices, bool descending,
        bool float_radix) noexcept;

void nvarray_sort_rows(const void *source, Py_ssize_t row_stride,
                              Py_ssize_t col_stride, Py_ssize_t rows,
                              Py_ssize_t cols, int kind, int64_t *out);

#pragma once

#include <Python.h>
#include <cstdint>
#include "columns.h"

void nvarray_copy_fortran_words(const char *source, char *target,
                                       const Py_ssize_t *shape, int ndim) noexcept;

void nvarray_stack_last_three_native(const uint64_t *left, const uint64_t *right,
                                            uint64_t *target, Py_ssize_t rows,
                                            Py_ssize_t left_step, Py_ssize_t right_step);

void nvarray_fortran_three_columns(const uint64_t *source, uint64_t *target,
                                             Py_ssize_t rows) noexcept;

bool nvarray_stack_vector_words(const char *first, const char *second, const char *third,
        char *target, Py_ssize_t rows, Py_ssize_t count,
        Py_ssize_t first_step, Py_ssize_t second_step, Py_ssize_t third_step) noexcept;

bool nvarray_stack_columns(const char *first, const char *second, char *target,
        Py_ssize_t rows, Py_ssize_t middle, Py_ssize_t cols, int axis, int bytes) noexcept;
void nvarray_select_columns(const char *source, const char *scalar, const unsigned char *mask,
        char *target, Py_ssize_t rows, Py_ssize_t middle, Py_ssize_t cols,
        Py_ssize_t mask_step, bool select_array, int bytes) noexcept;

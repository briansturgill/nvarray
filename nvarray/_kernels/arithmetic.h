#pragma once

#include <Python.h>
#include <cstdint>

void nvarray_scalar_power_arithmetic(const double *source, double *out,
                                            Py_ssize_t size, Py_ssize_t step,
                                            int mode) noexcept;

void nvarray_repeated_row_arithmetic(const double *source, double *target,
                                      const double *values, Py_ssize_t size,
                                      Py_ssize_t width, int op, bool reverse) noexcept;

void nvarray_short_column_sum(const double *source, double *target,
                              Py_ssize_t rows, Py_ssize_t columns,
                              Py_ssize_t column_step, bool mean) noexcept;
void nvarray_short_column_truth(const double *source, unsigned char *target,
                                Py_ssize_t rows, Py_ssize_t columns,
                                Py_ssize_t column_step, bool all) noexcept;

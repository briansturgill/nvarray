#pragma once

#include "side.h"

#include <cstdint>

// Where each query belongs in the sorted `data`, before its equals or after them. The
// queries are packed, and of kind float64 if the data or the queries are, or int64.
// NaNs count as the largest.
void nvarray_search(const nvarray_side *data, Py_ssize_t size, const void *queries, Py_ssize_t count, int kind,
                    bool right, int64_t *out) noexcept;

// Follow the line through the points, as numpy.interp does. Errors are left in the
// floating-point state.
void nvarray_interp(const double *queries, Py_ssize_t count, const double *points, Py_ssize_t point_step,
                    const double *values, Py_ssize_t value_step, Py_ssize_t size, double left, double right,
                    double *out) noexcept;

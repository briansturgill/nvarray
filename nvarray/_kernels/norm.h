#pragma once

#include "side.h"

// Add up |x|, or x * x and take the root, over the axes whose bit is set in `folded`. `out` is contiguous and
// holds one element for each place along the other axes. What rounding loses is kept and
// added at the end, so the answer hardly depends on the layout or the machine. The answer
// for floats that overflow is infinite. Returns whether that happened to finite numbers.
bool nvarray_norm_sums(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded,
                       bool squares, double *out) noexcept;

// The singular values of a matrix, of which there are as many as its shorter side. `values`
// has room for them. Returns 0, or nvarray_not_finite, nvarray_not_found or nvarray_no_memory.
enum { nvarray_not_finite = 1, nvarray_not_found = 2, nvarray_no_memory = 3 };
int nvarray_singular_values(const nvarray_side *matrix, const Py_ssize_t *dims, double *values) noexcept;

// The determinant of n x n elements, which are used up. Adds nvarray_invalid and
// nvarray_overflow to `status`.
double nvarray_determinant(double *work, Py_ssize_t n, int *status) noexcept;

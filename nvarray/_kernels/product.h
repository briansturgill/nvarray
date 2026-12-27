#pragma once

#include "side.h"

// Rows of `left` times rows of `right`, as in dot, matmul and inner. A side's steps are
// those of its own remaining axes, and `left_step` and `right_step` walk the axis that is
// summed. `out` is contiguous: first the axes of `left`, then those of `right`. `kind` is
// the widest of the two.
//
// Each cell is added up in order. When there are too few cells to do several at once, a
// sum of 32 or more is split in eight parts, taking every eighth product. Every product is
// rounded before it is added, on every machine.
void nvarray_product(const nvarray_side *left, const Py_ssize_t *left_dims, int left_ndim, Py_ssize_t left_step,
                     const nvarray_side *right, const Py_ssize_t *right_dims, int right_ndim, Py_ssize_t right_step,
                     Py_ssize_t length, int kind, void *out) noexcept;

// Rows of `left` times the matching rows of `right`, as in vecdot. Both are broadcast to
// `dims`. The products are added as sum() would add them.
// Returns nvarray_invalid and nvarray_overflow for what went wrong.
int nvarray_paired_product(const nvarray_side *left, Py_ssize_t left_step, const nvarray_side *right,
                            Py_ssize_t right_step, const Py_ssize_t *dims, int ndim, Py_ssize_t length, int kind,
                            void *out) noexcept;

// Cross products of rows with two or three elements. The result has three for each row, or
// one when both sides have two. `kind` is float64 or int64. Returns what went wrong.
int nvarray_cross(const nvarray_side *left, Py_ssize_t left_size, Py_ssize_t left_step, const nvarray_side *right,
                  Py_ssize_t right_size, Py_ssize_t right_step, const Py_ssize_t *dims, int ndim, int kind,
                  void *out) noexcept;

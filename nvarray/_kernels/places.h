#pragma once

#include "side.h"

#include <cstdint>

// Where the elements are that are not zero. There are `count` of them, and each axis
// has a target for its coordinates, written `step` apart.
void nvarray_nonzero(const nvarray_side *source, const Py_ssize_t *dims, int ndim, Py_ssize_t count,
                     int64_t *const *targets, Py_ssize_t step) noexcept;

// Split flat indices into coordinates. `order` lists the axes from the fastest to the
// slowest. False if an index is out of range.
bool nvarray_unravel(const int64_t *indices, Py_ssize_t size, const Py_ssize_t *dims, const int *order,
                     int ndim, int64_t *const *targets) noexcept;

// Count how often each bin comes up, or add up the weights that go with it.
void nvarray_count_bins(const int64_t *bins, Py_ssize_t size, int64_t *counts, Py_ssize_t length) noexcept;
void nvarray_add_weights(const int64_t *bins, const double *weights, Py_ssize_t size, double *sums) noexcept;

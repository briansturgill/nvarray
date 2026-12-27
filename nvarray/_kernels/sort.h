#pragma once

#include "side.h"

#include <cstdint>

// Sort along one axis into a contiguous array: the values, or with `places` where they
// came from. Equal elements keep their order, and NaNs count as the largest. False if
// there was no memory to work in.
bool nvarray_sort(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis, bool descending,
                  bool places, void *out) noexcept;

// Put the rows of a matrix in order by their first difference. `order` gets their places.
void nvarray_sort_rows(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, int64_t *order) noexcept;

// Find where each run of equal rows starts, once they are in order. Returns how many
// runs there are. Without an `order` the rows lie in order themselves.
Py_ssize_t nvarray_groups(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, const int64_t *order,
                          bool equal_nan, int64_t *starts) noexcept;

// Leave the first of equals in a sorted run, with `starts` for where each one was, or null.
// Returns how many are left.
Py_ssize_t nvarray_distinct(void *values, int kind, Py_ssize_t size, bool equal_nan, int64_t *starts) noexcept;

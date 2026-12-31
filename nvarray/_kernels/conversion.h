#pragma once

#include "side.h"

#include <cstdint>

PyObject *nvarray_fill_long_iterator(PyObject *iterator, int64_t *target, Py_ssize_t count,
                                     Py_ssize_t *position);

// For a list or tuple of rows, each a list or tuple of `columns` plain floats or ints: the kind
// they make, or -1 if it is anything else.
int nvarray_rows_kind(PyObject *rows, Py_ssize_t columns) noexcept;

// Whether lists or tuples, up to `depth` inside each other, hold a bool, or else anything but bools.
bool nvarray_lists(PyObject *values, bool bools, int depth) noexcept;

// Read such rows. False if a number is too large.
bool nvarray_read_rows(PyObject *rows, Py_ssize_t columns, void *out, int kind) noexcept;

// Copy numbers of any other type into a packed array of kind `kind`. `family` is 'i', 'u',
// 'f' or 'b' for integers, unsigned, floats and bools of `width` bytes, `swapped` ones have
// their bytes the other way round, and strides count bytes. False if a number has no int64.
bool nvarray_import(const char *source, const Py_ssize_t *strides, const Py_ssize_t *dims, int ndim,
                    char family, int width, bool swapped, void *out, int kind) noexcept;

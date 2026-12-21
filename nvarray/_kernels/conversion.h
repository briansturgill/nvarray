#pragma once

#include <Python.h>
#include <cstdint>

PyObject *nvarray_fill_long_iterator(PyObject *iterator, int64_t *target,
                                            Py_ssize_t count, Py_ssize_t *position);

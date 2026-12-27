#pragma once

#include <Python.h>

// One operand. `kind` is 0 for float64, 1 for int64, 2 for bool. Steps count
// elements. A step of zero repeats a value, so a Python number is an operand
// whose steps are all zero.
struct nvarray_side {
    const void *data;
    int kind;
    Py_ssize_t steps[4];
};

// Every loop over two operands has this shape. The output is contiguous.
typedef void (*nvarray_loop)(const void *left, Py_ssize_t left_step,
                             const void *right, Py_ssize_t right_step,
                             void *out, Py_ssize_t size);

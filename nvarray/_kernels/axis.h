#pragma once

#include <Python.h>

static inline Py_ssize_t nvarray_next_axis_slice(
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t *coordinates,
    Py_ssize_t ndim, Py_ssize_t scan_axis, Py_ssize_t offset
) noexcept {
    for (Py_ssize_t i = ndim - 1; i >= 0; --i) {
        if (i == scan_axis) continue;
        if (coordinates[i] + 1 < dims[i]) {
            ++coordinates[i];
            return offset + steps[i];
        }
        offset -= coordinates[i] * steps[i];
        coordinates[i] = 0;
    }
    return offset;
}

#pragma once

#include <Python.h>
#include <cstdint>

void nvarray_search(
    const void *data, Py_ssize_t size, Py_ssize_t step, int source_kind, const void *queries,
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
    Py_ssize_t count, int query_kind, bool right, int64_t *target
) noexcept;

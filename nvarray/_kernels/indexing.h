#pragma once

#include <Python.h>
#include <cstdint>

bool nvarray_checked_index_offsets(
        const int64_t *indices, Py_ssize_t *destinations, Py_ssize_t count,
        Py_ssize_t length, Py_ssize_t origin, Py_ssize_t step) noexcept;

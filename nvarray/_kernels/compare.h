#pragma once

#include "side.h"

// Compare two broadcast operands. `op` follows Python: < <= == != > >=.
void nvarray_compare(const nvarray_side *left, const nvarray_side *right,
                     unsigned char *out, const Py_ssize_t *out_steps,
                     const Py_ssize_t *dims, int ndim, int op) noexcept;

// The short lane: operands that already form one run and need no axis setup.
// The output is contiguous and shares no memory with either input.
void nvarray_compare_run(const void *left, int left_kind, Py_ssize_t left_step,
                         const void *right, int right_kind, Py_ssize_t right_step,
                         unsigned char *out, Py_ssize_t size, int op) noexcept;

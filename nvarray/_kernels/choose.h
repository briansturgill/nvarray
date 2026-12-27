#pragma once

#include "side.h"

// Take each element from `yes` where `test` is true, and from `no` elsewhere. All three
// are broadcast to `dims`. `out` is contiguous and shares no memory with them.
void nvarray_choose(const nvarray_side *test, const nvarray_side *yes, const nvarray_side *no, void *out,
                    int out_kind, const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim) noexcept;

// Is |a - b| <= absolute + relative * |b|? Infinities are close only to themselves, and
// NaNs only to each other, and then only if `nan_too`.
void nvarray_is_close(const nvarray_side *left, const nvarray_side *right, unsigned char *out,
                      const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim, double relative,
                      double absolute, bool nan_too) noexcept;

#pragma once

#include "side.h"

// One input. The first group keeps the input's type, the second answers in float64,
// and the third in bool.
enum nvarray_single_operation {
    nvarray_negative, nvarray_absolute, nvarray_positive, nvarray_invert, nvarray_sign,
    nvarray_square_root, nvarray_floor, nvarray_ceil, nvarray_trunc, nvarray_rint,
    nvarray_is_nan, nvarray_is_inf, nvarray_is_finite, nvarray_is_minus_inf, nvarray_is_plus_inf,
    nvarray_sign_bit, nvarray_logical_not,
    // The math library's functions come with a loop of their own.
    nvarray_library
};

// The caller has ruled out types that have no answer. `loop` is null, or the loop to use
// in place of the operation's own. Returns what a square root or a library function ran
// into, as nvarray_calculate() does. The others have nothing to report.
int nvarray_single(const nvarray_side *source, void *out, int out_kind, const Py_ssize_t *out_steps,
                   const Py_ssize_t *dims, int ndim, int op, nvarray_loop loop) noexcept;

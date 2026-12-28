#pragma once

#include "side.h"

// What a float calculation ran into. The flags the caller had are untouched.
enum { nvarray_invalid = 1, nvarray_divide_by_zero = 2, nvarray_overflow = 4 };

enum nvarray_operation {
    nvarray_add, nvarray_subtract, nvarray_multiply, nvarray_divide,
    nvarray_and, nvarray_or, nvarray_xor, nvarray_shift_left, nvarray_shift_right,
    nvarray_logical_and, nvarray_logical_or, nvarray_logical_xor,
    nvarray_floor_divide, nvarray_remainder, nvarray_power,
    nvarray_maximum, nvarray_minimum, nvarray_fmax, nvarray_fmin, nvarray_copysign,
    // These two always come with a loop.
    nvarray_hypot, nvarray_arctan2
};

// Calculate with two broadcast operands. The caller has ruled out type pairs
// that have no answer, and gives an output of the result's type. `loop` is
// null, or the loop to use in place of the operation's own.
int nvarray_calculate(const nvarray_side *left, const nvarray_side *right,
                      void *out, int out_kind, const Py_ssize_t *out_steps,
                      const Py_ssize_t *dims, int ndim, int op,
                      nvarray_loop loop) noexcept;

// The short lane: operands that already form one run and need no axis setup.
// The output is contiguous, and separate from the inputs or exactly one of them.
int nvarray_calculate_run(const void *left, int left_kind, Py_ssize_t left_step,
                          const void *right, int right_kind, Py_ssize_t right_step,
                          void *out, int out_kind, Py_ssize_t size, int op,
                          nvarray_loop loop) noexcept;

// Add to, subtract from, multiply or divide a few floats where they are. False if there is
// something to warn about, and then nothing has changed.
enum { nvarray_few = 128 };
bool nvarray_change_few(double *numbers, const double *other, Py_ssize_t step, Py_ssize_t size, int op) noexcept;

// The loops of nvarray_floor_divide, nvarray_remainder and integer nvarray_power.
nvarray_loop nvarray_divmod_loop(int op, int left_kind, int right_kind) noexcept;

// The loops of nvarray_maximum and the operations after it. A short run has its own.
nvarray_loop nvarray_extreme_loop(int op, int left_kind, int right_kind, bool is_short) noexcept;

// An integer power has no answer for these exponents.
bool nvarray_any_negative(const nvarray_side *side, const Py_ssize_t *dims, int ndim) noexcept;

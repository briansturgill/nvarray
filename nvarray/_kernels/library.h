#pragma once

#include "side.h"

// The functions of the math library, in the order of the names in _single.pxi.
enum nvarray_library_function {
    nvarray_call_log, nvarray_call_log10, nvarray_call_log2, nvarray_call_log1p,
    nvarray_call_exp, nvarray_call_expm1, nvarray_call_arcsin, nvarray_call_arcsinh,
    nvarray_call_arctan, nvarray_call_sinh,
    nvarray_call_sin, nvarray_call_cos, nvarray_call_tan, nvarray_call_arccos
};

// The loop that calls one of them. Its right operand is not used.
nvarray_loop nvarray_library_loop_for(int call, int kind) noexcept;

// Loops over two float inputs.
void nvarray_hypot_loop(const void *left, Py_ssize_t left_step, const void *right,
                        Py_ssize_t right_step, void *out, Py_ssize_t size);
void nvarray_arctan2_loop(const void *left, Py_ssize_t left_step, const void *right,
                          Py_ssize_t right_step, void *out, Py_ssize_t size);
void nvarray_power_loop(const void *left, Py_ssize_t left_step, const void *right,
                        Py_ssize_t right_step, void *out, Py_ssize_t size);

// The same where one exponent can cover only a part of the output. A plain 0.5 means
// square root, as in NumPy. An array of exponents does not, even where one value covers
// a whole row: -inf ** 0.5 is inf there.
void nvarray_power_rows_loop(const void *left, Py_ssize_t left_step, const void *right,
                             Py_ssize_t right_step, void *out, Py_ssize_t size);

// Vector math lets this thread's loops take the vector functions, until the end of the
// scope. Their answers can differ from the library's in the last bits.
bool nvarray_switch_vector_math(bool enabled) noexcept;

struct nvarray_vector_math_scope {
    bool previous = false, changed = false;
    void use(bool enabled) noexcept {
        previous = nvarray_switch_vector_math(enabled);
        changed = true;
    }
    ~nvarray_vector_math_scope() {
        if (changed) nvarray_switch_vector_math(previous);
    }
};

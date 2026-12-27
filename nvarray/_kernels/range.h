#pragma once

#include <Python.h>
#include <cstdint>

// start + i * step. int64 wraps. The float index has to be exact, below 2**53.
void nvarray_int_range(int64_t *out, Py_ssize_t size, int64_t start, int64_t step) noexcept;
void nvarray_float_range(double *out, Py_ssize_t size, double start, double step) noexcept;

// The same float values as int64, or as whether they are true. The first is false, and
// the output unfinished, where a value has no int64.
bool nvarray_float_range_as_int(int64_t *out, Py_ssize_t size, double start, double step) noexcept;
void nvarray_float_range_as_bool(unsigned char *out, Py_ssize_t size, double start, double step) noexcept;

// Evenly spaced values between each pair of ends, for linspace. The output has the shape
// (outer, count, inner), and there is a pair for each of the outer * inner lines. `parts`
// is how many steps lie between the ends. `steps` gets the step of every line.
void nvarray_spread(double *out, Py_ssize_t outer, Py_ssize_t count, Py_ssize_t inner,
                    const double *first, const double *last, double *steps,
                    Py_ssize_t parts, bool endpoint) noexcept;

#include "arithmetic.h"
#include <cmath>

template <int mode, bool contiguous>
static void nvarray_scalar_power_loop(const double *source, double *out,
                                       Py_ssize_t size, Py_ssize_t stride) noexcept {
    const Py_ssize_t step = contiguous ? 1 : stride;
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double value = source[i * step];
        if (mode == 3) out[i] = value * value;
        else if (mode == 4) out[i] = 1.0 / value;
        else out[i] = std::sqrt(value);
    }
}

// Keep the selected arithmetic out of the branch that chooses the exponent.
// Clang can otherwise execute unselected operations and set warning flags.
template <int mode>
Py_NO_INLINE static void nvarray_scalar_power_mode(const double *source, double *out,
                                                    Py_ssize_t size, Py_ssize_t step) noexcept {
    if (step == 1) nvarray_scalar_power_loop<mode, true>(source, out, size, step);
    else nvarray_scalar_power_loop<mode, false>(source, out, size, step);
}

void nvarray_scalar_power_arithmetic(const double *source, double *out,
                                            Py_ssize_t size, Py_ssize_t step,
                                            int mode) noexcept {
    if (mode == 3) nvarray_scalar_power_mode<3>(source, out, size, step);
    else if (mode == 4) nvarray_scalar_power_mode<4>(source, out, size, step);
    else nvarray_scalar_power_mode<5>(source, out, size, step);
}

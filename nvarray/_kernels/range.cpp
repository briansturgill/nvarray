// Evenly spaced numbers, for arange and linspace.
#if defined(__GNUC__) && !defined(__clang__)
#pragma GCC optimize("O3,fp-contract=off")
#endif
#include "range.h"

#include <limits>

// The product is rounded before the addition on every machine, as Python does it.
#if defined(__clang__)
#pragma clang fp contract(off)
#elif defined(_MSC_VER)
#pragma fp_contract(off)
#endif

namespace {

// Eight at a time, each a fixed distance from the first. Compilers find no vector in one
// long sum, and turning a Py_ssize_t into a double has none on most machines. (GCC 13
// gets wrong answers from eight sums side by side.)
constexpr int lanes = 8;

}  // namespace

void nvarray_int_range(int64_t *out, Py_ssize_t size, int64_t start, int64_t step) noexcept {
    const uint64_t stride = uint64_t(step);
    uint64_t first = uint64_t(start), away[lanes];
    for (int j = 0; j < lanes; ++j) away[j] = uint64_t(j) * stride;
    Py_ssize_t i = 0;
#if defined(__clang__)
    // Clang does better with sums side by side.
    constexpr int many = 2 * lanes;
    uint64_t at[many];
    for (int j = 0; j < many; ++j) at[j] = first + uint64_t(j) * stride;
    for (; i + many <= size; i += many)
        for (int j = 0; j < many; ++j) {
            out[i + j] = int64_t(at[j]);
            at[j] += many * stride;
        }
    first = at[0];
#endif
    for (; i + lanes <= size; i += lanes, first += lanes * stride)
        for (int j = 0; j < lanes; ++j) out[i + j] = int64_t(first + away[j]);
    for (int j = 0; i < size; ++i, ++j) out[i] = int64_t(first + away[j]);
}

void nvarray_float_range(double *out, Py_ssize_t size, double start, double step) noexcept {
    double index = 0.0, away[lanes];
    for (int j = 0; j < lanes; ++j) away[j] = j;
    Py_ssize_t i = 0;
    for (; i + lanes <= size; i += lanes, index += lanes)
        for (int j = 0; j < lanes; ++j) out[i + j] = start + (index + away[j]) * step;
    for (int j = 0; i < size; ++i, ++j) out[i] = start + (index + away[j]) * step;
}

bool nvarray_float_range_as_int(int64_t *out, Py_ssize_t size, double start, double step) noexcept {
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double value = start + double(i) * step;
        if (!(value >= -0x1p63 && value < 0x1p63)) return false;
        out[i] = int64_t(value);
    }
    return true;
}

void nvarray_float_range_as_bool(unsigned char *out, Py_ssize_t size, double start, double step) noexcept {
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = start + double(i) * step != 0.0;
}

void nvarray_spread(double *out, Py_ssize_t outer, Py_ssize_t count, Py_ssize_t inner,
                    const double *first, const double *last, double *steps,
                    Py_ssize_t parts, bool endpoint) noexcept {
    // The last value is the end itself, whatever the steps add up to.
    const Py_ssize_t rows = endpoint && count > 1 ? count - 1 : count;
    for (Py_ssize_t block_index = 0; block_index < outer; ++block_index) {
        const double *from = first + block_index * inner, *to = last + block_index * inner;
        double *step = steps + block_index * inner;
        double *target = out + block_index * count * inner;
        for (Py_ssize_t j = 0; j < inner; ++j)
            step[j] = parts > 0 ? (to[j] - from[j]) / double(parts) : to[j] - from[j];
        if (inner == 1)
            nvarray_float_range(target, rows, *from, *step);
        else
            for (Py_ssize_t i = 0; i < rows; ++i) {
                double *row = target + i * inner;
                for (Py_ssize_t j = 0; j < inner; ++j) row[j] = from[j] + double(i) * step[j];
            }
        for (Py_ssize_t j = 0; j < inner; ++j) {
            if (rows < count) target[rows * inner + j] = to[j];
            const double distance = to[j] - from[j];
            // The step is too small to exist, but the distance is not.
            if (parts > 0 && step[j] == 0.0 && distance != 0.0)
                for (Py_ssize_t i = 0; i < rows; ++i)
                    target[i * inner + j] = from[j] + double(i) / double(parts) * distance;
            if (parts <= 0) step[j] = std::numeric_limits<double>::quiet_NaN();
        }
    }
}

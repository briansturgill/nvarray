// Numbers from outside: Python's own, and arrays of types that nvarray doesn't have.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "conversion.h"
#include "error_state.h"
#include "move.h"

#include <algorithm>
#include <cfenv>
#include <cmath>
#include <cstring>
#include <limits>

PyObject *nvarray_fill_long_iterator(PyObject *iterator, int64_t *target, Py_ssize_t count,
                                     Py_ssize_t *position) {
    Py_ssize_t i = *position;
    auto next = PyIter_Next;
#if !defined(PYPY_VERSION) && !defined(Py_LIMITED_API)
    // The exact builtin iterator has a stable slot.
    if (Py_IS_TYPE(iterator, &PyRangeIter_Type))
        next = PyRangeIter_Type.tp_iternext;
#endif
    for (; i < count; ++i) {
        PyObject *item = next(iterator);
        if (!item && PyErr_ExceptionMatches(PyExc_StopIteration)) PyErr_Clear();
        // Pass the first non-exact value to the usual Python conversion.
        if (!item || !PyLong_CheckExact(item)) {
            *position = i;
            return item;
        }
        int64_t value;
#if PY_VERSION_HEX >= 0x030c0000 && !defined(PYPY_VERSION) && !defined(Py_LIMITED_API)
        const auto *integer = reinterpret_cast<const PyLongObject *>(item);
        if (PyUnstable_Long_IsCompact(integer)) {
            value = PyUnstable_Long_CompactValue(integer);
        } else
#endif
        {
            value = PyLong_AsLongLong(item);
            if (value == -1 && PyErr_Occurred()) {
                Py_DECREF(item);
                return nullptr;
            }
        }
        Py_DECREF(item);
        target[i] = value;
    }
    *position = i;
    return nullptr;
}

namespace {

constexpr Py_ssize_t batch = 256;

// Pack a batch of elements, with their bytes in this machine's order.
template<int Width> void gather_bytes(const char *from, Py_ssize_t stride, bool swapped, char *to, Py_ssize_t size) {
    if (stride == Width) std::memcpy(to, from, size * Width);
    else for (Py_ssize_t i = 0; i < size; ++i) std::memcpy(to + i * Width, from + i * stride, Width);
    if (swapped)
        for (Py_ssize_t i = 0; i < size; ++i) std::reverse(to + i * Width, to + (i + 1) * Width);
}

template<class Source, class Wide> void widen(const char *from, Py_ssize_t stride, bool swapped, void *to, Py_ssize_t size) {
    Source some[batch];
    gather_bytes<sizeof(Source)>(from, stride, swapped, reinterpret_cast<char *>(some), size);
    Wide *wide = static_cast<Wide *>(to);
    for (Py_ssize_t i = 0; i < size; ++i) wide[i] = Wide(some[i]);
}

void widen_half(const char *from, Py_ssize_t stride, bool swapped, void *to, Py_ssize_t size) {
    uint16_t some[batch];
    gather_bytes<2>(from, stride, swapped, reinterpret_cast<char *>(some), size);
    double *wide = static_cast<double *>(to);
    for (Py_ssize_t i = 0; i < size; ++i) {
        const int exponent = some[i] >> 10 & 31, fraction = some[i] & 1023;
        double x = exponent ? std::ldexp(1024 + fraction, exponent - 25) : fraction / 16777216.0;
        if (exponent == 31)
            x = fraction ? std::numeric_limits<double>::quiet_NaN() : std::numeric_limits<double>::infinity();
        wide[i] = some[i] >> 15 ? -x : x;
    }
}

// Each type goes to float64, int64 or bool first. An unsigned 64-bit integer goes to
// float64 if that is what is asked for, and has to fit an int64 otherwise.
using widening = void (*)(const char *from, Py_ssize_t stride, bool swapped, void *to, Py_ssize_t size);
widening find_widening(char family, int width, int kind, int *middle) {
    *middle = family == 'f' ? 0 : family == 'b' ? 2 : 1;
    if (family == 'f') return width == 8 ? widen<double, double> : width == 4 ? widen<float, double> : widen_half;
    if (family == 'b') return widen<unsigned char, unsigned char>;
    if (family == 'i')
        return width == 8 ? widen<int64_t, int64_t> : width == 4 ? widen<int32_t, int64_t>
             : width == 2 ? widen<int16_t, int64_t> : widen<signed char, int64_t>;
    if (width == 8 && kind == 0) {
        *middle = 0;
        return widen<uint64_t, double>;
    }
    return width == 8 ? widen<uint64_t, int64_t> : width == 4 ? widen<uint32_t, int64_t>
         : width == 2 ? widen<uint16_t, int64_t> : widen<unsigned char, int64_t>;
}

}  // namespace

bool nvarray_import(const char *source, const Py_ssize_t *strides, const Py_ssize_t *dims, int ndim,
                    char family, int width, bool swapped, void *out, int kind) noexcept {
    int middle;
    const widening widen_some = find_widening(family, width, kind, &middle);
    const Py_ssize_t inner = dims[ndim - 1], stride = strides[ndim - 1], out_width = kind == 2 ? 1 : 8;
    const Py_ssize_t packed[] = {1};
    char *to = static_cast<char *>(out);
    Py_ssize_t at[4] = {};
    for (int axis = 0; axis < ndim; ++axis)
        if (!dims[axis]) return true;
    const float_state before = read_state();
    const int rounding = std::fegetround();
    if (rounding != FE_TONEAREST) std::fesetround(FE_TONEAREST);
    bool fits = true;
    while (fits) {
        const char *from = source;
        for (int axis = 0; axis < ndim - 1; ++axis) from += at[axis] * strides[axis];
        for (Py_ssize_t start = 0; start < inner && fits; start += batch, to += batch * out_width) {
            const Py_ssize_t size = std::min(batch, inner - start);
            int64_t some[batch];
            widen_some(from + start * stride, stride, swapped, some, size);
            if (family == 'u' && width == 8 && kind == 1) {
                int64_t all = 0;
                for (Py_ssize_t i = 0; i < size; ++i) all |= some[i];
                fits = all >= 0;
            }
            const nvarray_side side = {some, middle, {1, 0, 0, 0}};
            if (nvarray_convert(&side, to, kind, packed, &size, 1)) fits = false;
        }
        to -= (inner + batch - 1) / batch * batch * out_width - inner * out_width;
        int axis = ndim - 2;
        while (axis >= 0 && ++at[axis] == dims[axis]) at[axis--] = 0;
        if (axis < 0) break;
    }
    if (rounding != FE_TONEAREST) std::fesetround(rounding);
    if (read_state() != before) write_state(before);
    return fits;
}

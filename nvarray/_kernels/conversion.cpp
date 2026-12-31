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

int nvarray_rows_kind(PyObject *rows, Py_ssize_t columns) noexcept {
    int kind = 1;
    if (!PyList_CheckExact(rows) && !PyTuple_CheckExact(rows)) return -1;
    for (Py_ssize_t i = 0; i < PySequence_Fast_GET_SIZE(rows); ++i) {
        PyObject *row = PySequence_Fast_GET_ITEM(rows, i);
        if (!PyList_CheckExact(row) && !PyTuple_CheckExact(row)) return -1;
        if (PySequence_Fast_GET_SIZE(row) != columns) return -1;
        PyObject **items = PySequence_Fast_ITEMS(row);
        for (Py_ssize_t j = 0; j < columns; ++j)
            if (PyFloat_CheckExact(items[j])) kind = 0;
            else if (!PyLong_CheckExact(items[j])) return -1;
    }
    return kind;
}

bool nvarray_lists(PyObject *values, bool bools, int depth) noexcept {
    if (!PyList_Check(values) && !PyTuple_Check(values)) return false;
    PyObject **items = PySequence_Fast_ITEMS(values);
    const PyTypeObject *fine = nullptr;  // Usually they are all of one type.
    for (Py_ssize_t i = 0, size = PySequence_Fast_GET_SIZE(values); i < size; ++i) {
        const PyTypeObject *type = Py_TYPE(items[i]);
        if (type == fine) continue;
        if ((type == &PyBool_Type) == bools && !PyList_Check(items[i]) && !PyTuple_Check(items[i])) return true;
        if (type == &PyFloat_Type || type == &PyLong_Type || type == &PyBool_Type) {
            fine = type;
        } else if (depth > 1 && nvarray_lists(items[i], bools, depth - 1)) {
            return true;
        }
    }
    return false;
}

bool nvarray_read_rows(PyObject *rows, Py_ssize_t columns, void *out, int kind) noexcept {
    double *floats = static_cast<double *>(out);
    int64_t *integers = static_cast<int64_t *>(out);
    for (Py_ssize_t i = 0; i < PySequence_Fast_GET_SIZE(rows); ++i) {
        PyObject **items = PySequence_Fast_ITEMS(PySequence_Fast_GET_ITEM(rows, i));
        for (Py_ssize_t j = 0; j < columns; ++j, ++floats, ++integers) {
            if (PyFloat_CheckExact(items[j])) {
                *floats = PyFloat_AS_DOUBLE(items[j]);
                continue;
            }
            if (kind == 0) *floats = PyLong_AsDouble(items[j]);
            else *integers = PyLong_AsLongLong(items[j]);
            if ((kind == 0 ? *floats == -1 : *integers == -1) && PyErr_Occurred()) {
                PyErr_Clear();
                return false;
            }
        }
    }
    return true;
}

namespace {

constexpr Py_ssize_t batch = 256;

// A 16-bit float, which C++ doesn't have.
struct half {
    uint16_t bits;
    explicit operator double() const {
        const int exponent = bits >> 10 & 31, fraction = bits & 1023;
        double x = exponent ? std::ldexp(1024 + fraction, exponent - 25) : fraction / 16777216.0;
        if (exponent == 31)
            x = fraction ? std::numeric_limits<double>::quiet_NaN() : std::numeric_limits<double>::infinity();
        return bits >> 15 ? -x : x;
    }
};

template<class Source> Source read_as(const char *from) {
    Source value;
    std::memcpy(&value, from, sizeof(Source));
    return value;
}

template<class Source> Source read_swapped(const char *from) {
    char bytes[sizeof(Source)];
    std::reverse_copy(from, from + sizeof(Source), bytes);
    return read_as<Source>(bytes);
}

// `stride` counts bytes, and `every` elements of the target.
template<class Source, class Wide>
void widen(const char *from, Py_ssize_t stride, bool swapped, void *to, Py_ssize_t every, Py_ssize_t size) {
    constexpr Py_ssize_t width = sizeof(Source);
    Wide *wide = static_cast<Wide *>(to);
    if (swapped)
        for (Py_ssize_t i = 0; i < size; ++i) wide[i * every] = Wide(read_swapped<Source>(from + i * stride));
    else if (stride == width && every == 1)
        for (Py_ssize_t i = 0; i < size; ++i) wide[i] = Wide(read_as<Source>(from + i * width));
    else
        for (Py_ssize_t i = 0; i < size; ++i) wide[i * every] = Wide(read_as<Source>(from + i * stride));
}

// Each type goes to float64, int64 or bool first. An unsigned 64-bit integer goes to
// float64 if that is what is asked for, and has to fit an int64 otherwise.
using widening = void (*)(const char *from, Py_ssize_t stride, bool swapped, void *to, Py_ssize_t every, Py_ssize_t size);
widening find_widening(char family, int width, int kind, int *middle) {
    *middle = family == 'f' ? 0 : family == 'b' ? 2 : 1;
    if (family == 'f') return width == 8 ? widen<double, double> : width == 4 ? widen<float, double> : widen<half, double>;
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
    int middle, axes = 0;
    const widening widen_some = find_widening(family, width, kind, &middle);
    const Py_ssize_t out_width = kind == 2 ? 1 : 8;
    // Axes that follow each other in memory are one. `every` is a step in the target.
    Py_ssize_t sizes[4] = {1}, steps[4] = {width}, every[4] = {1}, at[4] = {};
    for (int axis = 0; axis < ndim; ++axis) {
        if (!dims[axis]) return true;
        if (dims[axis] == 1) continue;
        if (axes && steps[axes - 1] == dims[axis] * strides[axis]) sizes[--axes] *= dims[axis];
        else sizes[axes] = dims[axis];
        steps[axes++] = strides[axis];
    }
    if (!axes) axes = 1;
    every[axes - 1] = 1;
    for (int axis = axes - 1; axis > 0; --axis) every[axis - 1] = every[axis] * sizes[axis];
    // Rows of a few elements go column by column.
    if (axes > 1 && sizes[axes - 1] < 8 && sizes[axes - 2] > sizes[axes - 1]) {
        std::swap(sizes[axes - 1], sizes[axes - 2]);
        std::swap(steps[axes - 1], steps[axes - 2]);
        std::swap(every[axes - 1], every[axes - 2]);
    }
    const Py_ssize_t inner = sizes[axes - 1], stride = steps[axes - 1], out_step = every[axes - 1];
    const float_state before = read_state();
    const int rounding = std::fegetround();
    if (rounding != FE_TONEAREST) std::fesetround(FE_TONEAREST);
    bool fits = true;
    while (fits) {
        const char *from = source;
        char *to = static_cast<char *>(out);
        for (int axis = 0; axis < axes - 1; ++axis) {
            from += at[axis] * steps[axis];
            to += at[axis] * every[axis] * out_width;
        }
        const bool unsure = family == 'u' && width == 8 && kind == 1;
        if (middle == kind && !unsure) widen_some(from, stride, swapped, to, out_step, inner);
        else for (Py_ssize_t start = 0; start < inner && fits; start += batch) {
            const Py_ssize_t size = std::min(batch, inner - start);
            int64_t some[batch];
            widen_some(from + start * stride, stride, swapped, some, 1, size);
            if (unsure) {
                int64_t all = 0;
                for (Py_ssize_t i = 0; i < size; ++i) all |= some[i];
                fits = all >= 0;
            }
            const nvarray_side side = {some, middle, {1, 0, 0, 0}};
            if (nvarray_convert(&side, to + start * out_step * out_width, kind, &out_step, &size, 1)) fits = false;
        }
        int axis = axes - 2;
        while (axis >= 0 && ++at[axis] == sizes[axis]) at[axis--] = 0;
        if (axis < 0) break;
    }
    if (rounding != FE_TONEAREST) std::fesetround(rounding);
    if (read_state() != before) write_state(before);
    return fits;
}

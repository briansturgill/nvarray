from libc.stdint cimport int64_t, uint16_t, uint64_t, uint32_t, uintptr_t, INT64_MIN
from libc.stdlib cimport calloc, free, malloc
from libc.string cimport memcpy, memmove, memset, strcmp
from libcpp.algorithm cimport sort as cpp_sort, unique as cpp_unique
from libc.math cimport (
    acos,
    asin as c_asin,
    asinh as c_asinh,
    atan as c_atan,
    atan2,
    ceil as c_ceil,
    cos as c_cos,
    exp as c_exp,
    expm1 as c_expm1,
    fabs as c_fabs,
    floor as c_floor,
    log as c_log,
    log10 as c_log10,
    log1p as c_log1p,
    log2 as c_log2,
    sinh as c_sinh,
    trunc as c_trunc,
    fmod,
    hypot as c_hypot,
    pow as c_pow,
    sin as c_sin,
    sqrt as c_sqrt,
    fmax as c_fmax,
    fmin as c_fmin,
    fma as c_fma,
    tan as c_tan,
    nearbyint,
    isnan as c_isnan,
    isfinite as c_isfinite,
    isinf as c_isinf,
    copysign as c_copysign,
    frexp,
    ldexp,
    INFINITY,
    NAN,
)
from cpython.bool cimport PyBool_Check
from cpython.bytes cimport (
    PyBytes_AS_STRING,
    PyBytes_FromStringAndSize,
    PyBytes_GET_SIZE,
)
from cpython.contextvars cimport PyContextVar_Get
from cpython.buffer cimport (
    Py_buffer,
    PyObject_GetBuffer,
    PyBuffer_Release,
    PyBuffer_IsContiguous,
    PyBUF_SIMPLE,
    PyBUF_FULL,
    PyBUF_FULL_RO,
    PyBUF_WRITABLE,
    PyBUF_FORMAT,
    PyBUF_ND,
    PyBUF_STRIDES,
    PyBUF_C_CONTIGUOUS,
    PyBUF_F_CONTIGUOUS,
    PyBUF_ANY_CONTIGUOUS,
)
from cpython.long cimport (
    PyLong_AsDouble,
    PyLong_AsLongLong,
    PyLong_AsLongLongAndOverflow,
    PyLong_AsUnsignedLongMask,
)
from cpython.float cimport PyFloat_AsDouble, PyFloat_AS_DOUBLE, PyFloat_CheckExact
from cpython.list cimport PyList_New
from cpython.iterobject cimport PySeqIter_New
from cpython.mem cimport PyMem_Malloc, PyMem_Free
from cpython.number cimport PyNumber_Index
from cpython.object cimport Py_TYPE, PyObject_GetIter
from cpython.pyport cimport PY_SSIZE_T_MAX
from cpython.ref cimport PyObject, Py_INCREF, Py_DECREF, Py_XDECREF
from cpython.slice cimport PySlice_GetIndicesEx
from cpython.tuple cimport PyTuple_GET_ITEM, PyTuple_GET_SIZE, PyTuple_New
from libcpp.vector cimport vector
cimport cython
from contextlib import contextmanager as _contextmanager
from contextvars import ContextVar as _ContextVar
from os import getenv as _getenv

_ARG_MISSING = object()


cdef extern from *:
    """
    #include <algorithm>
    #include <cmath>
    #include <cstdint>
    #include "_kernels/platform.h"
    """
    int NVARRAY_COMMON_KERNELS
    int NVARRAY_IEEE_BINARY64


cdef extern from "_kernels/library.h":
    cppclass nvarray_vector_math_scope:
        void use(bint enabled) noexcept


cdef extern from "Python.h":
    PyObject *_PyFloat_FromDouble "PyFloat_FromDouble"(double value) except NULL
    PyObject *_PyLong_FromLongLong "PyLong_FromLongLong"(long long value) except NULL
    PyObject *_PyBool_FromLong "PyBool_FromLong"(long value) except NULL
    PyObject *_PyIter_Next "PyIter_Next"(object iterator) except? NULL
    PyObject **PySequence_Fast_ITEMS(object values)
    void _PyList_SET_ITEM "PyList_SET_ITEM"(
        PyObject *list, Py_ssize_t index, PyObject *item
    )
    void _PyTuple_SET_ITEM "PyTuple_SET_ITEM"(
        PyObject *tuple, Py_ssize_t index, PyObject *item
    )


cdef extern from *:
    """
    template<int kind, bool tuples, int length_hint = 0>
    static inline PyObject *nvarray_sequence_to_python_impl(
        const void *data, Py_ssize_t offset, Py_ssize_t runtime_length, Py_ssize_t step
    ) {
        const Py_ssize_t length = length_hint ? length_hint : runtime_length;
        PyObject *result = tuples ? PyTuple_New(length) : PyList_New(length);
        if (!result) return nullptr;
        for (Py_ssize_t i = 0; i < length; ++i) {
            const Py_ssize_t index = offset + i * step;
            PyObject *item;
            if (kind == 0) item = PyFloat_FromDouble(static_cast<const double *>(data)[index]);
            else if (kind == 1) item = PyLong_FromLongLong(static_cast<const int64_t *>(data)[index]);
            else item = PyBool_FromLong(static_cast<const unsigned char *>(data)[index] != 0);
            if (!item) {
                Py_DECREF(result);
                return nullptr;
            }
            if (tuples) PyTuple_SET_ITEM(result, i, item);
            else PyList_SET_ITEM(result, i, item);
        }
        return result;
    }

    template<int kind, bool tuples, int columns_hint = 0>
    static PyObject *nvarray_rows_to_python_impl(const void *data, Py_ssize_t offset,
                                                  Py_ssize_t rows, Py_ssize_t runtime_columns,
                                                  Py_ssize_t row_step, Py_ssize_t column_step) {
        PyObject *outer = PyList_New(rows);
        if (!outer) return nullptr;
        const Py_ssize_t stride = runtime_columns ? row_step : 0;
        for (Py_ssize_t i = 0; i < rows; ++i) {
            PyObject *row = nvarray_sequence_to_python_impl<kind, tuples, columns_hint>(
                data, offset + i * stride, runtime_columns, column_step);
            if (!row) {
                Py_DECREF(outer);
                return nullptr;
            }
            PyList_SET_ITEM(outer, i, row);
        }
        return outer;
    }

    static PyObject *nvarray_sequence_to_python(
        const void *data, Py_ssize_t offset, Py_ssize_t length, Py_ssize_t step, int kind, int tuples
    ) {
        if (kind == 0)
            return tuples ? nvarray_sequence_to_python_impl<0, true>(data, offset, length, step)
                          : nvarray_sequence_to_python_impl<0, false>(data, offset, length, step);
        if (kind == 1)
            return tuples ? nvarray_sequence_to_python_impl<1, true>(data, offset, length, step)
                          : nvarray_sequence_to_python_impl<1, false>(data, offset, length, step);
        return tuples ? nvarray_sequence_to_python_impl<2, true>(data, offset, length, step)
                      : nvarray_sequence_to_python_impl<2, false>(data, offset, length, step);
    }

    static PyObject *nvarray_rows_to_python(const void *data, Py_ssize_t offset,
                                             Py_ssize_t rows, Py_ssize_t columns,
                                             Py_ssize_t row_step, Py_ssize_t column_step,
                                             int kind, int tuples) {
        if (kind == 0) {
            if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<0, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<0, true>(data, offset, rows, columns, row_step, column_step);
            return columns == 3 ? nvarray_rows_to_python_impl<0, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<0, false>(data, offset, rows, columns, row_step, column_step);
        }
        if (kind == 1) {
            if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<1, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<1, true>(data, offset, rows, columns, row_step, column_step);
            return columns == 3 ? nvarray_rows_to_python_impl<1, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<1, false>(data, offset, rows, columns, row_step, column_step);
        }
        if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<2, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<2, true>(data, offset, rows, columns, row_step, column_step);
        return columns == 3 ? nvarray_rows_to_python_impl<2, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<2, false>(data, offset, rows, columns, row_step, column_step);
    }

    """
    object nvarray_sequence_to_python(
        const void *data,
        Py_ssize_t offset,
        Py_ssize_t length,
        Py_ssize_t step,
        int kind,
        int tuples,
    )
    object nvarray_rows_to_python(
        const void *data,
        Py_ssize_t offset,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int kind,
        int tuples,
    )


_common_kernels = bool(NVARRAY_COMMON_KERNELS)
cdef bint _vector_math_default = _getenv("NVARRAY_VECTOR_MATH") == "1"
cdef object _vector_math_override = _ContextVar("nvarray_vector_math")


cdef inline bint _current_vector_math() except -1:
    cdef PyObject *override = NULL
    PyContextVar_Get(_vector_math_override, NULL, &override)
    if override == NULL:
        return _vector_math_default
    cdef bint enabled = <object>override is True
    Py_XDECREF(override)
    return enabled


cdef inline void _snapshot_vector_math(nvarray_vector_math_scope &scope) except *:
    scope.use(not NVARRAY_COMMON_KERNELS and _current_vector_math())


def set_vector_math(enabled):
    """Set the process-wide vector math default.

    Pass a bool. The change takes effect for subsequent operations.
    A context set by `vector_math` overrides the default within that context.
    """
    global _vector_math_default
    if not PyBool_Check(enabled):
        raise TypeError("enabled must be a bool")
    _vector_math_default = enabled


def get_vector_math():
    """Return the vector math setting for this context.

    The setting is used when the build and operation have an eligible kernel.
    """
    return _current_vector_math()


@_contextmanager
def _vector_math_context(enabled):
    token = _vector_math_override.set(enabled)
    try:
        yield
    finally:
        _vector_math_override.reset(token)


def vector_math(enabled):
    """Temporarily set vector math for this context.

    Pass a bool. Use the result as a context manager to override the
    process-wide default until the block exits.
    """
    if not PyBool_Check(enabled):
        raise TypeError("enabled must be a bool")
    return _vector_math_context(enabled)


cdef extern from "fenv.h":
    ctypedef int fexcept_t
    int FE_INVALID
    int FE_DIVBYZERO
    int FE_OVERFLOW
    int FE_UNDERFLOW
    int FE_INEXACT
    int FE_TONEAREST
    int fegetround()
    int fegetexceptflag(fexcept_t *flagp, int excepts)
    int feclearexcept(int excepts)
    int fetestexcept(int excepts)
    int fesetexceptflag(const fexcept_t *flagp, int excepts)
    int feraiseexcept(int excepts)


import sys
import math
import builtins
import numbers

float64 = float
int64 = int
intp = int
bool = builtins.bool
inf = float("inf")
nan = float("nan")
newaxis = None
import warnings
import itertools
import random as _python_random


cdef enum:
    FLOAT = 0
    INT = 1
    BOOL = 2


ctypedef fused _numeric_input:
    double
    int64_t
    unsigned char


cdef int _dtype_code(object dtype) except -1:
    if dtype is None or dtype is float:
        return FLOAT
    if dtype is int:
        return INT
    if dtype is bool:
        return BOOL
    if isinstance(dtype, str):
        if dtype == "float64" or dtype == "float":
            return FLOAT
        if dtype == "int64" or dtype == "int":
            return INT
        if dtype == "bool":
            return BOOL
    raise TypeError(f"unsupported dtype: {dtype!r}")


cdef object _dtype_object(int dtype):
    if dtype == FLOAT:
        return float
    if dtype == INT:
        return int
    return bool


cdef Py_ssize_t _itemsize(int dtype) noexcept:
    return 1 if dtype == BOOL else 8


cdef inline object _whole(object value):
    # An index, an axis, a size or a count is an int, and nothing that stands for one.
    if type(value) is int:
        return value
    return _checked_whole(value)


cdef object _checked_whole(object value):
    cdef object kind = type(value)
    if isinstance(value, int) and kind is not bool:
        return value
    name = kind.__name__
    if kind.__module__ != "builtins":
        name = f"{kind.__module__}.{name}"
    hint = "; convert it with int()" if hasattr(value, "__index__") else ""
    raise TypeError(f"expected an int, not {name}{hint}")


cdef int _check_limits(slice part) except -1:
    cdef object limit
    for limit in (part.start, part.stop, part.step):
        if limit is not None:
            _whole(limit)
    return 0


cdef tuple _shape_tuple(object dimensions):
    cdef Py_ssize_t shape[4]
    cdef Py_ssize_t count = 0
    cdef tuple native
    cdef object value
    cdef Py_ssize_t dim, axis
    if type(dimensions) is tuple:
        native = <tuple>dimensions
        for axis in range(len(native)):
            value = native[axis]
            if type(value) is not int:
                break
            dim = value
            if dim < 0:
                raise ValueError("negative dimensions are not allowed")
        else:
            if len(native) > 4 or not native:
                raise ValueError("arrays must have one to four dimensions")
            return native
    for value in dimensions:
        dim = _whole(value)
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        if count < 4:
            shape[count] = dim
        count += 1
    if count > 4 or not count:
        raise ValueError("arrays must have one to four dimensions")
    return _layout_tuple(shape, count)


cdef Py_ssize_t _shape_size(tuple shape) except -1:
    cdef Py_ssize_t size = 1
    cdef Py_ssize_t dim
    for dim in shape:
        if dim and size > PY_SSIZE_T_MAX // dim:
            raise OverflowError("array is too large")
        size *= dim
    return size


cdef tuple _contiguous_strides(tuple shape):
    cdef tuple strides = PyTuple_New(len(shape))
    cdef Py_ssize_t stride = 1
    cdef Py_ssize_t i
    for i in range(len(shape) - 1, -1, -1):
        _PyTuple_SET_ITEM(<PyObject*>strides, i, _PyLong_FromLongLong(stride))
        stride *= shape[i]
    return strides


cdef extern from *:
    """
    static char *nvarray_repr_integer(char *out, int64_t value) noexcept {
        static const char pairs[] =
            "0001020304050607080910111213141516171819"
            "2021222324252627282930313233343536373839"
            "4041424344454647484950515253545556575859"
            "6061626364656667686970717273747576777879"
            "8081828384858687888990919293949596979899";
        char digits[20];
        char *end = digits + sizeof(digits), *cursor = end;
        uint64_t magnitude = value < 0 ? uint64_t(0) - uint64_t(value) : uint64_t(value);
        while (magnitude >= 100) {
            const uint64_t quotient = magnitude / 100;
            const unsigned remainder = unsigned(magnitude - quotient * 100);
            cursor -= 2;
            memcpy(cursor, pairs + remainder * 2, 2);
            magnitude = quotient;
        }
        if (magnitude < 10) *--cursor = char('0' + magnitude);
        else { cursor -= 2; memcpy(cursor, pairs + magnitude * 2, 2); }
        if (value < 0) *out++ = '-';
        const size_t length = size_t(end - cursor);
        memcpy(out, cursor, length);
        return out + length;
    }

    static PyObject *nvarray_repr_int_vector(const int64_t *source,
                                               Py_ssize_t size, Py_ssize_t step) {
        if (size > (PY_SSIZE_T_MAX - 32) / 22) {
            PyErr_SetString(PyExc_OverflowError, "array is too large to represent");
            return NULL;
        }
        char *buffer = static_cast<char *>(PyMem_Malloc(size_t(size * 22 + 32)));
        if (!buffer) return PyErr_NoMemory();
        static const char prefix[] = "nvarray([";
        static const char suffix[] = "], dtype=int)";
        char *cursor = buffer;
        memcpy(cursor, prefix, sizeof(prefix) - 1);
        cursor += sizeof(prefix) - 1;
        for (Py_ssize_t i = 0; i < size; ++i) {
            if (i) { *cursor++ = ','; *cursor++ = ' '; }
            cursor = nvarray_repr_integer(cursor, source[i * step]);
        }
        memcpy(cursor, suffix, sizeof(suffix) - 1);
        cursor += sizeof(suffix) - 1;
        PyObject *result = PyUnicode_FromStringAndSize(buffer, cursor - buffer);
        PyMem_Free(buffer);
        return result;
    }
    """
    object nvarray_repr_int_vector(
        const int64_t *source, Py_ssize_t size, Py_ssize_t step
    )


from cpython.memoryview cimport PyMemoryView_GET_BUFFER

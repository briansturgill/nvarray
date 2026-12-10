def fromiter(iterable, dtype, count=-1):
    """Create a vector from an iterable.

    Create a one-dimensional array directly from an iterable.

    `dtype` is `float`, `int`, or `bool`. With `count=-1`, storage grows as
    needed. A nonnegative count preallocates and reads exactly that many
    items, raising `ValueError` if the iterator ends early. Counts below -1
    produce an empty array.
    """
    cdef int kind = _dtype_code(dtype)
    cdef Py_ssize_t requested = operator.index(count)
    cdef Py_ssize_t size = 0, capacity, new_capacity
    cdef Py_ssize_t limit = PY_SSIZE_T_MAX // _itemsize(kind)
    cdef nvarray result, grown
    cdef PyObject *next_item
    cdef object item, iterator = iter(iterable)
    if requested < -1:
        requested = 0
    if requested >= 0:
        result = _new_array((requested,), kind, False)
        while size < requested:
            next_item = _PyIter_Next(iterator)
            if next_item == NULL:
                raise ValueError(f"iterator too short: Expected {requested} but iterator had only {size} items.") from None
            item = <object>next_item
            Py_DECREF(item)
            result._set(size, item)
            size += 1
        return result
    capacity = 0
    result = None
    while True:
        next_item = _PyIter_Next(iterator)
        if next_item == NULL:
            break
        item = <object>next_item
        Py_DECREF(item)
        if size == capacity:
            if capacity == limit:
                raise OverflowError("array is too large")
            new_capacity = 4 if capacity == 0 else (
                limit if capacity > limit // 2 else capacity * 2)
            grown = _new_array((new_capacity,), kind, False)
            if size:
                memcpy(grown._storage.data, result._storage.data, size * _itemsize(kind))
            result = grown
            capacity = new_capacity
        result._set(size, item)
        size += 1
    if result is None:
        return _new_array((0,), kind, False)
    result._shape = (size,)
    result._dims[0] = size
    return result


def _typed_buffer_view(value, *, dtype=float, writable=False):
    """Create a view of a typed native float64, int64, or Boolean buffer.

    The exporter must provide one to four dimensions and aligned direct
    strides; noncontiguous views are supported. The view retains the buffer
    and preserves its shape and strides. It is read-only by default; request
    `writable=True` for a writable view, which requires a writable exporter.
    Unlike `frombuffer`, this imports an already-typed buffer.
    """
    cdef _Storage storage = _Storage()
    cdef Py_ssize_t width
    cdef int kind = _dtype_code(dtype)
    cdef bytes format, native_prefix
    cdef char *format_ptr
    width = _itemsize(kind)
    PyObject_GetBuffer(value, &storage.memory.buffer, PyBUF_FULL if writable else PyBUF_FULL_RO)
    storage.has_buffer = True
    if writable and storage.memory.buffer.readonly:
        raise BufferError("buffer is read-only")
    if storage.memory.buffer.ndim < 1 or storage.memory.buffer.ndim > 4:
        raise ValueError("arrays must have one to four dimensions")
    if storage.memory.buffer.format == NULL:
        raise TypeError("buffer must contain native float64, int64 or Boolean values")
    format_ptr = storage.memory.buffer.format
    if not (format_ptr[0] != 0 and format_ptr[1] == 0
            and storage.memory.buffer.itemsize == width
            and ((kind == FLOAT and format_ptr[0] == b'd')
                 or (kind == INT and format_ptr[0] in (b'q', b'l', b'n'))
                 or (kind == BOOL and format_ptr[0] == b'?'))):
        format = format_ptr
        native_prefix = b"<" if sys.byteorder == "little" else b">"
        if kind == FLOAT:
            if (format not in (b"d", b"@d", b"=d", native_prefix + b"d")
                    or storage.memory.buffer.itemsize != width):
                raise TypeError("buffer must contain native float64 values")
        elif kind == INT:
            if (format not in (b"q", b"@q", b"=q", native_prefix + b"q",
                               b"l", b"@l", b"=l", native_prefix + b"l", b"n", b"@n")
                    or storage.memory.buffer.itemsize != width):
                raise TypeError("buffer must contain native int64 values")
        elif (format not in (b"?", b"@?", b"=?", b"<?", b">?")
              or storage.memory.buffer.itemsize != width):
            raise TypeError("buffer must contain Boolean values")
    return _typed_buffer_layout(storage, kind, width, writable)


cdef nvarray _typed_buffer_layout(_Storage storage, int kind, Py_ssize_t width, bint writable):
    cdef Py_ssize_t i, dim, stride
    cdef list shape, strides
    cdef nvarray result
    if storage.memory.buffer.shape == NULL:
        raise ValueError("buffer must provide a shape")
    if <uintptr_t>storage.memory.buffer.buf % width != 0:
        raise ValueError("buffer data must be aligned for the requested dtype")
    if storage.memory.buffer.ndim == 1:
        if storage.memory.buffer.suboffsets != NULL and storage.memory.buffer.suboffsets[0] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.memory.buffer.shape[0]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        stride = width if storage.memory.buffer.strides == NULL else storage.memory.buffer.strides[0]
        if stride % width != 0:
            raise ValueError("buffer strides must be aligned for the requested dtype")
        storage.length = dim
        storage.kind = kind
        storage.readonly = not writable
        storage.data = storage.memory.buffer.buf
        stride //= width
        result = nvarray.__new__(nvarray)
        result._storage = storage
        result._shape = (dim,)
        if stride == 1:
            result._strides = (1,)
        else:
            result._strides = (stride,)
        result._ndim = 1
        result._dims[0] = dim
        result._steps[0] = stride
        result._offset = 0
        return result
    shape, strides = [], []
    for i in range(storage.memory.buffer.ndim):
        if storage.memory.buffer.suboffsets != NULL and storage.memory.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
        shape.append(storage.memory.buffer.shape[i])
        if storage.memory.buffer.strides == NULL:
            continue
        if storage.memory.buffer.strides[i] % width != 0:
            raise ValueError("buffer strides must be aligned for the requested dtype")
        strides.append(storage.memory.buffer.strides[i] // width)
    shape_tuple = _shape_tuple(shape)
    if storage.memory.buffer.strides == NULL:
        strides = list(_contiguous_strides(shape_tuple))
    storage.length = _shape_size(shape_tuple)
    storage.kind = kind
    storage.readonly = not writable
    storage.data = storage.memory.buffer.buf
    return _view(storage, shape_tuple, tuple(strides), 0)


cdef _Storage _readonly_array_storage(nvarray value):
    cdef _Storage storage = _Storage()
    PyObject_GetBuffer(value, &storage.memory.buffer, PyBUF_FULL_RO)
    storage.has_buffer = True
    if <uintptr_t>storage.memory.buffer.buf % _itemsize(value._storage.kind) != 0:
        raise ValueError("buffer data must be aligned for the requested dtype")
    storage.data = storage.memory.buffer.buf
    storage.length = _array_size(value)
    storage.kind = value._storage.kind
    storage.readonly = True
    return storage


def frombuffer(buffer, dtype=float, count=-1, offset=0):
    """Interpret a buffer as a shared array.

    Interpret contiguous buffer bytes as a one-dimensional shared view.

    `dtype` is native float64 (`float`), int64 (`int`), or Boolean (`bool`);
    `offset` is measured in bytes. A negative `count` reads all remaining
    bytes, which must be a multiple of the element size. A nonnegative count
    may leave bytes unused. The exporter is retained and determines whether
    the view is writable.

    Bytes are interpreted in native byte order without swapping. Nonempty
    float64 and int64 views require an aligned starting address. `tobytes`
    does not include shape or dtype; communicate those separately.

        wire = points.tobytes()
        received = frombuffer(wire)              # read-only
        mutable = frombuffer(bytearray(wire))   # writable
    """
    cdef _Storage storage = _Storage()
    cdef nvarray result
    cdef int kind = _dtype_code(dtype)
    cdef Py_ssize_t width = _itemsize(kind)
    cdef Py_ssize_t items = count if type(count) is int else operator.index(count)
    cdef Py_ssize_t start = offset if type(offset) is int else operator.index(offset)
    cdef Py_ssize_t available
    cdef char *data
    PyObject_GetBuffer(buffer, &storage.memory.buffer, PyBUF_SIMPLE)
    storage.has_buffer = True
    available = storage.memory.buffer.len
    if start < 0 or start > available:
        raise ValueError("offset must be non-negative and no greater than buffer length")
    available -= start
    if items < 0:
        if available % width:
            raise ValueError("buffer size must be a multiple of element size")
        items = available // width
    elif items > available // width:
        raise ValueError("buffer is smaller than requested size")
    data = <char *>storage.memory.buffer.buf
    if data != NULL:
        data += start
    if items and <uintptr_t>data % width:
        raise ValueError("buffer data must be aligned for the requested dtype")
    storage.data = data
    storage.length = items
    storage.kind = kind
    storage.readonly = storage.memory.buffer.readonly
    result = nvarray.__new__(nvarray)
    result._storage = storage
    result._shape = (items,)
    result._strides = (1,)
    result._ndim = 1
    result._dims[0] = items
    result._steps[0] = 1
    result._offset = 0
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def array(value, dtype=None, *, copy=True):
    """Create an array from array-like values.

    Create a copy of array-like values, inferring dtype unless supplied.

    `copy=True` creates independent storage; False requires sharing, and
    None shares when possible. Dtype conversion requires a copy.

    A scalar input returns a Python scalar. Arrays support one to four
    dimensions and `float`, `int`, or `bool` dtypes.
    """
    cdef nvarray result
    cdef list flat
    cdef tuple shape
    cdef Py_ssize_t i
    cdef int kind
    cdef object item, original_shape = None, original_dtype = None
    cdef double *floats
    cdef int64_t *integers
    if dtype is None and type(value) is nvarray:
        if copy is True:
            return _copy_array(<nvarray>value)
        if copy is False or copy is None:
            return value
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is not True:
        if isinstance(value, nvarray) and (dtype is None or _dtype_code(dtype) == (<nvarray>value)._storage.kind):
            return value
        return asarray(value, dtype=dtype, copy=copy)
    if (type(value) in (tuple, list) and (dtype is None or dtype is float)):
        for item in value:
            if not PyFloat_CheckExact(item):
                break
        else:
            result = _new_array((len(value),), FLOAT, False)
            floats = <double *>result._storage.data
            for i in range(len(value)):
                floats[i] = PyFloat_AS_DOUBLE(value[i])
            return result
    if (type(value) in (tuple, list) and value
            and (dtype is None or dtype is int)):
        for item in value:
            if type(item) is not int:
                break
        else:
            result = _new_array((len(value),), INT, False)
            integers = <int64_t *>result._storage.data
            for i in range(len(value)):
                integers[i] = PyLong_AsLongLong(value[i])
            return result
    flat = []
    if isinstance(value, nvarray):
        if dtype is not None and _dtype_code(dtype) != (<nvarray>value)._storage.kind:
            return (<nvarray>value).astype(dtype)
        return (<nvarray>value).copy()
    if not isinstance(value, (tuple, list)) and hasattr(value, "tolist"):
        original_shape = getattr(value, "shape", None)
        original_dtype = getattr(value, "dtype", None)
        value = value.tolist()
    if original_shape is None:
        original_shape = _nested_shape(value)
    shape = _shape_tuple(original_shape) if original_shape else ()
    _flatten(value, flat)
    if len(flat) != _shape_size(shape):
        raise ValueError("input shape does not match its values")
    if dtype is None:
        if not flat and str(original_dtype) in ("float64", "int64", "bool"):
            kind = _dtype_code(str(original_dtype))
        elif builtins.all(isinstance(item, bool) for item in flat) and flat:
            kind = BOOL
        elif builtins.all(isinstance(item, int) for item in flat) and flat:
            kind = INT
        else:
            kind = FLOAT
    else:
        kind = _dtype_code(dtype)
    if not shape:
        if kind == FLOAT:
            return float(flat[0])
        if kind == INT:
            return int(flat[0])
        return bool(flat[0])
    result = _new_array(shape, kind)
    for i in range(len(flat)):
        result._set(i, flat[i])
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def asarray(value, dtype=None, *, copy=None):
    """Convert to an array, sharing compatible storage.

    Convert to an array, sharing storage when possible.

    Convert to an array, sharing compatible arrays and buffers.

    `copy=True` always copies; `copy=False` raises if storage cannot be
    shared; None copies only when necessary. Scalars remain Python values.

    An existing nvarray with a matching dtype is returned unchanged.
    Compatible float64, int64, and Boolean buffers are shared, preserving
    their read-only status. Dtype conversion and other buffer formats copy.
    Shared buffers require aligned data and direct, aligned strides.
    To request a read-only view of a writable buffer, pass
    ``memoryview(value).toreadonly()``.
    """
    cdef nvarray a
    cdef object view
    cdef Py_buffer *buffer
    cdef const char *format
    cdef bint explicit_size = False, writable
    cdef int kind = -1
    cdef _Storage storage
    if dtype is None and type(value) is nvarray and (copy is None or copy is False):
        return value
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is True:
        if dtype is None and type(value) is nvarray:
            return _copy_array(<nvarray>value)
        return array(value, dtype=dtype)
    if isinstance(value, nvarray):
        a = value
        if dtype is None or _dtype_code(dtype) == a._storage.kind:
            return a
        if copy is False:
            raise ValueError("dtype conversion requires a copy")
        return a.astype(dtype)
    if type(value) in (tuple, list):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    if _is_scalar_input(value):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    try:
        view = memoryview(value)
    except TypeError:
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    buffer = PyMemoryView_GET_BUFFER(view)
    format = buffer.format
    if buffer.ndim >= 1 and format != NULL:
        explicit_size = format[0] == b'='
        if explicit_size or format[0] == b'@':
            format += 1
        if format[0] != 0 and format[1] == 0:
            if buffer.itemsize == 8:
                if format[0] == b'd':
                    kind = FLOAT
                elif format[0] == b'q' or format[0] == b'l' or (format[0] == b'n' and not explicit_size):
                    kind = INT
            elif buffer.itemsize == 1 and format[0] == b'?':
                kind = BOOL
    if kind < 0 or (dtype is not None and _dtype_code(dtype) != kind):
        if copy is False and not _is_scalar_input(value):
            raise ValueError("a copy is required for this input")
        return array(value, dtype=dtype)
    writable = not buffer.readonly
    try:
        if buffer.ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        storage = _Storage()
        PyObject_GetBuffer(view, &storage.memory.buffer, PyBUF_FULL if writable else PyBUF_FULL_RO)
        storage.has_buffer = True
        return _typed_buffer_layout(storage, kind, buffer.itemsize, writable)
    except (TypeError, ValueError, BufferError):
        if copy is False:
            raise ValueError("this buffer requires a copy") from None
        # Typed exporters can use formats such as '=q' which memoryview's
        # tolist() cannot decode. Copy logical bytes in the known native kind.
        return frombuffer(view.tobytes(), dtype=_dtype_object(kind)).copy().reshape(view.shape)


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def ascontiguousarray(value, dtype=None):
    """Return a contiguous array.

    Return a contiguous array, copying only when necessary."""
    cdef object converted
    cdef nvarray a
    if dtype is None and type(value) is nvarray:
        a = value
        if _is_contiguous(a):
            return a
        return _copy_array(a)
    converted = asarray(value, dtype=dtype)
    if not isinstance(converted, nvarray):
        return _as_array(converted)
    a = converted
    return a if _is_contiguous(a) else a.copy()


def copy(value):
    """Return a contiguous copy of an array-like value."""
    cdef object result = asarray(value)
    if isinstance(result, nvarray):
        return (<nvarray>result).copy()
    return result


def shape(value):
    """Return the dimensions of an array-like value."""
    if isinstance(value, nvarray):
        return (<nvarray>value)._shape
    result = array(value)
    return (<nvarray>result)._shape if isinstance(result, nvarray) else ()


def ndim(value):
    """Return the number of dimensions.

    Return the number of dimensions of an array-like value."""
    return len(shape(value))


def size(value, axis=None):
    """Return the number of elements or axis length.

    Return the number of elements, or the length of one axis."""
    dimensions = shape(value)
    if axis is None:
        return _shape_size(dimensions)
    ax = _axis_index(axis, len(dimensions))
    return dimensions[ax]


def iterable(value):
    """Return whether `value` can be iterated."""
    if type(value) is nvarray:
        return True
    try:
        iter(value)
    except TypeError:
        return False
    return True


def isscalar(value):
    """Return whether `value` is treated as a scalar."""
    return (isinstance(value, (numbers.Number, str, bytes))
            or (getattr(value, "shape", None) == () and not hasattr(value, "__len__")))


def iscomplexobj(value):
    """Test whether the input has a complex dtype.

    Test whether a value, sequence, or dtype is complex."""
    dtype = getattr(value, "dtype", None)
    if dtype is not None and hasattr(dtype, "kind"):
        return dtype.kind == "c"
    if isinstance(value, complex):
        return True
    if isinstance(value, (list, tuple)):
        return builtins.any(iscomplexobj(item) for item in value)
    return False


def real(value):
    """Return the real part of the input.

    Return the real input; complex inputs are not supported."""
    if isinstance(value, nvarray):
        return value
    if iscomplexobj(value):
        raise TypeError("complex values are not supported")
    if _is_scalar_input(value):
        return _as_array(value)._get(0)
    return asarray(value)


def imag(value):
    """Return the imaginary part of the input.

    Return zeros for real inputs; complex inputs are not supported."""
    if isinstance(value, nvarray):
        return _new_array((<nvarray>value)._shape, (<nvarray>value)._storage.kind)
    if iscomplexobj(value):
        raise TypeError("complex values are not supported")
    cdef nvarray a = _as_array(value)
    if _is_scalar_input(value):
        return _dtype_object(a._storage.kind)(0)
    return _new_array(a._shape, a._storage.kind)


def iscomplex(value):
    """Test elements for nonzero imaginary parts.

    Return false for real inputs; complex inputs are not supported."""
    if iscomplexobj(value):
        raise TypeError("complex values are not supported")
    cdef nvarray a = _as_array(value)
    return _scalar_result(_new_array(a._shape, BOOL), _is_scalar_input(value))



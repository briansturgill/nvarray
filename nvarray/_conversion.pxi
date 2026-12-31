from cpython.list cimport PyList_GET_ITEM
from cpython.buffer cimport PyObject_CheckBuffer


cdef extern from "_kernels/conversion.h":
    PyObject *nvarray_fill_long_iterator(
        object iterator, int64_t *target, Py_ssize_t count, Py_ssize_t *position
    ) except? NULL
    int nvarray_rows_kind(object rows, Py_ssize_t columns) noexcept
    bint nvarray_lists(object values, bint bools, int depth) noexcept
    bint nvarray_read_rows(
        object rows, Py_ssize_t columns, void *out, int kind
    ) noexcept
    bint nvarray_import(
        const char *source,
        const Py_ssize_t *strides,
        const Py_ssize_t *dims,
        int ndim,
        char family,
        int width,
        bint swapped,
        void *out,
        int kind,
    ) noexcept


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def fromiter(iter, *, dtype, count=-1):
    """Create a vector from an iterable.

    Create a one-dimensional array directly from an iterable.

    `dtype` is `float`, `int`, or `bool`. With `count=-1`, storage grows as
    needed. A nonnegative count preallocates and reads exactly that many
    items, raising `ValueError` if the iterator ends early. Counts below -1
    produce an empty array.
    """
    cdef int kind = _dtype_code(dtype)
    cdef Py_ssize_t requested = _whole(count)
    cdef Py_ssize_t size = 0, capacity, new_capacity
    cdef Py_ssize_t limit = PY_SSIZE_T_MAX // _itemsize(kind)
    cdef nvarray result, grown
    cdef PyObject *next_item
    cdef object item, iterator = PyObject_GetIter(iter)
    if requested < -1:
        requested = 0
    if requested >= 0:
        result = _new_vector((requested,), requested, kind, False)
        while size < requested:
            if kind == INT:
                next_item = nvarray_fill_long_iterator(
                    iterator, <int64_t*>result._storage.data,
                    requested,
                    &size,
                )
                if size == requested:
                    break
            else:
                next_item = _PyIter_Next(iterator)
            if next_item == NULL:
                raise ValueError(
                    f"iterator too short: Expected {requested} but iterator had only {size} items."
                ) from None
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
            new_capacity = (
                4
                if capacity == 0
                else (limit if capacity > limit // 2 else capacity * 2)
            )
            grown = _new_array((new_capacity,), kind, False)
            if size:
                memcpy(
                    grown._storage.data, result._storage.data, size * _itemsize(kind)
                )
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
    cdef _Storage storage = _Storage.__new__(_Storage)
    cdef Py_ssize_t width
    cdef int kind = _dtype_code(dtype)
    cdef bytes format, native_prefix
    cdef char *format_ptr
    width = _itemsize(kind)
    PyObject_GetBuffer(
        value, &storage.buffer, PyBUF_FULL if writable else PyBUF_FULL_RO
    )
    storage.backing.has_buffer = True
    if writable and storage.buffer.readonly:
        raise BufferError("buffer is read-only")
    if storage.buffer.ndim < 1 or storage.buffer.ndim > 4:
        raise ValueError("arrays must have one to four dimensions")
    if storage.buffer.format == NULL:
        raise TypeError("buffer must contain native float64, int64 or Boolean values")
    format_ptr = storage.buffer.format
    if not (
        format_ptr[0] != 0
        and format_ptr[1] == 0
        and storage.buffer.itemsize == width
        and (
            (kind == FLOAT and format_ptr[0] == b"d")
            or (kind == INT and format_ptr[0] in (b"q", b"l", b"n"))
            or (kind == BOOL and format_ptr[0] == b"?")
        )
    ):
        format = format_ptr
        native_prefix = b"<" if sys.byteorder == "little" else b">"
        if kind == FLOAT:
            if (
                format not in (b"d", b"@d", b"=d", native_prefix + b"d")
                or storage.buffer.itemsize != width
            ):
                raise TypeError("buffer must contain native float64 values")
        elif kind == INT:
            if (
                format not in (
                    b"q",
                    b"@q",
                    b"=q",
                    native_prefix + b"q",
                    b"l",
                    b"@l",
                    b"=l",
                    native_prefix + b"l",
                    b"n",
                    b"@n",
                )
                or storage.buffer.itemsize != width
            ):
                raise TypeError("buffer must contain native int64 values")
        elif (
            format not in (b"?", b"@?", b"=?", b"<?", b">?")
            or storage.buffer.itemsize != width
        ):
            raise TypeError("buffer must contain Boolean values")
    return _typed_buffer_layout(storage, kind, width, writable)


cdef nvarray _typed_buffer_layout(
    _Storage storage, int kind, Py_ssize_t width, bint writable
):
    cdef Py_ssize_t i, dim, stride
    cdef Py_ssize_t count = 1
    cdef int shift = _width_shift(width)
    cdef _BasicIndex layout
    cdef nvarray result
    if storage.buffer.shape == NULL:
        raise ValueError("buffer must provide a shape")
    if <uintptr_t>storage.buffer.buf & (width - 1):
        raise ValueError("buffer data must be aligned for the requested dtype")
    if storage.buffer.ndim == 1:
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[0] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.buffer.shape[0]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        stride = width if storage.buffer.strides == NULL else storage.buffer.strides[0]
        if stride & (width - 1):
            raise ValueError("buffer strides must be aligned for the requested dtype")
        storage.backing.kind = kind
        storage.backing.readonly = not writable
        storage.backing.data = storage.buffer.buf
        stride >>= shift
        result = nvarray.__new__(nvarray)
        result._use_external_storage(storage)
        result._shape = _layout_tuple(&dim, 1)
        result._strides = (1,) if stride == 1 else _layout_tuple(&stride, 1)
        result._ndim = 1
        result._dims[0] = dim
        result._steps[0] = stride
        result._offset = 0
        return result
    if storage.buffer.strides == NULL:
        return _typed_buffer_layout_without_strides(storage, kind, writable)
    layout.ndim = storage.buffer.ndim
    layout.offset = 0
    for i in range(storage.buffer.ndim):
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.buffer.shape[i]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        if (dim | count) >> 31 and dim and count > PY_SSIZE_T_MAX // dim:
            raise OverflowError("array is too large")
        count *= dim
        stride = storage.buffer.strides[i]
        if stride & (width - 1):
            raise ValueError("buffer strides must be aligned for the requested dtype")
        layout.dims[i] = dim
        layout.steps[i] = stride >> shift
    storage.backing.kind = kind
    storage.backing.readonly = not writable
    storage.backing.data = storage.buffer.buf
    result = nvarray.__new__(nvarray)
    result._use_external_storage(storage)
    _set_index_layout(result, &layout)
    return result


cdef nvarray _typed_buffer_layout_without_strides(
    _Storage storage, int kind, bint writable
):
    cdef Py_ssize_t i
    for i in range(storage.buffer.ndim):
        if storage.buffer.suboffsets != NULL and storage.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
    cdef tuple shape = _shape_tuple(
        _layout_tuple(storage.buffer.shape, storage.buffer.ndim)
    )
    _shape_size(shape)
    storage.backing.kind = kind
    storage.backing.readonly = not writable
    storage.backing.data = storage.buffer.buf
    return _external_view(storage, shape, _contiguous_strides(shape), 0)


cdef object _numpy_ndarray_type = None


cdef inline bint _is_exact_numpy_ndarray(object value):
    global _numpy_ndarray_type
    if _numpy_ndarray_type is not None:
        return type(value) is _numpy_ndarray_type
    if strcmp(Py_TYPE(value).tp_name, "numpy.ndarray") != 0:
        return False
    cdef object candidate = getattr(sys.modules.get("numpy"), "ndarray", None)
    if type(value) is candidate:
        _numpy_ndarray_type = candidate
        return True
    return False


cdef extern from *:
    """
    // The start of NumPy's array and dtype objects, which its headers publish and every
    // extension built with them relies on. Reading them takes a fraction of the time of
    // asking for a buffer.
    struct nvarray_numpy_dtype {
        PyObject head;
        PyTypeObject *type;
        char kind, letter, order, flags;
        int number;
    };
    struct nvarray_numpy_array {
        PyObject head;
        char *data;
        int ndim;
        Py_ssize_t *dims, *strides;
        PyObject *base;
        nvarray_numpy_dtype *dtype;
        int flags;
    };

    // Describe an array of float64, int64 or bool. Gives its kind, or -1.
    static inline int nvarray_read_numpy(PyObject *value, Py_buffer *view) noexcept {
        static const char *formats[] = {"d", "q", "?"};
        if (Py_TYPE(value)->tp_basicsize < Py_ssize_t(sizeof(nvarray_numpy_array))) return -1;
        const auto *array = reinterpret_cast<const nvarray_numpy_array *>(value);
        const auto *dtype = array->dtype;
        const int number = dtype->number;
        const int kind = number == 12 ? 0 : number == 9 || (number == 7 && sizeof(long) == 8) ? 1 : number ? -1 : 2;
        if (kind < 0 || (dtype->order != '=' && dtype->order != '|')) return -1;
        if (array->ndim < 1 || array->ndim > 4) return -1;
        view->buf = array->data;
        view->ndim = array->ndim;
        view->itemsize = view->len = kind == 2 ? 1 : 8;
        for (int axis = 0; axis < array->ndim; ++axis) view->len *= array->dims[axis];
        view->readonly = !(array->flags & 0x400);
        view->format = const_cast<char *>(formats[kind]);
        view->shape = array->dims;
        view->strides = array->strides;
        view->suboffsets = nullptr;
        return kind;
    }

    // Whether a real buffer of the same array says the same.
    static inline bool nvarray_same_view(const Py_buffer *one, const Py_buffer *other) noexcept {
        if (one->buf != other->buf || one->ndim != other->ndim || one->len != other->len) return false;
        if (one->itemsize != other->itemsize || one->readonly != other->readonly) return false;
        for (int axis = 0; axis < one->ndim; ++axis)
            if (one->shape[axis] != other->shape[axis] || one->strides[axis] != other->strides[axis]) return false;
        return true;
    }
    """
    int nvarray_read_numpy(object value, Py_buffer *view) noexcept
    bint nvarray_same_view(const Py_buffer *one, const Py_buffer *other) noexcept


# What the first array of each kind has shown: 1 if NumPy's objects are as expected.
cdef int _numpy_known[3]


cdef int _read_numpy(object value, Py_buffer *view) noexcept:
    # Describe a NumPy array without a buffer. Gives its kind, or -1 to ask for one.
    cdef Py_buffer real
    cdef int kind
    if not _is_exact_numpy_ndarray(value):
        return -1
    kind = nvarray_read_numpy(value, view)
    if kind < 0 or _numpy_known[kind] > 0:
        return kind
    if not _numpy_known[kind]:
        try:
            PyObject_GetBuffer(value, &real, PyBUF_FULL_RO)
        except Exception:
            return -1
        _numpy_known[kind] = (
            1
            if _native_buffer_kind(&real) == kind and nvarray_same_view(&real, view)
            else -1
        )
        PyBuffer_Release(&real)
    return kind if _numpy_known[kind] > 0 else -1


cdef inline int _native_buffer_kind(Py_buffer *buffer) noexcept:
    cdef const char *format = buffer.format
    cdef bint explicit_size
    if buffer.ndim < 1 or format == NULL:
        return -1
    explicit_size = format[0] == b"="
    if explicit_size or format[0] == b"@":
        format += 1
    if format[0] == 0 or format[1] != 0:
        return -1
    if buffer.itemsize == 8:
        if format[0] == b"d":
            return FLOAT
        if (
            format[0] == b"q"
            or format[0] == b"l"
            or (format[0] == b"n" and not explicit_size)
        ):
            return INT
    if buffer.itemsize == 1 and format[0] == b"?":
        return BOOL
    return -1


cdef char _number_family(Py_buffer *buffer, bint *swapped) noexcept:
    # What the buffer's format says its numbers are, or 0 if it isn't one we know.
    cdef const char *format = buffer.format
    cdef Py_ssize_t width = buffer.itemsize
    cdef uint16_t one = 1
    swapped[0] = False
    if format == NULL:
        return 0
    if format[0] in (b"<", b">", b"!"):
        swapped[0] = (format[0] == b"<") != ((<unsigned char*>&one)[0] == 1)
        format += 1
    elif format[0] in (b"=", b"@"):
        format += 1
    if format[0] == 0 or format[1] != 0:
        return 0
    if format[0] == b"?":
        return b"b" if width == 1 else 0
    if (
        (format[0] == b"d" and width == 8)
        or (format[0] == b"f" and width == 4)
        or (format[0] == b"e" and width == 2)
    ):
        return b"f"
    if width not in (1, 2, 4, 8):
        return 0
    if format[0] in (b"b", b"h", b"i", b"l", b"q", b"n"):
        return b"i"
    return b"u" if format[0] in (b"B", b"H", b"I", b"L", b"Q", b"N") else 0


cdef nvarray _copy_numpy_data(Py_buffer *buffer, object dtype):
    # Copy the numbers in a buffer, or return None to read them one at a time. That
    # is slow, and how a number that has no int gets Python's own error.
    cdef Py_ssize_t axis, step, width = buffer.itemsize
    cdef Py_ssize_t strides[4]
    cdef int kind, wanted
    cdef char family
    cdef bint swapped, aligned
    cdef nvarray_side side
    cdef nvarray result
    if buffer.ndim < 1 or buffer.ndim > 4 or buffer.suboffsets != NULL:
        return None
    family = _number_family(buffer, &swapped)
    if not family:
        return None
    kind = _native_buffer_kind(buffer)
    if dtype is not None:
        wanted = _dtype_code(dtype)
    elif kind >= 0:
        wanted = kind
    else:
        wanted = FLOAT if family == b"f" else BOOL if family == b"b" else INT
    # ctypes leaves the strides out.
    step = width
    for axis in range(buffer.ndim - 1, -1, -1):
        strides[axis] = step if buffer.strides == NULL else buffer.strides[axis]
        step *= buffer.shape[axis]
    result = _new_array(_layout_tuple(buffer.shape, buffer.ndim), wanted, False)
    if not buffer.len:
        return result
    aligned = kind >= 0 and not <uintptr_t>buffer.buf & (width - 1)
    for axis in range(buffer.ndim):
        aligned = aligned and not strides[axis] & (width - 1)
    if not aligned:
        if not nvarray_import(
            <const char*>buffer.buf,
            strides,
            buffer.shape,
            buffer.ndim,
            family, <int>width,
            swapped,
            result._storage.data,
            wanted,
        ):
            return None
        return result
    side.data, side.kind = buffer.buf, kind
    for axis in range(buffer.ndim):
        side.steps[axis] = strides[axis] >> _width_shift(width)
    if nvarray_convert(
        &side,
        result._storage.data,
        wanted,
        result._steps,
        result._dims, <int>result._ndim,
    ):
        return None
    return result


cdef object _copy_numpy_buffer(object value, object dtype):
    cdef Py_buffer buffer
    if _read_numpy(value, &buffer) >= 0:
        return _copy_numpy_data(&buffer, dtype)
    try:
        PyObject_GetBuffer(value, &buffer, PyBUF_FULL_RO)
    except (TypeError, BufferError, ValueError):
        return None
    try:
        return _copy_numpy_data(&buffer, dtype)
    finally:
        PyBuffer_Release(&buffer)


cdef _Storage _readonly_array_storage(nvarray value):
    cdef _Storage storage = _Storage.__new__(_Storage)
    PyObject_GetBuffer(value, &storage.buffer, PyBUF_FULL_RO)
    storage.backing.has_buffer = True
    if <uintptr_t>storage.buffer.buf % _itemsize(value._storage.kind) != 0:
        raise ValueError("buffer data must be aligned for the requested dtype")
    storage.backing.data = storage.buffer.buf
    storage.backing.kind = value._storage.kind
    storage.backing.readonly = True
    return storage


cdef object _frombuffer_entire_length = -1
cdef object _frombuffer_start = 0


cdef inline nvarray _frombuffer_vector(nvarray result, Py_ssize_t items):
    result._shape = (items,)
    result._strides = (1,)
    result._ndim = 1
    result._dims[0] = items
    result._steps[0] = 1
    result._offset = 0
    return result


def frombuffer(buffer, *, dtype=float, count=-1, offset=0):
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
    cdef _Storage storage = None
    cdef nvarray result
    cdef int kind
    cdef Py_ssize_t width, items, start, available
    cdef char *data
    if (
        dtype is float
        and count is _frombuffer_entire_length
        and offset is _frombuffer_start
    ):
        if type(buffer) is bytearray:
            result = nvarray.__new__(nvarray)
            result._storage = nvarray_new_bytearray_storage(buffer, &items, FLOAT)
            result._storage_pin.backing = result._storage
            return _frombuffer_vector(result, items)
        kind = FLOAT
        if type(buffer) is bytes:
            available = PyBytes_GET_SIZE(buffer)
            data = PyBytes_AS_STRING(buffer)
        else:
            storage = _Storage.__new__(_Storage)
            PyObject_GetBuffer(buffer, &storage.buffer, PyBUF_SIMPLE)
            storage.backing.has_buffer = True
            available = storage.buffer.len
            if available < 0:
                raise ValueError(
                    "offset must be non-negative and no greater than buffer length"
                )
            data = <char*>storage.buffer.buf
            storage.backing.readonly = storage.buffer.readonly
        if available & 7:
            raise ValueError("buffer size must be a multiple of element size")
        items = available >> 3
        if items and (<uintptr_t>data & 7):
            raise ValueError("buffer data must be aligned for the requested dtype")
    elif (
        dtype is float
        and type(buffer) is bytearray
        and type(count) is int
        and type(offset) is int
    ):
        items, start = count, offset
        result = nvarray.__new__(nvarray)
        result._storage = nvarray_new_bytearray_range_storage(
            buffer, &items, start, FLOAT
        )
        result._storage_pin.backing = result._storage
        return _frombuffer_vector(result, items)
    else:
        storage = _Storage.__new__(_Storage)
        kind = _dtype_code(dtype)
        width = _itemsize(kind)
        items = _whole(count)
        start = _whole(offset)
        PyObject_GetBuffer(buffer, &storage.buffer, PyBUF_SIMPLE)
        storage.backing.has_buffer = True
        available = storage.buffer.len
        if start < 0 or start > available:
            raise ValueError(
                "offset must be non-negative and no greater than buffer length"
            )
        available -= start
        if items < 0:
            if available % width:
                raise ValueError("buffer size must be a multiple of element size")
            items = available // width
        elif items > available // width:
            raise ValueError("buffer is smaller than requested size")
        data = <char*>storage.buffer.buf
        if data != NULL:
            data += start
        if items and <uintptr_t>data % width:
            raise ValueError("buffer data must be aligned for the requested dtype")
        storage.backing.readonly = storage.buffer.readonly
    result = nvarray.__new__(nvarray)
    if storage is None:
        result._storage = nvarray_new_immutable_bytes_storage(buffer, data, kind)
        if result._storage == NULL:
            raise MemoryError()
        result._storage_pin.backing = result._storage
    else:
        storage.backing.data = data
        storage.backing.kind = kind
        result._use_external_storage(storage)
    return _frombuffer_vector(result, items)


cdef nvarray _array_of_rows(object value, object dtype):
    # Points and triangles: rows of plain numbers. None for anything else.
    cdef object first = (<list>value)[0] if type(value) is list else (<tuple>value)[0]
    cdef Py_ssize_t columns
    cdef int kind, wanted
    cdef nvarray result
    if type(first) is not tuple and type(first) is not list:
        return None
    columns = len(first)
    kind = nvarray_rows_kind(value, columns) if columns else -1
    wanted = kind if dtype is None else _dtype_code(dtype)
    if kind < 0 or (wanted != kind and wanted != FLOAT):
        return None
    result = _new_array((len(value), columns), wanted, False)
    if not nvarray_read_rows(value, columns, result._storage.data, wanted):
        return None
    return result


cdef int _refuse_mixture() except -1:
    raise TypeError(
        "bools and numbers don't mix; convert the bools with .astype(int), or write "
        "1 and 0"
    )


cdef inline int _array_scalar_kind(object value) except -1:
    if isinstance(value, bool):
        return BOOL
    return INT if isinstance(value, int) else FLOAT


cdef tuple _array_sequence_shape(object value):
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t count = 0
    while isinstance(value, (tuple, list)):
        if count == 4:
            raise ValueError("arrays must have one to four dimensions")
        dimensions[count] = len(value)
        count += 1
        if not value:
            break
        value = value[0]
    return _layout_tuple(dimensions, count)


cdef int _scan_array_sequence(
    object value, tuple shape, Py_ssize_t axis, bint infer
) except -1:
    cdef int kind = BOOL, child_kind
    cdef object item
    if not isinstance(value, (tuple, list)) or len(value) != shape[axis]:
        raise ValueError("array input must be rectangular")
    if axis + 1 == len(shape):
        for item in value:
            if type(item) is float:
                child_kind = FLOAT
            elif type(item) is int:
                child_kind = INT
            else:
                if isinstance(item, (tuple, list)):
                    raise ValueError("array input must be rectangular")
                if not _is_number(item):
                    _refuse_foreign(item)
                child_kind = _array_scalar_kind(item)
            if infer and child_kind < kind:
                kind = child_kind
    else:
        for item in value:
            child_kind = _scan_array_sequence(
                item, shape, axis + 1, infer and kind != FLOAT
            )
            if child_kind < kind:
                kind = child_kind
    return kind


cdef void _fill_array_sequence(
    nvarray result, object value, Py_ssize_t axis, Py_ssize_t offset
) except *:
    cdef Py_ssize_t i, count = result._dims[axis], step = result._steps[axis]
    cdef object item
    cdef int64_t *integers = <int64_t*>result._storage.data
    if axis + 1 == result._ndim:
        for i in range(count):
            item = value[i]
            if result._storage.kind == INT and type(item) is int:
                integers[offset + i] = PyLong_AsLongLong(item)
            else:
                result._set_scalar(offset + i, item)
    else:
        for i in range(count):
            _fill_array_sequence(result, value[i], axis + 1, offset + i * step)


@cython.cdivision(True)
cdef inline object _array_indexed_value(object value, tuple shape, Py_ssize_t position):
    cdef Py_ssize_t indices[4]
    cdef Py_ssize_t axis, width, rank = len(shape)
    if rank == 0:
        try:
            return value[()]
        except (KeyError, IndexError):
            raise TypeError(
                "zero-dimensional input must support scalar indexing"
            ) from None
    if rank == 1:
        return value[position]
    for axis in range(rank - 1, -1, -1):
        width = shape[axis]
        indices[axis] = position % width
        position //= width
    return value[_layout_tuple(indices, rank)]


cdef object _copy_indexed_array(object value, tuple shape, object dtype):
    cdef Py_ssize_t i, size = _shape_size(shape)
    cdef object source_dtype = getattr(value, "dtype", None)
    cdef object dtype_kind = getattr(source_dtype, "kind", None)
    cdef int kind, item_kind
    cdef nvarray result
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif not size:
        kind = (
            _dtype_code(str(source_dtype))
            if str(source_dtype) in ("float64", "int64", "bool")
            else FLOAT
        )
    elif dtype_kind == "b":
        kind = BOOL
    elif dtype_kind in ("i", "u"):
        kind = INT
    elif dtype_kind == "f":
        kind = FLOAT
    else:
        kind = BOOL
        for i in range(size):
            item_kind = _array_scalar_kind(_array_indexed_value(value, shape, i))
            if item_kind < kind:
                kind = item_kind
            if kind == FLOAT:
                break
    if dtype_kind == "c" and kind != BOOL and size:
        raise TypeError("complex values cannot be converted to a real array")
    if not shape:
        value = _array_indexed_value(value, shape, 0)
        _refuse_text(value)
        if kind == INT:
            return int(value)
        if kind == BOOL:
            return bool(value)
        return float(value)
    result = _new_array(shape, kind, False)
    convert = _dtype_object(kind)
    for i in range(size):
        item = _array_indexed_value(value, shape, i)
        _refuse_text(item)
        if dtype is None and kind != BOOL and type(item) is bool:
            _refuse_mixture()
        result._set(i, convert(item))
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def array(object, *, dtype=None, copy=True):
    """Create an array from array-like values.

    Create a copy of array-like values, inferring dtype unless supplied.

    `copy=True` creates independent storage; False requires sharing, and
    None shares when possible. Dtype conversion requires a copy.

    A scalar input returns a Python scalar. Arrays support one to four
    dimensions and `float`, `int`, or `bool` dtypes.
    Shaped input is read through its buffer, `__array_interface__`,
    `__dlpack__` or `__array__`, whichever it has first, or else through
    indexed elements. See `asarray` for the numbers that are accepted.
    """
    cdef nvarray result
    cdef tuple shape
    cdef Py_ssize_t i, length
    cdef PyObject *borrowed
    cdef double small_values[16]
    cdef int kind
    cdef object item, original_shape, converted
    cdef bint buffer_input
    cdef double *floats
    cdef int64_t *integers
    if dtype is None and type(object) is nvarray:
        if copy is True:
            return _copy_array(<nvarray>object)
        if copy is False or copy is None:
            return object
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is not True:
        if isinstance(object, nvarray) and (
            dtype is None or _dtype_code(dtype) == (<nvarray>object)._storage.kind
        ):
            return object
        return asarray(object, dtype=dtype, copy=copy)
    if (type(object) is list or type(object) is tuple) and object:
        result = _array_of_rows(object, dtype)
        if result is not None:
            return result
    if type(object) in (tuple, list) and (dtype is None or dtype is float):
        length = len(object)
        if length <= 16:
            if type(object) is list:
                for i in range(length):
                    borrowed = PyList_GET_ITEM(object, i)
                    if not PyFloat_CheckExact(<object>borrowed):
                        break
                    small_values[i] = PyFloat_AS_DOUBLE(<object>borrowed)
                else:
                    shape = <tuple>(3,) if length == 3 else <tuple>(length,)
                    result = _new_vector(shape, length, FLOAT, False)
                    memcpy(result._storage.data, small_values, length * sizeof(double))
                    return result
            else:
                for i in range(length):
                    borrowed = PyTuple_GET_ITEM(object, i)
                    if not PyFloat_CheckExact(<object>borrowed):
                        break
                    small_values[i] = PyFloat_AS_DOUBLE(<object>borrowed)
                else:
                    shape = <tuple>(3,) if length == 3 else <tuple>(length,)
                    result = _new_vector(shape, length, FLOAT, False)
                    memcpy(result._storage.data, small_values, length * sizeof(double))
                    return result
        else:
            for item in object:
                if not PyFloat_CheckExact(item):
                    break
            else:
                result = _new_vector((length,), length, FLOAT, False)
                floats = <double*>result._storage.data
                for i in range(length):
                    floats[i] = PyFloat_AS_DOUBLE(object[i])
                return result
    if type(object) in (tuple, list) and object and (dtype is None or dtype is int):
        for item in object:
            if type(item) is not int:
                break
        else:
            length = len(object)
            result = _new_vector((length,), length, INT, False)
            integers = <int64_t*>result._storage.data
            for i in range(len(object)):
                integers[i] = PyLong_AsLongLong(object[i])
            return result
    if isinstance(object, nvarray):
        if dtype is not None and _dtype_code(dtype) != (<nvarray>object)._storage.kind:
            return (<nvarray>object).astype(dtype)
        return (<nvarray>object).copy()
    if not isinstance(object, (tuple, list)):
        _refuse_numpy_number(object)
        _refuse_text(object)
        buffer_input = PyObject_CheckBuffer(object)
        if buffer_input:
            converted = _copy_numpy_buffer(object, dtype)
            if converted is not None:
                return converted
        else:
            converted = _own_array(object, dtype, True)
            if converted is not None:
                return converted
        original_shape = getattr(object, "shape", None)
        if original_shape is not None:
            return _copy_indexed_array(
                object, _shape_tuple(original_shape) if original_shape else (), dtype
            )
        if buffer_input:
            return _copy_indexed_array(object, (len(object),), dtype)
    shape = _array_sequence_shape(object)
    kind = (
        _scan_array_sequence(object, shape, 0, dtype is None)
        if shape
        else _array_scalar_kind(object)
    )
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif not _shape_size(shape):
        kind = FLOAT
    elif shape and kind != BOOL and nvarray_lists(object, True, 4):
        _refuse_mixture()
    if not shape:
        if kind == FLOAT:
            return float(object)
        if kind == INT:
            return int(object)
        return bool(object)
    result = _new_array(shape, kind, False)
    _fill_array_sequence(result, object, 0, 0)
    return result


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def asarray(a, *, dtype=None, copy=None):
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
    ``memoryview(a).toreadonly()``.

    Objects without a buffer may offer `__array_interface__` (Pillow images),
    `__dlpack__` in main memory (PyTorch, JAX) or `__array__` (pandas), and
    share by the same rules. Without a dtype, other integers become int64 and
    float16 and float32 become float64, in either byte order. Complex numbers
    raise TypeError, and integers too large for int64 OverflowError.
    """
    cdef nvarray source
    cdef object view, converted
    cdef Py_buffer *buffer
    cdef int kind = -1, requested_kind
    cdef _Storage storage
    if dtype is None and type(a) is nvarray and (copy is None or copy is False):
        return a
    if copy is not True and copy is not False and copy is not None:
        raise TypeError("copy must be True, False, or None")
    if copy is True:
        if dtype is None and type(a) is nvarray:
            return _copy_array(<nvarray>a)
        return array(a, dtype=dtype)
    requested_kind = -1 if dtype is None else _dtype_code(dtype)
    if isinstance(a, nvarray):
        source = a
        if dtype is None:
            return source
        kind = requested_kind
        if kind == source._storage.kind:
            return source
        if copy is False:
            raise ValueError("dtype conversion requires a copy")
        if type(a) is nvarray and (
            dtype is int or dtype is float or dtype is bool or type(dtype) is str
        ):
            return source._cast_elements(kind)
        return source.astype(dtype)
    if type(a) in (tuple, list):
        if copy is False:
            raise ValueError("a copy is required for this input")
        return array(a, dtype=dtype)
    if _is_exact_numpy_ndarray(a):
        try:
            storage = _Storage.__new__(_Storage)
            kind = _read_numpy(a, &storage.buffer)
            if kind >= 0:
                nvarray_hold_owner(&storage.buffer, a)
            else:
                PyObject_GetBuffer(a, &storage.buffer, PyBUF_FULL_RO)
                kind = _native_buffer_kind(&storage.buffer)
            storage.backing.has_buffer = True
            if (
                kind >= 0
                and storage.buffer.ndim <= 4
                and (dtype is None or requested_kind == kind)
            ):
                return _typed_buffer_layout(
                    storage, kind, storage.buffer.itemsize, not storage.buffer.readonly
                )
        except (TypeError, ValueError, BufferError):
            if copy is False:
                raise ValueError("this buffer requires a copy") from None
            if kind >= 0 and storage.buffer.ndim <= 4:
                return array(a, dtype=dtype)
        else:
            if copy is not False:
                converted = _copy_numpy_buffer(a, dtype)
                if converted is not None:
                    return converted
    _refuse_numpy_number(a)
    _refuse_text(a)
    if _is_number(a) or getattr(a, "shape", None) == ():
        return array(a, dtype=dtype)
    if not PyObject_CheckBuffer(a):
        converted = _own_array(a, dtype, copy)
        if converted is not None:
            return converted
        if copy is False:
            raise ValueError("a copy is required for this input")
        return array(a, dtype=dtype)
    storage = _Storage.__new__(_Storage)
    try:
        PyObject_GetBuffer(a, &storage.buffer, PyBUF_FULL_RO)
    except TypeError:
        if copy is False:
            raise ValueError("a copy is required for this input") from None
        return array(a, dtype=dtype)
    storage.backing.has_buffer = True
    buffer = &storage.buffer
    kind = _native_buffer_kind(buffer)
    if kind < 0 or (dtype is not None and requested_kind != kind):
        if copy is False:
            raise ValueError("a copy is required for this input")
        converted = _copy_numpy_data(buffer, dtype)
        if converted is not None:
            return converted
        return array(a, dtype=dtype)
    try:
        if buffer.ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        return _typed_buffer_layout(storage, kind, buffer.itemsize, not buffer.readonly)
    except (TypeError, ValueError, BufferError):
        if copy is False:
            raise ValueError("this buffer requires a copy") from None
        converted = _copy_numpy_data(buffer, dtype)
        if converted is not None:
            return converted
        view = memoryview(a)
        return _copy_indexed_array(view, _shape_tuple(view.shape), _dtype_object(kind))


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def ascontiguousarray(a, *, dtype=None):
    """Return a contiguous array.

    Return a contiguous array, copying only when necessary.

    Supply dtype to convert to the requested element type.
    """
    cdef object converted
    cdef nvarray source
    if dtype is None and type(a) is nvarray:
        source = a
        if _is_contiguous(source):
            return source
        return _copy_array(source)
    if dtype is int and type(a) is nvarray:
        source = a
        if source._storage.kind == FLOAT:
            return source._cast_elements(INT)
    _refuse_foreign(a)
    converted = asarray(a, dtype=dtype)
    if not isinstance(converted, nvarray):
        return _as_array(converted)
    source = converted
    return source if _is_contiguous(source) else source.copy()


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def copy(a):
    """Return a contiguous copy of an array-like value."""
    if type(a) is nvarray:
        return _copy_array(<nvarray>a)
    _refuse_foreign(a)
    cdef object result = asarray(a)
    if isinstance(result, nvarray):
        return (<nvarray>result).copy()
    return result


def shape(a):
    """Return the dimensions of an array-like value."""
    if isinstance(a, nvarray):
        return (<nvarray>a)._shape
    _refuse_foreign(a)
    result = array(a)
    return (<nvarray>result)._shape if isinstance(result, nvarray) else ()


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def ndim(a):
    """Return the number of dimensions.

    Return the number of dimensions of an array-like value."""
    if type(a) is nvarray:
        return (<nvarray>a)._ndim
    return len(shape(a))


def size(a, *, axis=None):
    """Return the number of elements or axis length.

    Return the number of elements, or the length of one axis."""
    dimensions = shape(a)
    if axis is None:
        return _shape_size(dimensions)
    ax = _axis_index(axis, len(dimensions))
    return dimensions[ax]


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def iterable(y):
    """Return whether `y` can be iterated."""
    if type(y) is nvarray:
        return True
    try:
        iter(y)
    except TypeError:
        return False
    return True


def isscalar(element):
    """Return whether `element` is treated as a scalar."""
    return isinstance(element, (numbers.Number, str, bytes)) or (
        getattr(element, "shape", None) == () and not hasattr(element, "__len__")
    )

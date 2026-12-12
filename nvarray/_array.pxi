cdef extern from *:
    """
    #include <cstdlib>
    #include <cstring>

    // Keep at most one allocation per thread, after all views are gone.
    struct nvarray_buffer_spare {
        void *data = nullptr;
        size_t bytes = 0;
        ~nvarray_buffer_spare() { std::free(data); }
    };
    static thread_local nvarray_buffer_spare nvarray_spare_buffer;

    static void *nvarray_acquire_buffer(size_t bytes, int zero_fill) {
        auto &spare = nvarray_spare_buffer;
        if (spare.data == nullptr || spare.bytes != bytes)
            return zero_fill ? std::calloc(1, bytes) : std::malloc(bytes);
        void *data = spare.data;
        spare.data = nullptr;
        if (zero_fill) std::memset(data, 0, bytes);
        return data;
    }

    static void nvarray_release_buffer(void *data, size_t bytes) {
        auto &spare = nvarray_spare_buffer;
        if (spare.data != nullptr) std::free(spare.data);
        spare.data = data;
        spare.bytes = bytes;
    }
    """
    void *nvarray_acquire_buffer(size_t bytes, bint zero_fill) noexcept
    void nvarray_release_buffer(void *data, size_t bytes) noexcept


@cython.freelist(8)
@cython.final
cdef class _Storage:
    cdef void *data
    cdef Py_ssize_t length
    cdef int kind
    cdef _StorageMemory memory
    cdef bint has_buffer
    cdef bint readonly
    cdef size_t reusable_bytes

    cdef inline void allocate(
        self, Py_ssize_t length, int kind, bint zero_fill=True
    ) except *:
        cdef Py_ssize_t width = _itemsize(kind)
        cdef Py_ssize_t count = length if length else 1
        if length > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if length <= 3:
            if kind == FLOAT:
                self.data = <void*>&self.memory.floats[0]
            elif kind == INT:
                self.data = <void*>&self.memory.integers[0]
            else:
                self.data = <void*>&self.memory.bytes[0]
            if zero_fill:
                memset(self.data, 0, count * width)
        elif 64 <= count * width <= 16384:
            self.reusable_bytes = count * width
            self.data = nvarray_acquire_buffer(self.reusable_bytes, zero_fill)
        elif zero_fill:
            self.data = calloc(count, width)
        else:
            self.data = malloc(count * width)
        if self.data == NULL:
            raise MemoryError()
        self.length = length
        self.kind = kind

    def __dealloc__(self):
        if self.has_buffer:
            PyBuffer_Release(&self.memory.buffer)
        elif self.data != NULL and self.data != <void*>&self.memory:
            if self.reusable_bytes:
                nvarray_release_buffer(self.data, self.reusable_bytes)
            else:
                free(self.data)


@cython.freelist(8)
cdef class nvarray:
    """Create a zero-filled native array.

    A zero-filled array created with `nvarray(*dimensions, dtype=float)`.

    Dimensions may also be supplied as a tuple or list. The dtype is `float`,
    `int`, or `bool`. Basic indexing returns scalars or shared views, while
    advanced indexing copies. Assignment broadcasts and handles overlapping
    views.
    """
    cdef _Storage _storage
    cdef tuple _shape
    cdef tuple _strides
    cdef Py_ssize_t _offset
    cdef Py_ssize_t _dims[4]
    cdef Py_ssize_t _steps[4]
    cdef Py_ssize_t _ndim

    def __getbuffer__(self, Py_buffer *view, int flags):
        cdef _ExportedBuffer *export
        cdef Py_buffer layout
        cdef Py_ssize_t i, width, size
        cdef bint readonly, c_contiguous, f_contiguous
        if self._storage is None:
            raise BufferError("array has no storage")
        width = _itemsize(self._storage.kind)
        size = _array_size(self)
        if size > PY_SSIZE_T_MAX // width:
            raise BufferError("array is too large to export")
        readonly = self._storage.readonly
        if readonly and (flags & PyBUF_WRITABLE):
            raise BufferError("array buffer is read-only")
        export = <_ExportedBuffer*>malloc(sizeof(_ExportedBuffer))
        if export == NULL:
            raise MemoryError()
        for i in range(self._ndim):
            if (
                self._steps[i] > PY_SSIZE_T_MAX // width
                or self._steps[i] < (-PY_SSIZE_T_MAX - 1) // width
            ):
                free(export)
                raise BufferError("array stride is too large to export")
            export.shape[i] = self._dims[i]
            export.strides[i] = self._steps[i] * width
        if (
            ((flags & PyBUF_C_CONTIGUOUS) == PyBUF_C_CONTIGUOUS)
            or ((flags & PyBUF_F_CONTIGUOUS) == PyBUF_F_CONTIGUOUS)
            or ((flags & PyBUF_ANY_CONTIGUOUS) == PyBUF_ANY_CONTIGUOUS)
            or ((flags & PyBUF_STRIDES) != PyBUF_STRIDES)
        ):
            memset(&layout, 0, sizeof(Py_buffer))
            layout.ndim = <int>self._ndim
            layout.itemsize = width
            layout.len = size * width
            layout.shape = export.shape
            layout.strides = export.strides
            c_contiguous = PyBuffer_IsContiguous(&layout, "C")
            f_contiguous = PyBuffer_IsContiguous(&layout, "F")
            if (
                (
                    (flags & PyBUF_C_CONTIGUOUS) == PyBUF_C_CONTIGUOUS
                    and not c_contiguous
                )
                or (
                    (flags & PyBUF_F_CONTIGUOUS) == PyBUF_F_CONTIGUOUS
                    and not f_contiguous
                )
                or (
                    (flags & PyBUF_ANY_CONTIGUOUS) == PyBUF_ANY_CONTIGUOUS
                    and not (c_contiguous or f_contiguous)
                )
                or ((flags & PyBUF_STRIDES) != PyBUF_STRIDES and not c_contiguous)
            ):
                free(export)
                raise BufferError("requested buffer layout is not contiguous")
        Py_INCREF(self._storage)
        export.storage = <PyObject*>self._storage
        view.buf = (
            <char*>self._storage.data + self._offset * width
            if size
            else self._storage.data
        )
        view.len = size * width
        view.readonly = readonly
        view.itemsize = width
        view.ndim = <int>self._ndim if flags & PyBUF_ND else 1
        if flags & PyBUF_FORMAT:
            if self._storage.kind == FLOAT:
                view.format = "d"
            elif self._storage.kind == INT:
                view.format = "q"
            else:
                view.format = "?"
        else:
            view.format = NULL
        if flags & PyBUF_ND:
            view.shape = export.shape
        else:
            view.shape = NULL
        if (flags & PyBUF_STRIDES) == PyBUF_STRIDES:
            view.strides = export.strides
        else:
            view.strides = NULL
        view.suboffsets = NULL
        view.internal = <void*>export
        view.obj = self

    def __releasebuffer__(self, Py_buffer *view):
        cdef _ExportedBuffer *export = <_ExportedBuffer*>view.internal
        if export != NULL:
            Py_DECREF(<object>export.storage)
            free(export)
            view.internal = NULL

    def __float__(self):
        """Reject direct conversion to a Python float."""
        raise TypeError("cannot convert an nvarray to a float")

    def __int__(self):
        """Reject direct conversion to a Python integer."""
        raise TypeError("cannot convert an nvarray to an integer")

    def __init__(self, *dimensions, dtype=float):
        cdef Py_ssize_t dim
        if len(dimensions) == 1 and type(dimensions[0]) is int:
            dim = dimensions[0]
            if dim < 0:
                raise ValueError("negative dimensions are not allowed")
            self._shape = dimensions
            self._strides = (1,)
            self._ndim = 1
            self._dims[0] = dim
            self._steps[0] = 1
            self._offset = 0
            self._storage = _Storage()
            self._storage.allocate(dim, _dtype_code(dtype))
            return
        if len(dimensions) == 1 and isinstance(dimensions[0], (tuple, list)):
            dimensions = tuple(dimensions[0])
        self._shape = _shape_tuple(dimensions)
        self._strides = _contiguous_strides(self._shape)
        self._set_layout()
        self._offset = 0
        self._storage = _Storage()
        self._storage.allocate(_array_size(self), _dtype_code(dtype))

    @property
    def shape(self):
        """Array dimensions."""
        return self._shape

    @property
    def ndim(self):
        """Number of dimensions."""
        return len(self._shape)

    @property
    def size(self):
        """Total number of elements."""
        return _array_size(self)

    @property
    def dtype(self):
        """Python type representing the stored dtype."""
        return _dtype_object(self._storage.kind)

    @property
    def strides(self):
        """Byte stride for each dimension."""
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        return tuple(s * width for s in self._strides)

    @property
    def readonly(self):
        """Whether the array rejects writes."""
        return bool(self._storage.readonly)

    @property
    def T(self):
        """A shared view with dimensions in reverse order."""
        if self._ndim == 1:
            return _view_1d_same(self)
        if self._ndim == 2:
            return _view(
                self._storage,
                (self._shape[1], self._shape[0]),
                (self._strides[1], self._strides[0]),
                self._offset,
            )
        return _view(
            self._storage,
            tuple(reversed(self._shape)),
            tuple(reversed(self._strides)),
            self._offset,
        )

    cdef void _set_layout(self) except *:
        cdef Py_ssize_t i
        self._ndim = len(self._shape)
        if self._ndim < 1 or self._ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        for i in range(self._ndim):
            self._dims[i] = self._shape[i]
            self._steps[i] = self._strides[i]

    @cython.cdivision(True)
    cdef Py_ssize_t _linear_offset(self, Py_ssize_t linear) noexcept:
        cdef Py_ssize_t i, dim, offset = self._offset
        for i in range(self._ndim - 1, -1, -1):
            dim = self._dims[i]
            offset += (linear % dim) * self._steps[i]
            linear //= dim
        return offset

    cdef object _get(self, Py_ssize_t offset):
        if self._storage.kind == FLOAT:
            return (<double*>self._storage.data)[offset]
        if self._storage.kind == INT:
            return (<int64_t*>self._storage.data)[offset]
        return bool((<unsigned char*>self._storage.data)[offset])

    cdef void _set(self, Py_ssize_t offset, object value) except *:
        cdef long long integer
        if self._storage.kind == FLOAT:
            (<double*>self._storage.data)[offset] = PyFloat_AsDouble(value)
        elif self._storage.kind == INT:
            integer = PyLong_AsLongLong(int(value))
            (<int64_t*>self._storage.data)[offset] = integer
        else:
            (<unsigned char*>self._storage.data)[offset] = bool(value)

    cdef inline Py_ssize_t _scalar_offset(self, object key) except? -1:
        cdef Py_ssize_t index = key
        cdef Py_ssize_t dim = self._dims[0]
        if index < 0:
            index += dim
        if index < 0 or index >= dim:
            raise IndexError("array index out of range")
        return self._offset + index * self._steps[0]

    cdef inline void _set_scalar(self, Py_ssize_t offset, object value) except *:
        self._set(offset, value)

    def __len__(self):
        return self._dims[0]

    def __iter__(self):
        if type(self) is nvarray:
            return _new_array_iterator(self, False)
        return PySeqIter_New(self)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def __reversed__(self):
        """Iterate over the first axis in reverse."""
        if type(self) is not nvarray:
            return reversed(_ReverseSequence(self))
        return _new_array_iterator(self, True)

    def __contains__(self, value):
        cdef nvarray matches
        cdef Py_ssize_t i
        cdef double scalar
        cdef bint found
        cdef Py_ssize_t size
        cdef int64_t integer
        cdef int integer_overflow
        cdef int64_t *wide
        cdef unsigned char *narrow
        if self._storage.kind in (INT, BOOL) and type(value) in (int, bool):
            integer = PyLong_AsLongLongAndOverflow(value, &integer_overflow)
            if integer_overflow:
                if self._storage.kind == INT:
                    return False
                # Retain Boolean comparison's existing overflow behavior.
                integer = PyLong_AsLongLong(value)
            if self._storage.kind == BOOL and integer not in (0, 1):
                return False
            size = _array_size(self)
            if not size:
                return False
            if _is_contiguous(self):
                found = False
                if self._storage.kind == INT:
                    wide = <int64_t*>self._storage.data + self._offset
                    for i in range(size):
                        found |= wide[i] == integer
                else:
                    narrow = <unsigned char*>self._storage.data + self._offset
                    for i in range(size):
                        found |= (narrow[i] != 0) == integer
                return found
            for i in range(size):
                if _read_int(self._storage, self._linear_offset(i)) == integer:
                    return True
            return False
        if self._storage.kind == FLOAT and type(value) in (float, bool):
            scalar = PyFloat_AsDouble(value)
            if self._ndim == 1:
                if self._steps[0] == 1:
                    found = False
                    for i in range(self._dims[0]):
                        found |= (<double*>self._storage.data)[
                            self._offset + i
                        ] == scalar
                    return found
                for i in range(self._dims[0]):
                    if (<double*>self._storage.data)[
                        self._offset + i * self._steps[0]
                    ] == scalar:
                        return True
                return False
            for i in range(self.size):
                if _read_double(self._storage, self._linear_offset(i)) == scalar:
                    return True
            return False
        if isinstance(value, nvarray) or type(value) in (int, float, bool):
            matches = _as_array(_binary(self, value, 10))
            for i in range(matches.size):
                if _read_int(matches._storage, matches._linear_offset(i)):
                    return True
            return False
        for i in range(self.size):
            if self._get(self._linear_offset(i)) == value:
                return True
        return False

    def __bool__(self):
        """Test the truth value of a single element."""
        if _array_size(self) != 1:
            raise ValueError(
                "the truth value of an array with size other than one is ambiguous"
            )
        return bool(self._get(self._offset))

    def __getitem__(self, key):
        cdef Py_ssize_t offset
        cdef int kind
        if self._ndim == 1 and type(key) is int:
            offset = self._scalar_offset(key)
            kind = self._storage.kind
            if kind == FLOAT:
                return (<double*>self._storage.data)[offset]
            if kind == INT:
                return (<int64_t*>self._storage.data)[offset]
            return (<unsigned char*>self._storage.data)[offset] != 0

        cdef object direct_memoryview
        if isinstance(key, memoryview):
            direct_memoryview = _gather_memoryview_rows(self, key)
            if direct_memoryview is not None:
                return direct_memoryview
        cdef slice simple_slice
        if self._ndim == 1 and type(key) is slice:
            simple_slice = key
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and (
                    simple_slice.step is None
                    or (type(simple_slice.step) is int and simple_slice.step == 1)
                )
            ):
                return _view_1d_same(self)
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and type(simple_slice.step) is int
                and simple_slice.step == -1
            ):
                return _view(
                    self._storage,
                    self._shape,
                    (-self._steps[0],),
                    self._offset + (self._dims[0] - 1) * self._steps[0],
                )
        if self._ndim == 2 and type(key) is slice:
            simple_slice = key
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and (
                    simple_slice.step is None
                    or (type(simple_slice.step) is int and simple_slice.step == 1)
                )
            ):
                return _view(self._storage, self._shape, self._strides, self._offset)
            if (
                simple_slice.start is None
                and simple_slice.stop is None
                and type(simple_slice.step) is int
                and simple_slice.step == -1
            ):
                return _view(
                    self._storage,
                    self._shape,
                    (-self._steps[0], self._steps[1]),
                    self._offset + (self._dims[0] - 1) * self._steps[0],
                )
        if self._ndim == 2 and type(key) is int:
            return _row_view(self, self._scalar_offset(key))
        if self._ndim > 1 and type(key) is int:
            return _view(
                self._storage,
                self._shape[1:],
                self._strides[1:],
                self._scalar_offset(key),
            )
        if self._ndim == 2 and _simple_2d_slices(key):
            return _slice_view_2d(self, key[0], key[1])
        if isinstance(key, (list, nvarray)) or _has_advanced_index(key):
            return _gather(self, key)
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            return selected
        return self._get(selected)

    def __setitem__(self, key, value):
        cdef Py_ssize_t offset
        cdef int kind
        if self._storage.readonly:
            self._require_writable()
        if self._ndim == 1 and type(key) is int:
            offset = self._scalar_offset(key)
            kind = self._storage.kind
            if kind == FLOAT and PyFloat_CheckExact(value):
                (<double*>self._storage.data)[offset] = PyFloat_AS_DOUBLE(value)
            elif kind == INT and type(value) is int:
                (<int64_t*>self._storage.data)[offset] = <int64_t>value
            elif kind == BOOL and type(value) is bool:
                (<unsigned char*>self._storage.data)[offset] = value is True
            else:
                self._set_scalar(offset, value)
            return
        if self._ndim == 2 and _simple_2d_slices(key):
            if _assign_simple_2d_slices(self, key, value):
                return
            _slice_view_2d(self, key[0], key[1])._assign(value)
            return
        if (
            self._ndim == 2
            and type(key) is tuple
            and len(key) == 2
            and isinstance(key[0], nvarray)
            and isinstance(key[1], nvarray)
        ):
            _scatter(self, key, value)
            return
        if isinstance(key, (list, nvarray)) or _has_advanced_index(key):
            _scatter(self, key, value)
            return
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            (<nvarray>selected)._assign(value)
        else:
            self._set_scalar(selected, value)

    cdef object _select(self, object key):
        cdef tuple keys
        cdef list expanded = []
        cdef list shape = []
        cdef list strides = []
        cdef Py_ssize_t axis = 0
        cdef Py_ssize_t offset = self._offset
        cdef Py_ssize_t index, dim, stride, start, stop, step
        cdef object part
        cdef bint has_ellipsis = False
        if not isinstance(key, tuple):
            key = (key,)
        keys = key
        for part in keys:
            if part is Ellipsis:
                if has_ellipsis:
                    raise IndexError("an index can only have a single ellipsis")
                has_ellipsis = True
                expanded.extend(
                    [slice(None)]
                    * (
                        len(self._shape)
                        - builtins.sum(
                            1 for p in keys if p is not None and p is not Ellipsis
                        )
                    )
                )
            else:
                expanded.append(part)
        while builtins.sum(1 for p in expanded if p is not None) < len(self._shape):
            expanded.append(slice(None))
        for part in expanded:
            if part is None:
                shape.append(1)
                strides.append(0)
                continue
            if axis >= len(self._shape):
                raise IndexError("too many indices for array")
            dim = self._shape[axis]
            stride = self._strides[axis]
            axis += 1
            if isinstance(part, slice):
                start, stop, step = part.indices(dim)
                shape.append(len(range(start, stop, step)))
                strides.append(stride * step)
                offset += start * stride
            else:
                if isinstance(part, bool):
                    raise IndexError("scalar Boolean indices are not supported")
                index = operator.index(part)
                if index < 0:
                    index += dim
                if index < 0 or index >= dim:
                    raise IndexError("array index out of range")
                offset += index * stride
        if len(shape) > 4:
            raise IndexError("arrays support at most four dimensions")
        if not shape:
            return offset
        return _view(self._storage, tuple(shape), tuple(strides), offset)

    cdef void _require_writable(self) except *:
        if self._storage.readonly:
            raise ValueError("array is read-only")

    cdef void _assign(self, object value) except *:
        cdef Py_ssize_t i, size = _array_size(self)
        cdef Py_ssize_t width
        cdef Py_ssize_t x, y, z, s0, s1, s2, src, dst
        cdef nvarray other
        self._require_writable()
        if isinstance(value, nvarray):
            other = value
            if (
                self._shape != other._shape
                and _broadcast_shape(self._shape, other._shape) != self._shape
            ):
                raise ValueError("assignment value cannot be broadcast to target shape")
            if (
                self._shape == other._shape
                and self._storage.kind == other._storage.kind
            ):
                if size == 0:
                    return
                width = _itemsize(self._storage.kind)
                if _is_contiguous(self) and _is_contiguous(other):
                    memmove(
                        <char*
                        >self._storage.data + self._offset * width,
                        <char*
                        >other._storage.data + other._offset * width,
                        size * width,
                    )
                    return
                if (
                    self._storage is not other._storage
                    and not self._storage.has_buffer
                    and not other._storage.has_buffer
                ):
                    if self._ndim == 2:
                        _copy_disjoint_2d(
                            self._storage.data,
                            self._offset,
                            self._dims[0],
                            self._dims[1],
                            self._steps[0],
                            self._steps[1],
                            other,
                            width,
                        )
                        return
                    for i in range(size):
                        memcpy(
                            <char*
                            >self._storage.data + self._linear_offset(i) * width,
                            <char*
                            >other._storage.data + other._linear_offset(i) * width,
                            width,
                        )
                    return
            if (
                self._ndim == 3
                and self._storage.kind == other._storage.kind
                and self._storage is not other._storage
                and not self._storage.has_buffer
                and not other._storage.has_buffer
            ):
                width = _itemsize(self._storage.kind)
                s0 = (
                    other._steps[other._ndim - 3]
                    if other._ndim >= 3 and other._dims[other._ndim - 3] != 1
                    else 0
                )
                s1 = (
                    other._steps[other._ndim - 2]
                    if other._ndim >= 2 and other._dims[other._ndim - 2] != 1
                    else 0
                )
                s2 = (
                    other._steps[other._ndim - 1]
                    if other._ndim >= 1 and other._dims[other._ndim - 1] != 1
                    else 0
                )
                for x in range(self._dims[0]):
                    for y in range(self._dims[1]):
                        src = other._offset + x * s0 + y * s1
                        dst = self._offset + x * self._steps[0] + y * self._steps[1]
                        if width == 8:
                            for z in range(self._dims[2]):
                                memcpy(
                                    <char*
                                    >self._storage.data
                                    + (dst + z * self._steps[2]) * 8,
                                    <char*
                                    >other._storage.data + (src + z * s2) * 8,
                                    8,
                                )
                        else:
                            for z in range(self._dims[2]):
                                (<unsigned char*>self._storage.data)[
                                    dst + z * self._steps[2]
                                ] = (<unsigned char*>other._storage.data)[src + z * s2]
                return
            # Copy first so overlapping views behave like NumPy assignments.
            value = [
                other._get(_fast_broadcast_offset(other, self, i)) for i in range(size)
            ]
            for i in range(size):
                self._set(self._linear_offset(i), value[i])
        elif isinstance(value, (tuple, list)):
            other = array(value, dtype=self.dtype)
            self._assign(other)
        else:
            for i in range(size):
                self._set(self._linear_offset(i), value)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tolist(self):
        """Convert elements to nested Python lists.

        Return nested Python lists with Python scalar leaves."""
        return _to_list(self, self._offset, 0, False)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tolistoftuples(self):
        """Convert rows to tuples in nested Python lists.

        Return nested lists with tuples along the innermost dimension.

        A one-dimensional array becomes a tuple. For example, an array of
        vertices with shape ``(n, 3)`` becomes a list of three-item tuples.
        """
        return _to_list(self, self._offset, 0, True)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def copy(self):
        """Create an independent contiguous copy.

        Return a writable, contiguous copy in logical C order."""
        return _copy_array(self)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def astype(self, dtype, *, copy=True):
        """Convert elements to a requested dtype.

        `copy=False` returns self if the dtype already matches. Conversion
        to a different dtype still creates independent storage.

        Float-to-int conversion does not check each value for NaN, infinity,
        or integer overflow; those conversions have undefined behavior. A
        hardware-reported invalid conversion emits a `RuntimeWarning`.
        """
        # Every element is written before the result is returned.
        cdef int kind
        cdef nvarray result
        cdef Py_ssize_t i, offset, row, inner, rows, step
        cdef bint exactly_representable, contiguous
        cdef Py_ssize_t size
        cdef double *source
        cdef int64_t *target
        cdef unsigned char *bool_target
        cdef fexcept_t saved_invalid
        cdef int invalid
        if copy is False and (
            (dtype is float and self._storage.kind == FLOAT)
            or (dtype is int and self._storage.kind == INT)
            or (dtype is bool and self._storage.kind == BOOL)
        ):
            return self
        kind = _dtype_code(dtype)
        size = _array_size(self)
        if type(copy) is not bool:
            raise TypeError("copy must be True or False")
        if copy is False and self._storage.kind == kind:
            return self
        if self._storage.kind == kind:
            result = _copy_array(self)
            if kind != FLOAT or not _contains_nan(<double*>result._storage.data, size):
                return result
        else:
            result = _new_array(self._shape, kind, False)
        if size and self._storage.kind == FLOAT and result._storage.kind == INT:
            if (
                self._ndim == 1
                and 2 <= size <= 3
                and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
            ):
                source = <double*>self._storage.data + self._offset
                for i in range(size):
                    if (
                        _float_magnitude_bits(source[i * self._steps[0]])
                        >=
                        <uint64_t
                        >0x43E0000000000000
                    ):
                        break
                else:
                    target = <int64_t*>result._storage.data
                    for i in range(size):
                        target[i] = <int64_t>source[i * self._steps[0]]
                    return result
            if fegetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not save floating-point exception state")
            if feclearexcept(FE_INVALID) != 0:
                raise RuntimeError("could not clear floating-point exception state")
            target = <int64_t*>result._storage.data
            if _is_contiguous(self):
                source = <double*>self._storage.data + self._offset
                for i in range(size):
                    target[i] = <int64_t>source[i]
            elif _is_reversed_contiguous_unary(self):
                source = <double*>self._storage.data + self._offset
                for i in range(size):
                    target[i] = <int64_t>source[-i]
            else:
                source = <double*>self._storage.data
                inner = self._dims[self._ndim - 1]
                rows = size // inner
                step = self._steps[self._ndim - 1]
                for row in range(rows):
                    offset = (
                        self._offset + row * self._steps[0]
                        if self._ndim == 2
                        else self._linear_offset(row * inner)
                    )
                    for i in range(inner):
                        target[row * inner + i] = <int64_t>source[offset + i * step]
            invalid = fetestexcept(FE_INVALID)
            if fesetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not restore floating-point exception state")
            if invalid:
                warnings.warn(
                    "invalid value encountered in cast", RuntimeWarning, stacklevel=2
                )
            return result
        if size and (kind == BOOL or self._storage.kind == BOOL):
            inner = self._dims[self._ndim - 1]
            rows = size // inner
            step = self._steps[self._ndim - 1]
            for row in range(rows):
                offset = (
                    self._offset + row * self._steps[0]
                    if self._ndim == 2
                    else self._linear_offset(row * inner)
                )
                if kind == BOOL:
                    bool_target = <unsigned char*>result._storage.data + row * inner
                    if self._storage.kind == FLOAT:
                        source = <double*>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = source[i * step] != 0
                    else:
                        target = <int64_t*>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = target[i * step] != 0
                elif kind == FLOAT:
                    source = <double*>result._storage.data + row * inner
                    for i in range(inner):
                        source[i] = (<unsigned char*>self._storage.data)[
                            offset + i * step
                        ] != 0
                else:
                    target = <int64_t*>result._storage.data + row * inner
                    for i in range(inner):
                        target[i] = (<unsigned char*>self._storage.data)[
                            offset + i * step
                        ] != 0
            return result
        if size and self._storage.kind == INT and kind == FLOAT:
            source = <double*>result._storage.data
            target = <int64_t*>self._storage.data
            inner = self._dims[self._ndim - 1]
            rows = size // inner
            step = self._steps[self._ndim - 1]
            contiguous = _is_contiguous(self)
            exactly_representable = True
            for row in range(rows):
                offset = (
                    self._offset + row * self._steps[0]
                    if self._ndim == 2
                    else self._linear_offset(row * inner)
                )
                for i in range(inner):
                    if (
                        target[offset + i * step] < -<int64_t>9007199254740992
                        or target[offset + i * step] > <int64_t>9007199254740992
                    ):
                        exactly_representable = False
                        break
                    if not contiguous:
                        source[row * inner + i] = <double>target[offset + i * step]
                if not exactly_representable:
                    break
            if exactly_representable:
                if contiguous:
                    for i in range(size):
                        source[i] = <double>target[self._offset + i]
                return result
        for i in range(size):
            result._set(i, self._get(self._linear_offset(i)))
        return result

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def reshape(self, *shape, copy=None):
        """Return an array with a new shape in C order.

        Reshape in C order, sharing contiguous storage or copying otherwise.

        `copy=True` forces independent storage. False raises if a copy is
        needed; None shares storage where the C-order reshape permits it.

        One dimension may be -1 to infer its size. An empty shape returns a
        Python scalar if the array contains exactly one element.
        """
        cdef Py_ssize_t inferred = -1
        cdef Py_ssize_t known = 1
        cdef Py_ssize_t i, dim
        cdef Py_ssize_t first, second, stride
        cdef list dims
        cdef nvarray source = self
        cdef nvarray result
        cdef bint force_copy = copy is True
        if copy is not True and copy is not False and copy is not None:
            raise TypeError("copy must be True, False, or None")
        if force_copy:
            self = _copy_array(self)
            source = self
        if len(shape) == 1 and isinstance(shape[0], (tuple, list)):
            shape = tuple(shape[0])
        if len(shape) == 2 and type(shape[0]) is int and type(shape[1]) is int:
            first = shape[0]
            if first >= 0:
                second = shape[1]
            else:
                second = -1
            if (
                first >= 0
                and second >= 0
                and (first == 0 or second <= PY_SSIZE_T_MAX // first)
                and first * second == (
                    self._dims[0] if self._ndim == 1 else _array_size(self)
                )
            ):
                stride = 1
                for i in range(self._ndim - 1, -1, -1):
                    if self._steps[i] != stride:
                        break
                    if i:
                        if self._dims[i] and stride > PY_SSIZE_T_MAX // self._dims[i]:
                            break
                        stride *= self._dims[i]
                else:
                    result = self if force_copy else nvarray.__new__(nvarray)
                    result._storage = self._storage
                    result._shape = shape
                    if second == 3:
                        result._strides = (3, 1)
                    elif second == 2:
                        result._strides = (2, 1)
                    elif second == 1:
                        result._strides = (1, 1)
                    else:
                        result._strides = (shape[1], 1)
                    result._offset = self._offset
                    result._ndim = 2
                    result._dims[0] = first
                    result._dims[1] = second
                    result._steps[0] = second
                    result._steps[1] = 1
                    return result
        dims = [operator.index(value) for value in shape]
        if len(dims) > 4:
            raise ValueError("arrays support at most four dimensions")
        for i in range(len(dims)):
            dim = dims[i]
            if dim == -1:
                if inferred != -1:
                    raise ValueError("can only specify one unknown dimension")
                inferred = i
            elif dim < 0:
                raise ValueError("negative dimensions are not allowed")
        known = _shape_size(tuple(dim for dim in dims if dim != -1))
        if inferred != -1:
            if known == 0 or self.size % known:
                raise ValueError("cannot infer reshape dimensions")
            dims[inferred] = self.size // known
        if _shape_size(tuple(dims)) != self.size:
            raise ValueError("cannot reshape array to requested dimensions")
        if not dims:
            return self._get(self._offset)
        if self._strides != _contiguous_strides(self._shape):
            if copy is False:
                raise ValueError("this reshape requires a copy")
            source = self.copy()
        return _view(
            source._storage,
            tuple(dims),
            _contiguous_strides(tuple(dims)),
            source._offset,
        )

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def ravel(self):
        """Flatten an array in C order.

        Flatten in C order, sharing contiguous storage or copying otherwise."""
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _array_size(self)
        cdef Py_ssize_t axis, stride = 1
        cdef nvarray result
        for axis in range(self._ndim - 1, -1, -1):
            if self._steps[axis] != stride:
                result = _copy_array(self)
                break
            if axis:
                if self._dims[axis] and stride > PY_SSIZE_T_MAX // self._dims[axis]:
                    result = _copy_array(self)
                    break
                stride *= self._dims[axis]
        else:
            result = nvarray.__new__(nvarray)
            result._storage = self._storage
            result._offset = self._offset
        if self._ndim == 1:
            result._shape = self._shape
        else:
            result._shape = (size,)
        result._strides = (1,)
        result._ndim = 1
        result._dims[0] = size
        result._steps[0] = 1
        return result

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def flatten(self):
        """Return an independent one-dimensional copy.

        Elements follow logical C order, including strided and reversed views.
        """
        cdef nvarray result = _copy_array(self)
        cdef Py_ssize_t size
        if result._ndim != 1:
            size = _array_size(result)
            result._shape = (size,)
            result._strides = (1,)
            result._ndim = 1
            result._dims[0] = size
            result._steps[0] = 1
        return result

    def sum(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Sum elements along specified axes.

        Sum elements over axes with optional dtype and output."""
        if dtype is None and out is None and not isinstance(axis, tuple):
            return _reduce(self, axis, keepdims, 0)
        return sum(self, axis=axis, keepdims=keepdims, dtype=dtype, out=out)

    def min(self, axis=None, keepdims=False, *, out=None):
        """Find minimum values along an axis.

        Return the minimum over one axis or the entire array."""
        return amin(self, axis=axis, keepdims=keepdims, out=out)

    def max(self, axis=None, keepdims=False, *, out=None):
        """Find maximum values along an axis.

        Return the maximum over one axis or the entire array."""
        return amax(self, axis=axis, keepdims=keepdims, out=out)

    def all(self, axis=None, keepdims=False, *, out=None):
        """Test whether all elements are true.

        Test whether all elements are true over an axis or the entire array."""
        return all(self, axis=axis, keepdims=keepdims, out=out)

    def any(self, axis=None, keepdims=False, *, out=None):
        """Test whether any element is true.

        Test whether any element is true over an axis or the entire array."""
        return any(self, axis=axis, keepdims=keepdims, out=out)

    def mean(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Compute arithmetic means.

        Return means over axes with optional dtype and output."""
        return mean(self, axis=axis, keepdims=keepdims, dtype=dtype, out=out)

    def prod(self, axis=None, keepdims=False, *, dtype=None, out=None):
        """Compute products along an axis.

        Multiply elements over one axis or the entire array."""
        if dtype is None and out is None:
            return _reduce(self, axis, keepdims, 5)
        return prod(self, axis=axis, keepdims=keepdims, out=out, dtype=dtype)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def transpose(self, *axes):
        """Return a view with permuted axes.

        Return a shared view with the specified axes, or reverse all axes."""
        if not axes:
            if self._ndim == 1:
                return _view_1d_same(self)
            return self.T
        if len(axes) == 1 and isinstance(axes[0], (tuple, list)):
            return transpose(self, axes[0])
        return transpose(self, axes)

    def __add__(a, b):
        """Add elements with broadcasting."""
        return _binary(a, b, 0)

    def __radd__(self, other):
        """Add elements with a left operand."""
        return _binary(other, self, 0)

    def __sub__(a, b):
        """Subtract elements with broadcasting."""
        return _binary(a, b, 1)

    def __rsub__(self, other):
        """Subtract from a left operand."""
        return _binary(other, self, 1)

    def __mul__(a, b):
        """Multiply elements with broadcasting."""
        return _binary(a, b, 2)

    def __rmul__(self, other):
        """Multiply elements with a left operand."""
        return _binary(other, self, 2)

    def __truediv__(a, b):
        """Divide elements with broadcasting."""
        return _binary(a, b, 3)

    def __rtruediv__(self, other):
        """Divide a left operand by these elements."""
        return _binary(other, self, 3)

    def __floordiv__(a, b):
        """Floor-divide elements with broadcasting."""
        return _binary(a, b, 14)

    def __rfloordiv__(self, other):
        """Floor-divide a left operand by these elements."""
        return _binary(other, self, 14)

    def __mod__(a, b):
        """Compute elementwise remainders."""
        return _binary(a, b, 4)

    def __rmod__(self, other):
        """Compute remainders from a left operand."""
        return _binary(other, self, 4)

    def __pow__(a, b, modulo):
        if modulo is not None:
            raise TypeError("modular array exponentiation is not supported")
        return _binary(a, b, 5)

    def __rpow__(self, other):
        return _binary(other, self, 5)

    def __and__(a, b):
        """Compute elementwise bitwise AND."""
        return _binary(a, b, 6)

    def __rand__(self, other):
        """Compute bitwise AND with a left operand."""
        return _binary(other, self, 6)

    def __or__(a, b):
        """Compute elementwise bitwise OR."""
        return _binary(a, b, 7)

    def __ror__(self, other):
        """Compute bitwise OR with a left operand."""
        return _binary(other, self, 7)

    def __xor__(a, b):
        """Compute elementwise bitwise XOR."""
        return _binary(a, b, 15)

    def __rxor__(self, other):
        """Compute bitwise XOR with a left operand."""
        return _binary(other, self, 15)

    def __lshift__(a, b):
        """Shift element bits left."""
        return _binary(a, b, 16)

    def __rlshift__(self, other):
        """Shift a left operand by these elements."""
        return _binary(other, self, 16)

    def __rshift__(a, b):
        """Shift element bits right."""
        return _binary(a, b, 17)

    def __rrshift__(self, other):
        """Shift a left operand right by these elements."""
        return _binary(other, self, 17)

    def __divmod__(a, b):
        """Compute floor quotients and remainders."""
        return divmod(a, b)

    def __rdivmod__(self, other):
        """Compute reflected quotients and remainders."""
        return divmod(other, self)

    def __richcmp__(a, b, int op):
        return _binary(a, b, 8 + op)

    def __neg__(self):
        """Negate every element."""
        return _unary(self, 0)

    def __pos__(self):
        """Return an elementwise positive copy."""
        return _unary(self, 3)

    def __abs__(self):
        """Return elementwise absolute values."""
        return _math_unary(self, 0)

    def __invert__(self):
        """Invert integer bits or Boolean elements."""
        return _unary(self, 2)

    def __iadd__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 0) or _inplace_integer_binary(
            self, value, 0
        ):
            return self
        self._inplace(_binary(self, value, 0))
        return self

    def __isub__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 1) or _inplace_integer_binary(
            self, value, 1
        ):
            return self
        self._inplace(_binary(self, value, 1))
        return self

    def __imul__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 2) or _inplace_integer_binary(
            self, value, 2
        ):
            return self
        self._inplace(_binary(self, value, 2))
        return self

    def __itruediv__(self, value):
        self._require_writable()
        if self._storage.kind != FLOAT:
            raise TypeError("in-place division requires a float array")
        if _inplace_float_binary(self, value, 3):
            return self
        self._assign(_binary(self, value, 3))
        return self

    def __ifloordiv__(self, value):
        self._require_writable()
        self._inplace(_binary(self, value, 14))
        return self

    def __imod__(self, value):
        self._require_writable()
        if NVARRAY_MSVC_ARM64 and _inplace_integer_scalar(self, value, 4):
            return self
        self._inplace(_binary(self, value, 4))
        return self

    def __ipow__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 5):
            return self
        self._inplace(_binary(self, value, 5))
        return self

    def __iand__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 6):
            return self
        self._inplace(_binary(self, value, 6))
        return self

    def __ior__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 7):
            return self
        self._inplace(_binary(self, value, 7))
        return self

    def __ixor__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 15):
            return self
        self._inplace(_binary(self, value, 15))
        return self

    def __ilshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 16):
            return self
        self._inplace(_binary(self, value, 16))
        return self

    def __irshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 17):
            return self
        self._inplace(_binary(self, value, 17))
        return self

    cdef void _inplace(self, object result) except *:
        cdef nvarray other = _as_array(result)
        if self._storage.kind != FLOAT and other._storage.kind == FLOAT:
            raise TypeError(
                "cannot cast float result to integer or Boolean array in-place"
            )
        if self._storage.kind == BOOL and other._storage.kind != BOOL:
            raise TypeError("cannot cast numeric result to Boolean array in-place")
        self._assign(other)

    def __matmul__(a, b):
        """Compute a vector or matrix product."""
        if _is_scalar_input(a) or _is_scalar_input(b):
            raise ValueError("matrix multiplication requires at least one dimension")
        a = _as_array(a)
        b = _as_array(b)
        if a.ndim > 2 or b.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(a, b)

    def __rmatmul__(self, other):
        """Compute a product with a left operand."""
        if _is_scalar_input(other):
            raise ValueError("matrix multiplication requires at least one dimension")
        other = _as_array(other)
        if self.ndim > 2 or other.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(other, self)

    @cython.binding(False)
    @cython.embedsignature(True)
    @cython.embedsignature.format("clinic")
    def tobytes(self, order="C"):
        """Serialize elements in C or Fortran order.

        `order` is C (last axis fastest), F (first axis fastest), or A
        (F for Fortran-contiguous inputs, otherwise C). Native byte order
        is used. Storage layout is unchanged.

        The result does not encode shape or dtype. See `frombuffer`.
        """
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _array_size(self)
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        cdef object result
        cdef Py_ssize_t i, j, position
        cdef char *source
        cdef char *target
        cdef bint c_order = type(order) is str and order == "C"
        if not c_order and order not in ("C", "F", "A"):
            raise ValueError("order must be C, F, or A")
        if not c_order and order == "A":
            order = "F" if _is_contiguous(self.transpose()) else "C"
        if not c_order and order == "F" and self._ndim == 2:
            if size > PY_SSIZE_T_MAX // width:
                raise OverflowError("array is too large")
            result = PyBytes_FromStringAndSize(NULL, size * width)
            source = <char*>self._storage.data
            target = PyBytes_AS_STRING(result)
            if (
                width == 8
                and self._dims[1] == 3
                and self._steps[0] == 3
                and self._steps[1] == 1
            ):
                nvarray_fortran_three_columns(
                    <uint64_t*>(source + self._offset * 8), <uint64_t*>target,
                    self._dims[0],
                )
                return result
            position = 0
            if width == 8:
                for j in range(self._dims[1]):
                    for i in range(self._dims[0]):
                        memcpy(
                            target + position * 8,
                            source
                            + (self._offset + i * self._steps[0] + j * self._steps[1])
                            * 8,
                            8,
                        )
                        position += 1
            else:
                for j in range(self._dims[1]):
                    for i in range(self._dims[0]):
                        target[position] = source[
                            self._offset + i * self._steps[0] + j * self._steps[1]
                        ]
                        position += 1
            return result
        if not c_order and order == "F" and self._ndim > 1:
            return self.transpose().tobytes(order="C")
        if size == 0:
            return b""
        if size > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if _is_contiguous(self):
            return PyBytes_FromStringAndSize(
                <char*>self._storage.data + self._offset * width,
                size * width,
            )
        result = PyBytes_FromStringAndSize(NULL, size * width)
        _copy_strided_to_contiguous(self, PyBytes_AS_STRING(result), size, width)
        return result

    def __reduce__(self):
        """Serialize an array for pickle reconstruction."""
        if self._storage.kind == FLOAT and not NVARRAY_IEEE_BINARY64:
            return _restore_pickled_array, (self._shape, self.dtype, self.tolist())
        return _restore_pickled_buffer, (
            self._shape,
            self.dtype,
            self.tobytes(),
            sys.byteorder,
        )

    def __repr__(self):
        """Return a representation of array values."""
        if type(self) is nvarray and self._ndim == 1 and self._storage.kind == INT:
            return nvarray_repr_int_vector(
                <int64_t*>self._storage.data + self._offset,
                self._dims[0],
                self._steps[0],
            )
        return f"nvarray({self.tolist()!r}, dtype={self.dtype.__name__})"


def _restore_pickled_array(shape, dtype, values):
    return array(values, dtype=dtype).reshape(shape)


def _restore_pickled_buffer(shape, dtype, data, byteorder):
    cdef tuple dimensions = _shape_tuple(shape)
    cdef Py_ssize_t size = _shape_size(dimensions), i, j, width
    cdef int kind = _dtype_code(dtype)
    cdef nvarray result
    cdef unsigned char *source
    cdef unsigned char *target
    if type(data) is not bytes:
        raise TypeError("pickle data must be bytes")
    if byteorder not in ("little", "big"):
        raise ValueError("invalid pickle byte order")
    width = _itemsize(kind)
    if size > PY_SSIZE_T_MAX // width:
        raise OverflowError("pickle array is too large")
    if len(data) != size * width:
        raise ValueError("pickle byte count does not match shape")
    result = _new_array(dimensions, kind, False)
    if not size:
        return result
    source = <unsigned char*>PyBytes_AS_STRING(data)
    target = <unsigned char*>result._storage.data
    if kind == BOOL:
        for i in range(size):
            target[i] = source[i] != 0
    elif byteorder == sys.byteorder:
        memcpy(target, source, size * width)
    else:
        for i in range(size):
            for j in range(width):
                target[i * width + j] = source[i * width + width - j - 1]
    return result


cdef void _copy_strided_to_contiguous(
    nvarray value, char *target, Py_ssize_t size, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t inner = value._dims[value._ndim - 1]
    cdef Py_ssize_t rows = size // inner
    cdef Py_ssize_t row, axis, offset = value._offset
    cdef Py_ssize_t indices[4]
    for axis in range(value._ndim):
        indices[axis] = 0
    for row in range(rows):
        _copy_strided_bytes(
            <char*>value._storage.data + offset * width,
            target + row * inner * width,
            inner,
            value._steps[value._ndim - 1],
            width,
        )
        if row + 1 == rows:
            break
        for axis in range(value._ndim - 2, -1, -1):
            if indices[axis] + 1 < value._dims[axis]:
                indices[axis] += 1
                offset += value._steps[axis]
                break
            offset -= indices[axis] * value._steps[axis]
            indices[axis] = 0


cdef nvarray _copy_array(nvarray value):
    cdef nvarray result = _new_array(value._shape, value._storage.kind, False)
    cdef Py_ssize_t size = value._dims[0] if value._ndim == 1 else _array_size(value)
    cdef Py_ssize_t width = _itemsize(value._storage.kind)
    if size:
        if _is_contiguous(value):
            memcpy(
                result._storage.data,
                <char*
                >value._storage.data + value._offset * width,
                size * width,
            )
        else:
            _copy_strided_to_contiguous(value, <char*>result._storage.data, size, width)
    return result


cdef inline bint _simple_2d_slices(object key):
    cdef object step
    cdef slice part
    if (
        type(key) is not tuple
        or len(key) != 2
        or type(key[0]) is not slice
        or type(key[1]) is not slice
    ):
        return False
    for part in key:
        step = part.step
        if step is not None and (type(step) is not int or step < -4 or step > 4):
            return False
    return True


cdef void _copy_disjoint_2d(
    void *data,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_step,
    Py_ssize_t column_step,
    nvarray other,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t x, y, src, dst
    if (
        (columns <= 1 or column_step == 1)
        and (rows <= 1 or row_step == columns)
        and _is_contiguous(other)
    ):
        memcpy(
            <char*
            >data + offset * width,
            <char*
            >other._storage.data + other._offset * width,
            rows * columns * width,
        )
        return
    for x in range(rows):
        src = other._offset + x * other._steps[0]
        dst = offset + x * row_step
        if width == 8:
            for y in range(columns):
                memcpy(
                    <char*
                    >data + (dst + y * column_step) * 8,
                    <char*
                    >other._storage.data + (src + y * other._steps[1]) * 8,
                    8,
                )
        else:
            for y in range(columns):
                (<char*>data)[dst + y * column_step] = (<char*>other._storage.data)[
                    src + y * other._steps[1]
                ]


cdef bint _assign_simple_2d_slices(nvarray target, tuple key, object value) except -1:
    cdef nvarray other
    cdef slice part
    cdef Py_ssize_t start0, stop0, step0, length0, start1, stop1, step1, length1
    if not isinstance(value, nvarray):
        return False
    other = value
    if (
        other._ndim != 2
        or target._storage.kind != other._storage.kind
        or target._storage is other._storage
        or target._storage.has_buffer
        or other._storage.has_buffer
    ):
        return False
    for part in key:
        if (part.start is not None and type(part.start) is not int) or (
            part.stop is not None and type(part.stop) is not int
        ):
            return False
    PySlice_GetIndicesEx(key[0], target._dims[0], &start0, &stop0, &step0, &length0)
    PySlice_GetIndicesEx(key[1], target._dims[1], &start1, &stop1, &step1, &length1)
    if length0 != other._dims[0] or length1 != other._dims[1]:
        return False
    if length0 and length1:
        _copy_disjoint_2d(
            target._storage.data,
            target._offset + start0 * target._steps[0] + start1 * target._steps[1],
            length0,
            length1,
            step0 * target._steps[0],
            step1 * target._steps[1],
            other,
            _itemsize(target._storage.kind),
        )
    return True


cdef nvarray _slice_view_2d(nvarray source, object first, object second):
    cdef Py_ssize_t start0, stop0, step0, length0, start1, stop1, step1, length1
    PySlice_GetIndicesEx(first, source._dims[0], &start0, &stop0, &step0, &length0)
    PySlice_GetIndicesEx(second, source._dims[1], &start1, &stop1, &step1, &length1)
    return _view(
        source._storage,
        (length0, length1),
        (source._steps[0] * step0, source._steps[1] * step1),
        source._offset + start0 * source._steps[0] + start1 * source._steps[1],
    )


cdef nvarray _view(_Storage storage, tuple shape, tuple strides, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._storage = storage
    result._shape = shape
    result._strides = strides
    if len(shape) == 1:
        result._ndim = 1
        result._dims[0] = shape[0]
        result._steps[0] = strides[0]
    elif len(shape) == 2:
        result._ndim = 2
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._steps[0] = strides[0]
        result._steps[1] = strides[1]
    else:
        result._set_layout()
    result._offset = offset
    return result


cdef nvarray _view_1d_same(nvarray source):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._storage = source._storage
    result._shape = source._shape
    result._strides = source._strides
    result._ndim = 1
    result._dims[0] = source._dims[0]
    result._steps[0] = source._steps[0]
    result._offset = source._offset
    return result


cdef nvarray _row_view(nvarray source, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._storage = source._storage
    if source._dims[1] == 2:
        result._shape = (2,)
    elif source._dims[1] == 3:
        result._shape = (3,)
    else:
        result._shape = source._shape[1:]
    result._strides = (1,) if source._steps[1] == 1 else source._strides[1:]
    result._ndim = 1
    result._dims[0] = source._dims[1]
    result._steps[0] = source._steps[1]
    result._offset = offset
    return result


@cython.freelist(8)
cdef class _QArrayIterator:
    cdef nvarray source
    cdef tuple parent_shape, parent_strides, shape, strides
    cdef Py_ssize_t index, step

    def __init__(self, nvarray source, bint reverse):
        self.source = source
        self.parent_shape = source._shape
        self.parent_strides = source._strides
        self.shape = source._shape[1:]
        self.strides = source._strides[1:]
        self.step = -1 if reverse else 1
        self.index = source._dims[0] - 1 if reverse else 0

    def __iter__(self):
        return self

    def __next__(self):
        cdef nvarray source = self.source
        cdef object result
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            self.source = None
            raise StopIteration
        if (
            source._shape is not self.parent_shape
            or source._strides is not self.parent_strides
        ):
            self.parent_shape = source._shape
            self.parent_strides = source._strides
            self.shape = source._shape[1:]
            self.strides = source._strides[1:]
        if len(self.shape) == 0:
            result = source._get(source._offset + self.index * source._steps[0])
        else:
            result = _view(
                source._storage,
                self.shape,
                self.strides,
                source._offset + self.index * source._steps[0],
            )
        self.index += self.step
        return result

    @cython.binding(False)
    def __length_hint__(self):
        cdef nvarray source = self.source
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            return 0
        return self.index + 1 if self.step < 0 else source._dims[0] - self.index


cdef _QArrayIterator _new_array_iterator(nvarray source, bint reverse):
    cdef _QArrayIterator result = _QArrayIterator.__new__(_QArrayIterator)
    result.source = source
    result.parent_shape = source._shape
    result.parent_strides = source._strides
    if source._ndim == 1:
        result.shape = ()
        result.strides = ()
    else:
        result.shape = source._shape[1:]
        result.strides = source._strides[1:]
    result.step = -1 if reverse else 1
    result.index = source._dims[0] - 1 if reverse else 0
    return result


cdef class _ReverseSequence:
    cdef object source

    def __init__(self, source):
        self.source = source

    def __len__(self):
        return len(self.source)

    def __getitem__(self, index):
        return self.source[index]


cdef inline nvarray _new_vector(
    tuple shape, Py_ssize_t length, int dtype, bint zero_fill
):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._shape = shape
    result._strides = (1,)
    result._ndim = 1
    result._dims[0] = length
    result._steps[0] = 1
    result._storage = _Storage.__new__(_Storage)
    result._storage.allocate(length, dtype, zero_fill)
    return result


cdef nvarray _new_array(tuple shape, int dtype, bint zero_fill=True):
    cdef nvarray result
    cdef Py_ssize_t length
    if not shape:
        raise ValueError("arrays must have one to four dimensions")
    if len(shape) == 1:
        length = shape[0]
        if length < 0:
            length = _shape_size(shape)
        return _new_vector(shape, length, dtype, zero_fill)
    result = nvarray.__new__(nvarray)
    result._shape = shape
    if len(shape) == 2:
        result._ndim = 2
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._steps[0] = result._dims[1]
        result._steps[1] = 1
        if result._dims[1] == 3:
            result._strides = (3, 1)
        elif result._dims[1] == 2:
            result._strides = (2, 1)
        elif result._dims[1] == 1:
            result._strides = (1, 1)
        else:
            result._strides = (result._dims[1], 1)
        if result._dims[0] < 0 or result._dims[1] < 0:
            length = _shape_size(shape)
        else:
            if result._dims[1] and result._dims[0] > PY_SSIZE_T_MAX // result._dims[1]:
                raise OverflowError("array is too large")
            length = result._dims[0] * result._dims[1]
    elif len(shape) == 3:
        result._ndim = 3
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._dims[2] = shape[2]
        if result._dims[0] < 0 or result._dims[1] < 0 or result._dims[2] < 0:
            raise ValueError("negative dimensions are not allowed")
        result._steps[2] = 1
        if result._dims[2] and result._steps[2] > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        result._steps[1] = result._dims[2] * result._steps[2]
        if result._dims[1] and result._steps[1] > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        result._steps[0] = result._dims[1] * result._steps[1]
        length = result._dims[0]
        if result._dims[1] and length > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        length *= result._dims[1]
        if result._dims[2] and length > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        length *= result._dims[2]
        result._strides = (result._steps[0], result._steps[1], result._steps[2])
    elif len(shape) == 4:
        result._ndim = 4
        result._dims[0] = shape[0]
        result._dims[1] = shape[1]
        result._dims[2] = shape[2]
        result._dims[3] = shape[3]
        if (
            result._dims[0] < 0
            or result._dims[1] < 0
            or result._dims[2] < 0
            or result._dims[3] < 0
        ):
            raise ValueError("negative dimensions are not allowed")
        result._steps[3] = 1
        if result._dims[3] and result._steps[3] > PY_SSIZE_T_MAX // result._dims[3]:
            raise OverflowError("array is too large")
        result._steps[2] = result._dims[3] * result._steps[3]
        if result._dims[2] and result._steps[2] > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        result._steps[1] = result._dims[2] * result._steps[2]
        if result._dims[1] and result._steps[1] > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        result._steps[0] = result._dims[1] * result._steps[1]
        length = result._dims[0]
        if result._dims[1] and length > PY_SSIZE_T_MAX // result._dims[1]:
            raise OverflowError("array is too large")
        length *= result._dims[1]
        if result._dims[2] and length > PY_SSIZE_T_MAX // result._dims[2]:
            raise OverflowError("array is too large")
        length *= result._dims[2]
        if result._dims[3] and length > PY_SSIZE_T_MAX // result._dims[3]:
            raise OverflowError("array is too large")
        length *= result._dims[3]
        result._strides = (
            result._steps[0],
            result._steps[1],
            result._steps[2],
            result._steps[3],
        )
    else:
        result._strides = _contiguous_strides(shape)
        result._set_layout()
        length = _shape_size(shape)
    result._offset = 0
    result._storage = _Storage.__new__(_Storage)
    result._storage.allocate(length, dtype, zero_fill)
    return result


cdef object _to_list(nvarray value, Py_ssize_t offset, Py_ssize_t axis, bint tuples):
    cdef Py_ssize_t i, n, step
    cdef list result
    cdef tuple tuple_result
    cdef object child
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    if value._ndim == 2 and axis == 0:
        return nvarray_rows_to_python(
            value._storage.data,
            offset,
            value._dims[0],
            value._dims[1],
            value._steps[0],
            value._steps[1],
            value._storage.kind,
            tuples,
        )
    if axis == len(value._shape):
        return value._get(offset)
    if axis == value._ndim - 1:
        n = value._dims[axis]
        step = value._steps[axis]
        if tuples:
            tuple_result = PyTuple_New(n)
            if not n:
                return tuple_result
            if value._storage.kind == FLOAT:
                floats = <double*>value._storage.data + offset
                for i in range(n):
                    _PyTuple_SET_ITEM(
                        <PyObject*>tuple_result,
                        i,
                        _PyFloat_FromDouble(floats[i * step]),
                    )
            elif value._storage.kind == INT:
                ints = <int64_t*>value._storage.data + offset
                for i in range(n):
                    _PyTuple_SET_ITEM(
                        <PyObject*>tuple_result, i, _PyLong_FromLongLong(ints[i * step])
                    )
            else:
                bools = <unsigned char*>value._storage.data + offset
                for i in range(n):
                    _PyTuple_SET_ITEM(
                        <PyObject*>tuple_result, i, _PyBool_FromLong(bools[i * step])
                    )
            return tuple_result
        result = PyList_New(n)
        if not n:
            return result
        # The constructors return a new reference, which PyList_SET_ITEM consumes.
        if value._storage.kind == FLOAT:
            floats = <double*>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(
                    <PyObject*>result, i, _PyFloat_FromDouble(floats[i * step])
                )
        elif value._storage.kind == INT:
            ints = <int64_t*>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(
                    <PyObject*>result, i, _PyLong_FromLongLong(ints[i * step])
                )
        else:
            bools = <unsigned char*>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(
                    <PyObject*>result, i, _PyBool_FromLong(bools[i * step])
                )
        return result
    n = value._dims[axis]
    step = value._steps[axis]
    result = PyList_New(n)
    for i in range(n):
        child = _to_list(value, offset + i * step, axis + 1, tuples)
        Py_INCREF(child)
        _PyList_SET_ITEM(<PyObject*>result, i, <PyObject*>child)
    return result


cdef tuple _nested_shape(object value):
    cdef tuple child_shape
    cdef object child
    if not isinstance(value, (tuple, list)):
        return ()
    if not value:
        return (0,)
    child_shape = _nested_shape(value[0])
    for child in value[1:]:
        if _nested_shape(child) != child_shape:
            raise ValueError("array input must be rectangular")
    return (len(value),) + child_shape


cdef void _flatten(object value, list out) except *:
    cdef object child
    if isinstance(value, (tuple, list)):
        for child in value:
            _flatten(child, out)
    else:
        out.append(value)


cdef inline Py_ssize_t _array_size(nvarray value) noexcept:
    # Shapes were validated at creation; cached dimensions cannot overflow.
    if value._ndim == 1:
        return value._dims[0]
    if value._ndim == 2:
        return value._dims[0] * value._dims[1]
    if value._ndim == 3:
        return value._dims[0] * value._dims[1] * value._dims[2]
    return value._dims[0] * value._dims[1] * value._dims[2] * value._dims[3]

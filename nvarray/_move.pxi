# Copies, conversions and assignment. The loops are in _kernels/move.cpp.


cdef extern from "_kernels/move.h":
    enum nvarray_index_mode:
        nvarray_index_raise
        nvarray_index_wrap
        nvarray_index_clip
        nvarray_index_strict

    struct nvarray_pick:
        Py_ssize_t origin
        Py_ssize_t count
        int before
        int ndim
        Py_ssize_t dims[4]
        Py_ssize_t steps[4]

    void nvarray_copy(
        const void *source,
        const Py_ssize_t *steps,
        void *out,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
        int width,
    ) noexcept
    bint nvarray_convert(
        const nvarray_side *source,
        void *out,
        int out_kind,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
    ) noexcept
    void nvarray_gather(
        const void *source,
        const nvarray_pick *pick,
        const int64_t *places,
        void *out,
        int width,
    ) noexcept
    void nvarray_scatter(
        void *target,
        const nvarray_pick *pick,
        const int64_t *places,
        const void *values,
        bint repeats,
        int width,
    ) noexcept
    bint nvarray_add_places(
        const int64_t *indices,
        const Py_ssize_t *index_steps,
        const Py_ssize_t *dims,
        int ndim,
        Py_ssize_t length,
        Py_ssize_t step,
        int mode,
        int64_t *places,
    ) noexcept
    Py_ssize_t nvarray_mask_count(
        const unsigned char *mask,
        const Py_ssize_t *steps,
        const Py_ssize_t *dims,
        int ndim,
    ) noexcept
    void nvarray_mask_gather(
        const void *source,
        const Py_ssize_t *steps,
        const unsigned char *mask,
        const Py_ssize_t *mask_steps,
        const Py_ssize_t *dims,
        int ndim,
        void *out,
        Py_ssize_t count,
        int width,
    ) noexcept
    void nvarray_mask_scatter(
        void *target,
        const Py_ssize_t *steps,
        const unsigned char *mask,
        const Py_ssize_t *mask_steps,
        const Py_ssize_t *dims,
        int ndim,
        const void *values,
        bint repeats,
        Py_ssize_t count,
        int width,
    ) noexcept


cdef inline void _pack(nvarray value, char *target) noexcept:
    # The elements as they are, in C order.
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t axis, size = 1
    for axis in range(value._ndim - 1, -1, -1):
        steps[axis] = size
        size *= value._dims[axis]
    nvarray_copy(
        _first_element(value),
        value._steps,
        target,
        steps,
        value._dims, <int>value._ndim,
        1 if value._storage.kind == BOOL else 8,
    )


cdef inline nvarray _copy_packed_vector(nvarray value):
    cdef Py_ssize_t size = value._dims[0], width = _itemsize(value._storage.kind)
    cdef nvarray result = _new_vector(value._shape, size, value._storage.kind, False)
    if size:
        nvarray_copy_packed_bytes(
            _first_element(value), result._storage.data, size * width
        )
    return result


cdef nvarray _copy_array(nvarray value, bint flatten=False):
    cdef nvarray result
    cdef Py_ssize_t size
    if value._storage.has_buffer and value._storage.kind == BOOL:
        # Somebody else's bytes. Ours are always 0 or 1.
        result = _converted(value, BOOL)
        return result.reshape(-1) if flatten and value._ndim > 1 else result
    if value._ndim == 1 and value._steps[0] == 1:
        return _copy_packed_vector(value)
    size = _array_size(value)
    result = (
        _new_vector((size,), size, value._storage.kind, False)
        if flatten
        else _new_array(value._shape, value._storage.kind, False)
    )
    if not size:
        return result
    if _is_contiguous(value):
        nvarray_copy_packed_bytes(
            _first_element(value),
            result._storage.data,
            size * _itemsize(value._storage.kind),
        )
    else:
        _pack(value, <char*>result._storage.data)
    return result


cdef nvarray _converted(nvarray value, int kind, bint *lost=NULL):
    # A new array of another type. `lost` tells of floats that have no int.
    cdef nvarray result = _new_array(value._shape, kind, False)
    cdef nvarray_side side
    cdef bint invalid
    if _array_size(value):
        _array_side(value, value._ndim, &side)
        invalid = nvarray_convert(
            &side,
            result._storage.data,
            kind,
            result._steps,
            value._dims, <int>value._ndim,
        )
        if lost != NULL:
            lost[0] = invalid
    return result


cdef nvarray _checked_integers(nvarray value):
    # Assigning floats to an int array follows Python: int() of a NaN is an error.
    cdef bint lost = False
    cdef nvarray result = _converted(value, INT, &lost)
    cdef Py_ssize_t i
    if lost:
        for i in range(_array_size(value)):
            result._set(i, value._get(value._linear_offset(i)))
    return result


cdef inline bint _move_layout(
    nvarray target, const _BasicIndex *to, nvarray source
) noexcept:
    # Write a broadcast source to part of the target. The two are apart. True if a
    # float had no int to become.
    cdef nvarray_side side
    cdef Py_ssize_t axis, missing = to.ndim - source._ndim
    cdef int kind = target._storage.kind, width = 1 if kind == BOOL else 8
    cdef char *out = <char*>target._storage.data + to.offset * width
    for axis in range(to.ndim):
        if not to.dims[axis]:
            return False
        side.steps[axis] = (
            source._steps[axis - missing]
            if axis >= missing and source._dims[axis - missing] != 1
            else 0
        )
    side.data = _first_element(source)
    side.kind = source._storage.kind
    if source._storage.kind != kind or (kind == BOOL and source._storage.has_buffer):
        return nvarray_convert(&side, out, kind, to.steps, to.dims, <int>to.ndim)
    nvarray_copy(side.data, side.steps, out, to.steps, to.dims, <int>to.ndim, width)
    return False


cdef void _write_layout(nvarray target, const _BasicIndex *to, nvarray source) except *:
    if source._storage.kind == FLOAT and target._storage.kind == INT:
        source = _checked_integers(source)
    _move_layout(target, to, source)


cdef inline bint _same_place(
    nvarray target, const _BasicIndex *to, nvarray source
) noexcept:
    # Python assigns the result of `a[key] += b` to where it already is.
    cdef Py_ssize_t axis
    if (
        source._storage != target._storage
        or source._offset != to.offset
        or source._ndim != to.ndim
    ):
        return False
    for axis in range(to.ndim):
        if source._dims[axis] != to.dims[axis] or source._steps[axis] != to.steps[axis]:
            return False
    return True


cdef inline bint _fits(const _BasicIndex *to, nvarray source) noexcept:
    # Whether the source broadcasts to the target's shape.
    cdef Py_ssize_t axis, missing = to.ndim - source._ndim
    if missing < 0:
        return False
    for axis in range(source._ndim):
        if source._dims[axis] != 1 and source._dims[axis] != to.dims[axis + missing]:
            return False
    return True


cdef inline bint _store_few(
    nvarray target, const _BasicIndex *to, nvarray source
) noexcept:
    # A row or two of the same shape and type. Reading them all first allows overlap.
    cdef int64_t held[16]
    cdef const int64_t *start
    cdef int64_t *out
    cdef Py_ssize_t i, j, rows = 1, row_step = 0, row_out = 0
    cdef Py_ssize_t last = to.ndim - 1, columns = to.dims[last]
    if source._ndim != to.ndim or last > 1 or source._dims[last] != columns:
        return False
    if source._storage.kind != target._storage.kind or source._storage.kind == BOOL:
        return False
    if last:
        rows, row_step, row_out = to.dims[0], source._steps[0], to.steps[0]
        if source._dims[0] != rows:
            return False
    if rows > 16 or columns > 16 or rows * columns > 16:
        return False
    start = <const int64_t*>source._storage.data + source._offset
    out = <int64_t*>target._storage.data + to.offset
    for i in range(rows):
        for j in range(columns):
            held[i * columns + j] = start[i * row_step + j * source._steps[last]]
    for i in range(rows):
        for j in range(columns):
            out[i * row_out + j * to.steps[last]] = held[i * columns + j]
    return True


cdef void _assign_layout(nvarray target, const _BasicIndex *to, object value) except *:
    cdef nvarray source
    cdef Py_ssize_t axis, size = 1
    cdef Py_ssize_t still[4]
    cdef int64_t bits
    if type(value) is nvarray and (
        _same_place(target, to, <nvarray>value)
        or _store_few(target, to, <nvarray>value)
    ):
        return
    for axis in range(to.ndim):
        size *= to.dims[axis]
        still[axis] = 0
    if type(value) is tuple or isinstance(value, (nvarray, tuple, list)):
        if type(value) is tuple and _assign_short_row(target, to, <tuple>value):
            return
        if isinstance(value, nvarray):
            source = value
            if (source._storage.kind == BOOL) != (target._storage.kind == BOOL):
                _refuse_stored(target._storage.kind)
        else:
            source = _stored_list(value, target._storage.kind)
        if not _fits(to, source):
            raise ValueError("assignment value cannot be broadcast to target shape")
        if not size or _same_place(target, to, source):
            return
        if (
            source._storage == target._storage
            or source._storage.has_buffer
            or target._storage.has_buffer
        ):
            if _strided_storage_overlaps_output(
                source, _basic_index_view(target, <_BasicIndex*>to), size
            ):
                source = _copy_array(source)
        _write_layout(target, to, source)
        return
    _check_stored(target._storage.kind, value)
    if size:
        _value_bits(target._storage.kind, value, &bits)
        nvarray_copy(
            &bits,
            still,
            <char*
            >target._storage.data + to.offset * _itemsize(target._storage.kind),
            to.steps,
            to.dims, <int>to.ndim,
            1 if target._storage.kind == BOOL else 8,
        )


cdef int _refuse_stored(int kind) except -1:
    raise TypeError(
        "a bool array holds bools; store True or False, or a comparison such as x != 0"
        if kind == BOOL
        else "an array of numbers doesn't hold bools; store 1 or 0, or convert a mask "
        "with .astype(int)"
    )


cdef inline int _check_stored(int kind, object value) except -1:
    # Bools go in bool arrays, and numbers in the others.
    if PyBool_Check(value) != (kind == BOOL):
        return _check_odd_stored(kind, value)
    return 0


cdef int _refuse_odd(int kind, object value) except -1:
    # Text and other libraries' values have messages of their own.
    _refuse_text(value)
    _refuse_foreign(value)
    _refuse_stored(kind)


cdef int _check_odd_stored(int kind, object value) except -1:
    # Not a bool, but it may be an array or a list of them.
    if isinstance(value, nvarray) and (<nvarray>value)._storage.kind == kind:
        return 0
    if not isinstance(value, (tuple, list)):
        _refuse_odd(kind, value)
    if nvarray_lists(value, False, 4):
        for item in value:
            _check_stored(kind, item)
    return 0


cdef nvarray _plain_list(object value, Py_ssize_t size, int kind):
    # A list or tuple of plain numbers of the right type, or None if it isn't one.
    cdef nvarray result = _new_vector((size,), size, kind, False)
    cdef PyObject **items = PySequence_Fast_ITEMS(value)
    cdef Py_ssize_t i
    cdef object item
    for i in range(size):
        item = <object>items[i]
        if kind == FLOAT and type(item) is float:
            (<double*>result._storage.data)[i] = PyFloat_AS_DOUBLE(item)
        elif kind == FLOAT and type(item) is int:
            (<double*>result._storage.data)[i] = PyLong_AsDouble(item)
        elif kind == INT and type(item) is int:
            (<int64_t*>result._storage.data)[i] = PyLong_AsLongLong(item)
        else:
            return None
    return result


cdef nvarray _stored_list(object value, int kind):
    # A list or tuple as an array of the target's type. Rows and plain numbers are
    # read at once, and that finds a bool among them too.
    cdef nvarray result = None
    cdef Py_ssize_t size = len(value)
    cdef object dtype = _dtype_object(kind)
    if kind == BOOL:
        _check_stored(kind, value)
    elif size:
        result = _array_of_rows(value, dtype)
        if result is None:
            result = _plain_list(value, size, kind)
        if result is not None:
            return result
        if nvarray_lists(value, True, 4):
            _refuse_stored(kind)
    return array(value, dtype=dtype)


cdef inline int _value_bits(int kind, object value, int64_t *bits) except -1:
    # One Python value as this type holds it. A bool goes in the first byte.
    cdef double number
    if not _is_number(value):
        _refuse_foreign(value)
    if kind == FLOAT:
        number = PyFloat_AsDouble(value)
        memcpy(bits, &number, sizeof(number))
    elif kind == INT:
        bits[0] = PyLong_AsLongLong(value if type(value) is int else int(value))
    else:
        (<unsigned char*>bits)[0] = bool(value)
    return 0


cdef inline bint _assign_short_row(
    nvarray target, const _BasicIndex *to, tuple values
) noexcept:
    # a[i] = (x, y, z), without making an array of the three.
    cdef double *out
    cdef Py_ssize_t i, size = len(values)
    if to.ndim != 1 or target._storage.kind != FLOAT or to.dims[0] != size or size > 4:
        return False
    for i in range(size):
        if type(values[i]) is not float:
            return False
    out = <double*>target._storage.data + to.offset
    for i in range(size):
        out[i * to.steps[0]] = PyFloat_AS_DOUBLE(values[i])
    return True


cdef inline nvarray _copy_output(nvarray result, nvarray output):
    # A result of the output's shape and type, calculated apart from it.
    if result is not output and _array_size(output):
        nvarray_copy(
            _first_element(result),
            result._steps, <void*>_first_element(output),
            output._steps,
            output._dims, <int>output._ndim,
            1 if output._storage.kind == BOOL else 8,
        )
    return output

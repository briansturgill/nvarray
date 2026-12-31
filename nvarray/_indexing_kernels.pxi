cdef bint _advanced_sequence(object value):
    # Sequence protocol only: generators are not converted to index arrays. NumPy
    # arrays and other buffers count too, and are refused as such.
    return isinstance(value, (list, tuple, nvarray, range)) or (
        not isinstance(value, (str, bytes, slice))
        and (not hasattr(value, "__index__") or PyObject_CheckBuffer(value))
        and hasattr(value, "__len__")
        and hasattr(value, "__getitem__")
    )


cdef bint _has_advanced_index(object key):
    if not isinstance(key, tuple):
        return _advanced_sequence(key)
    for part in key:
        if _advanced_sequence(part):
            return True
    return False


cdef nvarray _index_array(object value):
    cdef Py_ssize_t i
    cdef nvarray result
    cdef int64_t *target
    if isinstance(value, nvarray):
        return value
    if type(value) is range:
        result = _new_array((len(value),), INT, False)
        target = <int64_t*>result._storage.data
        for i, item in enumerate(value):
            target[i] = PyLong_AsLongLong(item)
        return result
    _refuse_foreign(value)
    if not isinstance(value, (list, tuple)):
        value = tuple(value)
    if not value:
        return array(value, dtype=int)
    return _as_array(value)


cdef nvarray _index_places(nvarray source, object key, nvarray_pick *pick):
    # Read a key that has index arrays or masks in it. The answer holds a place for each
    # element of their common shape; `pick` gets the plain axes around them.
    cdef tuple keys = key if isinstance(key, tuple) else (key,)
    cdef list parts = [], arrays = []
    cdef Py_ssize_t axes[4]
    cdef Py_ssize_t index_steps[4]
    cdef Py_ssize_t axis = 0, consumed = 0, rest, start, stop, step, length, index, i, j
    cdef bint ellipsis = False, seen = False, gap = False, apart = False
    cdef tuple shape = ()
    cdef nvarray idx, places
    cdef object part
    for part in keys:
        if part is Ellipsis:
            if ellipsis:
                raise IndexError("an index can only have a single ellipsis")
            ellipsis = True
        elif part is not None:
            if _advanced_sequence(part):
                idx = _index_array(part)
                consumed += idx._ndim if idx._storage.kind == BOOL else 1
                part = idx
            else:
                consumed += 1
        parts.append(part)
    if consumed > source._ndim:
        raise IndexError("too many indices for array")
    if not ellipsis:
        parts.append(Ellipsis)
    pick.origin = source._offset
    pick.before = pick.ndim = 0
    for part in parts:
        if part is Ellipsis:
            # Even one that stands for no axes keeps the indices around it apart.
            gap = seen
            for i in range(source._ndim - consumed):
                _pick_axis(pick, source._dims[axis], source._steps[axis])
                axis += 1
        elif part is None:
            gap = seen
            _pick_axis(pick, 1, 0)
        elif isinstance(part, slice):
            gap = seen
            _check_limits(part)
            PySlice_GetIndicesEx(
                part, source._dims[axis], &start, &stop, &step, &length
            )
            pick.origin += start * source._steps[axis]
            _pick_axis(
                pick,
                length,
                _index_slice_stride(source._steps[axis], step) if length > 1 else 0,
            )
            axis += 1
        else:
            apart |= gap
            if not seen:
                pick.before = pick.ndim
            seen = True
            if not isinstance(part, nvarray):
                if isinstance(part, bool):
                    raise IndexError("scalar Boolean indices are not supported")
                index = _checked_scalar_index(part, source._dims[axis])
                pick.origin += index * source._steps[axis]
                axis += 1
                continue
            idx = part
            if idx._storage.kind == FLOAT:
                raise IndexError("array indices must be integers or Boolean")
            if idx._storage.kind == BOOL:
                for i in range(idx._ndim):
                    if idx._dims[i] != source._dims[axis + i] and idx._dims[i] != 0:
                        raise IndexError("Boolean index shape does not match array")
                if idx._storage.has_buffer:
                    idx = _copy_array(idx)
            for idx in nonzero(idx) if idx._storage.kind == BOOL else (idx,):
                shape = _broadcast_shape(shape, idx._shape)
                axes[len(arrays)] = axis
                arrays.append(idx)
                axis += 1
    if apart:
        pick.before = 0
    if pick.ndim + len(shape) > 4:
        raise IndexError("indexed result exceeds four dimensions")
    places = _new_array(shape, INT)
    pick.count = _array_size(places)
    if pick.count:
        for i in range(len(arrays)):
            idx = arrays[i]
            for j in range(places._ndim):
                axis = j - (places._ndim - idx._ndim)
                index_steps[j] = (
                    idx._steps[axis] if axis >= 0 and idx._dims[axis] != 1 else 0
                )
            if not nvarray_add_places(
                <const int64_t*>_first_element(idx),
                index_steps,
                places._dims, <int>places._ndim,
                source._dims[axes[i]],
                source._steps[axes[i]],
                nvarray_index_raise, <int64_t*>places._storage.data,
            ):
                raise IndexError("array index out of range")
    return places


cdef enum:
    _FEW_PLACES = 64


cdef inline int64_t *_place_room(
    int64_t *few, Py_ssize_t count, vector[int64_t] *many
) except NULL:
    # Zeros to add places to. A short list needs no memory of its own.
    if count > _FEW_PLACES:
        many.resize(count)
        return many.data()
    memset(few, 0, count * sizeof(int64_t))
    return few


cdef int64_t *_plain_places(
    nvarray source,
    object key,
    nvarray_pick *pick,
    int64_t *few,
    vector[int64_t] *many,
    PyObject **shape,
) except? NULL:
    # The usual keys: one array of ints, or one for each axis, all of one shape. NULL
    # means it is something else. `shape` is the shape of the index.
    cdef nvarray idx, first
    cdef Py_ssize_t axis, count = 1
    cdef int64_t *places
    if type(key) is nvarray:
        first = <nvarray>key
        if first._storage.kind != INT:
            return NULL
    elif type(key) is tuple and len(<tuple>key) == source._ndim:
        if type((<tuple>key)[0]) is not nvarray:
            return NULL
        first = <nvarray>(<tuple>key)[0]
        count = source._ndim
        for axis in range(count):
            if type((<tuple>key)[axis]) is not nvarray:
                return NULL
            idx = <nvarray>(<tuple>key)[axis]
            if idx._storage.kind != INT or not _same_dims(idx, first):
                return NULL
    else:
        return NULL
    pick.origin = source._offset
    pick.before = pick.ndim = 0
    for axis in range(count, source._ndim):
        _pick_axis(pick, source._dims[axis], source._steps[axis])
    if pick.ndim + first._ndim > 4:
        raise IndexError("indexed result exceeds four dimensions")
    pick.count = _array_size(first)
    places = _place_room(few, pick.count, many)
    if pick.count:
        for axis in range(count):
            idx = first if type(key) is nvarray else <nvarray>(<tuple>key)[axis]
            if not nvarray_add_places(
                <const int64_t*>_first_element(idx),
                idx._steps,
                idx._dims, <int>idx._ndim,
                source._dims[axis],
                source._steps[axis],
                nvarray_index_raise,
                places,
            ):
                raise IndexError("array index out of range")
    shape[0] = <PyObject*>first._shape
    return places if places != NULL else few


cdef inline int _pick_axis(
    nvarray_pick *pick, Py_ssize_t size, Py_ssize_t step
) except -1:
    if pick.ndim == 4:
        raise IndexError("indexed result exceeds four dimensions")
    pick.dims[pick.ndim] = size
    pick.steps[pick.ndim] = step
    pick.ndim += 1
    return 0


cdef tuple _picked_shape(const nvarray_pick *pick, tuple shape):
    cdef Py_ssize_t dims[8]
    cdef Py_ssize_t i, count = len(shape)
    if not pick.ndim:
        return shape
    for i in range(pick.ndim):
        dims[i if i < pick.before else i + count] = pick.dims[i]
    for i in range(count):
        dims[pick.before + i] = shape[i]
    return _layout_tuple(dims, pick.ndim + count)


cdef inline nvarray _whole_mask(nvarray source, object key):
    # A mask with a value for every element, which needs no index arrays.
    cdef nvarray mask
    if type(key) is not nvarray:
        return None
    mask = key
    if mask._storage.kind != BOOL or not _same_dims(mask, source):
        return None
    return mask


cdef nvarray _gather(nvarray source, object key):
    cdef nvarray_pick pick
    cdef nvarray result, places, mask
    cdef Py_ssize_t count = 0
    cdef int kind = source._storage.kind, width = 1 if kind == BOOL else 8
    cdef int64_t few[_FEW_PLACES]
    cdef vector[int64_t] many
    cdef const int64_t *place
    cdef PyObject *index_shape = NULL
    if source._storage.has_buffer and kind == BOOL:
        source = _copy_array(source)
    if type(key) is not nvarray and not isinstance(key, tuple):
        key = _index_array(key)
    place = _plain_places(source, key, &pick, few, &many, &index_shape)
    if place != NULL:
        result = _new_array(_picked_shape(&pick, <tuple>index_shape), kind, False)
        nvarray_gather(source._storage.data, &pick, place, result._storage.data, width)
        return result
    mask = _whole_mask(source, key)
    if mask is not None:
        if mask._storage.has_buffer:
            mask = _copy_array(mask)
        count = nvarray_mask_count(
            <const unsigned char*>_first_element(mask),
            mask._steps,
            mask._dims, <int>mask._ndim,
        )
        result = _new_vector((count,), count, kind, False)
        if count:
            nvarray_mask_gather(
                _first_element(source),
                source._steps, <const unsigned char*>_first_element(mask),
                mask._steps,
                mask._dims, <int>mask._ndim,
                result._storage.data,
                count,
                width,
            )
        return result
    places = _index_places(source, key, &pick)
    result = _new_array(_picked_shape(&pick, places._shape), kind, False)
    nvarray_gather(
        source._storage.data,
        &pick, <const int64_t*>places._storage.data,
        result._storage.data,
        width,
    )
    return result


cdef void _scatter(nvarray target, object key, object value) except *:
    cdef nvarray_pick pick
    cdef nvarray places = None, mask, source = None
    cdef Py_ssize_t count = 0
    cdef tuple shape
    cdef int64_t bits
    cdef const void *values = &bits
    cdef int kind = target._storage.kind, width = 1 if kind == BOOL else 8
    cdef int64_t few[_FEW_PLACES]
    cdef vector[int64_t] many
    cdef const int64_t *place
    cdef PyObject *index_shape = NULL
    if type(key) is not nvarray and not isinstance(key, tuple):
        key = _index_array(key)
    place = _plain_places(target, key, &pick, few, &many, &index_shape)
    _check_stored(kind, value)
    if place != NULL and _is_number(value):
        _value_bits(kind, value, &bits)
        nvarray_scatter(target._storage.data, &pick, place, values, True, width)
        return
    mask = _whole_mask(target, key) if place == NULL else None
    if mask is not None:
        if mask._storage.has_buffer or _strided_storage_overlaps_output(
            mask, target, _array_size(target)
        ):
            mask = _copy_array(mask)
        count = nvarray_mask_count(
            <const unsigned char*>_first_element(mask),
            mask._steps,
            mask._dims, <int>mask._ndim,
        )
        shape = (count,)
    elif place != NULL:
        shape = _picked_shape(&pick, <tuple>index_shape)
    else:
        places = _index_places(target, key, &pick)
        place = <const int64_t*>places._storage.data
        shape = _picked_shape(&pick, places._shape)
    if type(value) is nvarray or isinstance(value, (nvarray, tuple, list)):
        source = value if isinstance(value, nvarray) else _as_array(value)
        if (source._storage.kind == BOOL) != (kind == BOOL) and (
            source is value or _array_size(source)
        ):
            _refuse_stored(kind)
        if _broadcast_shape(shape, source._shape) != shape:
            raise ValueError("assignment value cannot be broadcast to indexed shape")
        if _array_size(source) == 1:
            value, source = source._get(source._offset), None
        elif mask is None and _scatter_widened(target, &pick, place, shape, source):
            return
        else:
            source = _packed_values(target, shape, source)
            values = _first_element(source)
    if source is None and (mask is None or count):
        _value_bits(kind, value, &bits)
    if mask is not None:
        nvarray_mask_scatter(
            <void*>_first_element(target),
            target._steps, <const unsigned char*>_first_element(mask),
            mask._steps,
            mask._dims, <int>mask._ndim,
            values,
            source is None,
            count,
            width,
        )
    else:
        nvarray_scatter(
            target._storage.data,
            &pick,
            place,
            values,
            source is None,
            width,
        )


cdef bint _scatter_widened(
    nvarray target,
    const nvarray_pick *pick,
    const int64_t *place,
    tuple shape,
    nvarray source,
) except -1:
    # Long rows of a narrower type are converted straight to where they belong.
    cdef nvarray_side side
    cdef Py_ssize_t i, width = _itemsize(source._storage.kind)
    if (
        source._storage.kind <= target._storage.kind
        or pick.before
        or not pick.ndim
        or not pick.count
        or source._ndim != pick.ndim + 1
        or source._dims[0] != pick.count
        or _array_size(source) // pick.count < 128
        or source._shape != shape
        or _strided_storage_overlaps_output(source, target, _array_size(target))
    ):
        return False
    side.data = _first_element(source)
    side.kind = source._storage.kind
    for i in range(pick.ndim):
        side.steps[i] = source._steps[i + 1]
    for i in range(pick.count):
        nvarray_convert(
            &side,
            <char*
            >target._storage.data
            + (pick.origin + place[i]) * _itemsize(target._storage.kind),
            target._storage.kind,
            pick.steps,
            pick.dims, <int>pick.ndim,
        )
        side.data = <const char*>side.data + source._steps[0] * width
    return True


cdef nvarray _packed_values(nvarray target, tuple shape, nvarray source):
    # The values to assign: of the target's type, one for each element, and apart.
    cdef nvarray result
    cdef _BasicIndex layout
    if (
        source._storage.kind == target._storage.kind
        and source._shape == shape
        and _is_contiguous(source)
        and not (source._storage.has_buffer and source._storage.kind == BOOL)
        and not _strided_storage_overlaps_output(source, target, _array_size(target))
    ):
        return source
    result = _new_array(shape, target._storage.kind, False)
    if _array_size(result):
        _whole_layout(result, &layout)
        _write_layout(result, &layout, source)
    return result


cdef inline void _whole_layout(nvarray value, _BasicIndex *layout) noexcept:
    layout.ndim = value._ndim
    layout.offset = value._offset
    memcpy(layout.dims, value._dims, value._ndim * sizeof(Py_ssize_t))
    memcpy(layout.steps, value._steps, value._ndim * sizeof(Py_ssize_t))


cdef object _numpy_number_type = None


cdef int _refuse_numpy_number(object value) except -1:
    # np.float64 is a subclass of float, so it has to be looked for.
    global _numpy_number_type
    if _numpy_number_type is None:
        _numpy_number_type = getattr(sys.modules.get("numpy"), "generic", None)
        if _numpy_number_type is None:
            return 0
    if isinstance(value, _numpy_number_type):
        raise TypeError(
            f"nvarray takes Python numbers; convert this numpy.{type(value).__name__} "
            "with float(), int() or bool()"
        )
    return 0


cdef int _refuse_text(object value) except -1:
    # float() and int() would read a number from it.
    if isinstance(value, (str, bytes, bytearray)):
        raise TypeError(
            f"text is not a number; convert this {type(value).__name__} first"
        )
    return 0


cdef int _refuse_foreign(object value) except -1:
    # Python numbers, lists, tuples and nvarrays go everywhere. Other libraries' arrays
    # and buffers come in through array() and asarray() only.
    if _is_number(value) or isinstance(value, (nvarray, tuple, list)):
        return 0
    _refuse_numpy_number(value)
    _refuse_text(value)
    if (
        PyObject_CheckBuffer(value)
        or hasattr(value, "__array__")
        or hasattr(value, "__array_interface__")
        or hasattr(value, "__dlpack__")
        or hasattr(value, "shape")
    ):
        raise TypeError(
            f"convert this {type(value).__module__}.{type(value).__name__} "
            "with nvarray.asarray() first"
        )
    return 0


cdef double _plain_float(object value) except? -1:
    _refuse_foreign(value)
    return float(value)


cdef bint _is_scalar_input(object value) except -1:
    if isinstance(value, nvarray) or isinstance(value, (tuple, list)):
        return False
    if _is_number(value):
        return True
    _refuse_foreign(value)
    return False


cdef object _scalar_result(nvarray result, bint scalar):
    if scalar and result.size == 1:
        return result._get(result._linear_offset(0))
    return result


cdef inline Py_ssize_t _read_point(object value, double *point) noexcept:
    # A tuple of two or three numbers, one of them a float at least, as Vec2 and Vec3
    # have in tests/lin_math.py. Return how many, or 0 for anything else.
    cdef Py_ssize_t i, size, whole = 0
    cdef PyObject *item
    cdef int beyond = 0
    if type(value) is not tuple:
        return 0
    size = PyTuple_GET_SIZE(value)
    if size != 2 and size != 3:
        return 0
    for i in range(size):
        item = PyTuple_GET_ITEM(value, i)
        if PyFloat_CheckExact(<object>item):
            point[i] = PyFloat_AS_DOUBLE(<object>item)
        elif type(<object>item) is int:
            point[i] = <double>PyLong_AsLongLongAndOverflow(<object>item, &beyond)
            whole += 1
            if beyond:
                return 0
        else:
            return 0
    return size if whole < size else 0


cdef inline nvarray _new_point(const double *point, Py_ssize_t size):
    cdef nvarray result = _new_vector((2,) if size == 2 else (3,), size, FLOAT, False)
    memcpy(result._storage.data, point, size * sizeof(double))
    return result


cdef nvarray _as_array(object value):
    cdef object result
    cdef nvarray scalar
    cdef double point[3]
    cdef Py_ssize_t size
    if isinstance(value, nvarray):
        return value
    size = _read_point(value, point)
    if size:
        return _new_point(point, size)
    _refuse_foreign(value)
    result = array(value)
    if isinstance(result, nvarray):
        return result
    scalar = _new_array((1,), _array_scalar_kind(result), False)
    scalar._set_scalar(0, result)
    return scalar


cdef tuple _broadcast_shape(tuple a, tuple b):
    cdef Py_ssize_t ndim, i, ai, bi
    cdef tuple shape
    if not a:
        return b
    if not b:
        return a
    ndim = len(a) if len(a) > len(b) else len(b)
    shape = PyTuple_New(ndim)
    for i in range(1, ndim + 1):
        ai = a[len(a) - i] if i <= len(a) else 1
        bi = b[len(b) - i] if i <= len(b) else 1
        if ai != bi and ai != 1 and bi != 1:
            raise ValueError(f"operands could not be broadcast together: {a} and {b}")
        _PyTuple_SET_ITEM(
            <PyObject*>shape, ndim - i, _PyLong_FromLongLong(bi if ai == 1 else ai)
        )
    return shape


cdef double _read_double(_StorageData *storage, Py_ssize_t offset) noexcept:
    if storage.kind == FLOAT:
        return (<double*>storage.data)[offset]
    if storage.kind == INT:
        return <double>(<int64_t*>storage.data)[offset]
    return <double>((<unsigned char*>storage.data)[offset] != 0)


cdef int64_t _read_int(_StorageData *storage, Py_ssize_t offset) noexcept:
    if storage.kind == BOOL:
        return (<unsigned char*>storage.data)[offset] != 0
    return (<int64_t*>storage.data)[offset]


cdef void _write_double(
    _StorageData *storage, Py_ssize_t offset, double value
) noexcept:
    (<double*>storage.data)[offset] = value


cdef void _write_int(_StorageData *storage, Py_ssize_t offset, int64_t value) noexcept:
    if storage.kind == BOOL:
        (<unsigned char*>storage.data)[offset] = value != 0
    else:
        (<int64_t*>storage.data)[offset] = value


cdef bint _is_contiguous(nvarray value) noexcept:
    cdef Py_ssize_t axis, stride = 1
    for axis in range(value._ndim - 1, -1, -1):
        if value._dims[axis] > 1 and value._steps[axis] != stride:
            return False
        stride *= value._dims[axis]
    return True

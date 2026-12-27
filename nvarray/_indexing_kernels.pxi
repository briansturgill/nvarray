cdef bint _advanced_sequence(object value):
    # Sequence protocol only: generators and buffers with foreign scalars are
    # not automatically converted to native index arrays.
    return isinstance(value, (list, tuple, nvarray, range, memoryview)) or (
        not isinstance(value, (str, bytes, slice))
        and not hasattr(value, "dtype")
        and not hasattr(value, "__index__")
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
    if isinstance(value, memoryview):
        # Empty sequences have no observed Boolean/float elements: NumPy
        # interprets them as integer indices even for a typed memoryview.
        if not value.nbytes:
            return array(value, dtype=int)
        format_code = value.format.lstrip("@=<>!")
        if format_code == "?" or (
            value.itemsize == 8 and format_code in ("q", "l", "n")
        ):
            return asarray(value)
        return array(
            value,
            dtype=(
                bool
                if format_code == "?"
                else (
                    int
                    if format_code in (
                        "b",
                        "B",
                        "h",
                        "H",
                        "i",
                        "I",
                        "l",
                        "L",
                        "q",
                        "Q",
                        "n",
                        "N",
                    )
                    else float
                )
            ),
        )
    if type(value) is range:
        result = _new_array((len(value),), INT, False)
        target = <int64_t*>result._storage.data
        for i, item in enumerate(value):
            target[i] = PyLong_AsLongLong(item)
        return result
    if not isinstance(value, (list, tuple)):
        value = tuple(value)
    if not value:
        return array(value, dtype=int)
    return _as_array(value)


cdef nvarray _index_places(nvarray source, object key, nvarray_pick *pick):
    # Read a key that has index arrays or masks in it. The answer holds a place for each
    # element of their common shape; `pick` gets the plain axes around them.
    if type(key) is nvarray and (<nvarray>key)._storage.kind == INT:
        return _first_axis_places(source, <nvarray>key, pick)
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
                index = _checked_scalar_index(operator.index(part), source._dims[axis])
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


cdef inline nvarray _first_axis_places(nvarray source, nvarray idx, nvarray_pick *pick):
    # One index array and nothing else, the usual key.
    cdef nvarray places
    cdef Py_ssize_t axis
    pick.origin = source._offset
    pick.before = pick.ndim = 0
    for axis in range(1, source._ndim):
        _pick_axis(pick, source._dims[axis], source._steps[axis])
    if pick.ndim + idx._ndim > 4:
        raise IndexError("indexed result exceeds four dimensions")
    places = _new_array(idx._shape, INT)
    pick.count = _array_size(places)
    if pick.count and not nvarray_add_places(
        <const int64_t*>_first_element(idx),
        idx._steps,
        idx._dims, <int>idx._ndim,
        source._dims[0],
        source._steps[0],
        nvarray_index_raise, <int64_t*>places._storage.data,
    ):
        raise IndexError("array index out of range")
    return places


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
    if not pick.ndim:
        return shape
    return (
        _layout_tuple(pick.dims, pick.before)
        + shape
        + _layout_tuple(pick.dims + pick.before, pick.ndim - pick.before)
    )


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
    if source._storage.has_buffer and kind == BOOL:
        source = _copy_array(source)
    if not isinstance(key, tuple):
        key = _index_array(key)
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
    if not isinstance(key, tuple):
        key = _index_array(key)
    mask = _whole_mask(target, key)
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
    else:
        places = _index_places(target, key, &pick)
        shape = _picked_shape(&pick, places._shape)
    if type(value) is nvarray or isinstance(value, (nvarray, tuple, list)):
        source = value if isinstance(value, nvarray) else _as_array(value)
        if _broadcast_shape(shape, source._shape) != shape:
            raise ValueError("assignment value cannot be broadcast to indexed shape")
        if _array_size(source) == 1:
            value, source = source._get(source._offset), None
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
            &pick, <const int64_t*>places._storage.data,
            values,
            source is None,
            width,
        )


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


cdef bint _is_scalar_input(object value):
    if isinstance(value, nvarray) or isinstance(value, (tuple, list)):
        return False
    if type(value) in (int, float, bool):
        return True
    return getattr(value, "shape", None) == ()


cdef object _scalar_result(nvarray result, bint scalar):
    if scalar and result.size == 1:
        return result._get(result._linear_offset(0))
    return result


cdef nvarray _as_array(object value):
    cdef object result
    cdef nvarray scalar
    if isinstance(value, nvarray):
        return value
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
    ndim = builtins.max(len(a), len(b))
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

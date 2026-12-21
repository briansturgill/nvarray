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


cdef tuple _advanced_offsets(nvarray source, object key):
    cdef nvarray idx, mask
    cdef Py_ssize_t axis = 0, i, consumed = 0, count = 0, index
    cdef Py_ssize_t first_index = -1, last_index = -1, basic_count = 0
    cdef Py_ssize_t basic_dims[4]
    cdef Py_ssize_t scalar_indices[4]
    cdef tuple mask_shape, advanced_shape = ()
    cdef list keys = [], expanded = [], descriptors = []
    cdef tuple dims
    cdef object part, item, indexes
    cdef bint has_ellipsis = False
    cdef bint separated = False
    if not isinstance(key, tuple):
        key = (key,)
    for part in key:
        if part is Ellipsis:
            if has_ellipsis:
                raise IndexError("an index can only have a single ellipsis")
            has_ellipsis = True
    for part in key:
        if part is None or part is Ellipsis:
            keys.append(part)
        elif _advanced_sequence(part):
            idx = _index_array(part)
            consumed += idx._ndim if idx._storage.kind == BOOL else 1
            keys.append(idx)
        else:
            keys.append(part)
            consumed += 1
    if consumed > source._ndim:
        raise IndexError("too many indices for array")
    for part in keys:
        if part is Ellipsis:
            if source._ndim == consumed:
                # Even an empty ellipsis separates advanced indices in NumPy.
                expanded.append(Ellipsis)
            else:
                expanded.extend([slice(None)] * (source._ndim - consumed))
        else:
            expanded.append(part)
    if not has_ellipsis:
        expanded.extend([slice(None)] * (source._ndim - consumed))
    for part in expanded:
        if part is Ellipsis:
            descriptors.append(("separator",))
            continue
        if part is None:
            descriptors.append(("newaxis",))
            continue
        if axis >= source._ndim:
            raise IndexError("too many indices for array")
        if isinstance(part, nvarray):
            idx = part
            if idx._storage.kind == BOOL:
                mask = idx
                mask_shape = source._shape[axis : axis + mask.ndim]
                if len(mask_shape) != mask.ndim or builtins.any(
                    actual != expected and actual != 0
                    for actual, expected in zip(mask._shape, mask_shape)
                ):
                    raise IndexError("Boolean index shape does not match array")
                # The coordinate kernel counts before filling. Own the mask
                # for both passes when its buffer can change independently.
                if mask._storage.has_buffer:
                    mask = _copy_array(mask)
                for idx in nonzero(mask):
                    descriptors.append(("advanced", idx))
                    advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                    axis += 1
            else:
                if idx._storage.kind != INT:
                    raise IndexError("array indices must be integers or Boolean")
                descriptors.append(("advanced", idx))
                advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                axis += 1
        elif isinstance(part, slice):
            indexes = range(*part.indices(source._shape[axis]))
            descriptors.append(("basic", indexes))
            axis += 1
        else:
            if isinstance(part, bool):
                raise IndexError("scalar Boolean indices are not supported")
            index = operator.index(part)
            if index < 0:
                index += <Py_ssize_t>source._shape[axis]
            if index < 0 or index >= <Py_ssize_t>source._shape[axis]:
                raise IndexError("array index out of range")
            scalar_indices[axis] = index
            descriptors.append(("scalar",))
            axis += 1
    for i, item in enumerate(descriptors):
        if item[0] in ("advanced", "scalar"):
            if first_index == -1:
                first_index = i
                count = basic_count
            last_index = i
        elif item[0] in ("basic", "newaxis"):
            if basic_count < 4:
                basic_dims[basic_count] = 1 if item[0] == "newaxis" else len(item[1])
            basic_count += 1
    if basic_count + len(advanced_shape) > 4:
        raise IndexError("indexed result exceeds four dimensions")
    for i in range(first_index + 1, last_index):
        if descriptors[i][0] in ("basic", "newaxis", "separator"):
            separated = True
            break
    if separated:
        count = 0
    dims = _layout_tuple(basic_dims, basic_count)
    dims = dims[:count] + advanced_shape + dims[count:]
    cdef tuple shape = tuple(dims)
    return shape, _evaluate_advanced_offsets(
        source, descriptors, scalar_indices, shape, count, len(advanced_shape)
    )


cdef nvarray _evaluate_advanced_offsets(
    nvarray source,
    list descriptors,
    const Py_ssize_t *scalar_indices,
    tuple shape,
    Py_ssize_t advanced_start,
    Py_ssize_t advanced_ndim,
):
    cdef Py_ssize_t ndim = len(shape), size = _shape_size(shape)
    cdef nvarray offsets = _new_array((size,), INT, False)
    cdef int64_t *destinations = <int64_t*>offsets._storage.data
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t basic_steps[4]
    cdef Py_ssize_t index_steps[4][4]
    cdef Py_ssize_t source_steps[4]
    cdef Py_ssize_t source_dims[4]
    cdef const int64_t *indices[4]
    cdef Py_ssize_t first_offset = source._offset
    cdef Py_ssize_t i, j, axis, output_axis, bias, offset, position, basis = 0, advanced = 0
    cdef Py_ssize_t source_axis = 0
    cdef int64_t index
    cdef object item, indexes
    cdef nvarray idx
    if not size:
        return offsets
    for axis in range(ndim):
        dims[axis] = shape[axis]
        coordinates[axis] = 0
        basic_steps[axis] = 0
    for item in descriptors:
        if item[0] == "scalar":
            first_offset += source._steps[source_axis] * scalar_indices[source_axis]
            source_axis += 1
        elif item[0] == "newaxis":
            basis += 1
        elif item[0] == "basic":
            indexes = item[1]
            first_offset += source._steps[source_axis] * <Py_ssize_t>indexes.start
            output_axis = basis if basis < advanced_start else basis + advanced_ndim
            if len(indexes) > 1:
                basic_steps[output_axis] = (
                    source._steps[source_axis] * <Py_ssize_t>indexes.step
                )
            basis += 1
            source_axis += 1
        elif item[0] == "advanced":
            idx = item[1]
            indices[advanced] = <const int64_t*>idx._storage.data + idx._offset
            source_steps[advanced] = source._steps[source_axis]
            source_dims[advanced] = source._dims[source_axis]
            bias = advanced_ndim - idx._ndim
            for j in range(advanced_ndim):
                axis = j - bias
                index_steps[advanced][j] = (
                    idx._steps[axis] if axis >= 0 and idx._dims[axis] != 1 else 0
                )
            advanced += 1
            source_axis += 1
    for i in range(size):
        offset = first_offset
        for axis in range(ndim):
            offset += coordinates[axis] * basic_steps[axis]
        for axis in range(advanced):
            position = 0
            for j in range(advanced_ndim):
                position += coordinates[advanced_start + j] * index_steps[axis][j]
            index = indices[axis][position]
            if index < 0:
                index += source_dims[axis]
            if index < 0 or index >= source_dims[axis]:
                raise IndexError("array index out of range")
            offset += <Py_ssize_t>index * source_steps[axis]
        destinations[i] = offset
        for axis in range(ndim - 1, -1, -1):
            coordinates[axis] += 1
            if coordinates[axis] < dims[axis]:
                break
            coordinates[axis] = 0
    return offsets


cdef object _gather_memoryview_rows(nvarray source, object key):
    cdef Py_buffer *buffer
    cdef Py_ssize_t rows, columns, i, j, index, step, offset, width, nbytes
    cdef int64_t raw
    cdef const char *format_code
    cdef char *indices
    cdef char *src
    cdef char *dst
    cdef nvarray result
    if source._ndim != 2:
        return None
    # Reading the public property rejects a released view before using its
    # borrowed descriptor.
    nbytes = key.nbytes
    buffer = PyMemoryView_GET_BUFFER(key)
    if buffer.ndim != 1 or buffer.suboffsets != NULL:
        return None
    rows = buffer.shape[0]
    if nbytes:
        if buffer.itemsize != 8 or buffer.format == NULL:
            return None
        format_code = buffer.format
        if format_code[0] in (b"@", b"="):
            format_code += 1
        if format_code[0] not in (b"q", b"l", b"n") or format_code[1] != 0:
            return None
    step = buffer.strides[0] if buffer.strides != NULL else buffer.itemsize
    indices = <char*>buffer.buf
    for i in range(rows):
        memcpy(&raw, indices + i * step, sizeof(raw))
        if raw < -source._dims[0] or raw >= source._dims[0]:
            raise IndexError("array index out of range")
    columns = source._dims[1]
    result = _new_array((rows, columns), source._storage.kind, False)
    if not rows or not columns:
        return result
    src = <char*>source._storage.data
    dst = <char*>result._storage.data
    width = _itemsize(source._storage.kind)
    for i in range(rows):
        memcpy(&raw, indices + i * step, sizeof(raw))
        index = raw + source._dims[0] if raw < 0 else raw
        offset = source._offset + index * source._steps[0]
        if source._storage.kind == BOOL:
            for j in range(columns):
                dst[i * columns + j] = src[offset + j * source._steps[1]] != 0
        elif columns == 3:
            memcpy(dst + i * 24, src + offset * 8, 8)
            memcpy(dst + i * 24 + 8, src + (offset + source._steps[1]) * 8, 8)
            memcpy(dst + i * 24 + 16, src + (offset + 2 * source._steps[1]) * 8, 8)
        else:
            _copy_strided_bytes(
                src + offset * width,
                dst + i * columns * width,
                columns,
                source._steps[1],
                width,
            )
    return result


cdef nvarray _first_axis_integer_indices(nvarray source, object key):
    cdef nvarray indices
    cdef slice trailing
    cdef object part, step
    if type(key) is tuple:
        if len(key) == 0 or len(key) > source._ndim:
            return None
        for part in (<tuple>key)[1:]:
            if type(part) is not slice:
                return None
            trailing = part
            step = trailing.step
            if (
                trailing.start is not None
                or trailing.stop is not None
                or (step is not None and (type(step) is not int or step != 1))
            ):
                return None
        if not isinstance(key[0], (tuple, list, nvarray, range)):
            return None
        indices = _index_array(key[0])
    elif isinstance(key, (list, nvarray)):
        indices = _index_array(key)
    else:
        return None
    return indices if indices._ndim == 1 and indices._storage.kind == INT else None


cdef inline Py_ssize_t _integer_index_at(
    nvarray indices, Py_ssize_t position, Py_ssize_t dim
) except -1:
    cdef int64_t raw = (<int64_t*>indices._storage.data)[
        indices._offset + position * indices._steps[0]
    ]
    if raw < -dim or raw >= dim:
        raise IndexError("array index out of range")
    return <Py_ssize_t>(raw + dim if raw < 0 else raw)


cdef extern from *:
    """
    template<int fixed_step>
    static bool nvarray_index_offsets_loop(
            const int64_t *__restrict indices, Py_ssize_t *__restrict destinations, Py_ssize_t count,
            Py_ssize_t length, Py_ssize_t origin, Py_ssize_t step) noexcept {
        const uint64_t extent = static_cast<uint64_t>(length);
        uint64_t invalid = 0;
        for (Py_ssize_t i = 0; i < count; ++i) {
            const int64_t raw = indices[i];
            const uint64_t normalized = static_cast<uint64_t>(raw) + (raw < 0 ? extent : 0);
            invalid |= normalized >= extent;
            // Offsets from invalid indices are discarded before any store.
            const uintptr_t stride = static_cast<uintptr_t>(fixed_step ? fixed_step : step);
            const uintptr_t offset = static_cast<uintptr_t>(origin) +
                static_cast<uintptr_t>(normalized) * stride;
            destinations[i] = static_cast<Py_ssize_t>(offset);
        }
        return invalid == 0;
    }

    static bool nvarray_checked_index_offsets(
            const int64_t *indices, Py_ssize_t *destinations, Py_ssize_t count,
            Py_ssize_t length, Py_ssize_t origin, Py_ssize_t step) noexcept {
        if (step == 1)
            return nvarray_index_offsets_loop<1>(indices, destinations, count, length, origin, step);
        if (step == -1)
            return nvarray_index_offsets_loop<-1>(indices, destinations, count, length, origin, step);
        if (step == 2)
            return nvarray_index_offsets_loop<2>(indices, destinations, count, length, origin, step);
        if (step == -2)
            return nvarray_index_offsets_loop<-2>(indices, destinations, count, length, origin, step);
        return nvarray_index_offsets_loop<0>(indices, destinations, count, length, origin, step);
    }
    """
    bint nvarray_checked_index_offsets(
        const int64_t *indices,
        Py_ssize_t *destinations,
        Py_ssize_t count,
        Py_ssize_t length,
        Py_ssize_t origin,
        Py_ssize_t step,
    ) noexcept


cdef inline Py_ssize_t _index_contiguous_suffix(
    nvarray value, Py_ssize_t first
) noexcept:
    cdef Py_ssize_t axis, length = 1
    for axis in range(value._ndim - 1, first - 1, -1):
        if value._dims[axis] > 1 and value._steps[axis] != length:
            return 0
        length *= value._dims[axis]
    return length


cdef object _gather_nd_rows(nvarray source, object key):
    cdef nvarray indices = _first_axis_integer_indices(source, key)
    cdef nvarray result
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t i, j, k, index, level, outer, middle, inner, offset, row, width
    cdef Py_ssize_t outer_step, middle_step, block, step
    cdef char *src
    cdef char *dst
    if indices is None:
        return None
    dims[0] = indices._dims[0]
    for i in range(1, source._ndim):
        dims[i] = source._dims[i]
        # Preserve the general selector's empty-result behavior.
        if not dims[i]:
            return None
    result = _new_array(_layout_tuple(dims, source._ndim), source._storage.kind, False)
    width = _itemsize(source._storage.kind)
    src = <char*>source._storage.data
    dst = <char*>result._storage.data
    level = source._ndim - 1
    inner = dims[level]
    step = source._steps[level]
    middle = dims[level - 1]
    middle_step = source._steps[level - 1]
    outer = dims[1] if level == 3 else 1
    outer_step = source._steps[1] if level == 3 else 0
    # Foreign Boolean buffers may contain true bytes other than one.
    block = _index_contiguous_suffix(source, 1) if width == 8 else 0
    for i in range(dims[0]):
        index = _integer_index_at(indices, i, source._dims[0])
        row = source._offset + index * source._steps[0]
        if block:
            memcpy(dst, src + row * width, block * width)
            dst += block * width
        else:
            for j in range(outer):
                for k in range(middle):
                    offset = row + j * outer_step + k * middle_step
                    if width == 8:
                        _copy_strided_bytes(
                            src + offset * width, dst, inner, step, width
                        )
                    else:
                        for index in range(inner):
                            dst[index] = src[offset + index * step] != 0
                    dst += inner * width
    return result


cdef object _gather_rows(nvarray source, object key):
    cdef nvarray indices, result
    cdef Py_ssize_t rows, columns, i, j, index, offset, width
    cdef int64_t raw
    cdef const int64_t *index_data
    cdef Py_ssize_t index_step
    cdef char *src
    cdef char *dst
    cdef slice trailing
    if source._ndim > 2:
        return _gather_nd_rows(source, key)
    if source._ndim != 2 or not source._dims[1]:
        return None
    if type(key) is tuple and len(key) == 2 and type(key[1]) is slice:
        trailing = key[1]
        if (
            trailing.start is not None
            or trailing.stop is not None
            or (
                trailing.step is not None
                and not (type(trailing.step) is int and trailing.step == 1)
            )
            or not isinstance(key[0], (tuple, list, nvarray, range))
        ):
            return None
        indices = _index_array(key[0])
    else:
        if not isinstance(key, (list, nvarray)):
            return None
        indices = _index_array(key)
    if indices._ndim != 1 or indices._storage.kind != INT:
        return None
    rows = indices._dims[0]
    columns = source._dims[1]
    index_data = <int64_t*>indices._storage.data + indices._offset
    index_step = indices._steps[0]
    for i in range(rows):
        raw = index_data[i * index_step]
        if raw < -source._dims[0] or raw >= source._dims[0]:
            raise IndexError("array index out of range")
    result = _new_array((rows, columns), source._storage.kind, False)
    width = _itemsize(source._storage.kind)
    src = <char*>source._storage.data
    dst = <char*>result._storage.data
    for i in range(rows):
        raw = index_data[i * index_step]
        index = raw + source._dims[0] if raw < 0 else raw
        offset = source._offset + index * source._steps[0]
        if source._storage.kind == BOOL:
            for j in range(columns):
                dst[i * columns + j] = src[offset + j * source._steps[1]] != 0
        else:
            _copy_strided_bytes(
                src + offset * width,
                dst + i * columns * width,
                columns,
                source._steps[1],
                width,
            )
    return result


cdef void _copy_wide_columns(
    const char *src,
    char *dst,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_offset,
    Py_ssize_t row_step,
    const int64_t *column_indices,
) noexcept:
    cdef Py_ssize_t i, j
    if columns == 2:
        for i in range(rows):
            memcpy(dst + (2 * i) * 8, src + (row_offset + column_indices[0]) * 8, 8)
            memcpy(dst + (2 * i + 1) * 8, src + (row_offset + column_indices[1]) * 8, 8)
            row_offset += row_step
        return
    if columns == 3:
        for i in range(rows):
            memcpy(dst + (3 * i) * 8, src + (row_offset + column_indices[0]) * 8, 8)
            memcpy(dst + (3 * i + 1) * 8, src + (row_offset + column_indices[1]) * 8, 8)
            memcpy(dst + (3 * i + 2) * 8, src + (row_offset + column_indices[2]) * 8, 8)
            row_offset += row_step
        return
    for i in range(rows):
        for j in range(columns):
            memcpy(
                dst + (i * columns + j) * 8,
                src + (row_offset + column_indices[j]) * 8,
                8,
            )
        row_offset += row_step


cdef void _copy_bool_columns(
    const char *src,
    char *dst,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_offset,
    Py_ssize_t row_step,
    const int64_t *column_indices,
) noexcept:
    cdef Py_ssize_t i, j, first, second, third
    if columns == 3:
        first, second, third = column_indices[0], column_indices[1], column_indices[2]
        for i in range(rows):
            dst[0] = src[row_offset + first]
            dst[1] = src[row_offset + second]
            dst[2] = src[row_offset + third]
            dst += 3
            row_offset += row_step
        return
    for i in range(rows):
        for j in range(columns):
            dst[j] = src[row_offset + column_indices[j]]
        dst += columns
        row_offset += row_step


cdef nvarray _gather_columns_typed(
    nvarray source,
    nvarray indices,
    const _index_span_type *index_data,
    Py_ssize_t start,
    Py_ssize_t step,
    Py_ssize_t rows,
    int mode,
    bint take,
):
    cdef Py_ssize_t columns = indices._dims[0], index_step = indices._steps[0]
    cdef Py_ssize_t j, index, column_step = source._steps[1]
    cdef Py_ssize_t row_offset = source._offset + start * source._steps[0]
    cdef Py_ssize_t row_step = source._steps[0] * step if rows > 1 else 0
    cdef nvarray normalized = _new_array((columns,), INT, False)
    cdef int64_t *column_indices = <int64_t*>normalized._storage.data
    cdef nvarray result
    cdef const char *src = <char*>source._storage.data
    cdef char *dst
    for j in range(columns):
        index = _normalize_axis_index(
            _index_span_value(index_data[j * index_step]),
            source._dims[1],
            mode,
        )
        if index < 0:
            if take:
                raise IndexError("index out of bounds")
            raise IndexError("array index out of range")
        column_indices[j] = index * column_step
    result = _new_array((rows, columns), source._storage.kind, False)
    dst = <char*>result._storage.data
    if source._storage.kind == BOOL:
        _copy_bool_columns(
            src, dst, rows, columns, row_offset, row_step, column_indices
        )
    else:
        _copy_wide_columns(
            src, dst, rows, columns, row_offset, row_step, column_indices
        )
    return result


cdef object _gather_columns(nvarray source, object key):
    cdef nvarray indices
    cdef Py_ssize_t start, stop, step, rows
    if (
        source._ndim != 2
        or not isinstance(key, tuple)
        or len(key) != 2
        or not isinstance(key[0], slice)
        or not isinstance(key[1], (list, nvarray))
    ):
        return None
    indices = _index_array(key[1])
    if indices._ndim != 1 or indices._storage.kind != INT:
        return None
    PySlice_GetIndicesEx(key[0], source._dims[0], &start, &stop, &step, &rows)
    if not rows:
        return None
    return _gather_columns_typed(
        source,
        indices, <int64_t*>indices._storage.data + indices._offset,
        start,
        step,
        rows,
        0,
        False,
    )


cdef object _gather_int_arrays(nvarray source, object key):
    cdef tuple parts, shape = None
    cdef list arrays = []
    cdef object part
    cdef nvarray idx, result
    cdef Py_ssize_t nd, n, i, j, ax, index, offset, count
    cdef Py_ssize_t offsets[128]
    cdef int64_t *indices[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t strides[4]
    cdef int64_t *wide_source
    cdef int64_t *wide_target
    cdef unsigned char *narrow_source
    cdef unsigned char *narrow_target
    cdef char *source_data
    cdef char *target_data
    parts = key if isinstance(key, tuple) else (key,)
    nd = source._ndim
    if len(parts) != nd:
        return None
    for part in parts:
        if not _advanced_sequence(part):
            return None
        idx = _index_array(part)
        if idx._storage.kind != INT:
            return None
        if shape is None:
            shape = idx._shape
        elif idx._shape != shape:
            return None
        if not _is_contiguous(idx):
            idx = idx.copy()
        arrays.append(idx)
    if len(shape) > 4:
        return None
    n = _shape_size(shape)
    for ax in range(nd):
        idx = arrays[ax]
        indices[ax] = <int64_t*>idx._storage.data + idx._offset
        dims[ax] = source._dims[ax]
        strides[ax] = source._steps[ax]
    result = _new_array(shape, source._storage.kind, False)
    if nd == 1 and n >= 128:
        source_data = <char*>source._storage.data
        target_data = <char*>result._storage.data
        for i in range(0, n, 128):
            count = n - i if n - i < 128 else 128
            if not nvarray_checked_index_offsets(
                indices[0] + i, offsets, count, dims[0], source._offset, strides[0]
            ):
                raise IndexError("array index out of range")
            if source._storage.kind == BOOL:
                for j in range(count):
                    target_data[i + j] = source_data[offsets[j]]
            else:
                for j in range(count):
                    memcpy(target_data + (i + j) * 8, source_data + offsets[j] * 8, 8)
        return result
    if source._storage.kind == BOOL:
        narrow_source = <unsigned char*>source._storage.data
        narrow_target = <unsigned char*>result._storage.data
        for i in range(n):
            offset = source._offset
            for ax in range(nd):
                index = indices[ax][i]
                if index < 0:
                    index += dims[ax]
                if index < 0 or index >= dims[ax]:
                    raise IndexError("array index out of range")
                offset += index * strides[ax]
            narrow_target[i] = narrow_source[offset]
    else:
        wide_source = <int64_t*>source._storage.data
        wide_target = <int64_t*>result._storage.data
        for i in range(n):
            offset = source._offset
            for ax in range(nd):
                index = indices[ax][i]
                if index < 0:
                    index += dims[ax]
                if index < 0 or index >= dims[ax]:
                    raise IndexError("array index out of range")
                offset += index * strides[ax]
            wide_target[i] = wide_source[offset]
    return result


cdef nvarray _gather_bool_mask_neon(
    nvarray source, nvarray mask, Py_ssize_t size, bint source_contiguous
):
    cdef unsigned char snapshot[4096]
    cdef unsigned char *mask_data = <unsigned char*>mask._storage.data + mask._offset
    cdef int kind = source._storage.kind
    cdef char *values = <char*>source._storage.data + source._offset * _itemsize(kind)
    cdef int64_t selected
    cdef nvarray result
    # A writable buffer may change between the count and gather.
    if size <= <Py_ssize_t>sizeof(snapshot):
        memcpy(snapshot, mask_data, size)
        mask_data = snapshot
    else:
        mask = _copy_array(mask)
        mask_data = <unsigned char*>mask._storage.data
    nvarray_axis1_integer_sum(mask_data, &selected, 1, size, 0, 1, True)
    result = _new_vector((selected,), selected, kind, False)
    if selected:
        if source_contiguous:
            nvarray_gather_bool_mask(
                values, mask_data, result._storage.data, 1, size, 0, 1, kind == BOOL
            )
        else:
            nvarray_gather_bool_mask(
                values,
                mask_data,
                result._storage.data,
                source._dims[0],
                source._dims[1],
                source._steps[0],
                source._steps[1],
                kind == BOOL,
            )
    return result


cdef nvarray _gather_packed_bool_mask_x64(
    nvarray source,
    const unsigned char *mask,
    Py_ssize_t size,
    int step,
):
    cdef uint16_t local_packed[256]
    cdef uint16_t *packed = local_packed
    cdef int kind = source._storage.kind
    cdef Py_ssize_t width = _itemsize(kind), selected
    cdef Py_ssize_t rows = 1, columns = size, groups, zero_prefix = 0
    cdef char *values = <char*>source._storage.data + source._offset * width
    cdef char *target
    cdef nvarray result
    if not step:
        rows = source._dims[0]
        columns = source._dims[1]
    groups = rows * (columns // 16 + (columns % 16 != 0))
    if groups > 256:
        if step:
            zero_prefix = nvarray_skip_zero_mask_prefix_x64(mask, size)
            if zero_prefix == size:
                return _new_vector((0,), 0, kind, False)
        packed = <uint16_t*>PyMem_Malloc(groups * sizeof(uint16_t))
        if packed == NULL:
            return None
        if zero_prefix:
            memset(packed, 0, (zero_prefix // 16) * sizeof(uint16_t))
    try:
        # Count and gather from the same packed snapshot of the Boolean mask.
        selected = (
            nvarray_pack_bool_mask_x64(
                mask + zero_prefix, size - zero_prefix, packed + zero_prefix // 16
            )
            if step
            else nvarray_pack_bool_mask_rows_x64(mask, rows, columns, packed)
        )
        if not selected:
            return _new_vector((0,), 0, kind, False)
        result = _new_vector((selected,), selected, kind, False)
        target = <char*>result._storage.data
        if selected == size and step:
            if step == 1:
                memcpy(target, values, size * width)
            else:
                _copy_reversed_bytes(values, target, size, width)
        elif step:
            nvarray_gather_flat_bool_mask_x64(values, packed, target, size, width, step)
        else:
            nvarray_gather_strided_bool_mask_x64(
                values,
                packed,
                target,
                rows,
                columns,
                source._steps[0],
                source._steps[1],
                width,
            )
        return result
    finally:
        if packed != local_packed:
            PyMem_Free(packed)


cdef inline nvarray _gather_short_reversed_mask_neon(nvarray source, nvarray mask):
    cdef uint64_t packed[16]
    cdef Py_ssize_t size, count, width
    cdef int kind
    cdef nvarray result
    if (
        mask._storage.kind != BOOL
        or mask._shape != source._shape
        or source._steps[0] != -source._dims[1]
        or not _is_contiguous(mask)
    ):
        return None
    size = source._dims[0] * source._dims[1]
    if not 16 <= size <= 128 or size % 16:
        return None
    count = nvarray_pack_short_bool_mask_neon(
        <unsigned char*>mask._storage.data + mask._offset,
        size,
        packed,
        True,
    )
    if count < 0:
        return None
    kind = source._storage.kind
    width = _itemsize(kind)
    result = _new_vector((count,), count, kind, False)
    if count:
        nvarray_gather_short_reversed_mask_neon(
            packed,
            <char*
            >source._storage.data + source._offset * width,
            <char*
            >result._storage.data,
            size // 8,
            width,
        )
    return result


cdef nvarray _gather_short_strided_word_mask(nvarray source, const unsigned char *mask):
    cdef uint64_t selected[128]
    cdef Py_ssize_t row, column, count = 0, rows = source._dims[
        0
    ], columns = source._dims[1]
    cdef Py_ssize_t width = sizeof(uint64_t)
    cdef Py_ssize_t row_step = source._steps[0] * width, column_step = source._steps[
        1
    ] * width
    cdef const char *values = <const char*>source._storage.data + source._offset * width
    cdef const char *current
    cdef nvarray result
    for row in range(rows):
        current = values + row * row_step
        for column in range(columns):
            if mask[row * columns + column]:
                memcpy(selected + count, current + column * column_step, width)
                count += 1
    result = _new_vector((count,), count, source._storage.kind, False)
    if count:
        memcpy(result._storage.data, selected, count * width)
    return result


cdef object _gather_bool_mask(nvarray source, object key):
    cdef nvarray mask, result
    cdef Py_ssize_t i, j, n, offset, row_offset, count = 0, position = 0
    cdef Py_ssize_t last, inner = 0, rows
    cdef Py_ssize_t coordinates[4]
    cdef bint source_contiguous
    cdef int step
    cdef unsigned char *mask_data
    cdef int64_t *wide_source
    cdef int64_t *wide_target
    cdef unsigned char *narrow_source
    cdef unsigned char *narrow_target
    if not isinstance(key, nvarray):
        return None
    mask = key
    if mask._storage.kind != BOOL or mask._shape != source._shape:
        return None
    if not _is_contiguous(mask):
        mask = mask.copy()
    mask_data = <unsigned char*>mask._storage.data + mask._offset
    n = _array_size(source)
    source_contiguous = _is_contiguous(source)
    if NVARRAY_X64_SSE2 and n >= 32:
        step = (
            1
            if source_contiguous
            else (-1 if _is_reversed_contiguous_unary(source) else 0)
        )
        if step or (source._ndim == 2 and source._dims[1] >= 16):
            result = _gather_packed_bool_mask_x64(source, mask_data, n, step)
            if result is not None:
                return result
    if (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64) and (
        (n >= 96 and source_contiguous) or (n >= 32 and source._ndim == 2)
    ):
        return _gather_bool_mask_neon(source, mask, n, source_contiguous)
    if (
        not NVARRAY_COMMON_KERNELS
        and not source_contiguous
        and source._ndim == 2
        and 16 <= n <= 128
        and source._storage.kind != BOOL
    ):
        return _gather_short_strided_word_mask(source, mask_data)
    if not source_contiguous and source._ndim >= 3 and mask._storage.has_buffer:
        # Count and gather from the same snapshot of an imported mask.
        mask = _copy_array(mask)
        mask_data = <unsigned char*>mask._storage.data
    for i in range(n):
        count += mask_data[i] != 0
    result = _new_array((count,), source._storage.kind, False)
    if not count:
        return result
    last = source._ndim - 1
    if not source_contiguous and last > 0:
        inner = source._dims[last]
        rows = n // inner
        row_offset = source._offset
        for i in range(last):
            coordinates[i] = 0
    if source._storage.kind == BOOL:
        narrow_source = <unsigned char*>source._storage.data
        narrow_target = <unsigned char*>result._storage.data
        if not source_contiguous and last > 0:
            for i in range(rows):
                for j in range(inner):
                    if mask_data[i * inner + j]:
                        narrow_target[position] = narrow_source[
                            row_offset + j * source._steps[last]
                        ]
                        position += 1
                if i + 1 < rows:
                    row_offset = _next_strided_row(
                        source, row_offset, coordinates, last
                    )
            return result
        for i in range(n):
            if mask_data[i]:
                offset = (
                    source._offset + i
                    if source_contiguous
                    else source._linear_offset(i)
                )
                narrow_target[position] = narrow_source[offset]
                position += 1
    else:
        wide_source = <int64_t*>source._storage.data
        wide_target = <int64_t*>result._storage.data
        if not source_contiguous and last > 0:
            for i in range(rows):
                for j in range(inner):
                    if mask_data[i * inner + j]:
                        wide_target[position] = wide_source[
                            row_offset + j * source._steps[last]
                        ]
                        position += 1
                if i + 1 < rows:
                    row_offset = _next_strided_row(
                        source, row_offset, coordinates, last
                    )
            return result
        for i in range(n):
            if mask_data[i]:
                offset = (
                    source._offset + i
                    if source_contiguous
                    else source._linear_offset(i)
                )
                wide_target[position] = wide_source[offset]
                position += 1
    return result


cdef inline bint _scatter_short_exact_mask(
    nvarray target, nvarray mask, nvarray values
):
    cdef Py_ssize_t size, step, width
    if (
        target._ndim != 2
        or mask._ndim != 2
        or mask._storage.kind != BOOL
        or values._ndim != 1
        or values._steps[0] != 1
        or values._storage.kind != target._storage.kind
        or mask._shape != target._shape
        or not _is_contiguous(mask)
    ):
        return False
    size = _array_size(target)
    if not 16 <= size <= 128 or size % 16:
        return False
    if _is_contiguous(target):
        step = 1
    elif _is_reversed_contiguous_unary(target):
        step = -1
    else:
        return False
    if _strided_storage_overlaps_output(values, target, size):
        return False
    width = _itemsize(target._storage.kind)
    return nvarray_scatter_mask_short_native(
        <const unsigned char*>mask._storage.data + mask._offset,
        size, <const char*>values._storage.data + values._offset * width,
        values._dims[0], <char*>target._storage.data + target._offset * width,
        width,
        step,
    )


cdef object _scatter_bool_mask(nvarray target, object key, object value):
    cdef nvarray mask, other
    cdef Py_ssize_t i, j, n, offset, row_offset, step, count = 0, position = 0
    cdef Py_ssize_t last, inner, rows, width
    cdef Py_ssize_t coordinates[4]
    cdef unsigned char positions[128]
    cdef bint target_contiguous, scalar = False
    cdef int kind
    cdef double float_fill = 0.0
    cdef int64_t int_fill = 0
    cdef unsigned char *mask_data
    cdef int64_t *wide_values = NULL
    cdef unsigned char *narrow_values = NULL
    if not isinstance(key, nvarray):
        return None
    mask = key
    if mask._storage.kind != BOOL or mask._shape != target._shape:
        return None
    kind = target._storage.kind
    n = _array_size(target)
    if _is_scalar_input(value):
        scalar = True
        if kind == FLOAT:
            float_fill = <double>float(value)
        elif kind == INT and isinstance(value, int):
            int_fill = <int64_t>value
        elif kind == BOOL and isinstance(value, bool):
            int_fill = value is True
        else:
            return None
    else:
        other = _as_array(value)
        if other._storage.kind != kind:
            return None
        if not _is_contiguous(other) or _strided_storage_overlaps_output(
            other, target, n
        ):
            other = other.copy()
    if not _is_contiguous(mask) or _strided_storage_overlaps_output(mask, target, n):
        mask = mask.copy()
    mask_data = <unsigned char*>mask._storage.data + mask._offset
    target_contiguous = _is_contiguous(target)
    step = (
        1 if target_contiguous else (-1 if _is_reversed_contiguous_unary(target) else 0)
    )
    if not NVARRAY_COMMON_KERNELS and not scalar and 16 <= n <= 128 and step:
        if (
            (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
            and n % 16 == 0
            and other._ndim == 1
        ):
            width = _itemsize(kind)
            if nvarray_scatter_mask_short_native(
                mask_data,
                n, <const char*>other._storage.data + other._offset * width,
                other._dims[0], <char*>target._storage.data + target._offset * width,
                width,
                step,
            ):
                return True
            return None
        # Validate the value count before changing any selected destination.
        for i in range(n):
            positions[count] = <unsigned char>i
            count += mask_data[i] != 0
        if other._ndim != 1 or other._dims[0] != count:
            return None
        if kind == BOOL:
            narrow_values = <unsigned char*>other._storage.data + other._offset
            for i in range(count):
                offset = target._offset + positions[i] * step
                (<unsigned char*>target._storage.data)[offset] = narrow_values[i]
        else:
            wide_values = <int64_t*>other._storage.data + other._offset
            for i in range(count):
                offset = target._offset + positions[i] * step
                (<int64_t*>target._storage.data)[offset] = wide_values[i]
        return True
    if not scalar:
        for i in range(n):
            count += mask_data[i] != 0
        if other._ndim != 1 or other._dims[0] != count:
            return None
        if kind == BOOL:
            narrow_values = <unsigned char*>other._storage.data + other._offset
        else:
            wide_values = <int64_t*>other._storage.data + other._offset
    if scalar and step == 0 and target._ndim >= 2 and n:
        last = target._ndim - 1
        inner = target._dims[last]
        rows = n // inner
        row_offset = target._offset
        for i in range(last):
            coordinates[i] = 0
        for i in range(rows):
            for j in range(inner):
                if mask_data[i * inner + j]:
                    offset = row_offset + j * target._steps[last]
                    if kind == BOOL:
                        (<unsigned char*>target._storage.data)[offset] = (
                            <unsigned char>int_fill
                        )
                    elif kind == FLOAT:
                        (<double*>target._storage.data)[offset] = float_fill
                    else:
                        (<int64_t*>target._storage.data)[offset] = int_fill
            if i + 1 < rows:
                row_offset = _next_strided_row(target, row_offset, coordinates, last)
        return True
    if kind == BOOL:
        for i in range(n):
            if mask_data[i]:
                offset = target._offset + i * step if step else target._linear_offset(i)
                (<unsigned char*>target._storage.data)[offset] = (
                    <unsigned char>int_fill if scalar else narrow_values[position]
                )
                position += 1
    elif kind == FLOAT and scalar:
        for i in range(n):
            if mask_data[i]:
                offset = target._offset + i * step if step else target._linear_offset(i)
                (<double*>target._storage.data)[offset] = float_fill
    else:
        for i in range(n):
            if mask_data[i]:
                offset = target._offset + i * step if step else target._linear_offset(i)
                (<int64_t*>target._storage.data)[offset] = (
                    int_fill if scalar else wide_values[position]
                )
                position += 1
    return True


cdef object _gather(nvarray source, object key):
    cdef tuple shape
    cdef nvarray result, offsets
    cdef const int64_t *indices
    cdef char *src
    cdef char *dst
    cdef Py_ssize_t i, n
    if (
        type(key) is tuple
        and len(<tuple>key) == 1
        and isinstance(key[0], (list, nvarray))
    ):
        key = (<tuple>key)[0]
    if not isinstance(key, (tuple, list, nvarray)) and _advanced_sequence(key):
        key = _index_array(key)
    cdef object fast_result = _gather_columns(source, key)
    if fast_result is None:
        fast_result = _gather_rows(source, key)
    if fast_result is None:
        fast_result = _gather_bool_mask(source, key)
    if fast_result is None:
        fast_result = _gather_int_arrays(source, key)
    if fast_result is not None:
        return fast_result
    shape, offsets = _advanced_offsets(source, key)
    result = _new_array(shape, source._storage.kind, False)
    indices = <const int64_t*>offsets._storage.data
    src = <char*>source._storage.data
    dst = <char*>result._storage.data
    n = offsets._dims[0]
    if source._storage.kind == BOOL:
        for i in range(n):
            dst[i] = src[indices[i]] != 0
    else:
        for i in range(n):
            memcpy(dst + i * 8, src + indices[i] * 8, 8)
    return result


cdef bint _scatter_integer_pairs(nvarray target, object key, object value) except -1:
    cdef nvarray rows, columns, values
    cdef Py_ssize_t n, i, destination, source
    cdef int64_t row, column
    cdef int kind
    if (
        target._ndim != 2
        or type(key) is not tuple
        or len(key) != 2
        or not isinstance(key[0], nvarray)
        or not isinstance(key[1], nvarray)
        or not isinstance(value, nvarray)
    ):
        return False
    rows, columns, values = key[0], key[1], value
    if rows._ndim != 1 or columns._ndim != 1 or values._ndim != 1:
        return False
    n = rows._dims[0]
    kind = target._storage.kind
    if (
        rows._storage.kind != INT
        or columns._storage.kind != INT
        or columns._dims[0] != n
        or (values._dims[0] != 1 and values._dims[0] != n)
        or values._storage.kind != kind
        or target._storage.has_buffer
        or rows._storage.has_buffer
        or columns._storage.has_buffer
        or values._storage.has_buffer
        or target._storage == rows._storage
        or target._storage == columns._storage
        or target._storage == values._storage
    ):
        return False
    for i in range(n):
        row = (<int64_t*>rows._storage.data)[rows._offset + i * rows._steps[0]]
        column = (<int64_t*>columns._storage.data)[
            columns._offset + i * columns._steps[0]
        ]
        if row < 0:
            row += target._dims[0]
        if column < 0:
            column += target._dims[1]
        if row < 0 or row >= target._dims[0] or column < 0 or column >= target._dims[1]:
            raise IndexError("array index out of range")
    for i in range(n):
        row = (<int64_t*>rows._storage.data)[rows._offset + i * rows._steps[0]]
        column = (<int64_t*>columns._storage.data)[
            columns._offset + i * columns._steps[0]
        ]
        if row < 0:
            row += target._dims[0]
        if column < 0:
            column += target._dims[1]
        destination = (
            target._offset + row * target._steps[0] + column * target._steps[1]
        )
        source = values._offset + (0 if values._dims[0] == 1 else i * values._steps[0])
        if kind == BOOL:
            (<unsigned char*>target._storage.data)[destination] = (
                <unsigned char*>values._storage.data
            )[source] != 0
        else:
            memcpy(
                <char*
                >target._storage.data + destination * 8,
                <char*
                >values._storage.data + source * 8,
                8,
            )
    return True


cdef inline bint _exact_fill_bits(int kind, object value, int64_t *bits) except -1:
    cdef double number
    if kind == FLOAT and PyFloat_CheckExact(value):
        number = PyFloat_AS_DOUBLE(value)
        memcpy(bits, &number, sizeof(number))
    elif kind == INT and type(value) is int:
        bits[0] = PyLong_AsLongLong(value)
    elif kind == BOOL and type(value) is bool:
        bits[0] = value is True
    else:
        return False
    return True


cdef void _fill_index_block(
    nvarray target,
    Py_ssize_t row,
    Py_ssize_t first,
    Py_ssize_t contiguous,
    int64_t bits,
) noexcept:
    cdef Py_ssize_t level = target._ndim - 1
    cdef Py_ssize_t inner = target._dims[level]
    cdef Py_ssize_t step = target._steps[level]
    cdef Py_ssize_t i, j, k, axis, offset, lines = 1
    cdef Py_ssize_t indices[4]
    cdef unsigned char *data = <unsigned char*>target._storage.data
    if contiguous:
        if target._storage.kind == BOOL:
            memset(data + row, <int>bits, contiguous)
        else:
            for i in range(contiguous):
                memcpy(data + (row + i) * 8, &bits, 8)
        return
    for axis in range(first, level):
        lines *= target._dims[axis]
        indices[axis] = 0
    offset = row
    for j in range(lines):
        if target._storage.kind == BOOL:
            for k in range(inner):
                data[offset + k * step] = <unsigned char>bits
        else:
            for k in range(inner):
                memcpy(data + (offset + k * step) * 8, &bits, 8)
        if j + 1 == lines:
            break
        for axis in range(level - 1, first - 1, -1):
            if indices[axis] + 1 < target._dims[axis]:
                indices[axis] += 1
                offset += target._steps[axis]
                break
            offset -= indices[axis] * target._steps[axis]
            indices[axis] = 0


cdef bint _fill_exact_index_value(nvarray target, object value) except -1:
    cdef int64_t bits
    if not _array_size(target):
        return True
    if not _exact_fill_bits(target._storage.kind, value, &bits):
        return False
    _fill_index_block(
        target, target._offset, 0, _index_contiguous_suffix(target, 0), bits
    )
    return True


cdef bint _scatter_scalar_integer_indices(
    nvarray target, object key, object value
) except -1:
    cdef nvarray axis_index, idx
    cdef tuple parts
    cdef const int64_t *index_data[4]
    cdef Py_ssize_t index_steps[4]
    cdef Py_ssize_t offsets[32]
    cdef int64_t index
    cdef Py_ssize_t *destinations = offsets
    cdef Py_ssize_t i, axis, n, offset, block = 1
    cdef int64_t bits
    cdef bint rows
    cdef char *data = <char*>target._storage.data
    if not _exact_fill_bits(target._storage.kind, value, &bits):
        return False
    axis_index = _first_axis_integer_indices(target, key)
    rows = axis_index is not None
    if rows:
        n = axis_index._dims[0]
        for axis in range(1, target._ndim):
            if target._dims[axis] == 0:
                return False
        block = _index_contiguous_suffix(target, 1)
    else:
        if type(key) is not tuple or len(<tuple>key) != target._ndim:
            return False
        parts = key
        n = -1
        for axis, part in enumerate(parts):
            if not isinstance(part, nvarray):
                return False
            idx = part
            if idx._ndim != 1 or idx._storage.kind != INT:
                return False
            if n == -1:
                n = idx._dims[0]
            elif idx._dims[0] != n:
                return False
            index_data[axis] = <int64_t*>idx._storage.data + idx._offset
            index_steps[axis] = idx._steps[0]
    if n > 32:
        if n > PY_SSIZE_T_MAX // <Py_ssize_t>sizeof(Py_ssize_t):
            raise MemoryError()
        destinations = <Py_ssize_t*>PyMem_Malloc(n * sizeof(Py_ssize_t))
        if destinations == NULL:
            raise MemoryError()
    try:
        # Save every checked destination before writing. Index arrays can
        # share storage with the target, including through foreign buffers.
        if rows:
            if n >= 32 and axis_index._steps[0] == 1:
                if not nvarray_checked_index_offsets(
                    <const int64_t*>axis_index._storage.data + axis_index._offset,
                    destinations,
                    n,
                    target._dims[0],
                    target._offset,
                    target._steps[0],
                ):
                    raise IndexError("array index out of range")
            else:
                for i in range(n):
                    destinations[i] = target._offset + (
                        _integer_index_at(axis_index, i, target._dims[0])
                        * target._steps[0]
                    )
        else:
            for i in range(n):
                offset = target._offset
                for axis in range(target._ndim):
                    index = index_data[axis][i * index_steps[axis]]
                    if index < 0:
                        index += target._dims[axis]
                    if index < 0 or index >= target._dims[axis]:
                        raise IndexError("array index out of range")
                    offset += index * target._steps[axis]
                destinations[i] = offset
        if block == 1:
            if target._storage.kind == BOOL:
                for i in range(n):
                    data[destinations[i]] = <char>bits
            else:
                for i in range(n):
                    memcpy(data + destinations[i] * 8, &bits, 8)
        else:
            for i in range(n):
                _fill_index_block(target, destinations[i], 1, block, bits)
        return True
    finally:
        if destinations != offsets:
            PyMem_Free(destinations)


cdef bint _scatter_int_to_float_rows(
    nvarray target, object key, object value
) except -1:
    cdef nvarray source, indices
    cdef Py_ssize_t i, n, width
    cdef Py_ssize_t offsets[64]
    cdef Py_ssize_t *destinations = offsets
    cdef vector[Py_ssize_t] larger_offsets
    cdef nvarray_assignment_cast cast
    cdef const int64_t *origin
    cdef bint increasing = True, decreasing = True
    cdef double *output
    if (
        target._ndim < 2
        or target._storage.kind != FLOAT
        or not isinstance(value, nvarray)
    ):
        return False
    source = value
    if (
        source._storage.kind != INT
        or source._ndim != target._ndim
        or source._shape[1:] != target._shape[1:]
        or not _is_contiguous(source)
        or not _is_contiguous(target)
    ):
        return False
    indices = _first_axis_integer_indices(target, key)
    if indices is None or source._dims[0] != indices._dims[0]:
        return False
    n = indices._dims[0]
    if not n:
        return True
    width = _array_size(source) // n
    if not width:
        return False
    if n > 64:
        larger_offsets.resize(n)
        destinations = larger_offsets.data()
    for i in range(n):
        destinations[i] = _integer_index_at(indices, i, target._dims[0]) * width
    if _strided_storage_overlaps_output(source, target, _array_size(target)):
        source = _copy_array(source)
    origin = <int64_t*>source._storage.data + source._offset
    output = <double*>target._storage.data + target._offset
    if NVARRAY_PARALLEL_ELEMENTWISE and n >= 8 and n * width >= 16384:
        for i in range(1, n):
            increasing &= destinations[i] > destinations[i - 1]
            decreasing &= destinations[i] < destinations[i - 1]
        if (increasing or decreasing) and nvarray_parallel_scatter_cast(
            origin,
            output,
            destinations,
            n,
            width,
        ):
            return True
    cast.begin()
    for i in range(n):
        cast.assign(origin + i * width, output + destinations[i], width)
    return True


cdef void _scatter(nvarray target, object key, object value) except *:
    cdef tuple shape
    cdef nvarray other, offsets
    cdef const int64_t *indices
    cdef Py_ssize_t i, size, position
    cdef char *src
    cdef char *dst
    cdef bint same_shape_contiguous, scalar
    if (
        type(key) is tuple
        and len(<tuple>key) == 1
        and isinstance(key[0], (list, nvarray))
    ):
        key = (<tuple>key)[0]
    if _scatter_integer_pairs(target, key, value):
        return
    if _scatter_bool_mask(target, key, value) is not None:
        return
    if _scatter_scalar_integer_indices(target, key, value):
        return
    if _scatter_int_to_float_rows(target, key, value):
        return
    other = _as_array(value)
    shape, offsets = _advanced_offsets(target, key)
    if _broadcast_shape(shape, other._shape) != shape:
        raise ValueError("assignment value cannot be broadcast to indexed shape")
    size = offsets._dims[0]
    if not size:
        return
    indices = <const int64_t*>offsets._storage.data
    if other._storage.kind == target._storage.kind:
        if _strided_storage_overlaps_output(other, target, _array_size(target)):
            other = _copy_array(other)
        src = <char*>other._storage.data
        dst = <char*>target._storage.data
        same_shape_contiguous = other._shape == shape and _is_contiguous(other)
        scalar = _array_size(other) == 1
        if target._storage.kind == BOOL:
            for i in range(size):
                position = (
                    other._offset
                    if scalar
                    else (
                        other._offset + i
                        if same_shape_contiguous
                        else _broadcast_offset(other, shape, i)
                    )
                )
                dst[indices[i]] = src[position] != 0
        else:
            for i in range(size):
                position = (
                    other._offset
                    if scalar
                    else (
                        other._offset + i
                        if same_shape_contiguous
                        else _broadcast_offset(other, shape, i)
                    )
                )
                memcpy(dst + indices[i] * 8, src + position * 8, 8)
        return
    if _strided_storage_overlaps_output(other, target, _array_size(target)):
        other = _copy_array(other)
    same_shape_contiguous = other._shape == shape and _is_contiguous(other)
    for i in range(size):
        position = (
            other._offset + i
            if same_shape_contiguous
            else _broadcast_offset(other, shape, i)
        )
        target._assign_cast_element(indices[i], other, position)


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


cdef bint _broadcasts_to(nvarray source, nvarray target) noexcept:
    cdef Py_ssize_t axis, target_axis
    if source._ndim > target._ndim:
        return False
    for axis in range(source._ndim):
        target_axis = axis + target._ndim - source._ndim
        if source._dims[axis] != 1 and source._dims[axis] != target._dims[target_axis]:
            return False
    return True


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


cdef Py_ssize_t _broadcast_offset(
    nvarray value, tuple shape, Py_ssize_t linear
) except? -1:
    cdef Py_ssize_t i, j, coordinate, dim
    cdef Py_ssize_t offset = value._offset
    for i in range(len(shape) - 1, -1, -1):
        dim = shape[i]
        coordinate = linear % dim
        linear //= dim
        j = i - (len(shape) - len(value._shape))
        if j >= 0 and value._shape[j] != 1:
            offset += coordinate * <Py_ssize_t>value._strides[j]
    return offset


@cython.cdivision(True)
cdef Py_ssize_t _fast_broadcast_offset(
    nvarray value, nvarray target, Py_ssize_t linear
) noexcept:
    cdef Py_ssize_t i, j, coordinate, dim
    cdef Py_ssize_t offset = value._offset
    for i in range(target._ndim - 1, -1, -1):
        dim = target._dims[i]
        coordinate = linear % dim
        linear //= dim
        j = i - (target._ndim - value._ndim)
        if j >= 0 and value._dims[j] != 1:
            offset += coordinate * value._steps[j]
    return offset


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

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
    if not isinstance(value, (list, tuple)):
        value = list(value)
    if not value:
        return array(value, dtype=int)
    return _as_array(value)


cdef tuple _advanced_offsets(nvarray source, object key):
    cdef nvarray idx, mask
    cdef Py_ssize_t axis = 0, i, j, count, linear, coord, index, offset
    cdef tuple mask_shape, advanced_shape = ()
    cdef list keys, expanded = [], descriptors = [], advanced_positions = [], placement_positions = []
    cdef list basics = [], offsets = [], dims, coordinates, indexes
    cdef object part, item, output_coord
    cdef bint separated
    if not isinstance(key, tuple):
        key = (key,)
    keys = list(key)
    if builtins.sum(part is Ellipsis for part in keys) > 1:
        raise IndexError("an index can only have a single ellipsis")
    consumed = 0
    for part in keys:
        if part is None or part is Ellipsis:
            continue
        if _advanced_sequence(part):
            idx = _index_array(part)
            consumed += idx.ndim if idx.dtype is bool else 1
        else:
            consumed += 1
    if consumed > source.ndim:
        raise IndexError("too many indices for array")
    for part in keys:
        if part is Ellipsis:
            if source.ndim == consumed:
                # Even an empty ellipsis separates advanced indices in NumPy.
                expanded.append(Ellipsis)
            else:
                expanded.extend([slice(None)] * (source.ndim - consumed))
        else:
            expanded.append(part)
    if not builtins.any(part is Ellipsis for part in keys):
        expanded.extend([slice(None)] * (source.ndim - consumed))
    for part in expanded:
        if part is Ellipsis:
            descriptors.append(("separator",))
            continue
        if part is None:
            descriptors.append(("basic", 0, [0]))
            basics.append(len(descriptors) - 1)
            continue
        if axis >= source.ndim:
            raise IndexError("too many indices for array")
        if _advanced_sequence(part):
            idx = _index_array(part)
            if idx._storage.kind == BOOL:
                mask = idx
                mask_shape = source._shape[axis : axis + mask.ndim]
                if len(mask_shape) != mask.ndim or builtins.any(
                    actual != expected and actual != 0
                    for actual, expected in zip(mask._shape, mask_shape)
                ):
                    raise IndexError("Boolean index shape does not match array")
                coordinates = [[] for _ in range(mask.ndim)]
                for i in range(mask.size):
                    if _read_int(mask._storage, mask._linear_offset(i)):
                        linear = i
                        for j in range(mask.ndim - 1, -1, -1):
                            coordinates[j].append(linear % <Py_ssize_t>mask._shape[j])
                            linear //= <Py_ssize_t>mask._shape[j]
                for item in coordinates:
                    idx = array(item, dtype=int)
                    descriptors.append(
                        ("advanced", source._strides[axis], idx, source._shape[axis])
                    )
                    advanced_positions.append(len(descriptors) - 1)
                    placement_positions.append(len(descriptors) - 1)
                    advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                    axis += 1
            else:
                if idx._storage.kind != INT:
                    raise IndexError("array indices must be integers or Boolean")
                descriptors.append(
                    ("advanced", source._strides[axis], idx, source._shape[axis])
                )
                advanced_positions.append(len(descriptors) - 1)
                placement_positions.append(len(descriptors) - 1)
                advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                axis += 1
        elif isinstance(part, slice):
            indexes = list(range(*part.indices(source._shape[axis])))
            descriptors.append(("basic", source._strides[axis], indexes))
            basics.append(len(descriptors) - 1)
            axis += 1
        else:
            if isinstance(part, bool):
                raise IndexError("scalar Boolean indices are not supported")
            index = operator.index(part)
            if index < 0:
                index += <Py_ssize_t>source._shape[axis]
            if index < 0 or index >= <Py_ssize_t>source._shape[axis]:
                raise IndexError("array index out of range")
            descriptors.append(("scalar", source._strides[axis], index))
            placement_positions.append(len(descriptors) - 1)
            axis += 1
    separated = builtins.any(
        descriptors[i][0] in ("basic", "separator")
        for i in range(
            placement_positions[0],
            placement_positions[len(placement_positions) - 1] + 1,
        )
    )
    count = (
        0 if separated else builtins.sum(pos < placement_positions[0] for pos in basics)
    )
    dims = [len(descriptors[pos][2]) for pos in basics]
    dims[count:count] = advanced_shape
    if len(dims) > 4:
        raise IndexError("indexed result exceeds four dimensions")
    for output_coord in itertools.product(*(range(dim) for dim in dims)):
        linear = 0
        for i in range(len(advanced_shape)):
            linear = linear * <Py_ssize_t>advanced_shape[i] + output_coord[count + i]
        offset = source._offset
        j = 0
        for item in descriptors:
            if item[0] == "separator":
                continue
            elif item[0] == "scalar":
                offset += <Py_ssize_t>item[1] * <Py_ssize_t>item[2]
            elif item[0] == "basic":
                coord = output_coord[j if j < count else j + len(advanced_shape)]
                offset += <Py_ssize_t>item[1] * <Py_ssize_t>item[2][coord]
                j += 1
            else:
                idx = item[2]
                index = _read_int(
                    idx._storage, _broadcast_offset(idx, advanced_shape, linear)
                )
                if index < 0:
                    index += <Py_ssize_t>item[3]
                if index < 0 or index >= <Py_ssize_t>item[3]:
                    raise IndexError("array index out of range")
                offset += index * <Py_ssize_t>item[1]
        offsets.append(offset)
    return tuple(dims), offsets


cdef inline void _copy_gathered_row(
    char *source, char *target, Py_ssize_t columns, Py_ssize_t step, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t j
    if width == 1:
        for j in range(columns):
            target[j] = source[j * step] != 0
    elif columns == 3:
        if step == 1:
            memcpy(target, source, 24)
        else:
            memcpy(target, source, 8)
            memcpy(target + 8, source + step * 8, 8)
            memcpy(target + 16, source + step * 16, 8)
    else:
        _copy_strided_bytes(source, target, columns, step, width)


cdef object _gather_memoryview_rows(nvarray source, object key):
    cdef Py_buffer *buffer = PyMemoryView_GET_BUFFER(key)
    cdef Py_ssize_t rows, columns, i, index, step, offset, width
    cdef int64_t raw
    cdef const char *format_code
    cdef char *indices
    cdef char *src
    cdef char *dst
    cdef nvarray result
    if source._ndim != 2 or buffer.ndim != 1 or buffer.suboffsets != NULL:
        return None
    rows = buffer.shape[0]
    if rows:
        if buffer.itemsize != 8 or buffer.format == NULL:
            return None
        format_code = buffer.format
        if format_code[0] in (b"@", b"="):
            format_code += 1
        if format_code[1] != 0 or format_code[0] not in (b"q", b"l", b"n"):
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
        _copy_gathered_row(
            src + offset * width, dst + i * columns * width,
            columns, source._steps[1], width,
        )
    return result


cdef object _gather_rows(nvarray source, object key):
    cdef nvarray indices, result
    cdef Py_ssize_t rows, columns, index_step, i, index, row_bytes
    cdef Py_ssize_t source_rows, row_step, column_step, width
    cdef int64_t raw
    cdef const int64_t *index_data
    cdef char *src
    cdef char *dst
    cdef slice trailing
    if source._ndim != 2 or not source._dims[1]:
        return None
    if type(key) is tuple and len(key) == 1 and isinstance(key[0], (list, nvarray)):
        key = key[0]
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
    if indices._ndim >= 4 or indices._storage.kind != INT:
        return None
    if indices._ndim == 1:
        rows = indices._dims[0]
        index_step = indices._steps[0]
    else:
        if not _is_contiguous(indices):
            indices = _copy_array(indices)
        rows = _array_size(indices)
        index_step = 1
    columns = source._dims[1]
    source_rows = source._dims[0]
    index_data = <const int64_t*>indices._storage.data + indices._offset
    for i in range(rows):
        raw = index_data[i * index_step]
        if raw < -source_rows or raw >= source_rows:
            raise IndexError("array index out of range")
    result = _new_array(indices._shape + (columns,), source._storage.kind, False)
    if not rows:
        return result
    width = _itemsize(source._storage.kind)
    row_bytes = columns * width
    row_step = source._steps[0]
    column_step = source._steps[1]
    src = <char*>source._storage.data + source._offset * width
    dst = <char*>result._storage.data
    for i in range(rows):
        raw = index_data[i * index_step]
        index = raw + source_rows if raw < 0 else raw
        _copy_gathered_row(
            src + (index * row_step) * width, dst, columns, column_step, width,
        )
        dst += row_bytes
    return result


cdef object _gather_columns(nvarray source, object key):
    cdef nvarray indices, normalized, result
    cdef Py_ssize_t start, stop, step, rows, columns, i, j, index
    cdef Py_ssize_t row_offset, row_step, column_step, width
    cdef int64_t *column_indices
    cdef char *src
    cdef char *dst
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
    columns = indices._dims[0]
    if not rows:
        return None
    normalized = _new_array((columns,), INT, False)
    column_indices = <int64_t*>normalized._storage.data
    column_step = source._steps[1]
    for j in range(columns):
        index = _read_int(indices._storage, indices._linear_offset(j))
        if index < 0:
            index += source._dims[1]
        if index < 0 or index >= source._dims[1]:
            raise IndexError("array index out of range")
        column_indices[j] = index * column_step
    result = _new_array((rows, columns), source._storage.kind, False)
    width = _itemsize(source._storage.kind)
    row_offset = source._offset + start * source._steps[0]
    row_step = source._steps[0] * step if rows > 1 else 0
    src = <char*>source._storage.data
    dst = <char*>result._storage.data
    if width == 8 and columns == 2:
        for i in range(rows):
            memcpy(dst + (2 * i) * 8, src + (row_offset + column_indices[0]) * 8, 8)
            memcpy(dst + (2 * i + 1) * 8, src + (row_offset + column_indices[1]) * 8, 8)
            row_offset += row_step
    elif width == 8:
        for i in range(rows):
            for j in range(columns):
                memcpy(
                    dst + (i * columns + j) * 8,
                    src + (row_offset + column_indices[j]) * 8,
                    8,
                )
            row_offset += row_step
    else:
        for i in range(rows):
            for j in range(columns):
                dst[i * columns + j] = src[row_offset + column_indices[j]]
            row_offset += row_step
    return result


cdef object _gather_int_arrays(nvarray source, object key):
    cdef tuple parts, shape = None
    cdef list arrays = []
    cdef object part
    cdef nvarray idx, result
    cdef Py_ssize_t nd, n, i, ax, index, offset
    cdef int64_t *indices[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t strides[4]
    cdef int64_t *wide_source
    cdef int64_t *wide_target
    cdef unsigned char *narrow_source
    cdef unsigned char *narrow_target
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
    if size <= sizeof(snapshot):
        memcpy(snapshot, mask_data, size)
        mask_data = snapshot
    else:
        mask = _copy_array(mask)
        mask_data = <unsigned char*>mask._storage.data
    nvarray_axis1_integer_sum(mask_data, &selected, 1, size, 0, 1, True)
    result = _new_array((selected,), kind, False)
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


cdef object _gather_bool_mask(nvarray source, object key):
    cdef nvarray mask, result
    cdef Py_ssize_t i, j, n, offset, row_offset, count = 0, position = 0
    cdef bint source_contiguous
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
    if NVARRAY_MSVC_ARM64 and n >= 96 and (source_contiguous or source._ndim == 2):
        return _gather_bool_mask_neon(source, mask, n, source_contiguous)
    for i in range(n):
        count += mask_data[i] != 0
    result = _new_array((count,), source._storage.kind, False)
    if source._storage.kind == BOOL:
        narrow_source = <unsigned char*>source._storage.data
        narrow_target = <unsigned char*>result._storage.data
        if not source_contiguous and source._ndim == 2:
            for i in range(source._dims[0]):
                row_offset = source._offset + i * source._steps[0]
                for j in range(source._dims[1]):
                    if mask_data[i * source._dims[1] + j]:
                        narrow_target[position] = narrow_source[
                            row_offset + j * source._steps[1]
                        ]
                        position += 1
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
        if not source_contiguous and source._ndim == 2:
            for i in range(source._dims[0]):
                row_offset = source._offset + i * source._steps[0]
                for j in range(source._dims[1]):
                    if mask_data[i * source._dims[1] + j]:
                        wide_target[position] = wide_source[
                            row_offset + j * source._steps[1]
                        ]
                        position += 1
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


cdef object _scatter_bool_mask(nvarray target, object key, object value):
    cdef nvarray mask, other
    cdef Py_ssize_t i, j, n, offset, row_offset, step, count = 0, position = 0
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
        if (
            other._storage == target._storage
            or target._storage.has_buffer
            or other._storage.has_buffer
            or not _is_contiguous(other)
        ):
            other = other.copy()
    if (
        mask._storage == target._storage
        or target._storage.has_buffer
        or mask._storage.has_buffer
        or not _is_contiguous(mask)
    ):
        mask = mask.copy()
    mask_data = <unsigned char*>mask._storage.data + mask._offset
    n = _array_size(target)
    if not scalar:
        for i in range(n):
            count += mask_data[i] != 0
        if other._ndim != 1 or other._dims[0] != count:
            return None
        if kind == BOOL:
            narrow_values = <unsigned char*>other._storage.data + other._offset
        else:
            wide_values = <int64_t*>other._storage.data + other._offset
    target_contiguous = _is_contiguous(target)
    step = (
        1 if target_contiguous else (-1 if _is_reversed_contiguous_unary(target) else 0)
    )
    if scalar and step == 0 and target._ndim == 2:
        for i in range(target._dims[0]):
            row_offset = target._offset + i * target._steps[0]
            for j in range(target._dims[1]):
                if mask_data[i * target._dims[1] + j]:
                    offset = row_offset + j * target._steps[1]
                    if kind == BOOL:
                        (<unsigned char*>target._storage.data)[offset] = (
                            <unsigned char>int_fill
                        )
                    elif kind == FLOAT:
                        (<double*>target._storage.data)[offset] = float_fill
                    else:
                        (<int64_t*>target._storage.data)[offset] = int_fill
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
    cdef list offsets
    cdef nvarray result
    cdef Py_ssize_t i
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
    result = _new_array(shape, source._storage.kind)
    for i in range(len(offsets)):
        result._set(i, source._get(offsets[i]))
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


cdef void _scatter(nvarray target, object key, object value) except *:
    cdef tuple shape
    cdef list offsets, values
    cdef nvarray other
    cdef Py_ssize_t i
    if _scatter_integer_pairs(target, key, value):
        return
    if _scatter_bool_mask(target, key, value) is not None:
        return
    other = _as_array(value)
    shape, offsets = _advanced_offsets(target, key)
    if _broadcast_shape(shape, other._shape) != shape:
        raise ValueError("assignment value cannot be broadcast to indexed shape")
    values = [
        other._get(_broadcast_offset(other, shape, i)) for i in range(len(offsets))
    ]
    for i in range(len(offsets)):
        target._set(offsets[i], values[i])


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
    if isinstance(value, nvarray):
        return value
    result = array(value)
    if isinstance(result, nvarray):
        return result
    return array([result])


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
    cdef list shape
    if not a:
        return b
    if not b:
        return a
    ndim = builtins.max(len(a), len(b))
    shape = [1] * ndim
    for i in range(1, ndim + 1):
        ai = a[len(a) - i] if i <= len(a) else 1
        bi = b[len(b) - i] if i <= len(b) else 1
        if ai != bi and ai != 1 and bi != 1:
            raise ValueError(f"operands could not be broadcast together: {a} and {b}")
        shape[ndim - i] = bi if ai == 1 else ai
    return tuple(shape)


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


cdef void _write_double(_StorageData *storage, Py_ssize_t offset, double value) noexcept:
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

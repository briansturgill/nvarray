def result_type(*values):
    """Return the resulting supported dtype.

    Return the supported Python dtype resulting from the supplied values."""
    cdef nvarray a
    cdef int kind = BOOL
    if not values:
        raise TypeError("result_type requires at least one argument")
    for value in values:
        if value is float or value is int or value is bool or isinstance(value, str):
            current = _dtype_code(value)
        else:
            a = _as_array(value)
            current = a._storage.kind
        if current == FLOAT:
            kind = FLOAT
        elif current == INT and kind != FLOAT:
            kind = INT
    return _dtype_object(kind)


def atleast_1d(*values):
    """Ensure inputs have at least one dimension.

    Convert inputs to arrays of at least one dimension."""
    if not values:
        raise TypeError("at least one argument is required")
    if len(values) == 1:
        value = values[0]
        if type(value) is nvarray:
            return value
        return _as_array(value) if _is_scalar_input(value) else asarray(value)
    return [
        _as_array(value) if _is_scalar_input(value) else asarray(value)
        for value in values
    ]


def atleast_2d(*values):
    """Ensure inputs have at least two dimensions.

    Convert inputs to arrays of at least two dimensions."""
    cdef nvarray a
    cdef list result = None
    if not values:
        raise TypeError("at least one argument is required")
    if len(values) > 1:
        result = []
    for value in values:
        if type(value) is nvarray:
            a = value
        else:
            a = _as_array(value) if _is_scalar_input(value) else asarray(value)
        if a._ndim == 1:
            a = _view(a, (1, a._dims[0]), (0, a._steps[0]), a._offset)
        if result is None:
            return a
        result.append(a)
    return result


cdef inline void _copy_concatenate_2d_item(
    nvarray item,
    char *target,
    Py_ssize_t columns,
    Py_ssize_t offset,
    int kind,
    Py_ssize_t ax,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t i, j, row, destination, chunk
    cdef Py_ssize_t item_columns, row_step, column_step
    cdef bint contiguous
    cdef char *source
    cdef char *source_row
    cdef char *target_row
    source = <char*>item._storage.data
    contiguous = _is_contiguous(item) if ax == 0 else False
    if ax == 0 and (
        contiguous or (item._steps[1] == -1 and item._steps[0] == -item._dims[1])
    ):
        chunk = item._dims[0] * item._dims[1]
        if chunk:
            if kind == BOOL:
                source_row = source + item._offset
                target_row = target + offset * columns
                i = nvarray_normalize_bool_prefix(
                    <unsigned char*>source_row, <unsigned char*>target_row,
                    chunk,
                    1 if contiguous else -1,
                )
                if contiguous:
                    for i in range(i, chunk):
                        target_row[i] = source_row[i] != 0
                else:
                    for i in range(i, chunk):
                        target_row[i] = source_row[-i] != 0
            elif not NVARRAY_COMMON_KERNELS and not contiguous and chunk >= 128:
                _copy_reversed_bytes(
                    source + item._offset * width,
                    target + offset * columns * width,
                    chunk,
                    width,
                )
            else:
                _copy_strided_bytes(
                    source + item._offset * width,
                    target + offset * columns * width,
                    chunk,
                    1 if contiguous else -1,
                    width,
                )
        return
    item_columns = item._dims[1]
    if kind == BOOL and 0 < item_columns <= 4 and item._dims[0]:
        source += item._offset
        row_step = item._steps[0]
        column_step = item._steps[1]
        destination = offset * columns if ax == 0 else offset
        for row in range(item._dims[0]):
            source_row = source + row * row_step
            target_row = target + destination + row * columns
            target_row[0] = source_row[0] != 0
            if item_columns > 1:
                target_row[1] = source_row[column_step] != 0
            if item_columns > 2:
                target_row[2] = source_row[column_step * 2] != 0
            if item_columns > 3:
                target_row[3] = source_row[column_step * 3] != 0
        return
    if kind != BOOL and 0 < item._dims[1] <= 4:
        for row in range(item._dims[0]):
            destination = (
                (offset + row) * columns if ax == 0 else row * columns + offset
            )
            source_row = source + (item._offset + row * item._steps[0]) * width
            target_row = target + destination * width
            memcpy(target_row, source_row, 8)
            if item._dims[1] > 1:
                memcpy(target_row + 8, source_row + item._steps[1] * 8, 8)
            if item._dims[1] > 2:
                memcpy(target_row + 16, source_row + item._steps[1] * 16, 8)
            if item._dims[1] > 3:
                memcpy(target_row + 24, source_row + item._steps[1] * 24, 8)
        return
    for row in range(item._dims[0]):
        destination = (offset + row) * columns if ax == 0 else row * columns + offset
        if item._dims[1]:
            if kind == BOOL:
                for j in range(item._dims[1]):
                    target[destination + j] = (
                        source[item._offset + row * item._steps[0] + j * item._steps[1]]
                        != 0
                    )
            else:
                _copy_strided_bytes(
                    source + (item._offset + row * item._steps[0]) * width,
                    target + destination * width,
                    item._dims[1],
                    item._steps[1],
                    width,
                )


@cython.cdivision(True)
cdef inline void _join_span(
    nvarray item, Py_ssize_t axis, Py_ssize_t *last, Py_ssize_t *span, Py_ssize_t step
) noexcept:
    cdef Py_ssize_t dim, outer_step
    while last[0] > axis:
        dim = item._dims[last[0] - 1]
        if dim > 1:
            outer_step = item._steps[last[0] - 1]
            if step == 0:
                if outer_step != 0:
                    break
            elif outer_step % step or outer_step // step != span[0]:
                break
        span[0] *= dim
        last[0] -= 1


@cython.cdivision(True)
cdef bint _copy_regular_join_pair(
    nvarray a, nvarray b, nvarray result, Py_ssize_t axis, bint normalize_bool
) noexcept:
    cdef Py_ssize_t left_size = _array_size(a), right_size = _array_size(b)
    cdef Py_ssize_t left_last = a._ndim - 1, right_last = b._ndim - 1
    cdef Py_ssize_t left_span = a._dims[left_last], right_span = b._dims[right_last]
    cdef Py_ssize_t left_step = a._steps[left_last], right_step = b._steps[right_last]
    cdef Py_ssize_t left_row_step, right_row_step, row, rows, width, left_bytes, right_bytes
    cdef char *left
    cdef char *right
    cdef char *target
    if (
        normalize_bool
        or not left_size
        or not right_size
        or left_step != 1
        or right_step != 1
    ):
        return False
    _join_span(a, axis, &left_last, &left_span, left_step)
    _join_span(b, axis, &right_last, &right_span, right_step)
    if (
        left_last != axis
        or right_last != axis
        or not _regular_prefix_step(a._dims, a._steps, axis, &left_row_step)
        or not _regular_prefix_step(b._dims, b._steps, axis, &right_row_step)
    ):
        return False
    width = _itemsize(a._storage.kind)
    rows = left_size // left_span
    left_bytes = left_span * width
    right_bytes = right_span * width
    left = <char*>a._storage.data + a._offset * width
    right = <char*>b._storage.data + b._offset * width
    target = <char*>result._storage.data + result._offset * width
    left_row_step *= width
    right_row_step *= width
    for row in range(rows):
        memcpy(target, left + row * left_row_step, left_bytes)
        memcpy(target + left_bytes, right + row * right_row_step, right_bytes)
        target += left_bytes + right_bytes
    return True


@cython.cdivision(True)
cdef void _copy_join_axis_item(
    nvarray item,
    nvarray result,
    Py_ssize_t axis,
    Py_ssize_t offset,
    bint normalize_bool,
) noexcept:
    cdef Py_ssize_t size = _array_size(item)
    cdef Py_ssize_t width = _itemsize(item._storage.kind)
    cdef Py_ssize_t last = item._ndim - 1, span = item._dims[last]
    cdef Py_ssize_t step = item._steps[last]
    cdef Py_ssize_t source_offset = item._offset
    cdef Py_ssize_t target_offset = result._offset + offset * result._steps[axis]
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t i, row, rows, d, source_step, target_step
    cdef char *source = <char*>item._storage.data
    cdef char *target = <char*>result._storage.data
    cdef unsigned char *source_row
    cdef unsigned char *target_row
    if not size:
        return
    # The result is contiguous within each item's block. Collapse matching
    # source strides up to the join axis, where the next item may intervene.
    _join_span(item, axis, &last, &span, step)
    rows = size // span
    if (
        last > 0
        and (span < 16 or step == 1 and not normalize_bool)
        and _regular_prefix_step(item._dims, item._steps, last, &source_step)
        and _regular_prefix_step(item._dims, result._steps, last, &target_step)
    ):
        # Short, regularly spaced blocks need no coordinate iterator or
        # per-row dispatch into the general strided copy helper.
        source_step *= width
        target_step *= width
        source += source_offset * width
        target += target_offset * width
        if normalize_bool:
            for row in range(rows):
                for i in range(span):
                    target[row * target_step + i] = (
                        source[row * source_step + i * step] != 0
                    )
        elif step == 1:
            for row in range(rows):
                memcpy(
                    target + row * target_step, source + row * source_step, span * width
                )
        elif width == 1:
            for row in range(rows):
                for i in range(span):
                    target[row * target_step + i] = source[row * source_step + i * step]
        else:
            for row in range(rows):
                for i in range(span):
                    memcpy(
                        target + row * target_step + i * 8,
                        source + row * source_step + i * step * 8,
                        8,
                    )
        return
    for d in range(last):
        coordinates[d] = 0
    for row in range(rows):
        if normalize_bool:
            source_row = <unsigned char*>source + source_offset
            target_row = <unsigned char*>target + target_offset
            i = nvarray_normalize_bool_prefix(source_row, target_row, span, step)
            for i in range(i, span):
                target_row[i] = source_row[i * step] != 0
        else:
            _copy_strided_bytes(
                source + source_offset * width,
                target + target_offset * width,
                span,
                step,
                width,
            )
        if row + 1 == rows:
            break
        for d in range(last - 1, -1, -1):
            if coordinates[d] + 1 < item._dims[d]:
                coordinates[d] += 1
                source_offset += item._steps[d]
                target_offset += result._steps[d]
                break
            source_offset -= coordinates[d] * item._steps[d]
            target_offset -= coordinates[d] * result._steps[d]
            coordinates[d] = 0


cdef nvarray _concatenate_2d(
    object values, tuple shape, int kind, Py_ssize_t ax, nvarray output=None
):
    cdef nvarray item, result = (
        _new_array(shape, kind, False) if output is None else output
    )
    cdef Py_ssize_t width = _itemsize(kind), columns = result._dims[1], offset = 0
    cdef char *target = <char*>result._storage.data + result._offset * width
    for item in values:
        _copy_concatenate_2d_item(item, target, columns, offset, kind, ax, width)
        offset += item._dims[ax]
    return result


cdef inline nvarray _concatenate_2d_pair(nvarray a, nvarray b, int kind, Py_ssize_t ax):
    cdef tuple shape = (
        (a._dims[0] + b._dims[0], a._shape[1])
        if ax == 0
        else (a._shape[0], a._dims[1] + b._dims[1])
    )
    cdef nvarray result = _new_array(shape, kind, False)
    cdef Py_ssize_t width = _itemsize(kind), columns = result._dims[1]
    cdef char *target = <char*>result._storage.data
    cdef Py_ssize_t first_bytes, second_bytes
    if ax == 0 and kind != BOOL and _is_contiguous(a) and _is_contiguous(b):
        first_bytes = a._dims[0] * columns * width
        second_bytes = b._dims[0] * columns * width
        if first_bytes:
            memcpy(target, <char*>a._storage.data + a._offset * width, first_bytes)
        if second_bytes:
            memcpy(
                target + first_bytes, <char*>b._storage.data + b._offset * width,
                second_bytes,
            )
    else:
        _copy_concatenate_2d_item(a, target, columns, 0, kind, ax, width)
        _copy_concatenate_2d_item(b, target, columns, a._dims[ax], kind, ax, width)
    return result


cdef inline void _copy_short_column_block(
    const char *source, char *target, Py_ssize_t columns
) noexcept:
    memcpy(target, source, 8)
    if columns >= 2:
        memcpy(target + 8, source + 8, 8)
    if columns >= 3:
        memcpy(target + 16, source + 16, 8)
    if columns >= 4:
        memcpy(target + 24, source + 24, 8)


cdef nvarray _concatenate_two_column_blocks(nvarray left, nvarray right, int kind):
    cdef Py_ssize_t left_columns = left._dims[1], right_columns = right._dims[1]
    cdef Py_ssize_t row, left_bytes = left_columns * 8
    cdef Py_ssize_t output_bytes = (left_columns + right_columns) * 8
    cdef Py_ssize_t left_row_step = left._steps[0], right_row_step = right._steps[0]
    cdef nvarray result = _new_array(
        (left._dims[0], left_columns + right_columns), kind, False
    )
    cdef char *target = <char*>result._storage.data
    cdef const char *left_data = <const char*>left._storage.data + left._offset * 8
    cdef const char *right_data = <const char*>right._storage.data + right._offset * 8
    for row in range(left._dims[0]):
        _copy_short_column_block(
            left_data + row * left_row_step * 8, target, left_columns
        )
        _copy_short_column_block(
            right_data + row * right_row_step * 8, target + left_bytes, right_columns
        )
        target += output_bytes
    return result


cdef void _cast_assembly_values(
    _matrix_left_type *source,
    _matrix_right_type *target,
    Py_ssize_t count,
    Py_ssize_t step,
) noexcept:
    cdef Py_ssize_t i
    if _matrix_right_type is not double and _matrix_right_type is not int64_t:
        for i in range(count):
            target[i] = source[i * step] != 0
    else:
        for i in range(count):
            target[i] = <_matrix_right_type>_numeric_value(source[i * step])


cdef void _assembly_cast_row(
    nvarray item,
    nvarray result,
    Py_ssize_t source_offset,
    Py_ssize_t target_offset,
    Py_ssize_t count,
    Py_ssize_t step,
) noexcept:
    if item._storage.kind == FLOAT:
        if result._storage.kind == FLOAT:
            _cast_assembly_values(
                <double*
                >item._storage.data + source_offset,
                <double*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == INT:
            _cast_assembly_values(
                <double*
                >item._storage.data + source_offset,
                <int64_t*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == BOOL:
            _cast_assembly_values(
                <double*
                >item._storage.data + source_offset,
                <unsigned char*
                >result._storage.data + target_offset,
                count,
                step,
            )
    elif item._storage.kind == INT:
        if result._storage.kind == FLOAT:
            _cast_assembly_values(
                <int64_t*
                >item._storage.data + source_offset,
                <double*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == INT:
            _cast_assembly_values(
                <int64_t*
                >item._storage.data + source_offset,
                <int64_t*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == BOOL:
            _cast_assembly_values(
                <int64_t*
                >item._storage.data + source_offset,
                <unsigned char*
                >result._storage.data + target_offset,
                count,
                step,
            )
    elif item._storage.kind == BOOL:
        if result._storage.kind == FLOAT:
            _cast_assembly_values(
                <unsigned char*
                >item._storage.data + source_offset,
                <double*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == INT:
            _cast_assembly_values(
                <unsigned char*
                >item._storage.data + source_offset,
                <int64_t*
                >result._storage.data + target_offset,
                count,
                step,
            )
        elif result._storage.kind == BOOL:
            _cast_assembly_values(
                <unsigned char*
                >item._storage.data + source_offset,
                <unsigned char*
                >result._storage.data + target_offset,
                count,
                step,
            )


cdef bint _concatenate_flat_casts(
    object arrays,
    nvarray result,
    int kind,
    Py_ssize_t width,
    bint allow_reuse,
) except -1:
    cdef nvarray item, previous = None
    cdef Py_ssize_t step, count
    cdef Py_ssize_t target_offset = result._offset, prior_offset = 0
    cdef char *target = <char*>result._storage.data
    for item in arrays:
        if not _is_contiguous(item) and not _is_reversed_contiguous_unary(item):
            return False
    for item in arrays:
        count = _array_size(item)
        if not count:
            continue
        if previous is item:
            memcpy(
                target + target_offset * width,
                target + prior_offset * width,
                count * width,
            )
        else:
            step = 1 if _is_contiguous(item) else -1
            _assembly_cast_row(
                item,
                result,
                item._offset,
                target_offset,
                count,
                step,
            )
            if allow_reuse:
                previous = item
                prior_offset = target_offset
        target_offset += count
    return True


cdef object _concatenate_native_options(
    object arrays, object axis, object out, object dtype, object casting
):
    cdef nvarray a, item, result, output = None
    cdef Py_ssize_t ax, total = 0, row, start = 0, width, target_offset, count, columns, i
    cdef double *floats
    cdef int64_t *integers
    cdef int64_t converted_value
    cdef int kind
    cdef tuple shape
    cdef fexcept_t saved
    cdef int invalid
    cdef bint converting_float = False, matching_kind = True, repeated_dense = False
    if (
        type(arrays) not in (tuple, list)
        or not arrays
        or type(axis) is not int
        or type(arrays[0]) is not nvarray
    ):
        return None
    a = arrays[0]
    if a._ndim != 2 or axis not in (-2, -1, 0, 1):
        return None
    ax = axis
    if ax < 0:
        ax += 2
    if out is not None:
        out = _normalize_out(out)
        if type(out) is not nvarray:
            return None
        output = out
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif output is not None:
        kind = output._storage.kind
    else:
        kind = a._storage.kind
        for item_value in arrays:
            if type(item_value) is not nvarray:
                return None
            item = item_value
            if item._storage.kind == FLOAT:
                kind = FLOAT
            elif item._storage.kind == INT and kind == BOOL:
                kind = INT
    if (
        len(arrays) == 2
        and arrays[1] is a
        and type(casting) is str
        and _is_contiguous(a)
        and ((output is None and ax == 0) or a._storage.kind == kind)
    ):
        if not _can_cast_output(a._storage.kind, kind, casting):
            raise TypeError("input dtype cannot be cast under the casting rule")
        if a._dims[ax] > PY_SSIZE_T_MAX // 2:
            raise OverflowError("array is too large")
        total = a._dims[ax] * 2
        converting_float = a._storage.kind == FLOAT and kind == INT
        matching_kind = a._storage.kind == kind
        repeated_dense = True
    else:
        for item_value in arrays:
            if type(item_value) is not nvarray:
                return None
            item = item_value
            if item._ndim != 2 or item._dims[1 - ax] != a._dims[1 - ax]:
                return None
            if not _can_cast_output(item._storage.kind, kind, casting):
                raise TypeError("input dtype cannot be cast under the casting rule")
            if item._dims[ax] > PY_SSIZE_T_MAX - total:
                raise OverflowError("array is too large")
            total += item._dims[ax]
            converting_float |= item._storage.kind == FLOAT and kind == INT
            matching_kind &= item._storage.kind == kind
    shape = (total, a._dims[1]) if ax == 0 else (a._dims[0], total)
    columns = shape[1]
    if output is not None:
        if output._shape != shape or not _is_contiguous(output):
            return None
        output._require_writable()
        if repeated_dense:
            if _strided_storage_overlaps_output(a, output, _array_size(output)):
                return None
        else:
            for item in arrays:
                if _strided_storage_overlaps_output(item, output, output.size):
                    return None
        result = output
    else:
        result = _new_array(shape, kind, False)
    if matching_kind:
        if len(arrays) == 2:
            item = <nvarray>arrays[1]
            width = _itemsize(kind)
            _copy_concatenate_2d_item(
                a, <char*>result._storage.data + result._offset * width,
                columns,
                0,
                kind,
                ax,
                width,
            )
            _copy_concatenate_2d_item(
                item, <char*>result._storage.data + result._offset * width,
                columns,
                a._dims[ax],
                kind,
                ax,
                width,
            )
            return result
        return _concatenate_2d(arrays, shape, kind, ax, result)
    if converting_float:
        if fegetexceptflag(&saved, FE_INVALID) != 0 or feclearexcept(FE_INVALID) != 0:
            raise RuntimeError("could not save floating-point exception state")
    width = _itemsize(kind)
    if repeated_dense:
        count = _array_size(a)
        if converting_float and 0 < count <= 2048:
            # Both destination spans fit close to the source in cache.
            # Write them together to avoid rereading the converted data.
            floats = <double*>a._storage.data + a._offset
            integers = <int64_t*>result._storage.data
            for i in range(count):
                converted_value = <int64_t>floats[i]
                integers[i] = converted_value
                integers[count + i] = converted_value
        elif count:
            _assembly_cast_row(a, result, a._offset, 0, count, 1)
            memcpy(
                <char*>result._storage.data + count * width,
                result._storage.data,
                count * width,
            )
    elif ax != 0 or not _concatenate_flat_casts(
        arrays, result, kind, width, output is None
    ):
        for item in arrays:
            if ax == 0 and _is_contiguous(item):
                count = _array_size(item)
                _assembly_cast_row(
                    item,
                    result,
                    item._offset,
                    result._offset + start * a._dims[1],
                    count,
                    1,
                )
            else:
                for row in range(item._dims[0]):
                    target_offset = result._offset + (
                        (start + row) * columns if ax == 0 else row * total + start
                    )
                    _assembly_cast_row(
                        item,
                        result,
                        item._offset + row * item._steps[0],
                        target_offset,
                        item._dims[1],
                        item._steps[1],
                    )
            start += item._dims[ax]
    if converting_float:
        invalid = fetestexcept(FE_INVALID)
        if fesetexceptflag(&saved, FE_INVALID) != 0:
            raise RuntimeError("could not restore floating-point exception state")
        if invalid:
            warnings.warn(
                "invalid value encountered in cast", RuntimeWarning, stacklevel=2
            )
    return result


def concatenate(arrays, axis=0, out=None, *, dtype=None, casting="same_kind"):
    """Join arrays along an existing axis.

    `out` must have the exact result shape. `dtype` selects the result type;
    it cannot be combined with out. `casting` controls input conversions.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    if dtype is not None and out is not None:
        raise TypeError("dtype and out cannot both be supplied")
    if dtype is not None or out is not None:
        direct_options = _concatenate_native_options(arrays, axis, out, dtype, casting)
        if direct_options is not None:
            return direct_options
    if dtype is not None or out is not None or casting != "same_kind":
        if dtype is not None and out is not None:
            raise TypeError("dtype and out cannot both be supplied")
        option_values = list(arrays)
        result_kind = (
            _dtype_code(dtype)
            if dtype is not None
            else (
                (<nvarray>_require_output(out, False))._storage.kind
                if out is not None
                else _dtype_code(result_type(*option_values))
            )
        )
        converted_values = []
        for option_value in option_values:
            converted = _as_array(option_value)
            if not _can_cast_output(
                (<nvarray>converted)._storage.kind, result_kind, casting
            ):
                raise TypeError("input dtype cannot be cast under the casting rule")
            converted_values.append(
                converted.astype(_dtype_object(result_kind), copy=False)
            )
        result_value = concatenate(converted_values, axis=axis)
        return (
            result_value
            if out is None
            else _store_result(result_value, out, casting, False)
        )
    cdef list items, values
    cdef tuple shape, key
    cdef nvarray a, item, result
    cdef Py_ssize_t ax, i, offset = 0, end, total, width
    cdef char *target
    cdef int kind
    cdef bint same_kind = True
    cdef object value
    if (
        type(arrays) in (tuple, list)
        and arrays
        and (axis is None or (type(axis) is int and axis in (0, 1, -1, -2)))
        and type(arrays[0]) is nvarray
    ):
        a = arrays[0]
        if (
            a._ndim == 1
            and len(arrays) == 2
            and (axis is None or axis in (0, -1))
            and type(arrays[1]) is nvarray
        ):
            item = arrays[1]
            kind = a._storage.kind
            if (
                item._ndim == 1
                and item._storage.kind == kind
                and item._dims[0] <= PY_SSIZE_T_MAX - a._dims[0]
            ):
                total = a._dims[0] + item._dims[0]
                result = _new_vector((total,), total, kind, False)
                target = <char*>result._storage.data
                width = _itemsize(kind)
                if a._steps[0] == 1 and item._steps[0] == 1:
                    if a._dims[0]:
                        memcpy(
                            target, <char*>a._storage.data + a._offset * width,
                            a._dims[0] * width,
                        )
                    if item._dims[0]:
                        memcpy(
                            target + a._dims[0] * width,
                            <char*
                            >item._storage.data + item._offset * width,
                            item._dims[0] * width,
                        )
                    return result
                if a._dims[0]:
                    _copy_strided_bytes(
                        <char*>a._storage.data + a._offset * width,
                        target,
                        a._dims[0],
                        a._steps[0],
                        width,
                    )
                if item._dims[0]:
                    _copy_strided_bytes(
                        <char*>item._storage.data + item._offset * width,
                        target + a._dims[0] * width,
                        item._dims[0],
                        item._steps[0],
                        width,
                    )
                return result
        if a._ndim == 2 and axis is not None:
            ax = axis if axis >= 0 else axis + 2
            kind = a._storage.kind
            if (
                not NVARRAY_COMMON_KERNELS
                and kind != BOOL
                and ax == 1
                and len(arrays) == 2
                and type(arrays[1]) is nvarray
            ):
                item = arrays[1]
                if (
                    item._ndim == 2
                    and item._storage.kind == kind
                    and item._dims[0] == a._dims[0]
                    and a._dims[0]
                    and a._steps[1] == item._steps[1] == 1
                    and 0 < a._dims[1] <= 4
                    and 0 < item._dims[1] <= 4
                ):
                    return _concatenate_two_column_blocks(a, item, kind)
                if (
                    (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
                    and item._ndim == 2
                    and item._storage.kind == kind
                    and item._dims[0] == a._dims[0]
                    and a._dims[0]
                    and a._dims[1] == 3
                    and item._dims[1] == 2
                    and a._steps[1] == item._steps[1] == -1
                ):
                    result = _new_array((a._dims[0], 5), kind, False)
                    nvarray_concatenate_reversed_3_2(
                        <const char*
                        >a._storage.data + a._offset * 8,
                        <const char*
                        >item._storage.data + item._offset * 8,
                        <char*
                        >result._storage.data,
                        a._dims[0],
                        a._steps[0],
                        item._steps[0],
                    )
                    return result
            if len(arrays) == 2 and type(arrays[1]) is nvarray:
                item = <nvarray>arrays[1]
                if (
                    item._ndim == 2
                    and item._storage.kind == kind
                    and item._dims[1 - ax] == a._dims[1 - ax]
                    and item._dims[ax] <= PY_SSIZE_T_MAX - a._dims[ax]
                ):
                    return _concatenate_2d_pair(a, item, kind, ax)
            total = 0
            for value in arrays:
                if type(value) is not nvarray:
                    break
                item = value
                if item._storage.kind != kind:
                    mixed_result = _concatenate_native_options(
                        arrays, axis, None, None, casting
                    )
                    if mixed_result is not None:
                        return mixed_result
                if (
                    item._ndim != 2
                    or item._storage.kind != kind
                    or item._dims[1 - ax] != a._dims[1 - ax]
                    or item._dims[ax] > PY_SSIZE_T_MAX - total
                ):
                    break
                total += item._dims[ax]
            else:
                return _concatenate_2d(
                    arrays,
                    (total, a._dims[1]) if ax == 0 else (a._dims[0], total),
                    kind,
                    ax,
                )
    if (
        type(arrays) in (tuple, list)
        and arrays
        and (axis is None or (type(axis) is int and axis in (0, -1)))
    ):
        for value in arrays:
            if type(value) is not nvarray:
                break
            item = value
            if item._ndim != 1:
                break
        else:
            return hstack(arrays)
    items = list(arrays)
    if not items:
        raise ValueError("need at least one array to concatenate")
    if builtins.any(_is_scalar_input(value) for value in items):
        raise ValueError("scalar arrays cannot be concatenated")
    values = [_as_array(value) for value in items]
    if axis is None:
        values = [value.ravel() for value in values]
        ax = 0
    else:
        ax = operator.index(axis)
    a = values[0]
    if ax < 0:
        ax += a._ndim
    if ax < 0 or ax >= a._ndim:
        raise ValueError("axis out of bounds")
    if a._ndim == 1 and ax == 0:
        return hstack(values)
    total = 0
    kind = a._storage.kind
    for item in values:
        if item._ndim != a._ndim or builtins.any(
            item._shape[i] != a._shape[i] for i in range(a._ndim) if i != ax
        ):
            raise ValueError("array shapes do not match for concatenation")
        if item._dims[ax] > PY_SSIZE_T_MAX - total:
            raise OverflowError("array is too large")
        total += item._dims[ax]
        if item._storage.kind != kind:
            same_kind = False
    shape = a._shape[:ax] + (total,) + a._shape[ax + 1 :]
    if a._ndim == 2 and same_kind:
        return _concatenate_2d(values, shape, kind, ax)
    if same_kind:
        result = _new_array(shape, kind, False)
        if len(values) == 2 and _copy_regular_join_pair(
            a, <nvarray>values[1], result, ax, kind == BOOL
        ):
            return result
        for item in values:
            _copy_join_axis_item(item, result, ax, offset, kind == BOOL)
            offset += item._dims[ax]
        return result
    result = _new_array(shape, _dtype_code(result_type(*values)), False)
    for item in values:
        end = offset + item._dims[ax]
        key = (slice(None),) * ax + (slice(offset, end),)
        result[key] = item
        offset = end
    return result


def vstack(arrays):
    """Stack arrays vertically.

    Stack arrays vertically after promoting one-dimensional inputs."""
    cdef list values
    cdef nvarray a, b
    if (
        type(arrays) in (tuple, list)
        and len(arrays) == 2
        and type(arrays[0]) is nvarray
        and type(arrays[1]) is nvarray
    ):
        a, b = arrays[0], arrays[1]
        if a._ndim == 1 and b._ndim == 1:
            return stack(arrays, axis=0)
    values = list(arrays)
    if values and builtins.all(
        isinstance(value, nvarray) and value.ndim == 1 for value in values
    ):
        return stack(values, axis=0)
    return concatenate([atleast_2d(value) for value in values], axis=0)


def column_stack(arrays):
    """Stack vectors as columns.

    Stack one-dimensional inputs as columns alongside two-dimensional inputs."""
    cdef list items = list(arrays)
    cdef list values = []
    cdef nvarray a
    if items and builtins.all(
        isinstance(value, nvarray) and value.ndim == 1 for value in items
    ):
        return stack(items, axis=1)
    for value in items:
        a = _as_array(value) if _is_scalar_input(value) else asarray(value)
        if a._ndim == 1:
            a = _view(a, (a._dims[0], 1), (a._steps[0], 0), a._offset)
        values.append(a)
    return concatenate(values, axis=1)


cdef extern from "_kernels/assembly.h":
    bint nvarray_stack_columns(
        const char *, const char *, char *, Py_ssize_t, Py_ssize_t, Py_ssize_t, int, int
    ) noexcept
    void nvarray_select_columns(
        const char *,
        const char *,
        const unsigned char *,
        char *,
        Py_ssize_t,
        Py_ssize_t,
        Py_ssize_t,
        Py_ssize_t,
        bint,
        int,
    ) noexcept
    bint nvarray_stack_vector_words(
        const char *first,
        const char *second,
        const char *third,
        char *target,
        Py_ssize_t rows,
        Py_ssize_t count,
        Py_ssize_t first_step,
        Py_ssize_t second_step,
        Py_ssize_t third_step,
    ) noexcept


cdef object _stack_vector_columns(object arrays, object axis, nvarray destination=None):
    cdef nvarray a, b, c = None, result
    cdef Py_ssize_t n, count, i, astep, bstep, cstep = 0, width
    cdef char *ap
    cdef char *bp
    cdef char *cp = NULL
    cdef char *out
    if (
        type(arrays) not in (tuple, list)
        or type(axis) is not int
        or axis not in (1, -1)
    ):
        return None
    count = len(arrays)
    if (
        count not in (2, 3)
        or type(arrays[0]) is not nvarray
        or type(arrays[1]) is not nvarray
    ):
        return None
    a, b = arrays[0], arrays[1]
    if a._ndim != 1 or b._shape != a._shape or b._storage.kind != a._storage.kind:
        return None
    if count == 3:
        if type(arrays[2]) is not nvarray:
            return None
        c = arrays[2]
        if c._shape != a._shape or c._storage.kind != a._storage.kind:
            return None
    n = a._dims[0]
    if destination is not None:
        if destination._storage.kind != a._storage.kind:
            return None
        result = destination
    else:
        result = _new_array((n, count), a._storage.kind, False)
    if not n:
        if destination is None:
            _set_stack_order(result, arrays, 1)
        return result
    width = _itemsize(a._storage.kind)
    ap = <char*>a._storage.data + a._offset * width
    bp = <char*>b._storage.data + b._offset * width
    astep, bstep = a._steps[0] * width, b._steps[0] * width
    if count == 3:
        cp = <char*>c._storage.data + c._offset * width
        cstep = c._steps[0] * width
    out = <char*>result._storage.data + result._offset * width
    if width == 8:
        if (
            (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_MSVC_X64)
            and n >= 128
            and nvarray_stack_vector_words(
                ap, bp, cp, out, n, count, astep, bstep, cstep
            )
        ):
            return result
        if count == 2:
            for i in range(n):
                memcpy(out + (i * 2) * 8, ap + i * astep, 8)
                memcpy(out + (i * 2 + 1) * 8, bp + i * bstep, 8)
        else:
            for i in range(n):
                memcpy(out + (i * 3) * 8, ap + i * astep, 8)
                memcpy(out + (i * 3 + 1) * 8, bp + i * bstep, 8)
                memcpy(out + (i * 3 + 2) * 8, cp + i * cstep, 8)
    elif count == 2:
        for i in range(n):
            out[i * 2] = ap[i * astep]
            out[i * 2 + 1] = bp[i * bstep]
    else:
        for i in range(n):
            out[i * 3] = ap[i * astep]
            out[i * 3 + 1] = bp[i * bstep]
            out[i * 3 + 2] = cp[i * cstep]
    return result


cdef bint _stack_regular_last_axis(
    object arrays, nvarray result, bint physical=False
) noexcept:
    cdef nvarray a = arrays[0], b, c
    cdef Py_ssize_t count = len(arrays), n, i, width
    cdef Py_ssize_t astep = 1, bstep = 1, cstep = 1
    cdef char *ap
    cdef char *bp
    cdef char *cp = NULL
    cdef char *out
    if count not in (2, 3) or a._storage.kind != result._storage.kind:
        return False
    b = arrays[1]
    if b._storage.kind != a._storage.kind:
        return False
    if count == 3:
        c = arrays[2]
        if c._storage.kind != a._storage.kind:
            return False
    if not physical:
        if not _regular_prefix_step(a._dims, a._steps, a._ndim, &astep):
            return False
        if not _regular_prefix_step(b._dims, b._steps, b._ndim, &bstep):
            return False
        if count == 3 and not _regular_prefix_step(c._dims, c._steps, c._ndim, &cstep):
            return False
    n = _array_size(a)
    if not n:
        return True
    width = _itemsize(a._storage.kind)
    ap = <char*>a._storage.data + a._offset * width
    bp = <char*>b._storage.data + b._offset * width
    astep *= width
    bstep *= width
    if count == 3:
        cp = <char*>c._storage.data + c._offset * width
        cstep *= width
    out = <char*>result._storage.data + result._offset * width
    if width == 8:
        if (
            (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_MSVC_X64)
            and n >= 128
            and nvarray_stack_vector_words(
                ap, bp, cp, out, n, count, astep, bstep, cstep
            )
        ):
            return True
        if count == 2:
            for i in range(n):
                memcpy(out + (i * 2) * 8, ap + i * astep, 8)
                memcpy(out + (i * 2 + 1) * 8, bp + i * bstep, 8)
        else:
            for i in range(n):
                memcpy(out + (i * 3) * 8, ap + i * astep, 8)
                memcpy(out + (i * 3 + 1) * 8, bp + i * bstep, 8)
                memcpy(out + (i * 3 + 2) * 8, cp + i * cstep, 8)
    elif count == 2:
        for i in range(n):
            out[i * 2] = ap[i * astep] != 0
            out[i * 2 + 1] = bp[i * bstep] != 0
    else:
        for i in range(n):
            out[i * 3] = ap[i * astep] != 0
            out[i * 3 + 1] = bp[i * bstep] != 0
            out[i * 3 + 2] = cp[i * cstep] != 0
    return True


cdef void _copy_stack_strided_item(
    nvarray item, nvarray result, Py_ssize_t axis, Py_ssize_t index
) noexcept:
    cdef Py_ssize_t dims[3], source_steps[3], target_steps[3]
    cdef Py_ssize_t row, middle, col, source_offset, target_offset
    cdef Py_ssize_t width = _itemsize(item._storage.kind)
    cdef char *source = <char*>item._storage.data + item._offset * width
    cdef char *target = <char*>result._storage.data + (
        result._offset + index * result._steps[axis]
    ) * width
    cdef Py_ssize_t d, pos
    for d in range(3):
        dims[d] = 1
        source_steps[d] = 0
        target_steps[d] = 0
    for d in range(item._ndim):
        pos = d if item._ndim == 3 or d == 0 else 2
        dims[pos] = item._dims[d]
        source_steps[pos] = item._steps[d] * width
        target_steps[pos] = result._steps[d if d < axis else d + 1] * width
    if width == 1:
        for row in range(dims[0]):
            for middle in range(dims[1]):
                source_offset = row * source_steps[0] + middle * source_steps[1]
                target_offset = row * target_steps[0] + middle * target_steps[1]
                for col in range(dims[2]):
                    target[target_offset + col * target_steps[2]] = (
                        source[source_offset + col * source_steps[2]] != 0
                    )
    else:
        for row in range(dims[0]):
            for middle in range(dims[1]):
                source_offset = row * source_steps[0] + middle * source_steps[1]
                target_offset = row * target_steps[0] + middle * target_steps[1]
                for col in range(dims[2]):
                    memcpy(
                        target + target_offset + col * target_steps[2],
                        source + source_offset + col * source_steps[2],
                        8,
                    )


cdef object _stack_native_arrays(
    object arrays,
    object axis,
    object out,
    object dtype,
    object casting,
    object order_sources=None,
):
    cdef nvarray a, item, result, output = None, join_item, second_item
    cdef Py_ssize_t ax, i, j, row, inner = 1, outer = 1, count, width, source_offset, dest_offset
    cdef Py_ssize_t first_row, first_column, second_row, second_column, second_offset
    cdef int kind, invalid
    cdef fexcept_t saved
    cdef bint converting_float = False
    cdef tuple shape
    cdef char *target
    cdef char *source
    cdef char *second
    cdef bint contiguous
    if type(arrays) not in (tuple, list) or not arrays or type(axis) is not int:
        return None
    if type(arrays[0]) is not nvarray:
        return None
    a = arrays[0]
    if a._ndim == 4:
        return None
    kind = _dtype_code(dtype) if dtype is not None else a._storage.kind
    if out is not None:
        out = _normalize_out(out)
        if type(out) is not nvarray:
            return None
        kind = (<nvarray>out)._storage.kind
    ax = axis
    if ax < 0:
        ax += a._ndim + 1
    if ax < 0 or ax > a._ndim:
        raise ValueError("axis out of bounds")
    for item_value in arrays:
        if type(item_value) is not nvarray:
            return None
        item = item_value
        if item._shape != a._shape:
            return None
        if dtype is None and out is None and item._storage.kind != kind:
            return None
        if not _can_cast_output(item._storage.kind, kind, casting):
            raise TypeError("input dtype cannot be cast under the casting rule")
        if item._storage.kind != kind and not _is_contiguous(item):
            return None
        converting_float |= item._storage.kind == FLOAT and kind == INT
    count = len(arrays)
    shape = a._shape[:ax] + (count,) + a._shape[ax:]
    if out is not None:
        out = _normalize_out(out)
        if type(out) is not nvarray:
            return None
        output = out
        if (
            output._shape != shape
            or output._storage.kind != kind
            or not _is_contiguous(output)
        ):
            return None
        output._require_writable()
        for item in arrays:
            if _strided_storage_overlaps_output(item, output, _shape_size(shape)):
                return None
        result = output
    else:
        result = _new_array(shape, kind, False)
        if _set_stack_order(
            result, arrays if order_sources is None else order_sources, ax
        ):
            _copy_stack_ordered(arrays, result, ax)
            return result
    if a._ndim == 1 and ax == 1:
        vector_stack = _stack_vector_columns(arrays, axis, result)
        if vector_stack is not None:
            return vector_stack
    elif ax == a._ndim and _stack_regular_last_axis(arrays, result):
        return result
    for i in range(ax):
        outer *= a._dims[i]
    for i in range(ax, a._ndim):
        inner *= a._dims[i]
    if not outer or not inner:
        return result
    width = _itemsize(kind)
    target = <char*>result._storage.data + result._offset * width
    # All inputs and any supplied output have passed the alias and shape checks.
    if (
        count == 2
        and a._ndim in (2, 3)
        and a._dims[0] >= 32
        and a._storage.kind == kind
        and _has_fortran_layout(a)
    ):
        item = arrays[1]
        if item._storage.kind == kind and _has_fortran_layout(item):
            if nvarray_stack_columns(
                <char*
                >a._storage.data + a._offset * width,
                <char*
                >item._storage.data + item._offset * width,
                target,
                a._dims[0],
                a._dims[1] if a._ndim == 3 else 1,
                a._dims[a._ndim - 1],
                ax if a._ndim == 3 or ax < 2 else 3,
                width,
            ):
                return result
    if (
        a._ndim == 2
        and ax == 1
        and inner == 3
        and count == 2
        and kind != BOOL
        and a._storage.kind == kind
    ):
        item = arrays[1]
        if item._storage.kind == kind:
            source = <char*>a._storage.data + a._offset * width
            second = <char*>item._storage.data + item._offset * width
            if _is_contiguous(a) and _is_contiguous(item):
                for row in range(outer):
                    memcpy(
                        target + 6 * row * sizeof(uint64_t),
                        source + 3 * row * sizeof(uint64_t),
                        3 * sizeof(uint64_t),
                    )
                    memcpy(
                        target + (6 * row + 3) * sizeof(uint64_t),
                        second + 3 * row * sizeof(uint64_t),
                        3 * sizeof(uint64_t),
                    )
            else:
                first_row, first_column = a._steps[0] * width, a._steps[1] * width
                second_row, second_column = (
                    item._steps[0] * width,
                    item._steps[1] * width,
                )
                for row in range(outer):
                    source_offset, second_offset = row * first_row, row * second_row
                    dest_offset = 6 * row * width
                    for j in range(3):
                        memcpy(
                            target + dest_offset + j * width,
                            source + source_offset + j * first_column,
                            sizeof(uint64_t),
                        )
                        memcpy(
                            target + dest_offset + (3 + j) * width,
                            second + second_offset + j * second_column,
                            sizeof(uint64_t),
                        )
            return result
    if count == 2 and kind != BOOL and 0 < ax < a._ndim and a._storage.kind == kind:
        item = arrays[1]
        if (
            item._storage.kind == kind
            and a._steps[a._ndim - 1] == 1
            and item._steps[item._ndim - 1] == 1
        ):
            join_item = _view(
                a,
                a._shape[:ax] + (1,) + a._shape[ax:],
                a._strides[:ax] + (0,) + a._strides[ax:],
                a._offset,
            )
            second_item = _view(
                item,
                item._shape[:ax] + (1,) + item._shape[ax:],
                item._strides[:ax] + (0,) + item._strides[ax:],
                item._offset,
            )
            if _copy_regular_join_pair(join_item, second_item, result, ax, False):
                return result
    if converting_float:
        if fegetexceptflag(&saved, FE_INVALID) != 0 or feclearexcept(FE_INVALID) != 0:
            raise RuntimeError("could not save floating-point exception state")
    i = 0
    for item in arrays:
        contiguous = _is_contiguous(item)
        source = <char*>item._storage.data
        if item._storage.kind != kind:
            for row in range(outer):
                _assembly_cast_row(
                    item,
                    result,
                    item._offset + row * inner,
                    result._offset + (row * count + i) * inner,
                    inner,
                    1,
                )
            i += 1
            continue
        if (
            item._ndim == 3
            and ax == 3
            or item._ndim >= 2
            and item._steps[0] in (-1, 1)
            and item._dims[0] > 1
            and (kind == BOOL or (item._ndim == 3 and 0 < ax < 3))
        ):
            _copy_stack_strided_item(item, result, ax, i)
            i += 1
            continue
        if (
            item._ndim >= 2
            and outer * inner >= 128
            and ax != item._ndim
            and not (
                ax == 0
                and kind != BOOL
                and (
                    contiguous
                    or _has_fortran_layout(item)
                    or _is_reversed_contiguous_unary(item)
                )
            )
        ):
            join_item = _view(
                item,
                item._shape[:ax] + (1,) + item._shape[ax:],
                item._strides[:ax] + (0,) + item._strides[ax:],
                item._offset,
            )
            _copy_join_axis_item(join_item, result, ax, i, kind == BOOL)
            i += 1
            continue
        if ax == 0 and kind != BOOL and not contiguous:
            _copy_strided_to_contiguous(item, target + i * inner * width, inner, width)
            i += 1
            continue
        if item._ndim == 2 and ax == 2:
            for row in range(item._dims[0]):
                source_offset = item._offset + row * item._steps[0]
                dest_offset = row * item._dims[1] * count + i
                if kind == BOOL:
                    for j in range(item._dims[1]):
                        target[dest_offset + j * count] = (
                            source[source_offset + j * item._steps[1]] != 0
                        )
                else:
                    for j in range(item._dims[1]):
                        memcpy(
                            target + (dest_offset + j * count) * 8,
                            source + (source_offset + j * item._steps[1]) * 8,
                            8,
                        )
            i += 1
            continue
        for row in range(outer):
            dest_offset = (row * count + i) * inner
            source_offset = (
                item._offset + row * inner
                if contiguous
                else item._linear_offset(row * inner)
            )
            if kind != BOOL and (contiguous or inner == 1):
                memcpy(
                    target + dest_offset * width,
                    source + source_offset * width,
                    inner * width,
                )
            elif ax == item._ndim - 1:
                _copy_normalized_span(
                    source + source_offset * width,
                    target + dest_offset * width,
                    inner,
                    item._steps[ax],
                    width,
                )
            elif kind == BOOL:
                for j in range(inner):
                    target[dest_offset + j] = (
                        source[item._linear_offset(row * inner + j)] != 0
                    )
            else:
                for j in range(inner):
                    memcpy(
                        target + (dest_offset + j) * width,
                        source + item._linear_offset(row * inner + j) * width,
                        width,
                    )
        i += 1
    if converting_float:
        invalid = fetestexcept(FE_INVALID)
        if fesetexceptflag(&saved, FE_INVALID) != 0:
            raise RuntimeError("could not restore floating-point exception state")
        if invalid:
            warnings.warn(
                "invalid value encountered in cast", RuntimeWarning, stacklevel=2
            )
    return result


cdef object _stack_last_three_direct(object arrays, object axis):
    cdef nvarray a, b, result
    if (
        type(axis) is not int
        or axis not in (-1, 2)
        or type(arrays) not in (tuple, list)
        or len(arrays) != 2
        or type(arrays[0]) is not nvarray
        or type(arrays[1]) is not nvarray
    ):
        return None
    a, b = arrays[0], arrays[1]
    if (
        a._ndim != 2
        or b._ndim != 2
        or a._dims[1] != 3
        or b._dims[1] != 3
        or a._dims[0] < 16
        or a._dims[0] != b._dims[0]
        or a._storage.kind == BOOL
        or a._storage.kind != b._storage.kind
        or a._steps[1] != 1
        or b._steps[1] != 1
        or a._steps[0] not in (-3, 3)
        or b._steps[0] not in (-3, 3)
    ):
        return None
    result = _new_array((a._dims[0], 3, 2), a._storage.kind, False)
    nvarray_stack_last_three_native(
        <const uint64_t*
        >a._storage.data + a._offset,
        <const uint64_t*
        >b._storage.data + b._offset,
        <uint64_t*
        >result._storage.data,
        a._dims[0],
        a._steps[0],
        b._steps[0],
    )
    return result


cdef inline size_t _stack_stride_magnitude(Py_ssize_t step) noexcept:
    # Unsigned subtraction also handles the most negative signed stride.
    return <size_t>0 - <size_t>step if step < 0 else <size_t>step


cdef bint _set_stack_order(nvarray result, object arrays, Py_ssize_t axis) except -1:
    # Start in C order. Move a dimension ahead of an earlier one only
    # when every input agrees it has a strictly larger absolute stride.
    # Ignore singleton dimensions, including the inserted axis in each
    # input. They still receive a stride in the allocated result.
    cdef Py_ssize_t order[4]
    cdef Py_ssize_t d, i, j, k, earlier, current, place, step
    cdef nvarray item
    cdef bint changed = False
    if not _array_size(result):
        for i in range(result._ndim):
            result._steps[i] = 0
        result._strides = _layout_tuple(result._steps, result._ndim)
        return True
    if result._ndim <= 2 or _is_contiguous(<nvarray>arrays[0]):
        return False
    order[0] = 0
    for i in range(1, result._ndim):
        order[i] = i
        if i == axis or result._dims[i] == 1:
            continue
        current = i if i < axis else i - 1
        place = i
        for j in range(i - 1, -1, -1):
            d = order[j]
            if d == axis or result._dims[d] == 1:
                continue
            earlier = d if d < axis else d - 1
            for k in range(len(arrays)):
                item = arrays[k]
                if _stack_stride_magnitude(
                    item._steps[earlier]
                ) >= _stack_stride_magnitude(item._steps[current]):
                    break
            else:
                place = j
                continue
            break
        if place != i:
            changed = True
            for j in range(i, place, -1):
                order[j] = order[j - 1]
            order[place] = i
    if changed:
        step = 1
        for i in range(result._ndim - 1, -1, -1):
            d = order[i]
            result._steps[d] = step
            step *= result._dims[d]
        result._strides = _layout_tuple(result._steps, result._ndim)
    return changed


@cython.cdivision(True)
cdef void _copy_stack_ordered(object arrays, nvarray result, Py_ssize_t axis) noexcept:
    cdef nvarray first = arrays[0], item
    cdef Py_ssize_t size = _array_size(first), count = len(arrays), i, j, d, pos
    cdef Py_ssize_t width = _itemsize(result._storage.kind)
    cdef Py_ssize_t spacing = result._steps[axis]
    cdef Py_ssize_t scale = count if spacing == 1 else 1
    cdef unsigned char *source
    cdef unsigned char *target
    cdef bint dense = spacing == size or (spacing == 1 and count in (2, 3))
    if not size:
        return
    # Compare the physical order of each input with its slice of the
    # new destination. Reversed, broadcast and gapped inputs still use
    # their own signed strides.
    if dense:
        for i in range(count):
            item = arrays[i]
            for d in range(item._ndim):
                pos = d if d < axis else d + 1
                if item._dims[d] > 1 and item._steps[d] != result._steps[pos] // scale:
                    dense = False
                    break
            if not dense:
                break
    if dense and spacing == size:
        target = <unsigned char*>result._storage.data
        for i in range(count):
            item = arrays[i]
            source = <unsigned char*>item._storage.data + item._offset * width
            if width == 1:
                j = nvarray_normalize_bool_prefix(source, target, size, 1)
                for j in range(j, size):
                    target[j] = source[j] != 0
            else:
                memcpy(target, source, size * width)
            target += size * width
        return
    if dense and _stack_regular_last_axis(arrays, result, True):
        return
    for i in range(count):
        _copy_stack_strided_item(<nvarray>arrays[i], result, axis, i)


def stack(arrays, axis=0, out=None, *, dtype=None, casting="same_kind"):
    """Join matching-shape arrays along a new axis.

    Newly allocated results follow the input stride order where all
    inputs agree. A supplied `out` determines the layout and must have
    the exact result shape. `dtype` selects the result type and cannot
    be combined with `out`. `casting` controls input conversions.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    if dtype is not None and out is not None:
        raise TypeError("dtype and out cannot both be supplied")
    if dtype is None and out is None and casting == "same_kind":
        if not NVARRAY_COMMON_KERNELS:
            packed_stack = _stack_last_three_direct(arrays, axis)
            if packed_stack is not None:
                return packed_stack
        vector_stack = _stack_vector_columns(arrays, axis)
        if vector_stack is not None:
            return vector_stack
    direct_stack = _stack_native_arrays(arrays, axis, out, dtype, casting)
    if direct_stack is not None:
        return direct_stack
    if dtype is not None or out is not None or casting != "same_kind":
        if dtype is not None and out is not None:
            raise TypeError("dtype and out cannot both be supplied")
        option_values = list(arrays)
        result_kind = (
            _dtype_code(dtype)
            if dtype is not None
            else (
                (<nvarray>_require_output(out, False))._storage.kind
                if out is not None
                else _dtype_code(result_type(*option_values))
            )
        )
        converted_values = []
        order_sources = []
        for option_value in option_values:
            converted = _as_array(option_value)
            order_sources.append(converted)
            if not _can_cast_output(
                (<nvarray>converted)._storage.kind, result_kind, casting
            ):
                raise TypeError("input dtype cannot be cast under the casting rule")
            converted_values.append(
                converted.astype(_dtype_object(result_kind), copy=False)
            )
        if out is None and converted_values:
            direct_stack = _stack_native_arrays(
                converted_values,
                operator.index(axis),
                None,
                None,
                casting,
                order_sources,
            )
            if direct_stack is not None:
                return direct_stack
        result_value = stack(converted_values, axis=axis)
        return (
            result_value
            if out is None
            else _store_result(result_value, out, casting, False)
        )
    cdef nvarray a, item, result
    cdef object value
    cdef tuple shape, key
    cdef Py_ssize_t i, ax, outer, inner, row, offset, width, j, size
    cdef int kind
    cdef object fast_result = _stack_vector_columns(arrays, axis)
    if fast_result is not None:
        return fast_result
    if (type(arrays) is tuple or type(arrays) is list) and len(arrays):
        if type(arrays[0]) is nvarray:
            a = arrays[0]
            if a._ndim < 4 and _is_contiguous(a):
                kind = a._storage.kind
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (
                        item._shape != a._shape
                        or item._storage.kind != kind
                        or not _is_contiguous(item)
                    ):
                        break
                else:
                    ax = operator.index(axis)
                    if ax < 0:
                        ax += a._ndim + 1
                    if ax < 0 or ax > a._ndim:
                        raise ValueError("axis out of bounds")
                    shape = a._shape[:ax] + (len(arrays),) + a._shape[ax:]
                    result = _new_array(shape, kind, False)
                    size = _array_size(result)
                    if not size:
                        _set_stack_order(result, arrays, ax)
                    if size:
                        outer = 1
                        inner = 1
                        for j in range(ax):
                            outer *= a._dims[j]
                        for j in range(ax, a._ndim):
                            inner *= a._dims[j]
                        width = _itemsize(kind)
                        offset = 0
                        for row in range(outer):
                            for value in arrays:
                                item = value
                                memcpy(
                                    <char*
                                    >result._storage.data + offset * width,
                                    <char*
                                    >item._storage.data
                                    + (item._offset + row * inner) * width,
                                    inner * width,
                                )
                                offset += inner
                    return result
    if (
        (type(arrays) is tuple or type(arrays) is list)
        and len(arrays)
        and type(arrays[0]) is nvarray
        and type(axis) is int
    ):
        a = arrays[0]
        if a._ndim < 4 and axis in (0, -a._ndim - 1):
            kind = a._storage.kind
            for value in arrays:
                if type(value) is not nvarray:
                    break
                item = value
                if item._shape != a._shape or item._storage.kind != kind:
                    break
            else:
                shape = (len(arrays),) + a._shape
                result = _new_array(shape, kind, False)
                if _set_stack_order(result, arrays, 0):
                    _copy_stack_ordered(arrays, result, 0)
                    return result
                size = _array_size(a)
                if size:
                    width = _itemsize(kind)
                    offset = 0
                    for value in arrays:
                        item = value
                        _copy_strided_to_contiguous(
                            item, <char*>result._storage.data + offset * width,
                            size,
                            width,
                        )
                        offset += size
                return result
    cdef list items = list(arrays)
    cdef list values = [_as_array(value) for value in items]
    if not values:
        raise ValueError("need at least one array to stack")
    a = values[0]
    scalar_items = builtins.all(_is_scalar_input(value) for value in items)
    if builtins.any(_is_scalar_input(value) != scalar_items for value in items):
        raise ValueError("all arrays must have the same shape")
    if not scalar_items and builtins.any(
        (<nvarray>value)._shape != a._shape for value in values
    ):
        raise ValueError("all arrays must have the same shape")
    shape = () if scalar_items else a._shape
    ax = operator.index(axis)
    if ax < 0:
        ax += len(shape) + 1
    if ax < 0 or ax > len(shape):
        raise ValueError("axis out of bounds")
    shape = shape[:ax] + (len(values),) + shape[ax:]
    result = _new_array(_shape_tuple(shape), _dtype_code(result_type(*values)))
    _set_stack_order(result, values, ax)
    for i in range(len(values)):
        key = (slice(None),) * ax + (i,)
        result[key] = items[i] if scalar_items else values[i]
    return result


def hstack(arrays):
    """Stack arrays horizontally.

    Stack arrays horizontally along their first or second axis."""
    cdef nvarray a, item, result
    cdef Py_ssize_t axis, offset = 0, end, size = 0, width, j
    cdef int kind
    cdef object value
    cdef tuple shape, key
    if (type(arrays) is tuple or type(arrays) is list) and len(arrays):
        if type(arrays[0]) is nvarray:
            a = arrays[0]
            kind = a._storage.kind
            if a._ndim == 1:
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (
                        item._ndim != 1
                        or item._storage.kind != kind
                        or item._dims[0] > PY_SSIZE_T_MAX - size
                    ):
                        break
                    size += item._dims[0]
                else:
                    result = _new_array((size,), kind, False)
                    width = _itemsize(kind)
                    for value in arrays:
                        item = value
                        end = item._dims[0]
                        if end:
                            _copy_strided_bytes(
                                <char*
                                >item._storage.data + item._offset * width,
                                <char*
                                >result._storage.data + offset * width,
                                end,
                                item._steps[0],
                                width,
                            )
                        offset += end
                    return result
            else:
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (
                        item._ndim != a._ndim
                        or item._storage.kind != kind
                        or item._dims[0] != a._dims[0]
                        or item._dims[1] > PY_SSIZE_T_MAX - size
                    ):
                        break
                    for j in range(2, a._ndim):
                        if item._dims[j] != a._dims[j]:
                            break
                    else:
                        size += item._dims[1]
                        continue
                    break
                else:
                    shape = (a._dims[0], size) + a._shape[2:]
                    if a._ndim == 2 and kind != BOOL:
                        return _concatenate_2d(arrays, shape, kind, 1)
                    result = _new_array(shape, kind, False)
                    if len(arrays) == 2 and _copy_regular_join_pair(
                        a, <nvarray>arrays[1], result, 1, False
                    ):
                        return result
                    for value in arrays:
                        item = value
                        _copy_join_axis_item(item, result, 1, offset, False)
                        offset += item._dims[1]
                    return result
    cdef list items = list(arrays)
    cdef list values = [_as_array(value) for value in items]
    offset = 0
    if not values:
        raise ValueError("need at least one array to concatenate")
    if builtins.any(_is_scalar_input(value) for value in items):
        raise ValueError("scalar arrays cannot be concatenated")
    a = values[0]
    axis = 0 if a.ndim == 1 else 1
    size = 0
    for item in values:
        if item.ndim != a.ndim or builtins.any(
            item._shape[i] != a._shape[i] for i in range(a.ndim) if i != axis
        ):
            raise ValueError("array shapes do not match for concatenation")
        if item._dims[axis] > PY_SSIZE_T_MAX - size:
            raise OverflowError("array is too large")
        size += item._dims[axis]
    shape = a._shape[:axis] + (size,) + a._shape[axis + 1 :]
    result = _new_array(shape, _dtype_code(result_type(*values)))
    for item in values:
        end = offset + item._dims[axis]
        key = (slice(None),) * axis + (slice(offset, end),)
        result[key] = item
        offset = end
    return result


cdef object _cross_float_vectors(nvarray a, nvarray b):
    cdef double ax = (<double*>a._storage.data)[a._offset]
    cdef double ay = (<double*>a._storage.data)[a._offset + a._steps[0]]
    cdef double bx = (<double*>b._storage.data)[b._offset]
    cdef double by = (<double*>b._storage.data)[b._offset + b._steps[0]]
    cdef double az, bz
    cdef volatile double first, second
    cdef nvarray result
    cdef double *out
    if not (
        _small_float_safe(ax)
        and _small_float_safe(ay)
        and _small_float_safe(bx)
        and _small_float_safe(by)
    ):
        return None
    if a._dims[0] == 2:
        first = ax * by
        second = ay * bx
        return first - second
    az = (<double*>a._storage.data)[a._offset + 2 * a._steps[0]]
    bz = (<double*>b._storage.data)[b._offset + 2 * b._steps[0]]
    if not (_small_float_safe(az) and _small_float_safe(bz)):
        return None
    result = _new_array((3,), FLOAT, False)
    out = <double*>result._storage.data
    first, second = ay * bz, az * by
    out[0] = first - second
    first, second = az * bx, ax * bz
    out[1] = first - second
    first, second = ax * by, ay * bx
    out[2] = first - second
    return result


cdef object _cross_contiguous_float(nvarray a, nvarray b):
    cdef Py_ssize_t i, size = _array_size(a)
    cdef double *ap = NULL
    cdef double *bp = NULL
    cdef double limit = 1e150
    cdef uint64_t bad = 0, limit_bits = _float_magnitude_bits(limit)
    cdef nvarray result
    if size:
        ap = <double*>a._storage.data + a._offset
        bp = <double*>b._storage.data + b._offset
        for i in range(size):
            bad |= (_float_magnitude_bits(ap[i]) > limit_bits) | (
                _float_magnitude_bits(bp[i]) > limit_bits
            )
        if bad:
            return None
    result = _new_array(a._shape, FLOAT, False)
    if size:
        nvarray_cross_float(ap, bp, <double*>result._storage.data, size // 3)
    return result


def cross(left, right):
    """Compute vector cross products.

    Compute cross products of two- or three-component vectors."""
    cdef nvarray a = _as_array(left)
    cdef nvarray b = _as_array(right)
    cdef object fast
    if a._dims[a._ndim - 1] not in (2, 3) or b._dims[b._ndim - 1] not in (2, 3):
        raise ValueError("cross product requires vectors of length 2 or 3")
    # Keep the generic path's per-operation warnings for large or non-finite inputs.
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._ndim == 1
        and b._ndim == 1
        and a._dims[0] == b._dims[0]
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        fast = _cross_float_vectors(a, b)
        if fast is not None:
            return fast
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._ndim > 1
        and a._dims[a._ndim - 1] == 3
        and a._shape == b._shape
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        fast = _cross_contiguous_float(a, b)
        if fast is not None:
            return fast
    ax, ay = a[..., 0], a[..., 1]
    bx, by = b[..., 0], b[..., 1]
    az = a[..., 2] if a._dims[a._ndim - 1] == 3 else 0
    bz = b[..., 2] if b._dims[b._ndim - 1] == 3 else 0
    if a._dims[a._ndim - 1] == 2 and b._dims[b._ndim - 1] == 2:
        return _binary(_binary(ax, by, 2), _binary(ay, bx, 2), 1)
    return stack(
        (
            _binary(_binary(ay, bz, 2), _binary(az, by, 2), 1),
            _binary(_binary(az, bx, 2), _binary(ax, bz, 2), 1),
            _binary(_binary(ax, by, 2), _binary(ay, bx, 2), 1),
        ),
        axis=-1,
    )

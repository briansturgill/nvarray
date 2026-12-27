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


cdef list _join_items(object arrays, bint *numbers):
    # The arrays to join, and whether they are plain numbers instead.
    cdef list items = list(arrays)
    cdef Py_ssize_t i, count = 0
    for i in range(len(items)):
        if type(items[i]) is not nvarray:
            count += _is_scalar_input(items[i])
            items[i] = _as_array(items[i])
    if count and count != len(items):
        raise ValueError("cannot join numbers with arrays")
    numbers[0] = count > 0
    return items


cdef int _join_kind(list items, object out, object dtype, object casting) except -1:
    cdef nvarray item
    cdef int kind = BOOL
    if dtype is not None:
        kind = _dtype_code(dtype)
    elif out is not None:
        kind = (<nvarray>out)._storage.kind
    else:
        for item in items:
            if item._storage.kind == FLOAT:
                kind = FLOAT
            elif item._storage.kind == INT and kind == BOOL:
                kind = INT
    for item in items:
        if not _can_cast_output(item._storage.kind, kind, casting):
            raise TypeError("input dtype cannot be cast under the casting rule")
    return kind


cdef nvarray _join(
    list items, tuple shape, int kind, Py_ssize_t axis, bint new_axis, nvarray output
):
    # Write each array to its own part of the result.
    cdef nvarray item, result = output
    cdef _BasicIndex part
    cdef Py_ssize_t d, place
    cdef bint lost = False
    if output is not None:
        if output._shape != shape:
            raise ValueError("out must have the exact result shape")
        for item in items:
            if _strided_storage_overlaps_output(item, output, _array_size(output)):
                result = None
                break
    if result is None:
        result = _new_array(shape, kind, False)
        if new_axis and output is None:
            _set_stack_order(result, items, axis)
    part.ndim = result._ndim - new_axis
    part.offset = result._offset
    for d in range(part.ndim):
        place = d + 1 if new_axis and d >= axis else d
        part.dims[d] = result._dims[place]
        part.steps[d] = result._steps[place]
    for item in items:
        if new_axis:
            lost |= _move_layout(result, &part, item)
            part.offset += result._steps[axis]
        else:
            part.dims[axis] = item._dims[axis]
            lost |= _move_layout(result, &part, item)
            part.offset += item._dims[axis] * result._steps[axis]
    if output is not None:
        _copy_output(result, output)
        result = output
    if lost:
        warnings.warn("invalid value encountered in cast", RuntimeWarning, stacklevel=2)
    return result


cdef nvarray _join_output(object out, object dtype, object casting):
    if casting != "same_kind":
        _validate_casting(casting)
    if dtype is not None and out is not None:
        raise TypeError("dtype and out cannot both be supplied")
    out = _normalize_out(out)
    return None if out is None else _require_output(out, False)


cdef nvarray _concatenate(
    list items,
    bint numbers,
    object axis,
    nvarray output=None,
    object dtype=None,
    object casting="same_kind",
):
    cdef nvarray first, item
    cdef Py_ssize_t d, ax = 0, total = 0
    if not items:
        raise ValueError("need at least one array to concatenate")
    if numbers:
        raise ValueError("scalar arrays cannot be concatenated")
    if axis is None:
        items = [value.ravel() for value in items]
    else:
        ax = axis
    first = items[0]
    if ax < 0:
        ax += first._ndim
    if ax < 0 or ax >= first._ndim:
        raise ValueError("axis out of bounds")
    for item in items:
        if item._ndim != first._ndim:
            raise ValueError("array shapes do not match for concatenation")
        for d in range(first._ndim):
            if d != ax and item._dims[d] != first._dims[d]:
                raise ValueError("array shapes do not match for concatenation")
        if item._dims[ax] > PY_SSIZE_T_MAX - total:
            raise OverflowError("array is too large")
        total += item._dims[ax]
    return _join(
        items,
        (
            (total,)
            if first._ndim == 1
            else first._shape[:ax] + (total,) + first._shape[ax + 1 :]
        ),
        _join_kind(items, output, dtype, casting),
        ax,
        False,
        output,
    )


def concatenate(arrays, axis=0, out=None, *, dtype=None, casting="same_kind"):
    """Join arrays along an existing axis.

    `out` must have the exact result shape. `dtype` selects the result type;
    it cannot be combined with out. `casting` controls input conversions.
    """
    cdef nvarray output = _join_output(out, dtype, casting)
    cdef bint numbers
    cdef list items = _join_items(arrays, &numbers)
    return _concatenate(items, numbers, axis, output, dtype, casting)


def stack(arrays, axis=0, out=None, *, dtype=None, casting="same_kind"):
    """Join matching-shape arrays along a new axis.

    Newly allocated results follow the input stride order where all
    inputs agree. A supplied `out` determines the layout and must have
    the exact result shape. `dtype` selects the result type and cannot
    be combined with `out`. `casting` controls input conversions.
    """
    cdef nvarray first, item, output = _join_output(out, dtype, casting)
    cdef bint numbers
    cdef list items = _join_items(arrays, &numbers)
    cdef Py_ssize_t ax = operator.index(axis), ndim
    cdef tuple shape
    cdef int kind
    if not items:
        raise ValueError("need at least one array to stack")
    first = items[0]
    for item in items:
        if item is not first and item._shape != first._shape:
            raise ValueError("all arrays must have the same shape")
    ndim = 0 if numbers else first._ndim
    if ax < 0:
        ax += ndim + 1
    if ax < 0 or ax > ndim:
        raise ValueError("axis out of bounds")
    kind = _join_kind(items, output, dtype, casting)
    if numbers:
        # Each number is an array of one element, so these only need to be joined.
        return _join(items, (len(items),), kind, 0, False, output)
    shape = _shape_tuple(first._shape[:ax] + (len(items),) + first._shape[ax:])
    return _join(items, shape, kind, ax, True, output)


def hstack(arrays):
    """Stack arrays horizontally.

    Stack arrays horizontally along their first or second axis."""
    cdef bint numbers
    cdef list items = _join_items(arrays, &numbers)
    return _concatenate(
        items, numbers, 1 if items and (<nvarray>items[0])._ndim > 1 else 0
    )


def vstack(arrays):
    """Stack arrays vertically.

    Stack arrays vertically after promoting one-dimensional inputs."""
    cdef list items = list(arrays)
    if items and builtins.all(
        isinstance(value, nvarray) and value.ndim == 1 for value in items
    ):
        return stack(items)
    return concatenate([atleast_2d(value) for value in items])


def column_stack(arrays):
    """Stack vectors as columns.

    Stack one-dimensional inputs as columns alongside two-dimensional inputs."""
    cdef list items = list(arrays), values = []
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


def cross(left, right):
    """Compute vector cross products.

    Compute cross products of two- or three-component vectors."""
    cdef nvarray a = _as_array(left), b = _as_array(right), target = None
    cdef nvarray_side first, second
    cdef Py_ssize_t left_dims[4]
    cdef Py_ssize_t right_dims[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t x = a._ndim - 1, y = b._ndim - 1, count
    cdef int kind = _product_kind(a, b), status
    cdef _HeldNumber held
    if a._dims[x] not in (2, 3) or b._dims[y] not in (2, 3):
        raise ValueError("cross product requires vectors of length 2 or 3")
    if kind == BOOL:
        raise TypeError("Boolean subtraction is not supported")
    count = _line_up(
        &first,
        left_dims,
        _side_without(a, x, &first, left_dims),
        &second,
        right_dims,
        _side_without(b, y, &second, right_dims),
        dims,
    )
    dimensions = _layout_tuple(dims, count)
    if a._dims[x] == 3 or b._dims[y] == 3:
        dimensions += (3,)
    if dimensions:
        target = _new_array(dimensions, kind, False)
    status = nvarray_cross(
        &first,
        a._dims[x],
        a._steps[x],
        &second,
        b._dims[y],
        b._steps[y],
        dims, <int>count,
        kind,
        _fold_data(target, &held),
    )
    if status & nvarray_overflow:
        _warn_calculation(nvarray_overflow, "multiply")
    if status & nvarray_invalid:
        # With no overflow it was an input that made the first step fail.
        _warn_calculation(
            nvarray_invalid, "subtract" if status & nvarray_overflow else "multiply"
        )
    return _held_value(&held, kind) if target is None else target

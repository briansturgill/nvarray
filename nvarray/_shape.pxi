def reshape(a, shape, *, copy=None):
    """Return an array with a new shape in C order.

    `copy` is True (force), False (require sharing), or None (if needed).
    Reshape in C order; see `nvarray.arrays.nvarray.reshape` for sharing rules."""
    _refuse_foreign(a)
    source = asarray(a, copy=False) if copy is False else _as_array(a)
    return source.reshape(shape, copy=copy)


def broadcast_shapes(*shapes):
    """Find the common broadcast shape.

    Return the common broadcast shape, limited to four dimensions."""
    cdef tuple result = (), current
    cdef object dimensions, dim
    cdef bint native, negative
    for dimensions in shapes:
        if type(dimensions) is tuple:
            native = True
            negative = False
            for dim in dimensions:
                if type(dim) is not int:
                    native = False
                    break
                negative = negative or dim < 0
            if native:
                if len(dimensions) > 4:
                    raise ValueError("arrays support at most four dimensions")
                if negative:
                    raise ValueError("negative dimensions are not allowed")
                result = _broadcast_shape(result, dimensions)
                continue
        if not isinstance(dimensions, (tuple, list)):
            dimensions = (dimensions,)
        current = tuple(_whole(dim) for dim in dimensions)
        if len(current) > 4:
            raise ValueError("arrays support at most four dimensions")
        if builtins.any(dim < 0 for dim in current):
            raise ValueError("negative dimensions are not allowed")
        result = _broadcast_shape(result, current)
    return result


cdef nvarray _broadcast_view(nvarray a, tuple dimensions):
    cdef _Storage shared
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t i, source_axis
    for i in range(len(dimensions)):
        source_axis = i - (len(dimensions) - a._ndim)
        strides[i] = (
            a._steps[source_axis]
            if source_axis >= 0 and a._dims[source_axis] != 1
            else 0
        )
    shared = _readonly_array_storage(a)
    return _external_view(
        shared, dimensions, _layout_tuple(strides, len(dimensions)), 0
    )


def broadcast_to(array, shape):
    """Return a read-only broadcast view of `array`."""
    cdef nvarray a = _as_array(array)
    cdef tuple dimensions = broadcast_shapes(shape)
    if not dimensions:
        raise ValueError("zero-dimensional arrays are not supported")
    if _broadcast_shape(a._shape, dimensions) != dimensions:
        raise ValueError("input cannot be broadcast to the requested shape")
    return _broadcast_view(a, dimensions)


def broadcast_arrays(*values):
    """Broadcast inputs to a common shape.

    Return read-only views broadcast to a common shape."""
    cdef list arrays = [_as_array(value) for value in values]
    cdef nvarray a
    cdef _Storage shared
    cdef tuple dimensions = ()
    cdef tuple strides
    cdef bint identical = True
    if len(arrays) > 1:
        a = arrays[0]
        for value in arrays[1:]:
            if value is not a:
                identical = False
                break
        if identical and a._ndim == 1:
            strides = (0 if a._dims[0] == 1 else a._steps[0],)
            shared = _readonly_array_storage(a)
            return [_external_view(shared, a._shape, strides, 0) for value in arrays]
    for a in arrays:
        dimensions = _broadcast_shape(dimensions, a._shape)
    return [_broadcast_view(a, dimensions) for a in arrays]


def meshgrid(*values, indexing="xy", sparse=False, copy=True):
    """Create coordinate grids from input vectors.

    Create coordinate grids using `xy` or `ij` indexing.

    With `sparse=True` each grid has singleton dimensions where possible.
    Non-sparse `copy=False` results are read-only broadcast views.
    """
    cdef list arrays, result
    cdef tuple dimensions, view_shape
    cdef Py_ssize_t lengths[4]
    cdef bint swap_axes
    cdef nvarray a, b, independent
    cdef object view
    cdef Py_ssize_t i, axis, width, n = len(values)
    if indexing not in ("xy", "ij"):
        raise ValueError("indexing must be 'xy' or 'ij'")
    if n > 4:
        raise ValueError("arrays support at most four dimensions")
    if not n:
        return []
    if (
        n == 2
        and sparse is True
        and copy is False
        and type(indexing) is str
        and type(values[0]) is nvarray
        and type(values[1]) is nvarray
    ):
        a = values[0]
        b = values[1]
        if a._ndim == b._ndim == 1 and _is_contiguous(a) and _is_contiguous(b):
            if indexing == "xy":
                return [
                    _view(a, (1, a._shape[0]), (a._shape[0], 1), a._offset),
                    _view(b, (b._shape[0], 1), (1, 1), b._offset),
                ]
            return [
                _view(a, (a._shape[0], 1), (1, 1), a._offset),
                _view(b, (1, b._shape[0]), (b._shape[0], 1), b._offset),
            ]
    result = []
    arrays = []
    for value in values:
        a = _as_array(value)
        arrays.append(
            a
            if type(a) is nvarray and a._ndim == 1 and _is_contiguous(a)
            else a.ravel()
        )
    swap_axes = indexing == "xy" and n > 1
    for i, a in enumerate(arrays):
        axis = 1 - i if swap_axes and i < 2 else i
        lengths[axis] = _array_size(a)
    dimensions = _layout_tuple(lengths, n)
    for i, a in enumerate(arrays):
        axis = 1 - i if swap_axes and i < 2 else i
        view_shape = (1,) * axis + (lengths[axis],) + (1,) * (n - axis - 1)
        if sparse and type(a) is nvarray:
            if copy:
                independent = _new_array(view_shape, a._storage.kind, False)
                width = _itemsize(a._storage.kind)
                if a._dims[0]:
                    memcpy(
                        independent._storage.data,
                        <char*
                        >a._storage.data + a._offset * width,
                        a._dims[0] * width,
                    )
                result.append(independent)
            else:
                result.append(
                    _view(
                        a,
                        view_shape,
                        _contiguous_strides(view_shape),
                        a._offset,
                    )
                )
            continue
        view = a.reshape(view_shape)
        if not sparse:
            view = broadcast_to(view, dimensions)
        result.append(view.copy() if copy else view)
    return result


ctypedef fused _grid_type:
    double
    int64_t
    unsigned char


cdef inline void _repeat_written_prefix(
    char *target, Py_ssize_t copied, Py_ssize_t length
) noexcept:
    cdef Py_ssize_t chunk
    while copied < length:
        chunk = min(copied, length - copied)
        memcpy(target + copied, target, chunk)
        copied += chunk


cdef void _fill_index_grid(
    _grid_type *target, Py_ssize_t length, Py_ssize_t dim, Py_ssize_t stride
) noexcept:
    cdef Py_ssize_t block, coordinate, i, period, blocks
    cdef _grid_type *first = target
    cdef _grid_type value
    if not length:
        return
    period = dim * stride
    blocks = 1 if length >= 128 and period < length else length // period
    for block in range(blocks):
        for coordinate in range(dim):
            if _grid_type is double or _grid_type is int64_t:
                value = <_grid_type>coordinate
            else:
                value = coordinate != 0
            i = 0
            while i + 2 <= stride:
                target[0] = value
                target[1] = value
                target += 2
                i += 2
            if i < stride:
                target[0] = value
                target += 1

    if blocks == 1 and period < length:
        _repeat_written_prefix(
            <char*>first, period * sizeof(_grid_type), length * sizeof(_grid_type)
        )


def indices(dimensions, *, dtype=int, sparse=False):
    """Return coordinate grids for the given dimensions.

    Sparse output is a tuple; dense output is stacked and must fit within
    the four-dimensional array limit. The dtype defaults to int.
    """
    cdef tuple shape = _shape_tuple(dimensions)
    cdef list coordinates
    cdef nvarray result
    cdef Py_ssize_t axis, ndim = len(shape), length, stride = 1, dim
    cdef int kind
    if not shape:
        raise ValueError("zero-dimensional arrays are not supported")
    if len(shape) > 4 or (not sparse and len(shape) >= 4):
        raise ValueError("arrays support at most four dimensions")
    if not sparse:
        kind = _dtype_code(dtype)
        result = _new_array((ndim,) + shape, kind, False)
        length = _shape_size(shape)
        if not length:
            return result
        for axis in range(ndim - 1, -1, -1):
            dim = shape[axis]
            if kind == FLOAT:
                _fill_index_grid(
                    <double*>result._storage.data + axis * length, length, dim, stride
                )
            elif kind == INT:
                _fill_index_grid(
                    <int64_t*>result._storage.data + axis * length, length, dim, stride
                )
            else:
                _fill_index_grid(
                    <unsigned char*>result._storage.data + axis * length,
                    length,
                    dim,
                    stride,
                )
            stride *= dim
        return result
    coordinates = meshgrid(
        *(arange(dim, dtype=dtype) for dim in shape),
        indexing="ij",
        sparse=sparse,
        copy=True,
    )
    return tuple(coordinates) if sparse else stack(coordinates)


cdef Py_ssize_t _axis_index(object axis, Py_ssize_t ndim) except -1:
    cdef Py_ssize_t normalized
    if type(axis) is not int:
        axis = _whole(axis)
    if axis < -ndim or axis >= ndim:
        raise ValueError("axis out of bounds")
    normalized = axis
    return normalized + ndim if normalized < 0 else normalized


cdef tuple _axes_tuple(object axes, Py_ssize_t ndim):
    cdef Py_ssize_t normalized_axis
    cdef object axis
    cdef Py_ssize_t normalized[4]
    cdef Py_ssize_t count = 0
    cdef unsigned int seen = 0
    if type(axes) is int:
        if axes < -ndim or axes >= ndim:
            raise ValueError("axis out of bounds")
        normalized_axis = axes
        if normalized_axis < 0:
            normalized_axis += ndim
        return (normalized_axis,)
    axes = axes if isinstance(axes, (tuple, list)) else (axes,)
    for axis in axes:
        if type(axis) is not int:
            axis = _whole(axis)
        if axis < -ndim or axis >= ndim:
            raise ValueError("axis out of bounds")
        normalized_axis = axis
        if normalized_axis < 0:
            normalized_axis += ndim
        if seen & (1 << normalized_axis):
            raise ValueError("repeated axis")
        seen |= 1 << normalized_axis
        normalized[count] = normalized_axis
        count += 1
    return _layout_tuple(normalized, count)


cdef inline nvarray _transpose_2d_view(nvarray source, bint swap_axes):
    if not swap_axes:
        return _view(source, source._shape, source._strides, source._offset)
    return _view(
        source,
        (source._shape[1], source._shape[0]),
        (source._strides[1], source._strides[0]),
        source._offset,
    )


def transpose(a, axes=None):
    """Return a view with reordered axes.

    Return a shared view with reordered axes, reversed by default."""
    cdef nvarray source = _as_array(a)
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t i, axis_index
    if axes is None:
        return source.T
    if source._ndim == 1:
        axis = axes[0] if type(axes) in (tuple, list) and len(axes) == 1 else axes
        if type(axis) is int and axis in (0, -1):
            return _view_1d_same(source)
    if source._ndim == 2 and type(axes) is tuple and len(axes) == 2:
        first_axis, second_axis = axes
        if type(first_axis) is int and type(second_axis) is int:
            if first_axis in (0, -2) and second_axis in (1, -1):
                return _transpose_2d_view(source, False)
            if first_axis in (1, -1) and second_axis in (0, -2):
                return _transpose_2d_view(source, True)
    axes = _axes_tuple(axes, source._ndim)
    if len(axes) != source._ndim:
        raise ValueError("axes do not match array dimensions")
    if source._ndim == 1:
        return _view_1d_same(source)
    if source._ndim == 2:
        return _transpose_2d_view(source, axes[0] != 0)
    for i, axis_index in enumerate(axes):
        dimensions[i] = source._dims[axis_index]
        strides[i] = source._steps[axis_index]
    return _view(
        source,
        _layout_tuple(dimensions, source._ndim),
        _layout_tuple(strides, source._ndim),
        source._offset,
    )


def moveaxis(a, source, destination):
    """Move specified axes to new positions.

    Move axes to new positions and return a shared view."""
    cdef nvarray given = _as_array(a)
    cdef tuple sources = _axes_tuple(source, given._ndim)
    cdef tuple destinations = _axes_tuple(destination, given._ndim)
    cdef Py_ssize_t order[4]
    cdef Py_ssize_t axis, remaining = 0
    if len(sources) != len(destinations):
        raise ValueError("source and destination must have the same number of axes")
    for axis in range(given._ndim):
        order[axis] = -1
    for destination_axis, source_axis in zip(destinations, sources):
        order[destination_axis] = source_axis
    for axis in range(given._ndim):
        if order[axis] == -1:
            while remaining in sources:
                remaining += 1
            order[axis] = remaining
            remaining += 1
    return transpose(given, _layout_tuple(order, given._ndim))


def rollaxis(a, *, axis, start=0):
    """Move one axis backward to a specified position.

    Roll an axis backward to `start`, returning a shared view."""
    cdef nvarray source = _as_array(a)
    cdef Py_ssize_t ax, beginning
    if (
        source._ndim == 1
        and type(axis) is int
        and axis in (0, -1)
        and type(start) is int
        and start in (-1, 0, 1)
    ):
        return _view(source, source._shape, source._strides, source._offset)
    if (
        source._ndim == 2
        and type(axis) is int
        and type(start) is int
        and -2 <= axis < 2
        and -2 <= start <= 2
    ):
        ax = axis + 2 if axis < 0 else axis
        beginning = start + 2 if start < 0 else start
        if ax < beginning:
            beginning -= 1
        if ax == beginning:
            return _view(source, source._shape, source._strides, source._offset)
        return source.T
    ax = _axes_tuple(axis, source._ndim)[0]
    beginning = _whole(start)
    if beginning < 0:
        beginning += source._ndim
    if beginning < 0 or beginning > source._ndim:
        raise ValueError("start out of bounds")
    if ax < beginning:
        beginning -= 1
    if ax == beginning:
        return _view(source, source._shape, source._strides, source._offset)
    return moveaxis(source, ax, beginning)


def expand_dims(a, *, axis):
    """Insert singleton axes and return a shared view."""
    cdef nvarray source = _as_array(a)
    cdef tuple axes = axis if isinstance(axis, tuple) else (axis,)
    cdef Py_ssize_t ndim = source._ndim + len(axes)
    cdef Py_ssize_t shape[4]
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t position, source_axis = 0
    if ndim > 4:
        raise ValueError("arrays support at most four dimensions")
    axes = _axes_tuple(axes, ndim)
    for position in range(ndim):
        if position in axes:
            shape[position] = 1
            strides[position] = 0
        else:
            shape[position] = source._dims[source_axis]
            strides[position] = source._steps[source_axis]
            source_axis += 1
    return _view(
        source, _layout_tuple(shape, ndim), _layout_tuple(strides, ndim), source._offset
    )


def squeeze(a, *, axis=None):
    """Remove axes of length one.

    Remove singleton axes, returning a shared view or a Python scalar."""
    cdef nvarray source = _as_array(a)
    cdef tuple axes
    cdef tuple shape, strides
    cdef Py_ssize_t shape_values[4]
    cdef Py_ssize_t stride_values[4]
    cdef Py_ssize_t count = 0
    cdef Py_ssize_t i
    if axis is None:
        if source._ndim == 1:
            if source._dims[0] == 1:
                return source._get(source._offset)
            return _view_1d_same(source)
        if source._ndim == 2:
            if source._dims[0] == 1:
                if source._dims[1] == 1:
                    return source._get(source._offset)
                return _row_view(source, source._offset)
            if source._dims[1] == 1:
                return _view(
                    source, (source._shape[0],), (source._strides[0],), source._offset
                )
            return _view(source, source._shape, source._strides, source._offset)
        if (
            source._ndim == 3
            and source._dims[0] == 1
            and source._dims[1] != 1
            and source._dims[2] != 1
        ):
            return _view(source, source._shape[1:], source._strides[1:], source._offset)
        for i in range(source._ndim):
            if source._dims[i] != 1:
                shape_values[count] = source._dims[i]
                stride_values[count] = source._steps[i]
                count += 1
        if not count:
            return source._get(source._offset)
        return _view(
            source,
            _layout_tuple(shape_values, count),
            _layout_tuple(stride_values, count),
            source._offset,
        )
    else:
        axes = _axes_tuple(axis, source._ndim)
        if builtins.any(source._dims[i] != 1 for i in axes):
            raise ValueError("cannot squeeze an axis whose size is not one")
    shape = tuple(source._dims[i] for i in range(source._ndim) if i not in axes)
    strides = tuple(source._steps[i] for i in range(source._ndim) if i not in axes)
    if not shape:
        return source._get(source._offset)
    return _view(source, shape, strides, source._offset)


def flip(m, *, axis=None):
    """Reverse elements along specified axes.

    Reverse the specified axes, or all axes, as a shared view."""
    cdef nvarray a = <nvarray>m if type(m) is nvarray else _as_array(m)
    cdef tuple axes
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t offset = a._offset
    cdef Py_ssize_t ax
    if axis is None:
        for ax in range(a._ndim):
            if a._dims[ax]:
                offset += (a._dims[ax] - 1) * a._steps[ax]
        if a._ndim == 1:
            return _view(a, a._shape, (-a._strides[0],), offset)
        if a._ndim == 2:
            return _view(a, a._shape, (-a._strides[0], -a._strides[1]), offset)
        if a._ndim == 3:
            return _view(
                a, a._shape, (-a._strides[0], -a._strides[1], -a._strides[2]), offset
            )
        return _view(
            a,
            a._shape,
            (-a._strides[0], -a._strides[1], -a._strides[2], -a._strides[3]),
            offset,
        )
    axes = _axes_tuple(axis, a._ndim)
    for ax in range(a._ndim):
        strides[ax] = a._steps[ax]
    for ax in axes:
        if a._dims[ax]:
            offset += (a._dims[ax] - 1) * a._steps[ax]
        strides[ax] = -strides[ax]
    return _view(a, a._shape, _layout_tuple(strides, a._ndim), offset)


def fliplr(m):
    """Reverse elements along the second axis.

    Reverse axis 1 of an array with at least two dimensions."""
    cdef nvarray a = _as_array(m)
    cdef Py_ssize_t offset = a._offset
    if a._ndim < 2:
        raise ValueError("input must be at least two-dimensional")
    if a._ndim == 2:
        if a._dims[1]:
            offset += (a._dims[1] - 1) * a._steps[1]
        return _view(a, a._shape, (a._steps[0], -a._steps[1]), offset)
    return flip(a, axis=1)


def roll(a, shift, *, axis=None):
    """Roll elements, copying in logical C order."""
    cdef nvarray source = _as_array(a), result
    cdef Py_ssize_t size = _array_size(source), i, ax, amount
    cdef Py_ssize_t amounts[4]
    cdef Py_ssize_t whole[4]
    cdef object axes, shifts = shift if isinstance(shift, (tuple, list)) else (shift,)
    result = _new_array(source._shape, source._storage.kind, False)
    for i in range(4):
        amounts[i] = 0
    if axis is None:
        amount = builtins.sum(_whole(one) for one in shifts)
        if size:
            whole[0] = size
            amounts[0] = amount % size
            _roll_blocks(source.ravel(), result, whole, 1, amounts)
        return result
    axes = axis if isinstance(axis, (tuple, list)) else (axis,)
    if len(axes) != len(shifts):
        if len(axes) == 1:
            axes = axes * len(shifts)
        elif len(shifts) == 1:
            shifts = shifts * len(axes)
        else:
            raise ValueError("shift and axis must be broadcastable")
    for one_axis, one_shift in zip(axes, shifts):
        ax = _axis_index(one_axis, source._ndim)
        one_shift = _whole(one_shift)
        if source._dims[ax]:
            amounts[ax] = (amounts[ax] + one_shift) % source._dims[ax]
    if size:
        _roll_blocks(source, result, source._dims, source._ndim, amounts)
    return result


cdef void _roll_blocks(
    nvarray a,
    nvarray result,
    const Py_ssize_t *dims,
    Py_ssize_t ndim,
    const Py_ssize_t *amounts,
) except *:
    # Each rolled axis is cut in two, and every block goes to its new place.
    cdef Py_ssize_t block[4]
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t axis, start, to, step
    cdef Py_ssize_t width = _itemsize(a._storage.kind)
    cdef unsigned part
    if a._storage.has_buffer and a._storage.kind == BOOL:
        a = _copy_array(a)
    for part in range(1 << ndim):
        start, to, step = a._offset, 0, 1
        for axis in range(ndim - 1, -1, -1):
            steps[axis] = step
            if part >> axis & 1:
                block[axis] = amounts[axis]
                start += (dims[axis] - amounts[axis]) * a._steps[axis]
            else:
                block[axis] = dims[axis] - amounts[axis]
                to += amounts[axis] * step
            if not block[axis]:
                break
            step *= dims[axis]
        else:
            nvarray_copy(
                <char*>a._storage.data + start * width,
                a._steps, <char*>result._storage.data + to * width,
                steps,
                block, <int>ndim, <int>width,
            )


cdef nvarray _flat(nvarray a):
    # Every element in C order. Only a layout with uneven steps has to be copied.
    cdef Py_ssize_t axis, size = _array_size(a), step = a._steps[a._ndim - 1]
    for axis in range(a._ndim - 1):
        if not size or a._steps[axis] != a._steps[axis + 1] * a._dims[axis + 1]:
            return a.ravel()
    return _view(a, (size,), (step,), a._offset)


cdef object _cumulative(
    object value, object axis, object dtype, object out, bint product
):
    cdef nvarray a = _as_array(value), result = None, output
    cdef nvarray_side side
    cdef Py_ssize_t ax = 0
    cdef int kind = FLOAT if a._storage.kind == FLOAT else INT
    if product and a._storage.kind == BOOL:
        _refuse_math("convert them with .astype(int)")
    if dtype is not None:
        kind = _dtype_code(dtype)
    if axis is not None:
        ax = _axis_index(axis, a._ndim)
    elif a._ndim > 1:
        a = _flat(a)
    if a._storage.kind != kind and (a._storage.kind == FLOAT or kind == BOOL):
        a = a._cast_elements(kind)
    if type(out) is nvarray:
        output = out
        if (
            output._storage.kind == kind
            and _same_dims(output, a)
            and not output._storage.readonly
            and _is_contiguous(output)
            and not _strided_storage_overlaps_output(a, output, _array_size(a))
        ):
            result = output
    if result is None:
        result = _new_array(a._shape, kind, False)
    if _array_size(a):
        _array_side(a, a._ndim, &side)
        nvarray_scan(
            &side,
            a._dims, <int>a._ndim, <int>ax,
            kind, <void*>_first_element(result),
            product,
        )
    if out is not None and result is not out:
        return _store_result(result, out, "unsafe", False)
    return result


def cumsum(a, *, axis=None, dtype=None, out=None):
    """Compute cumulative sums.

    `dtype` selects float, int, or bool accumulation. With axis=None, flatten
    in C order. Boolean inputs accumulate as integers unless dtype is given.


    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.
    """
    return _cumulative(a, axis, dtype, out, False)


def cumprod(a, *, axis=None, dtype=None, out=None):
    """Compute cumulative products.

    `dtype` selects float, int, or bool accumulation. With axis=None, flatten
    in C order. Integer products wrap modulo 2**64.


    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.
    """
    return _cumulative(a, axis, dtype, out, True)


def diff(a, *, n=1, axis=-1, prepend=_ARG_MISSING, append=_ARG_MISSING):
    """Compute `n` successive differences along an axis.

    Scalar boundaries expand along the selected axis. Array boundaries must
    match every other dimension. With n=0, return the input unchanged.
    """
    cdef nvarray source = _as_array(a)
    cdef Py_ssize_t order = _whole(n), ax
    cdef nvarray earlier, later
    cdef tuple dimensions
    cdef Py_ssize_t length
    if _is_scalar_input(a):
        raise ValueError("diff requires an array of at least one dimension")
    if order < 0:
        raise ValueError("order must be non-negative")
    ax = _axis_index(axis, source._ndim)
    if order == 0:
        return source
    pieces = []
    for boundary in (prepend, append):
        if boundary is _ARG_MISSING:
            pieces.append(None)
        elif _is_scalar_input(boundary):
            dimensions = source._shape[:ax] + (1,) + source._shape[ax + 1 :]
            pieces.append(full(dimensions, boundary))
        else:
            pieces.append(_as_array(boundary))
    if pieces[0] is not None or pieces[1] is not None:
        source = concatenate(
            ([pieces[0]] if pieces[0] is not None else [])
            + [source]
            + ([pieces[1]] if pieces[1] is not None else []),
            axis=ax,
        )
    for _ in range(order):
        length = source._dims[ax] - 1 if source._dims[ax] else 0
        dimensions = source._shape[:ax] + (length,) + source._shape[ax + 1 :]
        earlier = _view(source, dimensions, source._strides, source._offset)
        later = _view(
            source,
            dimensions,
            source._strides,
            source._offset + source._steps[ax] if length else source._offset,
        )
        source = _calculate(
            later,
            earlier,
            nvarray_xor if source._storage.kind == BOOL else nvarray_subtract,
        )
    return source


def diagonal(a, *, offset=0, axis1=0, axis2=1):
    """Return a read-only view of a diagonal.

    Return a read-only shared diagonal view along two axes."""
    return _diagonal(_as_array(a), offset, axis1, axis2)


cdef nvarray _diagonal(nvarray source, object offset, object axis1, object axis2):
    cdef _Storage shared
    cdef nvarray result
    cdef Py_ssize_t k = _whole(offset)
    cdef Py_ssize_t ax1, ax2, start1, start2, length, base, step
    cdef Py_ssize_t remaining_rows, remaining_columns
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t i, count = 0
    if (
        source._ndim == 2
        and type(axis1) is int
        and axis1 == 0
        and type(axis2) is int
        and axis2 == 1
    ):
        if k <= -source._dims[0] or k >= source._dims[1]:
            length = 0
            base = 0
        else:
            start1 = -k if k < 0 else 0
            start2 = k if k > 0 else 0
            remaining_rows = source._dims[0] - start1
            remaining_columns = source._dims[1] - start2
            length = (
                remaining_rows
                if remaining_rows < remaining_columns
                else remaining_columns
            )
            base = 0
            if length:
                base = start1 * source._steps[0] + start2 * source._steps[1]
        shared = _readonly_array_storage(source)
        step = source._steps[0] + source._steps[1]
        result = nvarray.__new__(nvarray)
        result._use_external_storage(shared)
        result._shape = (length,)
        result._strides = (step,)
        result._ndim = 1
        result._dims[0] = length
        result._steps[0] = step
        result._offset = base
        return result
    ax1 = _axis_index(axis1, source._ndim)
    ax2 = _axis_index(axis2, source._ndim)
    if ax1 == ax2:
        raise ValueError("axis1 and axis2 cannot be the same")
    if k <= -source._dims[ax1] or k >= source._dims[ax2]:
        start1 = start2 = 0
        length = 0
    else:
        start1 = -k if k < 0 else 0
        start2 = k if k > 0 else 0
        length = builtins.min(source._dims[ax1] - start1, source._dims[ax2] - start2)
    for i in range(source._ndim):
        if i != ax1 and i != ax2:
            dimensions[count] = source._dims[i]
            strides[count] = source._steps[i]
            count += 1
    dimensions[count] = length
    strides[count] = source._steps[ax1] + source._steps[ax2]
    shared = _readonly_array_storage(source)
    base = start1 * source._steps[ax1] + start2 * source._steps[ax2] if length else 0
    return _external_view(
        shared,
        _layout_tuple(dimensions, count + 1),
        _layout_tuple(strides, count + 1),
        base,
    )


def diag(v, *, k=0):
    """Extract or construct a diagonal.

    Construct a diagonal matrix from a vector or view a matrix diagonal."""
    cdef nvarray a = _as_array(v)
    cdef nvarray result
    cdef Py_ssize_t offset = _whole(k), side, start
    cdef Py_ssize_t beside[1]
    cdef Py_ssize_t width = _itemsize(a._storage.kind)
    if a._ndim == 2:
        return _diagonal(a, offset, 0, 1)
    if a._ndim != 1 or _is_scalar_input(v):
        raise ValueError("input must be one- or two-dimensional")
    if offset == -PY_SSIZE_T_MAX - 1:
        raise OverflowError("array is too large")
    if builtins.abs(offset) > PY_SSIZE_T_MAX - a._dims[0]:
        raise OverflowError("array is too large")
    side = a._dims[0] + builtins.abs(offset)
    result = _new_array((side, side), a._storage.kind)
    start = offset if offset >= 0 else -offset * side
    if a._dims[0]:
        beside[0] = side + 1
        if a._storage.has_buffer:
            a = _copy_array(a)
        nvarray_copy(
            _first_element(a),
            a._steps, <char*>result._storage.data + start * width,
            beside,
            a._dims,
            1, <int>width,
        )
    return result


def diagflat(v, *, k=0):
    """Construct a diagonal matrix from flattened values."""
    return diag(_as_array(v).ravel(), k=k)


def trace(a, *, offset=0, axis1=0, axis2=1, dtype=None, out=None):
    """Sum a diagonal along the specified axes.

    `dtype` selects accumulation. `out` requires the exact result shape.
    """
    return _sum(
        _diagonal(_as_array(a), offset, axis1, axis2), -1, False, dtype, out, False
    )


cdef void _repeat_corner(
    char *target,
    nvarray result,
    const Py_ssize_t *dims,
    Py_ssize_t axis,
    Py_ssize_t width,
) noexcept:
    # The first copy is in the corner. Fill each axis from what is there already.
    cdef Py_ssize_t span = result._steps[axis] * width, i
    # The test against 3 shows the compiler that dims is never read past its end.
    if axis < 3 and axis + 1 < result._ndim:
        for i in range(dims[axis]):
            _repeat_corner(target + i * span, result, dims, axis + 1, width)
    _repeat_written_prefix(target, dims[axis] * span, result._dims[axis] * span)


def tile(A, reps):
    """Repeat an array according to `reps`."""
    cdef nvarray a = _as_array(A), result
    cdef Py_ssize_t corner[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t axis, ndim, count, width = _itemsize(a._storage.kind)
    cdef object repeats = reps if isinstance(reps, (tuple, list)) else (reps,)
    ndim = max(a._ndim, len(repeats))
    for axis in range(ndim):
        count = 1
        if axis >= ndim - len(repeats):
            count = _whole(repeats[axis - ndim + len(repeats)])
        if count < 0:
            raise ValueError("negative dimensions are not allowed")
        if axis >= 4:
            raise ValueError("arrays support at most four dimensions")
        corner[axis] = 1 if axis < ndim - a._ndim else a._dims[axis - ndim + a._ndim]
        if corner[axis] and count > PY_SSIZE_T_MAX // corner[axis]:
            raise OverflowError("array is too large")
        dims[axis] = corner[axis] * count
    result = _new_array(_layout_tuple(dims, ndim), a._storage.kind, False)
    if _array_size(result):
        if a._storage.has_buffer and a._storage.kind == BOOL:
            a = _copy_array(a)
        nvarray_copy(
            _first_element(a),
            a._steps,
            result._storage.data,
            result._steps + ndim - a._ndim,
            a._dims, <int>a._ndim, <int>width,
        )
        _repeat_corner(<char*>result._storage.data, result, corner, 0, width)
    return result


cdef nvarray _repeat_counts(object repeats, Py_ssize_t length):
    # How often to repeat each element, or one number for all.
    cdef nvarray counts
    if isinstance(repeats, (nvarray, tuple, list)) or getattr(repeats, "ndim", 0) == 1:
        # Somebody else's array may hold any kind of whole number.
        counts = _index_array(
            repeats.tolist()
            if hasattr(repeats, "dtype") and type(repeats) is not nvarray
            else repeats
        )
        if counts._ndim != 1 or counts._storage.kind == FLOAT:
            raise TypeError("repeats must be integers")
        if counts._dims[0] != 1 and counts._dims[0] != length:
            raise ValueError("repeats do not match the axis length")
        return _converted(counts, INT)
    counts = _new_vector((1,), 1, INT, False)
    (<int64_t*>counts._storage.data)[0] = _whole(repeats)
    return counts


cdef void _repeat_evenly(
    nvarray a, nvarray result, Py_ssize_t ax, Py_ssize_t count
) noexcept:
    # A copy with one more axis, which stays on the same element.
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t out_steps[4]
    cdef Py_ssize_t d, at = 0
    for d in range(a._ndim):
        dims[at], steps[at], out_steps[at] = a._dims[d], a._steps[d], result._steps[d]
        if d == ax:
            out_steps[at] *= count
            at += 1
            dims[at], steps[at], out_steps[at] = count, 0, result._steps[d]
        at += 1
    nvarray_copy(
        _first_element(a),
        steps,
        result._storage.data,
        out_steps,
        dims, <int>at, <int>_itemsize(a._storage.kind),
    )


cdef inline tuple _shape_with(nvarray a, Py_ssize_t axis, Py_ssize_t size):
    # The shape of `a` with another size along one axis.
    cdef Py_ssize_t dims[4]
    memcpy(dims, a._dims, sizeof(dims))
    dims[axis] = size
    return _layout_tuple(dims, a._ndim)


def repeat(a, repeats, *, axis=None):
    """Repeat array elements.

    Repeat elements along an axis, or in flattened order if axis is None."""
    cdef nvarray source = _as_array(a), counts = None, result
    cdef nvarray_pick pick
    cdef int64_t few[_FEW_PLACES]
    cdef vector[int64_t] many
    cdef int64_t same
    cdef Py_ssize_t ax = 0, d, i, j, count, length, total = 0, step, at = 0
    cdef const int64_t *times
    cdef int64_t *place
    if axis is not None:
        ax = _axis_index(axis, source._ndim)
    elif source._ndim > 1:
        source = source.ravel()
    if source._storage.has_buffer and source._storage.kind == BOOL:
        source = _copy_array(source)
    length = source._dims[ax]
    d = 1
    if type(repeats) is int:
        same = repeats
        times = &same
    elif (
        type(repeats) is nvarray
        and (<nvarray>repeats)._storage.kind == INT
        and (<nvarray>repeats)._ndim == 1
        and (<nvarray>repeats)._steps[0] == 1
        and (<nvarray>repeats)._dims[0] == length
    ):
        times, d = <const int64_t*>_first_element(<nvarray>repeats), length
    else:
        counts = _repeat_counts(repeats, length)
        times, d = <const int64_t*>counts._storage.data, counts._dims[0]
    step = 1 if d > 1 else 0
    for i in range(d):
        if times[i] < 0:
            raise ValueError("repeats may not be negative")
        if times[i] > PY_SSIZE_T_MAX - total:
            raise OverflowError("array is too large")
        total += times[i]
    if not step:
        if length and total > PY_SSIZE_T_MAX // length:
            raise OverflowError("array is too large")
        total *= length
    result = _new_array(
        _shape_with(source, ax, total),
        source._storage.kind,
        False,
    )
    if not _array_size(result):
        return result
    if not step and source._ndim < 4:
        _repeat_evenly(source, result, ax, times[0])
        return result
    # Otherwise it is a take, with each place written as often as asked.
    pick.origin = source._offset
    pick.before = <int>ax
    pick.ndim = 0
    pick.count = total
    for d in range(source._ndim):
        if d != ax:
            _pick_axis(&pick, source._dims[d], source._steps[d])
    place = _place_room(few, total, &many)
    for i in range(length):
        count = times[i * step]
        for j in range(count):
            place[at + j] = i * source._steps[ax]
        at += count
    nvarray_gather(
        source._storage.data,
        &pick,
        place,
        result._storage.data, <int>_itemsize(source._storage.kind),
    )
    return result


def take(a, indices, *, axis=None, out=None, mode="raise"):
    """Gather elements along an axis.

    Select integer or Boolean indices along an axis, returning a copy.

    `mode` is `raise`, `wrap`, or `clip`. `out` must have the result
    shape; dtype conversion is permitted. Indices are validated before writing.
    """
    cdef nvarray source = _as_array(a), idx, result
    cdef nvarray_pick pick
    cdef int64_t few[_FEW_PLACES]
    cdef vector[int64_t] many
    cdef int64_t *places
    cdef Py_ssize_t ax = 0, axis_, n
    cdef int how, width
    cdef bint scalar = _is_scalar_input(indices)
    cdef tuple shape
    if mode == "raise":
        how = nvarray_index_raise
    elif mode == "wrap":
        how = nvarray_index_wrap
    elif mode == "clip":
        how = nvarray_index_clip
    else:
        raise ValueError("mode must be 'raise', 'wrap', or 'clip'")
    if axis is None:
        if source._ndim > 1:
            source = source.ravel()
    else:
        ax = _axis_index(axis, source._ndim)
    if source._storage.has_buffer and source._storage.kind == BOOL:
        source = _copy_array(source)
    if scalar:
        idx = _new_array((1,), INT, False)
        (<int64_t*>idx._storage.data)[0] = _whole(indices)
    else:
        idx = _index_array(indices)
        if idx._storage.kind == FLOAT:
            raise TypeError("indices must be integers or Boolean")
        if idx._storage.kind == BOOL:
            idx = _converted(idx, INT)
    pick.origin = source._offset
    pick.before = <int>ax
    pick.ndim = 0
    for axis_ in range(source._ndim):
        if axis_ != ax:
            _pick_axis(&pick, source._dims[axis_], source._steps[axis_])
    if pick.ndim + idx._ndim > 4 and not scalar:
        raise IndexError("indexed result exceeds four dimensions")
    shape = _picked_shape(&pick, () if scalar else idx._shape)
    n = source._dims[ax]
    pick.count = _array_size(idx)
    if not n and pick.count:
        if mode == "raise" or 0 not in shape:
            raise IndexError("cannot take from an empty axis")
        pick.count = 0
    places = _place_room(few, pick.count, &many)
    if pick.count and not nvarray_add_places(
        <const int64_t*>_first_element(idx),
        idx._steps,
        idx._dims, <int>idx._ndim,
        n,
        source._steps[ax],
        how,
        places,
    ):
        raise IndexError("index out of bounds")
    width = 1 if source._storage.kind == BOOL else 8
    result = None
    if shape and type(out) is nvarray:
        result = out
        if (
            result._shape != shape
            or result._storage.kind != source._storage.kind
            or result._storage.readonly
            or not _is_contiguous(result)
            or _strided_storage_overlaps_output(source, result, _array_size(result))
        ):
            result = None
    if result is None:
        result = _new_array(shape or (1,), source._storage.kind, False)
    nvarray_gather(
        source._storage.data,
        &pick,
        places, <void*>_first_element(result),
        width,
    )
    if result is out or (out is None and shape):
        return result
    return _store_result(result if shape else result._get(0), out, "unsafe", False)


def array_split(ary, indices_or_sections, *, axis=0):
    """Split an array into possibly unequal sections.

    Split an array along an axis, allowing unequal section sizes."""
    cdef nvarray a = _as_array(ary)
    return _sections(a, indices_or_sections, _axis_index(axis, a._ndim))


cdef list _sections(nvarray a, object indices_or_sections, Py_ssize_t ax):
    cdef Py_ssize_t sections, i, quotient, remainder, start = 0, stop
    cdef list result = []
    cdef tuple prefix = (slice(None),) * ax
    cdef vector[Py_ssize_t] stops
    if hasattr(indices_or_sections, "__iter__"):
        for item in indices_or_sections:
            stop = _whole(item)
            stops.push_back(stop)
        for stop in stops:
            result.append(a[prefix + (slice(start, stop),)])
            start = stop
    else:
        sections = _whole(indices_or_sections)
        if sections <= 0:
            raise ValueError("number of sections must be larger than zero")
        quotient, remainder = builtins.divmod(a._dims[ax], sections)
        for i in range(sections - 1):
            stop = start + quotient + (i < remainder)
            result.append(a[prefix + (slice(start, stop),)])
            start = stop
    result.append(a[prefix + (slice(start, a._dims[ax]),)])
    return result


def split(ary, indices_or_sections, *, axis=0):
    """Split an array into equal sections or at indices.

    Split an array along an axis; integer sections must divide evenly."""
    cdef nvarray a = _as_array(ary)
    cdef Py_ssize_t ax = _axis_index(axis, a._ndim)
    cdef Py_ssize_t sections
    if not hasattr(indices_or_sections, "__iter__"):
        sections = _whole(indices_or_sections)
        if sections <= 0:
            raise ValueError("number of sections must be larger than zero")
        if a._dims[ax] % sections:
            raise ValueError("array split does not result in an equal division")
    return _sections(a, indices_or_sections, ax)

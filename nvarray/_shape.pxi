def reshape(value, newshape, *, copy=None):
    """Return an array with a new shape in C order.

    `copy` is True (force), False (require sharing), or None (if needed).
    Reshape in C order; see `nvarray.arrays.nvarray.reshape` for sharing rules."""
    a = asarray(value, copy=False) if copy is False else _as_array(value)
    return a.reshape(newshape, copy=copy)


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
        current = tuple(operator.index(dim) for dim in dimensions)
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


def broadcast_to(value, shape):
    """Return a read-only broadcast view of `value`."""
    cdef nvarray a = _as_array(value)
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


def indices(dimensions, dtype=int, sparse=False):
    """Return coordinate grids for the given dimensions.

    Sparse output is a tuple; dense output is stacked and must fit within
    the four-dimensional array limit.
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
        axis = operator.index(axis)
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
            axis = operator.index(axis)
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


def transpose(value, axes=None):
    """Return a view with reordered axes.

    Return a shared view with reordered axes, reversed by default."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t i, axis_index
    if axes is None:
        return a.T
    if a._ndim == 1:
        axis = axes[0] if type(axes) in (tuple, list) and len(axes) == 1 else axes
        if type(axis) is int and axis in (0, -1):
            return _view_1d_same(a)
    if a._ndim == 2 and type(axes) is tuple and len(axes) == 2:
        first_axis, second_axis = axes
        if type(first_axis) is int and type(second_axis) is int:
            if first_axis in (0, -2) and second_axis in (1, -1):
                return _transpose_2d_view(a, False)
            if first_axis in (1, -1) and second_axis in (0, -2):
                return _transpose_2d_view(a, True)
    axes = _axes_tuple(axes, a._ndim)
    if len(axes) != a._ndim:
        raise ValueError("axes do not match array dimensions")
    if a._ndim == 1:
        return _view_1d_same(a)
    if a._ndim == 2:
        return _transpose_2d_view(a, axes[0] != 0)
    for i, axis_index in enumerate(axes):
        dimensions[i] = a._dims[axis_index]
        strides[i] = a._steps[axis_index]
    return _view(
        a,
        _layout_tuple(dimensions, a._ndim),
        _layout_tuple(strides, a._ndim),
        a._offset,
    )


def moveaxis(value, source, destination):
    """Move specified axes to new positions.

    Move axes to new positions and return a shared view."""
    cdef nvarray a = _as_array(value)
    cdef tuple sources = _axes_tuple(source, a._ndim)
    cdef tuple destinations = _axes_tuple(destination, a._ndim)
    cdef Py_ssize_t order[4]
    cdef Py_ssize_t axis, remaining = 0
    if len(sources) != len(destinations):
        raise ValueError("source and destination must have the same number of axes")
    for axis in range(a._ndim):
        order[axis] = -1
    for destination_axis, source_axis in zip(destinations, sources):
        order[destination_axis] = source_axis
    for axis in range(a._ndim):
        if order[axis] == -1:
            while remaining in sources:
                remaining += 1
            order[axis] = remaining
            remaining += 1
    return transpose(a, _layout_tuple(order, a._ndim))


def rollaxis(value, axis, start=0):
    """Move one axis backward to a specified position.

    Roll an axis backward to `start`, returning a shared view."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t ax, beginning
    if (
        a._ndim == 1
        and type(axis) is int
        and axis in (0, -1)
        and type(start) is int
        and start in (-1, 0, 1)
    ):
        return _view(a, a._shape, a._strides, a._offset)
    if (
        a._ndim == 2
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
            return _view(a, a._shape, a._strides, a._offset)
        return a.T
    ax = _axes_tuple(axis, a._ndim)[0]
    beginning = operator.index(start)
    if beginning < 0:
        beginning += a._ndim
    if beginning < 0 or beginning > a._ndim:
        raise ValueError("start out of bounds")
    if ax < beginning:
        beginning -= 1
    if ax == beginning:
        return _view(a, a._shape, a._strides, a._offset)
    return moveaxis(a, ax, beginning)


def expand_dims(value, axis):
    """Insert singleton axes and return a shared view."""
    cdef nvarray a = _as_array(value)
    cdef tuple axes = axis if isinstance(axis, tuple) else (axis,)
    cdef Py_ssize_t ndim = a._ndim + len(axes)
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
            shape[position] = a._dims[source_axis]
            strides[position] = a._steps[source_axis]
            source_axis += 1
    return _view(a, _layout_tuple(shape, ndim), _layout_tuple(strides, ndim), a._offset)


def squeeze(value, axis=None):
    """Remove axes of length one.

    Remove singleton axes, returning a shared view or a Python scalar."""
    cdef nvarray a = _as_array(value)
    cdef tuple axes
    cdef tuple shape, strides
    cdef Py_ssize_t shape_values[4]
    cdef Py_ssize_t stride_values[4]
    cdef Py_ssize_t count = 0
    cdef Py_ssize_t i
    if axis is None:
        if a._ndim == 1:
            if a._dims[0] == 1:
                return a._get(a._offset)
            return _view_1d_same(a)
        if a._ndim == 2:
            if a._dims[0] == 1:
                if a._dims[1] == 1:
                    return a._get(a._offset)
                return _row_view(a, a._offset)
            if a._dims[1] == 1:
                return _view(a, (a._shape[0],), (a._strides[0],), a._offset)
            return _view(a, a._shape, a._strides, a._offset)
        if a._ndim == 3 and a._dims[0] == 1 and a._dims[1] != 1 and a._dims[2] != 1:
            return _view(a, a._shape[1:], a._strides[1:], a._offset)
        for i in range(a._ndim):
            if a._dims[i] != 1:
                shape_values[count] = a._dims[i]
                stride_values[count] = a._steps[i]
                count += 1
        if not count:
            return a._get(a._offset)
        return _view(
            a,
            _layout_tuple(shape_values, count),
            _layout_tuple(stride_values, count),
            a._offset,
        )
    else:
        axes = _axes_tuple(axis, a._ndim)
        if builtins.any(a._dims[i] != 1 for i in axes):
            raise ValueError("cannot squeeze an axis whose size is not one")
    shape = tuple(a._dims[i] for i in range(a._ndim) if i not in axes)
    strides = tuple(a._steps[i] for i in range(a._ndim) if i not in axes)
    if not shape:
        return a._get(a._offset)
    return _view(a, shape, strides, a._offset)


def flip(value, axis=None):
    """Reverse elements along specified axes.

    Reverse the specified axes, or all axes, as a shared view."""
    cdef nvarray a = <nvarray>value if type(value) is nvarray else _as_array(value)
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


def fliplr(value):
    """Reverse elements along the second axis.

    Reverse axis 1 of an array with at least two dimensions."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t offset = a._offset
    if a._ndim < 2:
        raise ValueError("input must be at least two-dimensional")
    if a._ndim == 2:
        if a._dims[1]:
            offset += (a._dims[1] - 1) * a._steps[1]
        return _view(a, a._shape, (a._steps[0], -a._steps[1]), offset)
    return flip(a, axis=1)


cdef void _copy_rolled_flat_span(
    nvarray a, char *target, Py_ssize_t start, Py_ssize_t count, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t last = a._ndim - 1
    cdef Py_ssize_t inner = a._dims[last], step = a._steps[last]
    cdef Py_ssize_t chunk, offset
    cdef char *source = <char*>a._storage.data
    if count and _is_reversed_contiguous_unary(a):
        _copy_normalized_span(
            source + (a._offset - start) * width, target, count, -1, width
        )
        return
    while count:
        chunk = min(count, inner - start % inner)
        offset = a._linear_offset(start)
        _copy_normalized_span(source + offset * width, target, chunk, step, width)
        target += chunk * width
        start += chunk
        count -= chunk


cdef void _roll_axis(
    nvarray a,
    nvarray result,
    char *source,
    char *target,
    Py_ssize_t axis,
    Py_ssize_t *shifts,
    Py_ssize_t last_shifted,
    bint contiguous,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t length = a._dims[axis], step = a._steps[axis]
    cdef Py_ssize_t amount = shifts[axis], left = length - amount
    cdef Py_ssize_t inner = result._steps[axis]
    cdef Py_ssize_t stride = inner * width
    cdef Py_ssize_t i, index
    if contiguous and axis >= last_shifted:
        if amount:
            _copy_normalized_span(
                source + left * stride, target, amount * inner, 1, width
            )
        _copy_normalized_span(source, target + amount * stride, left * inner, 1, width)
    elif axis == a._ndim - 1:
        if amount:
            _copy_normalized_span(
                source + left * step * width, target, amount, step, width
            )
        _copy_normalized_span(source, target + amount * width, left, step, width)
    else:
        index = left if amount else 0
        for i in range(length):
            _roll_axis(
                a,
                result,
                source + index * step * width,
                target + i * stride,
                axis + 1,
                shifts,
                last_shifted,
                contiguous,
                width,
            )
            index += 1
            if index == length:
                index = 0


def roll(value, shift, axis=None):
    """Roll elements, copying in logical C order."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, a._storage.kind, False)
    cdef Py_ssize_t size = _array_size(a)
    cdef Py_ssize_t i, ax, amount, last_shifted = -1
    cdef Py_ssize_t offsets[4]
    cdef Py_ssize_t width = _itemsize(a._storage.kind)
    cdef char *source_data
    cdef char *target_data
    cdef object axes, amounts, axis_value, shift_value
    if axis is None:
        amounts = shift if isinstance(shift, (tuple, list)) else (shift,)
        amount = builtins.sum(operator.index(value) for value in amounts)
        if size:
            amount %= size
            if a._storage.kind != BOOL and _is_contiguous(a):
                source_data = <char*>a._storage.data + a._offset * width
                target_data = <char*>result._storage.data
                memcpy(
                    target_data, source_data + (size - amount) * width, amount * width
                )
                memcpy(
                    target_data + amount * width, source_data, (size - amount) * width
                )
                return result
            target_data = <char*>result._storage.data
            if a._ndim == 1 or _is_contiguous(a):
                source_data = <char*>a._storage.data + a._offset * width
                offsets[0] = a._steps[0] if a._ndim == 1 else 1
                if amount:
                    _copy_normalized_span(
                        source_data + (size - amount) * offsets[0] * width,
                        target_data,
                        amount,
                        offsets[0],
                        width,
                    )
                _copy_normalized_span(
                    source_data,
                    target_data + amount * width,
                    size - amount,
                    offsets[0],
                    width,
                )
            else:
                _copy_rolled_flat_span(a, target_data, size - amount, amount, width)
                _copy_rolled_flat_span(
                    a, target_data + amount * width, 0, size - amount, width
                )
        return result
    axes = axis if isinstance(axis, (tuple, list)) else (axis,)
    amounts = shift if isinstance(shift, (tuple, list)) else (shift,)
    if len(axes) != len(amounts):
        if len(axes) == 1:
            axes = axes * len(amounts)
        elif len(amounts) == 1:
            amounts = amounts * len(axes)
        else:
            raise ValueError("shift and axis must be broadcastable")
    for i in range(a._ndim):
        offsets[i] = 0
    for axis_value, shift_value in zip(axes, amounts):
        ax = operator.index(axis_value)
        if ax < 0:
            ax += a._ndim
        if ax < 0 or ax >= a._ndim:
            raise ValueError("axis out of bounds")
        if a._dims[ax]:
            amount = operator.index(shift_value) % a._dims[ax]
            if offsets[ax] >= a._dims[ax] - amount:
                offsets[ax] -= a._dims[ax] - amount
            else:
                offsets[ax] += amount
        else:
            operator.index(shift_value)
    if size:
        for i in range(a._ndim):
            if offsets[i]:
                last_shifted = i
        _roll_axis(
            a,
            result,
            <char*
            >a._storage.data + a._offset * width,
            <char*
            >result._storage.data,
            0,
            offsets,
            last_shifted,
            _is_contiguous(a),
            width,
        )
    return result


cdef extern from *:
    """
    #include <cmath>
    #include <cstring>
    #include <type_traits>

    template<class Source, class Total, bool product>
    static inline Total nvarray_cumulative_update(Total prior, Source value) noexcept {
        constexpr bool boolean_source = std::is_same<Source, unsigned char>::value;
        const Total next = boolean_source ? static_cast<Total>(value != 0)
                                          : static_cast<Total>(value);
        if (product && boolean_source) {
            return static_cast<Total>(static_cast<uint64_t>(prior) & static_cast<uint64_t>(next));
        }
        return product ? prior * next : prior + next;
    }

    template<bool product>
    static inline double nvarray_cumulative_flat_float(double prior, double value) noexcept {
    #if defined(__x86_64__) && defined(__GNUC__) && !defined(__clang__)
        // GCC's old strided flatten loop gave the incoming NaN payload priority.
    #if NVARRAY_X64_SSE2
        if (product) __asm__ volatile ("mulsd %1, %0" : "+x"(value) : "x"(prior));
        else __asm__ volatile ("addsd %1, %0" : "+x"(value) : "x"(prior));
        return value;
    #else
        if (std::isnan(value)) {
            volatile double incoming = value;
            return product ? incoming * incoming : incoming + incoming;
        }
    #endif
    #endif
        return product ? prior * value : prior + value;
    }

    template<class Source, class Target, class Total, bool product, bool flattened_strided = false>
    static inline Total nvarray_cumulative_slice(
        const Source *source, Target *target, Py_ssize_t size,
        Py_ssize_t source_step, Py_ssize_t target_step, Total total
    ) noexcept {
        if (product && std::is_same<Source, unsigned char>::value) {
            // A zero fixes the rest of a Boolean product, even with int64 output.
            Py_ssize_t ones = 0;
            if (total && source_step == 1 && size > 0) {
                const auto *bytes = reinterpret_cast<const unsigned char *>(source);
                const auto *zero = static_cast<const unsigned char *>(std::memchr(bytes, 0, size));
                ones = zero ? zero - bytes : size;
            } else if (total) {
                while (ones < size && source[ones * source_step] != 0) ++ones;
            }
            if (target_step == 1) {
                std::fill_n(target, ones, static_cast<Target>(1));
                std::fill_n(target + ones, size - ones, static_cast<Target>(0));
            } else {
                for (Py_ssize_t i = 0; i < size; ++i)
                    target[i * target_step] = static_cast<Target>(i < ones);
            }
            return ones == size ? total : 0;
        }
        for (Py_ssize_t i = 0; i < size; ++i) {
            if (flattened_strided && std::is_same<Source, double>::value) {
                total = static_cast<Total>(
                    nvarray_cumulative_flat_float<product>(total, source[i * source_step])
                );
            } else {
                total = nvarray_cumulative_update<Source, Total, product>(
                    total, source[i * source_step]
                );
            }
            target[i * target_step] = std::is_same<Target, unsigned char>::value
                ? static_cast<Target>(total != 0) : static_cast<Target>(total);
        }
        return total;
    }

    static inline Py_ssize_t nvarray_next_axis_slice(
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t *coordinates,
        Py_ssize_t ndim, Py_ssize_t scan_axis, Py_ssize_t offset
    ) noexcept {
        for (Py_ssize_t i = ndim - 1; i >= 0; --i) {
            if (i == scan_axis) continue;
            if (coordinates[i] + 1 < dims[i]) {
                ++coordinates[i];
                return offset + steps[i];
            }
            offset -= coordinates[i] * steps[i];
            coordinates[i] = 0;
        }
        return offset;
    }

    template<class Source, class Target, class Total, bool product>
    static void nvarray_cumulative_transposed(
        const Source *source, Target *__restrict target, Py_ssize_t size,
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t axis, Py_ssize_t target_step,
        Total identity
    ) noexcept {
        constexpr Py_ssize_t tile = 8;
        const Py_ssize_t width = dims[axis], block = target_step * width;
        const Py_ssize_t source_step = steps[axis];
        Py_ssize_t coordinates[4] = {}, offset = 0;
        for (Py_ssize_t outer = 0; outer < size; outer += block) {
            for (Py_ssize_t col = 0; col < target_step; col += tile) {
                const Py_ssize_t lanes = std::min(tile, target_step - col);
                const Source *slices[tile];
                Total totals[tile];
                for (Py_ssize_t lane = 0; lane < lanes; ++lane) {
                    slices[lane] = source + offset;
                    totals[lane] = identity;
                    offset = nvarray_next_axis_slice(
                        dims, steps, coordinates, ndim, axis, offset
                    );
                }
                for (Py_ssize_t row = 0; row < width; ++row) {
                    Target *current = target + outer + row * target_step + col;
                    for (Py_ssize_t lane = 0; lane < lanes; ++lane) {
                        totals[lane] = nvarray_cumulative_update<Source, Total, product>(
                            totals[lane], slices[lane][row * source_step]
                        );
                        current[lane] = static_cast<Target>(totals[lane]);
                    }
                }
            }
        }
    }

    template<class Source, class Target, bool product>
    static void nvarray_cumulative_layout(
        const Source *source, Target *target, Py_ssize_t size, const Py_ssize_t *dims,
        const Py_ssize_t *steps, Py_ssize_t ndim, Py_ssize_t axis,
        Py_ssize_t target_step, Py_ssize_t flat_step, bool packed, bool group_slices
    ) noexcept {
        using Total = typename std::conditional<
            std::is_same<Source, double>::value, double, uint64_t
        >::type;
        constexpr Total identity = product ? 1 : 0;
        const bool flattened = axis < 0;
        if (flat_step) {
            if (flat_step == 1)
                nvarray_cumulative_slice<Source, Target, Total, product>(
                    source, target, size, 1, 1, identity
                );
            else
                nvarray_cumulative_slice<Source, Target, Total, product, true>(
                    source, target, size, flat_step, 1, identity
                );
            return;
        }
        const Py_ssize_t scan_axis = flattened ? ndim - 1 : axis;
        const Py_ssize_t width = dims[scan_axis];
        const Py_ssize_t slices = size / width;
        const Py_ssize_t source_step = steps[scan_axis];
        Py_ssize_t coordinates[4] = {};
        Py_ssize_t source_offset = 0;
        Py_ssize_t target_offset = 0;
        Py_ssize_t remaining = target_step;
        Total total = identity;

        if (group_slices && !packed) {
            nvarray_cumulative_transposed<Source, Target, Total, product>(
                source, target, size, dims, steps, ndim, scan_axis, target_step, identity
            );
            return;
        }
        if (group_slices) {
            // Fold each column in order while streaming through neighboring columns.
            const Py_ssize_t block = width * target_step;
            for (Py_ssize_t start = 0; start < size; start += block) {
                for (Py_ssize_t i = 0; i < target_step; ++i) {
                    target[start + i] = static_cast<Target>(
                        nvarray_cumulative_update<Source, Total, product>(identity, source[start + i])
                    );
                }
                for (Py_ssize_t i = target_step; i < block; i += target_step) {
                    const Source *values = source + start + i;
                    Target *current = target + start + i;
                    const Target *previous = current - target_step;
                    for (Py_ssize_t column = 0; column < target_step; ++column) {
                        const Total prior = static_cast<Total>(previous[column]);
                        current[column] = static_cast<Target>(
                            nvarray_cumulative_update<Source, Total, product>(prior, values[column])
                        );
                    }
                }
            }
            return;
        }

        if (packed && scan_axis == ndim - 1) {
            for (Py_ssize_t row = 0; row < slices; ++row)
                nvarray_cumulative_slice<Source, Target, Total, product>(
                    source + row * width, target + row * width, width, 1, 1, identity
                );
            return;
        }

        for (Py_ssize_t slice = 0; slice < slices; ++slice) {
            if (flattened) {
                total = nvarray_cumulative_slice<Source, Target, Total, product, true>(
                    source + source_offset, target + target_offset,
                    width, source_step, 1, total
                );
            } else {
                nvarray_cumulative_slice<Source, Target, Total, product>(
                    source + (packed ? target_offset : source_offset),
                    target + target_offset, width, source_step, target_step, identity
                );
            }
            if (slice + 1 == slices) break;
            if (flattened) {
                target_offset += width;
            } else {
                ++target_offset;
                if (--remaining == 0) {
                    target_offset += (width - 1) * target_step;
                    remaining = target_step;
                }
            }
            if (!packed) {
                source_offset = nvarray_next_axis_slice(
                    dims, steps, coordinates, ndim, scan_axis, source_offset
                );
            }
        }
    }

    template<bool product>
    static void nvarray_cumulative_typed(
        const void *source, void *target, Py_ssize_t size, const Py_ssize_t *dims,
        const Py_ssize_t *steps, Py_ssize_t ndim, Py_ssize_t axis, Py_ssize_t target_step,
        Py_ssize_t flat_step, bool packed, bool group_slices, int kind, bool boolean_input
    ) noexcept {
        if (kind == 0) {
            nvarray_cumulative_layout<double, double, product>(
                static_cast<const double *>(source), static_cast<double *>(target),
                size, dims, steps, ndim, axis, target_step, flat_step, packed, group_slices
            );
        } else if (kind == 2) {
            nvarray_cumulative_layout<unsigned char, unsigned char, product>(
                static_cast<const unsigned char *>(source), static_cast<unsigned char *>(target),
                size, dims, steps, ndim, axis, target_step, flat_step, packed, group_slices
            );
        } else if (boolean_input) {
            nvarray_cumulative_layout<unsigned char, int64_t, product>(
                static_cast<const unsigned char *>(source), static_cast<int64_t *>(target),
                size, dims, steps, ndim, axis, target_step, flat_step, packed, group_slices
            );
        } else {
            nvarray_cumulative_layout<int64_t, int64_t, product>(
                static_cast<const int64_t *>(source), static_cast<int64_t *>(target),
                size, dims, steps, ndim, axis, target_step, flat_step, packed, group_slices
            );
        }
    }

    static void nvarray_cumulative(
        const void *source, void *target, Py_ssize_t size, const Py_ssize_t *dims,
        const Py_ssize_t *steps, Py_ssize_t ndim, Py_ssize_t axis, Py_ssize_t target_step,
        Py_ssize_t flat_step, bool packed, bool group_slices, int kind,
        bool boolean_input, bool product
    ) noexcept {
        if (product)
            nvarray_cumulative_typed<true>(
                source, target, size, dims, steps, ndim, axis, target_step, flat_step,
                packed, group_slices, kind, boolean_input
            );
        else
            nvarray_cumulative_typed<false>(
                source, target, size, dims, steps, ndim, axis, target_step, flat_step,
                packed, group_slices, kind, boolean_input
            );
    }
    """
    Py_ssize_t nvarray_next_axis_slice(
        const Py_ssize_t *dims,
        const Py_ssize_t *steps,
        Py_ssize_t *coordinates,
        Py_ssize_t ndim,
        Py_ssize_t scan_axis,
        Py_ssize_t offset,
    ) noexcept
    void nvarray_cumulative(
        const void *source,
        void *target,
        Py_ssize_t size,
        const Py_ssize_t *dims,
        const Py_ssize_t *steps,
        Py_ssize_t ndim,
        Py_ssize_t axis,
        Py_ssize_t target_step,
        Py_ssize_t flat_step,
        bint packed,
        bint group_slices,
        int kind,
        bint boolean_input,
        bint product,
    ) noexcept


cdef bint _cumulative_has_nan(nvarray a, Py_ssize_t size) noexcept:
    cdef Py_ssize_t last = a._ndim - 1, width = a._dims[last], offset = a._offset
    cdef Py_ssize_t step = a._steps[last], rows = size // width
    cdef Py_ssize_t positions[4]
    cdef Py_ssize_t row
    cdef double *data = <double*>a._storage.data
    if _has_fortran_layout(a):
        return _contains_nan(data + offset, size)
    if _is_reversed_contiguous_unary(a):
        return _contains_nan(data + offset - (size - 1), size)
    for row in range(last):
        positions[row] = 0
    for row in range(rows):
        if _contains_nan_strided(data + offset, width, step):
            return True
        if row + 1 < rows:
            offset = _next_strided_row(a, offset, positions, last)
    return False


cdef object _cumulative(
    object value, object axis, object dtype, object out, bint product
):
    cdef nvarray a = _as_array(value), result = None, output
    cdef Py_ssize_t ax = -1, size = _array_size(a), flat_step = 0, target_step = 1, dim
    cdef int kind = FLOAT if a._storage.kind == FLOAT else INT
    cdef bint packed, group_slices = False
    cdef tuple shape
    if dtype is not None:
        kind = _dtype_code(dtype)
        if a._storage.kind != kind:
            a = a.astype(dtype)
    if axis is None:
        shape = (size,)
    else:
        ax = operator.index(axis)
        if ax < 0:
            ax += a._ndim
        if ax < 0 or ax >= a._ndim:
            raise ValueError("axis out of bounds")
        shape = a._shape
    if type(out) is nvarray:
        output = out
        if (
            output._storage.kind == kind
            and output._shape == shape
            and not output._storage.readonly
            and _is_contiguous(output)
            and not _strided_storage_overlaps_output(a, output, size)
        ):
            result = output
    if result is None:
        result = _new_array(shape, kind, False)
    if size:
        packed = _is_contiguous(a)
        if ax < 0:
            if packed:
                flat_step = 1
            elif a._ndim == 1:
                flat_step = a._steps[0]
            elif _is_reversed_contiguous_unary(a):
                flat_step = -1
        else:
            # A contiguous output can have arbitrary strides on singleton axes.
            for dim in range(ax + 1, a._ndim):
                target_step *= a._dims[dim]
            group_slices = (
                a._dims[ax] >= 8
                and (packed or a._steps[ax] in (-1, 1))
                and target_step >= 8
                and size >= 256
                and kind != BOOL
            )
            if group_slices and kind == FLOAT:
                group_slices = nvarray_can_reorder_float_columns(
                    True, target_step, 1, target_step
                ) and (packed or not _cumulative_has_nan(a, size))
        nvarray_cumulative(
            <char*
            >a._storage.data + a._offset * _itemsize(a._storage.kind),
            <char*
            >result._storage.data + result._offset * _itemsize(kind),
            size,
            a._dims,
            a._steps,
            a._ndim,
            ax,
            target_step,
            flat_step,
            packed,
            group_slices,
            kind,
            a._storage.kind == BOOL,
            product,
        )
    if out is not None and result is not out:
        return _store_result(result, out, "unsafe", False)
    return result


def cumsum(value, axis=None, out=None, *, dtype=None):
    """Compute cumulative sums.

    `dtype` selects float, int, or bool accumulation. With axis=None, flatten
    in C order. Boolean inputs accumulate as integers unless dtype is given.


    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.
    """
    return _cumulative(value, axis, dtype, out, False)


def cumprod(value, axis=None, out=None, *, dtype=None):
    """Compute cumulative products.

    `dtype` selects float, int, or bool accumulation. With axis=None, flatten
    in C order. Integer products wrap modulo 2**64.


    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.
    """
    return _cumulative(value, axis, dtype, out, True)


cdef nvarray _diff_last_2d(nvarray a, Py_ssize_t order):
    cdef nvarray result
    cdef Py_ssize_t i, j, n, offset
    cdef double *floats
    cdef double *float_out
    cdef int64_t *ints
    cdef int64_t *int_out
    cdef unsigned char *bools
    cdef unsigned char *bool_out
    cdef fexcept_t saved
    while order:
        n = a._dims[1] - 1 if a._dims[1] else 0
        result = _new_array((a._dims[0], n), a._storage.kind, False)
        if a._storage.kind == FLOAT:
            floats = <double*>a._storage.data
            float_out = <double*>result._storage.data
            _begin_float_errors(&saved)
            for i in range(a._dims[0]):
                offset = a._offset + i * a._steps[0]
                for j in range(n):
                    float_out[i * n + j] = (
                        floats[offset + (j + 1) * a._steps[1]]
                        - floats[offset + j * a._steps[1]]
                    )
            _finish_float_errors(&saved, 1, False, False)
        elif a._storage.kind == INT:
            ints = <int64_t*>a._storage.data
            int_out = <int64_t*>result._storage.data
            for i in range(a._dims[0]):
                offset = a._offset + i * a._steps[0]
                for j in range(n):
                    int_out[i * n + j] = <int64_t>(
                        <uint64_t
                        >ints[offset + (j + 1) * a._steps[1]] -
                        <uint64_t
                        >ints[offset + j * a._steps[1]]
                    )
        else:
            bools = <unsigned char*>a._storage.data
            bool_out = <unsigned char*>result._storage.data
            for i in range(a._dims[0]):
                offset = a._offset + i * a._steps[0]
                for j in range(n):
                    bool_out[i * n + j] = (
                        bools[offset + (j + 1) * a._steps[1]] != 0
                    ) != (bools[offset + j * a._steps[1]] != 0)
        a = result
        order -= 1
    return a


cdef inline bint _diff_direct_float_boundary(object value) noexcept:
    return (
        value is _ARG_MISSING
        or type(value) is float
        or type(value) is bool
        or type(value) is int
        and -9007199254740992 <= value <= 9007199254740992
    )


cdef nvarray _diff_float_scalar_boundaries(
    nvarray a,
    Py_ssize_t order,
    object prepend,
    object append,
):
    cdef Py_ssize_t rows = a._dims[0], columns = a._dims[1]
    cdef Py_ssize_t row, column, step = a._steps[1]
    cdef bint has_start = prepend is not _ARG_MISSING
    cdef bint has_stop = append is not _ARG_MISSING
    cdef Py_ssize_t width = columns - 1 + has_start + has_stop
    cdef double start = <double>prepend if has_start else 0.0
    cdef double stop = <double>append if has_stop else 0.0
    cdef nvarray result = _new_array((rows, width), FLOAT, False)
    cdef double *input_row = <double*>a._storage.data + a._offset
    cdef double *output_row = <double*>result._storage.data
    cdef fexcept_t saved
    _begin_float_errors(&saved)
    for row in range(rows):
        if has_start:
            output_row[0] = input_row[0] - start
        for column in range(columns - 1):
            output_row[column + has_start] = (
                input_row[(column + 1) * step] - input_row[column * step]
            )
        if has_stop:
            output_row[width - 1] = stop - input_row[(columns - 1) * step]
        if row + 1 < rows:
            input_row += a._steps[0]
            output_row += width
    _finish_float_errors(&saved, 1, False, False)
    return _diff_last_2d(result, order - 1)


def diff(value, n=1, axis=-1, prepend=_ARG_MISSING, append=_ARG_MISSING):
    """Compute `n` successive differences along an axis.

    Scalar boundaries expand along the selected axis. Array boundaries must
    match every other dimension. With n=0, return the input unchanged.
    """
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t order = operator.index(n), ax
    cdef nvarray earlier, later
    cdef tuple dimensions
    cdef Py_ssize_t length
    if _is_scalar_input(value):
        raise ValueError("diff requires an array of at least one dimension")
    if order < 0:
        raise ValueError("order must be non-negative")
    ax = _axis_index(axis, a._ndim)
    if order == 0:
        return a
    if (
        type(a) is nvarray
        and a._ndim == 2
        and ax == 1
        and a._storage.kind == FLOAT
        and 0 < a._dims[1] < PY_SSIZE_T_MAX - 1
        and a._dims[0] > 0
        and (prepend is not _ARG_MISSING or append is not _ARG_MISSING)
        and _diff_direct_float_boundary(prepend)
        and _diff_direct_float_boundary(append)
        and a._dims[0] <= (PY_SSIZE_T_MAX // 8) // (a._dims[1] + 2)
    ):
        return _diff_float_scalar_boundaries(a, order, prepend, append)
    pieces = []
    for boundary in (prepend, append):
        if boundary is _ARG_MISSING:
            pieces.append(None)
        elif _is_scalar_input(boundary):
            dimensions = a._shape[:ax] + (1,) + a._shape[ax + 1 :]
            pieces.append(full(dimensions, boundary))
        else:
            pieces.append(_as_array(boundary))
    if pieces[0] is not None or pieces[1] is not None:
        a = concatenate(
            ([pieces[0]] if pieces[0] is not None else [])
            + [a]
            + ([pieces[1]] if pieces[1] is not None else []),
            axis=ax,
        )
    if a._ndim == 2 and ax == 1:
        return _diff_last_2d(a, order)
    if order == 1 and a._ndim == 1:
        length = a._dims[0] - 1 if a._dims[0] else 0
        earlier = _view(a, (length,), a._strides, a._offset)
        later = _view(
            a,
            (length,),
            a._strides,
            a._offset + a._steps[0] if length else a._offset,
        )
        return _binary(later, earlier, 11 if a._storage.kind == BOOL else 1)
    for _ in range(order):
        length = a._dims[ax] - 1 if a._dims[ax] else 0
        dimensions = a._shape[:ax] + (length,) + a._shape[ax + 1 :]
        earlier = _view(a, dimensions, a._strides, a._offset)
        later = _view(
            a,
            dimensions,
            a._strides,
            a._offset + a._steps[ax] if length else a._offset,
        )
        a = _binary(later, earlier, 11 if a._storage.kind == BOOL else 1)
    return a


def diagonal(value, offset=0, axis1=0, axis2=1):
    """Return a read-only view of a diagonal.

    Return a read-only shared diagonal view along two axes."""
    cdef nvarray a = _as_array(value)
    cdef _Storage shared
    cdef nvarray result
    cdef Py_ssize_t k = offset if type(offset) is int else operator.index(offset)
    cdef Py_ssize_t ax1, ax2, start1, start2, length, base, step
    cdef Py_ssize_t remaining_rows, remaining_columns
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t strides[4]
    cdef Py_ssize_t i, count = 0
    if (
        a._ndim == 2
        and type(axis1) is int
        and axis1 == 0
        and type(axis2) is int
        and axis2 == 1
    ):
        if k <= -a._dims[0] or k >= a._dims[1]:
            length = 0
            base = 0
        else:
            start1 = -k if k < 0 else 0
            start2 = k if k > 0 else 0
            remaining_rows = a._dims[0] - start1
            remaining_columns = a._dims[1] - start2
            length = (
                remaining_rows
                if remaining_rows < remaining_columns
                else remaining_columns
            )
            base = start1 * a._steps[0] + start2 * a._steps[1] if length else 0
        shared = _readonly_array_storage(a)
        step = a._steps[0] + a._steps[1]
        result = nvarray.__new__(nvarray)
        result._use_external_storage(shared)
        result._shape = (length,)
        result._strides = (step,)
        result._ndim = 1
        result._dims[0] = length
        result._steps[0] = step
        result._offset = base
        return result
    ax1 = _axis_index(axis1, a._ndim)
    ax2 = _axis_index(axis2, a._ndim)
    if ax1 == ax2:
        raise ValueError("axis1 and axis2 cannot be the same")
    if k <= -a._dims[ax1] or k >= a._dims[ax2]:
        start1 = start2 = 0
        length = 0
    else:
        start1 = -k if k < 0 else 0
        start2 = k if k > 0 else 0
        length = builtins.min(a._dims[ax1] - start1, a._dims[ax2] - start2)
    for i in range(a._ndim):
        if i != ax1 and i != ax2:
            dimensions[count] = a._dims[i]
            strides[count] = a._steps[i]
            count += 1
    dimensions[count] = length
    strides[count] = a._steps[ax1] + a._steps[ax2]
    shared = _readonly_array_storage(a)
    base = start1 * a._steps[ax1] + start2 * a._steps[ax2] if length else 0
    return _external_view(
        shared,
        _layout_tuple(dimensions, count + 1),
        _layout_tuple(strides, count + 1),
        base,
    )


def diag(value, k=0):
    """Extract or construct a diagonal.

    Construct a diagonal matrix from a vector or view a matrix diagonal."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result
    cdef Py_ssize_t offset = operator.index(k), side, i, start
    cdef double *float_source
    cdef double *float_target
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if a._ndim == 2:
        return diagonal(a, offset)
    if a._ndim != 1 or _is_scalar_input(value):
        raise ValueError("input must be one- or two-dimensional")
    if offset == -PY_SSIZE_T_MAX - 1:
        raise OverflowError("array is too large")
    if builtins.abs(offset) > PY_SSIZE_T_MAX - a._dims[0]:
        raise OverflowError("array is too large")
    side = a._dims[0] + builtins.abs(offset)
    result = _new_array((side, side), a._storage.kind)
    start = offset if offset >= 0 else -offset * side
    if a._storage.kind == FLOAT:
        float_source = <double*>a._storage.data + a._offset
        float_target = <double*>result._storage.data
        for i in range(a._dims[0]):
            float_target[start + i * (side + 1)] = float_source[i * a._steps[0]]
    elif a._storage.kind == INT:
        int_source = <int64_t*>a._storage.data + a._offset
        int_target = <int64_t*>result._storage.data
        for i in range(a._dims[0]):
            int_target[start + i * (side + 1)] = int_source[i * a._steps[0]]
    else:
        bool_source = <unsigned char*>a._storage.data + a._offset
        bool_target = <unsigned char*>result._storage.data
        for i in range(a._dims[0]):
            bool_target[start + i * (side + 1)] = bool_source[i * a._steps[0]] != 0
    return result


def diagflat(value, k=0):
    """Construct a diagonal matrix from flattened values."""
    return diag(_as_array(value).ravel(), k)


cdef object _batched_float_trace(nvarray a, object out):
    cdef nvarray result
    cdef Py_ssize_t rows = a._dims[0], length = min(a._dims[1], a._dims[2])
    cdef Py_ssize_t row, diagonal_step = a._steps[1] + a._steps[2]
    cdef double *source
    cdef double *target
    if out is None:
        result = _new_array((rows,), FLOAT, False)
    else:
        if type(out) is not nvarray:
            return _ARG_MISSING
        result = out
        if (
            result._ndim != 1
            or result._dims[0] != rows
            or result._storage.kind != FLOAT
            or result._storage.readonly
            or not _is_contiguous(result)
            or _strided_storage_overlaps_output(a, result, rows)
        ):
            return _ARG_MISSING
    if rows:
        target = <double*>result._storage.data + result._offset
        if length == 0:
            memset(target, 0, rows * sizeof(double))
        else:
            source = <double*>a._storage.data + a._offset
            for row in range(rows):
                target[row] = _strided_sum_float(
                    source + row * a._steps[0], length, diagonal_step
                )
    return result


def trace(value, offset=0, axis1=0, axis2=1, *, dtype=None, out=None):
    """Sum a diagonal along the specified axes.

    `dtype` selects accumulation. `out` requires the exact result shape.
    """
    cdef nvarray a
    cdef Py_ssize_t length
    if (
        type(value) is nvarray
        and dtype is None
        and type(offset) is int
        and offset == 0
        and type(axis1) is int
        and type(axis2) is int
        and axis1 == 1
        and axis2 == 2
    ):
        a = value
        if a._ndim == 3 and a._storage.kind == FLOAT and _is_contiguous(a):
            direct = _batched_float_trace(a, out)
            if direct is not _ARG_MISSING:
                return direct
    if out is not None:
        return _store_result(
            trace(value, offset, axis1, axis2, dtype=dtype), out, "unsafe", False
        )
    if dtype is not None:
        return sum(diagonal(value, offset, axis1, axis2), axis=-1, dtype=dtype)
    if (
        type(value) is nvarray
        and type(offset) is int
        and offset == 0
        and type(axis1) is int
        and axis1 == 0
        and type(axis2) is int
        and axis2 == 1
    ):
        a = value
        if a._ndim == 2:
            length = a._dims[0] if a._dims[0] < a._dims[1] else a._dims[1]
            return _reduce(
                _view(a, (length,), (a._steps[0] + a._steps[1],), a._offset),
                -1,
                False,
                0,
            )
    return _reduce(diagonal(value, offset, axis1, axis2), -1, False, 0)


cdef inline void _copy_normalized_span(
    char *source, char *target, Py_ssize_t length, Py_ssize_t step, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t i
    if width == 1:
        for i in range(length):
            target[i] = source[i * step] != 0
    elif step == -1 and length >= 16:
        _copy_reversed_bytes(source, target, length, width)
    else:
        _copy_strided_bytes(source, target, length, step, width)


cdef void _tile_axis(
    nvarray a,
    nvarray result,
    char *source,
    char *target,
    Py_ssize_t axis,
    Py_ssize_t leading,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t source_axis = axis - leading
    cdef Py_ssize_t count = 1
    cdef Py_ssize_t step = 0
    cdef Py_ssize_t span = result._steps[axis] * width
    cdef Py_ssize_t i
    if source_axis >= 0:
        count = a._dims[source_axis]
        step = a._steps[source_axis]
    if axis == result._ndim - 1:
        _copy_normalized_span(source, target, count, step, width)
    else:
        for i in range(count):
            _tile_axis(
                a,
                result,
                source + i * step * width,
                target + i * span,
                axis + 1,
                leading,
                width,
            )
    _repeat_written_prefix(target, count * span, result._dims[axis] * span)


cdef inline void _copy_repeated_dense_rows(
    const char *source,
    char *target,
    Py_ssize_t rows,
    Py_ssize_t row_bytes,
    Py_ssize_t across,
    Py_ssize_t blocks,
) noexcept:
    cdef Py_ssize_t row, repeat, block
    cdef Py_ssize_t output_stride = row_bytes * across
    cdef Py_ssize_t output_block = rows * output_stride
    cdef const char *input_row
    cdef char *output_row
    if across == 1:
        memcpy(target, source, output_block)
    elif blocks > 1 and row_bytes >= 512:
        for row in range(rows):
            input_row = source + row * row_bytes
            for block in range(blocks):
                output_row = target + block * output_block + row * output_stride
                for repeat in range(across):
                    memcpy(output_row + repeat * row_bytes, input_row, row_bytes)
        return
    else:
        for row in range(rows):
            input_row = source + row * row_bytes
            output_row = target + row * output_stride
            for repeat in range(across):
                memcpy(output_row + repeat * row_bytes, input_row, row_bytes)
    _repeat_written_prefix(target, output_block, output_block * blocks)


def tile(value, reps):
    """Repeat an array according to `reps`."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result
    cdef tuple repeats, dimensions
    cdef Py_ssize_t length, count, width
    cdef int row_overflow, column_overflow
    cdef int64_t row_repeats, column_repeats
    cdef char *source
    cdef char *target
    if a._ndim == 1 and a._dims[0] and type(reps) is int:
        count = reps
        if count < 0:
            raise ValueError("negative dimensions are not allowed")
        length = a._dims[0]
        if count > PY_SSIZE_T_MAX // length:
            raise OverflowError("array is too large")
        result = _new_array((length * count,), a._storage.kind, False)
        if count == 0:
            return result
        width = _itemsize(a._storage.kind)
        source = <char*>a._storage.data + a._offset * width
        target = <char*>result._storage.data
        _copy_normalized_span(source, target, length, a._steps[0], width)
        _repeat_written_prefix(target, length * width, length * count * width)
        return result
    if (
        a._ndim == 2
        and a._dims[0]
        and a._dims[1]
        and a._storage.kind != BOOL
        and type(reps) is tuple
        and len(reps) == 2
        and type(reps[0]) is int
        and type(reps[1]) is int
        and _is_contiguous(a)
    ):
        row_repeats = PyLong_AsLongLongAndOverflow(reps[0], &row_overflow)
        column_repeats = PyLong_AsLongLongAndOverflow(reps[1], &column_overflow)
        if (
            not row_overflow
            and not column_overflow
            and 0 <= row_repeats <= 4
            and 0 <= column_repeats <= 4
            and row_repeats <= PY_SSIZE_T_MAX // a._dims[0]
            and column_repeats <= PY_SSIZE_T_MAX // a._dims[1]
        ):
            result = _new_array(
                (a._dims[0] * row_repeats, a._dims[1] * column_repeats),
                a._storage.kind,
                False,
            )
            if row_repeats and column_repeats:
                _copy_repeated_dense_rows(
                    <char*>a._storage.data + a._offset * 8, <char*>result._storage.data,
                    a._dims[0],
                    a._dims[1] * 8,
                    column_repeats,
                    row_repeats,
                )
            return result
    repeats = tuple(
        operator.index(repeat)
        for repeat in (reps if isinstance(reps, (tuple, list)) else (reps,))
    )
    if builtins.any(repeat < 0 for repeat in repeats):
        raise ValueError("negative dimensions are not allowed")
    if len(repeats) > 4:
        raise ValueError("arrays support at most four dimensions")
    dimensions = (1,) * builtins.max(0, len(repeats) - a._ndim) + a._shape
    repeats = (1,) * (len(dimensions) - len(repeats)) + repeats
    result = _new_array(
        tuple(dim * repeat for dim, repeat in zip(dimensions, repeats)),
        a._storage.kind,
        False,
    )
    if _array_size(result):
        width = _itemsize(a._storage.kind)
        _tile_axis(
            a,
            result,
            <char*
            >a._storage.data + a._offset * width,
            <char*
            >result._storage.data,
            0,
            result._ndim - a._ndim,
            width,
        )
    return result


cdef extern from *:
    """
    #include <cstring>

    template<int fixed_count>
    static inline void nvarray_repeat_numeric_words(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t step, Py_ssize_t count
    ) noexcept {
        if (fixed_count) count = fixed_count;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t word;
            std::memcpy(&word, source + 8 * (i * step), sizeof(word));
            for (Py_ssize_t slot = 0; slot < count; ++slot)
                std::memcpy(target + slot * sizeof(word), &word, sizeof(word));
            target += count * sizeof(word);
        }
    }

    static void nvarray_repeat_uniform_words(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t step, Py_ssize_t count
    ) noexcept {
        switch (count) {
            case 2:
                nvarray_repeat_numeric_words<2>(source, target, size, step, count);
                break;
            case 3:
                nvarray_repeat_numeric_words<3>(source, target, size, step, count);
                break;
            case 4:
                nvarray_repeat_numeric_words<4>(source, target, size, step, count);
                break;
            default:
                nvarray_repeat_numeric_words<0>(source, target, size, step, count);
                break;
        }
    }

    static void nvarray_repeat_boolean_twice(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        for (Py_ssize_t i = 0; i < size; ++i) {
            const char value = source[i * step] != 0;
            target[2 * i] = value;
            target[2 * i + 1] = value;
        }
    }

    static void nvarray_repeat_boolean_span(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t step,
        const int64_t *counts, Py_ssize_t count_step
    ) noexcept {
        if (count_step == 0 && counts[0] == 2) {
            nvarray_repeat_boolean_twice(source, target, size, step);
            return;
        }
        for (Py_ssize_t i = 0; i < size; ++i) {
            const Py_ssize_t count = counts[i * count_step];
            if (!count) continue;
            const char value = source[i * step] != 0;
            if (count <= 3) {
                target[0] = value;
                if (count >= 2) target[1] = value;
                if (count == 3) target[2] = value;
            } else {
                std::memset(target, value, count);
            }
            target += count;
        }
    }
    """
    void nvarray_repeat_uniform_words(
        const char *source,
        char *target,
        Py_ssize_t size,
        Py_ssize_t step,
        Py_ssize_t count,
    ) noexcept
    void nvarray_repeat_boolean_span(
        const char *source,
        char *target,
        Py_ssize_t size,
        Py_ssize_t step,
        const int64_t *counts,
        Py_ssize_t count_step,
    ) noexcept


cdef void _repeat_axis_blocks(
    nvarray a,
    nvarray result,
    char *source,
    char *target,
    Py_ssize_t axis,
    Py_ssize_t repeated_axis,
    const int64_t *counts,
    Py_ssize_t count_step,
    Py_ssize_t width,
    bint contiguous,
) noexcept:
    cdef Py_ssize_t i, count, bytes_to_write
    cdef Py_ssize_t input_step = a._steps[axis] * width
    cdef Py_ssize_t inner = result._steps[axis]
    cdef Py_ssize_t span = inner * width
    if axis < repeated_axis:
        for i in range(a._dims[axis]):
            _repeat_axis_blocks(
                a,
                result,
                source + i * input_step,
                target + i * span,
                axis + 1,
                repeated_axis,
                counts,
                count_step,
                width,
                contiguous,
            )
        return
    if axis == a._ndim - 1:
        if width == 1:
            nvarray_repeat_boolean_span(
                source, target, a._dims[axis], input_step, counts, count_step
            )
            return
        if count_step == 0:
            nvarray_repeat_uniform_words(
                source, target, a._dims[axis], a._steps[axis], counts[0]
            )
            return
    for i in range(a._dims[axis]):
        count = counts[i * count_step]
        if count:
            if contiguous or axis == a._ndim - 1:
                _copy_normalized_span(source + i * input_step, target, inner, 1, width)
            else:
                _tile_axis(
                    a, result, source + i * input_step, target, axis + 1, 0, width
                )
            bytes_to_write = count * span
            _repeat_written_prefix(target, span, bytes_to_write)
            target += bytes_to_write


ctypedef fused _index_span_type:
    int64_t
    unsigned char


cdef inline int64_t _index_span_value(_index_span_type value) noexcept:
    if _index_span_type is int64_t:
        return value
    else:
        return value != 0


@cython.cdivision(True)
cdef inline Py_ssize_t _normalize_axis_index(
    int64_t index, Py_ssize_t length, int mode
) noexcept:
    if mode == 1:
        if index < -length or index >= length:
            index %= length
        return index + length if index < 0 else index
    if mode == 2:
        return 0 if index < 0 else length - 1 if index >= length else index
    if index < 0:
        index += length
    return index if 0 <= index < length else -1


cdef Py_ssize_t _read_repeat_counts(
    const _index_span_type *source,
    Py_ssize_t length,
    Py_ssize_t step,
    int64_t *counts,
) except -1:
    cdef Py_ssize_t i, total = 0
    cdef int64_t count
    for i in range(length):
        count = _index_span_value(source[i * step])
        if count < 0:
            raise ValueError("repeats may not be negative")
        if count > PY_SSIZE_T_MAX - total:
            raise OverflowError("array is too large")
        counts[i] = count
        total += <Py_ssize_t>count
    return total


cdef Py_ssize_t _read_numpy_repeat_counts(
    object value,
    Py_ssize_t length,
    int64_t *counts,
) except -2:
    cdef Py_buffer buffer
    PyObject_GetBuffer(value, &buffer, PyBUF_STRIDES | PyBUF_FORMAT)
    try:
        if (
            buffer.ndim == 1
            and _native_buffer_kind(&buffer) == INT
            and <uintptr_t>buffer.buf % sizeof(int64_t) == 0
            and buffer.strides[0] % sizeof(int64_t) == 0
        ):
            return _read_repeat_counts(
                <int64_t*>buffer.buf,
                length,
                buffer.strides[0] // <Py_ssize_t>sizeof(int64_t),
                counts,
            )
        return -1
    finally:
        PyBuffer_Release(&buffer)


cdef void _repeat_short_boolean_rows(
    nvarray source,
    nvarray result,
    const int64_t *counts,
    Py_ssize_t rows,
) noexcept:
    cdef Py_ssize_t positions[256]
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t axis = source._ndim - 1, position = 0, offset = source._offset
    cdef Py_ssize_t row, i, j, step = source._steps[axis]
    cdef Py_ssize_t columns = result._dims[axis]
    cdef char *data = <char*>source._storage.data
    cdef char *target = <char*>result._storage.data
    for i in range(source._dims[axis]):
        for j in range(counts[i]):
            positions[position] = i * step
            position += 1
    for i in range(axis):
        coordinates[i] = 0
    for row in range(rows):
        for i in range(columns):
            target[i] = data[offset + positions[i]] != 0
        target += columns
        if row + 1 < rows:
            offset = _next_strided_row(source, offset, coordinates, axis)


@cython.cdivision(True)
cdef nvarray _repeat_native_vector_counts(nvarray a, nvarray counts):
    cdef Py_ssize_t length = a._dims[0]
    cdef Py_ssize_t count_step = counts._steps[0], step = a._steps[0]
    cdef Py_ssize_t total = 0, i = 0, j, max_count = 0, remaining
    cdef int64_t count
    cdef const int64_t *count_data = <const int64_t*>counts._storage.data + counts._offset
    cdef const char *source = <const char*>a._storage.data + a._offset * 8
    cdef char *target
    cdef uint64_t value
    cdef nvarray result
    for i in range(length):
        count = count_data[i * count_step]
        if count < 0:
            raise ValueError("repeats may not be negative")
        if count > PY_SSIZE_T_MAX - total:
            raise OverflowError("array is too large")
        total += count
        if count > max_count:
            max_count = count
    result = _new_vector((total,), total, a._storage.kind, False)
    target = <char*>result._storage.data
    remaining = total
    i = 0
    if 0 < max_count <= 3:
        # Overwrite only inside the allocated result. Extra copies are
        # replaced by later values; this avoids branches on short counts.
        while i < length and remaining >= 3:
            count = count_data[i * count_step]
            memcpy(&value, source + i * step * 8, 8)
            memcpy(target, &value, 8)
            memcpy(target + 8, &value, 8)
            memcpy(target + 16, &value, 8)
            target += count * 8
            remaining -= count
            i += 1
    for i in range(i, length):
        count = count_data[i * count_step]
        if count:
            memcpy(&value, source + i * step * 8, 8)
            j = 0
            while j + 2 <= count:
                memcpy(target, &value, 8)
                memcpy(target + 8, &value, 8)
                target += 16
                j += 2
            if j < count:
                memcpy(target, &value, 8)
                target += 8
    return result


def repeat(value, repeats, axis=None):
    """Repeat array elements.

    Repeat elements along an axis, or in flattened order if axis is None."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result, native_counts = None, count_storage
    cdef Py_ssize_t ax, i, j, count, total = 0, length, offset
    cdef tuple dimensions
    cdef Py_ssize_t count_length, used_counts, count_step = 1, width
    cdef int64_t *counts
    cdef int64_t single_count = 0
    cdef int64_t short_counts[64]
    cdef bint native_counts_read = False
    cdef int count_overflow
    cdef int64_t raw_count
    cdef object count_value
    cdef double *float_source
    cdef double *float_target
    cdef double float_value
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef int64_t int_value
    if (
        a._ndim == 2
        and a._dims[0]
        and a._dims[1]
        and a._storage.kind != BOOL
        and type(axis) is int
        and axis in (0, -2)
        and type(repeats) is int
        and _is_contiguous(a)
    ):
        raw_count = PyLong_AsLongLongAndOverflow(repeats, &count_overflow)
        if (
            not count_overflow
            and 0 <= raw_count <= 8
            and raw_count <= PY_SSIZE_T_MAX // a._dims[0]
        ):
            count = <Py_ssize_t>raw_count
            result = _new_array(
                (a._dims[0] * count, a._shape[1]), a._storage.kind, False
            )
            if count:
                _copy_repeated_dense_rows(
                    <char*>a._storage.data + a._offset * 8, <char*>result._storage.data,
                    a._dims[0],
                    a._dims[1] * 8,
                    count,
                    1,
                )
            return result
    if (
        a._ndim == 1
        and a._dims[0]
        and type(repeats) is int
        and (axis is None or (type(axis) is int and axis in (0, -1)))
    ):
        count = repeats
        if count < 0:
            raise ValueError("repeats may not be negative")
        length = a._dims[0]
        if count > PY_SSIZE_T_MAX // length:
            raise OverflowError("array is too large")
        if count == 1 and a._storage.kind != BOOL:
            return _copy_array(a)
        result = _new_array((length * count,), a._storage.kind, False)
        if count == 0:
            return result
        offset = a._offset
        if a._storage.kind != BOOL:
            nvarray_repeat_uniform_words(
                <const char*>a._storage.data + offset * 8, <char*>result._storage.data,
                length,
                a._steps[0],
                count,
            )
            return result
        single_count = count
        nvarray_repeat_boolean_span(
            <const char*>a._storage.data + offset, <char*>result._storage.data,
            length,
            a._steps[0],
            &single_count,
            0,
        )
        return result
    if (
        a._ndim == 1
        and a._storage.kind != BOOL
        and a._dims[0] > 1
        and type(repeats) is nvarray
        and (<nvarray>repeats)._ndim == 1
        and (<nvarray>repeats)._storage.kind == INT
        and (<nvarray>repeats)._dims[0] == a._dims[0]
        and (axis is None or (type(axis) is int and axis in (0, -1)))
    ):
        return _repeat_native_vector_counts(a, <nvarray>repeats)
    if axis is None:
        a = a.ravel()
        ax = 0
    else:
        ax = _axis_index(axis, a._ndim)
    width = a._dims[ax]
    if isinstance(repeats, nvarray):
        native_counts = repeats
        if native_counts._ndim != 1 or native_counts._storage.kind not in (INT, BOOL):
            raise TypeError("repeats must be integers")
        count_length = native_counts._dims[0]
    elif isinstance(repeats, (tuple, list)) or getattr(repeats, "ndim", 0) == 1:
        count_length = len(repeats)
    else:
        repeats = (operator.index(repeats),)
        count_length = 1
    if count_length != 1 and count_length != width:
        raise ValueError("repeats do not match the axis length")
    if count_length == 1:
        counts = &single_count
    elif count_length <= 64:
        counts = short_counts
    else:
        count_storage = _new_array((min(count_length, width),), INT, False)
        counts = <int64_t*>count_storage._storage.data
    used_counts = min(count_length, width)
    if native_counts is None and _is_exact_numpy_ndarray(repeats):
        total = _read_numpy_repeat_counts(repeats, used_counts, counts)
        native_counts_read = total >= 0
        if not native_counts_read:
            total = 0
    if native_counts is None and not native_counts_read:
        for i in range(used_counts):
            count_value = repeats[i]
            if type(count_value) is int:
                count = count_value
            else:
                count = operator.index(count_value)
            if count < 0:
                raise ValueError("repeats may not be negative")
            if count > PY_SSIZE_T_MAX - total:
                raise OverflowError("array is too large")
            counts[i] = count
            total += count
    elif native_counts is not None and native_counts._storage.kind == INT:
        total = _read_repeat_counts(
            <int64_t*>native_counts._storage.data + native_counts._offset,
            used_counts,
            native_counts._steps[0],
            counts,
        )
    elif native_counts is not None:
        total = _read_repeat_counts(
            <unsigned char*>native_counts._storage.data + native_counts._offset,
            used_counts,
            native_counts._steps[0],
            counts,
        )
    if count_length == 1:
        count_step = 0
        with cython.cdivision(True):
            if width and total > PY_SSIZE_T_MAX // width:
                raise OverflowError("array is too large")
        total *= width
    if type(a) is nvarray and a._storage.kind != BOOL and single_count == 1:
        return _copy_array(a)
    dimensions = a._shape[:ax] + (total,) + a._shape[ax + 1 :]
    result = _new_array(dimensions, a._storage.kind, False)
    if a._ndim == 1:
        offset = a._offset
        if count_step == 0 and total and a._storage.kind != BOOL:
            nvarray_repeat_uniform_words(
                <const char*>a._storage.data + offset * 8, <char*>result._storage.data,
                width,
                a._steps[0],
                single_count,
            )
            return result
        if a._storage.kind == FLOAT:
            float_source = <double*>a._storage.data
            float_target = <double*>result._storage.data
            for i in range(width):
                count = counts[i * count_step]
                if count:
                    float_value = float_source[offset + i * a._steps[0]]
                    j = 0
                    while j + 2 <= count:
                        float_target[0] = float_value
                        float_target[1] = float_value
                        float_target += 2
                        j += 2
                    if j < count:
                        float_target[0] = float_value
                        float_target += 1
        elif a._storage.kind == INT:
            int_source = <int64_t*>a._storage.data
            int_target = <int64_t*>result._storage.data
            for i in range(width):
                count = counts[i * count_step]
                if count:
                    int_value = int_source[offset + i * a._steps[0]]
                    j = 0
                    while j + 2 <= count:
                        int_target[0] = int_value
                        int_target[1] = int_value
                        int_target += 2
                        j += 2
                    if j < count:
                        int_target[0] = int_value
                        int_target += 1
        else:
            nvarray_repeat_boolean_span(
                <const char*>a._storage.data + offset, <char*>result._storage.data,
                width,
                a._steps[0],
                counts,
                count_step,
            )
        return result
    if _array_size(result):
        length = _itemsize(a._storage.kind)
        if (
            length == 1
            and ax == a._ndim - 1
            and count_step == 1
            and total <= 256
            and _array_size(a) // width >= 4
        ):
            _repeat_short_boolean_rows(a, result, counts, _array_size(a) // width)
        elif (
            length == 8 and ax == a._ndim - 1 and count_step == 0 and _is_contiguous(a)
        ):
            nvarray_repeat_uniform_words(
                <char*>a._storage.data + a._offset * 8, <char*>result._storage.data,
                _array_size(a),
                1,
                single_count,
            )
        else:
            _repeat_axis_blocks(
                a,
                result,
                <char*
                >a._storage.data + a._offset * length,
                <char*
                >result._storage.data,
                0,
                ax,
                counts,
                count_step,
                length,
                _is_contiguous(a),
            )
    return result


cdef nvarray _take_short_columns(
    object value, object indices, object axis, object mode, object out
):
    cdef nvarray source, output, index_array = None
    cdef Py_ssize_t rows, count, j, n, index_step = 0
    cdef int64_t raw, first, second, third
    cdef int64_t offsets[64]
    cdef const int64_t *index_values = NULL
    cdef int overflow, mode_code
    cdef object index
    if (
        type(value) is not nvarray
        or type(axis) is not int
        or axis not in (1, -1)
        or type(mode) is not str
    ):
        return None
    if type(indices) is nvarray:
        index_array = indices
        if index_array._ndim != 1 or index_array._storage.kind != INT:
            return None
        count = index_array._dims[0]
    elif type(indices) in (list, tuple):
        count = len(indices)
    else:
        return None
    if not 1 <= count <= 64:
        return None
    if index_array is not None:
        index_values = <const int64_t*>index_array._storage.data + index_array._offset
        index_step = index_array._steps[0]
    if mode == "raise":
        mode_code = 0
    elif mode == "wrap":
        mode_code = 1
    elif mode == "clip":
        mode_code = 2
    else:
        return None
    source = value
    if source._ndim != 2 or (source._storage.kind == BOOL and out is not None):
        return None
    rows, n = source._dims[0], source._dims[1]
    if not rows or not n:
        return None
    if out is not None:
        if type(out) is not nvarray:
            return None
        output = out
        if (
            output._ndim != 2
            or output._dims[0] != rows
            or output._dims[1] != count
            or output._storage.kind != source._storage.kind
            or output._storage.readonly
            or not _is_contiguous(output)
            or _strided_storage_overlaps_output(source, output, rows * count)
        ):
            return None
    if (
        index_values != NULL
        and count == 3
        and mode_code == 0
        and source._storage.kind == BOOL
    ):
        first = index_values[0]
        second = index_values[index_step]
        third = index_values[2 * index_step]
        if first < 0:
            first += n
        if second < 0:
            second += n
        if third < 0:
            third += n
        if (
            <uint64_t>first >= <uint64_t>n
            or <uint64_t>second >= <uint64_t>n
            or <uint64_t>third >= <uint64_t>n
        ):
            return None
        offsets[0] = first * source._steps[1]
        offsets[1] = second * source._steps[1]
        offsets[2] = third * source._steps[1]
    else:
        for j in range(count):
            if index_values != NULL:
                raw = index_values[j * index_step]
            else:
                index = indices[j]
                if type(index) is not int:
                    return None
                raw = PyLong_AsLongLongAndOverflow(index, &overflow)
                if overflow:
                    return None
            if mode_code == 1:
                raw %= n
            elif mode_code == 2:
                raw = 0 if raw < 0 else n - 1 if raw >= n else raw
            elif raw < -n or raw >= n:
                return None
            elif raw < 0:
                raw += n
            offsets[j] = raw * source._steps[1]
    if out is None:
        if source._storage.kind == BOOL and count == 3 and rows <= PY_SSIZE_T_MAX // 3:
            output = nvarray.__new__(nvarray)
            output._shape = (source._shape[0], 3)
            output._strides = (3, 1)
            output._ndim = 2
            output._dims[0] = rows
            output._dims[1] = 3
            output._steps[0] = 3
            output._steps[1] = 1
            output._allocate_owned_storage(rows * 3, BOOL, False)
        else:
            output = _new_array((rows, count), source._storage.kind, False)
    if source._storage.kind == BOOL:
        _copy_bool_columns(
            <const char*>source._storage.data, <char*>output._storage.data,
            rows,
            count,
            source._offset,
            source._steps[0],
            offsets,
        )
    else:
        _copy_wide_columns(
            <const char*
            >source._storage.data,
            <char*
            >output._storage.data + output._offset * sizeof(int64_t),
            rows,
            count,
            source._offset,
            source._steps[0],
            offsets,
        )
    return output


cdef Py_ssize_t _take_consecutive_prefix(
    const int64_t *indices, Py_ssize_t size, int64_t first
) noexcept:
    cdef Py_ssize_t i, lane, end = size & ~15
    cdef uint64_t mismatch
    for i in range(0, end, 16):
        mismatch = 0
        for lane in range(16):
            mismatch |= <uint64_t>(indices[i + lane] ^ (first + i + lane))
        if mismatch:
            return i
    for i in range(end, size):
        if indices[i] != first + i:
            return i
    return size


cdef extern from *:
    """
    static bool nvarray_take_word_row(
        const char *source, const int64_t *indices, char *target,
        Py_ssize_t count, Py_ssize_t length, Py_ssize_t source_step,
        Py_ssize_t index_step
    ) noexcept {
        const uint64_t extent = static_cast<uint64_t>(length);
        for (Py_ssize_t i = 0; i < count; ++i) {
            const int64_t raw = indices[i * index_step];
            const uint64_t item = static_cast<uint64_t>(raw) + (raw < 0 ? extent : 0);
            if (item >= extent) return false;
            memcpy(target + i * 8, source + static_cast<Py_ssize_t>(item) * source_step * 8, 8);
        }
        return true;
    }
    """
    bint nvarray_take_word_row(
        const char *source,
        const int64_t *indices,
        char *target,
        Py_ssize_t count,
        Py_ssize_t length,
        Py_ssize_t source_step,
        Py_ssize_t index_step,
    ) noexcept


@cython.cdivision(True)
cdef nvarray _take_vector_typed(
    nvarray a,
    nvarray indices,
    const _index_span_type *data,
    Py_ssize_t count,
    int mode,
    Py_ssize_t source_axis=0,
    tuple shape=None,
):
    cdef nvarray result = _new_array(
        indices._shape if shape is None else shape,
        a._storage.kind,
        False,
    )
    cdef Py_ssize_t length = a._dims[source_axis], source_step = a._steps[source_axis]
    cdef Py_ssize_t width = _itemsize(a._storage.kind)
    cdef const char *source = <char*>a._storage.data + a._offset * width
    cdef char *target = <char*>result._storage.data
    cdef Py_ssize_t last = indices._ndim - 1, inner, step, rows, row, column
    cdef Py_ssize_t offset = indices._offset, item, axis
    cdef Py_ssize_t coordinates[4]
    if not count:
        return result
    if _is_contiguous(indices):
        inner, step = count, 1
    else:
        while last > 0 and indices._dims[last] == 1:
            last -= 1
        inner, step = indices._dims[last], indices._steps[last]
    rows = count // inner
    for axis in range(last):
        coordinates[axis] = 0
    if _index_span_type is int64_t:
        if mode == 0 and width == 8 and count >= 64:
            for row in range(rows):
                if not nvarray_take_word_row(
                    source,
                    data + offset,
                    target,
                    inner,
                    length,
                    source_step,
                    step,
                ):
                    raise IndexError("index out of bounds")
                target += inner * 8
                if row + 1 < rows:
                    offset = _next_strided_row(indices, offset, coordinates, last)
            return result
    for row in range(rows):
        for column in range(inner):
            item = _normalize_axis_index(
                _index_span_value(data[offset + column * step]),
                length,
                mode,
            )
            if item < 0:
                raise IndexError("index out of bounds")
            if width == 8:
                memcpy(target, source + item * source_step * 8, 8)
            else:
                target[0] = source[item * source_step]
            target += width
        if row + 1 < rows:
            offset = _next_strided_row(indices, offset, coordinates, last)
    return result


@cython.cdivision(True)
cdef void _normalize_take_indices(
    nvarray indices,
    const _index_span_type *data,
    int64_t *target,
    Py_ssize_t count,
    Py_ssize_t length,
    int mode,
) except *:
    cdef Py_ssize_t last = indices._ndim - 1, inner, step, rows, row, column
    cdef Py_ssize_t offset = indices._offset, item
    cdef Py_ssize_t coordinates[4]
    if not count:
        return
    if _is_contiguous(indices):
        inner, step = count, 1
    else:
        while last > 0 and indices._dims[last] == 1:
            last -= 1
        inner, step = indices._dims[last], indices._steps[last]
    rows = count // inner
    for row in range(last):
        coordinates[row] = 0
    for row in range(rows):
        for column in range(inner):
            item = _normalize_axis_index(
                _index_span_value(data[offset + column * step]),
                length,
                mode,
            )
            if item < 0:
                raise IndexError("index out of bounds")
            target[column] = item
        target += inner
        if row + 1 < rows:
            offset = _next_strided_row(indices, offset, coordinates, last)


@cython.cdivision(True)
cdef nvarray _take_axis_array(
    nvarray a,
    nvarray indices,
    Py_ssize_t axis,
    Py_ssize_t count,
    int mode,
):
    cdef nvarray normalized
    cdef int64_t *items
    cdef Py_ssize_t length = a._dims[axis], step = a._steps[axis]
    cdef Py_ssize_t leading = indices._ndim - 1
    cdef Py_ssize_t width = _itemsize(a._storage.kind)
    cdef Py_ssize_t outer, i, j, suffix, span, size
    cdef bint packed_suffix
    cdef char *start = <char*>a._storage.data
    cdef char *source
    cdef char *target
    cdef nvarray result
    if (
        mode == 0
        and width == 8
        and count >= 64
        and indices._storage.kind == INT
        and a._ndim + leading <= 4
        and _array_size(a) == length
    ):
        return _take_vector_typed(
            a,
            indices, <int64_t*>indices._storage.data,
            count,
            mode,
            axis,
            a._shape[:axis] + indices._shape + a._shape[axis + 1 :],
        )
    normalized = _new_array(indices._shape, INT, False)
    items = <int64_t*>normalized._storage.data
    if indices._storage.kind == INT:
        _normalize_take_indices(
            indices, <int64_t*>indices._storage.data,
            items,
            count,
            length,
            mode,
        )
    else:
        _normalize_take_indices(
            indices, <unsigned char*>indices._storage.data,
            items,
            count,
            length,
            mode,
        )
    if a._ndim + leading > 4:
        raise IndexError("indexed result exceeds four dimensions")
    result = _new_array(
        a._shape[:axis] + indices._shape + a._shape[axis + 1 :],
        a._storage.kind,
        False,
    )
    size = _array_size(result)
    if not size:
        return result
    suffix = result._steps[axis + leading]
    span = suffix * width
    outer = size // (count * suffix)
    target = <char*>result._storage.data
    packed_suffix = _index_contiguous_suffix(a, axis + 1) == suffix
    for i in range(outer):
        source = start + a._linear_offset(i * length * suffix) * width
        if suffix == 1 and width == 8:
            for j in range(count):
                memcpy(target + j * 8, source + items[j] * step * 8, 8)
            target += count * 8
        elif suffix == 1:
            for j in range(count):
                target[j] = source[items[j] * step] != 0
            target += count
        elif packed_suffix:
            for j in range(count):
                _copy_normalized_span(
                    source + items[j] * step * width, target, suffix, 1, width
                )
                target += span
        else:
            for j in range(count):
                _tile_axis(
                    a,
                    result,
                    source + items[j] * step * width,
                    target,
                    axis + leading + 1,
                    leading,
                    width,
                )
                target += span
    return result


def take(value, indices, axis=None, mode="raise", *, out=None):
    """Gather elements along an axis.

    Select integer or Boolean indices along an axis, returning a copy.

    `mode` is `raise`, `wrap`, or `clip`. `out` must have the result
    shape; dtype conversion is permitted. Indices are validated before writing.
    """
    cdef nvarray direct = _take_short_columns(value, indices, axis, mode, out)
    if direct is not None:
        return direct
    if out is not None:
        return _store_result(
            take(value, indices, axis=axis, mode=mode), out, "unsafe", False
        )
    cdef nvarray a = _as_array(value), idx, normalized
    cdef Py_ssize_t ax, i, count, n, index, width, prefix
    cdef int64_t raw
    cdef int mode_code
    cdef int64_t *index_data
    cdef int64_t *integer_source
    cdef int64_t *integer_target
    cdef char *source_data
    cdef char *target_data
    cdef tuple index_prefix
    cdef object result
    if mode not in ("raise", "wrap", "clip"):
        raise ValueError("mode must be 'raise', 'wrap', or 'clip'")
    if axis is None:
        if a._ndim != 1 or type(a) is not nvarray:
            a = a.ravel()
        ax = 0
    else:
        ax = _axis_index(axis, a._ndim)
    n = a._dims[ax]
    if _is_scalar_input(indices):
        raw = operator.index(indices)
        if not n:
            raise IndexError("cannot take from an empty axis")
        if mode == "wrap":
            index = raw % n
        elif mode == "clip":
            index = 0 if raw < 0 else n - 1 if raw >= n else raw
        else:
            index = raw + n if raw < 0 else raw
            if index < 0 or index >= n:
                raise IndexError("index out of bounds")
        index_prefix = (slice(None),) * ax
        result = a[index_prefix + (index,)]
        return result.copy() if isinstance(result, nvarray) else result
    idx = _index_array(indices)
    if idx._storage.kind not in (INT, BOOL):
        raise TypeError("indices must be integers or Boolean")
    count = _array_size(idx)
    if count and not n:
        raise IndexError("cannot take from an empty axis")
    if (
        a._ndim == 2
        and ax == 1
        and a._dims[0]
        and idx._ndim == 1
        and (
            (type(a) is nvarray and type(mode) is str)
            or (idx._storage.kind == INT and mode == "raise")
        )
    ):
        mode_code = 0
        if type(a) is nvarray and type(mode) is str:
            mode_code = 1 if mode == "wrap" else 2 if mode == "clip" else 0
        if idx._storage.kind == INT:
            return _gather_columns_typed(
                a,
                idx, <int64_t*>idx._storage.data + idx._offset,
                0,
                1,
                a._dims[0],
                mode_code,
                True,
            )
        return _gather_columns_typed(
            a,
            idx, <unsigned char*>idx._storage.data + idx._offset,
            0,
            1,
            a._dims[0],
            mode_code,
            True,
        )
    if a._ndim == 1 and idx._storage.kind == INT and _is_contiguous(idx):
        mode_code = 1 if mode == "wrap" else 2 if mode == "clip" else 0
        result = _new_array(idx._shape, a._storage.kind, False)
        index_data = <int64_t*>idx._storage.data + idx._offset
        width = _itemsize(a._storage.kind)
        source_data = <char*>a._storage.data + a._offset * width
        target_data = <char*>(<nvarray>result)._storage.data
        if mode_code == 0 and a._storage.kind != BOOL:
            integer_source = <int64_t*>source_data
            integer_target = <int64_t*>target_data
            prefix = 0
            if (
                not NVARRAY_COMMON_KERNELS
                and count >= 64
                and a._steps[0] == 1
                and count <= n
            ):
                raw = index_data[0]
                if (0 <= raw <= n - count or -n <= raw <= -count) and index_data[
                    count - 1
                ] == raw + count - 1:
                    prefix = _take_consecutive_prefix(index_data, count, raw)
                    if prefix:
                        index = raw + n if raw < 0 else raw
                        memcpy(
                            integer_target,
                            integer_source + index,
                            prefix * sizeof(int64_t),
                        )
            for i in range(prefix, count):
                raw = index_data[i]
                if raw < -n or raw >= n:
                    raise IndexError("index out of bounds")
                index = raw + n if raw < 0 else raw
                memcpy(
                    integer_target + i,
                    integer_source + index * a._steps[0],
                    sizeof(int64_t),
                )
            return result
        for i in range(count):
            raw = index_data[i]
            if mode_code == 1:
                index = raw % n
            elif mode_code == 2:
                index = 0 if raw < 0 else n - 1 if raw >= n else raw
            else:
                if raw < -n or raw >= n:
                    raise IndexError("index out of bounds")
                index = raw + n if raw < 0 else raw
            if a._storage.kind == BOOL:
                target_data[i] = source_data[index * a._steps[0]] != 0
            else:
                memcpy(
                    target_data + i * width,
                    source_data + index * a._steps[0] * width,
                    width,
                )
        return result
    if a._ndim == 1 and type(a) is nvarray and type(mode) is str:
        mode_code = 1 if mode == "wrap" else 2 if mode == "clip" else 0
        if idx._storage.kind == INT:
            return _take_vector_typed(
                a, idx, <int64_t*>idx._storage.data, count, mode_code
            )
        return _take_vector_typed(
            a, idx, <unsigned char*>idx._storage.data, count, mode_code
        )
    if type(a) is nvarray and type(mode) is str:
        mode_code = 1 if mode == "wrap" else 2 if mode == "clip" else 0
        return _take_axis_array(a, idx, ax, count, mode_code)
    normalized = _new_array(idx._shape, INT, False)
    for i in range(count):
        raw = _read_int(idx._storage, idx._linear_offset(i))
        if mode == "wrap":
            index = raw % n
        elif mode == "clip":
            index = 0 if raw < 0 else n - 1 if raw >= n else raw
        else:
            index = raw + n if raw < 0 else raw
            if index < 0 or index >= n:
                raise IndexError("index out of bounds")
        _write_int(normalized._storage, i, index)
    if a._ndim == 2 and ax == 1 and a._dims[0] and idx._ndim == 1:
        return _gather_columns(a, (slice(None), normalized))
    index_prefix = (slice(None),) * ax
    return a[index_prefix + (normalized,)]


def array_split(value, indices_or_sections, axis=0):
    """Split an array into possibly unequal sections.

    Split an array along an axis, allowing unequal section sizes."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t ax = _axis_index(axis, a._ndim)
    cdef Py_ssize_t sections, i, quotient, remainder, start = 0, stop
    cdef list result = []
    cdef tuple prefix = (slice(None),) * ax
    cdef vector[Py_ssize_t] stops
    try:
        sections = operator.index(indices_or_sections)
    except TypeError:
        for item in indices_or_sections:
            stop = operator.index(item)
            stops.push_back(stop)
        for stop in stops:
            result.append(a[prefix + (slice(start, stop),)])
            start = stop
    else:
        if sections <= 0:
            raise ValueError("number of sections must be larger than zero")
        quotient, remainder = builtins.divmod(a._dims[ax], sections)
        for i in range(sections - 1):
            stop = start + quotient + (i < remainder)
            result.append(a[prefix + (slice(start, stop),)])
            start = stop
    result.append(a[prefix + (slice(start, a._dims[ax]),)])
    return result


def split(value, indices_or_sections, axis=0):
    """Split an array into equal sections or at indices.

    Split an array along an axis; integer sections must divide evenly."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t ax = _axis_index(axis, a._ndim)
    cdef Py_ssize_t sections
    try:
        sections = operator.index(indices_or_sections)
    except TypeError:
        pass
    else:
        if sections <= 0:
            raise ValueError("number of sections must be larger than zero")
        if a._dims[ax] % sections:
            raise ValueError("array split does not result in an equal division")
    return array_split(a, indices_or_sections, ax)

cdef extern from "_kernels/choose.h":
    void nvarray_choose(
        const nvarray_side *test,
        const nvarray_side *yes,
        const nvarray_side *no,
        void *out,
        int out_kind,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
    ) noexcept
    void nvarray_is_close(
        const nvarray_side *left,
        const nvarray_side *right,
        unsigned char *out,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
        double relative,
        double absolute,
        bint nan_too,
    ) noexcept


def array_equal(a1, a2, *, equal_nan=False):
    """Test whether shapes and all elements match.

    `equal_nan=True` treats two NaN values as equal.
    """
    cdef object same
    if shape(a1) != shape(a2):
        return False
    same = equal(a1, a2)
    if equal_nan:
        same = logical_or(same, logical_and(isnan(a1), isnan(a2)))
    return all(same)


def array_equiv(a1, a2):
    """Test whether arrays broadcast and are equal."""
    try:
        _broadcast_shape(shape(a1), shape(a2))
    except ValueError:
        return False
    return all(equal(a1, a2))


def isclose(a, b, *, rtol=1e-05, atol=1e-08, equal_nan=False):
    """Compare elements using numeric tolerances.

    For finite values, the comparison uses the absolute difference and the
    tolerance `atol + rtol * abs(b)`. `b` is the reference.
    `equal_nan=True` treats two NaN values as equal.
    """
    cdef nvarray source = None, other = None, result
    cdef nvarray_side sides[2]
    cdef _HeldNumber held[2]
    cdef double relative = _plain_float(rtol), absolute = _plain_float(atol)
    cdef bint nan_too = equal_nan
    if not _is_number(a) or _is_number(b):
        source = _as_array(a)
    if not _is_number(b):
        other = _as_array(b)
    if source is None:
        result = _new_array(other._shape, BOOL, False)
        _calculation_number(a, FLOAT, &held[0], &sides[0])
    else:
        result = _new_array(_joint_shape(source._shape, other), BOOL, False)
        _array_side(source, result._ndim, &sides[0])
    if other is None:
        _calculation_number(b, FLOAT, &held[1], &sides[1])
    else:
        _array_side(other, result._ndim, &sides[1])
    nvarray_is_close(
        &sides[0],
        &sides[1], <unsigned char*>result._storage.data,
        result._steps,
        result._dims, <int>result._ndim,
        relative,
        absolute,
        nan_too,
    )
    return _scalar_result(result, _is_scalar_input(a) and _is_scalar_input(b))


def allclose(a, b, *, rtol=1e-05, atol=1e-08, equal_nan=False):
    """Test whether all elements are close.

    The arguments are those of `isclose`.
    """
    return all(isclose(a, b, rtol=rtol, atol=atol, equal_nan=equal_nan))


def outer(a, b, *, out=None):
    """Compute the outer product of flattened inputs.

    `out` reuses a writable destination. Its shape may expand the result.
    Output conversion follows the same_kind casting rule.
    """
    cdef nvarray source = _as_array(a), other = _as_array(b), result
    cdef nvarray_side first, second
    cdef Py_ssize_t dims[4]
    cdef int kind = _product_kind(source, other), status
    if source._ndim != 1:
        source = source.ravel()
    if other._ndim != 1:
        other = other.ravel()
    _side_without(source, -1, &first, dims)
    _side_without(other, -1, &second, dims)
    # One runs down the rows, and the other along them.
    first.steps[1] = second.steps[0] = 0
    second.steps[1] = other._steps[0]
    result = _new_array((source._shape[0], other._shape[0]), kind, False)
    status = nvarray_calculate(
        &first,
        &second,
        result._storage.data,
        kind,
        result._steps,
        result._dims,
        2,
        nvarray_multiply,
        NULL,
    )
    if status:
        _warn_calculation(status, "multiply")
    return result if out is None else _store_result(result, out, "same_kind")


def inner(a, b):
    """Compute inner products along the last axes."""
    cdef nvarray other
    if _is_scalar_input(a) or _is_scalar_input(b):
        return multiply(a, b)
    other = _as_array(b)
    return _contract(_as_array(a), other, other._ndim - 1, None)


_VECDOT_AXIS_MISSING = object()


def vecdot(
    x1,
    x2,
    *,
    out=None,
    axes=_VECDOT_AXIS_MISSING,
    axis=_VECDOT_AXIS_MISSING,
    keepdims=False,
    casting="same_kind",
):
    """Compute broadcasted vector dot products.

    By default, use the last axis of each input. Use `axis` to select the
    same axis number for both inputs, or `axes` to select them separately.
    For example, `axes=[(-1,), (0,), ()]` uses the last axis of `x1`
    and the first axis of `x2`. The empty output tuple
    is optional because the dot product usually removes the vector dimension.
    With `keepdims=True`, retain a length-one axis. Its position follows
    `axis`, or defaults to last when `axes` omits the output position.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    cdef nvarray a = _as_array(x1), b = _as_array(x2), target = None
    cdef nvarray_side first, second
    cdef Py_ssize_t left_dims[4]
    cdef Py_ssize_t right_dims[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t ax1, ax2, kept, count
    cdef int kind
    cdef bint keep = _keeps(keepdims)
    cdef _HeldNumber held
    cdef int status
    cdef object result, output_axis = -1
    cdef tuple dimensions
    if _is_scalar_input(x1) or _is_scalar_input(x2):
        raise ValueError("vecdot requires arrays of at least one dimension")
    if axes is _VECDOT_AXIS_MISSING:
        left_axis = right_axis = -1 if axis is _VECDOT_AXIS_MISSING else axis
        output_axis = left_axis
    else:
        if axis is not _VECDOT_AXIS_MISSING:
            raise TypeError("cannot specify both 'axis' and 'axes'")
        if not isinstance(axes, list):
            raise TypeError("axes must be a list")
        if len(axes) not in (2, 3):
            raise ValueError("axes must specify two inputs and an optional output")
        if len(axes) == 3:
            output = axes[2]
            if keep:
                if isinstance(output, tuple):
                    (output,) = output
                output_axis = _whole(output)
            elif not isinstance(output, tuple) or len(output) != 0:
                raise ValueError("the vecdot output has no core axes")
        if type(axes) is list:
            left_axis = (<list>axes)[0]
            right_axis = (<list>axes)[1]
        else:
            left_axis, right_axis = axes[:2]
        if isinstance(left_axis, tuple):
            (left_axis,) = left_axis
        if isinstance(right_axis, tuple):
            (right_axis,) = right_axis
    ax1 = _axis_index(left_axis, a._ndim)
    ax2 = _axis_index(right_axis, b._ndim)
    if a._dims[ax1] != b._dims[ax2]:
        raise ValueError("vector dimensions must match")
    count = _line_up(
        &first,
        left_dims,
        _side_without(a, ax1, &first, left_dims),
        &second,
        right_dims,
        _side_without(b, ax2, &second, right_dims),
        dims,
    )
    kind = _product_kind(a, b)
    if count or keep:
        dimensions = _layout_tuple(dims, count)
        if keep:
            kept = _axis_index(output_axis, count + 1)
            dimensions = dimensions[:kept] + (1,) + dimensions[kept:]
        target = _new_array(dimensions, kind, False)
    status = nvarray_paired_product(
        &first,
        a._steps[ax1],
        &second,
        b._steps[ax2],
        dims, <int>count,
        a._dims[ax1],
        kind,
        _fold_data(target, &held),
    )
    if status:
        _warn_calculation(status, "multiply")
    result = _held_value(&held, kind) if target is None else target
    return result if out is None else _store_result(result, out, casting)

def maximum(left, right, out=None, *, casting="same_kind"):
    """Return elementwise maxima, propagating NaNs.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_maximum)


def minimum(left, right, out=None, *, casting="same_kind"):
    """Return elementwise minima, propagating NaNs.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_minimum)


def fmax(left, right, out=None, *, casting="same_kind"):
    """Compute maxima while ignoring single NaNs.

    Return elementwise maxima, ignoring a NaN when the other input is not NaN.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_fmax)


def fmin(left, right, out=None, *, casting="same_kind"):
    """Compute minima while ignoring single NaNs.

    Return elementwise minima, ignoring a NaN when the other input is not NaN.

    If both inputs are NaNs, the second is returned. Signaling NaNs are also
    ignored when the other input is a number; NumPy may instead return a
    quieted NaN.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_fmin)


def copysign(left, right, out=None, *, casting="same_kind"):
    """Copy signs onto the corresponding magnitudes.

    Copy each sign from `right` to the corresponding magnitude in `left`.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_copysign)


def logical_and(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical AND.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_logical_and)


def logical_or(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical OR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_logical_or)


def logical_xor(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical XOR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_logical_xor)


def add(left, right, out=None, *, casting="same_kind", order="C"):
    """Add elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_add)


def subtract(left, right, out=None, *, casting="same_kind", order="C"):
    """Subtract elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_subtract)


def multiply(left, right, out=None, *, casting="same_kind", order="C"):
    """Multiply elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_multiply)


def floor_divide(left, right, out=None, *, casting="same_kind"):
    """Divide elements and round quotients downward.

    Divide elements, rounding quotients toward negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_floor_divide)


def remainder(left, right, out=None, *, casting="same_kind"):
    """Return elementwise remainders; `mod` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_remainder)


mod = remainder


def power(left, right, out=None, *, casting="same_kind"):
    """Raise elements to powers.

    `pow` is an alias. Vector floating-point results can differ slightly
    from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    if type(casting) is not str or casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)
        _validate_casting(casting)
    _snapshot_vector_math(mode)
    return _power(left, right, out, casting)


pow = power


def bitwise_and(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise bitwise AND.

    Compute elementwise integer or Boolean bitwise AND.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_and)


def bitwise_or(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise integer or Boolean bitwise OR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_or)


def bitwise_xor(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise bitwise XOR.

    Compute elementwise integer or Boolean bitwise XOR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _calculate_named(left, right, out, casting, order, nvarray_xor)


def left_shift(left, right, out=None, *, casting="same_kind"):
    """Shift integer bits to the left.

    Shift integer or Boolean operands left, producing integers.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_shift_left)


def right_shift(left, right, out=None, *, casting="same_kind"):
    """Shift integer bits to the right.

    Shift integer or Boolean operands right, producing integers.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    return _calculate_named(left, right, out, casting, "C", nvarray_shift_right)


def less(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with less-than.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 0)


def less_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with less-than-or-equal.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 1)


def equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements for equality.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 2)


def not_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements for inequality.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 3)


def greater(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with greater-than.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 4)


def greater_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with greater-than-or-equal.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    return _compare_named(left, right, out, casting, order, 5)


cdef bint _output_is_apart(object value, nvarray output) except -1:
    return _is_number(value) or not _strided_storage_overlaps_output(
        value, output, output.size
    )


def divmod(left, right, out=None, *, casting="same_kind"):
    """Return floor quotients and remainders.

    `out` is a pair of arrays or None entries. Output arrays must be disjoint;
    `casting` controls result-to-output conversions. Broadcast outputs are
    permitted. Input overlaps use temporary storage when needed.
    """
    cdef tuple shape
    cdef list outputs, results
    cdef object value, target
    cdef Py_ssize_t i
    cdef int kind
    if type(casting) is not str or casting != "same_kind":
        _check_input_casting(casting, left, right)
        _validate_casting(casting)
    if out is None:
        return _divmod(left, right)
    if not isinstance(out, tuple) or len(out) != 2:
        raise TypeError("divmod out must be a pair of arrays")

    # Look at both outputs before anything is written to either.
    left, right = _plain_operand(left), _plain_operand(right)
    shape = _broadcast_shape(_operand_shape(left), _operand_shape(right))
    outputs = [None if x is None else _require_output(x, False) for x in out]
    for target in outputs:
        if target is not None:
            shape = _broadcast_shape(shape, (<nvarray>target)._shape)
    kind = FLOAT if _promoted_kind(left, right) == FLOAT else INT
    for target in outputs:
        if target is not None:
            if (<nvarray>target)._shape != shape:
                raise ValueError("out arrays must have the common broadcast shape")
            _output_fallback(target, shape, kind, casting)
    if (
        outputs[0] is not None
        and outputs[1] is not None
        and _output_arrays_overlap(outputs[0], outputs[1], outputs[0].size)
    ):
        raise ValueError("out arrays must not overlap")

    # The remainder still needs the inputs after the quotient is stored.
    if outputs[0] is None or (
        _output_is_apart(left, outputs[0]) and _output_is_apart(right, outputs[0])
    ):
        results = list(_divmod(left, right, outputs[0], outputs[1], casting))
    else:
        results = list(_divmod(left, right, None, outputs[1], casting))
        results[0] = _store_result(results[0], outputs[0], casting)
    for i in range(2):
        value = results[i]
        if outputs[i] is None and shape and _operand_shape(value) != shape:
            results[i] = broadcast_to(value, shape).copy()
    return tuple(results)


_WHERE_MISSING = object()


def where(condition, x=_WHERE_MISSING, y=_WHERE_MISSING):
    """Select elements according to a condition.

    Select values from `x` wherever the condition is true and from `y`
    elsewhere. Both alternatives may be arrays or scalars and must broadcast
    with the condition. Supply both alternatives or omit both.

    With only a condition, return its nonzero coordinates.
    """
    cdef nvarray test, result, yes = None, no = None
    cdef nvarray_side sides[3]
    cdef _HeldNumber held[2]
    cdef tuple shape
    cdef int kind, first, second
    if x is _WHERE_MISSING and y is _WHERE_MISSING:
        return nonzero(condition)
    if x is _WHERE_MISSING or y is _WHERE_MISSING:
        raise ValueError("either both or neither of x and y must be provided")
    test = _as_array(condition)
    if not _is_number(x):
        yes = _as_array(x)
    if not _is_number(y):
        no = _as_array(y)
    first = _number_kind(x) if yes is None else yes._storage.kind
    second = _number_kind(y) if no is None else no._storage.kind
    if first == FLOAT or second == FLOAT:
        kind = FLOAT
    else:
        kind = BOOL if first == BOOL and second == BOOL else INT
    shape = _joint_shape(_joint_shape(test._shape, yes), no)
    result = _new_array(shape, kind, False)
    _array_side(test, result._ndim, &sides[0])
    if yes is None:
        _calculation_number(x, kind, &held[0], &sides[1])
    else:
        _array_side(yes, result._ndim, &sides[1])
    if no is None:
        _calculation_number(y, kind, &held[1], &sides[2])
    else:
        _array_side(no, result._ndim, &sides[2])
    nvarray_choose(
        &sides[0],
        &sides[1],
        &sides[2],
        result._storage.data,
        kind,
        result._steps,
        result._dims, <int>result._ndim,
    )
    if type(condition) is nvarray:
        return result
    return _scalar_result(
        result,
        _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
    )


cdef inline tuple _joint_shape(tuple shape, nvarray value):
    # The shape both broadcast to. None is a number, which goes with anything.
    if value is None or value._shape is shape or value._shape == shape:
        return shape
    return _broadcast_shape(shape, value._shape)


def clip(
    value,
    minimum_value=_ARG_MISSING,
    maximum_value=_ARG_MISSING,
    out=None,
    *,
    min=_ARG_MISSING,
    max=_ARG_MISSING,
    casting="same_kind",
):
    """Limit elements to specified bounds.

    `min` and `max` are keyword synonyms for the lower and upper bounds.
    Supplying both spellings for a bound raises TypeError. None omits a bound.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef object low, high
    if type(casting) is not str or casting != "same_kind":
        _validate_casting(casting)
    if min is not _ARG_MISSING and minimum_value is not _ARG_MISSING:
        raise TypeError("minimum_value and min cannot both be supplied")
    if max is not _ARG_MISSING and maximum_value is not _ARG_MISSING:
        raise TypeError("maximum_value and max cannot both be supplied")
    low = minimum_value if min is _ARG_MISSING else min
    high = maximum_value if max is _ARG_MISSING else max
    low = None if low is _ARG_MISSING else low
    high = None if high is _ARG_MISSING else high
    if low is None and high is None:
        raise ValueError("at least one clip bound is required")
    # The larger of the value and the low bound, and the smaller of that and the high.
    if low is None:
        return _calculate(value, high, nvarray_minimum, out, casting)
    if high is None:
        return _calculate(value, low, nvarray_maximum, out, casting)
    return _calculate(
        _calculate(value, low, nvarray_maximum), high, nvarray_minimum, out, casting
    )

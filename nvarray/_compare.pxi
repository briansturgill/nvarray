cdef extern from "_kernels/compare.h":
    void nvarray_compare(
        const nvarray_side *left,
        const nvarray_side *right,
        unsigned char *out,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
        int op,
    ) noexcept

    void nvarray_compare_run(
        const void *left,
        int left_kind,
        Py_ssize_t left_step,
        const void *right,
        int right_kind,
        Py_ssize_t right_step,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept


cdef int64_t _COMPARE_ZERO = 0


cdef inline nvarray _compare_run(object left, object right, int op, object out):
    # The short lane. An array against an equal-shaped array or a number, with
    # nothing to line up, goes straight to the loop. None means it did not fit.
    cdef nvarray a, b = None, result
    cdef nvarray_side side
    cdef _HeldNumber held[_MOST_LISTED]
    cdef Py_ssize_t size
    cdef int listed = -1
    if type(left) is not nvarray:
        return None
    a = <nvarray>left
    size = _run_size(a, a)
    if size < 0:
        return None
    if type(right) is nvarray:
        b = <nvarray>right
        if _run_size(b, a) < 0:
            return None
    elif (
        type(right) is not float and type(right) is not int and not PyBool_Check(right)
    ):
        listed = _listed_side(right, a, held, &side)
        if listed < 0:
            return None
    if out is not None:
        if type(out) is not nvarray:
            return None
        result = <nvarray>out
        if (
            result._storage.kind != BOOL
            or result._storage.readonly
            or _run_size(result, a) < 0
            or _run_step(result) != 1
            or not _run_apart(a, result, size)
            or (b is not None and not _run_apart(b, result, size))
        ):
            return None
    if b is None and listed < 0:
        if _number_side(right, a._storage.kind, held, &side):
            return None
    if out is None:
        result = _new_result(a._shape, a, BOOL)
    if b is None:
        nvarray_compare_run(
            _first_element(a),
            a._storage.kind,
            _run_step(a),
            held,
            side.kind,
            side.steps[0], <unsigned char*>result._storage.data + result._offset,
            size,
            op,
        )
    else:
        nvarray_compare_run(
            _first_element(a),
            a._storage.kind,
            _run_step(a),
            _first_element(b),
            b._storage.kind,
            _run_step(b), <unsigned char*>result._storage.data + result._offset,
            size,
            op,
        )
    return result


cdef object _compare(
    object left, object right, int op, object out=None, object casting="same_kind"
):
    """Compare operands as one instruction: < <= == != > >= are 0 to 5."""
    cdef nvarray a = None, b = None, same = None, result, output = None
    cdef nvarray_side first, second
    cdef _HeldNumber held
    cdef tuple shape
    cdef Py_ssize_t size
    cdef int beyond = 0
    cdef bint scalar = False

    result = _compare_run(left, right, op, out)
    if result is not None:
        return result

    # Entry: an operand is an array or one held Python number.
    if type(left) is nvarray or isinstance(left, nvarray):
        a = <nvarray>left
    elif type(left) not in (float, int, bool) or not isinstance(right, nvarray):
        a = _as_array(left)
    if type(right) is nvarray or isinstance(right, nvarray):
        b = <nvarray>right
    elif type(right) not in (float, int, bool) or a is not left:
        b = _as_array(right)
        scalar = a is not left and _is_scalar_input(left) and _is_scalar_input(right)
    if a is None:
        same = b
    elif b is None or _same_dims(a, b):
        same = a
    if same is not None:
        shape = same._shape
    else:
        shape = _broadcast_shape(a._shape, b._shape)

    # Destination: a new array, the supplied one, or a new one to convert or copy.
    if out is not None:
        out = _normalize_out(out)
    if out is not None:
        if type(out) is nvarray and not scalar:
            output = <nvarray>out
            if (
                output._storage.kind != BOOL
                or output._storage.readonly
                or not (
                    _same_dims(output, same)
                    if same is not None
                    else output._shape == shape
                )
                or not _direct_output_layout(output)
            ):
                output = None
        if output is None:
            if _output_fallback(out, () if scalar else shape, BOOL, casting):
                return _store_result(_compare(left, right, op), out, casting)
            output = out
        size = _array_size(output)
        if (a is None or _strided_output_safe(a, output, size)) and (
            b is None or _strided_output_safe(b, output, size)
        ):
            result = output
        else:
            result = _new_result(shape, same, BOOL)
    else:
        result = _new_result(shape, same, BOOL)

    if a is None:
        beyond = -_number_side(left, b._storage.kind, &held, &first)
    elif b is None:
        beyond = _number_side(right, a._storage.kind, &held, &second)
    if beyond:
        # An int64 array and a number outside its range: one answer for every
        # element, from comparing zero with the number's direction.
        held.integer = beyond
        first.data, second.data = &_COMPARE_ZERO, &held
        first.kind = second.kind = INT
        memset(first.steps, 0, sizeof(first.steps))
        memset(second.steps, 0, sizeof(second.steps))
    else:
        if a is not None:
            _array_side(a, result._ndim, &first)
        if b is not None:
            _array_side(b, result._ndim, &second)

    nvarray_compare(
        &first,
        &second, <unsigned char*>result._storage.data + result._offset,
        result._steps,
        result._dims,
        result._ndim,
        op,
    )
    if output is not None:
        return output if result is output else _copy_output(result, output)
    return _scalar_result(result, True) if scalar else result


cdef object _compare_named(
    object left, object right, object out, object casting, object order, int op
):
    # The named functions: check the options, then compare.
    cdef object ordered
    if type(casting) is not str or casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)
        _validate_casting(casting)
    out = _normalize_out(out)
    if type(order) is not str or order != "C":
        if _keep_elementwise_order(order) and out is None:
            ordered = _keep_order(left, right, op, True)
            if ordered is not None:
                return ordered
    return _compare(left, right, op, out, casting)

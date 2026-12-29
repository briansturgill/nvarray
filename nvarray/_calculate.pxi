cdef extern from "_kernels/side.h":
    struct nvarray_side:
        const void *data
        int kind
        Py_ssize_t steps[4]

    ctypedef void (*nvarray_loop)(
        const void *, Py_ssize_t, const void *, Py_ssize_t, void *, Py_ssize_t
    ) noexcept


cdef extern from "_kernels/calculate.h":
    enum:
        nvarray_invalid
        nvarray_divide_by_zero
        nvarray_overflow

    enum nvarray_operation:
        nvarray_add
        nvarray_subtract
        nvarray_multiply
        nvarray_divide
        nvarray_and
        nvarray_or
        nvarray_xor
        nvarray_shift_left
        nvarray_shift_right
        nvarray_logical_and
        nvarray_logical_or
        nvarray_logical_xor
        nvarray_floor_divide
        nvarray_remainder
        nvarray_power
        nvarray_maximum
        nvarray_minimum
        nvarray_fmax
        nvarray_fmin
        nvarray_copysign
        nvarray_hypot
        nvarray_arctan2

    int nvarray_calculate(
        const nvarray_side *left,
        const nvarray_side *right,
        void *out,
        int out_kind,
        const Py_ssize_t *out_steps,
        const Py_ssize_t *dims,
        int ndim,
        int op,
        nvarray_loop loop,
    ) noexcept

    int nvarray_few

    bint nvarray_change_few(
        double *data, const double *other, Py_ssize_t step, Py_ssize_t size, int op
    ) noexcept

    int nvarray_calculate_run(
        const void *left,
        int left_kind,
        Py_ssize_t left_step,
        const void *right,
        int right_kind,
        Py_ssize_t right_step,
        void *out,
        int out_kind,
        Py_ssize_t size,
        int op,
        nvarray_loop loop,
    ) noexcept

    bint nvarray_any_negative(
        const nvarray_side *side, const Py_ssize_t *dims, int ndim
    ) noexcept


cdef union _HeldNumber:
    double floating
    int64_t integer
    unsigned char boolean


cdef inline void _array_side(
    nvarray value, Py_ssize_t ndim, nvarray_side *side
) noexcept:
    # Line up trailing axes. A missing axis or one of length one repeats.
    cdef Py_ssize_t axis, shift = ndim - value._ndim
    side.kind = value._storage.kind
    side.data = <char*>value._storage.data + value._offset * _itemsize(side.kind)
    for axis in range(ndim):
        side.steps[axis] = (
            value._steps[axis - shift]
            if axis >= shift and value._dims[axis - shift] != 1
            else 0
        )


cdef inline int _number_side(
    object value, int kind, _HeldNumber *held, nvarray_side *side
) except -2:
    # Look at the array's kind first, then convert the number once.
    # Return -1 or 1 for an int below or above every int64, otherwise 0.
    cdef int beyond = 0
    memset(side.steps, 0, sizeof(side.steps))
    side.data = held
    if type(value) is float:
        side.kind = FLOAT
        held.floating = PyFloat_AS_DOUBLE(value)
    elif PyBool_Check(value):
        side.kind = BOOL
        held.boolean = value is True
    elif kind == FLOAT:
        side.kind = FLOAT
        held.floating = PyLong_AsDouble(value)
    elif kind == INT:
        side.kind = INT
        held.integer = PyLong_AsLongLongAndOverflow(value, &beyond)
    else:
        side.kind = INT
        held.integer = PyLong_AsLongLong(value)
    return beyond


cdef inline bint _same_dims(nvarray a, nvarray b) noexcept:
    cdef Py_ssize_t axis
    if a._ndim != b._ndim:
        return False
    for axis in range(a._ndim):
        if a._dims[axis] != b._dims[axis]:
            return False
    return True


cdef inline nvarray _new_result(tuple shape, nvarray same, int kind):
    # `same` has this shape, or is None for a broadcast result.
    if same is not None and same._ndim == 1:
        return _new_vector(shape, same._dims[0], kind, False)
    return _new_array(shape, kind, False)


cdef inline Py_ssize_t _run_size(nvarray value, nvarray like) noexcept:
    # Element count when `value` has the shape of `like` and is one contiguous
    # run or a forward vector, otherwise -1.
    cdef Py_ssize_t axis, size = 1
    if value._ndim != like._ndim:
        return -1
    if value._ndim == 1:
        if value._dims[0] != like._dims[0] or value._steps[0] < 0:
            return -1
        return value._dims[0]
    for axis in range(value._ndim - 1, -1, -1):
        if value._dims[axis] != like._dims[axis] or (
            value._steps[axis] != size and value._dims[axis] != 1
        ):
            return -1
        size *= value._dims[axis]
    return size


cdef inline Py_ssize_t _column_run_size(nvarray value, nvarray like) noexcept:
    # The same for one contiguous run in column-major order.
    cdef Py_ssize_t axis, size = 1
    if value._ndim < 2 or value._ndim != like._ndim:
        return -1
    for axis in range(value._ndim):
        if value._dims[axis] != like._dims[axis] or (
            value._steps[axis] != size and value._dims[axis] != 1
        ):
            return -1
        size *= value._dims[axis]
    return size


cdef inline Py_ssize_t _lane_size(nvarray value, nvarray like, bint column) noexcept:
    return _column_run_size(value, like) if column else _run_size(value, like)


cdef nvarray _new_column_major(nvarray like, int kind):
    # An array of this shape whose first axis is the one that is contiguous.
    cdef nvarray result = nvarray.__new__(nvarray)
    cdef Py_ssize_t axis, size = 1
    cdef bint same = True
    result._shape = like._shape
    result._ndim = like._ndim
    for axis in range(like._ndim):
        result._dims[axis] = like._dims[axis]
        result._steps[axis] = size
        same &= like._steps[axis] == size
        size *= like._dims[axis]
    result._strides = (
        like._strides if same else _layout_tuple(result._steps, result._ndim)
    )
    result._allocate_owned_storage(size, kind, False)
    return result


cdef inline Py_ssize_t _run_step(nvarray value) noexcept:
    return value._steps[0] if value._ndim == 1 else 1


cdef inline const void *_first_element(nvarray value) noexcept:
    return <char*>value._storage.data + value._offset * _itemsize(value._storage.kind)


cdef inline bint _run_apart(nvarray value, nvarray output, Py_ssize_t size) noexcept:
    # True when two runs share no byte, whoever owns the memory.
    cdef uintptr_t start, stop, first, last
    if size == 0:
        return True
    start = <uintptr_t>_first_element(value)
    stop = start + ((size - 1) * _run_step(value) + 1) * _itemsize(value._storage.kind)
    first = <uintptr_t>_first_element(output)
    last = first + size * _itemsize(output._storage.kind)
    return stop <= first or last <= start


cdef inline int _calculation_kind(int left, int right, int op) except -1:
    # The one look at the types: what the result is, or why there is none.
    if nvarray_logical_and <= op <= nvarray_logical_xor:
        return BOOL
    if op == nvarray_divide or op >= nvarray_copysign:
        return FLOAT
    if left == FLOAT or right == FLOAT:
        if nvarray_and <= op <= nvarray_shift_right:
            raise TypeError("bitwise operators require integer or Boolean arrays")
        return FLOAT
    if left == BOOL and right == BOOL:
        if op == nvarray_subtract:
            raise TypeError("Boolean subtraction is not supported")
        if op < nvarray_shift_left or op >= nvarray_maximum:
            return BOOL
    return INT


cdef inline bint _is_number(object value) noexcept:
    return type(value) is float or type(value) is int or PyBool_Check(value)


cdef inline int _number_kind(object value) noexcept:
    return FLOAT if type(value) is float else INT if type(value) is int else BOOL


cdef inline void _calculation_number(
    object value, int kind, _HeldNumber *held, nvarray_side *side
) except *:
    # Convert a Python number once, straight to the type it is used in. `kind` is
    # the result's. An int with a Boolean result is only asked for its truth.
    memset(side.steps, 0, sizeof(side.steps))
    side.data = held
    if type(value) is float:
        side.kind = FLOAT
        held.floating = PyFloat_AS_DOUBLE(value)
    elif PyBool_Check(value):
        side.kind = BOOL
        held.boolean = value is True
    elif kind == BOOL:
        side.kind = BOOL
        held.boolean = value != 0
    elif kind == FLOAT:
        side.kind = FLOAT
        held.floating = PyLong_AsDouble(value)
    else:
        side.kind = INT
        held.integer = PyLong_AsLongLong(value)


# In the order of nvarray_operation. The rest have nothing to warn about.
cdef tuple _CALCULATION_NAMES = (
    "add",
    "subtract",
    "multiply",
    "divide",
    *("bitwise",) * 5,
    *("logical",) * 3,
    "floor_divide",
    "remainder",
    "power",
    *("extreme",) * 4,
    "copysign",
    "hypot",
    "arctan2",
)


cdef void _warn_calculation(int status, object name) except *:
    if status & nvarray_divide_by_zero:
        warnings.warn(
            f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2
        )
    if status & nvarray_overflow:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if status & nvarray_invalid:
        warnings.warn(
            f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2
        )


cdef inline bint _run_output(nvarray value, nvarray output, Py_ssize_t size) noexcept:
    # The loops allow an output that is exactly one input, or shares nothing.
    return _run_apart(value, output, size) or (
        value._storage.kind == output._storage.kind
        and _run_step(value) == 1
        and _first_element(value) == _first_element(output)
    )


cdef inline object _power_operand(object value):
    # The float power loop reads only float64.
    if type(value) is float:
        return value
    if _is_number(value):
        return _float_number(value)
    return value if (<nvarray>value)._storage.kind == FLOAT else value.astype(float)


cdef void _check_exponent(
    const nvarray_side *side, const Py_ssize_t *dims, int ndim
) except *:
    if nvarray_any_negative(side, dims, ndim):
        raise ValueError("integers to negative powers are not supported")


cdef enum:
    _MOST_LISTED = 16
    _MOST_HELD = 512


cdef inline int _listed_side(
    object value, nvarray like, _HeldNumber *held, nvarray_side *side
) except -2:
    # A short tuple or list of floats, or of ints, beside a vector as long. They are
    # held like a single number is, with no array made. Return the kind, or -1.
    cdef Py_ssize_t i, size = like._dims[0]
    cdef object item
    cdef int beyond = 0
    if type(value) is not tuple and type(value) is not list:
        return -1
    if like._ndim != 1 or not 2 <= size <= _MOST_LISTED or len(value) != size:
        return -1
    item = value[0]
    side.kind = FLOAT if type(item) is float else INT
    for i in range(size):
        item = value[i]
        if side.kind == FLOAT and type(item) is float:
            held[i].floating = PyFloat_AS_DOUBLE(item)
        elif side.kind == INT and type(item) is int:
            held[i].integer = PyLong_AsLongLongAndOverflow(item, &beyond)
            if beyond:
                return -1
        else:
            return -1
    side.data = held
    side.steps[0] = 1
    return side.kind


cdef inline nvarray _calculate_run(
    object left, object right, int op, object out, int *found
):
    # The short lane. Equal-shaped arrays, or an array and a number, with
    # nothing to line up, go straight to the loop. None means it did not fit.
    # The operands are only cast, not held again: counting references to them
    # over and over costs more than a short loop does.
    cdef nvarray result
    cdef bint left_array = type(left) is nvarray, right_array = type(right) is nvarray
    cdef bint column = False
    cdef nvarray_side first, second
    cdef _HeldNumber held[_MOST_LISTED]
    cdef Py_ssize_t size
    cdef int kind, status, listed = -1
    cdef nvarray_loop loop = NULL
    if left_array:
        size = _run_size(<nvarray>left, <nvarray>left)
        if size < 0:
            # Column-major operands can fill a column-major output the same way.
            size = -1 if out is None else _column_run_size(<nvarray>left, <nvarray>left)
            if size < 0:
                return None
            column = True
        if right_array:
            if _lane_size(<nvarray>right, <nvarray>left, column) < 0:
                return None
        elif not _is_number(right):
            listed = _listed_side(right, <nvarray>left, held, &second)
            if listed < 0:
                return None
    elif right_array:
        size = _run_size(<nvarray>right, <nvarray>right)
        if size < 0:
            size = (
                -1 if out is None else _column_run_size(<nvarray>right, <nvarray>right)
            )
            if size < 0:
                return None
            column = True
        if not _is_number(left):
            listed = _listed_side(left, <nvarray>right, held, &first)
            if listed < 0:
                return None
    else:
        return None
    if left_array:
        first.data, first.kind = (
            _first_element(<nvarray>left),
            (<nvarray>left)._storage.kind,
        )
        first.steps[0] = _run_step(<nvarray>left)
    elif listed < 0:
        first.kind = _number_kind(left)
    if right_array:
        second.data, second.kind = (
            _first_element(<nvarray>right),
            (<nvarray>right)._storage.kind,
        )
        second.steps[0] = _run_step(<nvarray>right)
    elif listed < 0:
        second.kind = _number_kind(right)
    kind = _calculation_kind(first.kind, second.kind, op)
    if out is not None and (
        type(out) is not nvarray
        or (<nvarray>out)._storage.kind != kind
        or (<nvarray>out)._storage.readonly
        or _lane_size(<nvarray>out, <nvarray>(left if left_array else right), column)
        < 0
        or _run_step(<nvarray>out) != 1
        or not (not left_array or _run_output(<nvarray>left, <nvarray>out, size))
        or not (not right_array or _run_output(<nvarray>right, <nvarray>out, size))
    ):
        return None
    if listed < 0:
        if not left_array:
            _calculation_number(left, kind, held, &first)
        elif not right_array:
            _calculation_number(right, kind, held, &second)
    if op == nvarray_power:
        if kind == FLOAT:
            loop = nvarray_power_loop
        else:
            _check_exponent(&second, &size, 1)
    elif op >= nvarray_hypot:
        loop = nvarray_hypot_loop if op == nvarray_hypot else nvarray_arctan2_loop
    if out is not None:
        result = <nvarray>out
    elif left_array:
        result = _new_result((<nvarray>left)._shape, <nvarray>left, kind)
    else:
        result = _new_result((<nvarray>right)._shape, <nvarray>right, kind)
    status = nvarray_calculate_run(
        first.data,
        first.kind,
        first.steps[0],
        second.data,
        second.kind,
        second.steps[0], <void*>_first_element(result),
        kind,
        size,
        op,
        loop,
    )
    if found is not NULL:
        found[0] |= status
    elif status:
        _warn_calculation(status, _CALCULATION_NAMES[op])
    return result


cdef object _calculate(
    object left,
    object right,
    int op,
    object out=None,
    object casting="same_kind",
    int *found=NULL,
):
    """Calculate with two operands as one instruction, by nvarray_operation."""
    cdef nvarray a = None, b = None, same = None, result, output = None
    cdef nvarray_side first, second
    cdef _HeldNumber held_left, held_right
    cdef tuple shape
    cdef Py_ssize_t size
    cdef int kind, status
    cdef nvarray_loop loop = NULL
    cdef bint scalar = False, apart, one

    result = _calculate_run(left, right, op, out, found)
    if result is not None:
        return result

    # Entry: an operand is an array or one held Python number.
    if not _is_number(left):
        a = _as_array(left)
    if not _is_number(right):
        b = _as_array(right)
    if not isinstance(left, nvarray) and not isinstance(right, nvarray):
        scalar = _is_scalar_input(left) and _is_scalar_input(right)
        if not scalar:
            # Tuples or lists. The arrays made of them may fit the short lane.
            left, right = left if a is None else a, right if b is None else b
            return _calculate(left, right, op, out, casting, found)
    if a is None:
        same = b
    elif b is None or _same_dims(a, b):
        same = a
    if same is not None:
        shape = same._shape
    elif a is None:
        shape = (1,)
    else:
        shape = _broadcast_shape(a._shape, b._shape)
    kind = _calculation_kind(
        a._storage.kind if a is not None else _number_kind(left),
        b._storage.kind if b is not None else _number_kind(right),
        op,
    )

    # Destination: a new array, the supplied one, or a new one to convert or copy.
    if out is not None:
        out = _normalize_out(out)
    if out is not None:
        if type(out) is nvarray and not scalar:
            output = <nvarray>out
            if (
                output._storage.kind != kind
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
            if _output_fallback(out, () if scalar else shape, kind, casting):
                return _store_result(
                    _calculate(left, right, op, None, casting, found), out, casting
                )
            output = out
        size = _array_size(output)
        apart = (a is None or _strided_output_safe(a, output, size)) and (
            b is None or _strided_output_safe(b, output, size)
        )
        if apart:
            result = output
        else:
            result = _new_result(shape, same, kind)
    else:
        result = _new_result(shape, same, kind)

    if a is None:
        _calculation_number(left, kind, &held_left, &first)
    else:
        _array_side(a, result._ndim, &first)
    if b is None:
        _calculation_number(right, kind, &held_right, &second)
    else:
        _array_side(b, result._ndim, &second)

    if op == nvarray_power:
        if kind == FLOAT:
            one = b is None or _array_size(b) == 1
            loop = nvarray_power_loop if one else nvarray_power_rows_loop
        else:
            _check_exponent(&second, result._dims, result._ndim)
    elif op >= nvarray_hypot:
        loop = nvarray_hypot_loop if op == nvarray_hypot else nvarray_arctan2_loop
    status = nvarray_calculate(
        &first,
        &second, <void*>_first_element(result),
        kind,
        result._steps,
        result._dims,
        result._ndim,
        op,
        loop,
    )
    if output is not None and result is not output:
        _copy_output(result, output)
        result = output
    if found is not NULL:
        found[0] |= status
    elif status:
        _warn_calculation(status, _CALCULATION_NAMES[op])
    return _scalar_result(result, True) if scalar else result


cdef inline object _plain_operand(object value):
    # An array, or a Python number for anything that acts like one.
    cdef nvarray held
    if _is_number(value) or isinstance(value, nvarray):
        return value
    held = _as_array(value)
    return _scalar_result(held, _is_scalar_input(value))


cdef object _power(
    object left, object right, object out=None, object casting="same_kind"
):
    # Vector math is the caller's choice, and is settled before this is called.
    left, right = _plain_operand(left), _plain_operand(right)
    if _promoted_kind(left, right) == FLOAT:
        left, right = _power_operand(left), _power_operand(right)
    return _calculate(left, right, nvarray_power, out, casting)


cdef object _divmod(
    object left,
    object right,
    object first=None,
    object second=None,
    object casting="same_kind",
):
    # The remainder needs the inputs too, so `first` must share nothing with them.
    cdef object quotient, rest
    cdef int found = 0
    left, right = _plain_operand(left), _plain_operand(right)
    quotient = _calculate(left, right, nvarray_floor_divide, first, casting, &found)
    if (
        not found
        and first is None
        and second is None
        and type(quotient) is nvarray
        and (<nvarray>quotient)._storage.kind == INT
        and _array_size(<nvarray>quotient) >= 128
    ):
        # Many whole numbers: the rest follows from the quotient.
        rest = _calculate(quotient, right, nvarray_multiply)
        return quotient, _calculate(left, rest, nvarray_subtract, rest)
    rest = _calculate(left, right, nvarray_remainder, second, casting, &found)
    if found:
        _warn_calculation(found, "divmod")
    return quotient, rest


cdef bint _warnings_are_errors() except -1:
    # Looks at the same filters that warnings.warn() is about to.
    cdef object current = getattr(warnings, "_get_filters", None)
    cdef object entry
    for entry in warnings.filters if current is None else current():
        if entry[0] == "error":
            return True
    return False


cdef inline bint _broadcasts_to(nvarray value, nvarray like) noexcept:
    cdef Py_ssize_t axis, missing = like._ndim - value._ndim
    if missing < 0:
        return False
    for axis in range(value._ndim):
        if value._dims[axis] != 1 and value._dims[axis] != like._dims[axis + missing]:
            return False
    return True


cdef void _pack_like(nvarray value, nvarray like, void *out) noexcept:
    # Copy a value that broadcasts to the shape of `like`, in row-major order.
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t packed[4]
    cdef Py_ssize_t axis, missing = like._ndim - value._ndim, size = 1, done, more
    cdef int width = <int>_itemsize(value._storage.kind)
    if missing == 1 and value._ndim == 1 and value._dims[0] == like._dims[1]:
        # One row for a table: copy it, then what there is, twice as much each time.
        size = like._dims[0] * like._dims[1]
        done = value._dims[0]
        packed[0] = 1
        nvarray_copy(
            _first_element(value), value._steps, out, packed, value._dims, 1, width
        )
        while done < size:
            more = done if done < size - done else size - done
            memcpy(<char*>out + done * width, out, more * width)
            done += more
        return
    for axis in range(like._ndim - 1, -1, -1):
        packed[axis] = size
        size *= like._dims[axis]
        steps[axis] = (
            value._steps[axis - missing]
            if axis >= missing and value._dims[axis - missing] != 1
            else 0
        )
    nvarray_copy(
        _first_element(value),
        steps,
        out,
        packed,
        like._dims, <int>like._ndim,
        width,
    )


cdef object _calculate_held(nvarray a, object value, int op, Py_ssize_t size):
    # A small array with gaps, or a value to broadcast: a[:, 0] += 1 or a += row.
    # Working on packed copies takes any layout and overlap, and leaves the array as
    # it was if a warning raises.
    cdef int64_t numbers[_MOST_HELD]
    cdef int64_t others[_MOST_HELD]
    cdef Py_ssize_t packed[4]
    cdef Py_ssize_t axis, step = 1
    cdef nvarray_side second
    cdef _HeldNumber held
    cdef int kind = a._storage.kind, status
    _pack_like(a, a, numbers)
    if _is_number(value):
        _calculation_number(value, kind, &held, &second)
    else:
        second.kind = (<nvarray>value)._storage.kind
        second.data = others
        second.steps[0] = 1
        _pack_like(<nvarray>value, a, others)
    status = nvarray_calculate_run(
        numbers,
        kind,
        1,
        second.data,
        second.kind,
        second.steps[0],
        numbers,
        kind,
        size,
        op,
        NULL,
    )
    if status:
        _warn_calculation(status, _CALCULATION_NAMES[op])
    for axis in range(a._ndim - 1, -1, -1):
        packed[axis] = step
        step *= a._dims[axis]
    nvarray_copy(
        numbers,
        packed, <void*>_first_element(a),
        a._steps,
        a._dims, <int>a._ndim,
        8,
    )
    return a


cdef inline bint _change_few(nvarray a, object value, int op) noexcept:
    # The usual a += b, for a few floats in one run. It comes before everything else, for
    # the checks take longer than the loop. False if it did nothing.
    cdef double number
    cdef const double *other = &number
    cdef Py_ssize_t axis, size = 1, step = 0
    if a._storage.kind != FLOAT:
        return False
    for axis in range(a._ndim - 1, -1, -1):
        if a._steps[axis] != size and a._dims[axis] != 1:
            return False
        size *= a._dims[axis]
        if size > nvarray_few:
            return False
    if type(value) is float:
        number = PyFloat_AS_DOUBLE(value)
    elif type(value) is nvarray and (<nvarray>value)._storage.kind == FLOAT:
        if _run_size(<nvarray>value, a) != size or not _run_output(
            <nvarray>value, a, size
        ):
            return False
        other = <const double*>_first_element(<nvarray>value)
        step = _run_step(<nvarray>value)
    else:
        return False
    return nvarray_change_few(
        <double*>a._storage.data + a._offset, other, step, size, op
    )


cdef object _calculate_inplace(nvarray a, object value, int op):
    # The array keeps its own type, so a result of another type has no home.
    cdef nvarray result
    cdef nvarray_side second
    cdef _HeldNumber held
    cdef _HeldNumber few[_MOST_LISTED]
    cdef Py_ssize_t size
    cdef void *data
    cdef int kind, status
    cdef bint number = _is_number(value), warns
    cdef int listed = -1
    cdef int64_t before[_MOST_HELD]
    if not number and op != nvarray_power and a._ndim == 1 and a._steps[0] == 1:
        listed = _listed_side(value, a, few, &second)
    if not number and listed < 0:
        value = _as_array(value)
        if not _broadcasts_to(<nvarray>value, a):
            raise ValueError("in-place result does not fit the array's shape")
    kind = _calculation_kind(
        a._storage.kind, listed if listed >= 0 else _operand_kind(value), op
    )
    if kind != a._storage.kind:
        if kind == FLOAT:
            raise TypeError(
                "cannot cast float result to integer or Boolean array in-place"
            )
        raise TypeError("cannot cast numeric result to Boolean array in-place")
    # A warning that raises must leave the array as it was.
    warns = kind == FLOAT or op == nvarray_floor_divide or op == nvarray_remainder
    size = _run_size(a, a)
    if (
        size >= 0
        and _run_step(a) == 1
        and op != nvarray_power
        and (size <= _MOST_HELD or not warns)
        and (
            number
            or listed >= 0
            or _run_size(<nvarray>value, a) >= 0
            and _run_output(<nvarray>value, a, size)
        )
    ):
        # The short lane. Keeping a copy of a small array is quicker than finding
        # out if a warning would raise.
        data = <void*>_first_element(a)
        if number:
            _calculation_number(value, kind, &held, &second)
        elif listed < 0:
            second.data = _first_element(<nvarray>value)
            second.kind = (<nvarray>value)._storage.kind
            second.steps[0] = _run_step(<nvarray>value)
        if warns:
            memcpy(before, data, size * 8)
        status = nvarray_calculate_run(
            data,
            kind,
            1,
            second.data,
            second.kind,
            second.steps[0],
            data,
            kind,
            size,
            op,
            NULL,
        )
        if status:
            try:
                _warn_calculation(status, _CALCULATION_NAMES[op])
            except BaseException:
                memcpy(data, before, size * 8)
                raise
        return a
    size = _array_size(a)
    if 0 < size <= _MOST_HELD and op != nvarray_power and kind != BOOL:
        return _calculate_held(a, value, op, size)
    if warns and _warnings_are_errors():
        result = _power(a, value) if op == nvarray_power else _calculate(a, value, op)
        return _copy_output(result, a)
    if op == nvarray_power:
        return _power(a, value, a)
    return _calculate(a, value, op, a)


cdef nvarray _keep_order(object left, object right, int kind):
    # order="K": the column-major result for column-major operands, still to be
    # filled. None means the result is row-major anyway.
    cdef nvarray a, b
    a, b = _column_major_operand(left), _column_major_operand(right)
    if a is not None and b is not None:
        if (
            not _same_dims(a, b)
            or not _prefers_column_major(a)
            or not _has_fortran_layout(b)
        ):
            return None
    elif a is not None and _is_number(right) and _prefers_column_major(a):
        pass
    elif b is not None and _is_number(left) and _prefers_column_major(b):
        a = b
    else:
        return None
    return _new_column_major(a, kind)


cdef nvarray _calculate_points(object left, object right, int op):
    # Two points in tuples, with no arrays made of them. None for anything else.
    cdef double a[3]
    cdef double b[3]
    cdef double answer[3]
    cdef Py_ssize_t size = _read_point(left, a)
    cdef int status
    if not size or _read_point(right, b) != size:
        return None
    status = nvarray_calculate_run(
        a, FLOAT, 1, b, FLOAT, 1, answer, FLOAT, size, op, NULL
    )
    if status:
        _warn_calculation(status, _CALCULATION_NAMES[op])
    return _new_point(answer, size)


cdef object _calculate_named(
    object left, object right, object out, object casting, object order, int op
):
    # The named functions: check the options, then calculate.
    cdef nvarray result
    if type(casting) is not str or casting != "same_kind":
        if not nvarray_logical_and <= op <= nvarray_logical_xor:
            _check_input_casting(
                casting,
                left,
                right,
                floating=op == nvarray_divide or op == nvarray_copysign,
            )
        _validate_casting(casting)
    out = _normalize_out(out)
    if type(order) is not str or order != "C":
        if _keep_elementwise_order(order) and out is None:
            out = _keep_order(
                left,
                right,
                _calculation_kind(_operand_kind(left), _operand_kind(right), op),
            )
    if op <= nvarray_divide and type(left) is tuple and out is None:
        result = _calculate_points(left, right, op)
        if result is not None:
            return result
    return _calculate(left, right, op, out, casting)

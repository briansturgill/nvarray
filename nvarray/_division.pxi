@cython.cdivision(True)
cdef inline double _divide_with_zero(
    double x, double y, bint *divide_by_zero, bint *invalid
) noexcept:
    if y == 0:
        if c_isnan(x):
            return x
        if x == 0:
            invalid[0] = True
            return NAN
        if x != INFINITY and x != -INFINITY:
            divide_by_zero[0] = True
        return c_copysign(INFINITY, x) * c_copysign(1.0, y)
    return x / y


@cython.cdivision(True)
cdef void _divide_contiguous_with_zeros(
    double *left,
    double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(
            left, right, out, size, left_step, right_step
        )
    for i in range(i, size):
        out[i] = _divide_with_zero(
            left[i * left_step], right[i * right_step], divide_by_zero, invalid
        )


cdef void _divide_strided_with_zeros(
    double *left,
    double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(
            left, right, out, size, left_step, right_step
        )
    if i == 0 and _nonzero_strided_divisors(right, size, right_step):
        _broadcast_float_row(left, right, out, size, left_step, right_step, 3)
        return
    for i in range(i, size):
        out[i] = _divide_with_zero(
            left[i * left_step], right[i * right_step], divide_by_zero, invalid
        )


cdef bint _contiguous_storage_overlaps(
    nvarray a, Py_ssize_t a_size, nvarray b, Py_ssize_t b_size
) noexcept:
    cdef uintptr_t a_start = <uintptr_t>(
        <char*>a._storage.data + a._offset * _itemsize(a._storage.kind)
    )
    cdef uintptr_t b_start = <uintptr_t>(
        <char*>b._storage.data + b._offset * _itemsize(b._storage.kind)
    )
    cdef uintptr_t a_width = <uintptr_t>a_size * _itemsize(a._storage.kind)
    cdef uintptr_t b_width = <uintptr_t>b_size * _itemsize(b._storage.kind)
    return a_start < b_start + b_width and b_start < a_start + a_width


cdef bint _strided_storage_overlaps_output(
    nvarray source, nvarray output, Py_ssize_t output_size
) noexcept:
    cdef Py_ssize_t axis, span, low = source._offset, high = source._offset
    cdef Py_ssize_t output_low = output._offset, output_high = output._offset
    cdef Py_ssize_t source_itemsize = _itemsize(source._storage.kind)
    cdef Py_ssize_t output_itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t low_address, high_address
    cdef uintptr_t output_start, output_end
    if (
        source._storage != output._storage
        and not source._storage.has_buffer
        and not output._storage.has_buffer
    ):
        return False
    if output_size == 0:
        return False
    for axis in range(source._ndim):
        if source._dims[axis] == 0:
            return False
        span = (source._dims[axis] - 1) * source._steps[axis]
        if span < 0:
            low += span
        else:
            high += span
    for axis in range(output._ndim):
        span = (output._dims[axis] - 1) * output._steps[axis]
        if span < 0:
            output_low += span
        else:
            output_high += span
    low_address = <uintptr_t>(<char*>source._storage.data + low * source_itemsize)
    high_address = <uintptr_t>(<char*>source._storage.data + high * source_itemsize)
    output_start = <uintptr_t>(
        <char*>output._storage.data + output_low * output_itemsize
    )
    output_end = (
        <uintptr_t>(
            <char*>output._storage.data + output_high * output_itemsize
        ) + output_itemsize
    )
    return low_address < output_end and high_address + source_itemsize > output_start


cdef bint _strided_output_safe(
    nvarray source, nvarray output, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t axis
    cdef uintptr_t source_start, output_start
    if (
        not source._storage.has_buffer
        and not output._storage.has_buffer
        and source._storage != output._storage
    ):
        return True
    if source._storage.kind == output._storage.kind and source._shape == output._shape:
        source_start = <uintptr_t>(
            <char*>source._storage.data + source._offset * _itemsize(
                source._storage.kind
            )
        )
        output_start = <uintptr_t>(
            <char*>output._storage.data + output._offset * _itemsize(
                output._storage.kind
            )
        )
        if source_start == output_start:
            for axis in range(source._ndim):
                if source._steps[axis] != output._steps[axis]:
                    break
            else:
                return True
    return not _strided_storage_overlaps_output(source, output, size)


cdef bint _output_needs_temporary(
    nvarray output, nvarray left, nvarray right, Py_ssize_t size, bint contiguous
) noexcept:
    cdef Py_ssize_t itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t left_start = <uintptr_t>(
        <char*>left._storage.data + left._offset * itemsize
    )
    cdef uintptr_t right_start = 0
    cdef uintptr_t output_start = <uintptr_t>(
        <char*>output._storage.data + output._offset * itemsize
    )
    cdef uintptr_t width = <uintptr_t>size * itemsize
    cdef uintptr_t address, low_address, high_address
    cdef Py_ssize_t i, low = output._offset, high = output._offset, span
    if right is not None:
        right_start = <uintptr_t>(<char*>right._storage.data + right._offset * itemsize)
    if contiguous:
        if size == 1:
            for i in range(output._ndim):
                if (
                    output_start == left_start and output._steps[i] != left._steps[i]
                ) or (
                    right is not None
                    and output_start == right_start
                    and output._steps[i] != right._steps[i]
                ):
                    return True
        return (output_start > left_start and output_start - left_start < width) or (
            right is not None
            and output_start > right_start
            and output_start - right_start < width
        )
    for i in range(output._ndim):
        span = (output._dims[i] - 1) * output._steps[i]
        if span < 0:
            low += span
        else:
            high += span
    low_address = <uintptr_t>(<char*>output._storage.data + low * itemsize)
    high_address = <uintptr_t>(<char*>output._storage.data + high * itemsize)
    if (high_address < left_start or low_address >= left_start + width) and (
        right is None
        or high_address < right_start
        or low_address >= right_start + width
    ):
        return False
    for i in range(size):
        address = <uintptr_t>(
            <char*>output._storage.data + output._linear_offset(i) * itemsize
        )
        if (address >= left_start and address - left_start < width) or (
            right is not None
            and address >= right_start
            and address - right_start < width
        ):
            return True
    return False


ctypedef fused _division_left_type:
    double
    int64_t


ctypedef fused _division_right_type:
    double
    int64_t


cdef void _divide_output_row(
    _division_left_type *left,
    _division_right_type *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    Py_ssize_t out_step,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i * out_step] = _divide_with_zero(
            <double>left[i * astep], <double>right[i * bstep], divide_by_zero, invalid
        )


cdef void _divide_broadcast_output(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef _BroadcastRows rows
    cdef bint contiguous = _is_contiguous(output)
    cdef bint columns
    cdef Py_ssize_t row, out_step = output._steps[output._ndim - 1]
    cdef double *target
    _broadcast_rows_init(&rows, a, b, output, size)
    columns = (
        rows.ndim == 2
        and rows.rows >= 32
        and nvarray_can_reorder_float_columns(
            True, output._steps[0], output._steps[1], output._dims[1]
        )
        and _broadcast_columns(&rows)
    )
    if columns:
        out_step = output._steps[0]
    for row in range(rows.rows):
        target = <double*>output._storage.data + _output_row_offset(
            output, row, rows.inner, contiguous, columns
        )
        if a._storage.kind == FLOAT:
            _divide_output_row(
                <double*>a._storage.data + rows.ai, <int64_t*>b._storage.data + rows.bi,
                target,
                rows.inner,
                rows.step_a,
                rows.step_b,
                out_step,
                divide_by_zero,
                invalid,
            )
        elif b._storage.kind == FLOAT:
            _divide_output_row(
                <int64_t*>a._storage.data + rows.ai, <double*>b._storage.data + rows.bi,
                target,
                rows.inner,
                rows.step_a,
                rows.step_b,
                out_step,
                divide_by_zero,
                invalid,
            )
        else:
            _divide_output_row(
                <int64_t*
                >a._storage.data + rows.ai,
                <int64_t*
                >b._storage.data + rows.bi,
                target,
                rows.inner,
                rows.step_a,
                rows.step_b,
                out_step,
                divide_by_zero,
                invalid,
            )
        _broadcast_rows_next(&rows)


def divide(left, right, out=None, *, casting="same_kind", order="C"):
    """Divide elements, producing floating-point values.

    Divide elementwise, producing floats; `true_divide` is an alias.

    `out`, when supplied, must be a writable float array of the exact
    broadcast shape.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "divide", left, right, out, casting, order, 3
        )
        if ordered is not None:
            return ordered
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2)
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct_vector = _direct_float_vector_divide(left, right)
        if direct_vector is not None:
            return direct_vector
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = (
            _direct_float_scalar_arithmetic(left, right, out, 3)
            if type(left) is float or type(right) is float
            else _direct_native_array_output(left, right, out, 3)
        )
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT,
                casting,
            )
        ):
            return _store_result(divide(left, right), out, casting)

    cdef nvarray fast_a = None, fast_b = None, fast_out, fast_result
    cdef Py_ssize_t fast_size, fast_step, fast_left_step, fast_right_step
    cdef double fast_scalar = 0.0
    cdef double *fast_data
    cdef double *fast_left
    cdef double *fast_right
    cdef double *fast_result_data
    cdef int64_t *fast_int_left
    cdef int64_t *fast_int_right
    cdef bint fast_reverse = False, fast_valid_divisors
    cdef bint fast_divide_by_zero = False, fast_invalid = False
    cdef bint fast_contiguous, fast_temporary
    cdef Py_ssize_t fast_i, fast_row, fast_right_size, fast_output_offset
    cdef _BroadcastRows fast_rows
    cdef fexcept_t saved_errors
    if out is None:
        return _binary(left, right, 3)
    if out is not None:
        fast_out = _require_output(
            out, _is_scalar_input(left) and _is_scalar_input(right)
        )
        if fast_out._storage.kind != FLOAT:
            raise TypeError("out must have the result dtype")
        if isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_reverse = True
        if (
            fast_a is not None
            and fast_a._storage.kind == fast_out._storage.kind == FLOAT
            and fast_a._ndim >= 1
            and fast_out._shape == fast_a._shape
            and not _is_contiguous(fast_out)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_a)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_output(
                    fast_a,
                    fast_out,
                    fast_size,
                    fast_scalar,
                    3,
                    fast_reverse,
                    &fast_divide_by_zero,
                    &fast_invalid,
                )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a is not None
            and fast_a._storage.kind == fast_out._storage.kind == FLOAT
            and fast_a._ndim > 1
            and not _is_contiguous(fast_a)
            and fast_out._shape == fast_a._shape
            and _is_contiguous(fast_out)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_a)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                fast_result_data = <double*>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(
                    fast_a,
                    fast_result_data,
                    fast_size,
                    fast_scalar,
                    3,
                    fast_reverse,
                    &fast_divide_by_zero,
                    &fast_invalid,
                )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a is not None
            and fast_a._storage.kind == FLOAT
            and fast_out._storage.kind == FLOAT
            and fast_out._shape == fast_a._shape
            and (fast_a._ndim == 1 or _is_contiguous(fast_a))
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_a)
            if fast_size:
                fast_step = fast_a._steps[0] if fast_a._ndim == 1 else 1
                fast_data = <double*>fast_a._storage.data + fast_a._offset
                if _is_contiguous(fast_a) and _is_contiguous(fast_out):
                    fast_out._require_writable()
                    fast_temporary = _output_needs_temporary(
                        fast_out, fast_a, None, fast_size, True
                    )
                    if fast_temporary:
                        fast_result = _new_array(fast_a._shape, FLOAT, False)
                        fast_result_data = <double*>fast_result._storage.data
                    else:
                        fast_result_data = (
                            <double*>fast_out._storage.data + fast_out._offset
                        )
                    _begin_float_errors(&saved_errors)
                    if not fast_reverse and _float_magnitude_bits(fast_scalar) != 0:
                        _float_scalar_divide(
                            fast_data, fast_result_data, fast_size, fast_scalar, False
                        )
                    elif fast_reverse:
                        _divide_contiguous_with_zeros(
                            &fast_scalar,
                            fast_data,
                            fast_result_data,
                            fast_size,
                            0,
                            1,
                            &fast_divide_by_zero,
                            &fast_invalid,
                        )
                    else:
                        _divide_contiguous_with_zeros(
                            fast_data,
                            &fast_scalar,
                            fast_result_data,
                            fast_size,
                            1,
                            0,
                            &fast_divide_by_zero,
                            &fast_invalid,
                        )
                    _finish_float_errors(
                        &saved_errors, 3, fast_divide_by_zero, fast_invalid
                    )
                    if fast_temporary:
                        memcpy(
                            <double*>fast_out._storage.data + fast_out._offset,
                            fast_result._storage.data,
                            fast_size * sizeof(double),
                        )
                    return fast_out
                if _is_contiguous(fast_out) and _strided_output_safe(
                    fast_a, fast_out, fast_size
                ):
                    fast_out._require_writable()
                    fast_result_data = (
                        <double*>fast_out._storage.data + fast_out._offset
                    )
                    _begin_float_errors(&saved_errors)
                    if fast_reverse:
                        _divide_strided_with_zeros(
                            &fast_scalar,
                            fast_data,
                            fast_result_data,
                            fast_size,
                            0,
                            fast_step,
                            &fast_divide_by_zero,
                            &fast_invalid,
                        )
                    elif _float_magnitude_bits(fast_scalar) != 0:
                        _broadcast_float_row(
                            fast_data,
                            &fast_scalar,
                            fast_result_data,
                            fast_size,
                            fast_step,
                            0,
                            3,
                        )
                    else:
                        _divide_strided_with_zeros(
                            fast_data,
                            &fast_scalar,
                            fast_result_data,
                            fast_size,
                            fast_step,
                            0,
                            &fast_divide_by_zero,
                            &fast_invalid,
                        )
                    _finish_float_errors(
                        &saved_errors, 3, fast_divide_by_zero, fast_invalid
                    )
                    return fast_out
                if fast_reverse:
                    if fast_a._ndim == 1:
                        fast_valid_divisors = _nonzero_strided_divisors(
                            fast_data, fast_size, fast_step
                        )
                    else:
                        fast_valid_divisors = _nonzero_divisors(fast_data, fast_size)
                else:
                    fast_valid_divisors = fast_scalar != 0.0
                if fast_valid_divisors:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double*>fast_result._storage.data
                    _begin_float_errors(&saved_errors)
                    if fast_a._ndim == 1:
                        if fast_reverse:
                            _broadcast_float_row(
                                &fast_scalar,
                                fast_data,
                                fast_result_data,
                                fast_size,
                                0,
                                fast_step,
                                3,
                            )
                        else:
                            _broadcast_float_row(
                                fast_data,
                                &fast_scalar,
                                fast_result_data,
                                fast_size,
                                fast_step,
                                0,
                                3,
                            )
                    else:
                        _float_scalar_divide(
                            fast_data,
                            fast_result_data,
                            fast_size,
                            fast_scalar,
                            fast_reverse,
                        )
                    _finish_float_errors(&saved_errors, 3, False, False)
                    fast_out._assign(fast_result)
                    return fast_out
    if isinstance(left, nvarray) and isinstance(right, nvarray):
        fast_a, fast_b, fast_out = left, right, out
        if (
            fast_a._storage.kind
            == fast_b._storage.kind
            == fast_out._storage.kind
            == FLOAT
            and fast_a._shape == fast_b._shape == fast_out._shape
            and not _is_contiguous(fast_out)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_out)
            if (
                fast_size
                and _strided_output_safe(fast_a, fast_out, fast_size)
                and _strided_output_safe(fast_b, fast_out, fast_size)
            ):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_arrays_output(
                    fast_a,
                    fast_b,
                    fast_out,
                    fast_size,
                    3,
                    &fast_divide_by_zero,
                    &fast_invalid,
                )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a._storage.kind == fast_b._storage.kind == INT
            and fast_out._storage.kind == FLOAT
            and not fast_out._storage.readonly
            and fast_a._shape == fast_b._shape == fast_out._shape
            and _is_contiguous(fast_a)
            and _is_contiguous(fast_b)
            and _is_contiguous(fast_out)
        ):
            fast_size = _array_size(fast_a)
            if (
                fast_size
                and not _contiguous_storage_overlaps(
                    fast_out, fast_size, fast_a, fast_size
                )
                and not _contiguous_storage_overlaps(
                    fast_out, fast_size, fast_b, fast_size
                )
            ):
                fast_int_left = <int64_t*>fast_a._storage.data + fast_a._offset
                fast_int_right = <int64_t*>fast_b._storage.data + fast_b._offset
                fast_result_data = <double*>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_i in range(fast_size):
                    fast_result_data[fast_i] = _divide_with_zero(
                        <double>fast_int_left[fast_i], <double>fast_int_right[fast_i],
                        &fast_divide_by_zero,
                        &fast_invalid,
                    )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a._storage.kind
            == fast_b._storage.kind
            == fast_out._storage.kind
            == FLOAT
            and fast_a._ndim >= 1
            and fast_b._ndim >= 1
            and fast_a._shape != fast_b._shape
            and _is_contiguous(fast_out)
            and _broadcasts_to(fast_a, fast_out)
            and _broadcasts_to(fast_b, fast_out)
            and _broadcast_shape(fast_a._shape, fast_b._shape) == fast_out._shape
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_out)
            if (
                fast_size
                and _strided_output_safe(fast_a, fast_out, fast_size)
                and _strided_output_safe(fast_b, fast_out, fast_size)
            ):
                fast_out._require_writable()
                fast_result_data = <double*>fast_out._storage.data + fast_out._offset
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    _divide_strided_with_zeros(
                        <double*
                        >fast_a._storage.data + fast_rows.ai,
                        <double*
                        >fast_b._storage.data + fast_rows.bi,
                        fast_result_data + fast_row * fast_rows.inner,
                        fast_rows.inner,
                        fast_rows.step_a,
                        fast_rows.step_b,
                        &fast_divide_by_zero,
                        &fast_invalid,
                    )
                    _broadcast_rows_next(&fast_rows)
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a._storage.kind
            == fast_b._storage.kind
            == fast_out._storage.kind
            == FLOAT
            and fast_a._shape == fast_b._shape == fast_out._shape
            and (not _is_contiguous(fast_a) or not _is_contiguous(fast_b))
            and _is_contiguous(fast_out)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_a)
            if (
                fast_size
                and _strided_output_safe(fast_a, fast_out, fast_size)
                and _strided_output_safe(fast_b, fast_out, fast_size)
            ):
                fast_out._require_writable()
                fast_result_data = <double*>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(
                    fast_a,
                    fast_b,
                    fast_out,
                    fast_result_data,
                    fast_size,
                    &fast_divide_by_zero,
                    &fast_invalid,
                )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                return fast_out
        if (
            fast_a._storage.kind == FLOAT
            and fast_b._storage.kind == FLOAT
            and fast_out._storage.kind == FLOAT
            and fast_a._shape == fast_b._shape == fast_out._shape
            and _is_contiguous(fast_a)
            and _is_contiguous(fast_b)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            fast_size = _array_size(fast_a)
            if fast_size:
                fast_out._require_writable()
                fast_left = <double*>fast_a._storage.data + fast_a._offset
                fast_right = <double*>fast_b._storage.data + fast_b._offset
                fast_contiguous = _is_contiguous(fast_out)
                if (
                    not fast_contiguous
                    and not fast_a._storage.has_buffer
                    and not fast_b._storage.has_buffer
                    and not fast_out._storage.has_buffer
                    and fast_out._storage != fast_a._storage
                    and fast_out._storage != fast_b._storage
                ):
                    fast_temporary = False
                else:
                    fast_temporary = _output_needs_temporary(
                        fast_out, fast_a, fast_b, fast_size, fast_contiguous
                    )
                if fast_temporary:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double*>fast_result._storage.data
                else:
                    fast_result_data = (
                        <double*>fast_out._storage.data + fast_out._offset
                    )
                _begin_float_errors(&saved_errors)
                if fast_temporary or fast_contiguous:
                    _divide_contiguous_with_zeros(
                        fast_left,
                        fast_right,
                        fast_result_data,
                        fast_size,
                        1,
                        1,
                        &fast_divide_by_zero,
                        &fast_invalid,
                    )
                else:
                    for fast_i in range(fast_size):
                        (<double*>fast_out._storage.data)[
                            fast_out._linear_offset(fast_i)
                        ] = _divide_with_zero(
                            fast_left[fast_i],
                            fast_right[fast_i],
                            &fast_divide_by_zero,
                            &fast_invalid,
                        )
                _finish_float_errors(
                    &saved_errors, 3, fast_divide_by_zero, fast_invalid
                )
                if fast_temporary and fast_contiguous:
                    memcpy(
                        <double*>fast_out._storage.data + fast_out._offset,
                        fast_result._storage.data,
                        fast_size * sizeof(double),
                    )
                elif fast_temporary:
                    fast_out._assign(fast_result)
                return fast_out
    cdef nvarray a = _as_array(left)
    cdef nvarray b = _as_array(right)
    cdef tuple shape = _broadcast_shape(a._shape, b._shape)
    cdef nvarray result
    cdef nvarray output
    cdef Py_ssize_t i, ai, bi, size
    cdef double x, y, z
    cdef bint divide_by_zero = False, invalid = False
    output = fast_out
    _check_output_result(output, shape, FLOAT)
    size = _shape_size(shape)
    if not size:
        return output
    if (
        a._storage.kind != BOOL
        and b._storage.kind != BOOL
        and (a._storage.kind == INT or b._storage.kind == INT)
        and _strided_output_safe(a, output, size)
        and _strided_output_safe(b, output, size)
    ):
        _begin_float_errors(&saved_errors)
        _divide_broadcast_output(a, b, output, size, &divide_by_zero, &invalid)
        _finish_float_errors(&saved_errors, 3, divide_by_zero, invalid)
        return output
    result = _new_array(shape, FLOAT, False)
    _begin_float_errors(&saved_errors)
    for i in range(size):
        ai = _fast_broadcast_offset(a, result, i)
        bi = _fast_broadcast_offset(b, result, i)
        x, y = _read_double(a._storage, ai), _read_double(b._storage, bi)
        if y == 0:
            if c_isnan(x):
                z = x
            elif x == 0:
                z = NAN
                invalid = True
            else:
                z = c_copysign(INFINITY, x) * c_copysign(1.0, y)
                divide_by_zero = divide_by_zero or (x != INFINITY and x != -INFINITY)
        else:
            z = x / y
        _write_double(result._storage, i, z)
    if size:
        _finish_float_errors(&saved_errors, 3, divide_by_zero, invalid)
    return _copy_output(result, output)


true_divide = divide


cdef extern from *:
    """
    static Py_ssize_t nvarray_divide_span(const int64_t *source, Py_ssize_t size) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        if (size >= 512 && nvarray_can_reorder_float_elements()) {
            const Py_ssize_t period = nvarray_candidate_period(source, size, 64);
            if (period && !memcmp(source, source + period, (size - period) * sizeof(int64_t))) {
                // Use a whole number of periods per copy, even for a constant divisor.
                return ((64 + period - 1) / period) * period;
            }
        }
    #endif
        return size;
    }
    """
    Py_ssize_t nvarray_divide_span(const int64_t *source, Py_ssize_t size) noexcept


@cython.cdivision(True)
cdef void _integer_scalar_true_division(
    const int64_t *source,
    double *out,
    Py_ssize_t size,
    double scalar,
    bint reverse,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef Py_ssize_t i, j, span = nvarray_divide_span(source, size)
    if reverse:
        for i in range(span):
            if source[i] == 0:
                for j in range(span):
                    out[j] = _divide_with_zero(
                        scalar, <double>source[j], divide_by_zero, invalid
                    )
                break
        else:
            for i in range(span):
                out[i] = scalar / <double>source[i]
    elif scalar != 0.0:
        for i in range(span):
            out[i] = <double>source[i] / scalar
    else:
        for i in range(span):
            out[i] = _divide_with_zero(
                <double>source[i], scalar, divide_by_zero, invalid
            )
    if span < size:
        nvarray_repeat_double_period(out, size, span)

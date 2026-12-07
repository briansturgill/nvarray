@cython.cdivision(True)
cdef inline double _divide_with_zero(double x, double y, bint *divide_by_zero,
                                     bint *invalid) noexcept:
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
cdef void _divide_contiguous_with_zeros(double *left, double *right, double *out,
                                        Py_ssize_t size, Py_ssize_t left_step,
                                        Py_ssize_t right_step, bint *divide_by_zero,
                                        bint *invalid) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(left, right, out, size, left_step, right_step)
    for i in range(i, size):
        out[i] = _divide_with_zero(left[i * left_step], right[i * right_step],
                                   divide_by_zero, invalid)


cdef void _divide_strided_with_zeros(double *left, double *right, double *out,
                                     Py_ssize_t size, Py_ssize_t left_step,
                                     Py_ssize_t right_step, bint *divide_by_zero,
                                     bint *invalid) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(left, right, out, size, left_step, right_step)
    if i == 0 and _nonzero_strided_divisors(right, size, right_step):
        _broadcast_float_row(left, right, out, size, left_step, right_step, 3)
        return
    for i in range(i, size):
        out[i] = _divide_with_zero(left[i * left_step], right[i * right_step],
                                   divide_by_zero, invalid)


cdef bint _contiguous_storage_overlaps(nvarray a, Py_ssize_t a_size,
                                       nvarray b, Py_ssize_t b_size) noexcept:
    cdef uintptr_t a_start = <uintptr_t>(<char *>a._storage.data + a._offset * _itemsize(a._storage.kind))
    cdef uintptr_t b_start = <uintptr_t>(<char *>b._storage.data + b._offset * _itemsize(b._storage.kind))
    cdef uintptr_t a_width = <uintptr_t>a_size * _itemsize(a._storage.kind)
    cdef uintptr_t b_width = <uintptr_t>b_size * _itemsize(b._storage.kind)
    return a_start < b_start + b_width and b_start < a_start + a_width


cdef bint _strided_storage_overlaps_output(nvarray source, nvarray output,
                                            Py_ssize_t output_size) noexcept:
    cdef Py_ssize_t axis, span, low = source._offset, high = source._offset
    cdef Py_ssize_t output_low = output._offset, output_high = output._offset
    cdef Py_ssize_t source_itemsize = _itemsize(source._storage.kind)
    cdef Py_ssize_t output_itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t low_address, high_address
    cdef uintptr_t output_start, output_end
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
    low_address = <uintptr_t>(<char *>source._storage.data + low * source_itemsize)
    high_address = <uintptr_t>(<char *>source._storage.data + high * source_itemsize)
    output_start = <uintptr_t>(<char *>output._storage.data + output_low * output_itemsize)
    output_end = <uintptr_t>(<char *>output._storage.data + output_high * output_itemsize) + output_itemsize
    return low_address < output_end and high_address + source_itemsize > output_start


cdef bint _strided_output_safe(nvarray source, nvarray output, Py_ssize_t size) noexcept:
    cdef Py_ssize_t axis
    cdef uintptr_t source_start, output_start
    if (not source._storage.has_buffer and not output._storage.has_buffer
            and source._storage is not output._storage):
        return True
    if (source._storage.kind == output._storage.kind and source._shape == output._shape):
        source_start = <uintptr_t>(<char *>source._storage.data
                                   + source._offset * _itemsize(source._storage.kind))
        output_start = <uintptr_t>(<char *>output._storage.data
                                   + output._offset * _itemsize(output._storage.kind))
        if source_start == output_start:
            for axis in range(source._ndim):
                if source._steps[axis] != output._steps[axis]:
                    break
            else:
                return True
    return not _strided_storage_overlaps_output(source, output, size)


cdef bint _output_needs_temporary(nvarray output, nvarray left, nvarray right,
                                    Py_ssize_t size, bint contiguous) noexcept:
    cdef Py_ssize_t itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t left_start = <uintptr_t>(<char *>left._storage.data + left._offset * itemsize)
    cdef uintptr_t right_start = 0
    cdef uintptr_t output_start = <uintptr_t>(<char *>output._storage.data + output._offset * itemsize)
    cdef uintptr_t width = <uintptr_t>size * itemsize
    cdef uintptr_t address, low_address, high_address
    cdef Py_ssize_t i, low = output._offset, high = output._offset, span
    if right is not None:
        right_start = <uintptr_t>(<char *>right._storage.data + right._offset * itemsize)
    if contiguous:
        if size == 1:
            for i in range(output._ndim):
                if ((output_start == left_start and output._steps[i] != left._steps[i])
                        or (right is not None and output_start == right_start
                            and output._steps[i] != right._steps[i])):
                    return True
        return ((output_start > left_start and output_start - left_start < width)
                or (right is not None and output_start > right_start
                    and output_start - right_start < width))
    for i in range(output._ndim):
        span = (output._dims[i] - 1) * output._steps[i]
        if span < 0:
            low += span
        else:
            high += span
    low_address = <uintptr_t>(<char *>output._storage.data + low * itemsize)
    high_address = <uintptr_t>(<char *>output._storage.data + high * itemsize)
    if ((high_address < left_start or low_address >= left_start + width)
            and (right is None or high_address < right_start or low_address >= right_start + width)):
        return False
    for i in range(size):
        address = <uintptr_t>(<char *>output._storage.data + output._linear_offset(i) * itemsize)
        if ((address >= left_start and address - left_start < width)
                or (right is not None and address >= right_start and address - right_start < width)):
            return True
    return False


def divide(left, right, out=None, *, where=True):
    """Divide elementwise, producing floats; `true_divide` is an alias.

    `out`, when supplied, must be a writable float array of the exact
    broadcast shape. Without `out`, masked-off values are zero.
    """
    cdef nvarray fast_a = None, fast_b = None, fast_out, fast_result, fast_mask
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
    cdef _BroadcastRows fast_rows, fast_mask_rows
    cdef fexcept_t saved_errors
    if out is None and where is True:
        return _binary(left, right, 3)
    if isinstance(where, nvarray) and isinstance(out, nvarray):
        fast_mask, fast_out = where, out
        if isinstance(left, nvarray) and isinstance(right, nvarray):
            fast_a, fast_b = left, right
            fast_left_step = fast_right_step = 1
        elif isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
            fast_left_step, fast_right_step = 1, 0
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_left_step, fast_right_step = 0, 1
        if (fast_a is not None and fast_b is not None
                and _masked_integral_mixed_arithmetic(fast_a, fast_b, fast_mask, fast_out, 3)):
            return fast_out
        if (fast_a is not None and fast_b is not None
                and fast_a._ndim == fast_out._ndim == 2 and fast_b._ndim > 0
                and fast_mask._ndim > 0 and not fast_out._storage.readonly
                and fast_a._storage.kind == fast_b._storage.kind == INT
                and fast_out._storage.kind == FLOAT and fast_mask._storage.kind == BOOL
                and fast_a._shape == fast_out._shape and _direct_output_layout(fast_out)
                and _broadcasts_to(fast_b, fast_out) and _broadcasts_to(fast_mask, fast_out)
                and not fast_out._storage.has_buffer and not fast_a._storage.has_buffer
                and not fast_b._storage.has_buffer and not fast_mask._storage.has_buffer
                and fast_out._storage is not fast_a._storage
                and fast_out._storage is not fast_b._storage
                and fast_out._storage is not fast_mask._storage
                and nvarray_can_defer_divide()):
            fast_size = _shape_size(fast_out._shape)
            fast_right_size = _shape_size(fast_b._shape)
            if fast_size >= 16 and fast_right_size <= fast_size // 4:
                fast_valid_divisors = True
                for fast_i in range(fast_right_size):
                    if (<int64_t *>fast_b._storage.data)[fast_b._linear_offset(fast_i)] == 0:
                        fast_valid_divisors = False
                        break
                if fast_valid_divisors:
                    _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                    _broadcast_rows_init(&fast_mask_rows, fast_mask, fast_mask, fast_out, fast_size)
                    _begin_float_errors(&saved_errors)
                    for fast_row in range(fast_rows.rows):
                        if fast_rows.inner == fast_out._dims[1]:
                            fast_output_offset = fast_out._offset + fast_row * fast_out._steps[0]
                        else:
                            fast_output_offset = fast_out._linear_offset(fast_row * fast_rows.inner)
                        _masked_integer_true_division(
                            <int64_t *>fast_a._storage.data + fast_rows.ai,
                            <int64_t *>fast_b._storage.data + fast_rows.bi,
                            <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                            <double *>fast_out._storage.data + fast_output_offset,
                            fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                            fast_mask_rows.step_a, fast_out._steps[1],
                            &fast_divide_by_zero, &fast_invalid)
                        _broadcast_rows_next(&fast_rows)
                        _broadcast_rows_next(&fast_mask_rows)
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
        if (fast_a is not None and fast_b is not None and fast_out._ndim > 0
                and fast_a._ndim > 0 and fast_b._ndim > 0 and fast_mask._ndim > 0
                and fast_out._storage.kind == FLOAT and fast_mask._storage.kind == BOOL
                and ((fast_a._storage.kind == FLOAT) != (fast_b._storage.kind == FLOAT)
                     or fast_a._storage.kind == fast_b._storage.kind == INT)
                and _broadcast_shape(_broadcast_shape(fast_a._shape, fast_b._shape),
                                     fast_mask._shape) == fast_out._shape):
            fast_result = _copy_array(fast_out)
            fast_size = _shape_size(fast_out._shape)
            if fast_size:
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_result, fast_size)
                _broadcast_rows_init(&fast_mask_rows, fast_mask, fast_mask, fast_result, fast_size)
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    fast_result_data = <double *>fast_result._storage.data + fast_row * fast_rows.inner
                    if fast_a._storage.kind == fast_b._storage.kind == INT:
                        _masked_integer_true_division(
                            <int64_t *>fast_a._storage.data + fast_rows.ai,
                            <int64_t *>fast_b._storage.data + fast_rows.bi,
                            <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                            fast_result_data, fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                            fast_mask_rows.step_a, 1, &fast_divide_by_zero, &fast_invalid)
                    elif fast_a._storage.kind == FLOAT:
                        if fast_b._storage.kind == INT:
                            _masked_mixed_float_division(
                                <double *>fast_a._storage.data + fast_rows.ai,
                                <int64_t *>fast_b._storage.data + fast_rows.bi,
                                <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                                fast_result_data, fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                                fast_mask_rows.step_a, 3, False, &fast_divide_by_zero, &fast_invalid)
                        else:
                            _masked_mixed_float_division(
                                <double *>fast_a._storage.data + fast_rows.ai,
                                <unsigned char *>fast_b._storage.data + fast_rows.bi,
                                <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                                fast_result_data, fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                                fast_mask_rows.step_a, 3, False, &fast_divide_by_zero, &fast_invalid)
                    elif fast_a._storage.kind == INT:
                        _masked_mixed_float_division(
                            <double *>fast_b._storage.data + fast_rows.bi,
                            <int64_t *>fast_a._storage.data + fast_rows.ai,
                            <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                            fast_result_data, fast_rows.inner, fast_rows.step_b, fast_rows.step_a,
                            fast_mask_rows.step_a, 3, True, &fast_divide_by_zero, &fast_invalid)
                    else:
                        _masked_mixed_float_division(
                            <double *>fast_b._storage.data + fast_rows.bi,
                            <unsigned char *>fast_a._storage.data + fast_rows.ai,
                            <unsigned char *>fast_mask._storage.data + fast_mask_rows.ai,
                            fast_result_data, fast_rows.inner, fast_rows.step_b, fast_rows.step_a,
                            fast_mask_rows.step_a, 3, True, &fast_divide_by_zero, &fast_invalid)
                    _broadcast_rows_next(&fast_rows)
                    _broadcast_rows_next(&fast_mask_rows)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
            fast_out._assign(fast_result)
            return fast_out
        if (fast_a is not None and fast_a._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                and fast_mask._storage.kind == BOOL
                and fast_a._shape == fast_mask._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_mask)
                and _is_contiguous(fast_out)
                and (fast_b is None or (fast_b._storage.kind == FLOAT
                     and fast_b._shape == fast_out._shape and _is_contiguous(fast_b)))):
            fast_size = _shape_size(fast_out._shape)
            if fast_size == 0:
                return fast_out
            if (not _contiguous_storage_overlaps(fast_out, fast_size, fast_a, fast_size)
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_mask, fast_size)
                    and (fast_b is None
                         or not _contiguous_storage_overlaps(fast_out, fast_size, fast_b, fast_size))):
                if fast_b is not None:
                    fast_left = <double *>fast_a._storage.data + fast_a._offset
                    fast_right = <double *>fast_b._storage.data + fast_b._offset
                elif fast_left_step:
                    fast_left = <double *>fast_a._storage.data + fast_a._offset
                    fast_right = &fast_scalar
                else:
                    fast_left = &fast_scalar
                    fast_right = <double *>fast_a._storage.data + fast_a._offset
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_i in range(fast_size):
                    if (<unsigned char *>fast_mask._storage.data)[fast_mask._offset + fast_i]:
                        fast_result_data[fast_i] = _divide_with_zero(
                            fast_left[fast_i * fast_left_step], fast_right[fast_i * fast_right_step],
                            &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (isinstance(left, nvarray) and isinstance(right, nvarray)):
            fast_a, fast_b = left, right
            if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                    and not fast_out._storage.readonly and fast_mask._storage.kind == BOOL
                    and fast_a._ndim >= 1 and fast_b._ndim == 1 and fast_mask._ndim == 1
                    and fast_b._shape == fast_mask._shape
                    and fast_a._shape == fast_out._shape
                    and fast_b._dims[0] == fast_a._dims[fast_a._ndim - 1]
                    and _is_contiguous(fast_a) and _is_contiguous(fast_b)
                    and _is_contiguous(fast_mask) and _is_contiguous(fast_out)):
                # Row-repeated divisor and mask over contiguous rows.
                fast_size = _shape_size(fast_out._shape)
                if fast_size == 0:
                    return fast_out
                fast_step = fast_b._dims[0]
                if (not _contiguous_storage_overlaps(fast_out, fast_size, fast_a, fast_size)
                        and not _contiguous_storage_overlaps(fast_out, fast_size, fast_b, fast_step)
                        and not _contiguous_storage_overlaps(fast_out, fast_size, fast_mask, fast_step)):
                    fast_out._require_writable()
                    fast_left = <double *>fast_a._storage.data + fast_a._offset
                    fast_right = <double *>fast_b._storage.data + fast_b._offset
                    fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                    _begin_float_errors(&saved_errors)
                    for fast_row in range(fast_size // fast_step):
                        for fast_i in range(fast_step):
                            if (<unsigned char *>fast_mask._storage.data)[
                                    fast_mask._offset + fast_i]:
                                fast_result_data[fast_row * fast_step + fast_i] = (
                                    _divide_with_zero(
                                        fast_left[fast_row * fast_step + fast_i],
                                        fast_right[fast_i],
                                        &fast_divide_by_zero, &fast_invalid))
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
            if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                    and not fast_out._storage.readonly and fast_mask._storage.kind == BOOL
                    and _is_contiguous(fast_out) and _broadcasts_to(fast_mask, fast_out)
                    and _broadcasts_to(fast_a, fast_out)
                    and _broadcasts_to(fast_b, fast_out)
                    and not fast_out._storage.has_buffer and not fast_a._storage.has_buffer
                    and not fast_b._storage.has_buffer and not fast_mask._storage.has_buffer
                    and fast_out._storage is not fast_a._storage
                    and fast_out._storage is not fast_b._storage
                    and fast_out._storage is not fast_mask._storage):
                fast_size = _shape_size(fast_out._shape)
                if fast_size == 0:
                    return fast_out
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                _broadcast_rows_init(&fast_mask_rows, fast_mask, fast_mask, fast_out, fast_size)
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    fast_left = <double *>fast_a._storage.data + fast_rows.ai
                    fast_right = <double *>fast_b._storage.data + fast_rows.bi
                    for fast_i in range(fast_rows.inner):
                        if (<unsigned char *>fast_mask._storage.data)[
                                fast_mask_rows.ai + fast_i * fast_mask_rows.step_a]:
                            fast_result_data[fast_row * fast_rows.inner + fast_i] = _divide_with_zero(
                                fast_left[fast_i * fast_rows.step_a],
                                fast_right[fast_i * fast_rows.step_b],
                                &fast_divide_by_zero, &fast_invalid)
                    _broadcast_rows_next(&fast_rows)
                    _broadcast_rows_next(&fast_mask_rows)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
    if (isinstance(where, nvarray) and (out is None or isinstance(out, nvarray))
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        fast_a, fast_b, fast_mask = left, right, where
        if (fast_a._storage.kind == fast_b._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape and fast_a._ndim >= 1
                and fast_mask._storage.kind == BOOL and fast_mask._ndim >= 1
                and _broadcasts_to(fast_mask, fast_a)):
            fast_out = _new_array(fast_a._shape, FLOAT) if out is None else out
            if (fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                    and fast_out._shape == fast_a._shape):
                fast_size = _shape_size(fast_a._shape)
                if (_strided_output_safe(fast_a, fast_out, fast_size)
                        and _strided_output_safe(fast_b, fast_out, fast_size)
                        and _strided_output_safe(fast_mask, fast_out, fast_size)):
                    if fast_size:
                        _begin_float_errors(&saved_errors)
                        _masked_float_output(
                            fast_a, fast_b, fast_mask, fast_out, fast_size, 0.0, 3,
                            False, &fast_divide_by_zero, &fast_invalid)
                        _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
    if isinstance(where, nvarray) and (out is None or isinstance(out, nvarray)):
        fast_mask = where
        fast_a = None
        if isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
            fast_reverse = False
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_reverse = True
        if (fast_a is not None and fast_a._storage.kind == FLOAT and fast_a._ndim >= 1
                and fast_mask._storage.kind == BOOL and fast_mask._ndim >= 1
                and _broadcasts_to(fast_mask, fast_a)):
            fast_out = _new_array(fast_a._shape, FLOAT) if out is None else out
            if (fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                    and fast_out._shape == fast_a._shape):
                fast_size = _shape_size(fast_a._shape)
                if (_strided_output_safe(fast_a, fast_out, fast_size)
                        and _strided_output_safe(fast_mask, fast_out, fast_size)):
                    if fast_size:
                        _begin_float_errors(&saved_errors)
                        _masked_float_output(
                            fast_a, None, fast_mask, fast_out, fast_size, fast_scalar, 3,
                            fast_reverse, &fast_divide_by_zero, &fast_invalid)
                        _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
    if where is True and isinstance(out, nvarray):
        fast_out = out
        if isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_reverse = True
        if (fast_a is not None and fast_a._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim >= 1 and fast_out._shape == fast_a._shape
                and not _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_output(
                    fast_a, fast_out, fast_size, fast_scalar, 3, fast_reverse,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a is not None and fast_a._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim > 1 and not _is_contiguous(fast_a)
                and fast_out._shape == fast_a._shape and _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(
                    fast_a, fast_result_data, fast_size, fast_scalar, 3, fast_reverse,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a is not None and fast_a._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT and fast_out._shape == fast_a._shape
                and (fast_a._ndim == 1 or _is_contiguous(fast_a))
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size:
                fast_step = fast_a._steps[0] if fast_a._ndim == 1 else 1
                fast_data = <double *>fast_a._storage.data + fast_a._offset
                if _is_contiguous(fast_a) and _is_contiguous(fast_out):
                    fast_out._require_writable()
                    fast_temporary = _output_needs_temporary(fast_out, fast_a, None, fast_size, True)
                    if fast_temporary:
                        fast_result = _new_array(fast_a._shape, FLOAT, False)
                        fast_result_data = <double *>fast_result._storage.data
                    else:
                        fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                    _begin_float_errors(&saved_errors)
                    if not fast_reverse and _float_magnitude_bits(fast_scalar) != 0:
                        _float_scalar_divide(fast_data, fast_result_data, fast_size,
                                             fast_scalar, False)
                    elif fast_reverse:
                        _divide_contiguous_with_zeros(&fast_scalar, fast_data, fast_result_data,
                                                      fast_size, 0, 1, &fast_divide_by_zero, &fast_invalid)
                    else:
                        _divide_contiguous_with_zeros(fast_data, &fast_scalar, fast_result_data,
                                                      fast_size, 1, 0, &fast_divide_by_zero, &fast_invalid)
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    if fast_temporary:
                        memcpy(<double *>fast_out._storage.data + fast_out._offset,
                               fast_result._storage.data, fast_size * sizeof(double))
                    return fast_out
                if (_is_contiguous(fast_out)
                        and _strided_output_safe(fast_a, fast_out, fast_size)):
                    fast_out._require_writable()
                    fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                    _begin_float_errors(&saved_errors)
                    if fast_reverse:
                        _divide_strided_with_zeros(
                            &fast_scalar, fast_data, fast_result_data, fast_size, 0, fast_step,
                            &fast_divide_by_zero, &fast_invalid)
                    elif _float_magnitude_bits(fast_scalar) != 0:
                        _broadcast_float_row(fast_data, &fast_scalar, fast_result_data,
                                             fast_size, fast_step, 0, 3)
                    else:
                        _divide_strided_with_zeros(
                            fast_data, &fast_scalar, fast_result_data, fast_size, fast_step, 0,
                            &fast_divide_by_zero, &fast_invalid)
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
                if fast_reverse:
                    if fast_a._ndim == 1:
                        fast_valid_divisors = _nonzero_strided_divisors(
                            fast_data, fast_size, fast_step)
                    else:
                        fast_valid_divisors = _nonzero_divisors(fast_data, fast_size)
                else:
                    fast_valid_divisors = fast_scalar != 0.0
                if fast_valid_divisors:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double *>fast_result._storage.data
                    _begin_float_errors(&saved_errors)
                    if fast_a._ndim == 1:
                        if fast_reverse:
                            _broadcast_float_row(&fast_scalar, fast_data, fast_result_data,
                                                 fast_size, 0, fast_step, 3)
                        else:
                            _broadcast_float_row(fast_data, &fast_scalar, fast_result_data,
                                                 fast_size, fast_step, 0, 3)
                    else:
                        _float_scalar_divide(fast_data, fast_result_data, fast_size,
                                             fast_scalar, fast_reverse)
                    _finish_float_errors(&saved_errors, 3, False, False)
                    fast_out._assign(fast_result)
                    return fast_out
    if (where is True and isinstance(left, nvarray) and isinstance(right, nvarray)
            and isinstance(out, nvarray)):
        fast_a, fast_b, fast_out = left, right, out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and not _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_out._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_arrays_output(
                    fast_a, fast_b, fast_out, fast_size, 3,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == INT
                and fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                and fast_a._shape == fast_b._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_b)
                and _is_contiguous(fast_out)):
            fast_size = _shape_size(fast_a._shape)
            if (fast_size
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_a, fast_size)
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_b, fast_size)):
                fast_int_left = <int64_t *>fast_a._storage.data + fast_a._offset
                fast_int_right = <int64_t *>fast_b._storage.data + fast_b._offset
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_i in range(fast_size):
                    fast_result_data[fast_i] = _divide_with_zero(
                        <double>fast_int_left[fast_i], <double>fast_int_right[fast_i],
                        &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim >= 1 and fast_b._ndim >= 1
                and fast_a._shape != fast_b._shape and _is_contiguous(fast_out)
                and _broadcasts_to(fast_a, fast_out) and _broadcasts_to(fast_b, fast_out)
                and _broadcast_shape(fast_a._shape, fast_b._shape) == fast_out._shape
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_out._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    _divide_strided_with_zeros(
                        <double *>fast_a._storage.data + fast_rows.ai,
                        <double *>fast_b._storage.data + fast_rows.bi,
                        fast_result_data + fast_row * fast_rows.inner,
                        fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                        &fast_divide_by_zero, &fast_invalid)
                    _broadcast_rows_next(&fast_rows)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and (not _is_contiguous(fast_a) or not _is_contiguous(fast_b))
                and _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(
                    fast_a, fast_b, fast_out, fast_result_data, fast_size,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == FLOAT and fast_b._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_b)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size:
                fast_out._require_writable()
                fast_left = <double *>fast_a._storage.data + fast_a._offset
                fast_right = <double *>fast_b._storage.data + fast_b._offset
                fast_contiguous = _is_contiguous(fast_out)
                if (not fast_contiguous and not fast_a._storage.has_buffer
                        and not fast_b._storage.has_buffer and not fast_out._storage.has_buffer
                        and fast_out._storage is not fast_a._storage
                        and fast_out._storage is not fast_b._storage):
                    fast_temporary = False
                else:
                    fast_temporary = _output_needs_temporary(
                        fast_out, fast_a, fast_b, fast_size, fast_contiguous)
                if fast_temporary:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double *>fast_result._storage.data
                else:
                    fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                if fast_temporary or fast_contiguous:
                    _divide_contiguous_with_zeros(fast_left, fast_right, fast_result_data,
                                                  fast_size, 1, 1, &fast_divide_by_zero, &fast_invalid)
                else:
                    for fast_i in range(fast_size):
                        (<double *>fast_out._storage.data)[fast_out._linear_offset(fast_i)] = _divide_with_zero(
                            fast_left[fast_i], fast_right[fast_i], &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                if fast_temporary and fast_contiguous:
                    memcpy(<double *>fast_out._storage.data + fast_out._offset,
                           fast_result._storage.data, fast_size * sizeof(double))
                elif fast_temporary:
                    fast_out._assign(fast_result)
                return fast_out
    cdef nvarray a = _as_array(left)
    cdef nvarray b = _as_array(right)
    cdef nvarray mask = _as_array(where)
    cdef tuple shape = _broadcast_shape(_broadcast_shape(a._shape, b._shape), mask._shape)
    cdef nvarray result
    cdef nvarray output
    cdef Py_ssize_t i, ai, bi, size
    cdef double x, y, z
    cdef bint divide_by_zero = False, invalid = False
    if out is not None:
        if not isinstance(out, nvarray):
            raise TypeError("out must be a nvarray")
        output = out
        if output._shape != shape or output._storage.kind != FLOAT:
            raise ValueError("out must be a float array with the broadcast shape")
        result = output.copy()
    else:
        result = _new_array(shape, FLOAT)
    size = _shape_size(shape)
    if size:
        _begin_float_errors(&saved_errors)
    for i in range(size):
        if _read_double(mask._storage, _fast_broadcast_offset(mask, result, i)) == 0:
            continue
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
    if out is not None:
        output._assign(result)
        return output
    return _scalar_result(
        result, _is_scalar_input(left) and _is_scalar_input(right)
        and _is_scalar_input(where)
    )


true_divide = divide



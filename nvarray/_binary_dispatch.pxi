cdef bint _masked_integral_mixed_arithmetic(nvarray a, nvarray b, nvarray mask,
                                            nvarray output, int op) except -1:
    cdef Py_ssize_t size, right_size, i, row, output_offset, scanned
    cdef int64_t iy
    cdef double *ap
    cdef _BroadcastRows broadcast_rows, mask_rows
    cdef fexcept_t saved_errors
    if (output._storage.readonly or not NVARRAY_IEEE_BINARY64
            or sizeof(double) != sizeof(uint64_t) or not nvarray_can_defer_divide()
            or a._ndim != 2 or output._ndim != 2 or b._ndim == 0 or mask._ndim == 0
            or a._shape != output._shape or output._storage.kind != FLOAT
            or mask._storage.kind != BOOL
            or not ((a._storage.kind == FLOAT and b._storage.kind == INT)
                    or (a._storage.kind == INT and b._storage.kind == FLOAT))
            or not _direct_output_layout(output) or not _broadcasts_to(b, output)
            or not _broadcasts_to(mask, output)
            or output._storage.has_buffer or a._storage.has_buffer
            or b._storage.has_buffer or mask._storage.has_buffer
            or output._storage is a._storage or output._storage is b._storage
            or output._storage is mask._storage):
        return False
    size = _shape_size(output._shape)
    right_size = _shape_size(b._shape)
    if size < 16 or right_size > size // 4:
        return False
    for i in range(right_size):
        if b._storage.kind == INT:
            iy = (<int64_t *>b._storage.data)[b._linear_offset(i)]
            if ((op == 5 and (iy < 0 or iy > 4))
                    or (op != 5 and (iy == 0 or iy < -<int64_t>9007199254740992
                                     or iy > <int64_t>9007199254740992))):
                return False
        else:
            ap = <double *>b._storage.data + b._linear_offset(i)
            if (not _finite_integral_float_53(ap)
                    or (op == 5 and (ap[0] < 0 or ap[0] > 4))
                    or (op != 5 and ap[0] == 0)):
                return False
    if (a._storage.kind == FLOAT
            and (_is_contiguous(a) or
                 (a._steps[1] == -1 and a._steps[0] == -a._dims[1]))):
        ap = <double *>a._storage.data + a._offset
        if not _is_contiguous(a):
            ap -= size - 1
        scanned = nvarray_integral_float_53_neon(ap, size)
        if scanned < 0:
            return False
        for i in range(scanned, size):
            if not _finite_integral_float_53(ap + i):
                return False
    else:
        for row in range(a._dims[0]):
            for i in range(a._dims[1]):
                if a._storage.kind == FLOAT:
                    ap = <double *>a._storage.data + a._offset + row * a._steps[0] + i * a._steps[1]
                    if not _finite_integral_float_53(ap):
                        return False
                else:
                    iy = (<int64_t *>a._storage.data)[a._offset + row * a._steps[0] + i * a._steps[1]]
                    if iy < -<int64_t>9007199254740992 or iy > <int64_t>9007199254740992:
                        return False
    _broadcast_rows_init(&broadcast_rows, a, b, output, size)
    _broadcast_rows_init(&mask_rows, mask, mask, output, size)
    _begin_float_errors(&saved_errors)
    for row in range(broadcast_rows.rows):
        if broadcast_rows.inner == output._dims[1]:
            output_offset = output._offset + row * output._steps[0]
        else:
            output_offset = output._linear_offset(row * broadcast_rows.inner)
        if op == 5 and a._storage.kind == FLOAT:
            _masked_integral_mixed_power(
                <double *>a._storage.data + broadcast_rows.ai,
                <int64_t *>b._storage.data + broadcast_rows.bi,
                <unsigned char *>mask._storage.data + mask_rows.ai,
                <double *>output._storage.data + output_offset,
                broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                mask_rows.step_a, output._steps[1], False)
        elif op == 5:
            _masked_integral_mixed_power(
                <double *>b._storage.data + broadcast_rows.bi,
                <int64_t *>a._storage.data + broadcast_rows.ai,
                <unsigned char *>mask._storage.data + mask_rows.ai,
                <double *>output._storage.data + output_offset,
                broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                mask_rows.step_a, output._steps[1], True)
        elif a._storage.kind == FLOAT:
            _masked_integral_float_division(
                <double *>a._storage.data + broadcast_rows.ai,
                <int64_t *>b._storage.data + broadcast_rows.bi,
                <unsigned char *>mask._storage.data + mask_rows.ai,
                <double *>output._storage.data + output_offset,
                broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                mask_rows.step_a, output._steps[1], op, False)
        else:
            _masked_integral_float_division(
                <double *>b._storage.data + broadcast_rows.bi,
                <int64_t *>a._storage.data + broadcast_rows.ai,
                <unsigned char *>mask._storage.data + mask_rows.ai,
                <double *>output._storage.data + output_offset,
                broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                mask_rows.step_a, output._steps[1], op, True)
        _broadcast_rows_next(&broadcast_rows)
        _broadcast_rows_next(&mask_rows)
    _finish_float_errors(&saved_errors, op, False, False)
    return True


cdef inline nvarray _contiguous_array_comparison(nvarray a, nvarray b, int op):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef nvarray result = _new_array(a._shape, BOOL, False)
    if a._storage.kind == FLOAT:
        _array_compare(<double *>a._storage.data + a._offset,
                       <double *>b._storage.data + b._offset,
                       <unsigned char *>result._storage.data, size, op)
    elif a._storage.kind == INT:
        _array_compare(<int64_t *>a._storage.data + a._offset,
                       <int64_t *>b._storage.data + b._offset,
                       <unsigned char *>result._storage.data, size, op)
    else:
        _array_compare(<unsigned char *>a._storage.data + a._offset,
                       <unsigned char *>b._storage.data + b._offset,
                       <unsigned char *>result._storage.data, size, op)
    return result


cdef nvarray _strided_2d_comparison(nvarray a, nvarray b, int op):
    cdef nvarray result = _new_array(a._shape, BOOL, False)
    cdef Py_ssize_t row
    cdef unsigned char *output
    if not a._dims[1]:
        return result
    for row in range(a._dims[0]):
        output = <unsigned char *>result._storage.data + row * a._dims[1]
        if a._storage.kind == FLOAT:
            _broadcast_compare_row(
                <double *>a._storage.data + a._offset + row * a._steps[0],
                <double *>b._storage.data + b._offset + row * b._steps[0],
                output, a._dims[1], a._steps[1], b._steps[1], op)
        elif a._storage.kind == INT:
            _broadcast_compare_row(
                <int64_t *>a._storage.data + a._offset + row * a._steps[0],
                <int64_t *>b._storage.data + b._offset + row * b._steps[0],
                output, a._dims[1], a._steps[1], b._steps[1], op)
        else:
            _broadcast_compare_row(
                <unsigned char *>a._storage.data + a._offset + row * a._steps[0],
                <unsigned char *>b._storage.data + b._offset + row * b._steps[0],
                output, a._dims[1], a._steps[1], b._steps[1], op)
    return result


cdef nvarray _integer_2d_arithmetic(nvarray a, nvarray b, int op):
    cdef nvarray result = _new_array(a._shape, a._storage.kind, False)
    cdef Py_ssize_t row
    if not a._dims[1]:
        return result
    for row in range(a._dims[0]):
        if a._storage.kind == INT:
            _broadcast_integer_arithmetic_row(
                <int64_t *>a._storage.data + a._offset + row * a._steps[0],
                <int64_t *>b._storage.data + b._offset + row * b._steps[0],
                <int64_t *>result._storage.data + row * a._dims[1],
                a._dims[1], a._steps[1], b._steps[1], op)
        else:
            _broadcast_integer_arithmetic_row(
                <unsigned char *>a._storage.data + a._offset + row * a._steps[0],
                <unsigned char *>b._storage.data + b._offset + row * b._steps[0],
                <unsigned char *>result._storage.data + row * a._dims[1],
                a._dims[1], a._steps[1], b._steps[1], op)
    return result


cdef nvarray _contiguous_integer_bitwise(nvarray a, nvarray b, int op):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef nvarray result = _new_array(a._shape, a._storage.kind, False)
    if op in (16, 17):
        if size:
            _contiguous_shift(<int64_t *>a._storage.data + a._offset,
                              <int64_t *>b._storage.data + b._offset,
                              <int64_t *>result._storage.data, size, op)
    elif a._storage.kind == INT:
        _array_bitwise(<int64_t *>a._storage.data + a._offset,
                       <int64_t *>b._storage.data + b._offset,
                       <int64_t *>result._storage.data, size, op)
    else:
        _array_bitwise(<unsigned char *>a._storage.data + a._offset,
                       <unsigned char *>b._storage.data + b._offset,
                       <unsigned char *>result._storage.data, size, op)
    return result


cdef nvarray _integer_array_floor_divide(nvarray a, nvarray b):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef bint divide_by_zero = False, overflow = False
    cdef nvarray result = _new_array(a._shape, INT, False)
    if size:
        _contiguous_floor_divide_int(
            <int64_t *>a._storage.data + a._offset,
            <int64_t *>b._storage.data + b._offset,
            <int64_t *>result._storage.data, size,
            a._steps[0] if a._ndim == 1 else 1,
            b._steps[0] if b._ndim == 1 else 1, &divide_by_zero, &overflow)
        if divide_by_zero:
            warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
    return result


cdef nvarray _float_array_floor_divide(nvarray a, nvarray b):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef fexcept_t saved_errors
    if size:
        _begin_float_errors(&saved_errors)
        _contiguous_floor_divide_float(
            <double *>a._storage.data + a._offset,
            <double *>b._storage.data + b._offset,
            <double *>result._storage.data, size, 1, 1)
        _finish_float_errors(&saved_errors, 14, False, False)
    return result


cdef object _binary(object left, object right, int op, object out=None, object where=True):
    cdef nvarray a = None, b = None, result, scalar_array = None, mask = None, output = None
    cdef object scalar_value = None
    cdef tuple shape
    cdef int kind, akind, bkind, scalar_kind
    cdef bint integer, reverse = False, scalar_contiguous = False, valid_divisors
    cdef bint deferred_divide_ok
    cdef bint options = out is not None or where is not True, large_compare = False
    cdef bint half_power = op == 5 and type(right) is float and PyFloat_AsDouble(right) == 0.5
    cdef Py_ssize_t i, ai, bi, size, step_a, step_b
    cdef double x, y, z, scalar = 0.0
    cdef double *ap
    cdef double *bp
    cdef double *out_data
    cdef unsigned char *comparison_out
    cdef int64_t ix, iy, iz, scalar_int = 0
    cdef unsigned char scalar_bool
    cdef int64_t *integer_out
    cdef bint divide_by_zero = False, invalid = False, overflow = False
    cdef bint float_errors = False, temporary_output, contiguous_inputs
    cdef fexcept_t saved_errors
    cdef int scalar_overflow, relation = 0, power_mode = 0
    cdef object fast
    cdef _BroadcastRows broadcast_rows, mask_rows
    cdef Py_ssize_t inner_pos = 0, row, output_offset, output_step
    cdef bint use_broadcast_rows = False, active, direct_integer_safe
    cdef Py_ssize_t right_size
    cdef uint64_t *int_left
    cdef uint64_t *int_right
    cdef uint64_t *int_result
    if (not options and op <= 3
            and type(left) is nvarray and type(right) is nvarray):
        a, b = left, right
        if (a._ndim == 1 and b._ndim == 1 and a._shape == b._shape
                and a._storage.kind == b._storage.kind == INT
                and a._steps[0] == b._steps[0] == 1):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT if op == 3 else INT, False)
            if not size:
                return result
            int_left = <uint64_t *>a._storage.data + a._offset
            int_right = <uint64_t *>b._storage.data + b._offset
            if op == 3:
                _begin_float_errors(&saved_errors)
                _contiguous_integer_true_division(
                    <int64_t *>int_left, <int64_t *>int_right,
                    <double *>result._storage.data, size, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            else:
                int_result = <uint64_t *>result._storage.data
                if op == 0:
                    i = nvarray_integer_add_neon(int_left, int_right, int_result, size)
                    for i in range(i, size): int_result[i] = int_left[i] + int_right[i]
                elif op == 1:
                    for i in range(size): int_result[i] = int_left[i] - int_right[i]
                else:
                    for i in range(size): int_result[i] = int_left[i] * int_right[i]
            return result
    if (not options and op in (4, 5)
            and type(left) is nvarray and type(right) is nvarray):
        a, b = left, right
        if (a._ndim == 1 and b._ndim == 1 and a._shape == b._shape
                and a._storage.kind == b._storage.kind == INT
                and a._steps[0] == b._steps[0] == 1):
            size = a._dims[0]
            result = _new_array(a._shape, INT, False)
            if size:
                if op == 5:
                    _contiguous_power_int(
                        <int64_t *>a._storage.data + a._offset,
                        <int64_t *>b._storage.data + b._offset,
                        <int64_t *>result._storage.data, size, 1, 1)
                else:
                    _contiguous_remainder_int(
                        <int64_t *>a._storage.data + a._offset,
                        <int64_t *>b._storage.data + b._offset,
                        <int64_t *>result._storage.data, size, 1, 1, &divide_by_zero)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in remainder", RuntimeWarning, stacklevel=2)
            return result
    if (not options and op == 14
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        a, b = left, right
        if (a._storage.kind == b._storage.kind == INT and a._shape == b._shape
                and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))):
            return _integer_array_floor_divide(a, b)
        if (a._storage.kind == b._storage.kind == FLOAT and a._shape == b._shape
                and _is_contiguous(a) and _is_contiguous(b)):
            return _float_array_floor_divide(a, b)
    if (not options and op in (6, 7, 15, 16, 17)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        a, b = left, right
        if (a._storage.kind == b._storage.kind and a._shape == b._shape
                and (a._storage.kind == INT or (a._storage.kind == BOOL and op < 16))
                and _is_contiguous(a) and _is_contiguous(b)):
            return _contiguous_integer_bitwise(a, b, op)
    if (not options and 8 <= op <= 13
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        a, b = left, right
        if a._storage.kind == b._storage.kind and a._shape == b._shape:
            if _is_contiguous(a) and _is_contiguous(b):
                return _contiguous_array_comparison(a, b, op)
            if a._ndim == 2:
                return _strided_2d_comparison(a, b, op)
    if (not options and op <= 2 and type(left) is nvarray and type(right) is nvarray
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a, b = left, right
        if (a._shape == b._shape and a._storage.kind == b._storage.kind == FLOAT
                and ((a._ndim == 1 and a._dims[0] >= 4
                      and a._steps[0] == b._steps[0] == 1)
                     or (a._ndim > 1 and _is_contiguous(a) and _is_contiguous(b)))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            ap = <double *>a._storage.data + a._offset
            bp = <double *>b._storage.data + b._offset
            out_data = <double *>result._storage.data
            _begin_float_errors(&saved_errors)
            if op == 0:
                for i in range(size): out_data[i] = ap[i] + bp[i]
            elif op == 1:
                for i in range(size): out_data[i] = ap[i] - bp[i]
            else:
                for i in range(size): out_data[i] = ap[i] * bp[i]
            _finish_float_errors(&saved_errors, op, False, False)
            return result
    if (not options and op <= 2
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        a, b = left, right
        if (a._ndim == 2 and a._shape == b._shape and a._storage.kind == b._storage.kind
                and (a._storage.kind == INT or (a._storage.kind == BOOL and op != 1))):
            return _integer_2d_arithmetic(a, b, op)
        if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and a._ndim == 2 and a._shape == b._shape
                and a._storage.kind == b._storage.kind == FLOAT
                and not (_is_contiguous(a) and _is_contiguous(b))):
            size = _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            if not size:
                return result
            _begin_float_errors(&saved_errors)
            if _broadcast_binary_native(a, b, result, size, op):
                _finish_float_errors(&saved_errors, op, False, False)
                return result
            _finish_float_errors(&saved_errors, op, False, False)
    if (out is not None and where is True and op <= 2
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape and not _is_contiguous(output)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            size = _shape_size(output._shape)
            if (size and _strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)):
                _begin_float_errors(&saved_errors)
                use_broadcast_rows = _strided_float_arrays_output(
                    a, b, output, size, op, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
                if use_broadcast_rows:
                    return output
                use_broadcast_rows = False
    if (out is not None and where is True and op == 1
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._ndim == 1
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape
                and (a._steps[0] != 1 or b._steps[0] != 1)):
            size = a._dims[0]
            if size == 0:
                return output
            if (not output._storage.readonly and not output._storage.has_buffer
                    and not a._storage.has_buffer and not b._storage.has_buffer
                    and output._storage is not a._storage
                    and output._storage is not b._storage and _is_contiguous(output)):
                _begin_float_errors(&saved_errors)
                _broadcast_float_row(<double *>a._storage.data + a._offset,
                                     <double *>b._storage.data + b._offset,
                                     <double *>output._storage.data + output._offset,
                                     size, a._steps[0], b._steps[0], op)
                _finish_float_errors(&saved_errors, op, False, False)
                return output
            result = _new_array(a._shape, FLOAT, False)
            _begin_float_errors(&saved_errors)
            _broadcast_float_row(<double *>a._storage.data + a._offset,
                                 <double *>b._storage.data + b._offset,
                                 <double *>result._storage.data,
                                 size, a._steps[0], b._steps[0], op)
            _finish_float_errors(&saved_errors, op, False, False)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(<double *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(double))
            else:
                output._assign(result)
            return output
    if (out is not None and where is True and op == 5
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(output)):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            temporary_output = _output_needs_temporary(output, a, b, size, True)
            if temporary_output:
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double *>result._storage.data
            else:
                out_data = <double *>output._storage.data + output._offset
            _begin_float_errors(&saved_errors)
            _contiguous_power_float(<double *>a._storage.data + a._offset,
                                    <double *>b._storage.data + b._offset,
                                    out_data, size, 1, 1)
            _finish_float_errors(&saved_errors, op, False, False)
            if temporary_output:
                memcpy(<double *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(double))
            return output
    if (out is not None and where is True and op == 14
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._storage.kind == INT and b._storage.kind == INT
                and output._storage.kind == INT and a._shape == b._shape == output._shape
                and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            contiguous_inputs = _is_contiguous(a) and _is_contiguous(b)
            if (_is_contiguous(output)
                    and (contiguous_inputs
                         or (a._ndim == 1 and not output._storage.has_buffer
                             and not a._storage.has_buffer and not b._storage.has_buffer
                             and output._storage is not a._storage
                             and output._storage is not b._storage))):
                output._require_writable()
                temporary_output = (_output_needs_temporary(output, a, b, size, True)
                                    if contiguous_inputs else False)
                if temporary_output:
                    result = _new_array(a._shape, INT, False)
                    integer_out = <int64_t *>result._storage.data
                else:
                    integer_out = <int64_t *>output._storage.data + output._offset
                _contiguous_floor_divide_int(<int64_t *>a._storage.data + a._offset,
                                            <int64_t *>b._storage.data + b._offset,
                                            integer_out, size,
                                            a._steps[0] if a._ndim == 1 else 1,
                                            b._steps[0] if b._ndim == 1 else 1,
                                            &divide_by_zero, &overflow)
                if divide_by_zero:
                    warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                if overflow:
                    warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                if temporary_output:
                    memcpy(<int64_t *>output._storage.data + output._offset,
                           result._storage.data, size * sizeof(int64_t))
                return output
            result = _binary(left, right, op)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(<int64_t *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(int64_t))
            else:
                output._assign(result)
            return output
    if out is not None and where is True and op <= 2:
        if isinstance(left, nvarray) and type(right) in (int, float, bool):
            scalar_array, scalar_value = left, right
        elif isinstance(right, nvarray) and type(left) in (int, float, bool):
            scalar_array, scalar_value = right, left
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        if (scalar_array is not None and output is not None
                and scalar_array._shape == output._shape and _is_contiguous(scalar_array)
                and output._storage.kind == scalar_array._storage.kind
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and type(scalar_value) is not float))):
            size = _shape_size(scalar_array._shape)
            if size == 0:
                return output
            if (scalar_array._storage.kind != FLOAT or type(scalar_value) is not float
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (_float_magnitude_bits(PyFloat_AS_DOUBLE(scalar_value))
                             <= <uint64_t>0x7ff0000000000000
                             or not _contains_nan(
                                 <double *>scalar_array._storage.data + scalar_array._offset, size)))):
                if (size > 3 and scalar_array._storage.kind == FLOAT
                        and _is_contiguous(output)
                        and (type(scalar_value) is float or not output._storage.readonly)):
                    if type(scalar_value) is float:
                        scalar = PyFloat_AS_DOUBLE(scalar_value)
                    elif type(scalar_value) is bool:
                        scalar = <double>(scalar_value is True)
                    else:
                        scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
                        scalar = (PyLong_AsDouble(scalar_value) if scalar_overflow
                                  else <double>scalar_int)
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                    if temporary_output:
                        result = _new_array(scalar_array._shape, FLOAT, False)
                        out_data = <double *>result._storage.data
                    else:
                        out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _float_scalar_loop(<double *>scalar_array._storage.data + scalar_array._offset,
                                       out_data, size, scalar,
                                       op, not isinstance(left, nvarray))
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(<double *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(double))
                    return output
                if (scalar_array._storage.kind == INT and _is_contiguous(output)):
                    if type(scalar_value) is bool:
                        scalar_int = scalar_value is True
                    else:
                        scalar_int = PyLong_AsLongLong(scalar_value)
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                    if temporary_output:
                        result = _new_array(scalar_array._shape, INT, False)
                        integer_out = <int64_t *>result._storage.data
                    else:
                        integer_out = <int64_t *>output._storage.data + output._offset
                    _integer_scalar_loop(<uint64_t *>scalar_array._storage.data + scalar_array._offset,
                                         <uint64_t *>integer_out, size, <uint64_t>scalar_int,
                                         1, op, not isinstance(left, nvarray))
                    if temporary_output:
                        memcpy(<int64_t *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(int64_t))
                    return output
                if scalar_array._storage.kind != FLOAT or _is_contiguous(output):
                    result = _binary(left, right, op)
                    output._assign(result)
                    return output
        scalar_array = None
        scalar_value = None
    if (isinstance(where, nvarray) and op <= 2
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        mask, a, b = where, left, right
        if (out is None and a._storage.kind == b._storage.kind == FLOAT
                and a._shape == b._shape and mask._storage.kind == BOOL
                and _broadcasts_to(mask, a)):
            output = _new_array(a._shape, FLOAT)
        elif isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        else:
            output = None
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and mask._storage.kind == BOOL and mask._ndim >= 1
                and a._shape == b._shape == output._shape and _broadcasts_to(mask, output)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            size = _shape_size(output._shape)
            if (size and (out is None or not _is_contiguous(output) or a._storage.has_buffer
                          or b._storage.has_buffer or mask._storage.has_buffer
                          or _strided_storage_overlaps_output(a, output, size)
                          or _strided_storage_overlaps_output(b, output, size))
                    and _strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)
                    and _strided_output_safe(mask, output, size)):
                _begin_float_errors(&saved_errors)
                use_broadcast_rows = _masked_float_output(
                    a, b, mask, output, size, 0.0, op, False, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
                if use_broadcast_rows:
                    return output
                use_broadcast_rows = False
    if (out is not None and isinstance(where, nvarray)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        mask, a, b = where, left, right
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        if (output is not None and (op <= 2 or op in (4, 5, 14))
                and not output._storage.readonly
                and a._ndim > 0 and b._ndim > 0 and mask._ndim > 0 and output._ndim > 0
                and a._storage.kind == b._storage.kind == output._storage.kind == INT
                and mask._storage.kind == BOOL and _direct_output_layout(output)
                and _broadcasts_to(a, output) and _broadcasts_to(b, output)
                and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            direct_integer_safe = True
            if size and op > 2:
                right_size = _shape_size(b._shape)
                if right_size > size // 4:
                    direct_integer_safe = False
                else:
                    for i in range(right_size):
                        iy = (<int64_t *>b._storage.data)[b._linear_offset(i)]
                        if (op == 5 and iy < 0) or (op != 5 and iy in (0, -1)):
                            direct_integer_safe = False
                            break
            if size and direct_integer_safe:
                _broadcast_rows_init(&broadcast_rows, a, b, output, size)
                _broadcast_rows_init(&mask_rows, mask, mask, output, size)
                output_step = output._steps[output._ndim - 1]
                for row in range(broadcast_rows.rows):
                    if output._ndim == 2 and broadcast_rows.inner == output._dims[1]:
                        output_offset = output._offset + row * output._steps[0]
                    else:
                        output_offset = output._linear_offset(row * broadcast_rows.inner)
                    if op <= 2:
                        _masked_integer_output(
                            <uint64_t *>a._storage.data + broadcast_rows.ai,
                            <uint64_t *>b._storage.data + broadcast_rows.bi,
                            <unsigned char *>mask._storage.data + mask_rows.ai,
                            <uint64_t *>output._storage.data + output_offset,
                            broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                            mask_rows.step_a, output_step, op)
                    elif op == 5:
                        _masked_integer_power(
                            <int64_t *>a._storage.data + broadcast_rows.ai,
                            <int64_t *>b._storage.data + broadcast_rows.bi,
                            <unsigned char *>mask._storage.data + mask_rows.ai,
                            <int64_t *>output._storage.data + output_offset,
                            broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                            mask_rows.step_a, output_step)
                    else:
                        _masked_integer_division(
                            <int64_t *>a._storage.data + broadcast_rows.ai,
                            <int64_t *>b._storage.data + broadcast_rows.bi,
                            <unsigned char *>mask._storage.data + mask_rows.ai,
                            <int64_t *>output._storage.data + output_offset,
                            broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                            mask_rows.step_a, output_step, op, &divide_by_zero, &overflow)
                    _broadcast_rows_next(&broadcast_rows)
                    _broadcast_rows_next(&mask_rows)
            if direct_integer_safe:
                if divide_by_zero:
                    name = "floor_divide" if op == 14 else "remainder"
                    warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
                if overflow:
                    warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                return output
        if (output is not None and op in (3, 4, 5, 14)
                and _masked_integral_mixed_arithmetic(a, b, mask, output, op)):
            return output
        if (output is not None and 8 <= op <= 13 and not output._storage.readonly
                and a._ndim > 0 and b._ndim > 0 and mask._ndim > 0 and output._ndim > 0
                and mask._storage.kind == output._storage.kind == BOOL
                and a._storage.kind == b._storage.kind
                and _direct_output_layout(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output) and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            _broadcast_rows_init(&broadcast_rows, a, b, output, size)
            _broadcast_rows_init(&mask_rows, mask, mask, output, size)
            output_step = output._steps[output._ndim - 1]
            for row in range(broadcast_rows.rows):
                if output._ndim == 2 and broadcast_rows.inner == output._dims[1]:
                    output_offset = output._offset + row * output._steps[0]
                else:
                    output_offset = output._linear_offset(row * broadcast_rows.inner)
                comparison_out = <unsigned char *>output._storage.data + output_offset
                if a._storage.kind == FLOAT:
                    _masked_compare(<double *>a._storage.data + broadcast_rows.ai,
                                    <double *>b._storage.data + broadcast_rows.bi,
                                    comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                                    broadcast_rows.inner, op, broadcast_rows.step_a, broadcast_rows.step_b,
                                    mask_rows.step_a, output_step)
                elif a._storage.kind == INT:
                    if op == 10 or op == 11:
                        _masked_integer_equality(
                            <int64_t *>a._storage.data + broadcast_rows.ai,
                            <int64_t *>b._storage.data + broadcast_rows.bi,
                            <unsigned char *>mask._storage.data + mask_rows.ai,
                            comparison_out, broadcast_rows.inner, broadcast_rows.step_a,
                            broadcast_rows.step_b, mask_rows.step_a, output_step, op == 11)
                    else:
                        _masked_compare(<int64_t *>a._storage.data + broadcast_rows.ai,
                                        <int64_t *>b._storage.data + broadcast_rows.bi,
                                        comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a, broadcast_rows.step_b,
                                        mask_rows.step_a, output_step)
                else:
                    _masked_compare(<unsigned char *>a._storage.data + broadcast_rows.ai,
                                    <unsigned char *>b._storage.data + broadcast_rows.bi,
                                    comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                                    broadcast_rows.inner, op, broadcast_rows.step_a, broadcast_rows.step_b,
                                    mask_rows.step_a, output_step)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            return output
        if (output is not None and mask._storage.kind == BOOL
                and a._storage.kind == b._storage.kind
                and a._shape == b._shape == mask._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(mask)
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            if (a._storage.kind != FLOAT or op >= 8
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (not _contains_nan(<double *>a._storage.data + a._offset, size)
                             or not _contains_nan(<double *>b._storage.data + b._offset, size)))):
                result = _copy_array(output)
                if 8 <= op <= 13:
                    if a._storage.kind == FLOAT:
                        _masked_compare(<double *>a._storage.data + a._offset,
                                        <double *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1, 1)
                    elif a._storage.kind == INT:
                        _masked_compare(<int64_t *>a._storage.data + a._offset,
                                        <int64_t *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1, 1)
                    else:
                        _masked_compare(<unsigned char *>a._storage.data + a._offset,
                                        <unsigned char *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1, 1)
                elif a._storage.kind == FLOAT:
                    _begin_float_errors(&saved_errors)
                    _masked_float_arithmetic(<double *>a._storage.data + a._offset,
                                             <double *>b._storage.data + b._offset,
                                             <double *>result._storage.data,
                                             <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                    _finish_float_errors(&saved_errors, op, False, False)
                elif a._storage.kind == INT:
                    _masked_integer_arithmetic(<uint64_t *>a._storage.data + a._offset,
                                               <uint64_t *>b._storage.data + b._offset,
                                               <uint64_t *>result._storage.data,
                                               <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                else:
                    _masked_boolean_arithmetic(<unsigned char *>a._storage.data + a._offset,
                                               <unsigned char *>b._storage.data + b._offset,
                                               <unsigned char *>result._storage.data,
                                               <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                output._assign(result)
                return output
        if (output is not None and a._ndim > 0 and b._ndim > 0
                and mask._ndim > 0 and output._ndim > 0 and mask._storage.kind == BOOL
                and a._storage.kind == b._storage.kind
                and _broadcasts_to(a, output) and _broadcasts_to(b, output)
                and _broadcasts_to(mask, output)
                and not (a._storage.kind == FLOAT and op <= 2
                         and a._shape == b._shape == mask._shape == output._shape
                         and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(mask))
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            result = _copy_array(output)
            _broadcast_rows_init(&broadcast_rows, a, b, result, size)
            _broadcast_rows_init(&mask_rows, mask, mask, result, size)
            if a._storage.kind == FLOAT and op <= 2:
                _begin_float_errors(&saved_errors)
            for row in range(broadcast_rows.rows):
                if 8 <= op <= 13:
                    if a._storage.kind == FLOAT:
                        _masked_compare(<double *>a._storage.data + broadcast_rows.ai,
                                        <double *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a, 1)
                    elif a._storage.kind == INT:
                        _masked_compare(<int64_t *>a._storage.data + broadcast_rows.ai,
                                        <int64_t *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a, 1)
                    else:
                        _masked_compare(<unsigned char *>a._storage.data + broadcast_rows.ai,
                                        <unsigned char *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a, 1)
                elif a._storage.kind == FLOAT:
                    _masked_float_arithmetic(<double *>a._storage.data + broadcast_rows.ai,
                                             <double *>b._storage.data + broadcast_rows.bi,
                                             <double *>result._storage.data + row * broadcast_rows.inner,
                                             <unsigned char *>mask._storage.data + mask_rows.ai,
                                             broadcast_rows.inner, op, broadcast_rows.step_a,
                                             broadcast_rows.step_b, mask_rows.step_a)
                elif a._storage.kind == INT:
                    _masked_integer_arithmetic(<uint64_t *>a._storage.data + broadcast_rows.ai,
                                               <uint64_t *>b._storage.data + broadcast_rows.bi,
                                               <uint64_t *>result._storage.data + row * broadcast_rows.inner,
                                               <unsigned char *>mask._storage.data + mask_rows.ai,
                                               broadcast_rows.inner, op, broadcast_rows.step_a,
                                               broadcast_rows.step_b, mask_rows.step_a)
                else:
                    _masked_boolean_arithmetic(<unsigned char *>a._storage.data + broadcast_rows.ai,
                                               <unsigned char *>b._storage.data + broadcast_rows.bi,
                                               <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                               <unsigned char *>mask._storage.data + mask_rows.ai,
                                               broadcast_rows.inner, op, broadcast_rows.step_a,
                                               broadcast_rows.step_b, mask_rows.step_a)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            if a._storage.kind == FLOAT and op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            output._assign(result)
            return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly and mask._storage.kind == BOOL
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
                and _direct_output_layout(output)
                and _broadcasts_to(a, output)
                and _broadcasts_to(b, output) and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            _broadcast_rows_init(&broadcast_rows, a, b, output, size)
            _broadcast_rows_init(&mask_rows, mask, mask, output, size)
            output_step = output._steps[output._ndim - 1]
            if op <= 2:
                _begin_float_errors(&saved_errors)
            for row in range(broadcast_rows.rows):
                if output._ndim == 2 and broadcast_rows.inner == output._dims[1]:
                    output_offset = output._offset + row * output._steps[0]
                else:
                    output_offset = output._linear_offset(row * broadcast_rows.inner)
                out_data = (<double *>output._storage.data + output_offset
                            if op <= 2 else NULL)
                comparison_out = (<unsigned char *>output._storage.data + output_offset
                                  if op >= 8 else NULL)
                if a._storage.kind == FLOAT:
                    if b._storage.kind == INT:
                        _masked_mixed_float_row(
                            <double *>a._storage.data + broadcast_rows.ai,
                            <int64_t *>b._storage.data + broadcast_rows.bi, out_data, comparison_out,
                            <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                            broadcast_rows.step_a, broadcast_rows.step_b, mask_rows.step_a,
                            output_step, op, False)
                    else:
                        _masked_mixed_float_row(
                            <double *>a._storage.data + broadcast_rows.ai,
                            <unsigned char *>b._storage.data + broadcast_rows.bi, out_data, comparison_out,
                            <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                            broadcast_rows.step_a, broadcast_rows.step_b, mask_rows.step_a,
                            output_step, op, False)
                elif a._storage.kind == INT:
                    _masked_mixed_float_row(
                        <double *>b._storage.data + broadcast_rows.bi,
                        <int64_t *>a._storage.data + broadcast_rows.ai, out_data, comparison_out,
                        <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                        broadcast_rows.step_b, broadcast_rows.step_a, mask_rows.step_a,
                        output_step, op, True)
                else:
                    _masked_mixed_float_row(
                        <double *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>a._storage.data + broadcast_rows.ai, out_data, comparison_out,
                        <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                        broadcast_rows.step_b, broadcast_rows.step_a, mask_rows.step_a,
                        output_step, op, True)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            if op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        if (output is not None and (op <= 2 or op in (6, 7, 15) or 8 <= op <= 13)
                and not output._storage.readonly and mask._storage.kind == BOOL
                and output._storage.kind == (BOOL if 8 <= op <= 13 else INT)
                and a._storage.kind != b._storage.kind
                and a._storage.kind != FLOAT and b._storage.kind != FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output) and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            _broadcast_rows_init(&broadcast_rows, a, b, output, size)
            _broadcast_rows_init(&mask_rows, mask, mask, output, size)
            for row in range(broadcast_rows.rows):
                integer_out = (<int64_t *>output._storage.data + output._offset + row * broadcast_rows.inner
                               if op <= 2 or op in (6, 7, 15) else NULL)
                comparison_out = (<unsigned char *>output._storage.data + output._offset + row * broadcast_rows.inner
                                  if 8 <= op <= 13 else NULL)
                if a._storage.kind == INT:
                    _masked_mixed_integer_row(
                        <int64_t *>a._storage.data + broadcast_rows.ai,
                        <unsigned char *>b._storage.data + broadcast_rows.bi,
                        integer_out, comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        mask_rows.step_a, op, False)
                else:
                    _masked_mixed_integer_row(
                        <int64_t *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>a._storage.data + broadcast_rows.ai,
                        integer_out, comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                        broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                        mask_rows.step_a, op, True)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            return output
    if (out is not None and where is True
            and (op <= 3 or 6 <= op <= 13 or 15 <= op <= 17)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._storage.kind == b._storage.kind
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b)
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op == 3 and a._storage.kind == FLOAT and output._storage.kind == FLOAT)
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            if size == 0:
                return output
            if (a._storage.kind != FLOAT or op == 1 or op >= 8
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (not _contains_nan(<double *>a._storage.data + a._offset, size)
                             or not _contains_nan(<double *>b._storage.data + b._offset, size)))):
                if (8 <= op <= 13 and _is_contiguous(output)
                        and not _contiguous_storage_overlaps(output, size, a, size)
                        and not _contiguous_storage_overlaps(output, size, b, size)):
                    output._require_writable()
                    if a._storage.kind == FLOAT:
                        _array_compare(<double *>a._storage.data + a._offset,
                                       <double *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    elif a._storage.kind == INT:
                        _array_compare(<int64_t *>a._storage.data + a._offset,
                                       <int64_t *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    else:
                        _array_compare(<unsigned char *>a._storage.data + a._offset,
                                       <unsigned char *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    return output
                if (op in (6, 7, 15) and a._storage.kind != FLOAT and _is_contiguous(output)):
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, a, b, size, True)
                    if temporary_output:
                        result = _new_array(a._shape, a._storage.kind, False)
                    else:
                        result = output
                    if a._storage.kind == INT:
                        _array_bitwise(<int64_t *>a._storage.data + a._offset,
                                       <int64_t *>b._storage.data + b._offset,
                                       <int64_t *>result._storage.data + result._offset, size, op)
                    else:
                        _array_bitwise(<unsigned char *>a._storage.data + a._offset,
                                       <unsigned char *>b._storage.data + b._offset,
                                       <unsigned char *>result._storage.data + result._offset, size, op)
                    if temporary_output:
                        memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                               result._storage.data, size * _itemsize(output._storage.kind))
                    return output
                if (op <= 2 and size > 3 and a._storage.kind == FLOAT
                        and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and _is_contiguous(output)):
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, a, b, size, True)
                    ap = <double *>a._storage.data + a._offset
                    bp = <double *>b._storage.data + b._offset
                    if temporary_output:
                        result = _new_array(a._shape, FLOAT, False)
                        out_data = <double *>result._storage.data
                    else:
                        out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if op == 0:
                        for i in range(size): out_data[i] = ap[i] + bp[i]
                    elif op == 1:
                        for i in range(size): out_data[i] = ap[i] - bp[i]
                    else:
                        for i in range(size): out_data[i] = ap[i] * bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(<double *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(double))
                    return output
                if (op == 1 and size > 3 and a._storage.kind == FLOAT
                        and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
                    result = _new_array(a._shape, FLOAT, False)
                    ap = <double *>a._storage.data + a._offset
                    bp = <double *>b._storage.data + b._offset
                    out_data = <double *>result._storage.data
                    _begin_float_errors(&saved_errors)
                    for i in range(size):
                        out_data[i] = ap[i] - bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    result = _binary(left, right, op)
                if op == 1 and _is_contiguous(output):
                    output._require_writable()
                    memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                           result._storage.data, size * _itemsize(output._storage.kind))
                else:
                    output._assign(result)
                return output
    if (out is not None and where is True and (op <= 3 or op in (6, 7, 15) or 8 <= op <= 13)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and op <= 3 and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if (_strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)):
                _begin_float_errors(&saved_errors)
                if _broadcast_binary_native(a, b, output, size, op):
                    _finish_float_errors(&saved_errors, op, False, False)
                    return output
                _finish_float_errors(&saved_errors, op, False, False)
        if (output is not None and 8 <= op <= 13 and output._storage.kind == BOOL
                and not output._storage.readonly and _is_contiguous(output)
                and _broadcasts_to(a, output) and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op):
                return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(output)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if (not _contiguous_storage_overlaps(output, size, a, size)
                    and not _contiguous_storage_overlaps(output, size, b, size)):
                if op <= 2:
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                                    <int64_t *>b._storage.data + b._offset,
                                                    out_data, size, op, False)
                        else:
                            _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                                    <unsigned char *>b._storage.data + b._offset,
                                                    out_data, size, op, False)
                    elif a._storage.kind == INT:
                        _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                                <int64_t *>a._storage.data + a._offset,
                                                out_data, size, op, True)
                    else:
                        _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                                <unsigned char *>a._storage.data + a._offset,
                                                out_data, size, op, True)
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_compare(<double *>a._storage.data + a._offset,
                                                 <int64_t *>b._storage.data + b._offset,
                                                 <unsigned char *>output._storage.data + output._offset,
                                                 size, op, False)
                        else:
                            _mixed_float_compare(<double *>a._storage.data + a._offset,
                                                 <unsigned char *>b._storage.data + b._offset,
                                                 <unsigned char *>output._storage.data + output._offset,
                                                 size, op, False)
                    elif a._storage.kind == INT:
                        _mixed_float_compare(<double *>b._storage.data + b._offset,
                                             <int64_t *>a._storage.data + a._offset,
                                             <unsigned char *>output._storage.data + output._offset,
                                             size, op, True)
                    else:
                        _mixed_float_compare(<double *>b._storage.data + b._offset,
                                             <unsigned char *>a._storage.data + a._offset,
                                             <unsigned char *>output._storage.data + output._offset,
                                             size, op, True)
                return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if op <= 2:
                _begin_float_errors(&saved_errors)
            _broadcast_mixed_float_arrays(a, b, output, size, op)
            if op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        if (output is not None and (op <= 2 or op in (6, 7, 15))
                and not output._storage.readonly and output._storage.kind == INT
                and a._storage.kind != b._storage.kind
                and a._storage.kind != FLOAT and b._storage.kind != FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op):
                return output
    if not options and op <= 3:
        if isinstance(left, nvarray):
            fast = _small_float_binary(left, right, op, False)
            if fast is not None:
                return fast
        elif isinstance(right, nvarray):
            fast = _small_float_binary(right, left, op, True)
            if fast is not None:
                return fast
    if (not options and op <= 5 and isinstance(left, nvarray) and isinstance(right, nvarray)
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a, b = left, right
        if (op == 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._shape == b._shape
                and not (_is_contiguous(a) and _is_contiguous(b))):
            size = _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(a, b, result, <double *>result._storage.data,
                                             size, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (op == 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._ndim >= 1 and b._ndim >= 1 and a._shape != b._shape):
            shape = _broadcast_shape(a._shape, b._shape)
            size = _shape_size(shape)
            result = _new_array(shape, FLOAT, False)
            if size:
                _broadcast_rows_init(&broadcast_rows, a, b, result, size)
                _begin_float_errors(&saved_errors)
                for row in range(broadcast_rows.rows):
                    _divide_strided_with_zeros(
                        <double *>a._storage.data + broadcast_rows.ai,
                        <double *>b._storage.data + broadcast_rows.bi,
                        <double *>result._storage.data + row * broadcast_rows.inner,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        &divide_by_zero, &invalid)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (op == 0 and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                if a._storage.kind == FLOAT:
                    if b._storage.kind == INT:
                        _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                         <int64_t *>b._storage.data + b._offset,
                                         <double *>result._storage.data, size, op, False)
                    else:
                        _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                         <unsigned char *>b._storage.data + b._offset,
                                         <double *>result._storage.data, size, op, False)
                elif a._storage.kind == INT:
                    _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                     <int64_t *>a._storage.data + a._offset,
                                     <double *>result._storage.data, size, op, True)
                else:
                    _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                     <unsigned char *>a._storage.data + a._offset,
                                     <double *>result._storage.data, size, op, True)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            if not size:
                return _new_array(a._shape, FLOAT, False)
            if size > 1:
                ap = <double *>a._storage.data + a._offset
                bp = <double *>b._storage.data + b._offset
            if op == 3 and size >= 32 and nvarray_can_defer_divide():
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                deferred_divide_ok = nvarray_divide_deferred_neon(ap, bp, out_data, size)
                if not deferred_divide_ok:
                    if _nonzero_divisors(bp, size):
                        _float_array_divide(ap, bp, out_data, size)
                    else:
                        for i in range(size):
                            out_data[i] = _divide_with_zero(
                                ap[i], bp[i], &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
                return result
            if size > 1 and (op != 3 or _nonzero_divisors(bp, size)):
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                if op == 0:
                    for i in range(size): out_data[i] = ap[i] + bp[i]
                elif op == 1:
                    for i in range(size): out_data[i] = ap[i] - bp[i]
                elif op == 2:
                    for i in range(size): out_data[i] = ap[i] * bp[i]
                elif op == 3:
                    _float_array_divide(ap, bp, out_data, size)
                elif op == 4:
                    for i in range(size):
                        x, y = ap[i], bp[i]
                        if c_isnan(x) or c_isnan(y):
                            z = x + y
                        else:
                            z = fmod(x, y)
                            if not c_isnan(z):
                                if z == 0:
                                    z = c_copysign(0.0, y)
                                elif (z < 0) != (y < 0):
                                    z += y
                        out_data[i] = z
                else:
                    for i in range(size): out_data[i] = c_pow(ap[i], bp[i])
                _finish_float_errors(&saved_errors, op, False, False)
                return result
        if op <= 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT:
            if _broadcasts_to(b, a):
                shape = a._shape
            elif _broadcasts_to(a, b):
                shape = b._shape
            else:
                shape = None
            if shape is not None:
                size = _shape_size(shape)
                result = _new_array(shape, FLOAT, False)
                if not size:
                    return result
                _begin_float_errors(&saved_errors)
                if _broadcast_binary_native(a, b, result, size, op):
                    _finish_float_errors(&saved_errors, op, False, False)
                    return result
                _finish_float_errors(&saved_errors, op, False, False)
    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        a = scalar_array = left
        scalar_value = right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        b = scalar_array = right
        scalar_value = left
        reverse = True
    if scalar_array is not None:
        if type(scalar_value) is int:
            scalar_kind = INT
            scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
            if scalar_overflow and (scalar_array._storage.kind == FLOAT or op == 3):
                scalar = PyLong_AsDouble(scalar_value)
            elif scalar_overflow and scalar_array._storage.kind == INT and 8 <= op <= 13:
                relation = scalar_overflow if reverse else -scalar_overflow
                if op == 8: iz = relation < 0
                elif op == 9: iz = relation <= 0
                elif op == 10: iz = 0
                elif op == 11: iz = 1
                elif op == 12: iz = relation > 0
                else: iz = relation >= 0
                if not options:
                    result = _new_array(scalar_array._shape, BOOL, False)
                    size = _shape_size(scalar_array._shape)
                    memset(result._storage.data, iz, size)
                    return result
                large_compare = True
            elif scalar_overflow:
                scalar_int = PyLong_AsLongLong(scalar_value)
            else:
                scalar = <double>scalar_int
        elif type(scalar_value) is bool:
            scalar_kind = BOOL
            scalar_int = scalar_value is True
            scalar = <double>scalar_int
        else:
            scalar_kind = FLOAT
            scalar = PyFloat_AsDouble(scalar_value)
        if (op == 5 and not reverse
                and (scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT)):
            power_mode = _scalar_power_mode(scalar)
        shape = scalar_array._shape
        size = _shape_size(shape)
        scalar_contiguous = _is_contiguous(scalar_array)
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and 8 <= op <= 13 and not large_compare
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            result = _new_array(shape, BOOL, False)
            if size:
                scalar_bool = <unsigned char>scalar_int
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    comparison_out = <unsigned char *>result._storage.data + row * broadcast_rows.inner
                    if scalar_array._storage.kind == FLOAT:
                        ap = <double *>scalar_array._storage.data + broadcast_rows.ai
                        if reverse:
                            _broadcast_compare_row(&scalar, ap, comparison_out, broadcast_rows.inner,
                                                   0, broadcast_rows.step_a, op)
                        else:
                            _broadcast_compare_row(ap, &scalar, comparison_out, broadcast_rows.inner,
                                                   broadcast_rows.step_a, 0, op)
                    elif scalar_array._storage.kind == INT:
                        if reverse:
                            _broadcast_compare_row(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                comparison_out, broadcast_rows.inner, 0, broadcast_rows.step_a, op)
                        else:
                            _broadcast_compare_row(
                                <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                                comparison_out, broadcast_rows.inner, broadcast_rows.step_a, 0, op)
                    elif reverse:
                        _broadcast_compare_row(
                            &scalar_bool, <unsigned char *>scalar_array._storage.data + broadcast_rows.ai,
                            comparison_out, broadcast_rows.inner, 0, broadcast_rows.step_a, op)
                    else:
                        _broadcast_compare_row(
                            <unsigned char *>scalar_array._storage.data + broadcast_rows.ai, &scalar_bool,
                            comparison_out, broadcast_rows.inner, broadcast_rows.step_a, 0, op)
                    _broadcast_rows_next(&broadcast_rows)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == INT and scalar_kind != FLOAT
                and op in (4, 5, 14, 16, 17)):
            result = _new_array(shape, INT, False)
            if size:
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    integer_out = <int64_t *>result._storage.data + row * broadcast_rows.inner
                    if op in (16, 17):
                        _strided_scalar_shift(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a,
                            scalar_int, op, reverse)
                    elif reverse:
                        if op == 4:
                            _contiguous_remainder_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a, &divide_by_zero)
                        elif op == 5:
                            _contiguous_power_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a)
                        else:
                            _contiguous_floor_divide_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a,
                                &divide_by_zero, &overflow)
                    elif op == 4:
                        _contiguous_remainder_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0, &divide_by_zero)
                    elif op == 5:
                        _contiguous_power_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0)
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0,
                            &divide_by_zero, &overflow)
                    _broadcast_rows_next(&broadcast_rows)
                if divide_by_zero:
                    name = "floor_divide" if op == 14 else "remainder"
                    warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
                if overflow:
                    warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == FLOAT and op in (5, 14)):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    ap = <double *>scalar_array._storage.data + broadcast_rows.ai
                    out_data = <double *>result._storage.data + row * broadcast_rows.inner
                    if op == 5:
                        if reverse:
                            _contiguous_power_float(&scalar, ap, out_data, broadcast_rows.inner,
                                                    0, broadcast_rows.step_a)
                        else:
                            _contiguous_power_float(ap, &scalar, out_data, broadcast_rows.inner,
                                                    broadcast_rows.step_a, 0)
                    elif reverse:
                        _contiguous_floor_divide_float(&scalar, ap, out_data, broadcast_rows.inner,
                                                       0, broadcast_rows.step_a)
                    else:
                        _contiguous_floor_divide_float(ap, &scalar, out_data, broadcast_rows.inner,
                                                       broadcast_rows.step_a, 0)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == INT and op == 3):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    out_data = <double *>result._storage.data + row * broadcast_rows.inner
                    for i in range(broadcast_rows.inner):
                        x = <double>(<int64_t *>scalar_array._storage.data)[
                            broadcast_rows.ai + i * broadcast_rows.step_a]
                        if reverse:
                            out_data[i] = _divide_with_zero(scalar, x, &divide_by_zero, &invalid)
                        else:
                            out_data[i] = _divide_with_zero(x, scalar, &divide_by_zero, &invalid)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == INT and scalar_kind != FLOAT):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            else:
                output = None
            if (size and output is not None and not output._storage.readonly
                    and output._storage.kind == INT and output._shape == shape
                    and (not scalar_contiguous or not _is_contiguous(output))
                    and _strided_output_safe(scalar_array, output, size)):
                _integer_scalar_rows(scalar_array, output, size, <uint64_t>scalar_int, op, reverse)
                return output
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_array._ndim >= 1
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and output._shape == shape
                    and not _is_contiguous(output)
                    and _strided_output_safe(scalar_array, output, size)):
                if size:
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_output(scalar_array, output, size, scalar, op,
                                                 reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_array._ndim >= 1
                and not scalar_contiguous and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == FLOAT
                    and not output._storage.readonly and output._shape == shape
                    and _is_contiguous(output)
                    and _strided_output_safe(scalar_array, output, size)):
                if size:
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                               reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and where is True and scalar_contiguous
                and ((scalar_array._storage.kind == INT and scalar_kind != FLOAT
                      and op in (6, 7, 14, 15))
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL
                         and op in (6, 7, 15))
                     or (scalar_array._storage.kind == FLOAT and op in (4, 5)))):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == scalar_array._storage.kind
                    and not output._storage.readonly and output._shape == shape
                    and _is_contiguous(output)):
                if size == 0:
                    return output
                output._require_writable()
                temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                if temporary_output:
                    result = _new_array(shape, output._storage.kind, False)
                else:
                    result = output
                if scalar_array._storage.kind == FLOAT:
                    out_data = <double *>result._storage.data + result._offset
                    ap = <double *>scalar_array._storage.data + scalar_array._offset
                    _begin_float_errors(&saved_errors)
                    if op == 4:
                        if reverse:
                            _contiguous_remainder_float(&scalar, ap, out_data, size, 0, 1)
                        else:
                            _contiguous_remainder_float(ap, &scalar, out_data, size, 1, 0)
                    elif reverse:
                        _contiguous_power_float(&scalar, ap, out_data, size, 0, 1)
                    else:
                        _contiguous_power_float(ap, &scalar, out_data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                elif scalar_array._storage.kind == INT:
                    integer_out = <int64_t *>result._storage.data + result._offset
                    if op == 14:
                        if reverse:
                            _contiguous_floor_divide_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                                integer_out, size, 0, 1, &divide_by_zero, &overflow)
                        else:
                            _contiguous_floor_divide_int(
                                <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                                integer_out, size, 1, 0, &divide_by_zero, &overflow)
                        if divide_by_zero:
                            warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                        if overflow:
                            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                    else:
                        _scalar_bitwise(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                        integer_out, size, scalar_int, op)
                else:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <unsigned char *>result._storage.data + result._offset,
                                    size, scalar_int, op)
                if temporary_output:
                    memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                           result._storage.data, size * _itemsize(output._storage.kind))
                return output
        if (isinstance(where, nvarray) and op <= 2
                and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            mask = where
            if out is None and mask._storage.kind == BOOL and _broadcasts_to(mask, scalar_array):
                output = _new_array(shape, FLOAT)
            elif isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            else:
                output = None
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and mask._storage.kind == BOOL and mask._ndim >= 1
                    and output._shape == shape
                    and (not scalar_contiguous or out is None or not _is_contiguous(output)
                         or mask._shape != shape or not _is_contiguous(mask)
                         or _strided_storage_overlaps_output(scalar_array, output, size))
                    and _broadcasts_to(mask, output)
                    and _strided_output_safe(scalar_array, output, size)
                    and _strided_output_safe(mask, output, size)):
                if size:
                    _begin_float_errors(&saved_errors)
                    _masked_float_output(scalar_array, None, mask, output, size, scalar, op,
                                         reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and isinstance(where, nvarray) and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_contiguous):
            mask = where
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and mask._storage.kind == BOOL
                    and output._shape == mask._shape == shape
                    and _is_contiguous(output) and _is_contiguous(mask)
                    and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                    and (_float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000
                         or not _contains_nan(
                             <double *>scalar_array._storage.data + scalar_array._offset, size))):
                if size == 0:
                    return output
                if (not _contiguous_storage_overlaps(output, size, scalar_array, size)
                        and not _contiguous_storage_overlaps(output, size, mask, size)):
                    ap = <double *>scalar_array._storage.data + scalar_array._offset
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _masked_float_arithmetic(&scalar, ap, out_data,
                                                 <unsigned char *>mask._storage.data + mask._offset,
                                                 size, op, 0, 1, 1)
                    else:
                        _masked_float_arithmetic(ap, &scalar, out_data,
                                                 <unsigned char *>mask._storage.data + mask._offset,
                                                 size, op, 1, 0, 1)
                    _finish_float_errors(&saved_errors, op, False, False)
                    return output
        if (out is not None and where is True and 8 <= op <= 13 and not large_compare
                and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == BOOL
                    and output._shape == shape and _is_contiguous(output)):
                if size == 0:
                    return output
                if not _contiguous_storage_overlaps(output, size, scalar_array, size):
                    output._require_writable()
                    if reverse:
                        if op == 8: op = 12
                        elif op == 9: op = 13
                        elif op == 12: op = 8
                        elif op == 13: op = 9
                    if scalar_array._storage.kind == FLOAT:
                        _float_scalar_compare(
                            <double *>scalar_array._storage.data + scalar_array._offset,
                            <unsigned char *>output._storage.data + output._offset, size, scalar, op)
                    elif scalar_array._storage.kind == INT:
                        _int_scalar_compare(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <unsigned char *>output._storage.data + output._offset, size, scalar_int, op)
                    else:
                        scalar_bool = <unsigned char>scalar_int
                        _broadcast_compare_row(
                            <unsigned char *>scalar_array._storage.data + scalar_array._offset,
                            &scalar_bool, <unsigned char *>output._storage.data + output._offset,
                            size, 1, 0, op)
                    return output
        if (out is not None and isinstance(where, nvarray) and 8 <= op <= 13
                and not large_compare and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            mask = where
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == BOOL and mask._storage.kind == BOOL
                    and output._shape == mask._shape == shape
                    and _is_contiguous(output) and _is_contiguous(mask)):
                if size == 0:
                    return output
                if (not _contiguous_storage_overlaps(output, size, scalar_array, size)
                        and not _contiguous_storage_overlaps(output, size, mask, size)):
                    output._require_writable()
                    if scalar_array._storage.kind == FLOAT:
                        if reverse:
                            _masked_compare(&scalar,
                                            <double *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1, 1)
                        else:
                            _masked_compare(<double *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1, 1)
                    elif scalar_array._storage.kind == INT:
                        if reverse:
                            _masked_compare(&scalar_int,
                                            <int64_t *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1, 1)
                        else:
                            _masked_compare(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar_int, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1, 1)
                    else:
                        scalar_bool = <unsigned char>scalar_int
                        if reverse:
                            _masked_compare(&scalar_bool,
                                            <unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1, 1)
                        else:
                            _masked_compare(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar_bool, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1, 1)
                    return output
        if (not options and op <= 2 and scalar_array._storage.kind == INT
                and scalar_kind != FLOAT):
            result = _new_array(shape, INT, False)
            if size:
                if scalar_contiguous or scalar_array._ndim == 1:
                    _integer_scalar_loop(
                        <uint64_t *>scalar_array._storage.data + scalar_array._offset,
                        <uint64_t *>result._storage.data, size, <uint64_t>scalar_int,
                        1 if scalar_contiguous else scalar_array._steps[0], op, reverse)
                else:
                    _integer_scalar_rows(scalar_array, result, size, <uint64_t>scalar_int, op, reverse)
            return result
        if not options and op == 5 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_power_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_power_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_power_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_power_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 4 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_remainder_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1, &divide_by_zero)
                    else:
                        _contiguous_remainder_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0, &divide_by_zero)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in remainder", RuntimeWarning, stacklevel=2)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_remainder_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_remainder_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 14 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_floor_divide_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1, &divide_by_zero, &overflow)
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0, &divide_by_zero, &overflow)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                    if overflow:
                        warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_floor_divide_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_floor_divide_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
                return result
        if (not options and op in (16, 17) and scalar_array._storage.kind == INT
                and scalar_kind != FLOAT and scalar_contiguous):
            result = _new_array(shape, INT, False)
            if size:
                _contiguous_scalar_shift(
                    <int64_t *>scalar_array._storage.data + scalar_array._offset,
                    <int64_t *>result._storage.data, size, scalar_int, op, reverse,
                )
            return result
        if (not options and op in (6, 7, 15) and scalar_contiguous
                and scalar_array._storage.kind != FLOAT and scalar_kind != FLOAT):
            kind = BOOL if scalar_array._storage.kind == BOOL and scalar_kind == BOOL else INT
            result = _new_array(shape, kind, False)
            if size:
                if scalar_array._storage.kind == INT:
                    _scalar_bitwise(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                    <int64_t *>result._storage.data, size, scalar_int, op)
                elif kind == BOOL:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <unsigned char *>result._storage.data, size, scalar_int, op)
                else:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <int64_t *>result._storage.data, size, scalar_int, op)
            return result
        if (not options and op in (6, 7, 15) and not scalar_contiguous
                and scalar_array._storage.kind != FLOAT and scalar_kind != FLOAT):
            kind = BOOL if scalar_array._storage.kind == BOOL and scalar_kind == BOOL else INT
            result = _new_array(shape, kind, False)
            _strided_bitwise_scalar(scalar_array, result, size, scalar_int, op)
            return result
        if (not options and op == 3 and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and not scalar_contiguous
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                           reverse, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (not options and op == 3 and scalar_array._storage.kind == FLOAT
                and scalar_contiguous and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)):
            if reverse:
                valid_divisors = _nonzero_divisors(
                    <double *>scalar_array._storage.data + scalar_array._offset, size)
            else:
                valid_divisors = _nonzero_divisors(&scalar, 1)
            if valid_divisors:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    _float_scalar_divide(
                        <double *>scalar_array._storage.data + scalar_array._offset,
                        <double *>result._storage.data, size, scalar, reverse)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if (not options and 8 <= op <= 13 and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT))):
            result = _new_array(shape, BOOL, False)
            if reverse:
                if op == 8: op = 12
                elif op == 9: op = 13
                elif op == 12: op = 8
                elif op == 13: op = 9
            if scalar_array._storage.kind == FLOAT:
                _float_scalar_compare(
                    <double *>scalar_array._storage.data + scalar_array._offset,
                    <unsigned char *>result._storage.data, size, scalar, op)
            else:
                _int_scalar_compare(
                    <int64_t *>scalar_array._storage.data + scalar_array._offset,
                    <unsigned char *>result._storage.data, size, scalar_int, op)
            return result
        if (not options and op <= 2 and scalar_array._storage.kind == FLOAT
                and scalar_contiguous):
            result = _new_array(scalar_array._shape, FLOAT)
            if size:
                _begin_float_errors(&saved_errors)
                _float_scalar_loop(
                    <double *>scalar_array._storage.data + scalar_array._offset,
                    <double *>result._storage.data, size, scalar, op, reverse)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (not options and op <= 2 and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                           reverse, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if reverse:
            akind, bkind = scalar_kind, b._storage.kind
        else:
            akind, bkind = a._storage.kind, scalar_kind
    else:
        a = _as_array(left)
        b = _as_array(right)
        if (op == 5 and _is_scalar_input(right)
                and (a._storage.kind == FLOAT or b._storage.kind == FLOAT)):
            power_mode = _scalar_power_mode(_read_double(b._storage, b._offset))
            half_power = power_mode == 5
        if (not options and op == 5 and a._storage.kind == INT and b._storage.kind == INT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_power_int(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <int64_t *>result._storage.data, size, 1, 1)
            return result
        if (not options and op == 4 and a._storage.kind == INT and b._storage.kind == INT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_remainder_int(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <int64_t *>result._storage.data, size, 1, 1, &divide_by_zero)
                if divide_by_zero:
                    warnings.warn("divide by zero encountered in remainder", RuntimeWarning, stacklevel=2)
            return result
        if (not options and op == 14 and a._storage.kind == b._storage.kind
                and a._storage.kind in (FLOAT, INT) and a._shape == b._shape
                and ((_is_contiguous(a) and _is_contiguous(b))
                     or (a._storage.kind == INT and a._ndim == 1))
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            if a._storage.kind == INT:
                return _integer_array_floor_divide(a, b)
            return _float_array_floor_divide(a, b)
        if (not options and op in (16, 17) and a._storage.kind == INT
                and b._storage.kind == INT and a._shape == b._shape
                and _is_contiguous(a) and _is_contiguous(b)):
            return _contiguous_integer_bitwise(a, b, op)
        if (not options and op in (6, 7, 15) and a._storage.kind != FLOAT
                and a._storage.kind == b._storage.kind and a._shape == b._shape
                and _is_contiguous(a) and _is_contiguous(b)):
            result = _contiguous_integer_bitwise(a, b, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        if (not options and op in (6, 7, 15) and a._storage.kind != FLOAT
                and a._storage.kind == b._storage.kind and a._shape == b._shape):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, a._storage.kind, False)
            _strided_bitwise_arrays(a, b, result, size, op)
            return result
        if (not options and 8 <= op <= 13 and a._storage.kind == b._storage.kind
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)):
            result = _contiguous_array_comparison(a, b, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        if (not options and 8 <= op <= 13 and a._ndim == 2
                and a._storage.kind == b._storage.kind and a._shape == b._shape):
            return _strided_2d_comparison(a, b, op)
        if (not options and a._ndim == 2 and a._shape == b._shape
                and a._storage.kind == b._storage.kind
                and ((a._storage.kind == INT and op <= 2)
                     or (a._storage.kind == BOOL and op in (0, 2)))):
            return _integer_2d_arithmetic(a, b, op)
        shape = _broadcast_shape(a._shape, b._shape)
        size = _shape_size(shape)
        akind, bkind = a._storage.kind, b._storage.kind
        if not options and op in (6, 7, 15) and akind != FLOAT and bkind != FLOAT:
            kind = BOOL if akind == BOOL and bkind == BOOL else INT
            result = _new_array(shape, kind, False)
            _broadcast_bitwise_arrays(a, b, result, size, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
    if op in (6, 7, 15, 16, 17) and (akind == FLOAT or bkind == FLOAT):
        raise TypeError("bitwise operators require integer or Boolean arrays")
    if op == 1 and akind == BOOL and bkind == BOOL:
        raise TypeError("Boolean subtraction is not supported")
    if 8 <= op <= 13:
        kind = BOOL
    elif op == 3 or akind == FLOAT or bkind == FLOAT:
        kind = FLOAT
    elif op == 14 and (akind == FLOAT or bkind == FLOAT):
        kind = FLOAT
    elif akind == BOOL and bkind == BOOL and op in (0, 2, 6, 7, 15):
        kind = BOOL
    else:
        kind = INT
    integer = akind != FLOAT and bkind != FLOAT and op != 3
    if options:
        result, mask, output = _elementwise_options(shape, kind, out, where)
        shape = result._shape
        size = _shape_size(shape)
        scalar_contiguous = scalar_contiguous and scalar_array is not None and scalar_array._shape == shape
    else:
        result = _new_array(shape, kind)
    if size == 0:
        return output if output is not None else result
    if (mask is not None and scalar_array is None and op in (4, 5, 14)
            and a._storage.kind == INT and b._storage.kind == INT and kind == INT):
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
        _broadcast_rows_init(&mask_rows, mask, mask, result, size)
        for row in range(broadcast_rows.rows):
            if op == 5:
                _masked_integer_power(
                    <int64_t *>a._storage.data + broadcast_rows.ai,
                    <int64_t *>b._storage.data + broadcast_rows.bi,
                    <unsigned char *>mask._storage.data + mask_rows.ai,
                    <int64_t *>result._storage.data + row * broadcast_rows.inner,
                    broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                    mask_rows.step_a, 1)
            else:
                _masked_integer_division(
                    <int64_t *>a._storage.data + broadcast_rows.ai,
                    <int64_t *>b._storage.data + broadcast_rows.bi,
                    <unsigned char *>mask._storage.data + mask_rows.ai,
                    <int64_t *>result._storage.data + row * broadcast_rows.inner,
                    broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                    mask_rows.step_a, 1, op, &divide_by_zero, &overflow)
            _broadcast_rows_next(&broadcast_rows)
            _broadcast_rows_next(&mask_rows)
        if divide_by_zero:
            name = "floor_divide" if op == 14 else "remainder"
            warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
        return _elementwise_output(result, mask, output)
    if (mask is not None and scalar_array is None and op in (4, 5, 14)
            and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)):
        _begin_float_errors(&saved_errors)
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
        _broadcast_rows_init(&mask_rows, mask, mask, result, size)
        for row in range(broadcast_rows.rows):
            out_data = <double *>result._storage.data + row * broadcast_rows.inner
            if a._storage.kind == FLOAT:
                if b._storage.kind == INT:
                    _masked_mixed_float_division(
                        <double *>a._storage.data + broadcast_rows.ai,
                        <int64_t *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>mask._storage.data + mask_rows.ai, out_data,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        mask_rows.step_a, op, False, &divide_by_zero, &invalid)
                else:
                    _masked_mixed_float_division(
                        <double *>a._storage.data + broadcast_rows.ai,
                        <unsigned char *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>mask._storage.data + mask_rows.ai, out_data,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        mask_rows.step_a, op, False, &divide_by_zero, &invalid)
            elif a._storage.kind == INT:
                _masked_mixed_float_division(
                    <double *>b._storage.data + broadcast_rows.bi,
                    <int64_t *>a._storage.data + broadcast_rows.ai,
                    <unsigned char *>mask._storage.data + mask_rows.ai, out_data,
                    broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                    mask_rows.step_a, op, True, &divide_by_zero, &invalid)
            else:
                _masked_mixed_float_division(
                    <double *>b._storage.data + broadcast_rows.bi,
                    <unsigned char *>a._storage.data + broadcast_rows.ai,
                    <unsigned char *>mask._storage.data + mask_rows.ai, out_data,
                    broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                    mask_rows.step_a, op, True, &divide_by_zero, &invalid)
            _broadcast_rows_next(&broadcast_rows)
            _broadcast_rows_next(&mask_rows)
        _finish_float_errors(&saved_errors, op, False, False)
        return _elementwise_output(result, mask, output)
    float_errors = not integer and (op <= 5 or op == 14)
    if float_errors:
        _begin_float_errors(&saved_errors)
    if (options and mask is None and output is not None and scalar_array is None
            and op <= 3 and kind == FLOAT
            and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        if _broadcast_binary_native(a, b, result, size, op):
            _finish_float_errors(&saved_errors, op, False, False)
            output._assign(result)
            return output
    if (options and mask is None and output is not None and scalar_array is None
            and op == 0 and kind == FLOAT and a._shape == b._shape == result._shape
            and _is_contiguous(a) and _is_contiguous(b)
            and ((a._storage.kind == FLOAT and b._storage.kind in (INT, BOOL))
                 or (b._storage.kind == FLOAT and a._storage.kind in (INT, BOOL)))):
        if a._storage.kind == FLOAT:
            if b._storage.kind == INT:
                _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                 <int64_t *>b._storage.data + b._offset,
                                 <double *>result._storage.data, size, op, False)
            else:
                _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                 <unsigned char *>b._storage.data + b._offset,
                                 <double *>result._storage.data, size, op, False)
        elif a._storage.kind == INT:
            _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                             <int64_t *>a._storage.data + a._offset,
                             <double *>result._storage.data, size, op, True)
        else:
            _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                             <unsigned char *>a._storage.data + a._offset,
                             <double *>result._storage.data, size, op, True)
        _finish_float_errors(&saved_errors, op, False, False)
        output._assign(result)
        return output
    if (options and mask is None and output is not None and scalar_array is None
            and op == 14 and kind == INT and a._storage.kind == INT
            and b._storage.kind == INT and a._shape == b._shape == result._shape
            and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))):
        step_a = a._steps[0] if a._ndim == 1 else 1
        step_b = b._steps[0] if b._ndim == 1 else 1
        _contiguous_floor_divide_int(
            <int64_t *>a._storage.data + a._offset,
            <int64_t *>b._storage.data + b._offset,
            <int64_t *>result._storage.data, size, step_a, step_b,
            &divide_by_zero, &overflow)
        if divide_by_zero:
            warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
        output._assign(result)
        return output
    if not options and scalar_array is None and size > 1 and _contiguous_float_binary(a, b, result, size, op):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return result
    if not options and scalar_array is None and _broadcast_binary_native(a, b, result, size, op):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if (not options and scalar_array is None and not half_power and not power_mode
            and _broadcast_division_rows(a, b, result, size, op, &divide_by_zero, &overflow)):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        else:
            if divide_by_zero:
                name = "floor_divide" if op == 14 else "remainder"
                warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
            if overflow:
                warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if scalar_array is None:
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
        if mask is not None:
            _broadcast_rows_init(&mask_rows, mask, mask, result, size)
        use_broadcast_rows = True
    for i in range(size):
        if use_broadcast_rows:
            ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
            bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
            active = (mask is None
                      or _read_int(mask._storage, mask_rows.ai + inner_pos * mask_rows.step_a))
            inner_pos += 1
            if inner_pos == broadcast_rows.inner:
                inner_pos = 0
                _broadcast_rows_next(&broadcast_rows)
                if mask is not None:
                    _broadcast_rows_next(&mask_rows)
            if not active:
                continue
        elif mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        if not use_broadcast_rows:
            if scalar_contiguous:
                ai = bi = scalar_array._offset + i
            elif options:
                ai = bi = _fast_broadcast_offset(scalar_array, result, i)
            else:
                ai = bi = scalar_array._linear_offset(i)
        if integer:
            ix = scalar_int if reverse else _read_int(a._storage, ai)
            iy = scalar_int if scalar_array is not None and not reverse else _read_int(b._storage, bi)
            if large_compare:
                if op == 8: iz = relation < 0
                elif op == 9: iz = relation <= 0
                elif op == 10: iz = 0
                elif op == 11: iz = 1
                elif op == 12: iz = relation > 0
                else: iz = relation >= 0
            elif op == 0: iz = ix + iy
            elif op == 1: iz = ix - iy
            elif op == 2: iz = ix * iy
            elif op == 4:
                if iy == 0:
                    iz = 0
                    divide_by_zero = True
                elif ix == INT64_MIN and iy == -1:
                    iz = 0
                else:
                    iz = _remainder_int(ix, iy)
            elif op == 5:
                if iy < 0:
                    raise ValueError("integers to negative powers are not supported")
                iz = _power_int(ix, iy)
            elif op == 6: iz = ix & iy
            elif op == 7: iz = ix | iy
            elif op == 14:
                if iy == 0:
                    iz = 0
                    divide_by_zero = True
                elif ix == INT64_MIN and iy == -1:
                    iz = ix
                    overflow = True
                else:
                    iz = _floor_divide_int(ix, iy)
            elif op == 15: iz = ix ^ iy
            elif op in (16, 17): iz = _shift_integer(ix, iy, op)
            elif op == 8: iz = ix < iy
            elif op == 9: iz = ix <= iy
            elif op == 10: iz = ix == iy
            elif op == 11: iz = ix != iy
            elif op == 12: iz = ix > iy
            else: iz = ix >= iy
            _write_int(result._storage, i, iz)
        else:
            x = scalar if reverse else _read_double(a._storage, ai)
            y = scalar if scalar_array is not None and not reverse else _read_double(b._storage, bi)
            if op == 0: z = x + y
            elif op == 1: z = x - y
            elif op == 2: z = x * y
            elif op == 3:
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
            elif op == 4:
                z = _remainder_float(x, y)
            elif op == 5:
                if power_mode:
                    z = _special_power_float(x, power_mode)
                else:
                    z = c_pow(x, y)
            elif op == 14:
                z = _floor_divide_float(x, y)
            elif op == 8: z = x < y
            elif op == 9: z = x <= y
            elif op == 10: z = x == y
            elif op == 11: z = x != y
            elif op == 12: z = x > y
            else: z = x >= y
            if kind == BOOL:
                _write_int(result._storage, i, <int64_t>z)
            else:
                _write_double(result._storage, i, z)
    if float_errors:
        _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
    else:
        if divide_by_zero:
            name = "floor_divide" if op == 14 else "remainder"
            warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
    if options:
        return _elementwise_output(result, mask, output)
    return _scalar_result(
        result, _is_scalar_input(left) and _is_scalar_input(right)
    )



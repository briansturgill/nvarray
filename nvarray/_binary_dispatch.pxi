cdef void _fill_packed_float_arithmetic(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
) except *:
    cdef double *left = <double*>a._storage.data + a._offset
    cdef double *right = <double*>b._storage.data + b._offset
    cdef double *target = <double*>result._storage.data
    cdef fexcept_t saved
    cdef int flags
    if op == 1 and nvarray_subtract_quiet_neon(left, right, target, size):
        return
    if (
        NVARRAY_ARM_NEON
        and op != 1
        and size >= 8
        and nvarray_can_reorder_float_elements()
    ):
        flags = nvarray_packed_arithmetic_flags(left, right, target, size, op, 1, 1)
        if flags >= 0:
            if flags:
                _warn_float_errors(flags, op, False, False)
            return
    _begin_float_errors(&saved)
    if (
        NVARRAY_IEEE_BINARY64
        and not NVARRAY_COMMON_KERNELS
        and not NVARRAY_ARM_NEON
        and not NVARRAY_ORDERED_X64_ARITHMETIC
        and op in (0, 2)
        and _packed_contains_nan(right, size)
        and _packed_contains_nan(left, size)
    ):
        nvarray_common_commutative_arithmetic(left, right, target, size, 1, 1, op)
        _finish_float_errors(&saved, op, False, False)
        return
    if not (
        NVARRAY_ARM_NEON
        and op != 1
        and nvarray_arithmetic_strided_neon(
            left,
            right,
            target,
            size,
            1,
            1,
            1,
            op,
            True,
        )
        == size
    ):
        _broadcast_float_row(left, right, target, size, 1, 1, op)
    _finish_float_errors(&saved, op, False, False)


cdef inline nvarray _contiguous_array_comparison(
    nvarray a,
    nvarray b,
    int op,
    bint fortran=False,
    nvarray result=None,
):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef unsigned char *target
    if result is None:
        if fortran:
            result = _new_column_major_result(a, BOOL)
        elif a._ndim == 1:
            result = _new_vector(a._shape, size, BOOL, False)
        else:
            result = _new_array(a._shape, BOOL, False)
    target = <unsigned char*>result._storage.data + result._offset
    if a._storage.kind == FLOAT:
        _array_compare(
            <double*>a._storage.data + a._offset, <double*>b._storage.data + b._offset,
            target,
            size,
            op,
            fortran,
        )
    elif a._storage.kind == INT:
        _array_compare(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >b._storage.data + b._offset,
            target,
            size,
            op,
        )
    else:
        _array_compare(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            target,
            size,
            op,
        )
    return result


cdef inline nvarray _direct_vector_comparison(object left, object right, int op):
    cdef nvarray a, b
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    if (
        a._ndim == 1
        and b._ndim == 1
        and a._steps[0] == 1
        and b._steps[0] == 1
        and a._dims[0] == b._dims[0]
        and a._storage.kind == b._storage.kind
    ):
        return _contiguous_array_comparison(a, b, op)
    return None


cdef void _mirrored_bool_ordered_rows(
    const unsigned char *source,
    unsigned char *target,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_step,
    Py_ssize_t column_step,
    bint greater,
) noexcept:
    cdef Py_ssize_t row, column, opposite, offset
    cdef const unsigned char *left
    cdef const unsigned char *right
    cdef unsigned char *less_output
    cdef unsigned char *greater_output
    cdef bint first, second
    for row in range(rows // 2):
        opposite = rows - row - 1
        left = source + row * row_step
        right = source + opposite * row_step
        if greater:
            less_output = target + opposite * columns
            greater_output = target + row * columns
        else:
            less_output = target + row * columns
            greater_output = target + opposite * columns
        for column in range(columns):
            offset = column * column_step
            first = left[offset] != 0
            second = right[offset] != 0
            less_output[column] = not first and second
            greater_output[column] = first and not second
    if rows & 1:
        memset(target + (rows // 2) * columns, 0, <size_t>columns)


cdef nvarray _strided_2d_comparison(nvarray a, nvarray b, int op):
    cdef nvarray result = _new_array(a._shape, BOOL, False)
    cdef Py_ssize_t row, rows = a._dims[0], columns = a._dims[1]
    cdef unsigned char *output
    if not columns:
        return result
    if (
        not NVARRAY_COMMON_KERNELS
        and a._storage.kind == BOOL
        and op in (8, 12)
        and a._steps[1] not in (-1, 1)
        and rows * columns >= 256
        and _paired_reversed_rows(a, b, rows)
    ):
        _mirrored_bool_ordered_rows(
            <const unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >result._storage.data,
            rows,
            columns,
            a._steps[0],
            a._steps[1],
            op == 12,
        )
        return result
    for row in range(a._dims[0]):
        output = <unsigned char*>result._storage.data + row * a._dims[1]
        if a._storage.kind == FLOAT:
            _broadcast_compare_row(
                <double*
                >a._storage.data + a._offset + row * a._steps[0],
                <double*
                >b._storage.data + b._offset + row * b._steps[0],
                output,
                a._dims[1],
                a._steps[1],
                b._steps[1],
                op,
            )
        elif a._storage.kind == INT:
            _broadcast_compare_row(
                <int64_t*
                >a._storage.data + a._offset + row * a._steps[0],
                <int64_t*
                >b._storage.data + b._offset + row * b._steps[0],
                output,
                a._dims[1],
                a._steps[1],
                b._steps[1],
                op,
            )
        else:
            _broadcast_compare_row(
                <unsigned char*
                >a._storage.data + a._offset + row * a._steps[0],
                <unsigned char*
                >b._storage.data + b._offset + row * b._steps[0],
                output,
                a._dims[1],
                a._steps[1],
                b._steps[1],
                op,
            )
    return result


cdef inline bint _paired_reversed_rows(nvarray a, nvarray b, Py_ssize_t rows) noexcept:
    return (
        rows >= 2
        and a._storage is b._storage
        and a._steps[1] == b._steps[1]
        and b._steps[0] == -a._steps[0]
        and b._offset == a._offset + (rows - 1) * a._steps[0]
    )


cdef void _mirrored_float_ordered_rows(
    double *source,
    unsigned char *target,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t row_step,
    Py_ssize_t column_step,
    bint greater,
) noexcept:
    cdef Py_ssize_t row, column, opposite, offset
    cdef double *left
    cdef double *right
    cdef double x, y
    cdef volatile double middle_value
    cdef unsigned char *less_output
    cdef unsigned char *greater_output
    for row in range(rows // 2):
        opposite = rows - row - 1
        left = source + row * row_step
        right = source + opposite * row_step
        less_output = target + (opposite if greater else row) * columns
        greater_output = target + (row if greater else opposite) * columns
        for column in range(columns):
            offset = column * column_step
            x = left[offset]
            y = right[offset]
            less_output[column] = x < y
            greater_output[column] = y < x
    if rows & 1:
        left = source + (rows // 2) * row_step
        less_output = target + (rows // 2) * columns
        for column in range(columns):
            # The comparison must execute even when both operands are equal.
            middle_value = left[column * column_step]
            x, y = middle_value, middle_value
            less_output[column] = x < y


cdef inline nvarray _allocating_2d_comparison(nvarray a, nvarray b, int op):
    cdef Py_ssize_t rows = a._dims[0], columns = a._dims[1]
    cdef nvarray result
    if (
        not NVARRAY_COMMON_KERNELS
        and a._storage.kind == INT
        and op in (8, 12)
        and a._steps[1] != 1
        and columns >= 16
        and (a._steps[1] != -1 or not (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64))
        and _paired_reversed_rows(a, b, rows)
    ):
        result = _new_array(a._shape, BOOL, False)
        nvarray_mirrored_int64_ordered_rows(
            <const int64_t*
            >a._storage.data + a._offset,
            <unsigned char*
            >result._storage.data,
            rows,
            columns,
            a._steps[0],
            a._steps[1],
            op == 12,
        )
        return result
    if (
        a._storage.kind == FLOAT
        and op in (8, 12)
        and a._steps[1] != 1
        and rows * columns >= 256
        and _paired_reversed_rows(a, b, rows)
    ):
        result = _new_array(a._shape, BOOL, False)
        _mirrored_float_ordered_rows(
            <double*>a._storage.data + a._offset, <unsigned char*>result._storage.data,
            rows,
            columns,
            a._steps[0],
            a._steps[1],
            op == 12,
        )
        return result
    return _strided_2d_comparison(a, b, op)


cdef inline bint _mirrored_2d_add_rows(
    nvarray a, nvarray b, Py_ssize_t rows, Py_ssize_t columns
) noexcept:
    return (
        256 <= rows * columns <= 8192
        and a._steps[1] in (-1, 1)
        and a._steps[0] == columns * a._steps[1]
        and _paired_reversed_rows(a, b, rows)
    )


cdef nvarray _integer_2d_arithmetic(nvarray a, nvarray b, int op):
    cdef nvarray result = _new_array(a._shape, a._storage.kind, False)
    cdef Py_ssize_t row, rows = a._dims[0], columns = a._dims[1]
    if not columns:
        return result
    if (
        not NVARRAY_COMMON_KERNELS
        and op == 0
        and a._storage.kind == INT
        and 16 <= rows * columns <= 8192
        and _paired_reversed_rows(a, b, rows)
    ):
        nvarray_mirrored_int64_add(
            <uint64_t*>a._storage.data + a._offset, <uint64_t*>result._storage.data,
            rows,
            columns,
            a._steps[0],
            a._steps[1],
        )
        return result
    if (
        not NVARRAY_COMMON_KERNELS
        and columns >= 16
        and a._storage.kind == BOOL
        and op in (0, 2)
        and a._steps[1] != -1
        and 256 <= rows * columns <= 8192
        and _paired_reversed_rows(a, b, rows)
    ):
        nvarray_mirrored_bool_rows(
            <const unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >result._storage.data,
            rows,
            columns,
            a._steps[0],
            a._steps[1],
            op,
        )
        return result
    for row in range(a._dims[0]):
        if a._storage.kind == INT:
            _broadcast_integer_arithmetic_row(
                <int64_t*
                >a._storage.data + a._offset + row * a._steps[0],
                <int64_t*
                >b._storage.data + b._offset + row * b._steps[0],
                <int64_t*
                >result._storage.data + row * a._dims[1],
                a._dims[1],
                a._steps[1],
                b._steps[1],
                op,
            )
        else:
            _broadcast_integer_arithmetic_row(
                <unsigned char*
                >a._storage.data + a._offset + row * a._steps[0],
                <unsigned char*
                >b._storage.data + b._offset + row * b._steps[0],
                <unsigned char*
                >result._storage.data + row * a._dims[1],
                a._dims[1],
                a._steps[1],
                b._steps[1],
                op,
            )
    return result


cdef nvarray _contiguous_integer_bitwise(
    nvarray a,
    nvarray b,
    int op,
    bint fortran=False,
):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef nvarray result = (
        _new_column_major_result(a, a._storage.kind)
        if fortran
        else _new_array(a._shape, a._storage.kind, False)
    )
    if op in (16, 17):
        if size:
            _contiguous_shift(
                <int64_t*
                >a._storage.data + a._offset,
                <int64_t*
                >b._storage.data + b._offset,
                <int64_t*
                >result._storage.data,
                size,
                op,
            )
    elif a._storage.kind == INT:
        _array_bitwise(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >b._storage.data + b._offset,
            <int64_t*
            >result._storage.data,
            size,
            op,
        )
    else:
        _array_bitwise(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            <unsigned char*
            >result._storage.data,
            size,
            op,
        )
    return result


cdef nvarray _integer_array_floor_divide(nvarray a, nvarray b):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef bint divide_by_zero = False, overflow = False
    cdef nvarray result = _new_array(a._shape, INT, False)
    if size:
        _contiguous_floor_divide_int(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >b._storage.data + b._offset,
            <int64_t*
            >result._storage.data,
            size,
            a._steps[0] if a._ndim == 1 else 1,
            b._steps[0] if b._ndim == 1 else 1,
            &divide_by_zero,
            &overflow,
        )
        if divide_by_zero:
            warnings.warn(
                "divide by zero encountered in floor_divide",
                RuntimeWarning,
                stacklevel=2,
            )
        if overflow:
            warnings.warn(
                "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
            )
    return result


cdef nvarray _float_array_floor_divide(nvarray a, nvarray b):
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef fexcept_t saved_errors
    cdef const double *left
    cdef const double *right
    cdef double *target
    cdef Py_ssize_t period = 0
    if size:
        left = <double*>a._storage.data + a._offset
        right = <double*>b._storage.data + b._offset
        target = <double*>result._storage.data
        if (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC) and 512 <= size <= 4096:
            period = nvarray_periodic_bounded_pair(left, right, size)
        _begin_float_errors(&saved_errors)
        _contiguous_floor_divide_float(
            left,
            right,
            target,
            period if period else size,
            1,
            1,
        )
        if period:
            nvarray_repeat_double_period(target, size, period)
        _finish_float_errors(&saved_errors, 14, False, False)
    return result


cdef inline void _contiguous_integer_multiply(
    const uint64_t *left, const uint64_t *right, uint64_t *target, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t stop = size - (size & 3)
    cdef Py_ssize_t i
    for i in range(0, stop, 4):
        target[i] = left[i] * right[i]
        target[i + 1] = left[i + 1] * right[i + 1]
        target[i + 2] = left[i + 2] * right[i + 2]
        target[i + 3] = left[i + 3] * right[i + 3]
    for i in range(stop, size):
        target[i] = left[i] * right[i]


cdef nvarray _contiguous_integer_arithmetic(
    nvarray a,
    nvarray b,
    int op,
    bint fortran=False,
    nvarray result=None,
):
    if result is None:
        result = (
            _new_column_major_result(a, INT)
            if fortran
            else _new_array(a._shape, INT, False)
        )
    cdef Py_ssize_t i, size = _array_size(a)
    cdef uint64_t *left = <uint64_t*>a._storage.data + a._offset
    cdef uint64_t *right = <uint64_t*>b._storage.data + b._offset
    cdef int64_t *target = <int64_t*>result._storage.data + result._offset
    if op == 0:
        i = nvarray_integer_add_neon(left, right, <uint64_t*>target, size)
        for i in range(i, size):
            target[i] = <int64_t>(left[i] + right[i])
    elif op == 1:
        for i in range(size):
            target[i] = <int64_t>(left[i] - right[i])
    else:
        _contiguous_integer_multiply(left, right, <uint64_t*>target, size)
    return result


cdef nvarray _strided_float_2d_arithmetic(nvarray a, nvarray b, int op):
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t row, col, columns = a._dims[1], rows = a._dims[0]
    cdef double *left = <double*>a._storage.data + a._offset
    cdef double *right = <double*>b._storage.data + b._offset
    cdef double *target = <double*>result._storage.data
    cdef double *ap
    cdef double *bp
    cdef double *out
    cdef fexcept_t saved
    cdef Py_ssize_t reflected_rows = 0
    if not rows or not columns:
        return result
    _begin_float_errors(&saved)
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2)
        and op == 0
        and _mirrored_2d_add_rows(a, b, rows, columns)
        and nvarray_can_mirror_float_add()
    ):
        # Two input NaNs can select different payloads when operands are reversed.
        for row in range(rows // 2 + rows % 2):
            if not nvarray_mirrored_add_row(
                left + row * a._steps[0],
                right + row * b._steps[0],
                target + row * columns,
                target + (rows - 1 - row) * columns,
                columns,
                a._steps[1],
            ):
                if NVARRAY_ARM64_KERNELS:
                    reflected_rows = 0
                break
            reflected_rows += 1
    if op == 0:
        for row in range(reflected_rows, rows - reflected_rows):
            ap = left + row * a._steps[0]
            bp = right + row * b._steps[0]
            out = target + row * columns
            _broadcast_float_row(ap, bp, out, columns, a._steps[1], b._steps[1], 0)
    elif op == 1:
        for row in range(rows):
            ap = left + row * a._steps[0]
            bp = right + row * b._steps[0]
            out = target + row * columns
            for col in range(columns):
                out[col] = ap[col * a._steps[1]] - bp[col * b._steps[1]]
    elif op == 2:
        for row in range(rows):
            ap = left + row * a._steps[0]
            bp = right + row * b._steps[0]
            out = target + row * columns
            _broadcast_float_row(ap, bp, out, columns, a._steps[1], b._steps[1], 2)
    _finish_float_errors(&saved, op, False, False)
    return result


cdef inline nvarray _direct_integer_vector_binary(object left, object right, int op):
    cdef nvarray a, b, result
    cdef Py_ssize_t size, start
    cdef int64_t *int_left
    cdef int64_t *int_right
    cdef int64_t *int_result
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    if (
        a._ndim != 1
        or b._ndim != 1
        or a._storage.kind != INT
        or b._storage.kind != INT
        or a._steps[0] != 1
        or b._steps[0] != 1
    ):
        return None
    size = a._dims[0]
    if not size or size != b._dims[0]:
        return None
    result = _new_vector(a._shape, size, INT, False)
    int_left = <int64_t*>a._storage.data + a._offset
    int_right = <int64_t*>b._storage.data + b._offset
    int_result = <int64_t*>result._storage.data
    if op == 0:
        nvarray_int64_add(
            <uint64_t*>int_left, <uint64_t*>int_right, <uint64_t*>int_result, size
        )
    elif op == 1:
        nvarray_owned_integer_binary(int_left, int_right, int_result, size, op)
    elif op == 2:
        start = nvarray_int64_product_prefix(
            <uint64_t*>int_left, <uint64_t*>int_right, <uint64_t*>int_result, size
        )
        if start < size:
            _contiguous_integer_multiply(
                <uint64_t*
                >int_left + start,
                <uint64_t*
                >int_right + start,
                <uint64_t*
                >int_result + start,
                size - start,
            )
    elif op == 5:
        _contiguous_power_int(int_left, int_right, int_result, size, 1, 1)
    elif op >= 16:
        _contiguous_shift(int_left, int_right, int_result, size, op)
    else:
        if NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2:
            _array_bitwise(int_left, int_right, int_result, size, op)
        else:
            nvarray_owned_integer_binary(int_left, int_right, int_result, size, op)
    return result


cdef inline nvarray _direct_reflected_int_matrix(object left, nvarray right, int op):
    cdef nvarray result
    cdef int overflow
    cdef Py_ssize_t size
    cdef int64_t scalar
    cdef int64_t *source
    cdef int64_t *target
    if (
        type(left) is not int
        or type(right) is not nvarray
        or right._ndim != 2
        or right._storage.kind != INT
        or right._steps[1] != 1
        or right._steps[0] != right._dims[1]
    ):
        return None
    scalar = PyLong_AsLongLongAndOverflow(left, &overflow)
    # The general dispatcher converts the scalar to double, which can raise inexact.
    if overflow or scalar < -(<int64_t>1 << 53) or scalar > (<int64_t>1 << 53):
        return None
    size = right._dims[0] * right._dims[1]
    result = _new_packed_matrix_like(right, size)
    source = <int64_t*>right._storage.data + right._offset
    target = <int64_t*>result._storage.data
    if op == 15:
        _scalar_bitwise(source, target, size, scalar, op)
    else:
        _contiguous_scalar_shift(source, target, size, scalar, op, True)
    return result


cdef void _deferred_float_divide(
    double *left, double *right, double *target, Py_ssize_t size
) except *:
    cdef fexcept_t saved_errors
    cdef Py_ssize_t i
    cdef bint divide_by_zero = False, invalid = False
    _begin_float_errors(&saved_errors)
    if not nvarray_divide_deferred_neon(left, right, target, size):
        if _nonzero_divisors(right, size):
            _float_array_divide(left, right, target, size)
        else:
            for i in range(size):
                target[i] = _divide_with_zero(
                    left[i], right[i], &divide_by_zero, &invalid
                )
    _finish_float_errors(&saved_errors, 3, divide_by_zero, invalid)


cdef bint _try_packed_float_divide(
    double *left,
    double *right,
    double *target,
    Py_ssize_t size,
) except -1:
    cdef fexcept_t saved
    if (
        NVARRAY_COMMON_KERNELS
        and size >= 4096
        and nvarray_common_packed_divide(
            left,
            right,
            target,
            size,
        )
    ):
        return True
    if size >= 32:
        if nvarray_can_divide_without_warning() and nvarray_divide_without_warning(
            left, right, target, size
        ):
            return True
        if nvarray_can_defer_contiguous_divide():
            _deferred_float_divide(left, right, target, size)
            return True
    if not _nonzero_divisors(right, size):
        return False
    _begin_float_errors(&saved)
    _float_array_divide(left, right, target, size)
    _finish_float_errors(&saved, 3, False, False)
    return True


cdef inline nvarray _direct_float_vector_divide(object left, object right):
    cdef nvarray a, b, result
    cdef Py_ssize_t size
    cdef double *left_data
    cdef double *right_data
    cdef double *target
    if (
        type(left) is not nvarray
        or (<nvarray>left)._ndim != 1
        or type(right) is not nvarray
        or (<nvarray>right)._ndim != 1
    ):
        return None
    a, b = left, right
    # Larger streaming vectors ran faster through the general dispatcher.
    if (
        not 3 <= a._dims[0] <= 2048
        or a._dims[0] != b._dims[0]
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._steps[0] != 1
        or b._steps[0] != 1
    ):
        return None
    if NVARRAY_X64_SSE2:
        if not nvarray_can_divide_without_warning():
            return None
    elif not nvarray_can_defer_contiguous_divide():
        return None
    size = a._dims[0]
    result = _new_vector(a._shape, size, FLOAT, False)
    left_data = <double*>a._storage.data + a._offset
    right_data = <double*>b._storage.data + b._offset
    target = <double*>result._storage.data
    if not nvarray_divide_without_warning(left_data, right_data, target, size):
        _deferred_float_divide(left_data, right_data, target, size)
    return result


cdef nvarray _write_packed_bitwise(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int op,
    bint disjoint=False,
):
    cdef int kind = output._storage.kind
    cdef nvarray result = output
    cdef Py_ssize_t width
    if output._storage.readonly:
        output._require_writable()
    if (
        not disjoint
        and (
            output._storage.has_buffer
            or a._storage.has_buffer
            or b._storage.has_buffer
            or output._storage == a._storage
            or output._storage == b._storage
        )
        and _output_needs_temporary(output, a, b, size, True)
    ):
        result = _new_array(a._shape, kind, False)
    if kind == INT:
        _array_bitwise(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >b._storage.data + b._offset,
            <int64_t*
            >result._storage.data + result._offset,
            size,
            op,
        )
    else:
        _array_bitwise(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            <unsigned char*
            >result._storage.data + result._offset,
            size,
            op,
        )
    if result is not output:
        width = _itemsize(kind)
        memcpy(
            <char*>output._storage.data + output._offset * width,
            result._storage.data,
            size * width,
        )
    return output


cdef object _binary(object left, object right, int op, object out=None):
    cdef nvarray a = None, b = None, result, scalar_array = None, output = None
    cdef object scalar_value = None
    cdef tuple shape
    cdef int kind, akind, bkind, scalar_kind
    cdef bint integer, reverse = False, scalar_contiguous = False, valid_divisors
    cdef bint options = out is not None, large_compare = False
    cdef bint half_power = op == 5 and type(right) is float and PyFloat_AsDouble(
        right
    ) == 0.5
    cdef Py_ssize_t i, ai, bi, size, step_a, step_b
    cdef double x, y, z, scalar = 0.0
    cdef double *ap
    cdef double *bp
    cdef double *out_data
    cdef void (*scalar_float_row)(
        const double *, const double *, double *, Py_ssize_t, Py_ssize_t, Py_ssize_t
    ) noexcept
    cdef unsigned char *comparison_out
    cdef int64_t ix, iy, iz, scalar_int = 0
    cdef unsigned char scalar_bool
    cdef int64_t *integer_out
    cdef bint divide_by_zero = False, invalid = False, overflow = False
    cdef bint float_errors = False, temporary_output, contiguous_inputs
    cdef bint packed_bitwise_output
    cdef fexcept_t saved_errors
    cdef int scalar_overflow, relation = 0, power_mode = 0
    cdef object fast
    cdef _BroadcastRows broadcast_rows
    cdef Py_ssize_t inner_pos = 0, row, output_offset, output_step
    cdef bint use_broadcast_rows = False, direct_integer_safe
    cdef Py_ssize_t right_size, packed_size
    cdef uint64_t *int_left
    cdef uint64_t *int_right
    cdef uint64_t *int_result
    if op == 5 and type(left) is nvarray and type(right) is nvarray:
        a, b = left, right
        if (
            b._storage.kind == FLOAT
            and b._ndim <= a._ndim
            and _array_size(b) == 1
            and _read_double(b._storage, b._offset) == 0.5
        ):
            # A singleton exponent has the same shape effect as 0.5 here.
            # Use the same sqrt-based computation for both public forms.
            right = 0.5
            half_power = True
        a = b = None
    if (
        not options
        and op <= 2
        and type(left) is nvarray
        and type(right) is nvarray
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a, b = left, right
        if (
            a._shape == b._shape
            and a._storage.kind == b._storage.kind == FLOAT
            and (
                (a._ndim == 1 and a._dims[0] >= 4 and a._steps[0] == b._steps[0] == 1)
                or (a._ndim > 1 and _is_contiguous(a) and _is_contiguous(b))
            )
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = (
                _new_vector(a._shape, size, FLOAT, False)
                if a._ndim == 1
                else _new_array(a._shape, FLOAT, False)
            )
            if (
                NVARRAY_PARALLEL_ELEMENTWISE
                and NVARRAY_MSVC_X64
                and size >= 32768
                and nvarray_parallel_elementwise(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >b._storage.data + b._offset,
                    <double*
                    >result._storage.data,
                    size,
                    NVARRAY_PACKED_ADD + op,
                )
            ):
                return result
            if NVARRAY_ARM_NEON:
                _fill_packed_float_arithmetic(a, b, result, size, op)
                return result
            # Keep the established portable loops for NaN operand precedence.
            ap = <double*>a._storage.data + a._offset
            bp = <double*>b._storage.data + b._offset
            out_data = <double*>result._storage.data
            if (
                NVARRAY_X64_SSE2
                and op == 2
                and 128 <= size <= 4096
                and size % 4 == 0
                and nvarray_multiply_contiguous_x64(ap, bp, out_data, size)
            ):
                return result
            packed_size = size
            if NVARRAY_ORDERED_COMMON_TAIL and op != 1 and size >= 5 and size & 1:
                packed_size = size - 1
            _begin_float_errors(&saved_errors)
            if op == 1:
                for i in range(size):
                    out_data[i] = ap[i] - bp[i]
            else:
                _broadcast_float_row(ap, bp, out_data, packed_size, 1, 1, op)
            if NVARRAY_ORDERED_COMMON_TAIL and packed_size < size:
                out_data[packed_size] = nvarray_ordered_common_tail(
                    ap[packed_size], bp[packed_size], op
                )
            _finish_float_errors(&saved_errors, op, False, False)
            return result
    if options:
        output = _require_output(
            out, _is_scalar_input(left) and _is_scalar_input(right)
        )
        if op in (16, 17):
            if isinstance(left, nvarray) and type(right) in (int, bool):
                scalar_array, scalar_value, reverse = left, right, False
            elif isinstance(right, nvarray) and type(left) in (int, bool):
                scalar_array, scalar_value, reverse = right, left, True
            if scalar_array is not None and scalar_array._storage.kind == INT:
                scalar_int = PyLong_AsLongLongAndOverflow(
                    scalar_value, &scalar_overflow
                )
                if (
                    not scalar_overflow
                    and _is_contiguous(scalar_array)
                    and _is_contiguous(output)
                ):
                    _check_output_result(output, scalar_array._shape, INT)
                    size = _array_size(scalar_array)
                    if not size:
                        return output
                    result = (
                        output
                        if _strided_output_safe(scalar_array, output, size)
                        else _new_array(scalar_array._shape, INT, False)
                    )
                    _contiguous_scalar_shift(
                        <int64_t*
                        >scalar_array._storage.data + scalar_array._offset,
                        <int64_t*
                        >result._storage.data + result._offset,
                        size,
                        scalar_int,
                        op,
                        reverse,
                    )
                    return _copy_output(result, output)
            # Preserve the original dispatch state for non-contiguous and
            # non-native scalar cases handled by the general kernels.
            scalar_array, scalar_value, reverse = None, None, False
        if (
            output._ndim == 2
            and 0 < output._dims[0] <= 16
            and 0 < output._dims[1] <= 4
            and (op <= 2 or 8 <= op <= 13)
            and isinstance(left, nvarray)
            and isinstance(right, nvarray)
        ):
            a, b = left, right
            akind, bkind = a._storage.kind, b._storage.kind
            if (
                (
                    akind == bkind == INT
                    or (akind != bkind and akind != BOOL and bkind != BOOL)
                )
                and output._storage.kind == (
                    BOOL if op >= 8 else INT if akind == bkind else FLOAT
                )
                and (
                    (a._shape == output._shape and _broadcasts_to(b, output))
                    or (b._shape == output._shape and _broadcasts_to(a, output))
                )
            ):
                size = output._dims[0] * output._dims[1]
                if _strided_output_safe(a, output, size) and _strided_output_safe(
                    b, output, size
                ):
                    float_errors = op <= 2 and akind != bkind
                    if float_errors:
                        _begin_float_errors(&saved_errors)
                    _broadcast_binary_native(a, b, output, size, op, True)
                    if float_errors:
                        _finish_float_errors(&saved_errors, op, False, False)
                    return output
    if op == 16 and not options and type(left) is int and type(right) is nvarray:
        b = right
        if b._storage.kind == INT and _is_contiguous(b):
            scalar_int = PyLong_AsLongLongAndOverflow(left, &scalar_overflow)
            if not scalar_overflow:
                size = _array_size(b)
                result = _new_array(b._shape, INT, False)
                if size:
                    _contiguous_scalar_shift(
                        <int64_t*
                        >b._storage.data + b._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        scalar_int,
                        op,
                        True,
                    )
                return result
    if not options and op <= 3 and type(left) is nvarray and type(right) is nvarray:
        a, b = left, right
        if (
            a._ndim == 1
            and b._ndim == 1
            and a._shape == b._shape
            and a._storage.kind == b._storage.kind == INT
            and a._steps[0] == b._steps[0] == 1
        ):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT if op == 3 else INT, False)
            if not size:
                return result
            int_left = <uint64_t*>a._storage.data + a._offset
            int_right = <uint64_t*>b._storage.data + b._offset
            if op == 3:
                _begin_float_errors(&saved_errors)
                if not (
                    NVARRAY_ARM64_KERNELS
                    and size >= 32
                    and nvarray_int64_true_divide_neon(
                        <int64_t*
                        >int_left,
                        <int64_t*
                        >int_right,
                        <double*
                        >result._storage.data,
                        size,
                    )
                ):
                    _contiguous_integer_true_division(
                        <int64_t*
                        >int_left,
                        <int64_t*
                        >int_right,
                        <double*
                        >result._storage.data,
                        size,
                        &divide_by_zero,
                        &invalid,
                    )
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            else:
                int_result = <uint64_t*>result._storage.data
                if op == 0:
                    i = nvarray_integer_add_neon(int_left, int_right, int_result, size)
                    for i in range(i, size):
                        int_result[i] = int_left[i] + int_right[i]
                elif op == 1:
                    for i in range(size):
                        int_result[i] = int_left[i] - int_right[i]
                else:
                    _contiguous_integer_multiply(int_left, int_right, int_result, size)
            return result
    if (
        NVARRAY_X64_LIBMVEC
        and not options
        and op == 4
        and type(left) is nvarray
        and type(right) is nvarray
    ):
        a, b = left, right
        if (
            a._ndim == b._ndim == 1
            and a._storage.kind == b._storage.kind == FLOAT
            and a._steps[0] == b._steps[0] == 1
            and 1 <= a._dims[0] <= 8
            and a._dims[0] == b._dims[0]
            and _small_remainder_is_left(a, b, a._dims[0])
        ):
            return _copy_array(a)
    if (
        not options
        and op in (4, 5)
        and type(left) is nvarray
        and type(right) is nvarray
    ):
        a, b = left, right
        if (
            a._ndim == 1
            and b._ndim == 1
            and a._shape == b._shape
            and a._storage.kind == b._storage.kind == INT
            and a._steps[0] == b._steps[0] == 1
        ):
            size = a._dims[0]
            result = _new_array(a._shape, INT, False)
            if size:
                if op == 5:
                    _contiguous_power_int(
                        <int64_t*
                        >a._storage.data + a._offset,
                        <int64_t*
                        >b._storage.data + b._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        1,
                        1,
                    )
                else:
                    _contiguous_remainder_int(
                        <int64_t*
                        >a._storage.data + a._offset,
                        <int64_t*
                        >b._storage.data + b._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        1,
                        1,
                        &divide_by_zero,
                    )
                    if divide_by_zero:
                        warnings.warn(
                            "divide by zero encountered in remainder",
                            RuntimeWarning,
                            stacklevel=2,
                        )
            return result
    if (
        not options
        and op == 14
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            a._storage.kind == b._storage.kind == INT
            and a._shape == b._shape
            and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))
        ):
            return _integer_array_floor_divide(a, b)
        if (
            a._storage.kind == b._storage.kind == FLOAT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            return _float_array_floor_divide(a, b)
    if (
        not options
        and op in (6, 7, 15, 16, 17)
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            a._storage.kind == b._storage.kind
            and a._shape == b._shape
            and (a._storage.kind == INT or (a._storage.kind == BOOL and op < 16))
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            return _contiguous_integer_bitwise(a, b, op)
    if (
        not options
        and 8 <= op <= 13
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if a._storage.kind == b._storage.kind and a._shape == b._shape:
            if _is_contiguous(a) and _is_contiguous(b):
                return _contiguous_array_comparison(a, b, op)
            if a._ndim == 2:
                return _allocating_2d_comparison(a, b, op)
    if not options and op <= 2 and type(left) is nvarray and type(right) is nvarray:
        a, b = left, right
        if (
            a._storage.kind == b._storage.kind == INT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            return _contiguous_integer_arithmetic(a, b, op)
    if (
        not options
        and op <= 2
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            a._ndim == 2
            and a._shape == b._shape
            and a._storage.kind == b._storage.kind
            and (a._storage.kind == INT or (a._storage.kind == BOOL and op != 1))
        ):
            return _integer_2d_arithmetic(a, b, op)
        if (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and a._ndim == 2
            and a._shape == b._shape
            and a._storage.kind == b._storage.kind == FLOAT
            and not (_is_contiguous(a) and _is_contiguous(b))
        ):
            return _strided_float_2d_arithmetic(a, b, op)
    if (
        out is not None
        and op <= 2
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            output is not None
            and not output._storage.readonly
            and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
            and a._shape == b._shape == output._shape
            and not _is_contiguous(output)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            size = _array_size(output)
            if (
                size
                and _strided_output_safe(a, output, size)
                and _strided_output_safe(b, output, size)
            ):
                _begin_float_errors(&saved_errors)
                use_broadcast_rows = _strided_float_arrays_output(
                    a, b, output, size, op, &divide_by_zero, &invalid
                )
                _finish_float_errors(&saved_errors, op, False, False)
                if use_broadcast_rows:
                    return output
                use_broadcast_rows = False
    if (
        out is not None
        and op == 1
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            output is not None
            and a._ndim == 1
            and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
            and a._shape == b._shape == output._shape
            and (a._steps[0] != 1 or b._steps[0] != 1)
        ):
            size = a._dims[0]
            if size == 0:
                return output
            if (
                not output._storage.readonly
                and not output._storage.has_buffer
                and not a._storage.has_buffer
                and not b._storage.has_buffer
                and output._storage != a._storage
                and output._storage != b._storage
                and _is_contiguous(output)
            ):
                _begin_float_errors(&saved_errors)
                _broadcast_float_row(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >b._storage.data + b._offset,
                    <double*
                    >output._storage.data + output._offset,
                    size,
                    a._steps[0],
                    b._steps[0],
                    op,
                )
                _finish_float_errors(&saved_errors, op, False, False)
                return output
            result = _new_array(a._shape, FLOAT, False)
            _begin_float_errors(&saved_errors)
            _broadcast_float_row(
                <double*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                <double*
                >result._storage.data,
                size,
                a._steps[0],
                b._steps[0],
                op,
            )
            _finish_float_errors(&saved_errors, op, False, False)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(
                    <double*>output._storage.data + output._offset,
                    result._storage.data,
                    size * sizeof(double),
                )
            else:
                output._assign(result)
            return output
    if (
        out is not None
        and op == 5
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            output is not None
            and not output._storage.readonly
            and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
            and a._shape == b._shape == output._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and _is_contiguous(output)
        ):
            size = _array_size(a)
            if size == 0:
                return output
            temporary_output = _output_needs_temporary(output, a, b, size, True)
            if temporary_output:
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double*>result._storage.data
            else:
                out_data = <double*>output._storage.data + output._offset
            _begin_float_errors(&saved_errors)
            _contiguous_power_float(
                <double*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                out_data,
                size,
                1,
                1,
            )
            _finish_float_errors(&saved_errors, op, False, False)
            if temporary_output:
                memcpy(
                    <double*>output._storage.data + output._offset,
                    result._storage.data,
                    size * sizeof(double),
                )
            return output
    if (
        out is not None
        and op == 14
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        if (
            output is not None
            and a._storage.kind == INT
            and b._storage.kind == INT
            and output._storage.kind == INT
            and a._shape == b._shape == output._shape
            and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))
        ):
            size = _array_size(a)
            if size == 0:
                return output
            contiguous_inputs = _is_contiguous(a) and _is_contiguous(b)
            if _is_contiguous(output) and (
                contiguous_inputs
                or (
                    a._ndim == 1
                    and not output._storage.has_buffer
                    and not a._storage.has_buffer
                    and not b._storage.has_buffer
                    and output._storage != a._storage
                    and output._storage != b._storage
                )
            ):
                output._require_writable()
                temporary_output = (
                    _output_needs_temporary(output, a, b, size, True)
                    if contiguous_inputs
                    else False
                )
                if temporary_output:
                    result = _new_array(a._shape, INT, False)
                    integer_out = <int64_t*>result._storage.data
                else:
                    integer_out = <int64_t*>output._storage.data + output._offset
                _contiguous_floor_divide_int(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    integer_out,
                    size,
                    a._steps[0] if a._ndim == 1 else 1,
                    b._steps[0] if b._ndim == 1 else 1,
                    &divide_by_zero,
                    &overflow,
                )
                if divide_by_zero:
                    warnings.warn(
                        "divide by zero encountered in floor_divide",
                        RuntimeWarning,
                        stacklevel=2,
                    )
                if overflow:
                    warnings.warn(
                        "overflow encountered in floor_divide",
                        RuntimeWarning,
                        stacklevel=2,
                    )
                if temporary_output:
                    memcpy(
                        <int64_t*>output._storage.data + output._offset,
                        result._storage.data,
                        size * sizeof(int64_t),
                    )
                return output
            result = _binary(left, right, op)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(
                    <int64_t*>output._storage.data + output._offset,
                    result._storage.data,
                    size * sizeof(int64_t),
                )
            else:
                output._assign(result)
            return output
    if out is not None and op <= 2:
        if isinstance(left, nvarray) and type(right) in (int, float, bool):
            scalar_array, scalar_value = left, right
        elif isinstance(right, nvarray) and type(left) in (int, float, bool):
            scalar_array, scalar_value = right, left
        if (
            scalar_array is not None
            and output is not None
            and scalar_array._shape == output._shape
            and _is_contiguous(scalar_array)
            and output._storage.kind == scalar_array._storage.kind
            and (
                scalar_array._storage.kind == FLOAT
                or (
                    scalar_array._storage.kind == INT
                    and type(scalar_value) is not float
                )
            )
        ):
            size = _array_size(scalar_array)
            if size == 0:
                return output
            if (
                scalar_array._storage.kind != FLOAT
                or type(scalar_value) is not float
                or (
                    NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                    and (
                        _float_magnitude_bits(PyFloat_AS_DOUBLE(scalar_value))
                        <=
                        <uint64_t
                        >0x7FF0000000000000
                        or not _contains_nan(
                            <double*>scalar_array._storage.data + scalar_array._offset,
                            size,
                        )
                    )
                )
            ):
                if (
                    size > 3
                    and scalar_array._storage.kind == FLOAT
                    and _is_contiguous(output)
                    and (type(scalar_value) is float or not output._storage.readonly)
                ):
                    if type(scalar_value) is float:
                        scalar = PyFloat_AS_DOUBLE(scalar_value)
                    elif type(scalar_value) is bool:
                        scalar = <double>(scalar_value is True)
                    else:
                        scalar_int = PyLong_AsLongLongAndOverflow(
                            scalar_value, &scalar_overflow
                        )
                        scalar = (
                            PyLong_AsDouble(scalar_value)
                            if scalar_overflow
                            else <double>scalar_int
                        )
                    output._require_writable()
                    temporary_output = _output_needs_temporary(
                        output, scalar_array, None, size, True
                    )
                    if temporary_output:
                        result = _new_array(scalar_array._shape, FLOAT, False)
                        out_data = <double*>result._storage.data
                    else:
                        out_data = <double*>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _float_scalar_loop(
                        <double*>scalar_array._storage.data + scalar_array._offset,
                        out_data,
                        size,
                        scalar,
                        op,
                        not isinstance(left, nvarray),
                    )
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(
                            <double*>output._storage.data + output._offset,
                            result._storage.data,
                            size * sizeof(double),
                        )
                    return output
                if scalar_array._storage.kind == INT and _is_contiguous(output):
                    if type(scalar_value) is bool:
                        scalar_int = scalar_value is True
                    else:
                        scalar_int = PyLong_AsLongLong(scalar_value)
                    output._require_writable()
                    temporary_output = _output_needs_temporary(
                        output, scalar_array, None, size, True
                    )
                    if temporary_output:
                        result = _new_array(scalar_array._shape, INT, False)
                        integer_out = <int64_t*>result._storage.data
                    else:
                        integer_out = <int64_t*>output._storage.data + output._offset
                    _integer_scalar_loop(
                        <uint64_t*
                        >scalar_array._storage.data + scalar_array._offset,
                        <uint64_t*
                        >integer_out,
                        size, <uint64_t>scalar_int,
                        1,
                        op,
                        not isinstance(left, nvarray),
                    )
                    if temporary_output:
                        memcpy(
                            <int64_t*>output._storage.data + output._offset,
                            result._storage.data,
                            size * sizeof(int64_t),
                        )
                    return output
                if scalar_array._storage.kind != FLOAT or _is_contiguous(output):
                    result = _binary(left, right, op)
                    output._assign(result)
                    return output
        scalar_array = None
        scalar_value = None
    if (
        out is not None
        and (op <= 3 or 6 <= op <= 13 or 15 <= op <= 17)
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        packed_bitwise_output = (
            op in (6, 7, 15)
            and output is not None
            and _matching_fortran_binary_output(a, b, output)
        )
        if (
            output is not None
            and a._storage.kind == b._storage.kind
            and a._shape == b._shape == output._shape
            and (packed_bitwise_output or (_is_contiguous(a) and _is_contiguous(b)))
            and (
                (8 <= op <= 13 and output._storage.kind == BOOL)
                or (
                    op <= 2
                    and output._storage.kind == a._storage.kind
                    and not (op == 1 and a._storage.kind == BOOL)
                )
                or (
                    op == 3
                    and a._storage.kind == FLOAT
                    and output._storage.kind == FLOAT
                )
                or (
                    op in (6, 7, 15)
                    and a._storage.kind != FLOAT
                    and output._storage.kind == a._storage.kind
                )
                or (
                    op in (16, 17)
                    and a._storage.kind == INT
                    and output._storage.kind == INT
                )
            )
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            if size == 0:
                return output
            if (
                a._storage.kind != FLOAT
                or op == 1
                or op >= 8
                or (
                    NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                    and (
                        not _contains_nan(<double*>a._storage.data + a._offset, size)
                        or not _contains_nan(<double*>b._storage.data + b._offset, size)
                    )
                )
            ):
                if (
                    8 <= op <= 13
                    and _is_contiguous(output)
                    and not _contiguous_storage_overlaps(output, size, a, size)
                    and not _contiguous_storage_overlaps(output, size, b, size)
                ):
                    output._require_writable()
                    if a._storage.kind == FLOAT:
                        _array_compare(
                            <double*
                            >a._storage.data + a._offset,
                            <double*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            op,
                        )
                    elif a._storage.kind == INT:
                        _array_compare(
                            <int64_t*
                            >a._storage.data + a._offset,
                            <int64_t*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            op,
                        )
                    else:
                        _array_compare(
                            <unsigned char*
                            >a._storage.data + a._offset,
                            <unsigned char*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            op,
                        )
                    return output
                if (
                    op in (6, 7, 15)
                    and a._storage.kind != FLOAT
                    and (packed_bitwise_output or _is_contiguous(output))
                ):
                    return _write_packed_bitwise(a, b, output, size, op)
                if (
                    op <= 2
                    and size > 3
                    and a._storage.kind == FLOAT
                    and NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                    and _is_contiguous(output)
                ):
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, a, b, size, True)
                    ap = <double*>a._storage.data + a._offset
                    bp = <double*>b._storage.data + b._offset
                    if temporary_output:
                        result = _new_array(a._shape, FLOAT, False)
                        out_data = <double*>result._storage.data
                    else:
                        out_data = <double*>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if op == 0:
                        for i in range(size):
                            out_data[i] = ap[i] + bp[i]
                    elif op == 1:
                        for i in range(size):
                            out_data[i] = ap[i] - bp[i]
                    else:
                        for i in range(size):
                            out_data[i] = ap[i] * bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(
                            <double*>output._storage.data + output._offset,
                            result._storage.data,
                            size * sizeof(double),
                        )
                    return output
                if (
                    op == 1
                    and size > 3
                    and a._storage.kind == FLOAT
                    and NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                ):
                    result = _new_array(a._shape, FLOAT, False)
                    ap = <double*>a._storage.data + a._offset
                    bp = <double*>b._storage.data + b._offset
                    out_data = <double*>result._storage.data
                    _begin_float_errors(&saved_errors)
                    for i in range(size):
                        out_data[i] = ap[i] - bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    result = _binary(left, right, op)
                if op == 1 and _is_contiguous(output):
                    output._require_writable()
                    memcpy(
                        <char*>output._storage.data + output._offset * _itemsize(
                            output._storage.kind
                        ),
                        result._storage.data,
                        size * _itemsize(output._storage.kind),
                    )
                else:
                    output._assign(result)
                return output
    if (
        out is not None
        and (op <= 3 or op in (6, 7, 15) or 8 <= op <= 13)
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
    ):
        a, b = left, right
        shape = (
            a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
        )
        if output._shape != shape:
            raise ValueError("out has an incompatible shape")
        if (
            output is not None
            and op <= 3
            and not output._storage.readonly
            and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
            and _is_contiguous(output)
            and _broadcasts_to(a, output)
            and _broadcasts_to(b, output)
        ):
            size = _array_size(output)
            if size == 0:
                return output
            if _strided_output_safe(a, output, size) and _strided_output_safe(
                b, output, size
            ):
                _begin_float_errors(&saved_errors)
                if _broadcast_binary_native(a, b, output, size, op, True):
                    _finish_float_errors(&saved_errors, op, False, False)
                    return output
                _finish_float_errors(&saved_errors, op, False, False)
        if (
            output is not None
            and 8 <= op <= 13
            and output._storage.kind == BOOL
            and not output._storage.readonly
            and _is_contiguous(output)
            and _broadcasts_to(a, output)
            and _broadcasts_to(b, output)
            and not output._storage.has_buffer
            and not a._storage.has_buffer
            and not b._storage.has_buffer
            and output._storage != a._storage
            and output._storage != b._storage
        ):
            size = _array_size(output)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op, True):
                return output
        if (
            output is not None
            and (op <= 2 or 8 <= op <= 13)
            and not output._storage.readonly
            and output._storage.kind == (BOOL if op >= 8 else FLOAT)
            and a._shape == b._shape == output._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and _is_contiguous(output)
            and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
        ):
            size = _array_size(output)
            if size == 0:
                return output
            if not _contiguous_storage_overlaps(
                output, size, a, size
            ) and not _contiguous_storage_overlaps(output, size, b, size):
                if op <= 2:
                    out_data = <double*>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_arithmetic(
                                <double*
                                >a._storage.data + a._offset,
                                <int64_t*
                                >b._storage.data + b._offset,
                                out_data,
                                size,
                                op,
                                False,
                            )
                        else:
                            _mixed_float_arithmetic(
                                <double*
                                >a._storage.data + a._offset,
                                <unsigned char*
                                >b._storage.data + b._offset,
                                out_data,
                                size,
                                op,
                                False,
                            )
                    elif a._storage.kind == INT:
                        _mixed_float_arithmetic(
                            <double*
                            >b._storage.data + b._offset,
                            <int64_t*
                            >a._storage.data + a._offset,
                            out_data,
                            size,
                            op,
                            True,
                        )
                    else:
                        _mixed_float_arithmetic(
                            <double*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >a._storage.data + a._offset,
                            out_data,
                            size,
                            op,
                            True,
                        )
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_compare(
                                <double*
                                >a._storage.data + a._offset,
                                <int64_t*
                                >b._storage.data + b._offset,
                                <unsigned char*
                                >output._storage.data + output._offset,
                                size,
                                op,
                                False,
                            )
                        else:
                            _mixed_float_compare(
                                <double*
                                >a._storage.data + a._offset,
                                <unsigned char*
                                >b._storage.data + b._offset,
                                <unsigned char*
                                >output._storage.data + output._offset,
                                size,
                                op,
                                False,
                            )
                    elif a._storage.kind == INT:
                        _mixed_float_compare(
                            <double*
                            >b._storage.data + b._offset,
                            <int64_t*
                            >a._storage.data + a._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            op,
                            True,
                        )
                    else:
                        _mixed_float_compare(
                            <double*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >a._storage.data + a._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            op,
                            True,
                        )
                return output
        if (
            output is not None
            and (op <= 2 or 8 <= op <= 13)
            and not output._storage.readonly
            and output._storage.kind == (BOOL if op >= 8 else FLOAT)
            and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
            and _is_contiguous(output)
            and _broadcasts_to(a, output)
            and _broadcasts_to(b, output)
            and not output._storage.has_buffer
            and not a._storage.has_buffer
            and not b._storage.has_buffer
            and output._storage != a._storage
            and output._storage != b._storage
        ):
            size = _array_size(output)
            if size == 0:
                return output
            if op <= 2:
                _begin_float_errors(&saved_errors)
            _broadcast_mixed_float_arrays(a, b, output, size, op, True)
            if op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        if (
            output is not None
            and (op <= 2 or op in (6, 7, 15))
            and not output._storage.readonly
            and output._storage.kind == INT
            and a._storage.kind != b._storage.kind
            and a._storage.kind != FLOAT
            and b._storage.kind != FLOAT
            and _is_contiguous(output)
            and _broadcasts_to(a, output)
            and _broadcasts_to(b, output)
            and not output._storage.has_buffer
            and not a._storage.has_buffer
            and not b._storage.has_buffer
            and output._storage != a._storage
            and output._storage != b._storage
        ):
            size = _array_size(output)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op, True):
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
    if (
        not options
        and op <= 5
        and isinstance(left, nvarray)
        and isinstance(right, nvarray)
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a, b = left, right
        if (
            op == 3
            and a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and a._shape == b._shape
            and not (_is_contiguous(a) and _is_contiguous(b))
        ):
            size = _array_size(a)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(
                    a,
                    b,
                    result, <double*>result._storage.data,
                    size,
                    &divide_by_zero,
                    &invalid,
                )
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (
            op == 3
            and a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and a._ndim >= 1
            and b._ndim >= 1
            and a._shape != b._shape
        ):
            shape = _broadcast_shape(a._shape, b._shape)
            size = _shape_size(shape)
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                if not _packed_repeated_float_broadcast(a, b, result, size, op):
                    _broadcast_rows_init(&broadcast_rows, a, b, result, size)
                    for row in range(broadcast_rows.rows):
                        _divide_strided_with_zeros(
                            <double*
                            >a._storage.data + broadcast_rows.ai,
                            <double*
                            >b._storage.data + broadcast_rows.bi,
                            <double*
                            >result._storage.data + row * broadcast_rows.inner,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            broadcast_rows.step_b,
                            &divide_by_zero,
                            &invalid,
                        )
                        _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (
            op == 0
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                if a._storage.kind == FLOAT:
                    if b._storage.kind == INT:
                        _mixed_float_arithmetic(
                            <double*
                            >a._storage.data + a._offset,
                            <int64_t*
                            >b._storage.data + b._offset,
                            <double*
                            >result._storage.data,
                            size,
                            op,
                            False,
                        )
                    else:
                        _mixed_float_arithmetic(
                            <double*
                            >a._storage.data + a._offset,
                            <unsigned char*
                            >b._storage.data + b._offset,
                            <double*
                            >result._storage.data,
                            size,
                            op,
                            False,
                        )
                elif a._storage.kind == INT:
                    _mixed_float_arithmetic(
                        <double*
                        >b._storage.data + b._offset,
                        <int64_t*
                        >a._storage.data + a._offset,
                        <double*
                        >result._storage.data,
                        size,
                        op,
                        True,
                    )
                else:
                    _mixed_float_arithmetic(
                        <double*
                        >b._storage.data + b._offset,
                        <unsigned char*
                        >a._storage.data + a._offset,
                        <double*
                        >result._storage.data,
                        size,
                        op,
                        True,
                    )
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (
            a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            if not size:
                return _new_array(a._shape, FLOAT, False)
            if size > 1:
                ap = <double*>a._storage.data + a._offset
                bp = <double*>b._storage.data + b._offset
            if op == 3 and size > 1:
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double*>result._storage.data
                if _try_packed_float_divide(ap, bp, out_data, size):
                    return result
                result = None
            elif size > 1:
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double*>result._storage.data
                if (
                    NVARRAY_X64_LIBMVEC
                    and op == 4
                    and size >= 64
                    and size % 4 == 0
                    and nvarray_bounded_array_remainder(ap, bp, out_data, size) == size
                ):
                    return result
                _begin_float_errors(&saved_errors)
                if op in (0, 2):
                    # The short-vector fallback must preserve the left quiet NaN.
                    if not nvarray_common_commutative_arithmetic(
                        ap, bp, out_data, size, 1, 1, op
                    ):
                        if op == 0:
                            for i in range(size):
                                out_data[i] = ap[i] + bp[i]
                        else:
                            for i in range(size):
                                out_data[i] = ap[i] * bp[i]
                elif op == 1:
                    for i in range(size):
                        out_data[i] = ap[i] - bp[i]
                elif op == 4:
                    _contiguous_remainder_float(ap, bp, out_data, size, 1, 1)
                else:
                    _contiguous_power_float(ap, bp, out_data, size, 1, 1)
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
            elif (
                scalar_overflow and scalar_array._storage.kind == INT and 8 <= op <= 13
            ):
                relation = scalar_overflow if reverse else -scalar_overflow
                if op == 8:
                    iz = relation < 0
                elif op == 9:
                    iz = relation <= 0
                elif op == 10:
                    iz = 0
                elif op == 11:
                    iz = 1
                elif op == 12:
                    iz = relation > 0
                else:
                    iz = relation >= 0
                if not options:
                    result = _new_array(scalar_array._shape, BOOL, False)
                    size = _array_size(scalar_array)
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
        if (
            op == 5
            and not reverse
            and (scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT)
        ):
            power_mode = _scalar_power_mode(scalar)
        shape = scalar_array._shape
        size = _shape_size(shape)
        scalar_contiguous = _is_contiguous(scalar_array)
        if (
            not options
            and not scalar_contiguous
            and scalar_array._ndim >= 1
            and 8 <= op <= 13
            and not large_compare
            and (
                scalar_array._storage.kind == FLOAT
                or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL)
            )
        ):
            result = _new_array(shape, BOOL, False)
            if size:
                scalar_bool = <unsigned char>scalar_int
                _broadcast_rows_init(
                    &broadcast_rows, scalar_array, scalar_array, result, size
                )
                for row in range(broadcast_rows.rows):
                    comparison_out = (
                        <unsigned char*
                        >result._storage.data + row * broadcast_rows.inner
                    )
                    if scalar_array._storage.kind == FLOAT:
                        ap = <double*>scalar_array._storage.data + broadcast_rows.ai
                        if reverse:
                            _broadcast_compare_row(
                                &scalar,
                                ap,
                                comparison_out,
                                broadcast_rows.inner,
                                0,
                                broadcast_rows.step_a,
                                op,
                            )
                        else:
                            _broadcast_compare_row(
                                ap,
                                &scalar,
                                comparison_out,
                                broadcast_rows.inner,
                                broadcast_rows.step_a,
                                0,
                                op,
                            )
                    elif scalar_array._storage.kind == INT:
                        if reverse:
                            _broadcast_compare_row(
                                &scalar_int,
                                <int64_t*
                                >scalar_array._storage.data + broadcast_rows.ai,
                                comparison_out,
                                broadcast_rows.inner,
                                0,
                                broadcast_rows.step_a,
                                op,
                            )
                        else:
                            _broadcast_compare_row(
                                <int64_t*
                                >scalar_array._storage.data + broadcast_rows.ai,
                                &scalar_int,
                                comparison_out,
                                broadcast_rows.inner,
                                broadcast_rows.step_a,
                                0,
                                op,
                            )
                    elif reverse:
                        _broadcast_compare_row(
                            &scalar_bool,
                            <unsigned char*
                            >scalar_array._storage.data + broadcast_rows.ai,
                            comparison_out,
                            broadcast_rows.inner,
                            0,
                            broadcast_rows.step_a,
                            op,
                        )
                    else:
                        _broadcast_compare_row(
                            <unsigned char*
                            >scalar_array._storage.data + broadcast_rows.ai,
                            &scalar_bool,
                            comparison_out,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            0,
                            op,
                        )
                    _broadcast_rows_next(&broadcast_rows)
            return result
        if (
            not options
            and not scalar_contiguous
            and scalar_array._ndim >= 1
            and scalar_array._storage.kind == INT
            and scalar_kind != FLOAT
            and op in (4, 5, 14, 16, 17)
        ):
            result = _new_array(shape, INT, False)
            if size:
                if (
                    op == 14
                    and reverse
                    and size >= 128
                    and scalar_array._ndim == 2
                    and nvarray_reflected_divide_small(
                        scalar_int,
                        <int64_t*
                        >scalar_array._storage.data + scalar_array._offset,
                        <int64_t*
                        >result._storage.data,
                        NULL,
                        scalar_array._dims[0],
                        scalar_array._dims[1],
                        scalar_array._steps[0],
                        scalar_array._steps[1],
                    )
                ):
                    return result
                _broadcast_rows_init(
                    &broadcast_rows, scalar_array, scalar_array, result, size
                )
                for row in range(broadcast_rows.rows):
                    integer_out = (
                        <int64_t*>result._storage.data + row * broadcast_rows.inner
                    )
                    if op in (16, 17):
                        _strided_scalar_shift(
                            <int64_t*>scalar_array._storage.data + broadcast_rows.ai,
                            integer_out,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            scalar_int,
                            op,
                            reverse,
                        )
                    elif reverse:
                        if op == 4:
                            _contiguous_remainder_int(
                                &scalar_int,
                                <int64_t*
                                >scalar_array._storage.data + broadcast_rows.ai,
                                integer_out,
                                broadcast_rows.inner,
                                0,
                                broadcast_rows.step_a,
                                &divide_by_zero,
                            )
                        elif op == 5:
                            _contiguous_power_int(
                                &scalar_int,
                                <int64_t*
                                >scalar_array._storage.data + broadcast_rows.ai,
                                integer_out,
                                broadcast_rows.inner,
                                0,
                                broadcast_rows.step_a,
                            )
                        else:
                            _contiguous_floor_divide_int(
                                &scalar_int,
                                <int64_t*
                                >scalar_array._storage.data + broadcast_rows.ai,
                                integer_out,
                                broadcast_rows.inner,
                                0,
                                broadcast_rows.step_a,
                                &divide_by_zero,
                                &overflow,
                            )
                    elif op == 4:
                        _contiguous_remainder_int(
                            <int64_t*>scalar_array._storage.data + broadcast_rows.ai,
                            &scalar_int,
                            integer_out,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            0,
                            &divide_by_zero,
                        )
                    elif op == 5:
                        _contiguous_power_int(
                            <int64_t*>scalar_array._storage.data + broadcast_rows.ai,
                            &scalar_int,
                            integer_out,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            0,
                        )
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t*>scalar_array._storage.data + broadcast_rows.ai,
                            &scalar_int,
                            integer_out,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            0,
                            &divide_by_zero,
                            &overflow,
                        )
                    _broadcast_rows_next(&broadcast_rows)
                if divide_by_zero:
                    name = "floor_divide" if op == 14 else "remainder"
                    warnings.warn(
                        f"divide by zero encountered in {name}",
                        RuntimeWarning,
                        stacklevel=2,
                    )
                if overflow:
                    warnings.warn(
                        "overflow encountered in floor_divide",
                        RuntimeWarning,
                        stacklevel=2,
                    )
            return result
        if (
            not options
            and not scalar_contiguous
            and scalar_array._ndim >= 1
            and scalar_array._storage.kind == FLOAT
            and op in (5, 14)
        ):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(
                    &broadcast_rows, scalar_array, scalar_array, result, size
                )
                # Select the row operation before the loop. Inlined division
                # can otherwise set exception flags on a power call.
                if op == 5:
                    scalar_float_row = _contiguous_power_float
                else:
                    scalar_float_row = _contiguous_floor_divide_float
                for row in range(broadcast_rows.rows):
                    ap = <double*>scalar_array._storage.data + broadcast_rows.ai
                    out_data = (
                        <double*>result._storage.data + row * broadcast_rows.inner
                    )
                    if reverse:
                        scalar_float_row(
                            &scalar,
                            ap,
                            out_data,
                            broadcast_rows.inner,
                            0,
                            broadcast_rows.step_a,
                        )
                    else:
                        scalar_float_row(
                            ap,
                            &scalar,
                            out_data,
                            broadcast_rows.inner,
                            broadcast_rows.step_a,
                            0,
                        )
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (
            not options
            and op == 3
            and scalar_contiguous
            and scalar_array._storage.kind == INT
        ):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _integer_scalar_true_division(
                    <int64_t*
                    >scalar_array._storage.data + scalar_array._offset,
                    <double*
                    >result._storage.data,
                    size,
                    scalar,
                    reverse,
                    &divide_by_zero,
                    &invalid,
                )
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (
            not options
            and not scalar_contiguous
            and scalar_array._ndim >= 1
            and scalar_array._storage.kind == INT
            and op == 3
        ):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(
                    &broadcast_rows, scalar_array, scalar_array, result, size
                )
                for row in range(broadcast_rows.rows):
                    out_data = (
                        <double*>result._storage.data + row * broadcast_rows.inner
                    )
                    for i in range(broadcast_rows.inner):
                        x = (
                            <double>(<int64_t*>scalar_array._storage.data)[
                                broadcast_rows.ai + i * broadcast_rows.step_a
                            ]
                        )
                        if reverse:
                            out_data[i] = _divide_with_zero(
                                scalar, x, &divide_by_zero, &invalid
                            )
                        else:
                            out_data[i] = _divide_with_zero(
                                x, scalar, &divide_by_zero, &invalid
                            )
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (
            out is not None
            and op <= 2
            and scalar_array._storage.kind == INT
            and scalar_kind != FLOAT
        ):
            if (
                size
                and output is not None
                and not output._storage.readonly
                and output._storage.kind == INT
                and output._shape == shape
                and (not scalar_contiguous or not _is_contiguous(output))
                and _strided_output_safe(scalar_array, output, size)
            ):
                _integer_scalar_rows(
                    scalar_array, output, size, <uint64_t>scalar_int, op, reverse
                )
                return output
        if (
            out is not None
            and op <= 2
            and scalar_array._storage.kind == FLOAT
            and scalar_array._ndim >= 1
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and _float_magnitude_bits(scalar) <= <uint64_t>0x7FF0000000000000
        ):
            if (
                output is not None
                and not output._storage.readonly
                and output._storage.kind == FLOAT
                and output._shape == shape
                and not _is_contiguous(output)
                and _strided_output_safe(scalar_array, output, size)
            ):
                if size:
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_output(
                        scalar_array,
                        output,
                        size,
                        scalar,
                        op,
                        reverse,
                        &divide_by_zero,
                        &invalid,
                    )
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (
            out is not None
            and op <= 2
            and scalar_array._storage.kind == FLOAT
            and scalar_array._ndim >= 1
            and not scalar_contiguous
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and _float_magnitude_bits(scalar) <= <uint64_t>0x7FF0000000000000
        ):
            if (
                output is not None
                and output._storage.kind == FLOAT
                and not output._storage.readonly
                and output._shape == shape
                and _is_contiguous(output)
                and _strided_output_safe(scalar_array, output, size)
            ):
                if size:
                    out_data = <double*>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_rows(
                        scalar_array,
                        out_data,
                        size,
                        scalar,
                        op,
                        reverse,
                        &divide_by_zero,
                        &invalid,
                    )
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (
            out is not None
            and scalar_contiguous
            and (
                (
                    scalar_array._storage.kind == INT
                    and scalar_kind != FLOAT
                    and op in (6, 7, 14, 15)
                )
                or (
                    scalar_array._storage.kind == BOOL
                    and scalar_kind == BOOL
                    and op in (6, 7, 15)
                )
                or (scalar_array._storage.kind == FLOAT and op in (4, 5))
            )
        ):
            if (
                output is not None
                and output._storage.kind == scalar_array._storage.kind
                and not output._storage.readonly
                and output._shape == shape
                and _is_contiguous(output)
            ):
                if size == 0:
                    return output
                output._require_writable()
                temporary_output = _output_needs_temporary(
                    output, scalar_array, None, size, True
                )
                if temporary_output:
                    result = _new_array(shape, output._storage.kind, False)
                else:
                    result = output
                if scalar_array._storage.kind == FLOAT:
                    out_data = <double*>result._storage.data + result._offset
                    ap = <double*>scalar_array._storage.data + scalar_array._offset
                    _begin_float_errors(&saved_errors)
                    if op == 4:
                        if reverse:
                            _contiguous_remainder_float(
                                &scalar, ap, out_data, size, 0, 1
                            )
                        else:
                            _contiguous_remainder_float(
                                ap, &scalar, out_data, size, 1, 0
                            )
                    elif reverse:
                        _contiguous_power_float(&scalar, ap, out_data, size, 0, 1)
                    else:
                        _contiguous_power_float(ap, &scalar, out_data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                elif scalar_array._storage.kind == INT:
                    integer_out = <int64_t*>result._storage.data + result._offset
                    if op == 14:
                        if reverse:
                            _contiguous_floor_divide_int(
                                &scalar_int,
                                <int64_t*
                                >scalar_array._storage.data + scalar_array._offset,
                                integer_out,
                                size,
                                0,
                                1,
                                &divide_by_zero,
                                &overflow,
                            )
                        else:
                            _contiguous_floor_divide_int(
                                <int64_t*
                                >scalar_array._storage.data + scalar_array._offset,
                                &scalar_int,
                                integer_out,
                                size,
                                1,
                                0,
                                &divide_by_zero,
                                &overflow,
                            )
                        if divide_by_zero:
                            warnings.warn(
                                "divide by zero encountered in floor_divide",
                                RuntimeWarning,
                                stacklevel=2,
                            )
                        if overflow:
                            warnings.warn(
                                "overflow encountered in floor_divide",
                                RuntimeWarning,
                                stacklevel=2,
                            )
                    else:
                        _scalar_bitwise(
                            <int64_t*>scalar_array._storage.data + scalar_array._offset,
                            integer_out,
                            size,
                            scalar_int,
                            op,
                        )
                else:
                    _scalar_bitwise(
                        <unsigned char*
                        >scalar_array._storage.data + scalar_array._offset,
                        <unsigned char*
                        >result._storage.data + result._offset,
                        size,
                        scalar_int,
                        op,
                    )
                if temporary_output:
                    memcpy(
                        <char*>output._storage.data + output._offset * _itemsize(
                            output._storage.kind
                        ),
                        result._storage.data,
                        size * _itemsize(output._storage.kind),
                    )
                return output
        if (
            out is not None
            and 8 <= op <= 13
            and not large_compare
            and scalar_contiguous
            and (
                scalar_array._storage.kind == FLOAT
                or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL)
            )
        ):
            if (
                output is not None
                and output._storage.kind == BOOL
                and output._shape == shape
                and _is_contiguous(output)
            ):
                if size == 0:
                    return output
                if not _contiguous_storage_overlaps(output, size, scalar_array, size):
                    output._require_writable()
                    if reverse:
                        if op == 8:
                            op = 12
                        elif op == 9:
                            op = 13
                        elif op == 12:
                            op = 8
                        elif op == 13:
                            op = 9
                    if scalar_array._storage.kind == FLOAT:
                        _float_scalar_compare(
                            <double*
                            >scalar_array._storage.data + scalar_array._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            scalar,
                            op,
                        )
                    elif scalar_array._storage.kind == INT:
                        _int_scalar_compare(
                            <int64_t*
                            >scalar_array._storage.data + scalar_array._offset,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            scalar_int,
                            op,
                        )
                    else:
                        scalar_bool = <unsigned char>scalar_int
                        _broadcast_compare_row(
                            <unsigned char*
                            >scalar_array._storage.data + scalar_array._offset,
                            &scalar_bool,
                            <unsigned char*
                            >output._storage.data + output._offset,
                            size,
                            1,
                            0,
                            op,
                        )
                    return output
        if (
            not options
            and op <= 2
            and scalar_array._storage.kind == INT
            and scalar_kind != FLOAT
        ):
            result = _new_array(shape, INT, False)
            if size:
                if scalar_contiguous or scalar_array._ndim == 1:
                    _integer_scalar_loop(
                        <uint64_t*
                        >scalar_array._storage.data + scalar_array._offset,
                        <uint64_t*
                        >result._storage.data,
                        size, <uint64_t>scalar_int,
                        1 if scalar_contiguous else scalar_array._steps[0],
                        op,
                        reverse,
                    )
                else:
                    _integer_scalar_rows(
                        scalar_array, result, size, <uint64_t>scalar_int, op, reverse
                    )
            return result
        if not options and op == 5 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_power_int(
                            &scalar_int,
                            <int64_t*
                            >scalar_array._storage.data + scalar_array._offset,
                            <int64_t*
                            >result._storage.data,
                            size,
                            0,
                            1,
                        )
                    else:
                        _contiguous_power_int(
                            <int64_t*>scalar_array._storage.data + scalar_array._offset,
                            &scalar_int, <int64_t*>result._storage.data,
                            size,
                            1,
                            0,
                        )
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_power_float(
                            &scalar,
                            <double*
                            >scalar_array._storage.data + scalar_array._offset,
                            <double*
                            >result._storage.data,
                            size,
                            0,
                            1,
                        )
                    else:
                        _contiguous_power_float(
                            <double*>scalar_array._storage.data + scalar_array._offset,
                            &scalar, <double*>result._storage.data,
                            size,
                            1,
                            0,
                        )
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 4 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_remainder_int(
                            &scalar_int,
                            <int64_t*
                            >scalar_array._storage.data + scalar_array._offset,
                            <int64_t*
                            >result._storage.data,
                            size,
                            0,
                            1,
                            &divide_by_zero,
                        )
                    else:
                        _contiguous_remainder_int(
                            <int64_t*>scalar_array._storage.data + scalar_array._offset,
                            &scalar_int, <int64_t*>result._storage.data,
                            size,
                            1,
                            0,
                            &divide_by_zero,
                        )
                    if divide_by_zero:
                        warnings.warn(
                            "divide by zero encountered in remainder",
                            RuntimeWarning,
                            stacklevel=2,
                        )
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_remainder_float(
                            &scalar,
                            <double*
                            >scalar_array._storage.data + scalar_array._offset,
                            <double*
                            >result._storage.data,
                            size,
                            0,
                            1,
                        )
                    else:
                        _contiguous_remainder_float(
                            <double*>scalar_array._storage.data + scalar_array._offset,
                            &scalar, <double*>result._storage.data,
                            size,
                            1,
                            0,
                        )
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 14 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_floor_divide_int(
                            &scalar_int,
                            <int64_t*
                            >scalar_array._storage.data + scalar_array._offset,
                            <int64_t*
                            >result._storage.data,
                            size,
                            0,
                            1,
                            &divide_by_zero,
                            &overflow,
                        )
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t*>scalar_array._storage.data + scalar_array._offset,
                            &scalar_int, <int64_t*>result._storage.data,
                            size,
                            1,
                            0,
                            &divide_by_zero,
                            &overflow,
                        )
                    if divide_by_zero:
                        warnings.warn(
                            "divide by zero encountered in floor_divide",
                            RuntimeWarning,
                            stacklevel=2,
                        )
                    if overflow:
                        warnings.warn(
                            "overflow encountered in floor_divide",
                            RuntimeWarning,
                            stacklevel=2,
                        )
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_floor_divide_float(
                            &scalar,
                            <double*
                            >scalar_array._storage.data + scalar_array._offset,
                            <double*
                            >result._storage.data,
                            size,
                            0,
                            1,
                        )
                    else:
                        _contiguous_floor_divide_float(
                            <double*>scalar_array._storage.data + scalar_array._offset,
                            &scalar, <double*>result._storage.data,
                            size,
                            1,
                            0,
                        )
                    _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
                return result
        if (
            not options
            and op in (16, 17)
            and scalar_array._storage.kind == INT
            and scalar_kind != FLOAT
            and scalar_contiguous
        ):
            result = _new_array(shape, INT, False)
            if size:
                _contiguous_scalar_shift(
                    <int64_t*
                    >scalar_array._storage.data + scalar_array._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    scalar_int,
                    op,
                    reverse,
                )
            return result
        if (
            not options
            and op in (6, 7, 15)
            and scalar_contiguous
            and scalar_array._storage.kind != FLOAT
            and scalar_kind != FLOAT
        ):
            kind = (
                BOOL
                if scalar_array._storage.kind == BOOL and scalar_kind == BOOL
                else INT
            )
            result = _new_array(shape, kind, False)
            if size:
                if scalar_array._storage.kind == INT:
                    _scalar_bitwise(
                        <int64_t*
                        >scalar_array._storage.data + scalar_array._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        scalar_int,
                        op,
                    )
                elif kind == BOOL:
                    _scalar_bitwise(
                        <unsigned char*
                        >scalar_array._storage.data + scalar_array._offset,
                        <unsigned char*
                        >result._storage.data,
                        size,
                        scalar_int,
                        op,
                    )
                else:
                    _scalar_bitwise(
                        <unsigned char*
                        >scalar_array._storage.data + scalar_array._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        scalar_int,
                        op,
                    )
            return result
        if (
            not options
            and op in (6, 7, 15)
            and not scalar_contiguous
            and scalar_array._storage.kind != FLOAT
            and scalar_kind != FLOAT
        ):
            kind = (
                BOOL
                if scalar_array._storage.kind == BOOL and scalar_kind == BOOL
                else INT
            )
            result = _new_array(shape, kind, False)
            _strided_bitwise_scalar(scalar_array, result, size, scalar_int, op)
            return result
        if (
            not options
            and op == 3
            and scalar_array._storage.kind == FLOAT
            and scalar_array._ndim >= 1
            and not scalar_contiguous
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double*>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(
                    scalar_array,
                    out_data,
                    size,
                    scalar,
                    op,
                    reverse,
                    &divide_by_zero,
                    &invalid,
                )
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (
            not options
            and op == 3
            and scalar_array._storage.kind == FLOAT
            and scalar_contiguous
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            if reverse:
                valid_divisors = _nonzero_divisors(
                    <double*>scalar_array._storage.data + scalar_array._offset, size
                )
            else:
                valid_divisors = _nonzero_divisors(&scalar, 1)
            if valid_divisors:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    _float_scalar_divide(
                        <double*
                        >scalar_array._storage.data + scalar_array._offset,
                        <double*
                        >result._storage.data,
                        size,
                        scalar,
                        reverse,
                    )
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if (
            not options
            and 8 <= op <= 13
            and scalar_contiguous
            and (
                scalar_array._storage.kind == FLOAT
                or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
            )
        ):
            result = _new_array(shape, BOOL, False)
            if reverse:
                if op == 8:
                    op = 12
                elif op == 9:
                    op = 13
                elif op == 12:
                    op = 8
                elif op == 13:
                    op = 9
            if scalar_array._storage.kind == FLOAT:
                _float_scalar_compare(
                    <double*
                    >scalar_array._storage.data + scalar_array._offset,
                    <unsigned char*
                    >result._storage.data,
                    size,
                    scalar,
                    op,
                )
            else:
                _int_scalar_compare(
                    <int64_t*
                    >scalar_array._storage.data + scalar_array._offset,
                    <unsigned char*
                    >result._storage.data,
                    size,
                    scalar_int,
                    op,
                )
            return result
        if (
            not options
            and op <= 2
            and scalar_array._storage.kind == FLOAT
            and scalar_contiguous
        ):
            result = _new_array(scalar_array._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _float_scalar_loop(
                    <double*
                    >scalar_array._storage.data + scalar_array._offset,
                    <double*
                    >result._storage.data,
                    size,
                    scalar,
                    op,
                    reverse,
                )
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (
            not options
            and op <= 2
            and scalar_array._storage.kind == FLOAT
            and scalar_array._ndim >= 1
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and _float_magnitude_bits(scalar) <= <uint64_t>0x7FF0000000000000
        ):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double*>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(
                    scalar_array,
                    out_data,
                    size,
                    scalar,
                    op,
                    reverse,
                    &divide_by_zero,
                    &invalid,
                )
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if reverse:
            akind, bkind = scalar_kind, b._storage.kind
        else:
            akind, bkind = a._storage.kind, scalar_kind
    else:
        a = _as_array(left)
        b = _as_array(right)
        if (
            op == 5
            and _is_scalar_input(right)
            and (a._storage.kind == FLOAT or b._storage.kind == FLOAT)
        ):
            power_mode = _scalar_power_mode(_read_double(b._storage, b._offset))
            half_power = power_mode == 5
        if (
            not options
            and op == 5
            and a._storage.kind == INT
            and b._storage.kind == INT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and not (_is_scalar_input(left) and _is_scalar_input(right))
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_power_int(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    1,
                    1,
                )
            return result
        if (
            not options
            and op == 4
            and a._storage.kind == INT
            and b._storage.kind == INT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and not (_is_scalar_input(left) and _is_scalar_input(right))
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_remainder_int(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    1,
                    1,
                    &divide_by_zero,
                )
                if divide_by_zero:
                    warnings.warn(
                        "divide by zero encountered in remainder",
                        RuntimeWarning,
                        stacklevel=2,
                    )
            return result
        if (
            not options
            and op == 14
            and a._storage.kind == b._storage.kind
            and a._storage.kind in (FLOAT, INT)
            and a._shape == b._shape
            and (
                (_is_contiguous(a) and _is_contiguous(b))
                or (a._storage.kind == INT and a._ndim == 1)
            )
            and not (_is_scalar_input(left) and _is_scalar_input(right))
        ):
            if a._storage.kind == INT:
                return _integer_array_floor_divide(a, b)
            return _float_array_floor_divide(a, b)
        if (
            not options
            and op in (16, 17)
            and a._storage.kind == INT
            and b._storage.kind == INT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            result = _contiguous_integer_bitwise(a, b, op)
            if type(left) is int and type(right) is int:
                return _scalar_result(result, True)
            return result
        if (
            not options
            and op in (6, 7, 15)
            and a._storage.kind != FLOAT
            and a._storage.kind == b._storage.kind
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            result = _contiguous_integer_bitwise(a, b, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        if (
            not options
            and op in (6, 7, 15)
            and a._storage.kind != FLOAT
            and a._storage.kind == b._storage.kind
            and a._shape == b._shape
        ):
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = _new_array(a._shape, a._storage.kind, False)
            _strided_bitwise_arrays(a, b, result, size, op)
            return result
        if (
            not options
            and 8 <= op <= 13
            and a._storage.kind == b._storage.kind
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            result = _contiguous_array_comparison(a, b, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        if (
            not options
            and 8 <= op <= 13
            and a._ndim == 2
            and a._storage.kind == b._storage.kind
            and a._shape == b._shape
        ):
            return _allocating_2d_comparison(a, b, op)
        if (
            not options
            and a._ndim == 2
            and a._shape == b._shape
            and a._storage.kind == b._storage.kind
            and (
                (a._storage.kind == INT and op <= 2)
                or (a._storage.kind == BOOL and op in (0, 2))
            )
        ):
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
        _check_output_result(output, shape, kind)
        if size == 0:
            return output
        if (
            op in (4, 5, 14)
            and akind == bkind == INT
            and scalar_array is None
            and output._ndim == 2
            and _strided_output_safe(a, output, size)
            and _strided_output_safe(b, output, size)
            and _broadcast_repeated_integer_output(
                a, b, output, size, op, &divide_by_zero, &overflow
            )
        ):
            if divide_by_zero:
                name = "floor_divide" if op == 14 else "remainder"
                warnings.warn(
                    f"divide by zero encountered in {name}",
                    RuntimeWarning,
                    stacklevel=2,
                )
            if overflow:
                warnings.warn(
                    "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
                )
            return output
    elif size == 0:
        return _new_array(shape, kind)
    float_errors = not integer and (op <= 5 or op == 14)
    if float_errors:
        _begin_float_errors(&saved_errors)
    if (
        options
        and scalar_array is None
        and op in (4, 14)
        and akind == bkind == FLOAT
        and output._ndim == 2
        and _strided_output_safe(a, output, size)
        and _strided_output_safe(b, output, size)
        and _broadcast_repeated_float_divmod_output(a, b, output, size, op)
    ):
        _finish_float_errors(&saved_errors, op, False, False)
        return output
    if (
        options
        and scalar_array is None
        and (
            op <= 3
            or 8 <= op <= 13
            or op in (6, 7, 15, 16, 17)
            or ((akind == FLOAT) != (bkind == FLOAT) and op in (4, 5, 14))
        )
    ):
        if (
            _strided_output_safe(a, output, size)
            and _strided_output_safe(b, output, size)
            and _broadcast_binary_native(a, b, output, size, op, True)
        ):
            if float_errors:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        result = _new_array(shape, kind, False)
        if _broadcast_binary_native(a, b, result, size, op, True):
            if float_errors:
                _finish_float_errors(&saved_errors, op, False, False)
            return _copy_output(result, output)
    else:
        result = _new_array(shape, kind, False)
    if (
        not options
        and scalar_array is None
        and size > 1
        and _contiguous_float_binary(a, b, result, size, op)
    ):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return result
    if (
        not options
        and scalar_array is None
        and _broadcast_binary_native(a, b, result, size, op)
    ):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if (
        scalar_array is None
        and not half_power
        and not power_mode
        and _broadcast_division_rows(a, b, result, size, op, &divide_by_zero, &overflow)
    ):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        else:
            if divide_by_zero:
                name = "floor_divide" if op == 14 else "remainder"
                warnings.warn(
                    f"divide by zero encountered in {name}",
                    RuntimeWarning,
                    stacklevel=2,
                )
            if overflow:
                warnings.warn(
                    "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
                )
        if options:
            return _copy_output(result, output)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if scalar_array is None:
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
        use_broadcast_rows = True
    for i in range(size):
        if use_broadcast_rows:
            ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
            bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
            inner_pos += 1
            if inner_pos == broadcast_rows.inner:
                inner_pos = 0
                _broadcast_rows_next(&broadcast_rows)
        if not use_broadcast_rows:
            if scalar_contiguous:
                ai = bi = scalar_array._offset + i
            elif options:
                ai = bi = _fast_broadcast_offset(scalar_array, result, i)
            else:
                ai = bi = scalar_array._linear_offset(i)
        if integer:
            ix = scalar_int if reverse else _read_int(a._storage, ai)
            iy = (
                scalar_int
                if scalar_array is not None and not reverse
                else _read_int(b._storage, bi)
            )
            if large_compare:
                if op == 8:
                    iz = relation < 0
                elif op == 9:
                    iz = relation <= 0
                elif op == 10:
                    iz = 0
                elif op == 11:
                    iz = 1
                elif op == 12:
                    iz = relation > 0
                else:
                    iz = relation >= 0
            elif op == 0:
                iz = ix + iy
            elif op == 1:
                iz = ix - iy
            elif op == 2:
                iz = ix * iy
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
            elif op == 6:
                iz = ix & iy
            elif op == 7:
                iz = ix | iy
            elif op == 14:
                if iy == 0:
                    iz = 0
                    divide_by_zero = True
                elif ix == INT64_MIN and iy == -1:
                    iz = ix
                    overflow = True
                else:
                    iz = _floor_divide_int(ix, iy)
            elif op == 15:
                iz = ix ^ iy
            elif op in (16, 17):
                iz = _shift_integer(ix, iy, op)
            elif op == 8:
                iz = ix < iy
            elif op == 9:
                iz = ix <= iy
            elif op == 10:
                iz = ix == iy
            elif op == 11:
                iz = ix != iy
            elif op == 12:
                iz = ix > iy
            else:
                iz = ix >= iy
            _write_int(result._storage, i, iz)
        else:
            x = scalar if reverse else _read_double(a._storage, ai)
            y = (
                scalar
                if scalar_array is not None and not reverse
                else _read_double(b._storage, bi)
            )
            if op == 0:
                if (
                    NVARRAY_IEEE_BINARY64
                    and _float_magnitude_bits(x) > <uint64_t>0x7FF0000000000000
                    and _float_magnitude_bits(y) > <uint64_t>0x7FF0000000000000
                ):
                    nvarray_common_commutative_arithmetic(&x, &y, &z, 1, 0, 0, op)
                else:
                    z = x + y
            elif op == 1:
                z = x - y
            elif op == 2:
                if (
                    NVARRAY_IEEE_BINARY64
                    and _float_magnitude_bits(x) > <uint64_t>0x7FF0000000000000
                    and _float_magnitude_bits(y) > <uint64_t>0x7FF0000000000000
                ):
                    nvarray_common_commutative_arithmetic(&x, &y, &z, 1, 0, 0, op)
                else:
                    z = x * y
            elif op == 3:
                if y == 0:
                    if c_isnan(x):
                        z = x
                    elif x == 0:
                        z = NAN
                        invalid = True
                    else:
                        z = c_copysign(INFINITY, x) * c_copysign(1.0, y)
                        divide_by_zero = divide_by_zero or (
                            x != INFINITY and x != -INFINITY
                        )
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
            elif op == 8:
                z = x < y
            elif op == 9:
                z = x <= y
            elif op == 10:
                z = x == y
            elif op == 11:
                z = x != y
            elif op == 12:
                z = x > y
            else:
                z = x >= y
            if kind == BOOL:
                _write_int(result._storage, i, <int64_t>z)
            else:
                _write_double(result._storage, i, z)
    if float_errors:
        _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
    else:
        if divide_by_zero:
            name = "floor_divide" if op == 14 else "remainder"
            warnings.warn(
                f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2
            )
        if overflow:
            warnings.warn(
                "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
            )
    if options:
        return _copy_output(result, output)
    return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))

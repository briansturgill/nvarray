cdef void _strided_unary(
    _comparison_type *source,
    _comparison_type *target,
    Py_ssize_t size,
    Py_ssize_t step,
    int op,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _comparison_type is int64_t:
        if size >= 16 and (step == 1 or (op == 2 and step == -1)):
            start = nvarray_integer_unary(source, target, size, op, step)
    if _comparison_type is double:
        if step == 1 and size >= 16:
            start = nvarray_float_sign_unary(source, target, size, op)
        if op == 0:
            if step == 2:
                for i in range(size):
                    target[i] = -source[2 * i]
            elif step == -2:
                for i in range(size):
                    target[i] = -source[-2 * i]
            else:
                for i in range(start, size):
                    target[i] = -source[i * step]
        elif op == 1:
            for i in range(start, size):
                target[i] = c_fabs(source[i * step])
        else:
            for i in range(start, size):
                target[i] = source[i * step]
    elif _comparison_type is int64_t:
        if op == 0:
            for i in range(start, size):
                target[i] = -source[i * step]
        elif op == 1:
            for i in range(start, size):
                target[i] = (
                    <int64_t>(-<uint64_t>source[i * step])
                    if source[i * step] < 0
                    else source[i * step]
                )
        elif op == 2:
            for i in range(start, size):
                target[i] = ~source[i * step]
        else:
            for i in range(start, size):
                target[i] = source[i * step]
    else:
        if op == 2:
            for i in range(size):
                target[i] = not source[i * step]
        else:
            for i in range(size):
                target[i] = source[i * step] != 0


cdef void _packed_unary(
    nvarray a,
    nvarray result,
    Py_ssize_t size,
    Py_ssize_t step,
    int op,
) noexcept:
    if a._storage.kind == FLOAT:
        _strided_unary(
            <double*
            >a._storage.data + a._offset,
            <double*
            >result._storage.data + result._offset,
            size,
            step,
            op,
        )
    elif a._storage.kind == INT:
        _strided_unary(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >result._storage.data + result._offset,
            size,
            step,
            op,
        )
    else:
        _strided_unary(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >result._storage.data + result._offset,
            size,
            step,
            op,
        )


cdef extern from *:
    """
    template<int Op>
    static inline double nvarray_output_unary_value(double x) noexcept {
        return Op == 0 ? -x : Op == 1 ? std::fabs(x) : x;
    }
    template<int Op>
    static inline int64_t nvarray_output_unary_value(int64_t x) noexcept {
        const uint64_t bits = static_cast<uint64_t>(x);
        if (Op == 0) return static_cast<int64_t>(UINT64_C(0) - bits);
        if (Op == 1) {
            const uint64_t sign = UINT64_C(0) - (bits >> 63);
            return static_cast<int64_t>((bits ^ sign) - sign);
        }
        return Op == 2 ? ~x : x;
    }
    template<int Op>
    static inline unsigned char nvarray_output_unary_value(unsigned char x) noexcept {
        return Op == 2 ? x == 0 : x != 0;
    }

    template<class T, int Op, int SrcStep = 0, int DstStep = 0, int Width = 0>
    static void nvarray_unary_output_rows_loop(
        const T *source, T *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t source_row, Py_ssize_t target_row,
        Py_ssize_t source_step, Py_ssize_t target_step
    ) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const T *src = source + row * source_row;
            T *dst = target + row * target_row;
            for (Py_ssize_t column = 0; column < (Width ? Width : columns); ++column)
                dst[column * (DstStep ? DstStep : target_step)] =
                    nvarray_output_unary_value<Op>(src[column * (SrcStep ? SrcStep : source_step)]);
        }
    }

    template<class T, int Op>
    static void nvarray_unary_output_rows_op(
        const T *source, T *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t source_row, Py_ssize_t target_row,
        Py_ssize_t source_step, Py_ssize_t target_step
    ) noexcept {
        if (source_step == -2 && target_step == 2 && columns == 8)
            nvarray_unary_output_rows_loop<T, Op, -2, 2, 8>(
                source, target, rows, columns, source_row, target_row, source_step, target_step);
        else if (source_step == -2 && target_step == 2)
            nvarray_unary_output_rows_loop<T, Op, -2, 2>(
                source, target, rows, columns, source_row, target_row, source_step, target_step);
        else
            nvarray_unary_output_rows_loop<T, Op>(
                source, target, rows, columns, source_row, target_row, source_step, target_step);
    }

    template<class T>
    static void nvarray_unary_output_rows(
        const T *source, T *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t source_row, Py_ssize_t target_row,
        Py_ssize_t source_step, Py_ssize_t target_step, int op
    ) noexcept {
        switch (op) {
            case 0: return nvarray_unary_output_rows_op<T, 0>(source, target, rows, columns, source_row, target_row, source_step, target_step);
            case 1: return nvarray_unary_output_rows_op<T, 1>(source, target, rows, columns, source_row, target_row, source_step, target_step);
            case 2: return nvarray_unary_output_rows_op<T, 2>(source, target, rows, columns, source_row, target_row, source_step, target_step);
            default: return nvarray_unary_output_rows_op<T, 3>(source, target, rows, columns, source_row, target_row, source_step, target_step);
        }
    }
    """
    void nvarray_unary_output_rows[T](
        const T *source,
        T *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t source_row,
        Py_ssize_t target_row,
        Py_ssize_t source_step,
        Py_ssize_t target_step,
        int op,
    ) noexcept


@cython.cdivision(True)
cdef void _strided_unary_output(
    nvarray a,
    nvarray result,
    const _comparison_type *source,
    _comparison_type *target,
    Py_ssize_t size,
    int op,
) noexcept:
    cdef _BroadcastRows rows
    cdef Py_ssize_t row, block, block_rows = 1, block_count
    cdef Py_ssize_t source_row = 0, target_row = 0
    _broadcast_rows_init(&rows, a, result, result, size)
    if rows.ndim > 1:
        block = rows.ndim - 2
        block_rows = rows.dims[block]
        source_row, target_row = rows.a_steps[block], rows.b_steps[block]
        rows.ndim -= 1
    block_count = rows.rows // block_rows
    for row in range(block_count):
        nvarray_unary_output_rows(
            source + rows.ai,
            target + rows.bi,
            block_rows,
            rows.inner,
            source_row,
            target_row,
            rows.step_a,
            rows.step_b,
            op,
        )
        if row + 1 < block_count:
            _broadcast_rows_next(&rows)


cdef object _unary(object value, int op, object out=None):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, output = None
    cdef bint options = out is not None
    cdef Py_ssize_t i, pos, size, inner, rows, row, step, last
    cdef double *source
    cdef double *target
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if (
        not options
        and op == 0
        and a._ndim == 1
        and 2 <= a._dims[0] <= 3
        and a._storage.kind == FLOAT
    ):
        result = _new_array(a._shape, FLOAT, False)
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data
        for i in range(a._dims[0]):
            target[i] = -source[i * a._steps[0]]
        return result
    if op == 2 and a._storage.kind == FLOAT:
        raise TypeError("bitwise inversion requires integer or Boolean arrays")
    if op in (0, 3) and a._storage.kind == BOOL:
        raise TypeError(
            "Boolean negation is not supported"
            if op == 0
            else "Boolean positive is not supported"
        )
    if not options and op == 3:
        return _scalar_result(_copy_array(a), _is_scalar_input(value))
    size = a._dims[0] if a._ndim == 1 else _array_size(a)
    if options:
        output = _validated_output(
            out, a._shape, a._storage.kind, _is_scalar_input(value)
        )
    if output is not None and _strided_output_safe(a, output, size):
        result = output
    else:
        result = _new_array(a._shape, a._storage.kind, False)
    cdef bint contiguous_result = result is not output or _is_contiguous(result)
    cdef bint contiguous_source = _is_contiguous(a)
    if not contiguous_result and _has_fortran_layout(a) and _has_fortran_layout(result):
        _packed_unary(a, result, size, 1, op)
        return result
    if contiguous_result and (
        contiguous_source
        or (op == 2 and a._storage.kind == INT and _is_reversed_contiguous_unary(a))
    ):
        step = 1 if contiguous_source else -1
        if size:
            _packed_unary(a, result, size, step, op)
        if options:
            return _copy_output(result, output)
        return _scalar_result(result, _is_scalar_input(value))
    if contiguous_result:
        if size:
            last = a._ndim - 1
            while last and a._dims[last] == 1:
                last -= 1
            inner, step = a._dims[last], a._steps[last]
            _collapse_inner_span(a, &last, &inner, step)
            rows = size // inner
            for row in range(rows):
                pos = a._offset if last == 0 else a._linear_offset(row * inner)
                if a._storage.kind == FLOAT:
                    _strided_unary(
                        <double*
                        >a._storage.data + pos,
                        <double*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                        op,
                    )
                elif a._storage.kind == INT:
                    _strided_unary(
                        <int64_t*
                        >a._storage.data + pos,
                        <int64_t*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                        op,
                    )
                else:
                    _strided_unary(
                        <unsigned char*
                        >a._storage.data + pos,
                        <unsigned char*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                        op,
                    )
        if options:
            return _copy_output(result, output)
        return _scalar_result(result, _is_scalar_input(value))
    if size:
        if a._storage.kind == FLOAT:
            _strided_unary_output(
                a,
                result, <double*>a._storage.data, <double*>result._storage.data,
                size,
                op,
            )
        elif a._storage.kind == INT:
            _strided_unary_output(
                a,
                result, <int64_t*>a._storage.data, <int64_t*>result._storage.data,
                size,
                op,
            )
        else:
            _strided_unary_output(
                a,
                result,
                <unsigned char*
                >a._storage.data,
                <unsigned char*
                >result._storage.data,
                size,
                op,
            )
    if options:
        return _copy_output(result, output)
    return _scalar_result(result, _is_scalar_input(value))

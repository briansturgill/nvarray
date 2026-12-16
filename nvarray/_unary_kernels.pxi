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


cdef object _unary(object value, int op, object out=None):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, output = None
    cdef bint options = out is not None
    cdef Py_ssize_t i, pos, size, inner, rows, row, step
    cdef double x
    cdef double *source
    cdef double *target
    cdef int64_t ix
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
    if contiguous_result and (
        contiguous_source or (
            op == 2 and a._storage.kind == INT and _is_reversed_contiguous_unary(a)
        )
    ):
        step = 1 if contiguous_source else -1
        if size:
            if a._storage.kind == FLOAT:
                _strided_unary(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >result._storage.data + result._offset,
                    size,
                    1,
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
                    1,
                    op,
                )
        if options:
            return _copy_output(result, output)
        return _scalar_result(result, _is_scalar_input(value))
    if contiguous_result:
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                pos = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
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
    for i in range(size):
        pos = a._linear_offset(i)
        if a._storage.kind == FLOAT:
            x = _read_double(a._storage, pos)
            _write_double(
                result._storage,
                result._linear_offset(i),
                -x if op == 0 else c_fabs(x) if op == 1 else x,
            )
        else:
            ix = _read_int(a._storage, pos)
            if op == 0:
                ix = -ix
            elif op == 1:
                ix = -ix if ix < 0 else ix
            elif op == 2:
                if a._storage.kind == BOOL:
                    ix = not ix
                else:
                    ix = ~ix
            _write_int(result._storage, result._linear_offset(i), ix)
    if options:
        return _copy_output(result, output)
    return _scalar_result(result, _is_scalar_input(value))

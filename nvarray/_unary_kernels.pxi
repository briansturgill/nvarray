cdef void _strided_unary(_comparison_type *source, _comparison_type *target,
                         Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    if _comparison_type is double:
        for i in range(size): target[i] = -source[i * step]
    elif _comparison_type is int64_t:
        if op == 0:
            for i in range(size): target[i] = -source[i * step]
        else:
            for i in range(size): target[i] = ~source[i * step]
    else:
        for i in range(size): target[i] = not source[i * step]


cdef object _unary(object value, int op, object out=None, object where=True):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, mask = None, output = None
    cdef bint options = out is not None or where is not True
    cdef Py_ssize_t i, pos, size, inner, rows, row, step
    cdef double x
    cdef double *source
    cdef double *target
    cdef int64_t ix
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if (not options and op == 0 and a._ndim == 1
            and 2 <= a._dims[0] <= 3 and a._storage.kind == FLOAT):
        result = _new_array(a._shape, FLOAT, False)
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        for i in range(a._dims[0]):
            target[i] = -source[i * a._steps[0]]
        return result
    if op == 2 and a._storage.kind == FLOAT:
        raise TypeError("bitwise inversion requires integer or Boolean arrays")
    if op in (0, 3) and a._storage.kind == BOOL:
        raise TypeError("Boolean negation is not supported" if op == 0
                        else "Boolean positive is not supported")
    if not options and op == 3:
        return _scalar_result(_copy_array(a), _is_scalar_input(value))
    if not options and op in (0, 2) and _is_contiguous(a):
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        result = _new_array(a._shape, a._storage.kind, False)
        if size:
            if a._storage.kind == FLOAT:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                for i in range(size): target[i] = -source[i]
            elif a._storage.kind == INT:
                int_source = <int64_t *>a._storage.data + a._offset
                int_target = <int64_t *>result._storage.data
                if op == 0:
                    for i in range(size): int_target[i] = -int_source[i]
                else:
                    for i in range(size): int_target[i] = ~int_source[i]
            else:
                bool_source = <unsigned char *>a._storage.data + a._offset
                bool_target = <unsigned char *>result._storage.data
                for i in range(size): bool_target[i] = not bool_source[i]
        return _scalar_result(result, _is_scalar_input(value))
    if not options and op in (0, 2):
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        result = _new_array(a._shape, a._storage.kind, False)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                pos = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if a._storage.kind == FLOAT:
                    _strided_unary(<double *>a._storage.data + pos,
                                   <double *>result._storage.data + row * inner, inner, step, op)
                elif a._storage.kind == INT:
                    _strided_unary(<int64_t *>a._storage.data + pos,
                                   <int64_t *>result._storage.data + row * inner, inner, step, op)
                else:
                    _strided_unary(<unsigned char *>a._storage.data + pos,
                                   <unsigned char *>result._storage.data + row * inner, inner, step, op)
        return _scalar_result(result, _is_scalar_input(value))
    if options:
        result, mask, output = _elementwise_options(a._shape, a._storage.kind, out, where)
    else:
        result = _new_array(a._shape, a._storage.kind)
    size = _shape_size(result._shape)
    for i in range(size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        pos = _fast_broadcast_offset(a, result, i) if options else a._linear_offset(i)
        if a._storage.kind == FLOAT:
            x = _read_double(a._storage, pos)
            _write_double(result._storage, i, -x if op == 0 else c_fabs(x) if op == 1 else x)
        else:
            ix = _read_int(a._storage, pos)
            if op == 0: ix = -ix
            elif op == 1: ix = -ix if ix < 0 else ix
            elif op == 2:
                if a._storage.kind == BOOL: ix = not ix
                else: ix = ~ix
            _write_int(result._storage, i, ix)
    if options:
        return _elementwise_output(result, mask, output)
    return _scalar_result(result, _is_scalar_input(value))



@cython.cdivision(True)
cdef bint _inplace_float_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef double scalar = 0.0
    cdef double *out
    cdef double *rhs
    if a._storage.kind != FLOAT or not _is_contiguous(a):
        return False
    if type(value) is int:
        scalar = <double>PyLong_AsLongLong(value)
    elif type(value) is float:
        scalar = PyFloat_AsDouble(value)
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if (b._storage.kind != FLOAT or a._shape != b._shape or not _is_contiguous(b)
                or (a._storage is b._storage and a._offset != b._offset)):
            return False
    else:
        return False
    size = _shape_size(a._shape)
    if size == 0:
        return True
    if (b is not None and (a._storage.has_buffer or b._storage.has_buffer)
            and <double *>a._storage.data + a._offset != <double *>b._storage.data + b._offset
            and _contiguous_storage_overlaps(a, size, b, size)):
        return False
    out = <double *>a._storage.data + a._offset
    if b is None:
        if op == 3 and scalar == 0:
            return False
        if op == 0:
            for i in range(size): out[i] += scalar
        elif op == 1:
            for i in range(size): out[i] -= scalar
        elif op == 2:
            for i in range(size): out[i] *= scalar
        else:
            for i in range(size): out[i] /= scalar
    else:
        rhs = <double *>b._storage.data + b._offset
        if op == 3:
            for i in range(size):
                if rhs[i] == 0:
                    return False
        if op == 0:
            for i in range(size): out[i] += rhs[i]
        elif op == 1:
            for i in range(size): out[i] -= rhs[i]
        elif op == 2:
            for i in range(size): out[i] *= rhs[i]
        else:
            for i in range(size): out[i] /= rhs[i]
    return True


cdef bint _inplace_integer_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef uint64_t scalar = 0
    cdef uint64_t *out
    cdef uint64_t *rhs
    cdef unsigned char *bool_out
    cdef unsigned char *bool_rhs
    if (a._storage.kind == FLOAT or not _is_contiguous(a)
            or (a._storage.kind == BOOL and op == 1)):
        return False
    if type(value) is int and a._storage.kind == INT:
        scalar = <uint64_t>PyLong_AsLongLong(value)
    elif type(value) is bool:
        scalar = value is True
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if (b._storage.kind != a._storage.kind or a._shape != b._shape or not _is_contiguous(b)
                or (a._storage is b._storage and a._offset != b._offset)):
            return False
    else:
        return False
    size = _shape_size(a._shape)
    if size == 0:
        return True
    if (b is not None and (a._storage.has_buffer or b._storage.has_buffer)
            and (<char *>a._storage.data + a._offset * _itemsize(a._storage.kind)
                 != <char *>b._storage.data + b._offset * _itemsize(b._storage.kind))
            and _contiguous_storage_overlaps(a, size, b, size)):
        return False
    if a._storage.kind == INT:
        out = <uint64_t *>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size): out[i] += scalar
            elif op == 1:
                for i in range(size): out[i] -= scalar
            else:
                for i in range(size): out[i] *= scalar
        else:
            rhs = <uint64_t *>b._storage.data + b._offset
            if op == 0:
                for i in range(size): out[i] += rhs[i]
            elif op == 1:
                for i in range(size): out[i] -= rhs[i]
            else:
                for i in range(size): out[i] *= rhs[i]
    else:
        bool_out = <unsigned char *>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size): bool_out[i] = bool_out[i] != 0 or scalar != 0
            else:
                for i in range(size): bool_out[i] = bool_out[i] != 0 and scalar != 0
        else:
            bool_rhs = <unsigned char *>b._storage.data + b._offset
            if op == 0:
                for i in range(size): bool_out[i] = bool_out[i] != 0 or bool_rhs[i] != 0
            else:
                for i in range(size): bool_out[i] = bool_out[i] != 0 and bool_rhs[i] != 0
    return True


cdef bint _inplace_integer_scalar(nvarray a, object value, int op) except -1:
    cdef Py_ssize_t i, size
    cdef int64_t scalar
    cdef int64_t *data
    cdef uint64_t *unsigned_data
    cdef volatile double scalar_float
    if a._storage.kind != INT or not _is_contiguous(a) or type(value) not in (int, bool):
        return False
    scalar = PyLong_AsLongLong(value)
    scalar_float = <double>scalar
    size = _shape_size(a._shape)
    if not size:
        return True
    data = <int64_t *>a._storage.data + a._offset
    if op == 5:
        if scalar < 0:
            raise ValueError("integers to negative powers are not supported")
        if scalar == 2:
            unsigned_data = <uint64_t *>data
            for i in range(size):
                unsigned_data[i] *= unsigned_data[i]
        else:
            _contiguous_power_int(data, &scalar, data, size, 1, 0)
    elif op in (6, 7, 15):
        _scalar_bitwise(data, data, size, scalar, op)
    else:
        _contiguous_scalar_shift(data, data, size, scalar, op, False)
    return True


cdef void _float_scalar_loop(double *source, double *out, Py_ssize_t size,
                             double scalar, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 0:
            for i in range(size): out[i] = scalar + source[i]
        elif op == 1:
            for i in range(size): out[i] = scalar - source[i]
        else:
            for i in range(size): out[i] = scalar * source[i]
    else:
        if op == 0:
            for i in range(size): out[i] = source[i] + scalar
        elif op == 1:
            for i in range(size): out[i] = source[i] - scalar
        else:
            for i in range(size): out[i] = source[i] * scalar


cdef void _integer_scalar_loop(uint64_t *source, uint64_t *out, Py_ssize_t size,
                               uint64_t scalar, Py_ssize_t step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        for i in range(size): out[i] = source[i * step] + scalar
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = scalar - source[i * step]
        else:
            for i in range(size): out[i] = source[i * step] - scalar
    else:
        for i in range(size): out[i] = source[i * step] * scalar


cdef void _integer_scalar_rows(nvarray source, nvarray output, Py_ssize_t size,
                               uint64_t scalar, int op, bint reverse) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, source_step, output_step
    cdef uint64_t *src
    cdef uint64_t *dst
    if not size:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    source_step = source._steps[axis]
    output_step = output._steps[axis]
    for row in range(rows):
        src = <uint64_t *>source._storage.data + source._linear_offset(row * inner)
        dst = <uint64_t *>output._storage.data + output._linear_offset(row * inner)
        if output_step == 1:
            _integer_scalar_loop(src, dst, inner, scalar, source_step, op, reverse)
        elif op == 0:
            for i in range(inner): dst[i * output_step] = src[i * source_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner): dst[i * output_step] = scalar - src[i * source_step]
            else:
                for i in range(inner): dst[i * output_step] = src[i * source_step] - scalar
        else:
            for i in range(inner): dst[i * output_step] = src[i * source_step] * scalar


cdef void _float_scalar_compare(double *source, unsigned char *out, Py_ssize_t size,
                                double scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size): out[i] = source[i] < scalar
    elif op == 9:
        for i in range(size): out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(size): out[i] = source[i] == scalar
    elif op == 11:
        for i in range(size): out[i] = source[i] != scalar
    elif op == 12:
        for i in range(size): out[i] = source[i] > scalar
    else:
        for i in range(size): out[i] = source[i] >= scalar


cdef void _int_scalar_compare(int64_t *source, unsigned char *out, Py_ssize_t size,
                              int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size): out[i] = source[i] < scalar
    elif op == 9:
        for i in range(size): out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(size): out[i] = source[i] == scalar
    elif op == 11:
        for i in range(size): out[i] = source[i] != scalar
    elif op == 12:
        for i in range(size): out[i] = source[i] > scalar
    else:
        for i in range(size): out[i] = source[i] >= scalar


ctypedef fused _comparison_type:
    double
    int64_t
    unsigned char


cdef void _array_compare(_comparison_type *left, _comparison_type *right,
                         unsigned char *out, Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i, start = 0
    if _comparison_type is double:
        start = nvarray_double_compare(left, right, out, size, op)
    if op == 8:
        for i in range(start, size): out[i] = _numeric_value(left[i]) < _numeric_value(right[i])
    elif op == 9:
        for i in range(start, size): out[i] = _numeric_value(left[i]) <= _numeric_value(right[i])
    elif op == 10:
        for i in range(start, size): out[i] = _numeric_value(left[i]) == _numeric_value(right[i])
    elif op == 11:
        for i in range(start, size): out[i] = _numeric_value(left[i]) != _numeric_value(right[i])
    elif op == 12:
        for i in range(start, size): out[i] = _numeric_value(left[i]) > _numeric_value(right[i])
    else:
        for i in range(start, size): out[i] = _numeric_value(left[i]) >= _numeric_value(right[i])


ctypedef fused _bitwise_type:
    int64_t
    unsigned char


ctypedef fused _bitwise_result_type:
    int64_t
    unsigned char


@cython.cdivision(True)
cdef inline int64_t _shift_integer(int64_t value, int64_t count, int op) noexcept:
    if op == 16:
        if count < 0 or count >= 64:
            return 0
        return <int64_t>(<uint64_t>value << count)
    if count < 0 or count >= 63:
        return -1 if value < 0 else 0
    if value >= 0:
        return value >> count
    return ~((~value) >> count)


cdef void _masked_float_arithmetic(double *left, double *right, double *out,
                                   unsigned char *mask, Py_ssize_t size, int op,
                                   Py_ssize_t left_step, Py_ssize_t right_step,
                                   Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    cdef volatile double x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = left[i * left_step], right[i * right_step]
            if op == 0: out[i] = x + y
            elif op == 1: out[i] = x - y
            else: out[i] = x * y


cdef void _masked_integer_arithmetic(uint64_t *left, uint64_t *right, uint64_t *out,
                                     unsigned char *mask, Py_ssize_t size, int op,
                                     Py_ssize_t left_step, Py_ssize_t right_step,
                                     Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = left[i * left_step], right[i * right_step]
            if op == 0: out[i] = x + y
            elif op == 1: out[i] = x - y
            elif op == 2: out[i] = x * y
            elif op == 6: out[i] = x & y
            elif op == 7: out[i] = x | y
            elif op == 15: out[i] = x ^ y
            else: out[i] = <uint64_t>_shift_integer(<int64_t>x, <int64_t>y, op)


cdef void _masked_boolean_arithmetic(unsigned char *left, unsigned char *right,
                                     unsigned char *out, unsigned char *mask,
                                     Py_ssize_t size, int op, Py_ssize_t left_step,
                                     Py_ssize_t right_step, Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        if mask[i * mask_step]:
            if op in (0, 7): out[i] = _numeric_value(left[i * left_step]) | _numeric_value(right[i * right_step])
            elif op in (2, 6): out[i] = _numeric_value(left[i * left_step]) & _numeric_value(right[i * right_step])
            else: out[i] = _numeric_value(left[i * left_step]) ^ _numeric_value(right[i * right_step])


cdef void _masked_compare(_comparison_type *left, _comparison_type *right,
                          unsigned char *out, unsigned char *mask,
                          Py_ssize_t size, int op, Py_ssize_t left_step,
                          Py_ssize_t right_step, Py_ssize_t mask_step,
                          Py_ssize_t output_step) noexcept:
    cdef Py_ssize_t i
    cdef volatile _comparison_type x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = _numeric_value(left[i * left_step]), _numeric_value(right[i * right_step])
            if op == 8: out[i * output_step] = x < y
            elif op == 9: out[i * output_step] = x <= y
            elif op == 10: out[i * output_step] = x == y
            elif op == 11: out[i * output_step] = x != y
            elif op == 12: out[i * output_step] = x > y
            else: out[i * output_step] = x >= y


cdef void _contiguous_shift(int64_t *left, int64_t *right, int64_t *out,
                            Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i, start = 0
    if size >= 16:
        start = nvarray_shift_neon(left, right, out, size, op)
    if op == 16:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 16)
    else:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 17)


cdef void _strided_scalar_shift(int64_t *source, int64_t *out,
                                Py_ssize_t size, Py_ssize_t step,
                                int64_t scalar, int op, bint reverse) noexcept:
    cdef Py_ssize_t i, start = 0
    if reverse:
        if size >= 16:
            start = nvarray_reflected_shift_neon(source, out, size, step, scalar, op)
        if op == 16:
            for i in range(start, size): out[i] = _shift_integer(scalar, source[i * step], 16)
        else:
            for i in range(start, size): out[i] = _shift_integer(scalar, source[i * step], 17)
    elif op == 16:
        for i in range(size): out[i] = _shift_integer(source[i * step], scalar, 16)
    else:
        for i in range(size): out[i] = _shift_integer(source[i * step], scalar, 17)


cdef void _contiguous_scalar_shift(int64_t *source, int64_t *out,
                                   Py_ssize_t size, int64_t scalar,
                                   int op, bint reverse) noexcept:
    _strided_scalar_shift(source, out, size, 1, scalar, op, reverse)


cdef void _array_bitwise(_bitwise_type *left, _bitwise_type *right,
                         _bitwise_type *out, Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i
    if op == 6:
        for i in range(size): out[i] = _numeric_value(left[i]) & _numeric_value(right[i])
    elif op == 7:
        for i in range(size): out[i] = _numeric_value(left[i]) | _numeric_value(right[i])
    else:
        for i in range(size): out[i] = _numeric_value(left[i]) ^ _numeric_value(right[i])


cdef void _scalar_bitwise(_bitwise_type *source, _bitwise_result_type *out,
                          Py_ssize_t size, int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 6:
        for i in range(size): out[i] = _numeric_value(source[i]) & scalar
    elif op == 7:
        for i in range(size): out[i] = _numeric_value(source[i]) | scalar
    else:
        for i in range(size): out[i] = _numeric_value(source[i]) ^ scalar


cdef void _strided_array_bitwise(_bitwise_type *left, _bitwise_type *right,
                                 _bitwise_type *out, Py_ssize_t size,
                                 Py_ssize_t left_step, Py_ssize_t right_step,
                                 int op) noexcept:
    cdef Py_ssize_t i
    if left_step == 1 and right_step == 1:
        _array_bitwise(left, right, out, size, op)
    elif left_step == 0 and right_step == 1:
        _scalar_bitwise(right, out, size, _numeric_value(left[0]), op)
    elif left_step == 1 and right_step == 0:
        _scalar_bitwise(left, out, size, _numeric_value(right[0]), op)
    elif left_step == 2 and right_step == 2:
        if op == 6:
            for i in range(size): out[i] = _numeric_value(left[i * 2]) & _numeric_value(right[i * 2])
        elif op == 7:
            for i in range(size): out[i] = _numeric_value(left[i * 2]) | _numeric_value(right[i * 2])
        else:
            for i in range(size): out[i] = _numeric_value(left[i * 2]) ^ _numeric_value(right[i * 2])
    elif left_step == -1 and right_step == -1:
        if op == 6:
            for i in range(size): out[i] = _numeric_value(left[-i]) & _numeric_value(right[-i])
        elif op == 7:
            for i in range(size): out[i] = _numeric_value(left[-i]) | _numeric_value(right[-i])
        else:
            for i in range(size): out[i] = _numeric_value(left[-i]) ^ _numeric_value(right[-i])
    elif op == 6:
        for i in range(size): out[i] = _numeric_value(left[i * left_step]) & _numeric_value(right[i * right_step])
    elif op == 7:
        for i in range(size): out[i] = _numeric_value(left[i * left_step]) | _numeric_value(right[i * right_step])
    else:
        for i in range(size): out[i] = _numeric_value(left[i * left_step]) ^ _numeric_value(right[i * right_step])


cdef void _mixed_bitwise(int64_t *integers, unsigned char *booleans, int64_t *out,
                         Py_ssize_t size, Py_ssize_t int_step, Py_ssize_t bool_step,
                         int op) noexcept:
    cdef Py_ssize_t i
    if int_step == 1 and bool_step == 1:
        if op == 6:
            for i in range(size): out[i] = integers[i] & _numeric_value(booleans[i])
        elif op == 7:
            for i in range(size): out[i] = integers[i] | _numeric_value(booleans[i])
        else:
            for i in range(size): out[i] = integers[i] ^ _numeric_value(booleans[i])
    elif int_step == 1 and bool_step == 0:
        _scalar_bitwise(integers, out, size, _numeric_value(booleans[0]), op)
    elif int_step == 0 and bool_step == 1:
        _scalar_bitwise(booleans, out, size, integers[0], op)
    elif op == 6:
        for i in range(size): out[i] = integers[i * int_step] & _numeric_value(booleans[i * bool_step])
    elif op == 7:
        for i in range(size): out[i] = integers[i * int_step] | _numeric_value(booleans[i * bool_step])
    else:
        for i in range(size): out[i] = integers[i * int_step] ^ _numeric_value(booleans[i * bool_step])


cdef bint _direct_output_layout(nvarray output) noexcept:
    return (_is_contiguous(output)
            or (output._ndim == 1 and output._steps[0] != 0)
            or (output._ndim == 2 and output._steps[1] > 0
                and output._steps[0] > 0
                and output._steps[0] // output._steps[1] >= output._dims[1]))


cdef struct _BroadcastRows:
    Py_ssize_t inner, rows, ai, bi, step_a, step_b, ndim
    Py_ssize_t coordinates[4]
    Py_ssize_t a_steps[4]
    Py_ssize_t b_steps[4]
    Py_ssize_t dims[4]


cdef void _broadcast_rows_init(_BroadcastRows *it, nvarray a, nvarray b,
                               nvarray result, Py_ssize_t size) noexcept:
    cdef Py_ssize_t axis, source_axis
    it.inner = result._dims[result._ndim - 1]
    it.rows = size // it.inner if size else 0
    it.step_a = a._steps[a._ndim - 1] if a._dims[a._ndim - 1] != 1 else 0
    it.step_b = b._steps[b._ndim - 1] if b._dims[b._ndim - 1] != 1 else 0
    it.ai, it.bi, it.ndim = a._offset, b._offset, result._ndim
    for axis in range(result._ndim - 1):
        it.coordinates[axis] = 0
        it.dims[axis] = result._dims[axis]
        source_axis = axis - (result._ndim - a._ndim)
        it.a_steps[axis] = (a._steps[source_axis]
                            if source_axis >= 0 and a._dims[source_axis] != 1 else 0)
        source_axis = axis - (result._ndim - b._ndim)
        it.b_steps[axis] = (b._steps[source_axis]
                            if source_axis >= 0 and b._dims[source_axis] != 1 else 0)


cdef inline void _broadcast_rows_next(_BroadcastRows *it) noexcept:
    cdef Py_ssize_t axis
    # Advance the outer coordinates without per-row division.
    for axis in range(it.ndim - 2, -1, -1):
        it.coordinates[axis] += 1
        it.ai += it.a_steps[axis]
        it.bi += it.b_steps[axis]
        if it.coordinates[axis] < it.dims[axis]:
            break
        it.coordinates[axis] = 0
        it.ai -= it.dims[axis] * it.a_steps[axis]
        it.bi -= it.dims[axis] * it.b_steps[axis]


cdef void _broadcast_bitwise_arrays(nvarray a, nvarray b, nvarray result,
                                    Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t row
    cdef _BroadcastRows it
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT and b._storage.kind == INT:
            _strided_array_bitwise(<int64_t *>a._storage.data + it.ai,
                                   <int64_t *>b._storage.data + it.bi,
                                   <int64_t *>result._storage.data + row * it.inner,
                                   it.inner, it.step_a, it.step_b, op)
        elif a._storage.kind == BOOL and b._storage.kind == BOOL:
            _strided_array_bitwise(<unsigned char *>a._storage.data + it.ai,
                                   <unsigned char *>b._storage.data + it.bi,
                                   <unsigned char *>result._storage.data + row * it.inner,
                                   it.inner, it.step_a, it.step_b, op)
        elif a._storage.kind == INT:
            _mixed_bitwise(<int64_t *>a._storage.data + it.ai,
                           <unsigned char *>b._storage.data + it.bi,
                           <int64_t *>result._storage.data + row * it.inner,
                           it.inner, it.step_a, it.step_b, op)
        else:
            _mixed_bitwise(<int64_t *>b._storage.data + it.bi,
                           <unsigned char *>a._storage.data + it.ai,
                           <int64_t *>result._storage.data + row * it.inner,
                           it.inner, it.step_b, it.step_a, op)
        _broadcast_rows_next(&it)


cdef void _strided_scalar_bitwise(_bitwise_type *source, _bitwise_result_type *out,
                                  Py_ssize_t size, Py_ssize_t step,
                                  int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        if op == 6:
            for i in range(size): out[i] = _numeric_value(source[i]) & scalar
        elif op == 7:
            for i in range(size): out[i] = _numeric_value(source[i]) | scalar
        else:
            for i in range(size): out[i] = _numeric_value(source[i]) ^ scalar
    elif step == 2:
        if op == 6:
            for i in range(size): out[i] = _numeric_value(source[i * 2]) & scalar
        elif op == 7:
            for i in range(size): out[i] = _numeric_value(source[i * 2]) | scalar
        else:
            for i in range(size): out[i] = _numeric_value(source[i * 2]) ^ scalar
    elif step == -1:
        if op == 6:
            for i in range(size): out[i] = _numeric_value(source[-i]) & scalar
        elif op == 7:
            for i in range(size): out[i] = _numeric_value(source[-i]) | scalar
        else:
            for i in range(size): out[i] = _numeric_value(source[-i]) ^ scalar
    elif op == 6:
        for i in range(size): out[i] = _numeric_value(source[i * step]) & scalar
    elif op == 7:
        for i in range(size): out[i] = _numeric_value(source[i * step]) | scalar
    else:
        for i in range(size): out[i] = _numeric_value(source[i * step]) ^ scalar


cdef void _strided_bitwise_arrays(nvarray a, nvarray b, nvarray result,
                                  Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t inner, row, rows, ai, bi, step_a, step_b
    if size == 0:
        return
    inner = a._dims[a._ndim - 1]
    rows = size // inner
    step_a = a._steps[a._ndim - 1]
    step_b = b._steps[b._ndim - 1]
    for row in range(rows):
        ai = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        bi = b._offset if b._ndim == 1 else b._linear_offset(row * inner)
        if a._storage.kind == INT:
            _strided_array_bitwise(<int64_t *>a._storage.data + ai,
                                   <int64_t *>b._storage.data + bi,
                                   <int64_t *>result._storage.data + row * inner,
                                   inner, step_a, step_b, op)
        else:
            _strided_array_bitwise(<unsigned char *>a._storage.data + ai,
                                   <unsigned char *>b._storage.data + bi,
                                   <unsigned char *>result._storage.data + row * inner,
                                   inner, step_a, step_b, op)


cdef void _strided_bitwise_scalar(nvarray a, nvarray result, Py_ssize_t size,
                                  int64_t scalar, int op) noexcept:
    cdef Py_ssize_t inner, row, rows, offset, step
    if size == 0:
        return
    inner = a._dims[a._ndim - 1]
    rows = size // inner
    step = a._steps[a._ndim - 1]
    for row in range(rows):
        offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        if a._storage.kind == INT:
            _strided_scalar_bitwise(<int64_t *>a._storage.data + offset,
                                    <int64_t *>result._storage.data + row * inner,
                                    inner, step, scalar, op)
        elif result._storage.kind == BOOL:
            _strided_scalar_bitwise(<unsigned char *>a._storage.data + offset,
                                    <unsigned char *>result._storage.data + row * inner,
                                    inner, step, scalar, op)
        else:
            _strided_scalar_bitwise(<unsigned char *>a._storage.data + offset,
                                    <int64_t *>result._storage.data + row * inner,
                                    inner, step, scalar, op)


cdef bint _nonzero_divisors(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i, start = nvarray_nonzero_divisors_neon(values, size)
    cdef uint64_t bits, zero = 0
    if start < 0:
        return False
    for i in range(start, size):
        memcpy(&bits, values + i, sizeof(bits))
        zero |= <uint64_t>((bits & <uint64_t>0x7fffffffffffffff) == 0)
    return zero == 0


cdef bint _nonzero_strided_divisors(double *values, Py_ssize_t size,
                                     Py_ssize_t step) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef uint64_t bits, zero = 0
    if step == 1:
        return _nonzero_divisors(values, size)
    if step == 0:
        return _nonzero_divisors(values, 1)
    if step in (-2, 2):
        start = nvarray_nonzero_strided_neon(values, size, step)
        if start < 0:
            return False
    for i in range(start, size):
        memcpy(&bits, values + i * step, sizeof(bits))
        zero |= <uint64_t>((bits & <uint64_t>0x7fffffffffffffff) == 0)
    return zero == 0


cdef inline uint64_t _float_magnitude_bits(double value) noexcept:
    cdef uint64_t bits
    memcpy(&bits, &value, sizeof(bits))
    return bits & <uint64_t>0x7fffffffffffffff


cdef inline bint _small_float_safe(double value) noexcept:
    cdef double limit = 1e150
    return _float_magnitude_bits(value) <= _float_magnitude_bits(limit)


cdef bint _small_float_array_safe(double *data, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t unsafe = 0, limit = _float_magnitude_bits(1e150)
    for i in range(size):
        unsafe |= _float_magnitude_bits(data[i]) > limit
    return unsafe == 0


cdef bint _small_float_norm(nvarray vector, double *values, double *length) noexcept:
    cdef Py_ssize_t i, n = vector._dims[0]
    cdef double total = 0.0
    cdef volatile double square
    if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
            or vector._ndim != 1 or n < 2 or n > 3 or vector._storage.kind != FLOAT):
        return False
    for i in range(n):
        values[i] = (<double *>vector._storage.data)[vector._offset + i * vector._steps[0]]
        if not _small_float_safe(values[i]):
            return False
    for i in range(n):
        square = values[i] * values[i]
        total += square
    length[0] = c_sqrt(total)
    return True


@cython.cdivision(True)
cdef object _small_float_binary(nvarray a, object other, int op, bint reverse):
    cdef nvarray b
    cdef Py_ssize_t i, n = a._dims[0]
    cdef double av[3]
    cdef double bv[3]
    cdef double minimum = 1e-150
    cdef double *out
    cdef nvarray result
    cdef PyObject *item
    cdef bint tuple_operand = type(other) is tuple
    cdef bint scalar_operand = type(other) is float
    if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
            or a._ndim != 1 or n < 2 or n > 3 or a._storage.kind != FLOAT):
        return None
    if tuple_operand:
        if len(other) != n:
            return None
    elif not scalar_operand:
        if not isinstance(other, nvarray):
            return None
        b = other
        if b._ndim != 1 or b._dims[0] != n or b._storage.kind != FLOAT:
            return None
    for i in range(n):
        av[i] = (<double *>a._storage.data)[a._offset + i * a._steps[0]]
        if tuple_operand:
            # The exact tuple owns each borrowed item for the duration of this loop.
            item = PyTuple_GET_ITEM(other, i)
            if not PyFloat_CheckExact(<object>item):
                return None
            bv[i] = PyFloat_AS_DOUBLE(<object>item)
        elif scalar_operand:
            bv[i] = PyFloat_AS_DOUBLE(other)
        else:
            bv[i] = (<double *>b._storage.data)[b._offset + i * b._steps[0]]
        if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
            return None
        if (op == 3 and _float_magnitude_bits(av[i] if reverse else bv[i])
                < _float_magnitude_bits(minimum)):
            return None
    result = _new_array(a._shape, FLOAT, False)
    out = <double *>result._storage.data
    for i in range(n):
        if op == 0: out[i] = av[i] + bv[i]
        elif op == 1: out[i] = bv[i] - av[i] if reverse else av[i] - bv[i]
        elif op == 2: out[i] = av[i] * bv[i]
        else: out[i] = bv[i] / av[i] if reverse else av[i] / bv[i]
    return result


@cython.cdivision(True)
cdef void _float_scalar_divide(double *source, double *out, Py_ssize_t size,
                               double scalar, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        for i in range(size): out[i] = scalar / source[i]
    else:
        for i in range(size): out[i] = source[i] / scalar


@cython.cdivision(True)
cdef void _float_array_divide(double *left, double *right, double *out,
                              Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_divide_neon(left, right, out, size)
    for i in range(i, size):
        out[i] = left[i] / right[i]


@cython.cdivision(True)
cdef bint _contiguous_float_binary(nvarray a, nvarray b, nvarray result,
                                   Py_ssize_t size, int op) except -1:
    cdef bint a_scalar, b_scalar
    cdef double *ap
    cdef double *bp
    cdef double *out = <double *>result._storage.data
    cdef double scalar
    cdef Py_ssize_t i
    if op > 3 or result._storage.kind != FLOAT:
        return False
    a_scalar = _shape_size(a._shape) == 1
    b_scalar = _shape_size(b._shape) == 1
    if not a_scalar and (a._storage.kind != FLOAT or a._shape != result._shape or not _is_contiguous(a)):
        return False
    if not b_scalar and (b._storage.kind != FLOAT or b._shape != result._shape or not _is_contiguous(b)):
        return False
    if a_scalar:
        scalar = _read_double(a._storage, a._offset)
        bp = <double *>b._storage.data + b._offset
        if op == 3:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(bp, size)):
                return False
            _float_scalar_divide(bp, out, size, scalar, True)
        else:
            _float_scalar_loop(bp, out, size, scalar, op, True)
    elif b_scalar:
        scalar = _read_double(b._storage, b._offset)
        ap = <double *>a._storage.data + a._offset
        if op == 3:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(&scalar, 1)):
                return False
            _float_scalar_divide(ap, out, size, scalar, False)
        else:
            _float_scalar_loop(ap, out, size, scalar, op, False)
    else:
        ap = <double *>a._storage.data + a._offset
        bp = <double *>b._storage.data + b._offset
        if op == 0:
            for i in range(size): out[i] = ap[i] + bp[i]
        elif op == 1:
            for i in range(size): out[i] = ap[i] - bp[i]
        elif op == 2:
            for i in range(size): out[i] = ap[i] * bp[i]
        else:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(bp, size)):
                return False
            _float_array_divide(ap, bp, out, size)
    return True


@cython.cdivision(True)
cdef void _broadcast_float_row(double *left, double *right, double *out,
                               Py_ssize_t size, Py_ssize_t astep, Py_ssize_t bstep,
                               int op) noexcept:
    cdef Py_ssize_t i
    if astep == 1 and bstep == 0:
        if op == 3:
            _float_scalar_divide(left, out, size, right[0], False)
        else:
            _float_scalar_loop(left, out, size, right[0], op, False)
    elif astep == 0 and bstep == 1:
        if op == 3:
            _float_scalar_divide(right, out, size, left[0], True)
        else:
            _float_scalar_loop(right, out, size, left[0], op, True)
    elif astep == 1 and bstep == 1:
        if op == 0:
            for i in range(size): out[i] = left[i] + right[i]
        elif op == 1:
            for i in range(size): out[i] = left[i] - right[i]
        elif op == 2:
            for i in range(size): out[i] = left[i] * right[i]
        else:
            _float_array_divide(left, right, out, size)
    elif astep == -1 and bstep == -1:
        if op == 0:
            for i in range(size): out[i] = left[-i] + right[-i]
        elif op == 1:
            for i in range(size): out[i] = left[-i] - right[-i]
        elif op == 2:
            for i in range(size): out[i] = left[-i] * right[-i]
        else:
            for i in range(size): out[i] = left[-i] / right[-i]
    elif op == 0:
        for i in range(size): out[i] = left[i * astep] + right[i * bstep]
    elif op == 1:
        for i in range(size): out[i] = left[i * astep] - right[i * bstep]
    elif op == 2:
        for i in range(size): out[i] = left[i * astep] * right[i * bstep]
    else:
        for i in range(size):
            out[i] = left[i * astep] / right[i * bstep]


cdef void _strided_float_scalar_rows(nvarray source, double *out, Py_ssize_t size,
                                     double scalar, int op, bint reverse,
                                     bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t inner, rows, row, offset, step, axis
    cdef double *data
    cdef double *left
    cdef double *right
    cdef Py_ssize_t left_step, right_step
    if size == 0:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    step = source._steps[axis]
    for row in range(rows):
        offset = source._offset if source._ndim == 1 else source._linear_offset(row * inner)
        data = <double *>source._storage.data + offset
        if reverse:
            left, right = &scalar, data
            left_step, right_step = 0, step
        else:
            left, right = data, &scalar
            left_step, right_step = step, 0
        if op == 3 and (reverse or _float_magnitude_bits(scalar) == 0):
            _divide_strided_with_zeros(left, right, out + row * inner, inner,
                                       left_step, right_step, divide_by_zero, invalid)
        else:
            _broadcast_float_row(left, right, out + row * inner, inner,
                                 left_step, right_step, op)


@cython.cdivision(True)
cdef void _strided_float_scalar_output(nvarray source, nvarray output, Py_ssize_t size,
                                       double scalar, int op, bint reverse,
                                       bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, src_step, out_step
    cdef double *src
    cdef double *dst
    if size == 0:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    src_step, out_step = source._steps[axis], output._steps[axis]
    for row in range(rows):
        src = <double *>source._storage.data + source._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        if op == 0:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar + src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar - src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] - scalar
        elif op == 2:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar * src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] * scalar
        elif reverse:
            if _nonzero_strided_divisors(src, inner, src_step):
                for i in range(inner): dst[i * out_step] = scalar / src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = _divide_with_zero(
                        scalar, src[i * src_step], divide_by_zero, invalid)
        elif _float_magnitude_bits(scalar) == 0:
            for i in range(inner):
                dst[i * out_step] = _divide_with_zero(
                    src[i * src_step], scalar, divide_by_zero, invalid)
        else:
            for i in range(inner): dst[i * out_step] = src[i * src_step] / scalar


@cython.cdivision(True)
cdef bint _strided_float_arrays_output(nvarray a, nvarray b, nvarray output,
                                        Py_ssize_t size, int op,
                                        bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, astep, bstep, out_step
    cdef double *left
    cdef double *right
    cdef double *dst
    if size == 0:
        return True
    axis = output._ndim - 1
    while axis > 0 and output._dims[axis] == 1:
        axis -= 1
    inner = output._dims[axis]
    rows = size // inner
    astep, bstep, out_step = a._steps[axis], b._steps[axis], output._steps[axis]
    for row in range(rows):
        left = <double *>a._storage.data + a._linear_offset(row * inner)
        right = <double *>b._storage.data + b._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        if op in (0, 2):
            if nvarray_arithmetic_strided_neon(
                    left, right, dst, inner, astep, bstep, out_step, op) == 0:
                return False
        elif op == 1:
            for i in range(inner):
                dst[i * out_step] = left[i * astep] - right[i * bstep]
        elif _nonzero_strided_divisors(right, inner, bstep):
            for i in range(inner):
                dst[i * out_step] = left[i * astep] / right[i * bstep]
        else:
            for i in range(inner):
                dst[i * out_step] = _divide_with_zero(
                    left[i * astep], right[i * bstep], divide_by_zero, invalid)
    return True


cdef bint _masked_float_output(nvarray a, nvarray b, nvarray mask, nvarray output,
                                Py_ssize_t size, double scalar, int op, bint reverse,
                                bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, mask_axis, inner, rows, row, i
    cdef Py_ssize_t astep, bstep = 0, out_step, mask_step
    cdef double *left
    cdef double *right = NULL
    cdef double *dst
    cdef unsigned char *condition
    cdef volatile double x, y
    cdef bint ordered = b is not None and op in (0, 2) and nvarray_has_ordered_arithmetic()
    if size == 0:
        return True
    axis = output._ndim - 1
    while axis > 0 and output._dims[axis] == 1:
        axis -= 1
    inner = output._dims[axis]
    rows = size // inner
    astep, out_step = a._steps[axis], output._steps[axis]
    if b is not None:
        bstep = b._steps[axis]
        if op in (0, 2) and not ordered:
            for row in range(rows):
                left = <double *>a._storage.data + a._linear_offset(row * inner)
                right = <double *>b._storage.data + b._linear_offset(row * inner)
                if (_contains_nan_strided(left, inner, astep)
                        and _contains_nan_strided(right, inner, bstep)):
                    return False
    mask_axis = axis - (output._ndim - mask._ndim)
    mask_step = (mask._steps[mask_axis]
                 if mask_axis >= 0 and mask._dims[mask_axis] != 1 else 0)
    for row in range(rows):
        left = <double *>a._storage.data + a._linear_offset(row * inner)
        if b is not None:
            right = <double *>b._storage.data + b._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        condition = <unsigned char *>mask._storage.data + _fast_broadcast_offset(
            mask, output, row * inner)
        if ordered:
            nvarray_masked_ordered_arithmetic(
                left, right, dst, condition, inner, astep, bstep, out_step, mask_step, op)
            continue
        for i in range(inner):
            if condition[i * mask_step]:
                if b is not None:
                    x, y = left[i * astep], right[i * bstep]
                elif reverse:
                    x, y = scalar, left[i * astep]
                else:
                    x, y = left[i * astep], scalar
                if op == 0: dst[i * out_step] = x + y
                elif op == 1: dst[i * out_step] = x - y
                elif op == 2: dst[i * out_step] = x * y
                else: dst[i * out_step] = _divide_with_zero(x, y, divide_by_zero, invalid)
    return True


cdef void _strided_float_division_rows(nvarray a, nvarray b, nvarray result,
                                       double *out, Py_ssize_t size,
                                       bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, row, rows, ai, bi
    cdef _BroadcastRows it
    if size == 0:
        return
    axis = result._ndim - 1
    while axis > 0 and result._dims[axis] == 1:
        axis -= 1
    if axis != result._ndim - 1:
        inner = result._dims[axis]
        rows = size // inner
        for row in range(rows):
            ai = a._linear_offset(row * inner)
            bi = b._linear_offset(row * inner)
            _divide_strided_with_zeros(
                <double *>a._storage.data + ai, <double *>b._storage.data + bi,
                out + row * inner, inner, a._steps[axis], b._steps[axis],
                divide_by_zero, invalid)
        return
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        _divide_strided_with_zeros(
            <double *>a._storage.data + it.ai, <double *>b._storage.data + it.bi,
            out + row * it.inner, it.inner, it.step_a, it.step_b, divide_by_zero, invalid)
        _broadcast_rows_next(&it)


cdef void _broadcast_compare_row(_comparison_type *left, _comparison_type *right,
                                  unsigned char *out, Py_ssize_t size,
                                  Py_ssize_t astep, Py_ssize_t bstep, int op) noexcept:
    cdef Py_ssize_t i
    if astep == 1 and bstep == 1:
        _array_compare(left, right, out, size, op)
    elif op == 8:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) < _numeric_value(right[i * bstep])
    elif op == 9:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) <= _numeric_value(right[i * bstep])
    elif op == 10:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) == _numeric_value(right[i * bstep])
    elif op == 11:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) != _numeric_value(right[i * bstep])
    elif op == 12:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) > _numeric_value(right[i * bstep])
    else:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) >= _numeric_value(right[i * bstep])


cdef void _broadcast_integer_arithmetic_row(_bitwise_type *left, _bitwise_type *right,
                                             _bitwise_type *out, Py_ssize_t size,
                                             Py_ssize_t astep, Py_ssize_t bstep,
                                             int op) noexcept:
    cdef Py_ssize_t i
    if _bitwise_type is int64_t:
        if op == 0:
            for i in range(size): out[i] = _numeric_value(left[i * astep]) + _numeric_value(right[i * bstep])
        elif op == 1:
            for i in range(size): out[i] = _numeric_value(left[i * astep]) - _numeric_value(right[i * bstep])
        else:
            for i in range(size): out[i] = _numeric_value(left[i * astep]) * _numeric_value(right[i * bstep])
    elif op == 0:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) | _numeric_value(right[i * bstep])
    else:
        for i in range(size): out[i] = _numeric_value(left[i * astep]) & _numeric_value(right[i * bstep])


cdef void _mixed_float_arithmetic(double *floats, _bitwise_type *integers, double *out,
                                  Py_ssize_t size, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i]) + floats[i]
        else:
            for i in range(size): out[i] = floats[i] + <double>_numeric_value(integers[i])
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i]) - floats[i]
        else:
            for i in range(size): out[i] = floats[i] - <double>_numeric_value(integers[i])
    else:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i]) * floats[i]
        else:
            for i in range(size): out[i] = floats[i] * <double>_numeric_value(integers[i])


cdef void _mixed_float_compare(double *floats, _bitwise_type *integers, unsigned char *out,
                               Py_ssize_t size, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8: op = 12
        elif op == 9: op = 13
        elif op == 12: op = 8
        elif op == 13: op = 9
    if op == 8:
        for i in range(size): out[i] = floats[i] < <double>_numeric_value(integers[i])
    elif op == 9:
        for i in range(size): out[i] = floats[i] <= <double>_numeric_value(integers[i])
    elif op == 10:
        for i in range(size): out[i] = floats[i] == <double>_numeric_value(integers[i])
    elif op == 11:
        for i in range(size): out[i] = floats[i] != <double>_numeric_value(integers[i])
    elif op == 12:
        for i in range(size): out[i] = floats[i] > <double>_numeric_value(integers[i])
    else:
        for i in range(size): out[i] = floats[i] >= <double>_numeric_value(integers[i])


cdef void _broadcast_mixed_float_row(double *floats, _bitwise_type *integers,
                                      double *out, unsigned char *comparison, Py_ssize_t size,
                                      Py_ssize_t fstep, Py_ssize_t istep, int op,
                                      bint reverse) noexcept:
    cdef Py_ssize_t i
    if fstep == 1 and istep == 1:
        if op <= 2:
            _mixed_float_arithmetic(floats, integers, out, size, op, reverse)
        else:
            _mixed_float_compare(floats, integers, comparison, size, op, reverse)
        return
    if op == 0:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i * istep]) + floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] + <double>_numeric_value(integers[i * istep])
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i * istep]) - floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] - <double>_numeric_value(integers[i * istep])
    elif op == 2:
        if reverse:
            for i in range(size): out[i] = <double>_numeric_value(integers[i * istep]) * floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] * <double>_numeric_value(integers[i * istep])
    else:
        if reverse:
            if op == 8: op = 12
            elif op == 9: op = 13
            elif op == 12: op = 8
            elif op == 13: op = 9
        if op == 8:
            for i in range(size): comparison[i] = floats[i * fstep] < <double>_numeric_value(integers[i * istep])
        elif op == 9:
            for i in range(size): comparison[i] = floats[i * fstep] <= <double>_numeric_value(integers[i * istep])
        elif op == 10:
            for i in range(size): comparison[i] = floats[i * fstep] == <double>_numeric_value(integers[i * istep])
        elif op == 11:
            for i in range(size): comparison[i] = floats[i * fstep] != <double>_numeric_value(integers[i * istep])
        elif op == 12:
            for i in range(size): comparison[i] = floats[i * fstep] > <double>_numeric_value(integers[i * istep])
        else:
            for i in range(size): comparison[i] = floats[i * fstep] >= <double>_numeric_value(integers[i * istep])


cdef void _masked_mixed_float_row(double *floats, _bitwise_type *integers,
                                  double *out, unsigned char *comparison, unsigned char *mask,
                                  Py_ssize_t size, Py_ssize_t fstep, Py_ssize_t istep,
                                  Py_ssize_t mask_step, Py_ssize_t out_step,
                                  int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef volatile double x, y
    for i in range(size):
        if mask[i * mask_step]:
            if reverse:
                x, y = <double>_numeric_value(integers[i * istep]), floats[i * fstep]
            else:
                x, y = floats[i * fstep], <double>_numeric_value(integers[i * istep])
            if op == 0: out[i * out_step] = x + y
            elif op == 1: out[i * out_step] = x - y
            elif op == 2: out[i * out_step] = x * y
            elif op == 8: comparison[i * out_step] = x < y
            elif op == 9: comparison[i * out_step] = x <= y
            elif op == 10: comparison[i * out_step] = x == y
            elif op == 11: comparison[i * out_step] = x != y
            elif op == 12: comparison[i * out_step] = x > y
            else: comparison[i * out_step] = x >= y


cdef void _broadcast_mixed_integer_row(int64_t *integers, unsigned char *booleans,
                                       int64_t *out, unsigned char *comparison,
                                       Py_ssize_t size, Py_ssize_t istep,
                                       Py_ssize_t bstep, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8: op = 12
        elif op == 9: op = 13
        elif op == 12: op = 8
        elif op == 13: op = 9
    if op == 0:
        for i in range(size): out[i] = integers[i * istep] + _numeric_value(booleans[i * bstep])
    elif op == 1 and reverse:
        for i in range(size): out[i] = _numeric_value(booleans[i * bstep]) - integers[i * istep]
    elif op == 1:
        for i in range(size): out[i] = integers[i * istep] - _numeric_value(booleans[i * bstep])
    elif op == 2:
        for i in range(size): out[i] = integers[i * istep] * _numeric_value(booleans[i * bstep])
    elif op == 6:
        for i in range(size): out[i] = integers[i * istep] & _numeric_value(booleans[i * bstep])
    elif op == 7:
        for i in range(size): out[i] = integers[i * istep] | _numeric_value(booleans[i * bstep])
    elif op == 15:
        for i in range(size): out[i] = integers[i * istep] ^ _numeric_value(booleans[i * bstep])
    elif op == 8:
        for i in range(size): comparison[i] = integers[i * istep] < _numeric_value(booleans[i * bstep])
    elif op == 9:
        for i in range(size): comparison[i] = integers[i * istep] <= _numeric_value(booleans[i * bstep])
    elif op == 10:
        for i in range(size): comparison[i] = integers[i * istep] == _numeric_value(booleans[i * bstep])
    elif op == 11:
        for i in range(size): comparison[i] = integers[i * istep] != _numeric_value(booleans[i * bstep])
    elif op == 12:
        for i in range(size): comparison[i] = integers[i * istep] > _numeric_value(booleans[i * bstep])
    else:
        for i in range(size): comparison[i] = integers[i * istep] >= _numeric_value(booleans[i * bstep])


cdef void _masked_mixed_integer_row(int64_t *integers, unsigned char *booleans,
                                    int64_t *out, unsigned char *comparison, unsigned char *mask,
                                    Py_ssize_t size, Py_ssize_t istep, Py_ssize_t bstep,
                                    Py_ssize_t mask_step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        if mask[i * mask_step]:
            if reverse:
                x, y = _numeric_value(booleans[i * bstep]), integers[i * istep]
            else:
                x, y = integers[i * istep], _numeric_value(booleans[i * bstep])
            if op == 0: out[i] = <int64_t>(<uint64_t>x + <uint64_t>y)
            elif op == 1: out[i] = <int64_t>(<uint64_t>x - <uint64_t>y)
            elif op == 2: out[i] = <int64_t>(<uint64_t>x * <uint64_t>y)
            elif op == 6: out[i] = x & y
            elif op == 7: out[i] = x | y
            elif op == 15: out[i] = x ^ y
            elif op == 8: comparison[i] = x < y
            elif op == 9: comparison[i] = x <= y
            elif op == 10: comparison[i] = x == y
            elif op == 11: comparison[i] = x != y
            elif op == 12: comparison[i] = x > y
            else: comparison[i] = x >= y


cdef bint _contains_nan(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_contains_nan_neon(values, size)
    cdef uint64_t bits, has_nan = 0
    if i < 0:
        return True
    for i in range(i, size):
        memcpy(&bits, values + i, sizeof(bits))
        has_nan |= (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000
    return has_nan != 0


cdef bint _contains_nan_strided(double *values, Py_ssize_t size,
                                 Py_ssize_t step) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef uint64_t bits, has_nan = 0
    if step == 1:
        return _contains_nan(values, size)
    if step in (-2, 2):
        start = nvarray_contains_nan_strided_neon(values, size, step)
        if start < 0:
            return True
    for i in range(start, size):
        memcpy(&bits, values + i * step, sizeof(bits))
        has_nan |= (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000
    return has_nan != 0


cdef void _broadcast_mixed_float_arrays(nvarray a, nvarray b, nvarray result,
                                         Py_ssize_t size, int op) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef double *out
    cdef unsigned char *comparison
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = (<double *>result._storage.data + result._offset + row * it.inner
               if op <= 2 else NULL)
        comparison = (<unsigned char *>result._storage.data + result._offset + row * it.inner
                      if op >= 8 else NULL)
        if a._storage.kind == FLOAT:
            if b._storage.kind == INT:
                _broadcast_mixed_float_row(
                    <double *>a._storage.data + it.ai, <int64_t *>b._storage.data + it.bi,
                    out, comparison, it.inner, it.step_a, it.step_b, op, False)
            else:
                _broadcast_mixed_float_row(
                    <double *>a._storage.data + it.ai, <unsigned char *>b._storage.data + it.bi,
                    out, comparison, it.inner, it.step_a, it.step_b, op, False)
        elif a._storage.kind == INT:
            _broadcast_mixed_float_row(
                <double *>b._storage.data + it.bi, <int64_t *>a._storage.data + it.ai,
                out, comparison, it.inner, it.step_b, it.step_a, op, True)
        else:
            _broadcast_mixed_float_row(
                <double *>b._storage.data + it.bi, <unsigned char *>a._storage.data + it.ai,
                out, comparison, it.inner, it.step_b, it.step_a, op, True)
        _broadcast_rows_next(&it)


cdef bint _broadcast_binary_native(nvarray a, nvarray b, nvarray result,
                                   Py_ssize_t size, int op) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef int kind = a._storage.kind
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *out
    cdef double *first
    cdef double *second
    cdef double *target
    cdef double x0, x1, x2
    cdef Py_ssize_t first_step, second_step, first_size, second_size, operand_size
    cdef bint nan_checked = False
    if kind != b._storage.kind:
        if ((kind == FLOAT or b._storage.kind == FLOAT)
                and (op <= 2 or 8 <= op <= 13)):
            _broadcast_mixed_float_arrays(a, b, result, size, op)
            return True
        if (kind != FLOAT and b._storage.kind != FLOAT
                and (op <= 2 or op in (6, 7, 15) or 8 <= op <= 13)):
            _broadcast_rows_init(&it, a, b, result, size)
            for row in range(it.rows):
                out = (<int64_t *>result._storage.data + result._offset + row * it.inner
                       if op <= 2 or op in (6, 7, 15) else NULL)
                if kind == INT:
                    _broadcast_mixed_integer_row(
                        <int64_t *>a._storage.data + it.ai,
                        <unsigned char *>b._storage.data + it.bi,
                        out, <unsigned char *>result._storage.data + result._offset + row * it.inner,
                        it.inner, it.step_a, it.step_b, op, False)
                else:
                    _broadcast_mixed_integer_row(
                        <int64_t *>b._storage.data + it.bi,
                        <unsigned char *>a._storage.data + it.ai,
                        out, <unsigned char *>result._storage.data + result._offset + row * it.inner,
                        it.inner, it.step_b, it.step_a, op, True)
                _broadcast_rows_next(&it)
            return True
        return False
    if not ((op <= 3 and kind == FLOAT) or (op <= 2 and kind == INT)
            or (op in (0, 2) and kind == BOOL) or 8 <= op <= 13
            or (op in (16, 17) and kind == INT)):
        return False
    if (kind == FLOAT and op == 1 and a._ndim == 2 and b._ndim == 1
            and a._dims[1] == 3 and b._dims[0] == 3
            and a._shape == result._shape and _is_contiguous(a) and _is_contiguous(b)):
        first = <double *>a._storage.data + a._offset
        second = <double *>b._storage.data + b._offset
        target = <double *>result._storage.data + result._offset
        x0, x1, x2 = second[0], second[1], second[2]
        for row in range(a._dims[0]):
            target[3 * row] = first[3 * row] - x0
            target[3 * row + 1] = first[3 * row + 1] - x1
            target[3 * row + 2] = first[3 * row + 2] - x2
        return True
    _broadcast_rows_init(&it, a, b, result, size)
    if kind == FLOAT and op in (0, 2):
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if (size >= 8 and a._ndim == 1 and b._ndim == 1 and result._ndim == 1
                and a._shape == b._shape == result._shape
                and nvarray_arithmetic_strided_neon(
                    <double *>a._storage.data + a._offset,
                    <double *>b._storage.data + b._offset,
                    <double *>result._storage.data + result._offset,
                    size, a._steps[0], b._steps[0], 1, op) == size):
            return True
        # Commutative vector instructions can select a different NaN payload.
        if _is_contiguous(b):
            operand_size = _shape_size(b._shape)
            if operand_size <= size:
                nan_checked = not _contains_nan(<double *>b._storage.data + b._offset, operand_size)
        if not nan_checked and _is_contiguous(a):
            operand_size = _shape_size(a._shape)
            if operand_size <= size:
                nan_checked = not _contains_nan(<double *>a._storage.data + a._offset, operand_size)
        if not nan_checked:
            for row in range(it.rows):
                if it.step_b == 0:
                    first = <double *>b._storage.data + it.bi
                    first_step = it.step_b
                    second = <double *>a._storage.data + it.ai
                    second_step = it.step_a
                else:
                    first = <double *>a._storage.data + it.ai
                    first_step = it.step_a
                    second = <double *>b._storage.data + it.bi
                    second_step = it.step_b
                first_size = it.inner if first_step else 1
                second_size = it.inner if second_step else 1
                if (_contains_nan_strided(first, first_size, first_step)
                        and _contains_nan_strided(second, second_size, second_step)):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size)
    if op == 3:
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if _is_contiguous(b):
            operand_size = _shape_size(b._shape)
            if not _nonzero_divisors(<double *>b._storage.data + b._offset, operand_size):
                return False
        else:
            for row in range(it.rows):
                if not _nonzero_strided_divisors(<double *>b._storage.data + it.bi,
                                                 it.inner, it.step_b):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if op <= 3 and kind == FLOAT:
            _broadcast_float_row(<double *>a._storage.data + it.ai,
                                 <double *>b._storage.data + it.bi,
                                 <double *>result._storage.data + result._offset + row * it.inner,
                                 it.inner, it.step_a, it.step_b, op)
        elif op <= 2:
            if kind == INT:
                _broadcast_integer_arithmetic_row(<int64_t *>a._storage.data + it.ai,
                                                  <int64_t *>b._storage.data + it.bi,
                                                  <int64_t *>result._storage.data + row * it.inner,
                                                  it.inner, it.step_a, it.step_b, op)
            else:
                _broadcast_integer_arithmetic_row(<unsigned char *>a._storage.data + it.ai,
                                                  <unsigned char *>b._storage.data + it.bi,
                                                  <unsigned char *>result._storage.data + row * it.inner,
                                                  it.inner, it.step_a, it.step_b, op)
        elif 8 <= op <= 13:
            if kind == FLOAT:
                _broadcast_compare_row(<double *>a._storage.data + it.ai,
                                       <double *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
            elif kind == INT:
                _broadcast_compare_row(<int64_t *>a._storage.data + it.ai,
                                       <int64_t *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
            else:
                _broadcast_compare_row(<unsigned char *>a._storage.data + it.ai,
                                       <unsigned char *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
        else:
            ip = <int64_t *>a._storage.data + it.ai
            jp = <int64_t *>b._storage.data + it.bi
            out = <int64_t *>result._storage.data + row * it.inner
            if it.step_a == 1 and it.step_b == 1:
                _contiguous_shift(ip, jp, out, it.inner, op)
            elif it.step_a == 1 and it.step_b == 0:
                _contiguous_scalar_shift(ip, out, it.inner, jp[0], op, False)
            elif it.step_a == 0 and it.step_b == 1:
                _contiguous_scalar_shift(jp, out, it.inner, ip[0], op, True)
            else:
                for i in range(it.inner):
                    out[i] = _shift_integer(ip[i * it.step_a], jp[i * it.step_b], op)
        _broadcast_rows_next(&it)
    return True


cdef void _begin_float_errors(fexcept_t *saved) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if fegetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(mask) != 0:
        raise RuntimeError("could not clear floating-point exception state")


cdef void _finish_float_errors(fexcept_t *saved, int op,
                               bint divide_by_zero, bint invalid) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags = fetestexcept(mask)
    cdef object name
    if fesetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    name = "divmod" if op == 18 else "floor_divide" if op == 14 else (
        "add", "subtract", "multiply", "divide", "remainder", "power"
    )[op]
    if divide_by_zero or flags & FE_DIVBYZERO:
        warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
    if flags & FE_OVERFLOW:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if invalid or flags & FE_INVALID:
        warnings.warn(f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2)


cdef tuple _elementwise_options(tuple shape, int kind, object out, object where):
    cdef nvarray mask = None, output = None, result
    if where is not True:
        if isinstance(where, nvarray):
            mask = where
            if mask._storage.kind != BOOL:
                raise TypeError("where must be a Boolean array")
        else:
            mask = _as_array(where)
            if mask._storage.kind != BOOL:
                mask = mask.astype(bool)
        shape = _broadcast_shape(shape, mask._shape)
    if out is not None:
        if isinstance(out, tuple):
            if len(out) != 1:
                raise ValueError("out must contain exactly one array")
            out = out[0]
        if out is not None:
            if not isinstance(out, nvarray):
                raise TypeError("out must be a nvarray")
            output = out
            if _broadcast_shape(shape, output._shape) != output._shape:
                raise ValueError("out has an incompatible shape")
            if output._storage.kind > kind:
                raise TypeError("cannot cast result to out dtype")
            shape = output._shape
            result = _new_array(shape, kind)
            return result, mask, output
    result = _new_array(shape, kind)
    return result, mask, output


cdef object _elementwise_output(nvarray result, nvarray mask, nvarray output):
    cdef nvarray target
    cdef Py_ssize_t i, row, offset, step, size
    cdef _BroadcastRows mask_rows
    if output is None:
        return result
    if mask is None:
        output._assign(result)
    elif (output._storage.kind == result._storage.kind
          and not output._storage.has_buffer and not mask._storage.has_buffer
          and output._storage is not mask._storage
          and output._storage is not result._storage
          and _direct_output_layout(output)):
        output._require_writable()
        size = _shape_size(result._shape)
        if size:
            _broadcast_rows_init(&mask_rows, mask, mask, result, size)
            step = output._steps[output._ndim - 1]
            for row in range(mask_rows.rows):
                offset = output._linear_offset(row * mask_rows.inner)
                for i in range(mask_rows.inner):
                    if _read_int(mask._storage, mask_rows.ai + i * mask_rows.step_a):
                        if output._storage.kind == FLOAT:
                            _write_double(output._storage, offset + i * step,
                                          _read_double(result._storage, row * mask_rows.inner + i))
                        else:
                            _write_int(output._storage, offset + i * step,
                                       _read_int(result._storage, row * mask_rows.inner + i))
                _broadcast_rows_next(&mask_rows)
    else:
        target = output.copy()
        for i in range(result.size):
            if not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
                continue
            if target._storage.kind == FLOAT:
                _write_double(target._storage, i, _read_double(result._storage, i))
            else:
                _write_int(target._storage, i, _read_int(result._storage, i))
        output._assign(target)
    return output



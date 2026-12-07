cdef bint _is_reversed_contiguous_unary(nvarray a) noexcept:
    cdef Py_ssize_t axis, expected_step = -1
    for axis in range(a._ndim - 1, -1, -1):
        if a._dims[axis] > 1 and a._steps[axis] != expected_step:
            return False
        expected_step *= a._dims[axis]
    return True


cdef inline double _libm_unary_value(double x, int op) noexcept:
    if op == 0: return c_log(x)
    if op == 1: return c_log10(x)
    if op == 2: return c_log2(x)
    if op == 3: return c_log1p(x)
    if op == 4: return c_exp(x)
    if op == 5: return c_expm1(x)
    if op == 6: return c_asin(x)
    if op == 7: return c_asinh(x)
    if op == 8: return c_atan(x)
    if op == 9: return c_sinh(x)
    return c_trunc(x)


cdef void _strided_libm_unary(_comparison_type *source, double *target,
                              Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i = 0
    if _comparison_type is double:
        if op == 10 and step == -1:
            i = nvarray_directed_round_neon(source, target, size, step, op)
    if op == 0:
        for i in range(size): target[i] = c_log(<double>_numeric_value(source[i * step]))
    elif op == 1:
        for i in range(size): target[i] = c_log10(<double>_numeric_value(source[i * step]))
    elif op == 2:
        for i in range(size): target[i] = c_log2(<double>_numeric_value(source[i * step]))
    elif op == 3:
        for i in range(size): target[i] = c_log1p(<double>_numeric_value(source[i * step]))
    elif op == 4:
        for i in range(size): target[i] = c_exp(<double>_numeric_value(source[i * step]))
    elif op == 5:
        for i in range(size): target[i] = c_expm1(<double>_numeric_value(source[i * step]))
    elif op == 6:
        for i in range(size): target[i] = c_asin(<double>_numeric_value(source[i * step]))
    elif op == 7:
        for i in range(size): target[i] = c_asinh(<double>_numeric_value(source[i * step]))
    elif op == 8:
        for i in range(size): target[i] = c_atan(<double>_numeric_value(source[i * step]))
    elif op == 9:
        for i in range(size): target[i] = c_sinh(<double>_numeric_value(source[i * step]))
    else:
        for i in range(i, size): target[i] = c_trunc(<double>_numeric_value(source[i * step]))


cdef object _libm_unary(object value, int op):
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t i, start, row, inner, offset
    cdef Py_ssize_t length = result._storage.length
    cdef double x
    cdef uint64_t bits, magnitude
    cdef bint ordinary, contiguous
    cdef double *source = NULL
    cdef double *target = NULL
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags
    cdef fexcept_t saved
    cdef object name
    if (type(value) is nvarray and a._ndim == 1 and a._steps[0] == 1
            and a._storage.kind == FLOAT and length <= 3 and op != 10
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        ordinary = True
        for i in range(length):
            memcpy(&bits, source + i, sizeof(bits))
            magnitude = bits & <uint64_t>0x7fffffffffffffff
            if (magnitude > <uint64_t>0x3ff0000000000000
                    or (op <= 2 and (bits >> 63 or magnitude == 0))
                    or (op == 3 and bits == <uint64_t>0xbff0000000000000)):
                ordinary = False
                break
        if ordinary:
            for i in range(length):
                target[i] = _libm_unary_value(source[i], op)
            return result
    _begin_float_errors(&saved)
    start = 0
    contiguous = a._storage.kind == FLOAT and _is_contiguous(a)
    if op != 10 and contiguous:
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        if length >= 16:
            start = nvarray_vector_libm(source, target, length, op)
        if start and fetestexcept(mask):
            if feclearexcept(mask) != 0:
                raise RuntimeError("could not clear floating-point exception state")
            start = 0
    if op == 10 and contiguous:
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        start = nvarray_trunc_neon(source, target, length)
        for i in range(start, length):
            target[i] = c_trunc(source[i])
    elif contiguous:
        if (not start and op in (3, 5, 7, 9)
                and nvarray_cached_scalar_libm(source, target, length, 1, op)):
            start = length
        for i in range(start, length):
            target[i] = _libm_unary_value(source[i], op)
    elif op != 10 and a._ndim > 0 and length and _is_reversed_contiguous_unary(a):
        target = <double *>result._storage.data
        if a._storage.kind == FLOAT:
            source = <double *>a._storage.data + a._offset
            if op in (3, 7) and nvarray_cached_scalar_libm(source, target, length, -1, op):
                start = length
            elif op in (3, 4, 5, 6, 7, 8, 9):
                start = nvarray_reversed_vector_libm(source, target, length, op)
            if start and fetestexcept(mask):
                if feclearexcept(mask) != 0:
                    raise RuntimeError("could not clear floating-point exception state")
                start = 0
            if start:
                for i in range(start, length):
                    target[i] = _libm_unary_value(source[-i], op)
            elif (op not in (0, 1, 2, 3, 5, 7, 9) or op in (3, 7) or
                  not nvarray_cached_scalar_libm(source, target, length, -1, op)):
                _strided_libm_unary(source, target, length, -1, op)
        elif a._storage.kind == INT:
            _strided_libm_unary(<int64_t *>a._storage.data + a._offset, target, length, -1, op)
        else:
            _strided_libm_unary(<unsigned char *>a._storage.data + a._offset, target, length, -1, op)
    elif a._ndim > 0 and length:
        inner = a._dims[a._ndim - 1]
        for row in range(length // inner):
            offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
            target = <double *>result._storage.data + row * inner
            if a._storage.kind == FLOAT:
                _strided_libm_unary(<double *>a._storage.data + offset, target,
                                    inner, a._steps[a._ndim - 1], op)
            elif a._storage.kind == INT:
                _strided_libm_unary(<int64_t *>a._storage.data + offset, target,
                                    inner, a._steps[a._ndim - 1], op)
            else:
                _strided_libm_unary(<unsigned char *>a._storage.data + offset, target,
                                    inner, a._steps[a._ndim - 1], op)
    else:
        for i in range(start, length):
            x = _read_double(a._storage, a._linear_offset(i))
            _write_double(result._storage, i, _libm_unary_value(x, op))
    flags = fetestexcept(mask)
    if fesetexceptflag(&saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if flags:
        name = ("log", "log10", "log2", "log1p", "exp", "expm1",
                "arcsin", "arcsinh", "arctan", "sinh", "trunc")[op]
    if flags & FE_DIVBYZERO:
        warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
    if flags & FE_OVERFLOW:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if flags & FE_INVALID:
        warnings.warn(f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2)
    if type(value) is nvarray:
        return result
    return _scalar_result(result, _is_scalar_input(value))


def log(value):
    """Compute natural logarithms elementwise."""
    return _libm_unary(value, 0)
def log10(value):
    """Compute base-10 logarithms elementwise."""
    return _libm_unary(value, 1)
def log2(value):
    """Compute base-2 logarithms elementwise."""
    return _libm_unary(value, 2)
def log1p(value):
    """Compute log(1 + x) elementwise."""
    return _libm_unary(value, 3)
def exp(value):
    """Compute exponentials elementwise."""
    return _libm_unary(value, 4)
def expm1(value):
    """Compute exp(x) - 1 elementwise."""
    return _libm_unary(value, 5)
def arcsin(value):
    """Compute inverse sines elementwise."""
    return _libm_unary(value, 6)
def arcsinh(value):
    """Compute inverse hyperbolic sines elementwise."""
    return _libm_unary(value, 7)
def arctan(value):
    """Compute inverse tangents elementwise."""
    return _libm_unary(value, 8)
def sinh(value):
    """Compute hyperbolic sines elementwise."""
    return _libm_unary(value, 9)
def trunc(value):
    """Truncate elements toward zero."""
    return _libm_unary(value, 10)


ctypedef fused _round_input_type:
    double
    int64_t
    unsigned char


cdef inline _round_input_type _absolute_value(_round_input_type value) noexcept:
    if _round_input_type is double:
        return c_fabs(value)
    elif _round_input_type is int64_t:
        return -value if value < 0 else value
    else:
        return value != 0


cdef void _strided_absolute(_round_input_type *source, _round_input_type *target,
                            Py_ssize_t size, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        for i in range(size): target[i] = _absolute_value(source[i])
    elif step == 2:
        if _round_input_type is double:
            nvarray_abs_step2_double(source, target, size)
        else:
            for i in range(size // 2):
                target[i * 2] = _absolute_value(source[i * 4])
                target[i * 2 + 1] = _absolute_value(source[i * 4 + 2])
            for i in range(size - size % 2, size):
                target[i] = _absolute_value(source[i * 2])
    elif step == -1:
        for i in range(size): target[i] = _absolute_value(source[-i])
    else:
        for i in range(size): target[i] = _absolute_value(source[i * step])


cdef void _floor_ceil(_round_input_type *source, double *target,
                       Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i = 0
    if _round_input_type is double:
        i = nvarray_directed_round_neon(source, target, size, 1, op)
    if op == 6:
        for i in range(i, size): target[i] = c_floor(<double>_numeric_value(source[i]))
    else:
        for i in range(i, size): target[i] = c_ceil(<double>_numeric_value(source[i]))


cdef void _contiguous_sqrt(_round_input_type *source, double *target,
                           Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = c_sqrt(<double>_numeric_value(source[i]))


cdef inline void _contiguous_sqrt_float(double *source, double *target,
                                        Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_sqrt_neon(source, target, size, 1)
    if i < size:
        _contiguous_sqrt(source + i, target + i, size - i)


cdef void _strided_math_unary(_round_input_type *source, double *target,
                             Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i = 0
    cdef double x
    if op == 1:
        for i in range(size): target[i] = c_sin(<double>_numeric_value(source[i * step]))
    elif op == 2:
        for i in range(size): target[i] = c_cos(<double>_numeric_value(source[i * step]))
    elif op == 3:
        for i in range(size): target[i] = c_tan(<double>_numeric_value(source[i * step]))
    elif op == 4:
        for i in range(size): target[i] = acos(<double>_numeric_value(source[i * step]))
    elif op == 5:
        if _round_input_type is double:
            if step == -1:
                i = nvarray_sqrt_neon(source, target, size, step)
        for i in range(i, size): target[i] = c_sqrt(<double>_numeric_value(source[i * step]))
    elif op == 6:
        if _round_input_type is double:
            i = nvarray_directed_round_neon(source, target, size, step, op)
        for i in range(i, size): target[i] = c_floor(<double>_numeric_value(source[i * step]))
    elif op == 7:
        if _round_input_type is double:
            i = nvarray_directed_round_neon(source, target, size, step, op)
        for i in range(i, size): target[i] = c_ceil(<double>_numeric_value(source[i * step]))
    elif op == 9:
        for i in range(size): target[i] = nearbyint(<double>_numeric_value(source[i * step]))
    else:
        for i in range(size):
            x = <double>_numeric_value(source[i * step])
            target[i] = x if c_isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))


cdef void _strided_math_integer(_bitwise_type *source, _bitwise_type *target,
                               Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x
    if op == 9:
        for i in range(size): target[i] = _numeric_value(source[i * step])
    else:
        for i in range(size):
            x = _numeric_value(source[i * step])
            target[i] = (x > 0) - (x < 0)


cdef void _strided_scale(_round_input_type *source, double *target, Py_ssize_t size,
                         Py_ssize_t step, double factor) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = <double>_numeric_value(source[i * step]) * factor


cdef void _strided_scale_rows(nvarray a, double *out, Py_ssize_t size,
                              double factor) noexcept:
    cdef Py_ssize_t row, offset, inner = a._dims[a._ndim - 1]
    cdef Py_ssize_t step = a._steps[a._ndim - 1]
    for row in range(size // inner):
        offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        if a._storage.kind == FLOAT:
            _strided_scale(<double *>a._storage.data + offset, out + row * inner, inner, step, factor)
        elif a._storage.kind == INT:
            _strided_scale(<int64_t *>a._storage.data + offset, out + row * inner, inner, step, factor)
        else:
            _strided_scale(<unsigned char *>a._storage.data + offset, out + row * inner, inner, step, factor)


cdef void _contiguous_sign_float(double *source, double *target,
                                 Py_ssize_t size) except *:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, nan_mask, nonzero_mask, result, signaling = 0
    cdef int vector_signaling = 0
    cdef Py_ssize_t start = nvarray_sign_neon(source, target, size, &vector_signaling)
    signaling = vector_signaling
    for i in range(start, size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        nan_mask = <uint64_t>0 - <uint64_t>(magnitude > <uint64_t>0x7ff0000000000000)
        nonzero_mask = <uint64_t>0 - <uint64_t>(magnitude != 0)
        signaling |= (nan_mask & <uint64_t>((magnitude & <uint64_t>0x0008000000000000) == 0))
        result = ((bits & nan_mask)
                  | ((<uint64_t>0x3ff0000000000000 | (bits & <uint64_t>0x8000000000000000))
                     & ~nan_mask & nonzero_mask))
        memcpy(target + i, &result, sizeof(result))
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _contiguous_sign_integer(_bitwise_type *source, _bitwise_type *target,
                                   Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = (source[i] > 0) - (source[i] < 0)


cdef object _math_unary(object value, int op):
    cdef nvarray a
    cdef int kind
    cdef nvarray result
    cdef Py_ssize_t i, offset, size, inner, row, rows, step
    cdef double x, z
    cdef double *source
    cdef double *target
    cdef int64_t ix
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if op == 5 and type(value) is nvarray:
        a = value
        if (a._storage.kind == FLOAT and
                ((a._ndim == 1 and a._steps[0] == 1)
                 or (a._ndim == 2 and _is_contiguous(a)))):
            result = _new_array(a._shape, FLOAT, False)
            size = result._storage.length
            if size:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                _contiguous_sqrt_float(source, target, size)
            return result
        if a._ndim > 0 and a._storage.kind == FLOAT:
            size = _shape_size(a._shape)
            if size and _is_reversed_contiguous_unary(a):
                result = _new_array(a._shape, FLOAT, False)
                _strided_math_unary(<double *>a._storage.data + a._offset,
                                    <double *>result._storage.data, size, -1, op)
                return result
    a = _as_array(value)
    kind = a._storage.kind if op in (0, 9, 10, 11) else FLOAT
    if op in (1, 2, 3, 4) and a._storage.kind == FLOAT and _is_contiguous(a):
        result = _new_array(a._shape, FLOAT, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            source = <double *>a._storage.data + a._offset
            target = <double *>result._storage.data
            if op == 1:
                if not nvarray_vector_trig(source, NULL, target, size, op):
                    for i in range(size): target[i] = c_sin(source[i])
            elif op == 2:
                if not nvarray_vector_trig(source, NULL, target, size, op):
                    for i in range(size): target[i] = c_cos(source[i])
            elif op == 3:
                if not nvarray_vector_tan(source, target, size):
                    for i in range(size): target[i] = c_tan(source[i])
            else:
                if not nvarray_vector_trig(source, NULL, target, size, op):
                    for i in range(size): target[i] = acos(source[i])
        return _scalar_result(result, _is_scalar_input(value))
    if op in (1, 2, 3, 4) and a._ndim > 0:
        size = _shape_size(a._shape)
        if size and _is_reversed_contiguous_unary(a):
            result = _new_array(a._shape, FLOAT, False)
            target = <double *>result._storage.data
            if a._storage.kind == FLOAT:
                source = <double *>a._storage.data + a._offset
                if not nvarray_reversed_vector_trig(source, target, size, op):
                    _strided_math_unary(source, target, size, -1, op)
            elif a._storage.kind == INT:
                _strided_math_unary(<int64_t *>a._storage.data + a._offset, target, size, -1, op)
            else:
                _strided_math_unary(<unsigned char *>a._storage.data + a._offset, target, size, -1, op)
            return _scalar_result(result, _is_scalar_input(value))
    if op == 9 and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if kind == FLOAT:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                i = nvarray_round_neon(source, target, size)
                for i in range(i, size):
                    target[i] = nearbyint(source[i])
            else:
                memcpy(result._storage.data,
                       <char *>a._storage.data + a._offset * _itemsize(kind),
                       size * _itemsize(kind))
        return _scalar_result(result, _is_scalar_input(value))
    if (op in (5, 10) and _is_contiguous(a)
            and (op != 10 or kind != FLOAT
                 or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)))):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if op == 5:
                target = <double *>result._storage.data
                if a._storage.kind == FLOAT:
                    source = <double *>a._storage.data + a._offset
                    _contiguous_sqrt_float(source, target, size)
                elif a._storage.kind == INT:
                    _contiguous_sqrt(<int64_t *>a._storage.data + a._offset, target, size)
                else:
                    _contiguous_sqrt(<unsigned char *>a._storage.data + a._offset, target, size)
            elif kind == FLOAT:
                _contiguous_sign_float(<double *>a._storage.data + a._offset,
                                       <double *>result._storage.data, size)
            elif kind == INT:
                _contiguous_sign_integer(<int64_t *>a._storage.data + a._offset,
                                         <int64_t *>result._storage.data, size)
            else:
                _contiguous_sign_integer(<unsigned char *>a._storage.data + a._offset,
                                         <unsigned char *>result._storage.data, size)
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0 and a._ndim == 1 and 2 <= a._dims[0] <= 3 and kind == FLOAT:
        result = _new_array(a._shape, FLOAT, False)
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        for i in range(a._dims[0]):
            target[i] = c_fabs(source[i * a._steps[0]])
        return result
    if op == 0 and a._ndim == 1:
        size = a._dims[0]
        result = _new_array(a._shape, kind, False)
        if size:
            if kind == FLOAT:
                _strided_absolute(<double *>a._storage.data + a._offset,
                                  <double *>result._storage.data, size, a._steps[0])
            elif kind == INT:
                _strided_absolute(<int64_t *>a._storage.data + a._offset,
                                  <int64_t *>result._storage.data, size, a._steps[0])
            else:
                _strided_absolute(<unsigned char *>a._storage.data + a._offset,
                                  <unsigned char *>result._storage.data, size, a._steps[0])
        return _scalar_result(result, _is_scalar_input(value))
    if op in (0, 6, 7) and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if op == 0:
                if kind == FLOAT:
                    source = <double *>a._storage.data + a._offset
                    target = <double *>result._storage.data
                    for i in range(size): target[i] = c_fabs(source[i])
                elif kind == INT:
                    int_source = <int64_t *>a._storage.data + a._offset
                    int_target = <int64_t *>result._storage.data
                    for i in range(size):
                        ix = int_source[i]
                        int_target[i] = -ix if ix < 0 else ix
                else:
                    bool_source = <unsigned char *>a._storage.data + a._offset
                    bool_target = <unsigned char *>result._storage.data
                    for i in range(size): bool_target[i] = bool_source[i] != 0
            else:
                target = <double *>result._storage.data
                if a._storage.kind == FLOAT:
                    _floor_ceil(<double *>a._storage.data + a._offset, target, size, op)
                elif a._storage.kind == INT:
                    _floor_ceil(<int64_t *>a._storage.data + a._offset, target, size, op)
                else:
                    _floor_ceil(<unsigned char *>a._storage.data + a._offset, target, size, op)
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0:
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    _strided_absolute(<double *>a._storage.data + offset,
                                      <double *>result._storage.data + row * inner, inner, step)
                elif kind == INT:
                    _strided_absolute(<int64_t *>a._storage.data + offset,
                                      <int64_t *>result._storage.data + row * inner, inner, step)
                else:
                    _strided_absolute(<unsigned char *>a._storage.data + offset,
                                      <unsigned char *>result._storage.data + row * inner, inner, step)
        return _scalar_result(result, _is_scalar_input(value))
    if op in (1, 2, 3, 4, 5, 6, 7, 9, 10):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    target = <double *>result._storage.data + row * inner
                    if a._storage.kind == FLOAT:
                        _strided_math_unary(<double *>a._storage.data + offset, target, inner, step, op)
                    elif a._storage.kind == INT:
                        _strided_math_unary(<int64_t *>a._storage.data + offset, target, inner, step, op)
                    else:
                        _strided_math_unary(<unsigned char *>a._storage.data + offset, target, inner, step, op)
                elif kind == INT:
                    _strided_math_integer(<int64_t *>a._storage.data + offset,
                                          <int64_t *>result._storage.data + row * inner, inner, step, op)
                else:
                    _strided_math_integer(<unsigned char *>a._storage.data + offset,
                                          <unsigned char *>result._storage.data + row * inner, inner, step, op)
        return _scalar_result(result, _is_scalar_input(value))
    result = _new_array(a._shape, kind)
    for i in range(a.size):
        offset = a._linear_offset(i)
        if kind != FLOAT:
            ix = _read_int(a._storage, offset)
            if op == 0: ix = -ix if ix < 0 else ix
            elif op == 10: ix = (ix > 0) - (ix < 0)
            _write_int(result._storage, i, ix)
            continue
        x = _read_double(a._storage, offset)
        if op == 0: z = c_fabs(x)
        elif op == 1: z = c_sin(x)
        elif op == 2: z = c_cos(x)
        elif op == 3: z = c_tan(x)
        elif op == 4: z = acos(x)
        elif op == 5: z = c_sqrt(x)
        elif op == 6: z = c_floor(x)
        elif op == 7: z = c_ceil(x)
        elif op == 9: z = nearbyint(x)
        elif op == 10: z = x if c_isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))
        else: z = x
        _write_double(result._storage, i, z)
    return _scalar_result(result, _is_scalar_input(value))


cdef inline void _masked_float_transcendental(double *source, double *target,
                                              unsigned char *selected,
                                              Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i
    if op == 5:
        for i in range(size):
            if selected[i]:
                target[i] = c_sqrt(source[i])
    else:
        for i in range(size):
            if selected[i]:
                target[i] = c_sin(source[i])


cdef object _masked_transcendental(object value, int op, object out, object where):
    cdef nvarray a = _as_array(value), result, mask, output
    cdef Py_ssize_t i, j, block, offset, size
    cdef double x
    cdef double *source
    cdef double *target
    cdef unsigned char *selected
    if out is None and isinstance(where, nvarray):
        mask = where
        if (a._storage.kind == FLOAT and mask._storage.kind == BOOL
                and a._shape == mask._shape
                and _is_contiguous(a) and _is_contiguous(mask)):
            result = _new_array(a._shape, FLOAT)
            size = _shape_size(a._shape)
            source = <double *>a._storage.data + a._offset
            target = <double *>result._storage.data
            selected = <unsigned char *>mask._storage.data + mask._offset
            _masked_float_transcendental(source, target, selected, size, op)
            return result
    if isinstance(where, nvarray) and isinstance(out, nvarray):
        mask, output = where, out
        if (a._storage.kind == FLOAT and output._storage.kind == FLOAT
                and mask._storage.kind == BOOL
                and a._shape == output._shape == mask._shape
                and _is_contiguous(a) and _is_contiguous(output) and _is_contiguous(mask)
                and a._storage is not output._storage
                and mask._storage is not output._storage
                and not a._storage.has_buffer and not output._storage.has_buffer
                and not mask._storage.has_buffer):
            output._require_writable()
            size = _shape_size(a._shape)
            source = <double *>a._storage.data + a._offset
            target = <double *>output._storage.data + output._offset
            selected = <unsigned char *>mask._storage.data + mask._offset
            _masked_float_transcendental(source, target, selected, size, op)
            return output
    if where is True and isinstance(out, nvarray):
        output = out
        if (a._storage.kind == FLOAT and output._storage.kind == FLOAT
                and a._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(output)
                and a._storage is not output._storage
                and not a._storage.has_buffer and not output._storage.has_buffer):
            output._require_writable()
            size = _shape_size(a._shape)
            source = <double *>a._storage.data + a._offset
            target = <double *>output._storage.data + output._offset
            if op == 5 and size:
                _contiguous_sqrt_float(source, target, size)
            elif op == 1:
                for i in range(0, size, 32):
                    block = size - i if size - i < 32 else 32
                    if not nvarray_vector_trig(source + i, NULL, target + i, block, op):
                        for j in range(block):
                            target[i + j] = c_sin(source[i + j])
            return output
    result, mask, output = _elementwise_options(a._shape, FLOAT, out, where)
    for i in range(result.size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        offset = _fast_broadcast_offset(a, result, i)
        x = _read_double(a._storage, offset)
        _write_double(result._storage, i, c_sin(x) if op == 1 else c_sqrt(x))
    return _elementwise_output(result, mask, output)


def abs(value, out=None, *, where=True):
    """Return elementwise absolute values; `absolute` is an alias."""
    if out is None and where is True:
        return _math_unary(value, 0)
    return _unary(value, 1, out, where)
absolute = abs
def negative(value, out=None, *, where=True):
    """Negate elements; Boolean inputs are unsupported."""
    return _unary(value, 0, out, where)
def positive(value, out=None, *, where=True):
    """Return a positive copy; Boolean inputs are unsupported."""
    return _unary(value, 3, out, where)
def invert(value, out=None, *, where=True):
    """Invert integer bits or Boolean values elementwise."""
    return _unary(value, 2, out, where)
bitwise_not = invert
bitwise_invert = invert
def sin(value, out=None, *, where=True):
    """Compute sines elementwise; vector results can differ slightly from scalar results."""
    if out is None and where is True:
        return _math_unary(value, 1)
    return _masked_transcendental(value, 1, out, where)
def cos(value):
    """Compute cosines elementwise; vector results can differ slightly from scalar results."""
    return _math_unary(value, 2)
def tan(value):
    """Compute tangents elementwise."""
    return _math_unary(value, 3)
def arccos(value):
    """Compute inverse cosines elementwise; vector results can differ slightly from scalar results."""
    return _math_unary(value, 4)
def sqrt(value, out=None, *, where=True):
    """Compute square roots elementwise."""
    if out is None and where is True:
        return _math_unary(value, 5)
    return _masked_transcendental(value, 5, out, where)
def floor(value):
    """Round elements toward negative infinity."""
    return _math_unary(value, 6)
def ceil(value):
    """Round elements toward positive infinity."""
    return _math_unary(value, 7)
def radians(value):
    """Convert angles from degrees to float64 radians; `deg2rad` is an alias."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t i, size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef double factor
    cdef double *out
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    factor = math.pi / 180.0
    out = <double *>result._storage.data
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double *>a._storage.data + a._offset
            for i in range(size):
                out[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>(bools[i] != 0) * factor
    else:
        _strided_scale_rows(a, out, size, factor)
    return result


def degrees(value):
    """Convert angles from radians to float64 degrees; `rad2deg` is an alias."""
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t i, size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef double factor
    cdef double *out
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef fexcept_t saved_overflow
    cdef int overflow
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    factor = 180.0 / math.pi
    if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and a._ndim == 1 and 2 <= size <= 3 and a._storage.kind == FLOAT):
        floats = <double *>a._storage.data + a._offset
        for i in range(size):
            if not _small_float_safe(floats[i * a._steps[0]]):
                break
        else:
            out = <double *>result._storage.data
            for i in range(size):
                out[i] = floats[i * a._steps[0]] * factor
            return result
    if fegetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(FE_OVERFLOW) != 0:
        raise RuntimeError("could not clear floating-point exception state")
    out = <double *>result._storage.data
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double *>a._storage.data + a._offset
            for i in range(size):
                out[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>(bools[i] != 0) * factor
    else:
        _strided_scale_rows(a, out, size, factor)
    overflow = fetestexcept(FE_OVERFLOW)
    if fesetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if overflow:
        warnings.warn("overflow encountered in degrees", RuntimeWarning, stacklevel=2)
    return result


deg2rad = radians
rad2deg = degrees


def round(value, decimals=0, out=None):
    """Round to decimal places with ties to even; `around` is an alias.

    Scaling can differ from Python's scalar `round` and can overflow for
    extreme magnitudes. `out` must be a writable same-shape array of a
    compatible dtype. Boolean input with zero decimals and no `out` retains
    Boolean dtype. Nonzero Boolean decimal rounding requires a float output;
    negative-decimal integer rounding also requires float `out` when supplied.
    """
    cdef object digits
    cdef nvarray a, output = None
    cdef int input_kind
    cdef object result
    cdef double scale
    if out is None and type(decimals) is int and decimals == 0:
        return _math_unary(value, 9)
    digits = operator.index(decimals)
    a = _as_array(value)
    input_kind = a._storage.kind
    if out is not None:
        if not isinstance(out, nvarray):
            raise TypeError("out must be a nvarray")
        output = out
        if _is_scalar_input(value) or output._shape != a._shape:
            raise ValueError("out has an incompatible shape")
        output._require_writable()
        if output._storage.kind > a._storage.kind:
            raise TypeError("cannot cast result to out dtype")
        if digits < 0 and a._storage.kind == INT and output._storage.kind != FLOAT:
            raise TypeError("cannot round integers to negative decimals into an integer out")
        if input_kind == BOOL and output._storage.kind != FLOAT:
            raise TypeError("cannot round Boolean values into a non-float out")
    if input_kind == BOOL and digits != 0 and output is None:
        raise TypeError("decimal rounding is not supported for Boolean arrays")
    if digits == 0 or (a._storage.kind == INT and digits > 0):
        result = _math_unary(value, 9)
    else:
        if a._storage.kind != FLOAT:
            a = a.astype(float)
        scale = INFINITY if builtins.abs(digits) > 308 else c_pow(10.0, <double>builtins.abs(digits))
        if digits > 0:
            result = divide(rint(multiply(a, scale)), scale)
        else:
            result = multiply(rint(divide(a, scale)), scale)
        if input_kind == INT and output is None:
            result = (<nvarray>result).astype(int)
        if _is_scalar_input(value):
            result = _scalar_result(result, True)
    if output is not None:
        output._assign(result)
        return output
    return result


around = round


def rint(value):
    """Round elements to the nearest integer as floats, with ties to even."""
    cdef nvarray a = _as_array(value)
    if a._storage.kind != FLOAT:
        a = a.astype(float)
    result = _math_unary(a, 9)
    return _scalar_result(result, _is_scalar_input(value))


def sign(value):
    """Return the sign of each element."""
    return _math_unary(value, 10)



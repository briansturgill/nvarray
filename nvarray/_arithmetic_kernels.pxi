@cython.cdivision(True)
cdef inline int64_t _floor_divide_int(int64_t left, int64_t right) noexcept:
    cdef int64_t quotient = left / right
    cdef int64_t remainder = left % right
    if remainder != 0 and ((left < 0) != (right < 0)):
        quotient -= 1
    return quotient


cdef void _contiguous_floor_divide_int(const int64_t *left, const int64_t *right,
                                       int64_t *out, Py_ssize_t size,
                                       Py_ssize_t left_step, Py_ssize_t right_step,
                                       bint *divide_by_zero, bint *overflow) noexcept:
    cdef Py_ssize_t i, shift = 0, slot, repeats
    cdef int64_t x, y
    cdef int64_t keys[32]
    cdef int64_t values[32]
    cdef unsigned char valid[32]
    cdef uint64_t magnitude, quotient, mask, sampled
    if left_step == 0 and size >= 64 and (right_step == 1 or right_step == -1):
        sampled = 0
        repeats = 0
        for i in range(8):
            y = right[i * right_step]
            slot = <Py_ssize_t>(<uint64_t>y & 31)
            mask = (<uint64_t>1) << slot
            if sampled & mask and keys[slot] == y:
                repeats += 1
            keys[slot] = y
            sampled |= mask
        if repeats >= 2:
            memset(valid, 0, sizeof(valid))
            x = left[0]
            for i in range(size):
                y = right[i * right_step]
                slot = <Py_ssize_t>(<uint64_t>y & 31)
                if valid[slot] and keys[slot] == y:
                    out[i] = values[slot]
                else:
                    if y == 0:
                        out[i] = 0
                        divide_by_zero[0] = True
                    elif x == INT64_MIN and y == -1:
                        out[i] = x
                        overflow[0] = True
                    else:
                        out[i] = _floor_divide_int(x, y)
                    keys[slot] = y
                    values[slot] = out[i]
                    valid[slot] = 1
            return
    if right_step == 0:
        y = right[0]
        magnitude = <uint64_t>y if y >= 0 else <uint64_t>0 - <uint64_t>y
        if magnitude and (magnitude & (magnitude - 1)) == 0:
            while magnitude >> shift != 1:
                shift += 1
            if shift == 0:
                if y > 0:
                    for i in range(size):
                        out[i] = left[i * left_step]
                else:
                    for i in range(size):
                        x = left[i * left_step]
                        out[i] = <int64_t>(<uint64_t>0 - <uint64_t>x)
                        overflow[0] |= x == INT64_MIN
                return
            mask = magnitude - 1
            if y > 0:
                for i in range(size):
                    x = left[i * left_step]
                    out[i] = <int64_t>(<uint64_t>x >> shift if x >= 0
                                       else ~((~<uint64_t>x) >> shift))
            else:
                for i in range(size):
                    x = left[i * left_step]
                    quotient = (<uint64_t>x >> shift if x >= 0
                                else ~((~<uint64_t>x) >> shift))
                    out[i] = <int64_t>(~quotient + ((<uint64_t>x & mask) == 0))
            return
    for i in range(size):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 1:
            out[i] = x
        elif y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = x
            overflow[0] = True
        else:
            out[i] = _floor_divide_int(x, y)


@cython.cdivision(True)
cdef inline double _floor_divide_float(double x, double y) noexcept:
    cdef double remainder, quotient, rounded
    if y == 0:
        return x / y
    remainder = fmod(x, y)
    quotient = (x - remainder) / y
    if remainder != 0 and isless(remainder, 0) != isless(y, 0):
        quotient -= 1.0
    if quotient == 0:
        return c_copysign(0.0, x / y)
    rounded = c_floor(quotient)
    if isgreater(quotient - rounded, 0.5):
        rounded += 1.0
    return rounded


cdef void _contiguous_floor_divide_float(const double *left, const double *right,
                                         double *out, Py_ssize_t size,
                                         Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = _floor_divide_float(left[i * left_step], right[i * right_step])


@cython.cdivision(True)
cdef inline int64_t _remainder_int(int64_t x, int64_t y) noexcept:
    cdef int64_t result = x % y
    if result != 0 and ((x < 0) != (y < 0)):
        result += y
    return result


cdef void _masked_integer_division(const int64_t *left, const int64_t *right,
                                   const unsigned char *mask, int64_t *out,
                                   Py_ssize_t size, Py_ssize_t left_step,
                                   Py_ssize_t right_step, Py_ssize_t mask_step,
                                   Py_ssize_t out_step, int op,
                                   bint *divide_by_zero, bint *overflow) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        if not mask[i * mask_step]:
            continue
        x, y = left[i * left_step], right[i * right_step]
        if y == 0:
            out[i * out_step] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i * out_step] = x if op == 14 else 0
            if op == 14:
                overflow[0] = True
        elif op == 14:
            out[i * out_step] = _floor_divide_int(x, y)
        else:
            out[i * out_step] = _remainder_int(x, y)


cdef void _contiguous_remainder_int(const int64_t *left, const int64_t *right,
                                    int64_t *out, Py_ssize_t size,
                                    Py_ssize_t left_step, Py_ssize_t right_step,
                                    bint *divide_by_zero) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = 0
        else:
            out[i] = _remainder_int(x, y)


cdef inline double _remainder_float(double x, double y) noexcept:
    cdef double result
    if c_isnan(x) or c_isnan(y):
        return x + y
    result = fmod(x, y)
    if not c_isnan(result):
        if result == 0:
            result = c_copysign(0.0, y)
        elif (result < 0) != (y < 0):
            result += y
    return result


cdef bint _finite_integral_float_53(const double *value) noexcept:
    cdef uint64_t bits, magnitude, fraction_mask
    cdef int exponent
    memcpy(&bits, value, sizeof(bits))
    magnitude = bits & <uint64_t>0x7fffffffffffffff
    if magnitude == 0:
        return True
    exponent = <int>(magnitude >> 52)
    if exponent < 1023 or exponent > 1076:
        return False
    if exponent == 1076:
        return magnitude == <uint64_t>0x4340000000000000
    if exponent >= 1075:
        return True
    fraction_mask = (<uint64_t>1 << (1075 - exponent)) - 1
    return (magnitude & fraction_mask) == 0


@cython.cdivision(True)
cdef void _masked_integral_float_division(
        const double *floats, const int64_t *integers, const unsigned char *mask,
        double *out, Py_ssize_t size, Py_ssize_t float_step, Py_ssize_t integer_step,
        Py_ssize_t mask_step, Py_ssize_t out_step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y, result
    cdef double dividend, divisor
    for i in range(size):
        if mask[i * mask_step]:
            if reverse:
                x = integers[i * integer_step]
                y = <int64_t>floats[i * float_step]
            else:
                x = <int64_t>floats[i * float_step]
                y = integers[i * integer_step]
            if op == 3:
                if reverse:
                    dividend = <double>x
                    divisor = floats[i * float_step]
                else:
                    dividend = floats[i * float_step]
                    divisor = <double>y
                out[i * out_step] = dividend / divisor
                continue
            result = _floor_divide_int(x, y) if op == 14 else _remainder_int(x, y)
            if result:
                out[i * out_step] = <double>result
            elif op == 14:
                if reverse:
                    dividend = <double>x
                    divisor = floats[i * float_step]
                else:
                    dividend = floats[i * float_step]
                    divisor = <double>y
                out[i * out_step] = c_copysign(0.0, dividend / divisor)
            else:
                out[i * out_step] = c_copysign(0.0, <double>y)


cdef void _masked_integer_output(const uint64_t *left, const uint64_t *right,
                                const unsigned char *mask, uint64_t *out,
                                Py_ssize_t size, Py_ssize_t left_step,
                                Py_ssize_t right_step, Py_ssize_t mask_step,
                                Py_ssize_t out_step, int op) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        for i in range(size):
            if mask[i * mask_step]:
                out[i * out_step] = left[i * left_step] + right[i * right_step]
    elif op == 1:
        for i in range(size):
            if mask[i * mask_step]:
                out[i * out_step] = left[i * left_step] - right[i * right_step]
    else:
        for i in range(size):
            if mask[i * mask_step]:
                out[i * out_step] = left[i * left_step] * right[i * right_step]


cdef void _masked_integer_equality(const int64_t *left, const int64_t *right,
                                   const unsigned char *mask, unsigned char *out,
                                   Py_ssize_t size, Py_ssize_t left_step,
                                   Py_ssize_t right_step, Py_ssize_t mask_step,
                                   Py_ssize_t out_step, bint unequal) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        if mask[i * mask_step]:
            out[i * out_step] = (left[i * left_step] == right[i * right_step]) != unequal


@cython.cdivision(True)
cdef void _contiguous_integer_true_division(const int64_t *left, const int64_t *right,
                                             double *out, Py_ssize_t size,
                                             bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        if right[i] == 0:
            break
    else:
        for i in range(size):
            out[i] = <double>left[i] / <double>right[i]
        return
    for i in range(size):
        out[i] = _divide_with_zero(<double>left[i], <double>right[i],
                                   divide_by_zero, invalid)


cdef void _masked_integer_true_division(const int64_t *left, const int64_t *right,
                                       const unsigned char *mask, double *out,
                                       Py_ssize_t size, Py_ssize_t left_step,
                                       Py_ssize_t right_step, Py_ssize_t mask_step,
                                       Py_ssize_t output_step,
                                       bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    for i in range(size):
        if mask[i * mask_step]:
            x = <double>left[i * left_step]
            y = <double>right[i * right_step]
            out[i * output_step] = _divide_with_zero(x, y, divide_by_zero, invalid)


cdef void _masked_mixed_float_division(double *floats, _bitwise_type *other,
                                      unsigned char *mask, double *out,
                                      Py_ssize_t size, Py_ssize_t float_step,
                                      Py_ssize_t other_step, Py_ssize_t mask_step,
                                      int op, bint reverse,
                                      bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    for i in range(size):
        if not mask[i * mask_step]:
            continue
        if reverse:
            x = <double>_numeric_value(other[i * other_step])
            y = floats[i * float_step]
        else:
            x = floats[i * float_step]
            y = <double>_numeric_value(other[i * other_step])
        if op == 3:
            out[i] = _divide_with_zero(x, y, divide_by_zero, invalid)
        elif op == 4:
            out[i] = _remainder_float(x, y)
        elif op == 14:
            out[i] = _floor_divide_float(x, y)
        else:
            out[i] = c_pow(x, y)


cdef void _masked_integral_mixed_power(double *floats, int64_t *integers,
                                       unsigned char *mask, double *out,
                                       Py_ssize_t size, Py_ssize_t float_step,
                                       Py_ssize_t integer_step, Py_ssize_t mask_step,
                                       Py_ssize_t output_step, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        for i in range(size):
            if mask[i * mask_step]:
                out[i * output_step] = c_pow(<double>integers[i * integer_step],
                                             floats[i * float_step])
    else:
        for i in range(size):
            if mask[i * mask_step]:
                out[i * output_step] = c_pow(floats[i * float_step],
                                             <double>integers[i * integer_step])


cdef void _contiguous_remainder_float(const double *left, const double *right,
                                      double *out, Py_ssize_t size,
                                      Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = _remainder_float(left[i * left_step], right[i * right_step])


cdef inline int64_t _power_int(int64_t x, int64_t y) noexcept:
    cdef uint64_t base = <uint64_t>x, exponent = <uint64_t>y, result = 1
    while exponent:
        if exponent & 1:
            result *= base
        base *= base
        exponent >>= 1
    return <int64_t>result


cdef void _masked_integer_power(const int64_t *left, const int64_t *right,
                                const unsigned char *mask, int64_t *out,
                                Py_ssize_t size, Py_ssize_t left_step,
                                Py_ssize_t right_step, Py_ssize_t mask_step,
                                Py_ssize_t out_step) except *:
    cdef Py_ssize_t i
    cdef int64_t exponent
    for i in range(size):
        if mask[i * mask_step]:
            exponent = right[i * right_step]
            if exponent < 0:
                raise ValueError("integers to negative powers are not supported")
            out[i * out_step] = _power_int(left[i * left_step], exponent)


cdef void _contiguous_power_int(const int64_t *left, const int64_t *right,
                                int64_t *out, Py_ssize_t size,
                                Py_ssize_t left_step, Py_ssize_t right_step) except *:
    cdef Py_ssize_t i
    cdef int64_t exponent
    for i in range(size):
        exponent = right[i * right_step]
        if exponent < 0:
            raise ValueError("integers to negative powers are not supported")
        out[i] = _power_int(left[i * left_step], exponent)


@cython.cdivision(True)
cdef inline double _special_power_float(double value, int mode) noexcept:
    if mode == 1: return 1.0
    if mode == 2: return value
    if mode == 3: return value * value
    if mode == 4: return 1.0 / value
    return c_sqrt(value)


cdef int _scalar_power_mode(double exponent) noexcept:
    cdef uint64_t bits
    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        memcpy(&bits, &exponent, sizeof(bits))
        if bits & <uint64_t>0x7fffffffffffffff == 0: return 1
        if bits == <uint64_t>0x3ff0000000000000: return 2
        if bits == <uint64_t>0x4000000000000000: return 3
        if bits == <uint64_t>0xbff0000000000000: return 4
        if bits == <uint64_t>0x3fe0000000000000: return 5
    else:
        if exponent == 0.0: return 1
        if exponent == 1.0: return 2
        if exponent == 2.0: return 3
        if exponent == -1.0: return 4
        if exponent == 0.5: return 5
    return 0


@cython.cdivision(True)
cdef void _contiguous_power_float(const double *left, const double *right,
                                  double *out, Py_ssize_t size,
                                  Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    cdef int mode = _scalar_power_mode(right[0]) if right_step == 0 else 0
    if mode == 1:
        for i in range(size): out[i] = 1.0
    elif mode == 2:
        for i in range(size): out[i] = left[i * left_step]
    elif mode == 3:
        for i in range(size): out[i] = left[i * left_step] * left[i * left_step]
    elif mode == 4:
        for i in range(size): out[i] = 1.0 / left[i * left_step]
    elif mode == 5:
        for i in range(size): out[i] = c_sqrt(left[i * left_step])
    else:
        for i in range(size):
            out[i] = c_pow(left[i * left_step], right[i * right_step])


cdef bint _broadcast_division_rows(nvarray a, nvarray b, nvarray result,
                                    Py_ssize_t size, int op,
                                    bint *divide_by_zero, bint *overflow) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iout
    cdef double *xp
    cdef double *yp
    cdef double *fout
    if op not in (4, 5, 14) or a._storage.kind != b._storage.kind:
        return False
    if a._storage.kind not in (INT, FLOAT):
        return False
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT:
            ip = <int64_t *>a._storage.data + it.ai
            jp = <int64_t *>b._storage.data + it.bi
            iout = <int64_t *>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_int(ip, jp, iout, it.inner, it.step_a, it.step_b,
                                          divide_by_zero)
            elif op == 5:
                _contiguous_power_int(ip, jp, iout, it.inner, it.step_a, it.step_b)
            else:
                _contiguous_floor_divide_int(ip, jp, iout, it.inner, it.step_a, it.step_b,
                                             divide_by_zero, overflow)
        else:
            xp = <double *>a._storage.data + it.ai
            yp = <double *>b._storage.data + it.bi
            fout = <double *>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_float(xp, yp, fout, it.inner, it.step_a, it.step_b)
            elif op == 5:
                for i in range(it.inner):
                    fout[i] = c_pow(xp[i * it.step_a], yp[i * it.step_b])
            else:
                _contiguous_floor_divide_float(xp, yp, fout, it.inner, it.step_a, it.step_b)
        _broadcast_rows_next(&it)
    return True


@cython.cdivision(True)
cdef inline void _divmod_int(int64_t x, int64_t y, int64_t *quotient, int64_t *remainder,
                             bint *divide_by_zero, bint *overflow) noexcept:
    if y == 0:
        quotient[0] = remainder[0] = 0
        divide_by_zero[0] = True
    elif x == INT64_MIN and y == -1:
        quotient[0], remainder[0] = x, 0
        overflow[0] = True
    else:
        quotient[0] = x / y
        remainder[0] = x % y
        if remainder[0] != 0 and ((x < 0) != (y < 0)):
            quotient[0] -= 1
            remainder[0] += y


@cython.cdivision(True)
cdef inline void _divmod_float(double x, double y, double *quotient, double *remainder) noexcept:
    cdef double rem = fmod(x, y)
    cdef double div, rounded
    remainder[0] = rem
    if y == 0:
        quotient[0] = x / y
        return
    div = (x - rem) / y
    if rem != 0 and isless(rem, 0) != isless(y, 0):
        remainder[0] = rem + y
        div -= 1.0
    elif rem == 0:
        remainder[0] = c_copysign(0.0, y)
    if div == 0:
        quotient[0] = c_copysign(0.0, x / y)
    else:
        rounded = c_floor(div)
        if isgreater(div - rounded, 0.5):
            rounded += 1.0
        quotient[0] = rounded


cdef object _divmod(object left, object right, object out, object where):
    cdef nvarray a = None, b = None, scalar_array = None
    cdef nvarray quotient, remainder, mask = None, quotient_out = None, remainder_out = None
    cdef object scalar_value = None, qout = None, rout = None
    cdef tuple shape
    cdef int kind, scalar_kind, scalar_overflow
    cdef bint reverse = False, options = out is not None or where is not True
    cdef bint divide_by_zero = False, overflow = False, contiguous
    cdef Py_ssize_t i, ai, bi, size, left_step, right_step, row
    cdef Py_ssize_t inner_pos = 0
    cdef _BroadcastRows broadcast_rows
    cdef int64_t scalar_int = 0, ix, iy, iq, ir
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iqp
    cdef int64_t *irp
    cdef double scalar = 0.0, x, y, q, r
    cdef double *xp
    cdef double *yp
    cdef double *qp
    cdef double *rp
    cdef fexcept_t saved_errors

    if out is not None:
        if not isinstance(out, tuple) or len(out) != 2:
            raise ValueError("out must contain exactly two arrays")
        qout, rout = out
        options = qout is not None or rout is not None or where is not True

    if not options and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (a._ndim == 1 and b._ndim == 1 and a._storage.kind == FLOAT
                and b._storage.kind == FLOAT and 0 < a._dims[0] <= 4
                and a._dims[0] == b._dims[0] and a._steps[0] == 1 and b._steps[0] == 1):
            quotient = _new_array(a._shape, FLOAT, False)
            remainder = _new_array(a._shape, FLOAT, False)
            xp = <double *>a._storage.data + a._offset
            yp = <double *>b._storage.data + b._offset
            qp = <double *>quotient._storage.data
            rp = <double *>remainder._storage.data
            _begin_float_errors(&saved_errors)
            for i in range(a._dims[0]):
                _divmod_float(xp[i], yp[i], qp + i, rp + i)
            _finish_float_errors(&saved_errors, 18, False, False)
            return quotient, remainder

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
            if scalar_overflow:
                if scalar_array._storage.kind == FLOAT:
                    scalar = PyLong_AsDouble(scalar_value)
                else:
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
        shape = scalar_array._shape
        kind = FLOAT if scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT else INT
    else:
        a, b = _as_array(left), _as_array(right)
        shape = a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
        kind = FLOAT if a._storage.kind == FLOAT or b._storage.kind == FLOAT else INT

    if options:
        if qout is None and rout is not None:
            remainder, mask, remainder_out = _elementwise_options(shape, kind, rout, where)
            quotient, mask, quotient_out = _elementwise_options(remainder._shape, kind, qout, where)
        else:
            quotient, mask, quotient_out = _elementwise_options(shape, kind, qout, where)
            remainder, mask, remainder_out = _elementwise_options(quotient._shape, kind, rout, where)
        if quotient._shape != remainder._shape:
            raise ValueError("out arrays must have the same broadcast shape")
        if mask is not None and (quotient_out is not None or remainder_out is not None):
            mask = mask.copy()
    else:
        quotient = _new_array(shape, kind, False)
        remainder = _new_array(shape, kind, False)
    size = quotient.size

    if kind == FLOAT and size:
        _begin_float_errors(&saved_errors)

    contiguous = mask is None and (
        (scalar_array is not None and scalar_array._shape == quotient._shape
         and scalar_array._storage.kind == kind and _is_contiguous(scalar_array))
        or (scalar_array is None and a._shape == quotient._shape and b._shape == quotient._shape
            and a._storage.kind == kind and b._storage.kind == kind
            and _is_contiguous(a) and _is_contiguous(b)))
    if contiguous and size:
        left_step, right_step = 1, 1
        if scalar_array is not None:
            if reverse:
                left_step = 0
            else:
                right_step = 0
        if kind == INT:
            ip = &scalar_int if reverse else <int64_t *>a._storage.data + a._offset
            jp = &scalar_int if scalar_array is not None and not reverse else <int64_t *>b._storage.data + b._offset
            iqp = <int64_t *>quotient._storage.data
            irp = <int64_t *>remainder._storage.data
            for i in range(size):
                _divmod_int(ip[i * left_step], jp[i * right_step], iqp + i, irp + i,
                            &divide_by_zero, &overflow)
        else:
            xp = &scalar if reverse else <double *>a._storage.data + a._offset
            yp = &scalar if scalar_array is not None and not reverse else <double *>b._storage.data + b._offset
            qp = <double *>quotient._storage.data
            rp = <double *>remainder._storage.data
            for i in range(size):
                _divmod_float(xp[i * left_step], yp[i * right_step], qp + i, rp + i)
    elif (size and not options and scalar_array is not None
            and scalar_array._ndim >= 1 and scalar_array._storage.kind == kind == INT):
        _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, quotient, size)
        for row in range(broadcast_rows.rows):
            ip = <int64_t *>scalar_array._storage.data + broadcast_rows.ai
            iqp = <int64_t *>quotient._storage.data + row * broadcast_rows.inner
            irp = <int64_t *>remainder._storage.data + row * broadcast_rows.inner
            if reverse:
                for i in range(broadcast_rows.inner):
                    _divmod_int(scalar_int, ip[i * broadcast_rows.step_a], iqp + i, irp + i,
                                &divide_by_zero, &overflow)
            else:
                for i in range(broadcast_rows.inner):
                    _divmod_int(ip[i * broadcast_rows.step_a], scalar_int, iqp + i, irp + i,
                                &divide_by_zero, &overflow)
            _broadcast_rows_next(&broadcast_rows)
    elif (size and not options and scalar_array is None
            and a._storage.kind == b._storage.kind == kind):
        _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for row in range(broadcast_rows.rows):
            if kind == INT:
                ip = <int64_t *>a._storage.data + broadcast_rows.ai
                jp = <int64_t *>b._storage.data + broadcast_rows.bi
                iqp = <int64_t *>quotient._storage.data + row * broadcast_rows.inner
                irp = <int64_t *>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_int(ip[i * broadcast_rows.step_a], jp[i * broadcast_rows.step_b],
                                iqp + i, irp + i, &divide_by_zero, &overflow)
            else:
                xp = <double *>a._storage.data + broadcast_rows.ai
                yp = <double *>b._storage.data + broadcast_rows.bi
                qp = <double *>quotient._storage.data + row * broadcast_rows.inner
                rp = <double *>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_float(xp[i * broadcast_rows.step_a], yp[i * broadcast_rows.step_b],
                                  qp + i, rp + i)
            _broadcast_rows_next(&broadcast_rows)
    else:
        if scalar_array is None and not options:
            _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for i in range(size):
            if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, quotient, i)):
                continue
            if scalar_array is None and not options:
                ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
                bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
                inner_pos += 1
                if inner_pos == broadcast_rows.inner:
                    inner_pos = 0
                    _broadcast_rows_next(&broadcast_rows)
            elif scalar_array is None:
                ai = _fast_broadcast_offset(a, quotient, i)
                bi = _fast_broadcast_offset(b, quotient, i)
            else:
                ai = bi = _fast_broadcast_offset(scalar_array, quotient, i)
            if kind == INT:
                ix = scalar_int if reverse else _read_int(a._storage, ai)
                iy = scalar_int if scalar_array is not None and not reverse else _read_int(b._storage, bi)
                _divmod_int(ix, iy, &iq, &ir, &divide_by_zero, &overflow)
                _write_int(quotient._storage, i, iq)
                _write_int(remainder._storage, i, ir)
            else:
                x = scalar if reverse else _read_double(a._storage, ai)
                y = scalar if scalar_array is not None and not reverse else _read_double(b._storage, bi)
                _divmod_float(x, y, &q, &r)
                _write_double(quotient._storage, i, q)
                _write_double(remainder._storage, i, r)

    if kind == FLOAT and size:
        _finish_float_errors(&saved_errors, 18, False, False)
    elif divide_by_zero:
        warnings.warn("divide by zero encountered in divmod", RuntimeWarning, stacklevel=2)
    if overflow:
        warnings.warn("overflow encountered in divmod", RuntimeWarning, stacklevel=2)

    if options:
        return (_elementwise_output(quotient, mask, quotient_out),
                _elementwise_output(remainder, mask, remainder_out))
    if _is_scalar_input(left) and _is_scalar_input(right):
        return _scalar_result(quotient, True), _scalar_result(remainder, True)
    return quotient, remainder



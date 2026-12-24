@cython.cdivision(True)
cdef bint _inplace_float_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef double scalar = 0.0
    cdef double *out
    cdef double *rhs
    cdef Py_ssize_t step
    cdef uint64_t unsafe = 0, limit
    if a._storage.kind != FLOAT:
        return False
    if not _is_contiguous(a):
        # An augmented update must leave the source intact if an arithmetic
        # warning raises. Bound both operands before writing any element.
        if (
            a._ndim != 1
            or not a._steps[0]
            or op > 2
            or not NVARRAY_IEEE_BINARY64
            or sizeof(double) != sizeof(uint64_t)
            or (type(value) is not int and type(value) is not float)
        ):
            return False
        scalar = (
            PyFloat_AS_DOUBLE(value)
            if type(value) is float
            else <double>PyLong_AsLongLong(value)
        )
        if not _small_float_safe(scalar):
            return False
        step = a._steps[0]
        size = a._dims[0]
        if not size:
            return True
        out = <double*>a._storage.data + a._offset
        limit = _float_magnitude_bits(1e150)
        if step == 2:
            for i in range(size):
                unsafe |= _float_magnitude_bits(out[2 * i]) > limit
        else:
            for i in range(size):
                unsafe |= _float_magnitude_bits(out[i * step]) > limit
        if unsafe:
            return False
        if op == 0:
            for i in range(size):
                out[i * step] += scalar
        elif op == 1:
            for i in range(size):
                out[i * step] -= scalar
        else:
            for i in range(size):
                out[i * step] *= scalar
        return True
    if type(value) is int:
        scalar = <double>PyLong_AsLongLong(value)
    elif type(value) is float:
        scalar = PyFloat_AsDouble(value)
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if a._shape != b._shape:
            return op == 3 and _inplace_column_divide(a, b, False)
        if (
            b._storage.kind != FLOAT
            or not _is_contiguous(b)
            or (a._storage == b._storage and a._offset != b._offset)
        ):
            return False
    else:
        return False
    size = _array_size(a)
    if size == 0:
        return True
    if (
        b is not None
        and (a._storage.has_buffer or b._storage.has_buffer)
        and <double*>a._storage.data + a._offset != <double*>b._storage.data + b._offset
        and _contiguous_storage_overlaps(a, size, b, size)
    ):
        return False
    out = <double*>a._storage.data + a._offset
    if b is None:
        if op == 3 and scalar == 0:
            return False
        if op == 0:
            for i in range(size):
                out[i] += scalar
        elif op == 1:
            for i in range(size):
                out[i] -= scalar
        elif op == 2:
            for i in range(size):
                out[i] *= scalar
        else:
            for i in range(size):
                out[i] /= scalar
    else:
        rhs = <double*>b._storage.data + b._offset
        if op == 3:
            if NVARRAY_IEEE_BINARY64 and nvarray_can_divide_without_warning():
                # A zero must take the warning path before the first write.
                if not _nonzero_divisors(rhs, size):
                    return False
                _float_array_divide(out, rhs, out, size)
                return True
            for i in range(size):
                if rhs[i] == 0:
                    return False
        if op == 0:
            for i in range(size):
                out[i] += rhs[i]
        elif op == 1:
            for i in range(size):
                out[i] -= rhs[i]
        elif op == 2:
            for i in range(size):
                out[i] *= rhs[i]
        else:
            for i in range(size):
                out[i] /= rhs[i]
    return True


cdef inline uint32_t _division_exponent_flags(double value, bint divisor) noexcept:
    # Align the two highest bits of the biased exponent at bit 29.
    # Numerators reject 11 (|x| >= 2**513). Divisors also reject 00
    # (|y| < 2**-511). Even the largest allowed quotient fits in binary64.
    cdef uint64_t bits
    cdef uint32_t high
    memcpy(&bits, &value, sizeof(bits))
    high = <uint32_t>(bits >> 32)
    if divisor:
        return ~(high ^ (high >> 1))
    return high & (high >> 1)


cdef bint _bounded_division_span(
    double *values, Py_ssize_t count, bint divisor
) noexcept:
    # Check only bit 29 after combining lanes, avoiding a mask per value.
    cdef uint32_t bad[8]
    cdef uint32_t flags = 0
    cdef Py_ssize_t i = 0, lane
    for lane in range(8):
        bad[lane] = 0
    while i <= count - 8:
        for lane in range(8):
            bad[lane] |= _division_exponent_flags(values[i + lane], divisor)
        i += 8
    for lane in range(8):
        flags |= bad[lane]
    for i in range(i, count):
        flags |= _division_exponent_flags(values[i], divisor)
    return (flags & 0x20000000) == 0


cdef bint _inplace_column_divide(nvarray a, nvarray b, bint explicit_out) noexcept:
    # Both callers have verified that a is a writable contiguous float array.
    cdef Py_ssize_t size, width, rows
    cdef double *data
    cdef double *rhs
    if (
        b._storage.kind != FLOAT
        or not NVARRAY_IEEE_BINARY64
        or not _matches_singleton_column(b, a)
        or not _is_contiguous(b)
        or not nvarray_can_reorder_float_elements()
    ):
        return False
    size = _array_size(a)
    rows = _array_size(b)
    if not size or _contiguous_storage_overlaps(a, size, b, rows):
        return False
    width = a._dims[a._ndim - 1]
    data = <double*>a._storage.data + a._offset
    rhs = <double*>b._storage.data + b._offset
    # Explicit out already has a floating-point error scope. For /= prove
    # that no warning can interrupt the operation after a partial write.
    if explicit_out:
        if not _nonzero_divisors(rhs, rows):
            return False
    elif not _bounded_division_span(rhs, rows, True) or not _bounded_division_span(
        data, size, False
    ):
        return False
    nvarray_divide_inplace_column(data, rhs, rows, width)
    return True


cdef bint _inplace_integer_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef uint64_t scalar = 0
    cdef uint64_t *out
    cdef uint64_t *rhs
    cdef unsigned char *bool_out
    cdef unsigned char *bool_rhs
    if (
        a._storage.kind == FLOAT
        or not _is_contiguous(a)
        or (a._storage.kind == BOOL and op == 1)
    ):
        return False
    if type(value) is int and a._storage.kind == INT:
        scalar = <uint64_t>PyLong_AsLongLong(value)
    elif type(value) is bool:
        scalar = value is True
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if (
            b._storage.kind != a._storage.kind
            or a._shape != b._shape
            or not _is_contiguous(b)
            or (a._storage == b._storage and a._offset != b._offset)
        ):
            return False
    else:
        return False
    size = _array_size(a)
    if size == 0:
        return True
    if (
        b is not None
        and (a._storage.has_buffer or b._storage.has_buffer)
        and (
            <char*
            >a._storage.data + a._offset * _itemsize(a._storage.kind)
            !=
            <char*
            >b._storage.data + b._offset * _itemsize(b._storage.kind)
        )
        and _contiguous_storage_overlaps(a, size, b, size)
    ):
        return False
    if a._storage.kind == INT:
        out = <uint64_t*>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size):
                    out[i] += scalar
            elif op == 1:
                for i in range(size):
                    out[i] -= scalar
            else:
                for i in range(size):
                    out[i] *= scalar
        else:
            rhs = <uint64_t*>b._storage.data + b._offset
            if op == 0:
                for i in range(size):
                    out[i] += rhs[i]
            elif op == 1:
                for i in range(size):
                    out[i] -= rhs[i]
            else:
                for i in range(size):
                    out[i] *= rhs[i]
    else:
        bool_out = <unsigned char*>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size):
                    bool_out[i] = bool_out[i] != 0 or scalar != 0
            else:
                for i in range(size):
                    bool_out[i] = bool_out[i] != 0 and scalar != 0
        else:
            bool_rhs = <unsigned char*>b._storage.data + b._offset
            if op == 0:
                for i in range(size):
                    bool_out[i] = bool_out[i] != 0 or bool_rhs[i] != 0
            else:
                for i in range(size):
                    bool_out[i] = bool_out[i] != 0 and bool_rhs[i] != 0
    return True


cdef extern from *:
    """
    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_inplace_square_small_uint64(
        uint64_t *data, Py_ssize_t size) noexcept {
        const auto upper = _mm256_set1_epi64x(INT64_C(-4294967296));
        Py_ssize_t start = 0;
        for (; start <= size - 16; start += 16) {
            __m256i values[4];
            auto combined = _mm256_setzero_si256();
            for (int lane = 0; lane < 4; ++lane) {
                values[lane] = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(data + start + 4 * lane));
                combined = _mm256_or_si256(combined, values[lane]);
            }
            if (!_mm256_testz_si256(combined, upper)) break;
            for (int lane = 0; lane < 4; ++lane) {
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(data + start + 4 * lane),
                    _mm256_mul_epu32(values[lane], values[lane]));
            }
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return start;
    }
    #endif

    static Py_ssize_t nvarray_inplace_square_uint64(uint64_t *data, Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_KERNELS
        Py_ssize_t start = 0;
        for (; start <= size - 8; start += 8) {
            const auto a = vld1q_u64(data + start);
            const auto b = vld1q_u64(data + start + 2);
            const auto c = vld1q_u64(data + start + 4);
            const auto d = vld1q_u64(data + start + 6);
            const auto combined = vorrq_u64(vorrq_u64(a, b), vorrq_u64(c, d));
            const uint64_t upper = (vgetq_lane_u64(combined, 0) | vgetq_lane_u64(combined, 1)) >> 32;
            if (upper) {
                for (int j = 0; j < 8; ++j) data[start + j] *= data[start + j];
            } else {
                const auto x = vmovn_u64(a), y = vmovn_u64(b);
                const auto z = vmovn_u64(c), w = vmovn_u64(d);
                vst1q_u64(data + start, vmull_u32(x, x));
                vst1q_u64(data + start + 2, vmull_u32(y, y));
                vst1q_u64(data + start + 4, vmull_u32(z, z));
                vst1q_u64(data + start + 6, vmull_u32(w, w));
            }
        }
        return start;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (nvarray_avx2_supported()) return nvarray_inplace_square_small_uint64(data, size);
        return 0;
    #else
        return 0;
    #endif
    }

    template<int Op>
    static void nvarray_owned_integer_binary_loop(
        const int64_t *left, const int64_t *right, int64_t *__restrict out, Py_ssize_t size
    ) noexcept {
        for (Py_ssize_t i = 0; i < size; ++i) {
            if (Op == 1) out[i] = static_cast<int64_t>(
                static_cast<uint64_t>(left[i]) - static_cast<uint64_t>(right[i]));
            else if (Op == 6) out[i] = left[i] & right[i];
            else if (Op == 7) out[i] = left[i] | right[i];
            else out[i] = left[i] ^ right[i];
        }
    }

    static void nvarray_owned_integer_binary(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept {
        if (op == 1) nvarray_owned_integer_binary_loop<1>(left, right, out, size);
        else if (op == 6) nvarray_owned_integer_binary_loop<6>(left, right, out, size);
        else if (op == 7) nvarray_owned_integer_binary_loop<7>(left, right, out, size);
        else nvarray_owned_integer_binary_loop<15>(left, right, out, size);
    }
    """
    Py_ssize_t nvarray_inplace_square_uint64(uint64_t *data, Py_ssize_t size) noexcept
    void nvarray_owned_integer_binary(
        const int64_t *,
        const int64_t *,
        int64_t *,
        Py_ssize_t,
        int,
    ) noexcept


cdef bint _inplace_integer_scalar(nvarray a, object value, int op) except -1:
    cdef Py_ssize_t i, size, start = 0
    cdef int64_t scalar
    cdef int64_t *data
    cdef uint64_t *unsigned_data
    cdef volatile double scalar_float
    cdef bint divide_by_zero = False
    if (
        a._storage.kind != INT
        or not _is_contiguous(a)
        or type(value) not in (int, bool)
    ):
        return False
    scalar = PyLong_AsLongLong(value)
    if op == 4 and scalar == 0:
        return False
    scalar_float = <double>scalar
    size = _array_size(a)
    if not size:
        return True
    data = <int64_t*>a._storage.data + a._offset
    if op == 4:
        _repeated_integer_remainder(data, scalar, data, size, 1, 1, &divide_by_zero)
    elif op == 5:
        if scalar < 0:
            raise ValueError("integers to negative powers are not supported")
        if scalar == 2:
            unsigned_data = <uint64_t*>data
            if size >= 64:
                start = nvarray_inplace_square_uint64(unsigned_data, size)
            for i in range(start, size):
                unsigned_data[i] *= unsigned_data[i]
        else:
            _contiguous_power_int(data, &scalar, data, size, 1, 0)
    elif op in (6, 7, 15):
        _scalar_bitwise(data, data, size, scalar, op)
    else:
        _contiguous_scalar_shift(data, data, size, scalar, op, False)
    return True


cdef inline bint _inplace_integer_floor_divide(nvarray a, object value) except -1:
    cdef bint overflow = False
    cdef int64_t divisor
    cdef int64_t *data
    if (
        a._storage.kind != INT
        or not _is_contiguous(a)
        or type(value) not in (int, bool)
    ):
        return False
    divisor = PyLong_AsLongLong(value)
    if divisor <= 0:
        return False
    data = <int64_t*>a._storage.data + a._offset
    return _floor_divide_by_power_of_two(
        data, divisor, data, _array_size(a), 1, 1, &overflow
    )


cdef void _float_scalar_loop(
    double *source, double *out, Py_ssize_t size, double scalar, int op, bint reverse
) noexcept:
    cdef Py_ssize_t i
    if (
        NVARRAY_IEEE_BINARY64
        and op in (0, 2)
        and _float_magnitude_bits(scalar) > <uint64_t>0x7FF0000000000000
    ):
        if reverse:
            nvarray_common_commutative_arithmetic(&scalar, source, out, size, 0, 1, op)
        else:
            nvarray_common_commutative_arithmetic(source, &scalar, out, size, 1, 0, op)
        return
    if reverse:
        if op == 0:
            for i in range(size):
                out[i] = scalar + source[i]
        elif op == 1:
            for i in range(size):
                out[i] = scalar - source[i]
        else:
            for i in range(size):
                out[i] = scalar * source[i]
    else:
        if op == 0:
            for i in range(size):
                out[i] = source[i] + scalar
        elif op == 1:
            for i in range(size):
                out[i] = source[i] - scalar
        else:
            for i in range(size):
                out[i] = source[i] * scalar


cdef void _integer_scalar_loop(
    uint64_t *source,
    uint64_t *out,
    Py_ssize_t size,
    uint64_t scalar,
    Py_ssize_t step,
    int op,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        for i in range(size):
            out[i] = source[i * step] + scalar
    elif op == 1:
        if reverse:
            for i in range(size):
                out[i] = scalar - source[i * step]
        else:
            for i in range(size):
                out[i] = source[i * step] - scalar
    else:
        for i in range(size):
            out[i] = source[i * step] * scalar


cdef void _integer_scalar_rows(
    nvarray source,
    nvarray output,
    Py_ssize_t size,
    uint64_t scalar,
    int op,
    bint reverse,
) noexcept:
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
        src = <uint64_t*>source._storage.data + source._linear_offset(row * inner)
        dst = <uint64_t*>output._storage.data + output._linear_offset(row * inner)
        if output_step == 1:
            _integer_scalar_loop(src, dst, inner, scalar, source_step, op, reverse)
        elif op == 0:
            for i in range(inner):
                dst[i * output_step] = src[i * source_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner):
                    dst[i * output_step] = scalar - src[i * source_step]
            else:
                for i in range(inner):
                    dst[i * output_step] = src[i * source_step] - scalar
        else:
            for i in range(inner):
                dst[i * output_step] = src[i * source_step] * scalar


cdef void _float_scalar_compare(
    double *source, unsigned char *out, Py_ssize_t size, double scalar, int op
) noexcept:
    cdef Py_ssize_t i, start = nvarray_scalar_double_compare(
        source, scalar, out, size, op
    )
    if op == 8:
        for i in range(start, size):
            out[i] = source[i] < scalar
    elif op == 9:
        for i in range(start, size):
            out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(start, size):
            out[i] = source[i] == scalar
    elif op == 11:
        for i in range(start, size):
            out[i] = source[i] != scalar
    elif op == 12:
        for i in range(start, size):
            out[i] = source[i] > scalar
    else:
        for i in range(start, size):
            out[i] = source[i] >= scalar


cdef void _int_scalar_compare(
    int64_t *source, unsigned char *out, Py_ssize_t size, int64_t scalar, int op
) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size):
            out[i] = source[i] < scalar
    elif op == 9:
        for i in range(size):
            out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(size):
            out[i] = source[i] == scalar
    elif op == 11:
        for i in range(size):
            out[i] = source[i] != scalar
    elif op == 12:
        for i in range(size):
            out[i] = source[i] > scalar
    else:
        for i in range(size):
            out[i] = source[i] >= scalar


ctypedef fused _comparison_type:
    double
    int64_t
    unsigned char


cdef void _array_compare(
    _comparison_type *left,
    _comparison_type *right,
    unsigned char *out,
    Py_ssize_t size,
    int op,
    bint column_major=False,
) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef _comparison_type *temporary
    if _comparison_type is double:
        start = nvarray_double_compare(left, right, out, size, op, column_major)
    elif _comparison_type is int64_t:
        if size >= 16:
            start = nvarray_int64_compare(left, right, out, size, op)
    else:
        if not NVARRAY_COMMON_KERNELS and op == 12 and size >= 16:
            # Greater-than has the packed less-than result with exchanged inputs.
            temporary = left
            left = right
            right = temporary
            op = 8
        if op == 8 and size >= 16:
            start = nvarray_bool_binary(left, right, out, size, op)
    if op == 8:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) < _numeric_value(right[i])
    elif op == 9:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) <= _numeric_value(right[i])
    elif op == 10:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) == _numeric_value(right[i])
    elif op == 11:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) != _numeric_value(right[i])
    elif op == 12:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) > _numeric_value(right[i])
    else:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) >= _numeric_value(right[i])


ctypedef fused _bitwise_type:
    int64_t
    unsigned char


ctypedef fused _bitwise_result_type:
    int64_t
    unsigned char


@cython.cdivision(True)
cdef inline int64_t _shift_integer(int64_t value, int64_t count, int op) noexcept:
    cdef uint64_t bits, sign, shift
    shift = <uint64_t>count
    if op == 16:
        if shift >= 64:
            return 0
        return <int64_t>(<uint64_t>value << shift)
    bits = <uint64_t>value
    sign = <uint64_t>0 - (bits >> 63)
    if shift > 63:
        shift = 63
    # XOR around the unsigned shift restores sign extension for negative values.
    return <int64_t>(((bits ^ sign) >> shift) ^ sign)


cdef void _contiguous_shift(
    int64_t *left, int64_t *right, int64_t *out, Py_ssize_t size, int op
) noexcept:
    cdef Py_ssize_t i, start = 0
    if size >= 16:
        start = nvarray_shift_neon(left, right, out, size, op)
    if op == 16:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 16)
    else:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 17)


cdef void _strided_scalar_shift(
    int64_t *source,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t step,
    int64_t scalar,
    int op,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if not reverse and step == 1 and size >= 16:
        start = nvarray_forward_scalar_shift(source, out, size, scalar, op)
    if reverse:
        if size >= 16:
            start = nvarray_reflected_shift_neon(source, out, size, step, scalar, op)
        if op == 16:
            for i in range(start, size):
                out[i] = _shift_integer(scalar, source[i * step], 16)
        else:
            for i in range(start, size):
                out[i] = _shift_integer(scalar, source[i * step], 17)
    elif op == 16:
        for i in range(start, size):
            out[i] = _shift_integer(source[i * step], scalar, 16)
    else:
        for i in range(start, size):
            out[i] = _shift_integer(source[i * step], scalar, 17)


cdef void _contiguous_scalar_shift(
    int64_t *source, int64_t *out, Py_ssize_t size, int64_t scalar, int op, bint reverse
) noexcept:
    _strided_scalar_shift(source, out, size, 1, scalar, op, reverse)


cdef void _array_bitwise(
    _bitwise_type *left,
    _bitwise_type *right,
    _bitwise_type *out,
    Py_ssize_t size,
    int op,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _bitwise_type is int64_t and size >= 16:
        start = nvarray_integer_bitwise(left, right, out, size, op, False)
    if op == 6:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) & _numeric_value(right[i])
    elif op == 7:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) | _numeric_value(right[i])
    else:
        for i in range(start, size):
            out[i] = _numeric_value(left[i]) ^ _numeric_value(right[i])


cdef void _scalar_bitwise(
    _bitwise_type *source,
    _bitwise_result_type *out,
    Py_ssize_t size,
    int64_t scalar,
    int op,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _bitwise_type is int64_t and _bitwise_result_type is int64_t and size >= 16:
        start = nvarray_integer_bitwise(source, &scalar, out, size, op, True)
    if op == 6:
        for i in range(start, size):
            out[i] = _numeric_value(source[i]) & scalar
    elif op == 7:
        for i in range(start, size):
            out[i] = _numeric_value(source[i]) | scalar
    else:
        for i in range(start, size):
            out[i] = _numeric_value(source[i]) ^ scalar


cdef void _strided_array_bitwise(
    _bitwise_type *left,
    _bitwise_type *right,
    _bitwise_type *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
    int op,
) noexcept:
    cdef Py_ssize_t i
    if left_step == 1 and right_step == 1:
        _array_bitwise(left, right, out, size, op)
    elif left_step == 0 and right_step == 1:
        _scalar_bitwise(right, out, size, _numeric_value(left[0]), op)
    elif left_step == 1 and right_step == 0:
        _scalar_bitwise(left, out, size, _numeric_value(right[0]), op)
    elif left_step == 2 and right_step == 2:
        if op == 6:
            for i in range(size):
                out[i] = _numeric_value(left[i * 2]) & _numeric_value(right[i * 2])
        elif op == 7:
            for i in range(size):
                out[i] = _numeric_value(left[i * 2]) | _numeric_value(right[i * 2])
        else:
            for i in range(size):
                out[i] = _numeric_value(left[i * 2]) ^ _numeric_value(right[i * 2])
    elif left_step == -1 and right_step == -1:
        if op == 6:
            for i in range(size):
                out[i] = _numeric_value(left[-i]) & _numeric_value(right[-i])
        elif op == 7:
            for i in range(size):
                out[i] = _numeric_value(left[-i]) | _numeric_value(right[-i])
        else:
            for i in range(size):
                out[i] = _numeric_value(left[-i]) ^ _numeric_value(right[-i])
    elif op == 6:
        for i in range(size):
            out[i] = _numeric_value(left[i * left_step]) & _numeric_value(
                right[i * right_step]
            )
    elif op == 7:
        for i in range(size):
            out[i] = _numeric_value(left[i * left_step]) | _numeric_value(
                right[i * right_step]
            )
    else:
        for i in range(size):
            out[i] = _numeric_value(left[i * left_step]) ^ _numeric_value(
                right[i * right_step]
            )


cdef void _mixed_bitwise(
    int64_t *integers,
    unsigned char *booleans,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t int_step,
    Py_ssize_t bool_step,
    int op,
) noexcept:
    cdef Py_ssize_t i
    if int_step == 1 and bool_step == 1:
        if op == 6:
            for i in range(size):
                out[i] = integers[i] & _numeric_value(booleans[i])
        elif op == 7:
            for i in range(size):
                out[i] = integers[i] | _numeric_value(booleans[i])
        else:
            for i in range(size):
                out[i] = integers[i] ^ _numeric_value(booleans[i])
    elif int_step == 1 and bool_step == 0:
        _scalar_bitwise(integers, out, size, _numeric_value(booleans[0]), op)
    elif int_step == 0 and bool_step == 1:
        _scalar_bitwise(booleans, out, size, integers[0], op)
    elif op == 6:
        for i in range(size):
            out[i] = integers[i * int_step] & _numeric_value(booleans[i * bool_step])
    elif op == 7:
        for i in range(size):
            out[i] = integers[i * int_step] | _numeric_value(booleans[i * bool_step])
    else:
        for i in range(size):
            out[i] = integers[i * int_step] ^ _numeric_value(booleans[i * bool_step])


cdef bint _direct_output_layout(nvarray output) noexcept:
    return (
        _is_contiguous(output)
        or (output._ndim == 1 and output._steps[0] != 0)
        or (
            output._ndim == 2
            and output._steps[1] > 0
            and output._steps[0] > 0
            and output._steps[0] // output._steps[1] >= output._dims[1]
        )
        or _has_fortran_layout(output)
    )


cdef inline bint _matching_fortran_binary_output(
    nvarray a,
    nvarray b,
    nvarray output,
) noexcept:
    cdef Py_ssize_t rows, columns
    if output._ndim == 2 and a._ndim == 2 and b._ndim == 2:
        rows, columns = output._dims[0], output._dims[1]
        if rows > 1 and columns > 1:
            return (
                a._dims[0] == b._dims[0] == rows
                and a._dims[1] == b._dims[1] == columns
                and a._steps[0] == b._steps[0] == output._steps[0] == 1
                and a._steps[1] == b._steps[1] == output._steps[1] == rows
            )
    return (
        a._shape == b._shape == output._shape
        and _has_fortran_layout(output)
        and _has_fortran_layout(a)
        and _has_fortran_layout(b)
    )


cdef struct _BroadcastRows:
    Py_ssize_t inner, rows, ai, bi, step_a, step_b, ndim
    Py_ssize_t coordinates[4]
    Py_ssize_t a_steps[4]
    Py_ssize_t b_steps[4]
    Py_ssize_t dims[4]


cdef void _broadcast_rows_init(
    _BroadcastRows *it,
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    bint packed=False,
) noexcept:
    cdef Py_ssize_t axis, source_axis
    if packed:
        it.inner, it.rows = size, 1 if size else 0
        it.step_a = it.step_b = 1
        it.ai, it.bi, it.ndim = a._offset, b._offset, 1
        return
    it.inner = result._dims[result._ndim - 1]
    it.rows = size // it.inner if size else 0
    it.step_a = a._steps[a._ndim - 1] if a._dims[a._ndim - 1] != 1 else 0
    it.step_b = b._steps[b._ndim - 1] if b._dims[b._ndim - 1] != 1 else 0
    it.ai, it.bi, it.ndim = a._offset, b._offset, result._ndim
    for axis in range(result._ndim - 1):
        it.coordinates[axis] = 0
        it.dims[axis] = result._dims[axis]
        source_axis = axis - (result._ndim - a._ndim)
        it.a_steps[axis] = (
            a._steps[source_axis]
            if source_axis >= 0 and a._dims[source_axis] != 1
            else 0
        )
        source_axis = axis - (result._ndim - b._ndim)
        it.b_steps[axis] = (
            b._steps[source_axis]
            if source_axis >= 0 and b._dims[source_axis] != 1
            else 0
        )


cdef inline void _collapse_matching_output_span(_BroadcastRows *it) noexcept:
    cdef Py_ssize_t axis, dimension
    while it.ndim > 1:
        axis = it.ndim - 2
        dimension = it.dims[axis]
        if it.inner == 1:
            it.step_a = it.a_steps[axis]
            it.step_b = it.b_steps[axis]
        elif dimension > 1 and (
            it.a_steps[axis] != it.inner * it.step_a
            or it.b_steps[axis] != it.inner * it.step_b
        ):
            break
        it.inner *= dimension
        it.rows //= dimension
        it.ndim -= 1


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


cdef void _broadcast_bitwise_arrays(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
    cdef Py_ssize_t row
    cdef _BroadcastRows it
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT and b._storage.kind == INT:
            _strided_array_bitwise(
                <int64_t*
                >a._storage.data + it.ai,
                <int64_t*
                >b._storage.data + it.bi,
                <int64_t*
                >result._storage.data + row * it.inner,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        elif a._storage.kind == BOOL and b._storage.kind == BOOL:
            _strided_array_bitwise(
                <unsigned char*
                >a._storage.data + it.ai,
                <unsigned char*
                >b._storage.data + it.bi,
                <unsigned char*
                >result._storage.data + row * it.inner,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        elif a._storage.kind == INT:
            _mixed_bitwise(
                <int64_t*
                >a._storage.data + it.ai,
                <unsigned char*
                >b._storage.data + it.bi,
                <int64_t*
                >result._storage.data + row * it.inner,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        else:
            _mixed_bitwise(
                <int64_t*
                >b._storage.data + it.bi,
                <unsigned char*
                >a._storage.data + it.ai,
                <int64_t*
                >result._storage.data + row * it.inner,
                it.inner,
                it.step_b,
                it.step_a,
                op,
            )
        _broadcast_rows_next(&it)


cdef void _strided_scalar_bitwise(
    _bitwise_type *source,
    _bitwise_result_type *out,
    Py_ssize_t size,
    Py_ssize_t step,
    int64_t scalar,
    int op,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if step == 1:
        if op == 6:
            for i in range(size):
                out[i] = _numeric_value(source[i]) & scalar
        elif op == 7:
            for i in range(size):
                out[i] = _numeric_value(source[i]) | scalar
        else:
            for i in range(size):
                out[i] = _numeric_value(source[i]) ^ scalar
    elif step == 2:
        if op == 6:
            for i in range(size):
                out[i] = _numeric_value(source[i * 2]) & scalar
        elif op == 7:
            for i in range(size):
                out[i] = _numeric_value(source[i * 2]) | scalar
        else:
            for i in range(size):
                out[i] = _numeric_value(source[i * 2]) ^ scalar
    elif step == -1:
        if _bitwise_type is int64_t and _bitwise_result_type is int64_t:
            if size >= 32:
                start = nvarray_reversed_int_bitwise(source, out, size, scalar, op)
        if op == 6:
            for i in range(start, size):
                out[i] = _numeric_value(source[-i]) & scalar
        elif op == 7:
            for i in range(start, size):
                out[i] = _numeric_value(source[-i]) | scalar
        else:
            for i in range(start, size):
                out[i] = _numeric_value(source[-i]) ^ scalar
    elif op == 6:
        for i in range(size):
            out[i] = _numeric_value(source[i * step]) & scalar
    elif op == 7:
        for i in range(size):
            out[i] = _numeric_value(source[i * step]) | scalar
    else:
        for i in range(size):
            out[i] = _numeric_value(source[i * step]) ^ scalar


cdef void _strided_bitwise_arrays(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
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
            _strided_array_bitwise(
                <int64_t*
                >a._storage.data + ai,
                <int64_t*
                >b._storage.data + bi,
                <int64_t*
                >result._storage.data + row * inner,
                inner,
                step_a,
                step_b,
                op,
            )
        else:
            _strided_array_bitwise(
                <unsigned char*
                >a._storage.data + ai,
                <unsigned char*
                >b._storage.data + bi,
                <unsigned char*
                >result._storage.data + row * inner,
                inner,
                step_a,
                step_b,
                op,
            )


cdef void _strided_bitwise_scalar(
    nvarray a, nvarray result, Py_ssize_t size, int64_t scalar, int op
) noexcept:
    cdef Py_ssize_t inner, row, rows, offset, step
    if size == 0:
        return
    step = a._steps[a._ndim - 1]
    inner = (
        size
        if step == -1 and _is_reversed_contiguous_unary(a)
        else a._dims[a._ndim - 1]
    )
    rows = size // inner
    for row in range(rows):
        offset = a._offset if row == 0 else a._linear_offset(row * inner)
        if a._storage.kind == INT:
            _strided_scalar_bitwise(
                <int64_t*
                >a._storage.data + offset,
                <int64_t*
                >result._storage.data + row * inner,
                inner,
                step,
                scalar,
                op,
            )
        elif result._storage.kind == BOOL:
            _strided_scalar_bitwise(
                <unsigned char*
                >a._storage.data + offset,
                <unsigned char*
                >result._storage.data + row * inner,
                inner,
                step,
                scalar,
                op,
            )
        else:
            _strided_scalar_bitwise(
                <unsigned char*
                >a._storage.data + offset,
                <int64_t*
                >result._storage.data + row * inner,
                inner,
                step,
                scalar,
                op,
            )


cdef bint _nonzero_divisors(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i, start = nvarray_nonzero_divisor_prefix(values, size)
    cdef uint64_t zero0 = 0, zero1 = 0, zero2 = 0, zero3 = 0
    if start < 0:
        return False
    while start <= size - 4:
        zero0 |= <uint64_t>(_float_magnitude_bits(values[start]) == 0)
        zero1 |= <uint64_t>(_float_magnitude_bits(values[start + 1]) == 0)
        zero2 |= <uint64_t>(_float_magnitude_bits(values[start + 2]) == 0)
        zero3 |= <uint64_t>(_float_magnitude_bits(values[start + 3]) == 0)
        start += 4
    for i in range(start, size):
        zero0 |= <uint64_t>(_float_magnitude_bits(values[i]) == 0)
    return (zero0 | zero1 | zero2 | zero3) == 0


cdef bint _nonzero_strided_divisors(
    double *values, Py_ssize_t size, Py_ssize_t step
) noexcept:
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
        zero |= <uint64_t>((bits & <uint64_t>0x7FFFFFFFFFFFFFFF) == 0)
    return zero == 0


cdef inline uint64_t _float_magnitude_bits(double value) noexcept:
    cdef uint64_t bits
    memcpy(&bits, &value, sizeof(bits))
    return bits & <uint64_t>0x7FFFFFFFFFFFFFFF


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
    if (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or vector._ndim != 1
        or n < 2
        or n > 3
        or vector._storage.kind != FLOAT
    ):
        return False
    for i in range(n):
        values[i] = (<double*>vector._storage.data)[
            vector._offset + i * vector._steps[0]
        ]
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
    if (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or a._ndim != 1
        or n < 2
        or n > 3
        or a._storage.kind != FLOAT
    ):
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
        av[i] = (<double*>a._storage.data)[a._offset + i * a._steps[0]]
        if tuple_operand:
            # The exact tuple owns each borrowed item for the duration of this loop.
            item = PyTuple_GET_ITEM(other, i)
            if not PyFloat_CheckExact(<object>item):
                return None
            bv[i] = PyFloat_AS_DOUBLE(<object>item)
        elif scalar_operand:
            bv[i] = PyFloat_AS_DOUBLE(other)
        else:
            bv[i] = (<double*>b._storage.data)[b._offset + i * b._steps[0]]
        if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
            return None
        if op == 3 and _float_magnitude_bits(
            av[i] if reverse else bv[i]
        ) < _float_magnitude_bits(minimum):
            return None
    result = _new_array(a._shape, FLOAT, False)
    out = <double*>result._storage.data
    for i in range(n):
        if op == 0:
            out[i] = av[i] + bv[i]
        elif op == 1:
            out[i] = bv[i] - av[i] if reverse else av[i] - bv[i]
        elif op == 2:
            out[i] = av[i] * bv[i]
        else:
            out[i] = bv[i] / av[i] if reverse else av[i] / bv[i]
    return result


@cython.cdivision(True)
cdef void _float_scalar_divide(
    double *source, double *out, Py_ssize_t size, double scalar, bint reverse
) noexcept:
    cdef Py_ssize_t i
    if reverse:
        for i in range(size):
            out[i] = scalar / source[i]
    else:
        for i in range(size):
            out[i] = source[i] / scalar


@cython.cdivision(True)
cdef void _float_array_divide(
    double *left, double *right, double *out, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i = nvarray_divide_neon(left, right, out, size)
    for i in range(i, size):
        out[i] = left[i] / right[i]


@cython.cdivision(True)
cdef bint _contiguous_float_binary(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) except -1:
    cdef bint a_scalar, b_scalar
    cdef double *ap
    cdef double *bp
    cdef double *out = <double*>result._storage.data
    cdef double scalar
    cdef Py_ssize_t i
    if op > 3 or result._storage.kind != FLOAT:
        return False
    a_scalar = _array_size(a) == 1
    b_scalar = _array_size(b) == 1
    if not a_scalar and (
        a._storage.kind != FLOAT or a._shape != result._shape or not _is_contiguous(a)
    ):
        return False
    if not b_scalar and (
        b._storage.kind != FLOAT or b._shape != result._shape or not _is_contiguous(b)
    ):
        return False
    if a_scalar:
        scalar = _read_double(a._storage, a._offset)
        bp = <double*>b._storage.data + b._offset
        if op == 3:
            if (
                not NVARRAY_IEEE_BINARY64
                or sizeof(double) != sizeof(uint64_t)
                or not _nonzero_divisors(bp, size)
            ):
                return False
            _float_scalar_divide(bp, out, size, scalar, True)
        else:
            _float_scalar_loop(bp, out, size, scalar, op, True)
    elif b_scalar:
        scalar = _read_double(b._storage, b._offset)
        ap = <double*>a._storage.data + a._offset
        if op == 3:
            if (
                not NVARRAY_IEEE_BINARY64
                or sizeof(double) != sizeof(uint64_t)
                or not _nonzero_divisors(&scalar, 1)
            ):
                return False
            _float_scalar_divide(ap, out, size, scalar, False)
        else:
            _float_scalar_loop(ap, out, size, scalar, op, False)
    else:
        ap = <double*>a._storage.data + a._offset
        bp = <double*>b._storage.data + b._offset
        if op == 0:
            for i in range(size):
                out[i] = ap[i] + bp[i]
        elif op == 1:
            for i in range(size):
                out[i] = ap[i] - bp[i]
        elif op == 2:
            for i in range(size):
                out[i] = ap[i] * bp[i]
        else:
            if (
                not NVARRAY_IEEE_BINARY64
                or sizeof(double) != sizeof(uint64_t)
                or not _nonzero_divisors(bp, size)
            ):
                return False
            _float_array_divide(ap, bp, out, size)
    return True


@cython.cdivision(True)
cdef void _broadcast_float_row(
    double *left,
    double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t i
    if (
        NVARRAY_COMMON_KERNELS
        and astep != 0
        and bstep != 0
        and nvarray_common_commutative_arithmetic(
            left, right, out, size, astep, bstep, op
        )
    ):
        return
    if (
        NVARRAY_ORDERED_X64_ARITHMETIC
        and op in (0, 2)
        and astep != 0
        and bstep != 0
        and nvarray_ordered_x64_arithmetic(left, right, out, size, astep, bstep, op)
        == size
    ):
        return
    if (
        NVARRAY_ARM_NEON
        and op in (0, 2)
        and astep != 0
        and bstep != 0
        and nvarray_arithmetic_strided_neon(
            left,
            right,
            out,
            size,
            astep,
            bstep,
            1,
            op,
            astep == 1 and bstep == 1,
        )
        == size
    ):
        return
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
            for i in range(size):
                out[i] = left[i] + right[i]
        elif op == 1:
            for i in range(size):
                out[i] = left[i] - right[i]
        elif op == 2:
            for i in range(size):
                out[i] = left[i] * right[i]
        else:
            _float_array_divide(left, right, out, size)
    elif astep == -1 and bstep == -1:
        if op == 0:
            for i in range(size):
                out[i] = left[-i] + right[-i]
        elif op == 1:
            for i in range(size):
                out[i] = left[-i] - right[-i]
        elif op == 2:
            for i in range(size):
                out[i] = left[-i] * right[-i]
        else:
            for i in range(size):
                out[i] = left[-i] / right[-i]
    elif op == 0:
        for i in range(size):
            out[i] = left[i * astep] + right[i * bstep]
    elif op == 1:
        for i in range(size):
            out[i] = left[i * astep] - right[i * bstep]
    elif op == 2:
        for i in range(size):
            out[i] = left[i * astep] * right[i * bstep]
    else:
        for i in range(size):
            out[i] = left[i * astep] / right[i * bstep]


cdef void _strided_float_scalar_rows(
    nvarray source,
    double *out,
    Py_ssize_t size,
    double scalar,
    int op,
    bint reverse,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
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
        offset = (
            source._offset if source._ndim == 1 else source._linear_offset(row * inner)
        )
        data = <double*>source._storage.data + offset
        if reverse:
            left, right = &scalar, data
            left_step, right_step = 0, step
        else:
            left, right = data, &scalar
            left_step, right_step = step, 0
        if op == 3 and (reverse or _float_magnitude_bits(scalar) == 0):
            _divide_strided_with_zeros(
                left,
                right,
                out + row * inner,
                inner,
                left_step,
                right_step,
                divide_by_zero,
                invalid,
            )
        else:
            _broadcast_float_row(
                left, right, out + row * inner, inner, left_step, right_step, op
            )


@cython.cdivision(True)
cdef void _strided_float_scalar_output(
    nvarray source,
    nvarray output,
    Py_ssize_t size,
    double scalar,
    int op,
    bint reverse,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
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
        src = <double*>source._storage.data + source._linear_offset(row * inner)
        dst = <double*>output._storage.data + output._linear_offset(row * inner)
        if op == 0:
            if reverse:
                for i in range(inner):
                    dst[i * out_step] = scalar + src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = src[i * src_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner):
                    dst[i * out_step] = scalar - src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = src[i * src_step] - scalar
        elif op == 2:
            if reverse:
                for i in range(inner):
                    dst[i * out_step] = scalar * src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = src[i * src_step] * scalar
        elif reverse:
            if _nonzero_strided_divisors(src, inner, src_step):
                for i in range(inner):
                    dst[i * out_step] = scalar / src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = _divide_with_zero(
                        scalar, src[i * src_step], divide_by_zero, invalid
                    )
        elif _float_magnitude_bits(scalar) == 0:
            for i in range(inner):
                dst[i * out_step] = _divide_with_zero(
                    src[i * src_step], scalar, divide_by_zero, invalid
                )
        else:
            for i in range(inner):
                dst[i * out_step] = src[i * src_step] / scalar


@cython.cdivision(True)
cdef bint _strided_float_arrays_output(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int op,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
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
        left = <double*>a._storage.data + a._linear_offset(row * inner)
        right = <double*>b._storage.data + b._linear_offset(row * inner)
        dst = <double*>output._storage.data + output._linear_offset(row * inner)
        if op in (0, 2):
            if (
                nvarray_arithmetic_strided_neon(
                    left, right, dst, inner, astep, bstep, out_step, op, False
                )
                == 0
            ):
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
                    left[i * astep], right[i * bstep], divide_by_zero, invalid
                )
    return True


cdef void _strided_float_division_rows(
    nvarray a,
    nvarray b,
    nvarray result,
    double *out,
    Py_ssize_t size,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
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
                <double*>a._storage.data + ai, <double*>b._storage.data + bi,
                out + row * inner,
                inner,
                a._steps[axis],
                b._steps[axis],
                divide_by_zero,
                invalid,
            )
        return
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        _divide_strided_with_zeros(
            <double*>a._storage.data + it.ai, <double*>b._storage.data + it.bi,
            out + row * it.inner,
            it.inner,
            it.step_a,
            it.step_b,
            divide_by_zero,
            invalid,
        )
        _broadcast_rows_next(&it)


cdef void _broadcast_compare_row(
    _comparison_type *left,
    _comparison_type *right,
    unsigned char *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
    Py_ssize_t out_step=1,
) noexcept:
    cdef Py_ssize_t i, processed
    if astep == 1 and bstep == 1 and out_step == 1:
        _array_compare(left, right, out, size, op)
        return
    if _comparison_type is int64_t:
        if (
            (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
            and astep == -1
            and bstep == -1
            and out_step == 1
            and size >= 16
        ):
            processed = nvarray_int64_compare_reversed(left, right, out, size, op)
            size -= processed
            if not size:
                return
            left -= processed
            right -= processed
            out += processed
    if op == 8:
        if _comparison_type is not double and _comparison_type is not int64_t:
            if (
                (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
                and astep == -1
                and bstep == -1
                and out_step == 1
                and size >= 16
            ):
                nvarray_reversed_bool_less(left, right, out, size)
                return
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) < _numeric_value(
                right[i * bstep]
            )
    elif op == 9:
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) <= _numeric_value(
                right[i * bstep]
            )
    elif op == 10:
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) == _numeric_value(
                right[i * bstep]
            )
    elif op == 11:
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) != _numeric_value(
                right[i * bstep]
            )
    elif op == 12:
        if _comparison_type is not double and _comparison_type is not int64_t:
            if (
                not NVARRAY_COMMON_KERNELS
                and (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
                and astep == -1
                and bstep == -1
                and out_step == 1
                and size >= 16
            ):
                nvarray_reversed_bool_less(right, left, out, size)
                return
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) > _numeric_value(
                right[i * bstep]
            )
    else:
        for i in range(size):
            out[i * out_step] = _numeric_value(left[i * astep]) >= _numeric_value(
                right[i * bstep]
            )


cdef void _broadcast_integer_arithmetic_row(
    _bitwise_type *left,
    _bitwise_type *right,
    _bitwise_type *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
    Py_ssize_t out_step=1,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _bitwise_type is int64_t:
        if op == 0:
            for i in range(size):
                out[i * out_step] = _numeric_value(left[i * astep]) + _numeric_value(
                    right[i * bstep]
                )
        elif op == 1:
            for i in range(size):
                out[i * out_step] = _numeric_value(left[i * astep]) - _numeric_value(
                    right[i * bstep]
                )
        else:
            for i in range(size):
                out[i * out_step] = _numeric_value(left[i * astep]) * _numeric_value(
                    right[i * bstep]
                )
    else:
        if size >= 16 and astep == 1 and bstep == 1 and out_step == 1:
            start = nvarray_bool_binary(left, right, out, size, op)
        elif (
            (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
            and astep == -1
            and bstep == -1
            and out_step == 1
            and size >= 16
        ):
            start = nvarray_reversed_bool_arithmetic(left, right, out, size, op)
        if op == 0:
            for i in range(start, size):
                out[i * out_step] = _numeric_value(left[i * astep]) | _numeric_value(
                    right[i * bstep]
                )
        else:
            for i in range(start, size):
                out[i * out_step] = _numeric_value(left[i * astep]) & _numeric_value(
                    right[i * bstep]
                )


cdef void _mixed_float_arithmetic(
    double *floats,
    _bitwise_type *integers,
    double *out,
    Py_ssize_t size,
    int op,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        if reverse:
            for i in range(size):
                out[i] = <double>_numeric_value(integers[i]) + floats[i]
        else:
            for i in range(size):
                out[i] = floats[i] + <double>_numeric_value(integers[i])
    elif op == 1:
        if reverse:
            for i in range(size):
                out[i] = <double>_numeric_value(integers[i]) - floats[i]
        else:
            for i in range(size):
                out[i] = floats[i] - <double>_numeric_value(integers[i])
    else:
        if reverse:
            for i in range(size):
                out[i] = <double>_numeric_value(integers[i]) * floats[i]
        else:
            for i in range(size):
                out[i] = floats[i] * <double>_numeric_value(integers[i])


cdef void _mixed_float_compare(
    double *floats,
    _bitwise_type *integers,
    unsigned char *out,
    Py_ssize_t size,
    int op,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8:
            op = 12
        elif op == 9:
            op = 13
        elif op == 12:
            op = 8
        elif op == 13:
            op = 9
    if op == 8:
        for i in range(size):
            out[i] = floats[i] < <double>_numeric_value(integers[i])
    elif op == 9:
        for i in range(size):
            out[i] = floats[i] <= <double>_numeric_value(integers[i])
    elif op == 10:
        for i in range(size):
            out[i] = floats[i] == <double>_numeric_value(integers[i])
    elif op == 11:
        for i in range(size):
            out[i] = floats[i] != <double>_numeric_value(integers[i])
    elif op == 12:
        for i in range(size):
            out[i] = floats[i] > <double>_numeric_value(integers[i])
    else:
        for i in range(size):
            out[i] = floats[i] >= <double>_numeric_value(integers[i])


@cython.cdivision(True)
cdef void _broadcast_mixed_float_row(
    double *floats,
    _bitwise_type *integers,
    double *out,
    unsigned char *comparison,
    Py_ssize_t size,
    Py_ssize_t fstep,
    Py_ssize_t istep,
    int op,
    bint reverse,
    Py_ssize_t out_step=1,
) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    if fstep == 1 and istep == 1 and out_step == 1 and op not in (3, 4, 5, 14):
        if op <= 2:
            _mixed_float_arithmetic(floats, integers, out, size, op, reverse)
        else:
            _mixed_float_compare(floats, integers, comparison, size, op, reverse)
        return
    if op == 0:
        if reverse:
            for i in range(size):
                out[i * out_step] = (
                    <double>_numeric_value(integers[i * istep]) + floats[i * fstep]
                )
        else:
            for i in range(size):
                out[i * out_step] = (
                    floats[i * fstep] + <double>_numeric_value(integers[i * istep])
                )
    elif op == 1:
        if reverse:
            for i in range(size):
                out[i * out_step] = (
                    <double>_numeric_value(integers[i * istep]) - floats[i * fstep]
                )
        else:
            for i in range(size):
                out[i * out_step] = (
                    floats[i * fstep] - <double>_numeric_value(integers[i * istep])
                )
    elif op == 2:
        if reverse:
            for i in range(size):
                out[i * out_step] = (
                    <double>_numeric_value(integers[i * istep]) * floats[i * fstep]
                )
        else:
            for i in range(size):
                out[i * out_step] = (
                    floats[i * fstep] * <double>_numeric_value(integers[i * istep])
                )
    elif op == 3:
        if reverse:
            for i in range(size):
                out[i * out_step] = (
                    <double>_numeric_value(integers[i * istep]) / floats[i * fstep]
                )
        else:
            for i in range(size):
                out[i * out_step] = (
                    floats[i * fstep] / <double>_numeric_value(integers[i * istep])
                )
    elif op in (4, 5, 14):
        for i in range(size):
            x = floats[i * fstep]
            y = <double>_numeric_value(integers[i * istep])
            if reverse:
                x, y = y, x
            if op == 4:
                out[i * out_step] = _remainder_float(x, y)
            elif op == 5:
                out[i * out_step] = c_pow(x, y)
            else:
                out[i * out_step] = _floor_divide_float(x, y)
    else:
        if reverse:
            if op == 8:
                op = 12
            elif op == 9:
                op = 13
            elif op == 12:
                op = 8
            elif op == 13:
                op = 9
        if op == 8:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] < <double>_numeric_value(integers[i * istep])
                )
        elif op == 9:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] <= <double>_numeric_value(integers[i * istep])
                )
        elif op == 10:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] == <double>_numeric_value(integers[i * istep])
                )
        elif op == 11:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] != <double>_numeric_value(integers[i * istep])
                )
        elif op == 12:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] > <double>_numeric_value(integers[i * istep])
                )
        else:
            for i in range(size):
                comparison[i * out_step] = (
                    floats[i * fstep] >= <double>_numeric_value(integers[i * istep])
                )


cdef void _broadcast_mixed_integer_row(
    int64_t *integers,
    unsigned char *booleans,
    int64_t *out,
    unsigned char *comparison,
    Py_ssize_t size,
    Py_ssize_t istep,
    Py_ssize_t bstep,
    int op,
    bint reverse,
    Py_ssize_t out_step=1,
) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8:
            op = 12
        elif op == 9:
            op = 13
        elif op == 12:
            op = 8
        elif op == 13:
            op = 9
    if op == 0:
        for i in range(size):
            out[i * out_step] = integers[i * istep] + _numeric_value(
                booleans[i * bstep]
            )
    elif op == 1 and reverse:
        for i in range(size):
            out[i * out_step] = (
                _numeric_value(booleans[i * bstep]) - integers[i * istep]
            )
    elif op == 1:
        for i in range(size):
            out[i * out_step] = integers[i * istep] - _numeric_value(
                booleans[i * bstep]
            )
    elif op == 2:
        for i in range(size):
            out[i * out_step] = integers[i * istep] * _numeric_value(
                booleans[i * bstep]
            )
    elif op == 6:
        for i in range(size):
            out[i * out_step] = integers[i * istep] & _numeric_value(
                booleans[i * bstep]
            )
    elif op == 7:
        for i in range(size):
            out[i * out_step] = integers[i * istep] | _numeric_value(
                booleans[i * bstep]
            )
    elif op == 15:
        for i in range(size):
            out[i * out_step] = integers[i * istep] ^ _numeric_value(
                booleans[i * bstep]
            )
    elif op == 8:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] < _numeric_value(
                booleans[i * bstep]
            )
    elif op == 9:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] <= _numeric_value(
                booleans[i * bstep]
            )
    elif op == 10:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] == _numeric_value(
                booleans[i * bstep]
            )
    elif op == 11:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] != _numeric_value(
                booleans[i * bstep]
            )
    elif op == 12:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] > _numeric_value(
                booleans[i * bstep]
            )
    else:
        for i in range(size):
            comparison[i * out_step] = integers[i * istep] >= _numeric_value(
                booleans[i * bstep]
            )


cdef bint _contains_nan(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_contains_nan_neon(values, size)
    cdef uint64_t bits, has_nan = 0
    if i < 0:
        return True
    for i in range(i, size):
        memcpy(&bits, values + i, sizeof(bits))
        has_nan |= (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
    return has_nan != 0


cdef bint _contains_nan_strided(
    double *values, Py_ssize_t size, Py_ssize_t step
) noexcept:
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
        has_nan |= (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
    return has_nan != 0


cdef extern from "_kernels/arithmetic.h":
    void nvarray_divide_inplace_column(
        double *data, const double *divisors, Py_ssize_t rows, Py_ssize_t width
    ) noexcept
    void nvarray_repeated_row_arithmetic(
        const double *source,
        double *target,
        const double *values,
        Py_ssize_t size,
        Py_ssize_t width,
        int op,
        bint reverse,
        bint column,
    ) noexcept
    void nvarray_strided_repeated_row_arithmetic(
        const double *source,
        double *target,
        const double *values,
        Py_ssize_t rows,
        Py_ssize_t width,
        Py_ssize_t source_row,
        Py_ssize_t source_column,
        Py_ssize_t value_row,
        Py_ssize_t value_column,
        Py_ssize_t target_row,
        Py_ssize_t target_column,
        int op,
        bint reverse,
    ) noexcept
    bint nvarray_try_dense_column_broadcast(
        const double *source,
        void *target,
        const double *values,
        Py_ssize_t rows,
        Py_ssize_t width,
        Py_ssize_t value_row,
        int op,
    ) noexcept
    void nvarray_strided_broadcast_compare(
        const double *source,
        unsigned char *target,
        const double *values,
        Py_ssize_t rows,
        Py_ssize_t width,
        Py_ssize_t source_row,
        Py_ssize_t source_column,
        Py_ssize_t value_row,
        Py_ssize_t value_column,
        Py_ssize_t target_row,
        Py_ssize_t target_column,
        int op,
    ) noexcept


cdef inline bint _matches_singleton_column(nvarray candidate, nvarray result) noexcept:
    cdef Py_ssize_t axis
    if (
        result._ndim < 2
        or candidate._ndim != result._ndim
        or candidate._dims[candidate._ndim - 1] != 1
    ):
        return False
    for axis in range(result._ndim - 1):
        if candidate._dims[axis] != result._dims[axis]:
            return False
    return True


@cython.cdivision(True)
cdef bint _packed_repeated_float_broadcast(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
    # Load a repeated short row once and traverse the matrix or column.
    # The disjoint kernels below use restricted output pointers.
    cdef nvarray matrix, vector
    cdef bint reverse, column = False, vector_column, packed, dense
    cdef bint logical = 20 <= op <= 22
    cdef bint comparison = 8 <= op <= 13 or logical
    cdef double *source
    cdef double *source_start
    cdef double *target
    cdef double *repeated
    cdef double values[64]
    cdef Py_ssize_t i, width, rows, source_size, vector_size, vector_step, row
    cdef Py_ssize_t source_row, source_column, value_row, value_column, target_row, target_column
    if (
        (op > 3 and not comparison)
        or result._storage.kind != (BOOL if comparison else FLOAT)
        or (comparison and (a._storage.kind != FLOAT or b._storage.kind != FLOAT))
        or not size
        or (
            size < 96
            and (result._ndim != 2 or _is_contiguous(result))
            and not (
                op <= 2
                and result._ndim == 2
                and size >= 16
                and result._dims[1] <= 4
                and (a._ndim == 1 or b._ndim == 1)
            )
        )
        or result._ndim < 2
        or result._dims[result._ndim - 1] < 2
        or (
            logical
            and (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t))
        )
        or not nvarray_can_reorder_float_elements()
    ):
        return False
    width = result._dims[result._ndim - 1]
    rows = size // width
    if a._shape == result._shape:
        matrix, vector, reverse = a, b, False
    elif b._shape == result._shape:
        matrix, vector, reverse = b, a, True
    elif _matches_singleton_column(a, result):
        matrix, vector, reverse, column = a, b, False, True
    elif _matches_singleton_column(b, result):
        matrix, vector, reverse, column = b, a, True, True
    else:
        return False
    if matrix._storage.kind != FLOAT or vector._storage.kind not in (FLOAT, INT):
        return False
    vector_column = not column and _matches_singleton_column(vector, result)
    vector_size = rows if vector_column else width
    if not vector_column and (
        _array_size(vector) != width or vector._dims[vector._ndim - 1] != width
    ):
        return False
    if vector._storage.kind == INT and (vector_column or width > 64):
        return False
    source_size = rows if column else size
    dense = _is_contiguous(matrix) and _is_contiguous(vector) and _is_contiguous(result)
    packed = dense and not vector_column and width <= 4 and not comparison
    if dense:
        if op == 3 and vector_column and not reverse and result is matrix:
            return _inplace_column_divide(matrix, vector, True)
        if _contiguous_storage_overlaps(
            matrix, source_size, result, size
        ) or _contiguous_storage_overlaps(vector, vector_size, result, size):
            return False
    elif (
        result._ndim != 2
        or _strided_storage_overlaps_output(matrix, result, size)
        or _strided_storage_overlaps_output(vector, result, size)
    ):
        return False
    source = <double*>matrix._storage.data + matrix._offset
    if not comparison:
        target = <double*>result._storage.data + result._offset
    vector_step = (
        (1 if dense else vector._steps[0])
        if vector_column
        else vector._steps[vector._ndim - 1]
    )
    source_row = (1 if column else width) if dense else matrix._steps[0]
    source_column = 0 if column else matrix._steps[matrix._ndim - 1]
    target_row = width if dense else result._steps[0]
    target_column = result._steps[result._ndim - 1]
    value_row = vector_step if vector_column else 0
    value_column = 0 if vector_column else vector_step
    if vector._storage.kind == FLOAT:
        repeated = <double*>vector._storage.data + vector._offset
        if op in (0, 2) and _contains_nan_strided(repeated, vector_size, vector_step):
            # Retain the ordinary operand-order handling for NaN payloads.
            return False
        if not vector_column and width <= 64:
            for i in range(width):
                values[i] = repeated[i * vector_step]
            repeated = values
            value_column = 1
    else:
        for i in range(width):
            values[i] = (
                <double>(<int64_t*>vector._storage.data)[
                    vector._offset + i * vector_step
                ]
            )
        repeated = values
        value_column = 1
    if (
        vector_column
        and source_column == target_column == 1
        and source_row == target_row == width
        and (
            (8 <= op <= 13 and (5 <= width <= 7 or (NVARRAY_X64_SSE2 and width >= 16)))
            or (
                op == 3
                and reverse
                and (
                    5 <= width <= 7
                    or (
                        8 <= width <= 9
                        and (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64)
                        and not NVARRAY_DARWIN_ARM64
                    )
                    or (NVARRAY_X64_SSE2 and width >= 16)
                )
            )
        )
    ):
        if comparison:
            if reverse:
                if op in (8, 9):
                    op += 4
                elif op in (12, 13):
                    op -= 4
            if nvarray_try_dense_column_broadcast(
                source, <unsigned char*>result._storage.data + result._offset,
                repeated,
                rows,
                width,
                value_row,
                op,
            ):
                return True
            if reverse:
                if op in (8, 9):
                    op += 4
                elif op in (12, 13):
                    op -= 4
        elif nvarray_try_dense_column_broadcast(
            source, target, repeated, rows, width, value_row, op
        ):
            return True
    if comparison:
        # Retain the existing comparison providers for NaNs because their
        # floating-point invalid flags can depend on the instruction used.
        # Logical AND/OR only inspect the bits. XOR retains its signaling
        # NaN handling through the existing fallback.
        if op not in (20, 21):
            if _is_contiguous(matrix):
                source_start = source
            elif _is_reversed_contiguous_unary(matrix):
                source_start = source - (source_size - 1)
            else:
                return False
            if _contains_nan(source_start, source_size) or _contains_nan_strided(
                repeated, vector_size, value_row if vector_column else value_column
            ):
                return False
        if reverse:
            if op in (8, 9):
                op += 4
            elif op in (12, 13):
                op -= 4
        nvarray_strided_broadcast_compare(
            source, <unsigned char*>result._storage.data + result._offset,
            repeated,
            rows,
            width,
            source_row,
            source_column,
            value_row,
            value_column,
            target_row,
            target_column,
            op,
        )
        return True
    if op == 3:
        if reverse:
            if _is_contiguous(matrix):
                if not _nonzero_divisors(source, source_size):
                    return False
            elif _is_reversed_contiguous_unary(matrix):
                if not _nonzero_divisors(source - (source_size - 1), source_size):
                    return False
            else:
                for row in range(matrix._dims[0]):
                    if not _nonzero_strided_divisors(
                        source + row * matrix._steps[0],
                        1 if column else width,
                        source_column,
                    ):
                        return False
        elif not _nonzero_strided_divisors(
            repeated, vector_size, value_row if vector_column else value_column
        ):
            return False
    if packed:
        nvarray_repeated_row_arithmetic(
            source, target, values, size, width, op, reverse, column
        )
    else:
        nvarray_strided_repeated_row_arithmetic(
            source,
            target,
            repeated,
            rows,
            width,
            source_row,
            source_column,
            value_row,
            value_column,
            target_row,
            target_column,
            op,
            reverse,
        )
    return True


cdef inline bint _broadcast_columns(_BroadcastRows *it) noexcept:
    cdef Py_ssize_t astep, bstep, rows
    if (
        it.ndim != 2
        or it.rows < 32
        or it.inner <= 1
        or it.inner > 4
        or (it.a_steps[0] != 0 and it.b_steps[0] != 0)
    ):
        return False
    astep, bstep, rows = it.step_a, it.step_b, it.rows
    it.rows = it.dims[0] = it.inner
    it.inner = rows
    it.step_a, it.step_b = it.a_steps[0], it.b_steps[0]
    it.a_steps[0], it.b_steps[0] = astep, bstep
    return True


cdef inline Py_ssize_t _output_row_offset(
    nvarray output,
    Py_ssize_t row,
    Py_ssize_t inner,
    bint contiguous,
    bint columns=False,
) noexcept:
    if columns:
        return output._offset + row * output._steps[1]
    if contiguous:
        return output._offset + row * inner
    if output._ndim == 2:
        return output._offset + row * output._steps[0]
    return output._linear_offset(row * inner)


cdef void _broadcast_mixed_float_arrays(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
    bint output_supplied=False,
) noexcept:
    cdef _BroadcastRows it
    cdef bint contiguous = not output_supplied or _is_contiguous(result)
    cdef bint columns
    cdef Py_ssize_t row, offset, out_step = result._steps[result._ndim - 1]
    cdef double *out
    cdef unsigned char *comparison
    cdef char *target
    cdef double (*cached_operation)(double, double) noexcept
    cdef bint bounded_mixed, small_mixed
    cached_operation = NULL
    _broadcast_rows_init(&it, a, b, result, size)
    bounded_mixed = (
        output_supplied
        and op in (4, 14)
        and a._storage.kind != BOOL
        and b._storage.kind != BOOL
        and result._ndim == 2
        and (
            not NVARRAY_AARCH64_GLIBC_239
            or (
                it.rows >= 32
                and a._storage.kind == FLOAT
                and it.step_a == 1
                and out_step == 1
            )
        )
        and nvarray_can_reorder_float_elements()
    )
    small_mixed = it.rows < 32 or (NVARRAY_MSVC_SCALAR_LIBM and it.rows == 32)
    if (
        bounded_mixed
        and small_mixed
        and _broadcast_bounded_mixed_divmod(a, b, result, &it, op)
    ):
        return
    if op == 4:
        if (
            NVARRAY_DARWIN_ARM64
            and output_supplied
            and it.ndim == 2
            and it.rows >= 32
            and it.b_steps[0] == 0
            and a._storage.kind != BOOL
            and b._storage.kind != BOOL
            and nvarray_darwin_remainder_columns(
                <char*
                >a._storage.data + it.ai * sizeof(double),
                <char*
                >b._storage.data + it.bi * sizeof(double),
                <double*
                >result._storage.data + result._offset,
                it.rows,
                it.inner,
                it.a_steps[0],
                it.step_a,
                it.step_b,
                result._steps[0],
                result._steps[1],
                a._storage.kind == FLOAT,
            )
        ):
            return
        cached_operation = _remainder_float
    elif op == 14:
        cached_operation = _floor_divide_float
    if (
        (
            (NVARRAY_MSVC_SCALAR_LIBM and op in (4, 5, 14))
            or (
                (NVARRAY_ARM64_LIBM or NVARRAY_DARWIN_ARM64 or NVARRAY_GLIBC_X64_POW)
                and op == 5
            )
        )
        and output_supplied
        and it.ndim == 2
        and it.a_steps[0] != 0
        and it.b_steps[0] == 0
        and a._storage.kind != BOOL
        and b._storage.kind != BOOL
        and nvarray_cached_mixed_binary(
            <char*
            >a._storage.data + it.ai * sizeof(double),
            <char*
            >b._storage.data + it.bi * sizeof(double),
            <double*
            >result._storage.data + result._offset,
            it.rows,
            it.inner,
            it.a_steps[0],
            it.step_a,
            it.step_b,
            result._steps[0],
            result._steps[1],
            a._storage.kind == FLOAT,
            cached_operation,
        )
    ):
        return
    if (
        bounded_mixed
        and not small_mixed
        and _broadcast_bounded_mixed_divmod(a, b, result, &it, op)
    ):
        return
    if (
        NVARRAY_ARM64_KERNELS
        and output_supplied
        and it.ndim == 2
        and it.rows >= 32
        and it.inner == 3
        and it.step_a in (1, -1)
        and it.a_steps[0] == 3 * it.step_a
        and it.b_steps[0] == 0
    ):
        comparison = <unsigned char*>result._storage.data + result._offset
        if (
            op == 13
            and a._storage.kind == FLOAT
            and b._storage.kind == INT
            and nvarray_mixed_ge_three_rows(
                <double*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                comparison,
                it.rows,
                it.step_b,
                result._steps[0],
                result._steps[1],
                True,
                it.step_a < 0,
            )
        ):
            return
        if (
            op == 9
            and a._storage.kind == INT
            and b._storage.kind == FLOAT
            and nvarray_mixed_ge_three_rows(
                <double*>b._storage.data + it.bi, <int64_t*>a._storage.data + it.ai,
                comparison,
                it.rows,
                it.step_b,
                result._steps[0],
                result._steps[1],
                False,
                it.step_a < 0,
            )
        ):
            return
    columns = (
        output_supplied
        and it.ndim == 2
        and it.rows >= 32
        and nvarray_can_reorder_float_columns(
            op <= 3 or 8 <= op <= 13,
            result._steps[0],
            result._steps[1],
            result._dims[1],
        )
        and _broadcast_columns(&it)
    )
    if columns:
        out_step = result._steps[0]
    elif (
        output_supplied
        and it.ndim == 2
        and it.rows >= 32
        and it.inner == 3
        and it.step_a in (1, -1)
        and it.a_steps[0] == 3 * it.step_a
        and it.b_steps[0] == 0
        and (op <= 3 or 8 <= op <= 13)
        and a._storage.kind != BOOL
        and b._storage.kind != BOOL
    ):
        target = <char*>result._storage.data + result._offset * _itemsize(
            result._storage.kind
        )
        if a._storage.kind == FLOAT:
            nvarray_mixed_three_rows(
                <double*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                target,
                it.rows,
                it.step_a,
                it.step_b,
                result._steps[0],
                out_step,
                op,
            )
        else:
            nvarray_mixed_three_rows(
                <int64_t*>a._storage.data + it.ai, <double*>b._storage.data + it.bi,
                target,
                it.rows,
                it.step_a,
                it.step_b,
                result._steps[0],
                out_step,
                op,
            )
        return
    for row in range(it.rows):
        offset = _output_row_offset(result, row, it.inner, contiguous, columns)
        out = <double*>result._storage.data + offset if op <= 5 or op == 14 else NULL
        comparison = (
            <unsigned char*>result._storage.data + offset if 8 <= op <= 13 else NULL
        )
        if a._storage.kind == FLOAT:
            if b._storage.kind == INT:
                _broadcast_mixed_float_row(
                    <double*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                    out,
                    comparison,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    False,
                    out_step,
                )
            else:
                _broadcast_mixed_float_row(
                    <double*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    out,
                    comparison,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    False,
                    out_step,
                )
        elif a._storage.kind == INT:
            _broadcast_mixed_float_row(
                <double*>b._storage.data + it.bi, <int64_t*>a._storage.data + it.ai,
                out,
                comparison,
                it.inner,
                it.step_b,
                it.step_a,
                op,
                True,
                out_step,
            )
        else:
            _broadcast_mixed_float_row(
                <double*
                >b._storage.data + it.bi,
                <unsigned char*
                >a._storage.data + it.ai,
                out,
                comparison,
                it.inner,
                it.step_b,
                it.step_a,
                op,
                True,
                out_step,
            )
        _broadcast_rows_next(&it)


@cython.cdivision(True)
cdef void _broadcast_int_true_divide(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size
) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i, offset, step = result._steps[result._ndim - 1]
    cdef bint contiguous = _is_contiguous(result), columns
    cdef int64_t *ap
    cdef int64_t *bp
    cdef double *target
    _broadcast_rows_init(&it, a, b, result, size)
    columns = _broadcast_columns(&it)
    if columns:
        step = result._steps[0]
    for row in range(it.rows):
        offset = _output_row_offset(result, row, it.inner, contiguous, columns)
        ap = <int64_t*>a._storage.data + it.ai
        bp = <int64_t*>b._storage.data + it.bi
        target = <double*>result._storage.data + offset
        for i in range(it.inner):
            target[i * step] = <double>ap[i * it.step_a] / <double>bp[i * it.step_b]
        _broadcast_rows_next(&it)


cdef bint _broadcast_binary_native(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
    bint output_supplied=False,
) except -1:
    cdef _BroadcastRows it
    cdef bint contiguous = not output_supplied or _is_contiguous(result)
    cdef bint columns = False
    cdef Py_ssize_t row, i, offset, out_step = result._steps[result._ndim - 1]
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
    cdef bint packed = False
    if (
        op <= 3 or 8 <= op <= 13 or 20 <= op <= 22
    ) and _packed_repeated_float_broadcast(a, b, result, size, op):
        return True
    if op == 3 and kind == INT and b._storage.kind == INT:
        _broadcast_int_true_divide(a, b, result, size)
        return True
    if kind != b._storage.kind:
        if (kind == FLOAT or b._storage.kind == FLOAT) and (
            op <= 3 or 8 <= op <= 13 or (output_supplied and op in (4, 5, 14))
        ):
            if (
                result._ndim == 2
                and result._dims[0] >= 32
                and (op == 14 or (NVARRAY_GLIBC_SCALE_COLUMNS and op == 4))
            ) and (
                (kind == FLOAT and b._storage.kind == INT)
                or (
                    (
                        NVARRAY_DARWIN_ARM64
                        or NVARRAY_GLIBC_SCALE_COLUMNS
                        or (NVARRAY_GLIBC_ARM64_SCALE_COLUMNS and op == 14)
                    )
                    and kind == INT
                    and b._storage.kind == FLOAT
                )
            ):
                _broadcast_rows_init(&it, a, b, result, size)
                if (
                    it.ndim == 2
                    and it.rows >= 32
                    and it.b_steps[0] == 0
                    and nvarray_binary_scale_columns(
                        <char*
                        >a._storage.data + it.ai * sizeof(double),
                        <char*
                        >b._storage.data + it.bi * sizeof(double),
                        <double*
                        >result._storage.data + result._offset,
                        it.rows,
                        it.inner,
                        it.a_steps[0],
                        it.step_a,
                        it.step_b,
                        result._steps[0],
                        result._steps[1],
                        kind == FLOAT,
                        op == 4,
                    )
                ):
                    return True
            _broadcast_mixed_float_arrays(a, b, result, size, op, output_supplied)
            return True
        if (
            kind != FLOAT
            and b._storage.kind != FLOAT
            and (op <= 2 or op in (6, 7, 15) or 8 <= op <= 13)
        ):
            _broadcast_rows_init(&it, a, b, result, size)
            columns = output_supplied and _broadcast_columns(&it)
            if columns:
                out_step = result._steps[0]
            for row in range(it.rows):
                offset = _output_row_offset(result, row, it.inner, contiguous, columns)
                out = (
                    <int64_t*>result._storage.data + offset
                    if op <= 2 or op in (6, 7, 15)
                    else NULL
                )
                if kind == INT:
                    _broadcast_mixed_integer_row(
                        <int64_t*
                        >a._storage.data + it.ai,
                        <unsigned char*
                        >b._storage.data + it.bi,
                        out, <unsigned char*>result._storage.data + offset,
                        it.inner,
                        it.step_a,
                        it.step_b,
                        op,
                        False,
                        out_step,
                    )
                else:
                    _broadcast_mixed_integer_row(
                        <int64_t*
                        >b._storage.data + it.bi,
                        <unsigned char*
                        >a._storage.data + it.ai,
                        out, <unsigned char*>result._storage.data + offset,
                        it.inner,
                        it.step_b,
                        it.step_a,
                        op,
                        True,
                        out_step,
                    )
                _broadcast_rows_next(&it)
            return True
        return False
    if not (
        (op <= 3 and kind == FLOAT)
        or (op <= 2 and kind == INT)
        or (op in (0, 2) and kind == BOOL)
        or 8 <= op <= 13
        or (op in (16, 17) and kind == INT)
    ):
        return False
    # Exact output aliases cannot use speculative division with replay.
    # Keep the divisor precheck below, but process the whole dense span.
    if (
        op == 3
        and contiguous
        and a._shape == b._shape == result._shape
        and _is_contiguous(a)
        and _is_contiguous(b)
        and nvarray_can_reorder_float_elements()
    ):
        packed = True
    if not contiguous and (
        _matching_fortran_binary_output(a, b, result)
        and (kind != FLOAT or nvarray_can_reorder_float_elements())
    ):
        packed = contiguous = True
        out_step = 1
    if not contiguous and ((kind == FLOAT and op <= 3) or op in (16, 17)):
        return False
    if (
        kind == FLOAT
        and op == 1
        and a._ndim == 2
        and b._ndim == 1
        and a._dims[1] == 3
        and b._dims[0] == 3
        and a._shape == result._shape
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        first = <double*>a._storage.data + a._offset
        second = <double*>b._storage.data + b._offset
        target = <double*>result._storage.data + result._offset
        x0, x1, x2 = second[0], second[1], second[2]
        for row in range(a._dims[0]):
            target[3 * row] = first[3 * row] - x0
            target[3 * row + 1] = first[3 * row + 1] - x1
            target[3 * row + 2] = first[3 * row + 2] - x2
        return True
    _broadcast_rows_init(&it, a, b, result, size, packed)
    if kind == FLOAT and op in (0, 2):
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if (
            size >= 8
            and (
                packed
                or (
                    a._ndim == 1
                    and b._ndim == 1
                    and result._ndim == 1
                    and a._shape == b._shape == result._shape
                )
            )
            and nvarray_arithmetic_strided_neon(
                <double*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                <double*
                >result._storage.data + result._offset,
                size,
                it.step_a if packed else a._steps[0],
                it.step_b if packed else b._steps[0],
                1,
                op,
                packed,
            )
            == size
        ):
            return True
        # The ordered row providers preserve payloads even when both inputs
        # contain NaNs. Other row paths must retain the prior guard.
        nan_checked = (
            (
                NVARRAY_COMMON_KERNELS
                or NVARRAY_ORDERED_X64_ARITHMETIC
                or NVARRAY_ARM_NEON
            )
            and it.step_a != 0
            and it.step_b != 0
        )
        if not nan_checked and (packed or _is_contiguous(b)):
            operand_size = _array_size(b)
            if operand_size <= size:
                nan_checked = not _contains_nan(
                    <double*>b._storage.data + b._offset, operand_size
                )
        if not nan_checked and (packed or _is_contiguous(a)):
            operand_size = _array_size(a)
            if operand_size <= size:
                nan_checked = not _contains_nan(
                    <double*>a._storage.data + a._offset, operand_size
                )
        if not nan_checked:
            for row in range(it.rows):
                if it.step_b == 0:
                    first = <double*>b._storage.data + it.bi
                    first_step = it.step_b
                    second = <double*>a._storage.data + it.ai
                    second_step = it.step_a
                else:
                    first = <double*>a._storage.data + it.ai
                    first_step = it.step_a
                    second = <double*>b._storage.data + it.bi
                    second_step = it.step_b
                first_size = it.inner if first_step else 1
                second_size = it.inner if second_step else 1
                if _contains_nan_strided(
                    first, first_size, first_step
                ) and _contains_nan_strided(second, second_size, second_step):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size, packed)
    if op == 3:
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if packed or _is_contiguous(b):
            operand_size = _array_size(b)
            if not _nonzero_divisors(
                <double*>b._storage.data + b._offset, operand_size
            ):
                return False
        else:
            for row in range(it.rows):
                if not _nonzero_strided_divisors(
                    <double*>b._storage.data + it.bi, it.inner, it.step_b
                ):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size, packed)
    if (
        output_supplied
        and it.ndim == 2
        and it.rows >= 32
        and op not in (16, 17)
        and (kind != FLOAT or (op >= 8 and nvarray_can_defer_divide()))
    ):
        columns = _broadcast_columns(&it)
        if columns:
            out_step = result._steps[0]
    for row in range(it.rows):
        offset = _output_row_offset(result, row, it.inner, contiguous, columns)
        if op <= 3 and kind == FLOAT:
            _broadcast_float_row(
                <double*
                >a._storage.data + it.ai,
                <double*
                >b._storage.data + it.bi,
                <double*
                >result._storage.data + offset,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        elif op <= 2:
            if kind == INT:
                _broadcast_integer_arithmetic_row(
                    <int64_t*
                    >a._storage.data + it.ai,
                    <int64_t*
                    >b._storage.data + it.bi,
                    <int64_t*
                    >result._storage.data + offset,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    out_step,
                )
            else:
                _broadcast_integer_arithmetic_row(
                    <unsigned char*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    <unsigned char*
                    >result._storage.data + offset,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    out_step,
                )
        elif 8 <= op <= 13:
            if kind == FLOAT:
                _broadcast_compare_row(
                    <double*
                    >a._storage.data + it.ai,
                    <double*
                    >b._storage.data + it.bi,
                    <unsigned char*
                    >result._storage.data + offset,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    out_step,
                )
            elif kind == INT:
                _broadcast_compare_row(
                    <int64_t*
                    >a._storage.data + it.ai,
                    <int64_t*
                    >b._storage.data + it.bi,
                    <unsigned char*
                    >result._storage.data + offset,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    out_step,
                )
            else:
                _broadcast_compare_row(
                    <unsigned char*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    <unsigned char*
                    >result._storage.data + offset,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                    out_step,
                )
        else:
            ip = <int64_t*>a._storage.data + it.ai
            jp = <int64_t*>b._storage.data + it.bi
            out = <int64_t*>result._storage.data + offset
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


cdef void _warn_float_errors(
    int flags, int op, bint divide_by_zero, bint invalid
) except *:
    cdef object name
    name = (
        "divmod"
        if op == 18
        else (
            "floor_divide"
            if op == 14
            else ("add", "subtract", "multiply", "divide", "remainder", "power")[op]
        )
    )
    if divide_by_zero or flags & FE_DIVBYZERO:
        warnings.warn(
            f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2
        )
    if flags & FE_OVERFLOW:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if invalid or flags & FE_INVALID:
        warnings.warn(
            f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2
        )


cdef void _finish_float_errors(
    fexcept_t *saved, int op, bint divide_by_zero, bint invalid
) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags = fetestexcept(mask)
    if fesetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if flags or divide_by_zero or invalid:
        _warn_float_errors(flags, op, divide_by_zero, invalid)


cdef void _require_distinct_output_elements(nvarray output) except *:
    cdef size_t strides[4]
    cdef size_t widths[4]
    cdef size_t stride, span = 0
    cdef Py_ssize_t axis, dimension, count = 0, i, slot, size
    cdef vector[Py_ssize_t] offsets
    if _direct_output_layout(output):
        return
    # Sliced row-major buffers usually retain increasing stride magnitudes.
    for axis in range(output._ndim - 1, -1, -1):
        dimension = output._dims[axis]
        if dimension == 0:
            return
        if dimension > 1:
            stride = <size_t>output._steps[axis]
            if output._steps[axis] < 0:
                stride = 0 - stride
            if stride <= span:
                break
            span += (dimension - 1) * stride
    else:
        return
    span = 0
    # The axis count is bounded by four. Insert each nontrivial stride in order.
    for axis in range(output._ndim):
        dimension = output._dims[axis]
        if dimension == 0:
            return
        if dimension > 1:
            stride = <size_t>output._steps[axis]
            if output._steps[axis] < 0:
                stride = 0 - stride
            slot = count
            while slot and strides[slot - 1] > stride:
                strides[slot] = strides[slot - 1]
                widths[slot] = widths[slot - 1]
                slot -= 1
            strides[slot] = stride
            widths[slot] = dimension - 1
            count += 1
    # A stride larger than the span of all faster axes cannot alias them.
    for i in range(count):
        stride = strides[i]
        if stride == 0:
            raise ValueError("out elements must not overlap")
        if stride <= span:
            break
        span += widths[i] * stride
    else:
        return
    # Unusual buffer exporters can provide injective layouts beyond that test.
    size = _array_size(output)
    offsets.resize(size)
    for i in range(size):
        offsets[i] = output._linear_offset(i)
    cpp_sort(offsets.begin(), offsets.end())
    for i in range(1, size):
        if offsets[i] == offsets[i - 1]:
            raise ValueError("out elements must not overlap")


cdef int _operand_kind(object value):
    if type(value) is int:
        return INT
    if type(value) is float:
        return FLOAT
    if type(value) is bool:
        return BOOL
    return _as_array(value)._storage.kind


cdef inline int _promoted_kind(object left, object right):
    cdef int a = _operand_kind(left), b = _operand_kind(right)
    return FLOAT if a == FLOAT or b == FLOAT else INT if a == INT or b == INT else BOOL


cdef void _check_input_casting(
    object casting, object left, object right=_ARG_MISSING, bint floating=False
) except *:
    cdef int first, second
    if casting not in ("no", "equiv"):
        return
    first = _operand_kind(left)
    if right is not _ARG_MISSING:
        second = _operand_kind(right)
        # Python integer scalars can adapt to an existing floating loop.
        if casting == "no" and type(left) is int and second == FLOAT:
            first = FLOAT
        if casting == "no" and type(right) is int and first == FLOAT:
            second = FLOAT
        if first != second or (floating and second != FLOAT):
            raise TypeError("input dtypes require conversion under this casting rule")
    if floating and first != FLOAT:
        raise TypeError("input dtype requires conversion under this casting rule")


cdef tuple _operand_shape(object value):
    return () if _is_scalar_input(value) else _as_array(value)._shape


cdef object _normalize_out(object out):
    if isinstance(out, tuple):
        if len(out) != 1:
            raise ValueError("a single-result call needs one output")
        return out[0]
    return out


cdef void _validate_casting(object casting) except *:
    if casting not in ("no", "equiv", "safe", "same_kind", "unsafe"):
        raise ValueError("invalid casting rule")


cdef bint _can_cast_output(int source, int target, object casting):
    if source == target or casting == "unsafe":
        return True
    if casting in ("no", "equiv"):
        return False
    # Only native bool, int64 and float64 are supported.
    return source == BOOL or (source == INT and target == FLOAT)


cdef bint _output_fallback(object out, tuple shape, int kind, object casting):
    cdef nvarray output = _require_output(out, False)
    if not _can_cast_output(kind, output._storage.kind, casting):
        raise TypeError("result dtype cannot be cast to out under the casting rule")
    if (
        output._shape != shape
        and _broadcast_shape(shape, output._shape) != output._shape
    ):
        raise ValueError("out has an incompatible shape")
    return output._shape != shape or output._storage.kind != kind


cdef object _store_result(
    object result, object out, object casting="same_kind", bint broadcast=True
):
    cdef nvarray output, converted
    cdef Py_ssize_t block, copies, i, width
    cdef char *source_data
    cdef char *target_data
    cdef tuple dimensions
    out = _normalize_out(out)
    if out is None:
        return result
    output = _require_output(out, False)
    dimensions = (<nvarray>result)._shape if isinstance(result, nvarray) else ()
    if not broadcast and dimensions != output._shape:
        raise ValueError("out must have the exact result shape")
    if broadcast and _broadcast_shape(dimensions, output._shape) != output._shape:
        raise ValueError("out has an incompatible shape")
    converted = _as_array(result)
    if not _can_cast_output(converted._storage.kind, output._storage.kind, casting):
        raise TypeError("result dtype cannot be cast to out under the casting rule")
    if converted._storage.kind != output._storage.kind:
        converted = converted.astype(output.dtype)
    if (
        dimensions == output._shape
        and converted._storage.kind == output._storage.kind
        and (
            converted is output
            or not _strided_storage_overlaps_output(converted, output, output.size)
        )
    ):
        return _copy_output(converted, output)
    if (
        dimensions
        and len(dimensions) < output._ndim
        and output._shape[output._ndim - len(dimensions) :] == dimensions
        and _is_contiguous(converted)
        and _is_contiguous(output)
        and not _strided_storage_overlaps_output(converted, output, output.size)
    ):
        block = _shape_size(dimensions)
        if block:
            width = _itemsize(output._storage.kind)
            copies = output.size // block
            source_data = <char*>converted._storage.data + converted._offset * width
            target_data = <char*>output._storage.data + output._offset * width
            for i in range(copies):
                memcpy(target_data + i * block * width, source_data, block * width)
        return output
    # The computed result has independent storage, so assignments may overlap
    # any original operand without corrupting unread input.
    output._assign(converted if dimensions else converted._get(converted._offset))
    return output


cdef inline nvarray _require_output(object out, bint scalar):
    cdef nvarray output
    if not isinstance(out, nvarray):
        raise TypeError("out must be a nvarray")
    if scalar:
        raise ValueError("out is not supported for a scalar result")
    output = out
    output._require_writable()
    _require_distinct_output_elements(output)
    return output


cdef inline void _check_output_result(nvarray output, tuple shape, int kind) except *:
    if output._shape != shape:
        raise ValueError("out has an incompatible shape")
    if output._storage.kind != kind:
        raise TypeError("out must have the result dtype")


cdef inline nvarray _validated_output(object out, tuple shape, int kind, bint scalar):
    cdef nvarray output = _require_output(out, scalar)
    _check_output_result(output, shape, kind)
    return output


cdef inline nvarray _copy_output(nvarray result, nvarray output):
    cdef Py_ssize_t i, size, width, row
    cdef char *source
    cdef char *target
    cdef _BroadcastRows it
    if result is output:
        return output
    size = result.size
    if not size:
        return output
    width = _itemsize(result._storage.kind)
    source = <char*>result._storage.data + result._offset * width
    target = <char*>output._storage.data + output._offset * width
    # Callers provide either the destination itself or an independent result.
    if _is_contiguous(result) and _is_contiguous(output):
        memcpy(target, source, size * width)
    elif (
        not NVARRAY_COMMON_KERNELS
        and size >= 32
        and _is_contiguous(result)
        and _is_reversed_contiguous_unary(output)
    ):
        nvarray_copy_reverse_flat(target - (size - 1) * width, source, size, <int>width)
    elif _is_contiguous(result) and output._ndim == 2:
        _copy_disjoint_2d(
            output._storage.data,
            output._offset,
            output._dims[0],
            output._dims[1],
            output._steps[0],
            output._steps[1],
            result,
            width,
        )
    elif result._shape == output._shape:
        _broadcast_rows_init(&it, result, output, output, size)
        _collapse_matching_output_span(&it)
        for row in range(it.rows):
            source = <char*>result._storage.data + it.ai * width
            target = <char*>output._storage.data + it.bi * width
            if it.step_a == it.step_b == 1:
                memcpy(target, source, it.inner * width)
            elif width == 8:
                for i in range(it.inner):
                    memcpy(target + i * it.step_b * 8, source + i * it.step_a * 8, 8)
            else:
                for i in range(it.inner):
                    target[i * it.step_b] = source[i * it.step_a]
            _broadcast_rows_next(&it)
    else:
        for i in range(size):
            memcpy(
                <char*
                >output._storage.data + output._linear_offset(i) * width,
                <char*
                >result._storage.data + result._linear_offset(i) * width,
                width,
            )
    return output


@cython.cdivision(True)
cdef size_t _output_stride_gcd(nvarray a, size_t period, size_t width) noexcept:
    cdef Py_ssize_t axis
    cdef size_t stride, remainder
    for axis in range(a._ndim):
        if a._dims[axis] <= 1:
            continue
        stride = <size_t>a._steps[axis]
        if a._steps[axis] < 0:
            stride = 0 - stride
        if stride > <size_t>PY_SSIZE_T_MAX // width:
            return 1
        stride *= width
        while stride:
            remainder = period % stride
            period = stride
            stride = remainder
    return period


@cython.cdivision(True)
cdef bint _disjoint_interleaved_outputs(
    nvarray left, nvarray right, size_t width, size_t right_width
) noexcept:
    # Every element starts at the same residue as its own view's origin
    # modulo the gcd of all active byte strides. Check the entire element,
    # including both directions around the period for unaligned buffers.
    cdef size_t a, b, gap
    cdef size_t period = _output_stride_gcd(left, 0, width)
    period = _output_stride_gcd(right, period, right_width)
    if period < width + right_width:
        return False
    a = (
        <uintptr_t>(
            <char*>left._storage.data + left._offset * <Py_ssize_t>width
        ) % period
    )
    b = (
        <uintptr_t>(
            <char*>right._storage.data + right._offset * <Py_ssize_t>right_width
        ) % period
    )
    gap = b - a if b >= a else period - (a - b)
    return gap >= width and period - gap >= right_width


cdef bint _output_arrays_overlap(
    nvarray left, nvarray right, Py_ssize_t size
) except -1:
    cdef Py_ssize_t i, byte, width = _itemsize(left._storage.kind)
    cdef Py_ssize_t right_width = _itemsize(right._storage.kind)
    cdef uintptr_t left_start = <uintptr_t>left._storage.data
    cdef uintptr_t right_start = <uintptr_t>right._storage.data
    cdef uintptr_t address
    cdef set addresses
    if (
        not left.size
        or not right.size
        or not _strided_storage_overlaps_output(left, right, right.size)
    ):
        return False
    if _is_contiguous(left) and _is_contiguous(right):
        return True
    if _disjoint_interleaved_outputs(left, right, width, right_width):
        return False
    addresses = set()
    for i in range(left.size):
        address = left_start + left._linear_offset(i) * width
        for byte in range(width):
            addresses.add(address + byte)
    for i in range(right.size):
        address = right_start + right._linear_offset(i) * right_width
        for byte in range(right_width):
            if address + byte in addresses:
                return True
    return False


cdef nvarray _direct_unary_destination(
    object value,
    object out,
    int kind,
    bint allow_fortran=False,
):
    """Return a compatible disjoint destination with matching dense layout."""
    cdef nvarray a, output
    cdef bint packed = False
    if type(value) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    a, output = value, out
    if output._storage.kind != kind:
        return None
    if a._ndim == output._ndim == 1:
        if a._dims[0] != output._dims[0]:
            return None
        packed = a._steps[0] == output._steps[0] == 1
    elif a._ndim == output._ndim == 2:
        if a._dims[0] != output._dims[0] or a._dims[1] != output._dims[1]:
            return None
        packed = (
            a._steps[1] == output._steps[1] == 1
            and a._steps[0] == output._steps[0] == a._dims[1]
        )
        if not packed and allow_fortran and a._dims[0] > 1 and a._dims[1] > 1:
            packed = (
                a._steps[0] == output._steps[0] == 1
                and a._steps[1] == output._steps[1] == a._dims[0]
            )
    elif output._shape != a._shape:
        return None
    if not packed and (not _is_contiguous(a) or not _is_contiguous(output)):
        if (
            not allow_fortran
            or not _has_fortran_layout(a)
            or not _has_fortran_layout(output)
        ):
            return None
    if output._storage.readonly:
        output._require_writable()
    if (
        a._storage == output._storage
        or a._storage.has_buffer
        or output._storage.has_buffer
    ):
        if packed:
            if _contiguous_storage_overlaps(a, _array_size(a), output, _array_size(a)):
                return None
        elif _strided_storage_overlaps_output(a, output, _array_size(a)):
            return None
    return output


cdef nvarray _direct_unary_span_destination(
    object value,
    object out,
    int kind,
    bint allow_fortran,
    Py_ssize_t *source_offset,
    Py_ssize_t *target_offset,
):
    """Validate a disjoint output with the same dense physical traversal."""
    cdef nvarray a, output
    cdef Py_ssize_t size, axis, dimension, expected = 1, step
    cdef unsigned remaining = 0
    output = _direct_unary_destination(value, out, kind, allow_fortran)
    if output is not None:
        a = value
        source_offset[0], target_offset[0] = a._offset, output._offset
        return output
    if type(value) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    a, output = value, out
    if a._shape != output._shape or output._storage.kind != kind:
        return None
    if a._storage.kind == FLOAT and not nvarray_can_reorder_float_elements():
        return None
    size = _array_size(a)
    source_offset[0], target_offset[0] = a._offset, output._offset
    if size:
        for axis in range(a._ndim):
            if a._dims[axis] > 1:
                if a._steps[axis] != output._steps[axis]:
                    return None
                remaining |= 1 << axis
        # Every nontrivial axis must extend the span without a gap.
        while remaining:
            for axis in range(a._ndim):
                if remaining & (1 << axis):
                    step = a._steps[axis]
                    if step == expected or step == -expected:
                        dimension = a._dims[axis]
                        if step < 0:
                            source_offset[0] += (dimension - 1) * step
                            target_offset[0] += (dimension - 1) * step
                        expected *= dimension
                        remaining &= ~(1 << axis)
                        break
            else:
                return None
        if expected != size:
            return None
    if output._storage.readonly:
        output._require_writable()
    if _strided_storage_overlaps_output(a, output, size):
        return None
    return output


cdef nvarray _direct_strided_unary_destination(object value, object out, int kind):
    cdef nvarray a, output
    cdef Py_ssize_t size
    if type(value) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    a, output = value, out
    if a._shape != output._shape or output._storage.kind != kind:
        return None
    size = _array_size(a)
    if _strided_storage_overlaps_output(a, output, size):
        return None
    output._require_writable()
    _require_distinct_output_elements(output)
    return output


cdef nvarray _expanded_scalar_destination(nvarray a, object out, int kind):
    cdef nvarray output
    cdef Py_ssize_t i, shift
    out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    output = out
    if (
        output._storage.kind != kind
        or output._ndim <= a._ndim
        or not _is_contiguous(a)
        or not _is_contiguous(output)
    ):
        return None
    shift = output._ndim - a._ndim
    for i in range(a._ndim):
        if output._dims[i + shift] != a._dims[i]:
            return None
    output._require_writable()
    if _strided_storage_overlaps_output(a, output, _array_size(output)):
        return None
    return output


cdef void _repeat_output_prefix(nvarray output, Py_ssize_t block) noexcept:
    cdef Py_ssize_t size = _array_size(output), i, width = _itemsize(
        output._storage.kind
    )
    cdef char *target = <char*>output._storage.data + output._offset * width
    if block:
        for i in range(block, size, block):
            memcpy(target + i * width, target, block * width)

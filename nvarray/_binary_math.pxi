cdef extern from "_kernels/arithmetic.h":
    void nvarray_clip_repeated_row(
        const double *source,
        const double *lower,
        const double *upper,
        double *target,
        Py_ssize_t size,
        Py_ssize_t width,
    ) noexcept
    uint64_t _quiet_extreme_bits "nvarray_quiet_extreme_bits"(
        uint64_t abits, uint64_t bbits, int op, uint64_t *signaling
    ) noexcept
    uint64_t nvarray_strided_pair_extreme(
        const double *left,
        const double *right,
        double *target,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        int op,
    ) noexcept
    uint64_t nvarray_strided_broadcast_extreme(
        const double *left,
        const double *right,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t left_row,
        Py_ssize_t left_column,
        Py_ssize_t right_row,
        Py_ssize_t right_column,
        Py_ssize_t target_row,
        Py_ssize_t target_column,
        int op,
        bint nan_free,
    ) noexcept
    void nvarray_xor_three_truth_int64(
        const int64_t *source,
        unsigned char *target,
        Py_ssize_t size,
        bint first,
        bint second,
        bint third,
    ) noexcept


cdef inline uint64_t _float_extreme_loop(
    double *ap,
    double *bp,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t abits, bbits, rbits, signaling = 0
    if op == 0:
        for i in range(size):
            memcpy(&abits, ap + i * astep, sizeof(abits))
            memcpy(&bbits, bp + i * bstep, sizeof(bbits))
            rbits = _quiet_extreme_bits(abits, bbits, 0, &signaling)
            memcpy(out + i, &rbits, sizeof(rbits))
    else:
        for i in range(size):
            memcpy(&abits, ap + i * astep, sizeof(abits))
            memcpy(&bbits, bp + i * bstep, sizeof(bbits))
            rbits = _quiet_extreme_bits(abits, bbits, 1, &signaling)
            memcpy(out + i, &rbits, sizeof(rbits))
    return signaling


cdef inline uint64_t _float_extreme_contiguous(
    double *ap,
    double *bp,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t block = 128
    cdef Py_ssize_t start = 0, i
    cdef uint64_t abits, bbits
    cdef uint32_t special, exponent_a, exponent_b

    while size - start >= block:
        # A 32-bit exponent test lets compilers screen more lanes at once.
        # Keep infinities with NaNs so only the exponent needs checking.
        special = 0
        for i in range(block):
            memcpy(&abits, ap + (start + i) * astep, sizeof(abits))
            memcpy(&bbits, bp + (start + i) * bstep, sizeof(bbits))
            exponent_a = <uint32_t>(abits >> 32) & 0x7FF00000
            exponent_b = <uint32_t>(bbits >> 32) & 0x7FF00000
            special |= (exponent_a == 0x7FF00000) | (exponent_b == 0x7FF00000)
        if special:
            # Keep scanning costs bounded when NaNs are common.
            break
        if op == 0:
            for i in range(start, start + block):
                out[i] = (
                    ap[i * astep] if ap[i * astep] > bp[i * bstep] else bp[i * bstep]
                )
        else:
            for i in range(start, start + block):
                out[i] = (
                    ap[i * astep] if ap[i * astep] < bp[i * bstep] else bp[i * bstep]
                )
        start += block

    return _float_extreme_loop(
        ap + start * astep,
        bp + start * bstep,
        out + start,
        size - start,
        astep,
        bstep,
        op,
    )


cdef void _float_extreme_row(
    double *ap,
    double *bp,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) except *:
    cdef Py_ssize_t start = 0, common_start = -1
    cdef uint64_t signaling = 0
    cdef int vector_signaling = 0
    if astep == 1 and bstep == 1:
        start = nvarray_pair_extreme_neon(ap, bp, out, size, op, &vector_signaling)
    elif size >= 8 and (astep == 0 or bstep == 0):
        start = nvarray_scalar_extreme_neon(
            ap, bp, out, size, astep, bstep, op, &vector_signaling
        )
        if not start and astep == 1 and bstep == 0:
            common_start = nvarray_quiet_scalar_common_prefix(
                ap, bp[0], out, size, op, True
            )
        elif not start and astep == 0 and bstep == 1:
            common_start = nvarray_quiet_scalar_common_prefix(
                bp, ap[0], out, size, op, False
            )
    if 0 <= common_start < size:
        if astep == 1:
            signaling = _float_extreme_loop(
                ap + common_start, bp, out + common_start, size - common_start, 1, 0, op
            )
        else:
            signaling = _float_extreme_loop(
                ap, bp + common_start, out + common_start, size - common_start, 0, 1, op
            )
    elif common_start < 0 and start < size:
        # Literal strides expose the invariant scalar and contiguous loads.
        if astep == 1 and bstep == 1:
            signaling = _float_extreme_contiguous(
                ap + start, bp + start, out + start, size - start, 1, 1, op
            )
        elif astep == 1 and bstep == 0:
            signaling = _float_extreme_contiguous(
                ap + start, bp, out + start, size - start, 1, 0, op
            )
        elif astep == 0 and bstep == 1:
            signaling = _float_extreme_contiguous(
                ap, bp + start, out + start, size - start, 0, 1, op
            )
        else:
            signaling = _float_extreme_loop(
                ap + start * astep,
                bp + start * bstep,
                out + start,
                size - start,
                astep,
                bstep,
                op,
            )
    signaling |= vector_signaling
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _scalar_extreme_row(
    nvarray source,
    nvarray result,
    Py_ssize_t offset,
    Py_ssize_t output_offset,
    Py_ssize_t size,
    Py_ssize_t step,
    double scalar_float,
    int64_t scalar_int,
    bint reverse,
    int op,
) except *:
    cdef Py_ssize_t i
    cdef double *out
    cdef unsigned char scalar_bool = <unsigned char>scalar_int
    cdef unsigned char *bools
    cdef int64_t *ints
    if source._storage.kind == FLOAT:
        out = <double*>result._storage.data + output_offset
        if reverse:
            _float_extreme_row(
                &scalar_float, <double*>source._storage.data + offset,
                out,
                size,
                0,
                step,
                op,
            )
        else:
            _float_extreme_row(
                <double*>source._storage.data + offset,
                &scalar_float,
                out,
                size,
                step,
                0,
                op,
            )
    elif result._storage.kind == FLOAT:
        out = <double*>result._storage.data + output_offset
        if source._storage.kind == INT:
            ints = <int64_t*>source._storage.data + offset
            for i in range(size):
                out[i] = <double>ints[i * step]
        else:
            bools = <unsigned char*>source._storage.data + offset
            for i in range(size):
                out[i] = <double>(bools[i * step] != 0)
        if reverse:
            _float_extreme_row(&scalar_float, out, out, size, 0, 1, op)
        else:
            _float_extreme_row(out, &scalar_float, out, size, 1, 0, op)
    elif source._storage.kind == INT:
        _broadcast_integer_math_row(
            <int64_t*>source._storage.data + offset,
            &scalar_int, <int64_t*>result._storage.data + output_offset,
            NULL,
            size,
            step,
            0,
            op,
        )
    elif result._storage.kind == BOOL:
        _broadcast_integer_math_row(
            <unsigned char*>source._storage.data + offset,
            &scalar_bool, <unsigned char*>result._storage.data + output_offset,
            NULL,
            size,
            step,
            0,
            op,
        )
    else:
        bools = <unsigned char*>source._storage.data + offset
        ints = <int64_t*>result._storage.data + output_offset
        if op == 0:
            for i in range(size):
                ints[i] = (
                    (bools[i * step] != 0)
                    if (bools[i * step] != 0) > scalar_int
                    else scalar_int
                )
        else:
            for i in range(size):
                ints[i] = (
                    (bools[i * step] != 0)
                    if (bools[i * step] != 0) < scalar_int
                    else scalar_int
                )


cdef bint _contiguous_float_extreme(
    nvarray a, nvarray b, nvarray result, int op
) except -1:
    cdef Py_ssize_t size = result._dims[0] if result._ndim == 1 else _array_size(result)
    cdef Py_ssize_t astep, bstep
    cdef double *ap
    cdef double *bp
    cdef double ascalar, bscalar
    if (
        op > 1
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or result._storage.kind != FLOAT
    ):
        return False
    if a._storage.kind == FLOAT and a._shape == result._shape and _is_contiguous(a):
        astep = 1
    elif _array_size(a) == 1:
        astep = 0
    else:
        return False
    if b._storage.kind == FLOAT and b._shape == result._shape and _is_contiguous(b):
        bstep = 1
    elif _array_size(b) == 1:
        bstep = 0
    else:
        return False
    if not size:
        return True
    if a._storage.kind == FLOAT:
        ap = <double*>a._storage.data + a._offset
    else:
        ascalar = _read_double(a._storage, a._offset)
        ap = &ascalar
    if b._storage.kind == FLOAT:
        bp = <double*>b._storage.data + b._offset
    else:
        bscalar = _read_double(b._storage, b._offset)
        bp = &bscalar
    _float_extreme_row(ap, bp, <double*>result._storage.data, size, astep, bstep, op)
    return True


cdef bint _contiguous_int_extreme(
    nvarray a, nvarray b, nvarray result, int op
) except -1:
    cdef Py_ssize_t size = _array_size(result)
    cdef Py_ssize_t astep, bstep, i
    cdef int64_t *ap
    cdef int64_t *bp
    cdef int64_t *out
    cdef int64_t ascalar, bscalar
    if op > 1 or result._storage.kind != INT:
        return False
    if _array_size(a) == 1:
        astep = 0
    elif a._storage.kind == INT and a._shape == result._shape and _is_contiguous(a):
        astep = 1
    else:
        return False
    if _array_size(b) == 1:
        bstep = 0
    elif b._storage.kind == INT and b._shape == result._shape and _is_contiguous(b):
        bstep = 1
    else:
        return False
    if not size:
        return True
    if a._storage.kind == INT:
        ap = <int64_t*>a._storage.data + a._offset
    else:
        ascalar = _read_int(a._storage, a._offset)
        ap = &ascalar
    if b._storage.kind == INT:
        bp = <int64_t*>b._storage.data + b._offset
    else:
        bscalar = _read_int(b._storage, b._offset)
        bp = &bscalar
    out = <int64_t*>result._storage.data
    if astep == bstep == 1:
        nvarray_disjoint_int_extreme(ap, bp, out, size, op)
    elif op == 0:
        for i in range(size):
            out[i] = ap[i * astep] if ap[i * astep] > bp[i * bstep] else bp[i * bstep]
    else:
        for i in range(size):
            out[i] = ap[i * astep] if ap[i * astep] < bp[i * bstep] else bp[i * bstep]
    return True


cdef inline uint64_t _logical_signaling_bits(uint64_t magnitude) noexcept:
    # Signaling NaNs occupy the interval between infinity and the quiet bit.
    return (magnitude - <uint64_t>0x7FF0000000000001) < <uint64_t>0x0007FFFFFFFFFFFF


cdef void _logical_and_float(
    double *left, double *right, unsigned char *out, Py_ssize_t size
) except *:
    cdef Py_ssize_t i
    cdef uint64_t a, b, am, bm, signaling = 0
    cdef int vector_signaling = 0
    cdef Py_ssize_t start = nvarray_logical_and_neon(
        left, right, out, size, &vector_signaling
    )
    signaling = vector_signaling
    for i in range(start, size):
        memcpy(&a, left + i, sizeof(a))
        memcpy(&b, right + i, sizeof(b))
        am = a & <uint64_t>0x7FFFFFFFFFFFFFFF
        bm = b & <uint64_t>0x7FFFFFFFFFFFFFFF
        out[i] = (am != 0) & (bm != 0)
        signaling |= _logical_signaling_bits(am) | (
            (am != 0) & _logical_signaling_bits(bm)
        )
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_and_integer(
    _bitwise_type *left, _bitwise_type *right, unsigned char *out, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = (left[i] != 0) & (right[i] != 0)


cdef void _logical_float_binary(
    double *left,
    double *right,
    unsigned char *out,
    Py_ssize_t size,
    int op,
    bint deferred=False,
) except *:
    cdef Py_ssize_t i = 0
    cdef int vector_signaling = 0
    cdef uint64_t a, b, am, bm, signaling = 0
    cdef bint x, y
    if op == 2 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        i = nvarray_logical_xor_neon(
            left, right, out, size, &vector_signaling, deferred
        )
        signaling = vector_signaling
    elif op < 2 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        i = nvarray_logical_float_pair(left, right, out, size, op)
    if op == 1:
        for i in range(i, size):
            memcpy(&a, left + i, sizeof(a))
            memcpy(&b, right + i, sizeof(b))
            out[i] = ((a | b) & <uint64_t>0x7FFFFFFFFFFFFFFF) != 0
        return
    for i in range(i, size):
        memcpy(&a, left + i, sizeof(a))
        memcpy(&b, right + i, sizeof(b))
        am = a & <uint64_t>0x7FFFFFFFFFFFFFFF
        bm = b & <uint64_t>0x7FFFFFFFFFFFFFFF
        x, y = am != 0, bm != 0
        if op == 0:
            out[i] = x and y
        else:
            out[i] = x != y
        if op == 2:
            signaling |= _logical_signaling_bits(am) | _logical_signaling_bits(bm)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_integer_binary(
    _bitwise_type *left,
    _bitwise_type *right,
    unsigned char *out,
    Py_ssize_t size,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef bint x, y
    for i in range(size):
        x, y = left[i] != 0, right[i] != 0
        if op == 0:
            out[i] = x and y
        elif op == 1:
            out[i] = x or y
        else:
            out[i] = x != y


cdef void _logical_float_not(
    double *source, unsigned char *out, Py_ssize_t size
) except *:
    cdef Py_ssize_t i = 0
    cdef int vector_signaling = 0
    cdef uint64_t bits, magnitude, signaling = 0
    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        i = nvarray_logical_not_neon(source, out, size, &vector_signaling)
        signaling = vector_signaling
    for i in range(i, size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        out[i] = magnitude == 0
        signaling |= (magnitude > <uint64_t>0x7FF0000000000000) & (
            (magnitude & <uint64_t>0x0008000000000000) == 0
        )
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_integer_not(
    _bitwise_type *source, unsigned char *out, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = source[i] == 0


cdef uint64_t _strided_logical_float_not(
    double *source, unsigned char *out, Py_ssize_t size, Py_ssize_t step
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    for i in range(size):
        memcpy(&bits, source + i * step, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        out[i] = magnitude == 0
        signaling |= (magnitude > <uint64_t>0x7FF0000000000000) & (
            (magnitude & <uint64_t>0x0008000000000000) == 0
        )
    return signaling


cdef void _strided_logical_integer_not(
    _bitwise_type *source, unsigned char *out, Py_ssize_t size, Py_ssize_t step
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = source[i * step] == 0


cdef void _logical_integer_scalar(
    _bitwise_type *source, unsigned char *out, Py_ssize_t size, int op, bint scalar
) noexcept:
    cdef Py_ssize_t i
    if (op == 0 and not scalar) or (op == 1 and scalar):
        memset(out, op == 1, size)
    elif op == 2 and scalar:
        for i in range(size):
            out[i] = source[i] == 0
    else:
        for i in range(size):
            out[i] = source[i] != 0


cdef bint _logical_float_scalar(
    double *source,
    unsigned char *out,
    Py_ssize_t size,
    int op,
    bint scalar,
    bint scalar_signaling,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef uint64_t bits, magnitude, signaling = 0
    cdef int vector_signaling = 0
    cdef bint truth
    cdef bint check_array = op == 2 or (op == 0 and (not reverse or scalar))
    cdef bint check_scalar = scalar_signaling and (op == 2 or (op == 0 and reverse))
    cdef bint check_scalar_if_true = scalar_signaling and op == 0 and not reverse
    if check_scalar:
        signaling = 1
    if not check_array and not check_scalar_if_true:
        if (op == 0 and not scalar) or (op == 1 and scalar):
            memset(out, op == 1, size)
            return signaling != 0
        for i in range(size):
            memcpy(&bits, source + i, sizeof(bits))
            truth = (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) != 0
            out[i] = not truth if op == 2 and scalar else truth
        return signaling != 0
    if NVARRAY_MSVC_ARM64 and op == 2:
        start = nvarray_logical_xor_scalar_neon(source, out, size, scalar)
    elif op == 2 or (op == 0 and not check_scalar_if_true):
        start = nvarray_logical_not_neon(source, out, size, &vector_signaling)
        signaling |= vector_signaling
        if op == 0 and not scalar:
            memset(out, 0, start)
        elif op == 0 or not scalar:
            for i in range(start):
                out[i] ^= 1
    for i in range(start, size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        truth = magnitude != 0
        if op == 0:
            out[i] = truth and scalar
        elif op == 1:
            out[i] = truth or scalar
        else:
            out[i] = truth != scalar
        if check_array:
            signaling |= (magnitude > <uint64_t>0x7FF0000000000000) & (
                (magnitude & <uint64_t>0x0008000000000000) == 0
            )
        if check_scalar_if_true:
            signaling |= truth
    return signaling != 0


cdef object _logical_scalar(object left, object right, int op, object out=None):
    cdef nvarray source, result
    cdef object scalar_value
    cdef Py_ssize_t i, size
    cdef int scalar_overflow
    cdef int64_t scalar_int
    cdef int64_t *integer_source
    cdef double scalar_float
    cdef uint64_t bits, magnitude
    cdef bint reverse = False, scalar, scalar_signaling = False, signaling = False
    cdef unsigned char *target
    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        source, scalar_value = left, right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        source, scalar_value = right, left
        reverse = True
    else:
        return None
    if not _is_contiguous(source):
        return None
    if (source._storage.kind == FLOAT or type(scalar_value) is float) and (
        not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
    ):
        return None
    if type(scalar_value) is float:
        scalar_float = PyFloat_AS_DOUBLE(scalar_value)
        memcpy(&bits, &scalar_float, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        scalar = magnitude != 0
        scalar_signaling = (
            magnitude > <uint64_t>0x7FF0000000000000
            and (magnitude & <uint64_t>0x0008000000000000) == 0
        )
    elif type(scalar_value) is bool:
        scalar = scalar_value is True
    else:
        scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
        if scalar_overflow:
            return None
        if (
            op == 0
            and source._storage.kind == FLOAT
            and (
                scalar_int > <int64_t>9007199254740992
                or scalar_int < -<int64_t>9007199254740992
            )
        ):
            return None
        scalar = scalar_int != 0
    size = _array_size(source)
    if size and op == 0 and source._storage.kind == INT and type(scalar_value) is float:
        integer_source = <int64_t*>source._storage.data + source._offset
        for i in range(size):
            if (
                integer_source[i] > <int64_t>9007199254740992
                or integer_source[i] < -<int64_t>9007199254740992
            ):
                return None
    if out is None:
        result = _new_array(source._shape, BOOL, False)
    else:
        result = _direct_unary_destination(source, out, BOOL)
        if result is None:
            return None
    if not size:
        return result
    target = <unsigned char*>result._storage.data + result._offset
    if source._storage.kind == FLOAT:
        signaling = _logical_float_scalar(
            <double*>source._storage.data + source._offset,
            target,
            size,
            op,
            scalar,
            scalar_signaling,
            reverse,
        )
    else:
        if source._storage.kind == INT:
            _logical_integer_scalar(
                <int64_t*>source._storage.data + source._offset,
                target,
                size,
                op,
                scalar,
            )
        else:
            _logical_integer_scalar(
                <unsigned char*>source._storage.data + source._offset,
                target,
                size,
                op,
                scalar,
            )
        if scalar_signaling:
            if op == 2 or (op == 0 and reverse):
                signaling = True
            elif op == 0:
                for i in range(size):
                    if target[i]:
                        signaling = True
                        break
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return result


cdef void _where_matching(
    _round_input_type *left,
    _round_input_type *right,
    unsigned char *condition,
    _round_input_type *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    Py_ssize_t cstep,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _round_input_type is double:
        if size and astep == 1 and cstep == 1 and (bstep == 0 or bstep == 1):
            start = nvarray_where_float_neon(left, right, condition, out, size, bstep)
        else:
            start = nvarray_where_strided_64(
                left, right, condition, out, size, astep, bstep, cstep
            )
    elif _round_input_type is int64_t:
        start = nvarray_where_strided_64(
            left, right, condition, out, size, astep, bstep, cstep
        )
    elif astep == bstep and (astep == 1 or astep == -1) and cstep == 1:
        start = nvarray_where_bool_prefix(left, right, condition, out, size, astep)
    if astep == 1 and bstep == 1 and cstep == 1:
        for i in range(start, size):
            out[i] = left[i] if condition[i] else right[i]
    elif astep == 1 and bstep == 0 and cstep == 1:
        for i in range(start, size):
            out[i] = left[i] if condition[i] else right[0]
    else:
        for i in range(start, size):
            out[i] = left[i * astep] if condition[i * cstep] else right[i * bstep]


@cython.cdivision(True)
cdef void _where_repeated_mask_scalar(
    nvarray array,
    const _round_input_type *source,
    const unsigned char *condition,
    _round_input_type scalar,
    _round_input_type *target,
    Py_ssize_t size,
    Py_ssize_t condition_step,
    bint select_array,
) noexcept:
    cdef Py_ssize_t last = array._ndim - 1
    cdef Py_ssize_t width = array._dims[last], rows = size // width
    cdef Py_ssize_t step = array._steps[last], row_step, row, col, offset = 0
    cdef Py_ssize_t coordinates[4]
    cdef bint regular = _regular_prefix_step(array._dims, array._steps, last, &row_step)
    if array._ndim == 3 and array._dims[0] >= 32 and _has_fortran_layout(array):
        nvarray_select_columns(
            <const char*>source, <const char*>&scalar,
            condition, <char*>target,
            array._dims[0],
            array._dims[1],
            width,
            condition_step,
            select_array,
            sizeof(scalar),
        )
        return
    if regular and row_step in (-1, 1):
        # Column-major input can load each chosen column contiguously and
        # decide the scalar alternative once for the entire column.
        for col in range(width):
            if (condition[col * condition_step] != 0) == select_array:
                for row in range(rows):
                    target[row * width + col] = source[row * row_step + col * step]
            else:
                for row in range(rows):
                    target[row * width + col] = scalar
        return
    for col in range(last):
        coordinates[col] = 0
    for row in range(rows):
        for col in range(width):
            target[row * width + col] = (
                source[offset + col * step]
                if (condition[col * condition_step] != 0) == select_array
                else scalar
            )
        if row + 1 < rows:
            if regular:
                offset += row_step
            else:
                offset = _next_strided_row(array, offset, coordinates, last)


cdef bint _where_repeated_mask(
    nvarray condition, nvarray a, nvarray b, nvarray result
) noexcept:
    cdef nvarray array, scalar
    cdef bint select_array
    cdef int kind = result._storage.kind
    cdef Py_ssize_t size = _array_size(result), width, condition_step
    cdef int64_t scalar_int
    cdef double scalar_float
    cdef unsigned char *mask
    if condition._storage.kind != BOOL or result._ndim < 2 or not size:
        return False
    width = result._dims[result._ndim - 1]
    if (
        width < 2
        or condition._dims[condition._ndim - 1] != width
        or _array_size(condition) != width
    ):
        return False
    if a._storage.kind == kind and a._shape == result._shape and _array_size(b) == 1:
        array, scalar, select_array = a, b, True
    elif b._storage.kind == kind and b._shape == result._shape and _array_size(a) == 1:
        array, scalar, select_array = b, a, False
    else:
        return False
    mask = <unsigned char*>condition._storage.data + condition._offset
    condition_step = condition._steps[condition._ndim - 1]
    if kind == FLOAT:
        if scalar._storage.kind == FLOAT:
            scalar_float = (<double*>scalar._storage.data)[scalar._offset]
        else:
            scalar_int = _read_int(scalar._storage, scalar._offset)
            if scalar_int < -9007199254740992 or scalar_int > 9007199254740992:
                return False
            scalar_float = <double>scalar_int
        _where_repeated_mask_scalar(
            array, <double*>array._storage.data + array._offset,
            mask,
            scalar_float, <double*>result._storage.data,
            size,
            condition_step,
            select_array,
        )
    elif kind == INT:
        scalar_int = _read_int(scalar._storage, scalar._offset)
        _where_repeated_mask_scalar(
            array, <int64_t*>array._storage.data + array._offset,
            mask,
            scalar_int, <int64_t*>result._storage.data,
            size,
            condition_step,
            select_array,
        )
    else:
        _where_repeated_mask_scalar(
            array, <unsigned char*>array._storage.data + array._offset,
            mask,
            (<unsigned char*>scalar._storage.data)[scalar._offset],
            <unsigned char*
            >result._storage.data,
            size,
            condition_step,
            select_array,
        )
    return True


cdef void _where_matching_2d(
    _round_input_type *left,
    _round_input_type *right,
    unsigned char *condition,
    _round_input_type *out,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t right_row_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t row
    for row in range(rows):
        _where_matching(
            left + row * columns,
            right + row * right_row_step,
            condition + row * columns,
            out + row * columns,
            columns,
            1,
            right_step,
            1,
        )


cdef void _broadcast_integer_math_row(
    _bitwise_type *left,
    _bitwise_type *right,
    _bitwise_type *out,
    unsigned char *logical_out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef _bitwise_type x, y
    for i in range(size):
        x, y = _numeric_value(left[i * astep]), _numeric_value(right[i * bstep])
        if op == 0:
            out[i] = x if x > y else y
        elif op == 1:
            out[i] = x if x < y else y
        else:
            logical_out[i] = x != 0 and y != 0


cdef void _broadcast_mixed_math_row(
    int64_t *integers,
    unsigned char *booleans,
    int64_t *out,
    unsigned char *logical_out,
    Py_ssize_t size,
    Py_ssize_t istep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        x, y = integers[i * istep], _numeric_value(booleans[i * bstep])
        if op == 0:
            out[i] = x if x > y else y
        elif op == 1:
            out[i] = x if x < y else y
        elif op == 2:
            logical_out[i] = x != 0 and y != 0
        elif op == 3:
            logical_out[i] = x != 0 or y != 0
        else:
            logical_out[i] = (x != 0) != (y != 0)


cdef void _broadcast_mixed_math(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef int64_t *out
    cdef unsigned char *logical_out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = (
            (<int64_t*>result._storage.data + result._offset + row * it.inner)
            if op < 2
            else NULL
        )
        logical_out = (
            <unsigned char*>result._storage.data + result._offset + row * it.inner
        )
        if a._storage.kind == INT:
            _broadcast_mixed_math_row(
                <int64_t*
                >a._storage.data + it.ai,
                <unsigned char*
                >b._storage.data + it.bi,
                out,
                logical_out,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        else:
            _broadcast_mixed_math_row(
                <int64_t*
                >b._storage.data + it.bi,
                <unsigned char*
                >a._storage.data + it.ai,
                out,
                logical_out,
                it.inner,
                it.step_b,
                it.step_a,
                op,
            )
        _broadcast_rows_next(&it)


cdef void _mixed_float_math_row(
    double *floats,
    _bitwise_type *integers,
    double *out,
    unsigned char *logical_out,
    Py_ssize_t size,
    Py_ssize_t fstep,
    Py_ssize_t istep,
    int op,
    bint reverse,
) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    for i in range(size):
        if reverse:
            x, y = <double>_numeric_value(integers[i * istep]), floats[i * fstep]
        else:
            x, y = floats[i * fstep], <double>_numeric_value(integers[i * istep])
        if op == 0:
            out[i] = x if c_isnan(x) or x > y else y
        elif op == 1:
            out[i] = x if c_isnan(x) or x < y else y
        else:
            logical_out[i] = x != 0 and y != 0


cdef void _broadcast_mixed_float_math(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef nvarray floats = a if a._storage.kind == FLOAT else b
    cdef nvarray integers = b if floats is a else a
    cdef bint reverse = floats is b
    cdef Py_ssize_t fi, ii, fs, ins
    cdef double *out
    cdef unsigned char *logical_out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        fi, ii = (it.bi, it.ai) if reverse else (it.ai, it.bi)
        fs, ins = (it.step_b, it.step_a) if reverse else (it.step_a, it.step_b)
        out = <double*>result._storage.data + row * it.inner if op != 4 else NULL
        logical_out = <unsigned char*>result._storage.data + row * it.inner
        if integers._storage.kind == INT:
            _mixed_float_math_row(
                <double*
                >floats._storage.data + fi,
                <int64_t*
                >integers._storage.data + ii,
                out,
                logical_out,
                it.inner,
                fs,
                ins,
                op,
                reverse,
            )
        else:
            _mixed_float_math_row(
                <double*
                >floats._storage.data + fi,
                <unsigned char*
                >integers._storage.data + ii,
                out,
                logical_out,
                it.inner,
                fs,
                ins,
                op,
                reverse,
            )
        _broadcast_rows_next(&it)


ctypedef fused _binary_math_right_type:
    double
    int64_t
    unsigned char


cdef void _binary_math_row(
    _round_input_type *left,
    _binary_math_right_type *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    if op == 2:
        for i in range(size):
            x = <double>_numeric_value(left[i * astep])
            y = <double>_numeric_value(right[i * bstep])
            out[i] = c_hypot(x, y)
    else:
        for i in range(size):
            x = <double>_numeric_value(left[i * astep])
            y = <double>_numeric_value(right[i * bstep])
            out[i] = atan2(x, y)


cdef void _broadcast_binary_math_native(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef double *out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = <double*>result._storage.data + row * it.inner
        if a._storage.kind == FLOAT:
            if b._storage.kind == FLOAT:
                _binary_math_row(
                    <double*>a._storage.data + it.ai, <double*>b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            elif b._storage.kind == INT:
                _binary_math_row(
                    <double*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            else:
                _binary_math_row(
                    <double*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
        elif a._storage.kind == INT:
            if b._storage.kind == FLOAT:
                _binary_math_row(
                    <int64_t*>a._storage.data + it.ai, <double*>b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            elif b._storage.kind == INT:
                _binary_math_row(
                    <int64_t*
                    >a._storage.data + it.ai,
                    <int64_t*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            else:
                _binary_math_row(
                    <int64_t*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
        else:
            if b._storage.kind == FLOAT:
                _binary_math_row(
                    <unsigned char*
                    >a._storage.data + it.ai,
                    <double*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            elif b._storage.kind == INT:
                _binary_math_row(
                    <unsigned char*
                    >a._storage.data + it.ai,
                    <int64_t*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
            else:
                _binary_math_row(
                    <unsigned char*
                    >a._storage.data + it.ai,
                    <unsigned char*
                    >b._storage.data + it.bi,
                    out,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    op,
                )
        _broadcast_rows_next(&it)


cdef bint _packed_repeated_float_extreme(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) except -1:
    cdef nvarray matrix, vector
    cdef bint reverse, column = False, vector_column, dense, nan_free = False
    cdef Py_ssize_t width, rows, block, i, count, source_size, vector_size
    cdef Py_ssize_t source_row, source_column, value_row, value_column, target_row, target_column
    cdef Py_ssize_t block_rows, block_count
    cdef uint64_t signaling
    cdef double bounds[512]
    cdef double *source
    cdef double *target
    cdef double *row
    cdef double *source_start
    if (
        op >= 2
        or not size
        or result._ndim < 2
        or (size < 96 and (result._ndim != 2 or _is_contiguous(result)))
        or result._storage.kind != FLOAT
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or not nvarray_can_reorder_float_elements()
    ):
        return False
    width = result._dims[result._ndim - 1]
    if width < 2:
        return False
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
    vector_column = not column and _matches_singleton_column(vector, result)
    if not vector_column and (
        vector._ndim > result._ndim
        or _array_size(vector) != width
        or vector._dims[vector._ndim - 1] != width
    ):
        return False
    source_size = rows if column else size
    vector_size = rows if vector_column else width
    dense = _is_contiguous(matrix) and _is_contiguous(vector) and _is_contiguous(result)
    if dense:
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
    result._require_writable()
    if not dense:
        _require_distinct_output_elements(result)
    source = <double*>matrix._storage.data + matrix._offset
    target = <double*>result._storage.data + result._offset
    row = <double*>vector._storage.data + vector._offset
    # Expand a bounded, invariant row on the stack to reuse the existing
    # contiguous extrema providers over hundreds of elements per call.
    if dense and not column and not vector_column and width <= 512:
        # The existing x86 and MSVC ARM64 vector providers are faster on
        # packed repeated rows, including irregular input values.
        if (
            not (NVARRAY_X64_SSE2 or NVARRAY_MSVC_ARM64)
            and size >= 512
            and not _contains_nan(source, size)
            and not _contains_nan(row, width)
        ):
            if reverse:
                nvarray_strided_broadcast_extreme(
                    row,
                    source,
                    target,
                    rows,
                    width,
                    0,
                    1,
                    width,
                    1,
                    width,
                    1,
                    op,
                    True,
                )
            else:
                nvarray_strided_broadcast_extreme(
                    source,
                    row,
                    target,
                    rows,
                    width,
                    width,
                    1,
                    0,
                    1,
                    width,
                    1,
                    op,
                    True,
                )
            return True
        block = width * min(128, 512 // width)
        for i in range(0, block, width):
            memcpy(bounds + i, row, width * sizeof(double))
        for i in range(0, size, block):
            count = min(block, size - i)
            if reverse:
                _float_extreme_row(bounds, source + i, target + i, count, 1, 1, op)
            else:
                _float_extreme_row(source + i, bounds, target + i, count, 1, 1, op)
    elif dense and not column and not vector_column:
        for i in range(0, size, width):
            if reverse:
                _float_extreme_row(row, source + i, target + i, width, 1, 1, op)
            else:
                _float_extreme_row(source + i, row, target + i, width, 1, 1, op)
    elif (
        dense
        and vector_column
        and size >= 65536
        and (
            (NVARRAY_AARCH64_GLIBC_239 and width >= 16)
            or ((NVARRAY_X64_SSE2 or NVARRAY_MSVC_ARM64) and width >= 31)
        )
    ):
        # Keep the inspected data cache-resident while selecting extrema.
        # The stepped and short-row providers benefit from larger spans.
        block_rows = max(1, 4096 // width)
        signaling = 0
        for i in range(0, rows, block_rows):
            block_count = min(block_rows, rows - i)
            nan_free = not _contains_nan(
                source + i * width, block_count * width
            ) and not _contains_nan(row + i, block_count)
            if reverse:
                signaling |= nvarray_strided_broadcast_extreme(
                    row + i,
                    source + i * width,
                    target + i * width,
                    block_count,
                    width,
                    1,
                    0,
                    width,
                    1,
                    width,
                    1,
                    op,
                    nan_free,
                )
            else:
                signaling |= nvarray_strided_broadcast_extreme(
                    source + i * width,
                    row + i,
                    target + i * width,
                    block_count,
                    width,
                    width,
                    1,
                    1,
                    0,
                    width,
                    1,
                    op,
                    nan_free,
                )
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
    else:
        source_row = (1 if column else width) if dense else matrix._steps[0]
        source_column = 0 if column else matrix._steps[matrix._ndim - 1]
        value_row = (1 if dense else vector._steps[0]) if vector_column else 0
        value_column = 0 if vector_column else vector._steps[vector._ndim - 1]
        target_row = width if dense else result._steps[0]
        target_column = result._steps[result._ndim - 1]
        if _is_contiguous(matrix) or _is_reversed_contiguous_unary(matrix):
            source_start = (
                source if _is_contiguous(matrix) else source - (source_size - 1)
            )
            nan_free = not _contains_nan(
                source_start, source_size
            ) and not _contains_nan_strided(
                row, vector_size, value_row if vector_column else value_column
            )
        if reverse:
            signaling = nvarray_strided_broadcast_extreme(
                row,
                source,
                target,
                rows,
                width,
                value_row,
                value_column,
                source_row,
                source_column,
                target_row,
                target_column,
                op,
                nan_free,
            )
        else:
            signaling = nvarray_strided_broadcast_extreme(
                source,
                row,
                target,
                rows,
                width,
                source_row,
                source_column,
                value_row,
                value_column,
                target_row,
                target_column,
                op,
                nan_free,
            )
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef bint _broadcast_math_native(
    nvarray a, nvarray b, nvarray result, Py_ssize_t size, int op
) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef double *ap
    cdef double *bp
    cdef double *out
    cdef double x, y
    cdef unsigned char *logical_out
    cdef uint64_t abits, bbits, rbits, signaling = 0
    if op not in (0, 1, 4):
        return False
    if _packed_repeated_float_extreme(a, b, result, size, op):
        return True
    if (
        op == 4
        and a._storage.kind == b._storage.kind == FLOAT
        and _packed_repeated_float_broadcast(a, b, result, size, 20)
    ):
        return True
    if a._storage.kind != b._storage.kind:
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT:
            _broadcast_mixed_math(a, b, result, size, 2 if op == 4 else op)
            return True
        _broadcast_mixed_float_math(a, b, result, size, op)
        return True
    if (
        a._storage.kind == FLOAT
        and op < 2
        and (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t))
    ):
        return False
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        logical_out = <unsigned char*>result._storage.data + row * it.inner
        if a._storage.kind == FLOAT:
            ap = <double*>a._storage.data + it.ai
            bp = <double*>b._storage.data + it.bi
            out = (<double*>result._storage.data + row * it.inner) if op != 4 else NULL
            if op == 4:
                for i in range(it.inner):
                    x, y = ap[i * it.step_a], bp[i * it.step_b]
                    logical_out[i] = x != 0 and y != 0
            else:
                for i in range(it.inner):
                    memcpy(&abits, ap + i * it.step_a, sizeof(abits))
                    memcpy(&bbits, bp + i * it.step_b, sizeof(bbits))
                    rbits = _quiet_extreme_bits(abits, bbits, op, &signaling)
                    memcpy(out + i, &rbits, sizeof(rbits))
        elif a._storage.kind == INT:
            _broadcast_integer_math_row(
                <int64_t*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                (<int64_t*>result._storage.data + row * it.inner) if op != 4 else NULL,
                logical_out,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        else:
            _broadcast_integer_math_row(
                <unsigned char*
                >a._storage.data + it.ai,
                <unsigned char*
                >b._storage.data + it.bi,
                <unsigned char*
                >result._storage.data + row * it.inner,
                logical_out,
                it.inner,
                it.step_a,
                it.step_b,
                op,
            )
        _broadcast_rows_next(&it)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef void _contiguous_logical_and(nvarray a, nvarray b, nvarray result) except *:
    cdef Py_ssize_t size = a._dims[0] if a._ndim == 1 else _array_size(a)
    if size:
        if a._storage.kind == FLOAT:
            _logical_and_float(
                <double*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data,
                size,
            )
        elif a._storage.kind == INT:
            _logical_and_integer(
                <int64_t*
                >a._storage.data + a._offset,
                <int64_t*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data,
                size,
            )
        else:
            _logical_and_integer(
                <unsigned char*
                >a._storage.data + a._offset,
                <unsigned char*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data,
                size,
            )


cdef void _contiguous_float_hypot(
    const double *left,
    const double *right,
    double *target,
    Py_ssize_t size,
    bint scalar_right,
) noexcept:
    cdef Py_ssize_t i, start = 0, stop = size, period = 0
    cdef double scalar
    if (
        NVARRAY_ARM64_KERNELS
        and not NVARRAY_MSVC_ARM64
        and not scalar_right
        and size >= 512
    ):
        period = nvarray_periodic_bounded_pair(left, right, size)
        if period:
            stop = period
    if (
        NVARRAY_MSVC_ARM64
        or NVARRAY_MSVC_X64
        or NVARRAY_DARWIN_ARM64
        or NVARRAY_X64_LIBMVEC
        or NVARRAY_AARCH64_GLIBC_239
    ):
        start = nvarray_native_hypot(left, right, target, stop, scalar_right)
    if scalar_right:
        scalar = right[0]
        for i in range(start, size):
            target[i] = c_hypot(left[i], scalar)
    else:
        for i in range(start, stop):
            target[i] = c_hypot(left[i], right[i])
        if period:
            nvarray_repeat_double_period(target, size, period)


cdef inline int _int_extreme_compact_direction(nvarray a) noexcept:
    if a._ndim == 1:
        if a._steps[0] == 1 or a._steps[0] == -1:
            return <int>a._steps[0]
        return 0
    if _is_contiguous(a):
        return 1
    if _is_reversed_contiguous_unary(a):
        return -1
    return 0


cdef inline void _compact_int_extreme_pair(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int left_direction,
    int right_direction,
    int output_direction,
    int op,
) noexcept:
    cdef const int64_t *left
    cdef const int64_t *right
    cdef int64_t *target
    if not size:
        return
    left = <int64_t*>a._storage.data + a._offset
    right = <int64_t*>b._storage.data + b._offset
    target = <int64_t*>output._storage.data + output._offset
    if left_direction == -1:
        left -= size - 1
    if right_direction == -1:
        right -= size - 1
    if output_direction == -1:
        target -= size - 1
    if left_direction != right_direction:
        if left_direction == output_direction:
            nvarray_opposite_int_extreme(left, right, target, size, op)
        else:
            nvarray_opposite_int_extreme(right, left, target, size, op)
    elif left_direction != output_direction:
        nvarray_disjoint_int_extreme_reversed(left, right, target, size, op)
    elif target == left or target == right:
        nvarray_contiguous_int_extreme(left, right, target, size, op)
    else:
        nvarray_disjoint_int_extreme(left, right, target, size, op)


cdef object _math_binary(object left, object right, int op):
    cdef nvarray a, b, scalar_array = None
    cdef tuple shape
    cdef int kind, left_direction, right_direction
    cdef nvarray result
    cdef Py_ssize_t i, ai, bi, size, scalar_step, inner_pos = 0
    cdef Py_ssize_t axis, inner, row, rows, offset, astep, bstep
    cdef _BroadcastRows broadcast_rows
    cdef double x, y, z, scalar_float = 0.0
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef int64_t ix, iy, iz, scalar_int = 0
    cdef object scalar_value = None
    cdef bint scalar_reverse = False, scalar_contiguous
    cdef volatile double unit = 1.0
    if op < 2 and type(left) is nvarray and type(right) is nvarray:
        a, b = left, right
        if a._storage.kind == b._storage.kind == INT and a._shape == b._shape:
            if a._ndim == 1 and a._steps[0] == b._steps[0] == 1:
                size = a._dims[0]
                result = _new_vector(a._shape, size, INT, False)
                if (
                    NVARRAY_X64_SSE2
                    and size >= 64
                    and nvarray_disjoint_int_extreme_x64(
                        <int64_t*
                        >a._storage.data + a._offset,
                        <int64_t*
                        >b._storage.data + b._offset,
                        <int64_t*
                        >result._storage.data,
                        size,
                        op,
                    )
                ):
                    return result
                nvarray_disjoint_int_extreme(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    op,
                )
                return result
            left_direction = _int_extreme_compact_direction(a)
            right_direction = _int_extreme_compact_direction(b)
            if left_direction and right_direction:
                size = a._dims[0] if a._ndim == 1 else _array_size(a)
                result = _new_array(a._shape, INT, False)
                _compact_int_extreme_pair(
                    a, b, result, size, left_direction, right_direction, 1, op
                )
                return result
    if (
        op < 2
        and left is not right
        and type(left) is nvarray
        and type(right) is nvarray
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a, b = left, right
        if (
            a._ndim == 1
            and b._ndim == 1
            and a._dims[0] == b._dims[0]
            and a._steps[0] == 1
            and b._steps[0] == 1
            and a._storage.kind == b._storage.kind == FLOAT
        ):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _float_extreme_row(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >b._storage.data + b._offset,
                    <double*
                    >result._storage.data,
                    size,
                    1,
                    1,
                    op,
                )
            return result
    if op == 4 and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (
            a._storage.kind == b._storage.kind
            and a._shape == b._shape
            and (
                a._storage.kind != FLOAT
                or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
            )
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            result = _new_array(a._shape, BOOL, False)
            _contiguous_logical_and(a, b, result)
            return result
    if (
        op == 3
        and NVARRAY_AARCH64_GLIBC_239
        and left is right
        and type(left) is nvarray
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a = left
        if (
            a._ndim == 1
            and a._dims[0] >= 16
            and a._steps[0] == 1
            and a._storage.kind == FLOAT
            and nvarray_positive_normal(
                <double*>a._storage.data + a._offset, a._dims[0]
            )
        ):
            result = _new_array(a._shape, FLOAT, False)
            target = <double*>result._storage.data
            x = atan2(unit, unit)
            for i in range(a._dims[0]):
                target[i] = x
            return result
    if (
        op < 2
        and left is right
        and type(left) is nvarray
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a = left
        size = _array_size(a)
        if a._storage.kind == FLOAT and size >= 4 and _is_contiguous(a):
            result = _new_array(a._shape, FLOAT, False)
            if nvarray_copy_self_extreme(
                <double*>a._storage.data + a._offset, <double*>result._storage.data,
                size,
            ):
                if feraiseexcept(FE_INVALID) != 0:
                    raise RuntimeError(
                        "could not raise floating-point invalid exception"
                    )
            return result
    if op < 2:
        if isinstance(left, nvarray) and type(right) in (float, int, bool):
            scalar_array, scalar_value = left, right
        elif isinstance(right, nvarray) and type(left) in (float, int, bool):
            scalar_array, scalar_value, scalar_reverse = right, left, True
        if scalar_array is not None and (
            (scalar_array._storage.kind != FLOAT and type(scalar_value) is not float)
            or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
        ):
            size = _array_size(scalar_array)
            scalar_contiguous = _is_contiguous(scalar_array)
            if type(scalar_value) is float:
                scalar_float = PyFloat_AS_DOUBLE(scalar_value)
            elif type(scalar_value) is int:
                scalar_int = PyLong_AsLongLong(scalar_value)
                if scalar_array._storage.kind == FLOAT and (
                    size or scalar_contiguous or scalar_array._ndim == 1
                ):
                    scalar_float = <double>scalar_int
            else:
                scalar_int = scalar_value is True
                if scalar_array._storage.kind == FLOAT:
                    scalar_float = <double>scalar_int
            if scalar_array._storage.kind == FLOAT or type(scalar_value) is float:
                kind = FLOAT
            elif scalar_array._storage.kind == BOOL and type(scalar_value) is bool:
                kind = BOOL
            else:
                kind = INT
            result = _new_array(scalar_array._shape, kind, False)
            if size:
                if scalar_contiguous or scalar_array._ndim == 1:
                    scalar_step = 1 if scalar_contiguous else scalar_array._steps[0]
                    _scalar_extreme_row(
                        scalar_array,
                        result,
                        scalar_array._offset,
                        0,
                        size,
                        scalar_step,
                        scalar_float,
                        scalar_int,
                        scalar_reverse,
                        op,
                    )
                else:
                    axis = scalar_array._ndim - 1
                    while axis > 0 and scalar_array._dims[axis] == 1:
                        axis -= 1
                    inner = scalar_array._dims[axis]
                    rows = size // inner
                    scalar_step = scalar_array._steps[axis]
                    for row in range(rows):
                        offset = scalar_array._linear_offset(row * inner)
                        _scalar_extreme_row(
                            scalar_array,
                            result,
                            offset,
                            row * inner,
                            inner,
                            scalar_step,
                            scalar_float,
                            scalar_int,
                            scalar_reverse,
                            op,
                        )
            return result
    if op < 4 and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (
            a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
            and (
                op >= 2
                or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
            )
        ):
            result = _new_array(a._shape, FLOAT, False)
            if op < 2:
                size = a._dims[0] if a._ndim == 1 else _array_size(a)
                if (
                    a is b
                    and size
                    and not _contains_nan(<double*>a._storage.data + a._offset, size)
                ):
                    memcpy(
                        result._storage.data, <double*>a._storage.data + a._offset,
                        size * sizeof(double),
                    )
                elif size:
                    _float_extreme_row(
                        <double*
                        >a._storage.data + a._offset,
                        <double*
                        >b._storage.data + b._offset,
                        <double*
                        >result._storage.data,
                        size,
                        1,
                        1,
                        op,
                    )
            else:
                size = a._dims[0] if a._ndim == 1 else _array_size(a)
                if size:
                    ap = <double*>a._storage.data + a._offset
                    bp = <double*>b._storage.data + b._offset
                    target = <double*>result._storage.data
                    if op == 2:
                        _contiguous_float_hypot(ap, bp, target, size, False)
                    else:
                        if not nvarray_vector_trig(ap, bp, target, size, 5):
                            for i in range(size):
                                target[i] = atan2(ap[i], bp[i])
            return result
        if (
            op in (2, 3)
            and a._storage.kind == b._storage.kind == FLOAT
            and a._ndim == b._ndim == 1
            and a._shape == b._shape
        ):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT, False)
            if size:
                ap = <double*>a._storage.data + a._offset
                bp = <double*>b._storage.data + b._offset
                target = <double*>result._storage.data
                astep, bstep = a._steps[0], b._steps[0]
                if op == 2:
                    for i in range(size):
                        target[i] = c_hypot(ap[i * astep], bp[i * bstep])
                else:
                    for i in range(size):
                        target[i] = atan2(ap[i * astep], bp[i * bstep])
            return result
    a = _as_array(left)
    b = _as_array(right)
    shape = (
        a._shape
        if op == 4 and a._shape == b._shape
        else _broadcast_shape(a._shape, b._shape)
    )
    if op == 4:
        kind = BOOL
    elif op in (2, 3) or a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        kind = FLOAT
    elif a._storage.kind == BOOL and b._storage.kind == BOOL:
        kind = BOOL
    else:
        kind = INT
    result = _new_array(shape, kind, False)
    if op in (2, 3):
        _broadcast_binary_math_native(a, b, result, _shape_size(shape), op)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if (
        op == 4
        and a._storage.kind == b._storage.kind
        and a._shape == b._shape
        and (
            a._storage.kind != FLOAT
            or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
        )
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        _contiguous_logical_and(a, b, result)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if op < 2 and (
        _contiguous_float_extreme(a, b, result, op)
        or _contiguous_int_extreme(a, b, result, op)
    ):
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if _broadcast_math_native(a, b, result, _shape_size(shape), op):
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    size = _shape_size(shape)
    _broadcast_rows_init(&broadcast_rows, a, b, result, size)
    for i in range(size):
        ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
        bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
        inner_pos += 1
        if inner_pos == broadcast_rows.inner:
            inner_pos = 0
            _broadcast_rows_next(&broadcast_rows)
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT and op in (0, 1, 4):
            ix, iy = _read_int(a._storage, ai), _read_int(b._storage, bi)
            if op == 0:
                iz = ix if ix > iy else iy
            elif op == 1:
                iz = ix if ix < iy else iy
            else:
                iz = ix != 0 and iy != 0
            _write_int(result._storage, i, iz)
        else:
            x, y = _read_double(a._storage, ai), _read_double(b._storage, bi)
            if op == 0:
                z = x if c_isnan(x) or x > y else y
            elif op == 1:
                z = x if c_isnan(x) or x < y else y
            elif op == 2:
                z = c_hypot(x, y)
            elif op == 3:
                z = atan2(x, y)
            else:
                z = x != 0 and y != 0
            if kind == BOOL:
                _write_int(result._storage, i, <int64_t>z)
            else:
                _write_double(result._storage, i, z)
    return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))


cdef inline nvarray _direct_float_vector_extreme(object left, object right, int op):
    cdef nvarray a, b, result
    cdef Py_ssize_t size
    if left is right or type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = left, right
    if (
        a._ndim != 1
        or b._ndim != 1
        or a._dims[0] < 128
        or a._dims[0] != b._dims[0]
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._steps[0] != 1
        or b._steps[0] != 1
    ):
        return None
    size = a._dims[0]
    result = _new_vector(a._shape, size, FLOAT, False)
    _float_extreme_row(
        <double*
        >a._storage.data + a._offset,
        <double*
        >b._storage.data + b._offset,
        <double*
        >result._storage.data,
        size,
        1,
        1,
        op,
    )
    return result


def maximum(left, right, out=None, *, casting="same_kind"):
    """Return elementwise maxima, propagating NaNs.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if (
        NVARRAY_ARM64_KERNELS
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct_vector = _direct_float_vector_extreme(left, right, 0)
        if direct_vector is not None:
            return direct_vector
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    strided = _try_strided_pair_extreme(left, right, out, 0)
    if strided is not None:
        return strided
    if out is not None:
        direct_output = _direct_binary_math_output(left, right, out, 0)
        if direct_output is not None:
            return direct_output
        return _store_result(maximum(left, right), out, casting)

    return _math_binary(left, right, 0)


def minimum(left, right, out=None, *, casting="same_kind"):
    """Return elementwise minima, propagating NaNs.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if (
        NVARRAY_ARM64_KERNELS
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct_vector = _direct_float_vector_extreme(left, right, 1)
        if direct_vector is not None:
            return direct_vector
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    strided = _try_strided_pair_extreme(left, right, out, 1)
    if strided is not None:
        return strided
    if out is not None:
        direct_output = _direct_binary_math_output(left, right, out, 1)
        if direct_output is not None:
            return direct_output
        return _store_result(minimum(left, right), out, casting)

    return _math_binary(left, right, 1)


cdef Py_ssize_t _vector_atan2_scalar_blocks(
    double *source, double scalar, double *target, Py_ssize_t size, bint reverse
) noexcept:
    cdef double constants[64]
    cdef Py_ssize_t i, count
    for i in range(64):
        constants[i] = scalar
    for i in range(0, size, 64):
        count = size - i if size - i < 64 else 64
        if reverse:
            if not nvarray_vector_trig(constants, source + i, target + i, count, 5):
                return i
        elif not nvarray_vector_trig(source + i, constants, target + i, count, 5):
            return i
    return size


cdef object _direct_int_extreme_output(nvarray a, nvarray b, object out, int op):
    cdef nvarray output
    cdef int left_direction, right_direction, output_direction
    cdef Py_ssize_t size
    out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    output = <nvarray>out
    if output._storage.kind != INT or a._shape != b._shape or a._shape != output._shape:
        return None
    left_direction = _int_extreme_compact_direction(a)
    right_direction = _int_extreme_compact_direction(b)
    output_direction = _int_extreme_compact_direction(output)
    if not left_direction or not right_direction or not output_direction:
        return None
    size = _array_size(a)
    if not _strided_output_safe(a, output, size) or not _strided_output_safe(
        b, output, size
    ):
        return None
    output._require_writable()
    _compact_int_extreme_pair(
        a, b, output, size, left_direction, right_direction, output_direction, op
    )
    return output


cdef object _direct_binary_math_output(object left, object right, object out, int op):
    cdef nvarray a, b = None, output
    cdef bint reverse = False
    cdef object scalar = None
    cdef double scalar_value
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef fexcept_t saved
    cdef Py_ssize_t i, length
    if type(left) is nvarray:
        a = left
        if type(right) is nvarray:
            b = right
        elif type(right) in (float, int, bool):
            scalar = right
        else:
            return None
    elif type(right) is nvarray and type(left) in (float, int, bool):
        a, scalar, reverse = right, left, True
    else:
        return None
    if a._storage.kind != FLOAT:
        if (
            op < 2
            and a._storage.kind == INT
            and b is not None
            and b._storage.kind == INT
        ):
            return _direct_int_extreme_output(a, b, out, op)
        return None
    if op < 2 and b is not None and b._shape != a._shape:
        out = _normalize_out(out)
        if type(out) is nvarray:
            output = out
            if _packed_repeated_float_extreme(a, b, output, _array_size(output), op):
                return output
        return None
    output = _direct_unary_destination(a, out, FLOAT)
    if output is None:
        return None
    length = _array_size(a)
    ap = <double*>a._storage.data + a._offset
    target = <double*>output._storage.data + output._offset
    if b is not None:
        if (
            b._storage.kind != FLOAT
            or b._shape != a._shape
            or not _is_contiguous(b)
            or not _strided_output_safe(b, output, length)
        ):
            return None
        bp = <double*>b._storage.data + b._offset
        if op < 2:
            if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
                return None
            _float_extreme_row(ap, bp, target, length, 1, 1, op)
        elif op == 14:
            _begin_float_errors(&saved)
            _contiguous_floor_divide_float(ap, bp, target, length, 1, 1)
            _finish_float_errors(&saved, 14, False, False)
        elif op == 2:
            _contiguous_float_hypot(ap, bp, target, length, False)
        elif not nvarray_vector_trig(ap, bp, target, length, 5):
            for i in range(length):
                target[i] = atan2(ap[i], bp[i])
    else:
        scalar_value = scalar
        if op < 2:
            _scalar_extreme_row(
                a,
                output,
                a._offset,
                output._offset,
                length,
                1,
                scalar_value,
                0,
                reverse,
                op,
            )
        elif op == 14:
            _begin_float_errors(&saved)
            if reverse:
                _contiguous_floor_divide_float(&scalar_value, ap, target, length, 0, 1)
            else:
                _contiguous_floor_divide_float(ap, &scalar_value, target, length, 1, 0)
            _finish_float_errors(&saved, 14, False, False)
        elif op == 2:
            _contiguous_float_hypot(ap, &scalar_value, target, length, True)
        else:
            i = 0
            if (NVARRAY_MSVC_ARM64 or NVARRAY_MSVC_X64) and length >= 16:
                if nvarray_vector_atan2_scalar(
                    ap, scalar_value, target, length, reverse
                ):
                    i = length
            elif NVARRAY_AARCH64_GLIBC_239 and length >= 64:
                i = _vector_atan2_scalar_blocks(
                    ap, scalar_value, target, length, reverse
                )
            if reverse:
                for i in range(i, length):
                    target[i] = atan2(scalar_value, ap[i])
            else:
                for i in range(i, length):
                    target[i] = atan2(ap[i], scalar_value)
    return output


def hypot(left, right, out=None, *, casting="same_kind"):
    """Return the elementwise Euclidean hypotenuse.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_binary_math_output(left, right, out, 2)
        if direct_output is not None:
            return direct_output
        return _store_result(hypot(left, right), out, casting)

    return _math_binary(left, right, 2)


def arctan2(left, right, out=None, *, casting="same_kind"):
    """Compute quadrant-aware inverse tangents.

    Return the quadrant-aware inverse tangent; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_binary_math_output(left, right, out, 3)
        if direct_output is not None:
            return direct_output
        return _store_result(_math_binary(left, right, 3), out, casting)

    return _math_binary(left, right, 3)


cdef inline double _binary_special_float(double x, double y, int op) noexcept:
    cdef uint64_t xbits, ybits
    cdef double zero
    if op == 2:
        return c_copysign(x, y)
    if c_isnan(x):
        return y
    if c_isnan(y):
        return x
    if x == 0 and y == 0:
        if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
            memcpy(&xbits, &x, sizeof(xbits))
            memcpy(&ybits, &y, sizeof(ybits))
            xbits = (xbits & ybits if op == 0 else xbits | ybits) & (<uint64_t>1 << 63)
            memcpy(&zero, &xbits, sizeof(zero))
            return zero
        if op == 0:
            return -0.0 if c_copysign(1.0, x) < 0 and c_copysign(1.0, y) < 0 else 0.0
        return -0.0 if c_copysign(1.0, x) < 0 or c_copysign(1.0, y) < 0 else 0.0
    if x > y if op == 0 else x < y:
        return x
    return y


cdef nvarray _try_strided_pair_extreme(object left, object right, object out, int op):
    cdef nvarray a, b, output = None, result
    cdef Py_ssize_t size, astep, bstep, start, i
    cdef int adjacent = 0
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef uint64_t signaling, abits, bbits
    cdef double x, y
    if (
        type(left) is not nvarray
        or type(right) is not nvarray
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
    ):
        return None
    a, b = left, right
    if (
        a._ndim != 1
        or b._ndim != 1
        or a._shape != b._shape
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._dims[0] < 64
    ):
        return None
    astep, bstep = a._steps[0], b._steps[0]
    if astep == bstep == 1:
        return None
    if op >= 2 and not NVARRAY_ARM64_KERNELS and not NVARRAY_MSVC_ARM64:
        return None
    size = a._dims[0]
    if out is not None:
        out = _normalize_out(out)
        if out is not None:
            if (
                type(out) is not nvarray
                or (<nvarray>out)._shape != a._shape
                or (<nvarray>out)._storage.kind != FLOAT
            ):
                return None
            output = _require_output(out, False)
    # Replay and the portable restrict-qualified writer require disjoint
    # storage. A shifted or exact alias uses the same independent result.
    if (
        output is not None
        and _is_contiguous(output)
        and not _strided_storage_overlaps_output(a, output, size)
        and not _strided_storage_overlaps_output(b, output, size)
    ):
        result = output
    else:
        result = _new_vector(a._shape, size, FLOAT, False)
    ap = <double*>a._storage.data + a._offset
    bp = <double*>b._storage.data + b._offset
    target = <double*>result._storage.data + result._offset
    if a._storage == b._storage and astep == bstep:
        if b._offset == a._offset + 1:
            adjacent = 1
        elif a._offset == b._offset + 1:
            adjacent = -1
    start = nvarray_strided_extreme_prefix(
        ap, bp, target, size, astep, bstep, adjacent, op
    )
    if start < size:
        if op < 2:
            signaling = nvarray_strided_pair_extreme(
                ap + start * astep,
                bp + start * bstep,
                target + start,
                size - start,
                astep,
                bstep,
                op,
            )
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
        else:
            for i in range(start, size):
                # Classify NaNs before a floating comparison. With constant
                # operation codes GCC can otherwise select a signaling
                # comparison for the quiet-NaN test in the scalar tail.
                memcpy(&abits, ap + i * astep, sizeof(abits))
                memcpy(&bbits, bp + i * bstep, sizeof(bbits))
                if (
                    (abits & <uint64_t>0x7FFFFFFFFFFFFFFF)
                    >
                    <uint64_t
                    >0x7FF0000000000000
                ):
                    if not abits & <uint64_t>0x0008000000000000:
                        feraiseexcept(FE_INVALID)
                    memcpy(target + i, &bbits, sizeof(bbits))
                elif (
                    (bbits & <uint64_t>0x7FFFFFFFFFFFFFFF)
                    >
                    <uint64_t
                    >0x7FF0000000000000
                ):
                    if not bbits & <uint64_t>0x0008000000000000:
                        feraiseexcept(FE_INVALID)
                    memcpy(target + i, &abits, sizeof(abits))
                else:
                    memcpy(&x, &abits, sizeof(x))
                    memcpy(&y, &bbits, sizeof(y))
                    target[i] = _binary_special_float(x, y, op - 2)
    return _copy_output(result, output) if output is not None else result


cdef object _float_scalar_special_output(object left, object right, object out, int op):
    cdef nvarray a, output
    cdef double scalar
    cdef double *source
    cdef double *target
    cdef Py_ssize_t i, size, start = 0
    cdef bint reverse
    if type(left) is nvarray and type(right) is float:
        a, scalar, reverse = left, PyFloat_AS_DOUBLE(right), False
    elif type(right) is nvarray and type(left) is float:
        a, scalar, reverse = right, PyFloat_AS_DOUBLE(left), True
    else:
        return _ARG_MISSING
    if a._storage.kind != FLOAT or not _is_contiguous(a):
        return _ARG_MISSING
    if out is None:
        size = _array_size(a)
        output = _new_array(a._shape, FLOAT, False)
    else:
        out = _normalize_out(out)
        if out is None:
            return _ARG_MISSING
        output = _require_output(out, False)
        if (
            output._storage.kind != FLOAT
            or output._shape != a._shape
            or not _is_contiguous(output)
        ):
            return _ARG_MISSING
        size = _array_size(a)
        if not _strided_output_safe(a, output, size):
            return _ARG_MISSING
    if not size:
        return output
    source = <double*>a._storage.data + a._offset
    target = <double*>output._storage.data + output._offset
    if op == 2:
        if reverse:
            start = nvarray_copysign_prefix(&scalar, source, target, size, 0, 1)
            for i in range(start, size):
                target[i] = c_copysign(scalar, source[i])
        else:
            start = nvarray_copysign_prefix(source, &scalar, target, size, 1, 0)
            for i in range(start, size):
                target[i] = c_copysign(source[i], scalar)
        return output
    if size >= 32:
        start = nvarray_special_scalar_prefix(source, scalar, target, size, op)
    if op == 0:
        if reverse:
            for i in range(start, size):
                target[i] = _binary_special_float(scalar, source[i], 0)
        else:
            for i in range(start, size):
                target[i] = _binary_special_float(source[i], scalar, 0)
    else:
        if reverse:
            for i in range(start, size):
                target[i] = _binary_special_float(scalar, source[i], 1)
        else:
            for i in range(start, size):
                target[i] = _binary_special_float(source[i], scalar, 1)
    return output


cdef inline void _fextreme_contiguous(
    double *lhs,
    double *rhs,
    double *out,
    Py_ssize_t length,
    int op,
) noexcept:
    cdef Py_ssize_t i, start = 0, processed
    if op in (0, 1):
        if NVARRAY_COMMON_KERNELS and length >= 128 and out != lhs and out != rhs:
            start = nvarray_common_fextreme(lhs, rhs, out, length, op == 0)
        if start < length:
            start += nvarray_fextreme_pair_common_prefix(
                lhs + start,
                rhs + start,
                out + start,
                length - start,
                op,
            )
        while length - start >= 8:
            processed = nvarray_fextreme_pair_neon(
                lhs + start,
                rhs + start,
                out + start,
                length - start,
                op,
                out != lhs and out != rhs,
            )
            if processed < 0:
                break
            start += processed
            if length - start < 8:
                break
            for i in range(start, start + 8):
                out[i] = _binary_special_float(lhs[i], rhs[i], op)
            start += 8
    if op == 0:
        for i in range(start, length):
            out[i] = _binary_special_float(lhs[i], rhs[i], 0)
    else:
        for i in range(start, length):
            out[i] = _binary_special_float(lhs[i], rhs[i], 1)


cdef object _binary_special(
    object left, object right, int op, object out=None, object casting="same_kind"
):
    cdef nvarray a = _as_array(left), b = _as_array(right), result, output = None
    cdef tuple dimensions = (
        a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
    )
    cdef int kind
    cdef Py_ssize_t i, length, ai, bi, start = 0, row
    cdef double x, y, z
    cdef double *a_data
    cdef double *b_data
    cdef double *out_data
    cdef int64_t ix, iy
    cdef int64_t *a_int
    cdef int64_t *b_int
    cdef int64_t *out_int
    cdef unsigned char *a_bool
    cdef unsigned char *b_bool
    cdef unsigned char *out_bool
    cdef _BroadcastRows rows
    if op == 2 or a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        kind = FLOAT
    elif a._storage.kind == BOOL and b._storage.kind == BOOL:
        kind = BOOL
    else:
        kind = INT
    length = _shape_size(dimensions)
    if out is not None:
        out = _normalize_out(out)
        if out is not None:
            if _output_fallback(out, dimensions, kind, casting) or not _is_contiguous(
                out
            ):
                return _store_result(_binary_special(left, right, op), out, casting)
            output = out
    if (
        output is not None
        and _strided_output_safe(a, output, length)
        and _strided_output_safe(b, output, length)
    ):
        result = output
    else:
        result = _new_array(dimensions, kind, False)
    if (
        a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
        and a._shape == b._shape
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        a_data = <double*>a._storage.data + a._offset
        b_data = <double*>b._storage.data + b._offset
        out_data = <double*>result._storage.data + result._offset
        if (
            a is b
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and (op == 2 or not _contains_nan(a_data, length))
        ):
            if length and out_data != a_data:
                memcpy(out_data, a_data, length * sizeof(double))
            return (
                _copy_output(result, output)
                if output is not None
                else _scalar_result(
                    result, _is_scalar_input(left) and _is_scalar_input(right)
                )
            )
        if op == 2:
            start = nvarray_copysign_prefix(a_data, b_data, out_data, length, 1, 1)
            for i in range(start, length):
                out_data[i] = c_copysign(a_data[i], b_data[i])
            return (
                _copy_output(result, output)
                if output is not None
                else _scalar_result(
                    result, _is_scalar_input(left) and _is_scalar_input(right)
                )
            )
        _fextreme_contiguous(a_data, b_data, out_data, length, op)
        return (
            _copy_output(result, output)
            if output is not None
            else _scalar_result(
                result, _is_scalar_input(left) and _is_scalar_input(right)
            )
        )
    if kind == FLOAT and a._storage.kind == b._storage.kind == FLOAT:
        out_data = <double*>result._storage.data + result._offset
        if _array_size(b) == 1 and a._shape == dimensions and _is_contiguous(a):
            a_data = <double*>a._storage.data + a._offset
            y = _read_double(b._storage, b._offset)
            start = (
                nvarray_special_scalar_prefix(a_data, y, out_data, length, op)
                if op != 2 and length >= 32
                else 0
            )
            if op == 2:
                start = nvarray_copysign_prefix(a_data, &y, out_data, length, 1, 0)
                for i in range(start, length):
                    out_data[i] = c_copysign(a_data[i], y)
            elif op == 0:
                for i in range(start, length):
                    out_data[i] = _binary_special_float(a_data[i], y, 0)
            else:
                for i in range(start, length):
                    out_data[i] = _binary_special_float(a_data[i], y, 1)
            return (
                _copy_output(result, output)
                if output is not None
                else _scalar_result(
                    result, _is_scalar_input(left) and _is_scalar_input(right)
                )
            )
        if _array_size(a) == 1 and b._shape == dimensions and _is_contiguous(b):
            b_data = <double*>b._storage.data + b._offset
            x = _read_double(a._storage, a._offset)
            start = (
                nvarray_special_scalar_prefix(b_data, x, out_data, length, op)
                if op != 2 and length >= 32
                else 0
            )
            if op == 2:
                start = nvarray_copysign_prefix(&x, b_data, out_data, length, 0, 1)
                for i in range(start, length):
                    out_data[i] = c_copysign(x, b_data[i])
            elif op == 0:
                for i in range(start, length):
                    out_data[i] = _binary_special_float(x, b_data[i], 0)
            else:
                for i in range(start, length):
                    out_data[i] = _binary_special_float(x, b_data[i], 1)
            return (
                _copy_output(result, output)
                if output is not None
                else _scalar_result(
                    result, _is_scalar_input(left) and _is_scalar_input(right)
                )
            )
    if op in (0, 1) and kind == INT and a._storage.kind != b._storage.kind:
        _broadcast_mixed_math(a, b, result, length, op)
        return (
            _copy_output(result, output)
            if output is not None
            else _scalar_result(
                result, _is_scalar_input(left) and _is_scalar_input(right)
            )
        )
    if op in (0, 1, 2):
        _broadcast_rows_init(&rows, a, b, result, length)
        if kind == FLOAT:
            out_data = <double*>result._storage.data + result._offset
            if a._storage.kind == FLOAT and b._storage.kind == FLOAT:
                for row in range(rows.rows):
                    a_data = <double*>a._storage.data + rows.ai
                    b_data = <double*>b._storage.data + rows.bi
                    for i in range(rows.inner):
                        out_data[row * rows.inner + i] = _binary_special_float(
                            a_data[i * rows.step_a], b_data[i * rows.step_b], op
                        )
                    _broadcast_rows_next(&rows)
            else:
                for row in range(rows.rows):
                    for i in range(rows.inner):
                        x = _read_double(a._storage, rows.ai + i * rows.step_a)
                        y = _read_double(b._storage, rows.bi + i * rows.step_b)
                        out_data[row * rows.inner + i] = _binary_special_float(x, y, op)
                    _broadcast_rows_next(&rows)
        elif kind == INT:
            out_int = <int64_t*>result._storage.data + result._offset
            for row in range(rows.rows):
                a_int = <int64_t*>a._storage.data + rows.ai
                b_int = <int64_t*>b._storage.data + rows.bi
                _broadcast_integer_math_row(
                    a_int,
                    b_int,
                    out_int + row * rows.inner,
                    NULL,
                    rows.inner,
                    rows.step_a,
                    rows.step_b,
                    op,
                )
                _broadcast_rows_next(&rows)
        else:
            out_bool = <unsigned char*>result._storage.data + result._offset
            for row in range(rows.rows):
                a_bool = <unsigned char*>a._storage.data + rows.ai
                b_bool = <unsigned char*>b._storage.data + rows.bi
                if op == 1 and rows.step_a == 1 and rows.step_b == 1:
                    _logical_and_integer(
                        a_bool, b_bool, out_bool + row * rows.inner, rows.inner
                    )
                else:
                    _broadcast_integer_math_row(
                        a_bool,
                        b_bool,
                        out_bool + row * rows.inner,
                        NULL,
                        rows.inner,
                        rows.step_a,
                        rows.step_b,
                        op,
                    )
                _broadcast_rows_next(&rows)
        return (
            _copy_output(result, output)
            if output is not None
            else _scalar_result(
                result, _is_scalar_input(left) and _is_scalar_input(right)
            )
        )
    for i in range(length):
        ai = _broadcast_offset(a, dimensions, i)
        bi = _broadcast_offset(b, dimensions, i)
        if kind != FLOAT:
            ix, iy = _read_int(a._storage, ai), _read_int(b._storage, bi)
            _write_int(
                result._storage, i, ix if (ix > iy if op == 0 else ix < iy) else iy
            )
        else:
            x, y = _read_double(a._storage, ai), _read_double(b._storage, bi)
            z = _binary_special_float(x, y, op)
            _write_double(result._storage, i, z)
    return (
        _copy_output(result, output)
        if output is not None
        else _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    )


cdef object _copy_identical_float_without_nan(object left, object right):
    cdef nvarray a, result
    cdef Py_ssize_t length
    if left is right and type(left) is nvarray:
        a = left
        if (
            a._storage.kind == FLOAT
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and _is_contiguous(a)
        ):
            length = a._dims[0] if a._ndim == 1 else _array_size(a)
            if length >= 32 and NVARRAY_HAVE_NEON_COPY_NAN:
                result = _new_array(a._shape, FLOAT, False)
                if not nvarray_copy_check_nan(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    length,
                ):
                    return result
            elif not _contains_nan(<double*>a._storage.data + a._offset, length):
                return _copy_array(a)
    return None


cdef inline nvarray _direct_rank_one_fextreme(object left, object right, int op):
    cdef nvarray a, b, result
    cdef Py_ssize_t size, i
    cdef double *a_data
    cdef double *b_data
    cdef double *output
    if left is right or type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    size = a._dims[0]
    if (
        a._ndim != 1
        or b._ndim != 1
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._steps[0] != 1
        or b._steps[0] != 1
        or not size
        or size != b._dims[0]
    ):
        return None
    if size >= 8 and (not 128 <= size <= 4096 or size % 2):
        return None
    result = _new_vector(a._shape, size, FLOAT, False)
    a_data = <double*>a._storage.data + a._offset
    b_data = <double*>b._storage.data + b._offset
    output = <double*>result._storage.data
    if size < 8:
        if op == 0:
            for i in range(size):
                output[i] = _binary_special_float(a_data[i], b_data[i], 0)
        else:
            for i in range(size):
                output[i] = _binary_special_float(a_data[i], b_data[i], 1)
        return result
    if NVARRAY_ARM64_KERNELS:
        _fextreme_contiguous(a_data, b_data, output, size, op)
    elif nvarray_fextreme_pair_neon(a_data, b_data, output, size, op, True) != size:
        return None
    return result


def fmax(left, right, out=None, *, casting="same_kind"):
    """Compute maxima while ignoring single NaNs.

    Return elementwise maxima, ignoring a NaN when the other input is not NaN.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    strided = _try_strided_pair_extreme(left, right, out, 2)
    if strided is not None:
        return strided
    if out is not None:
        fast_output = _float_scalar_special_output(left, right, out, 0)
        if fast_output is not _ARG_MISSING:
            return fast_output
        return _binary_special(left, right, 0, out, casting)

    cdef object result
    if NVARRAY_X64_SSE2 or NVARRAY_ARM64_KERNELS:
        result = _direct_rank_one_fextreme(left, right, 0)
        if result is not None:
            return result
    result = _copy_identical_float_without_nan(left, right)
    if result is not None:
        return result
    return _binary_special(left, right, 0)


def fmin(left, right, out=None, *, casting="same_kind"):
    """Compute minima while ignoring single NaNs.

    Return elementwise minima, ignoring a NaN when the other input is not NaN.

    If both inputs are NaNs, the second is returned. Signaling NaNs are also
    ignored when the other input is a number; NumPy may instead return a
    quieted NaN.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    strided = _try_strided_pair_extreme(left, right, out, 3)
    if strided is not None:
        return strided
    if out is not None:
        fast_output = _float_scalar_special_output(left, right, out, 1)
        if fast_output is not _ARG_MISSING:
            return fast_output
        return _binary_special(left, right, 1, out, casting)

    cdef object result
    if NVARRAY_X64_SSE2 or NVARRAY_ARM64_KERNELS:
        result = _direct_rank_one_fextreme(left, right, 1)
        if result is not None:
            return result
    result = _copy_identical_float_without_nan(left, right)
    if result is not None:
        return result
    return _binary_special(left, right, 1)


def copysign(left, right, out=None, *, casting="same_kind"):
    """Copy signs onto the corresponding magnitudes.

    Copy each sign from `right` to the corresponding magnitude in `left`.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None or type(left) is float or type(right) is float:
        fast_output = _float_scalar_special_output(left, right, out, 2)
        if fast_output is not _ARG_MISSING:
            return fast_output
        if out is not None:
            return _binary_special(left, right, 2, out, casting)

    cdef nvarray a, b, result
    cdef double *first
    cdef double *second
    cdef double *target
    cdef Py_ssize_t i, size
    if type(left) is nvarray and type(right) is nvarray:
        a, b = left, right
        if (
            a is b
            and a._storage.kind == FLOAT
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            return _copy_array(a)
        if (
            a._ndim == 1
            and b._ndim == 1
            and a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and a._dims[0] == b._dims[0]
            and a._dims[0] <= 3
        ):
            size = a._dims[0]
            result = _new_vector(a._shape, size, FLOAT, False)
            if size:
                first = <double*>a._storage.data + a._offset
                second = <double*>b._storage.data + b._offset
                target = <double*>result._storage.data
                for i in range(size):
                    target[i] = c_copysign(
                        first[i * a._steps[0]], second[i * b._steps[0]]
                    )
            return result
    return _binary_special(left, right, 2)


cdef inline bint _logical_value(nvarray value, Py_ssize_t offset) noexcept:
    cdef uint64_t bits
    if value._storage.kind == FLOAT:
        memcpy(&bits, <double*>value._storage.data + offset, sizeof(bits))
        return (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) != 0
    return _read_int(value._storage, offset) != 0


cdef inline bint _is_signaling_nan(nvarray value, Py_ssize_t offset) noexcept:
    cdef uint64_t bits, magnitude
    if value._storage.kind != FLOAT:
        return False
    memcpy(&bits, <double*>value._storage.data + offset, sizeof(bits))
    magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
    return (
        magnitude > <uint64_t>0x7FF0000000000000
        and (magnitude & <uint64_t>0x0008000000000000) == 0
    )


cdef void _broadcast_integer_logical_row(
    _bitwise_type *left,
    _bitwise_type *right,
    unsigned char *out,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t bstep,
    int op,
    Py_ssize_t out_step,
) noexcept:
    cdef Py_ssize_t i
    cdef bint x, y
    for i in range(size):
        x, y = left[i * astep] != 0, right[i * bstep] != 0
        if op == 0:
            out[i * out_step] = x and y
        elif op == 1:
            out[i * out_step] = x or y
        else:
            out[i * out_step] = x != y


cdef uint64_t _mixed_float_logical_row(
    double *floats,
    _bitwise_type *integers,
    unsigned char *out,
    Py_ssize_t size,
    Py_ssize_t fstep,
    Py_ssize_t istep,
    int op,
    Py_ssize_t out_step,
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    cdef bint x, y
    for i in range(size):
        memcpy(&bits, floats + i * fstep, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        x, y = magnitude != 0, integers[i * istep] != 0
        if op == 0:
            out[i * out_step] = x and y
        elif op == 1:
            out[i * out_step] = x or y
        else:
            out[i * out_step] = x != y
            signaling |= (magnitude > <uint64_t>0x7FF0000000000000) & (
                (magnitude & <uint64_t>0x0008000000000000) == 0
            )
    return signaling


cdef uint64_t _mixed_float_xor_three_columns(
    const _bitwise_type *integers,
    const double *floats,
    unsigned char *out,
    Py_ssize_t size,
    Py_ssize_t fstep,
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    cdef bint truth[3]
    for i in range(3):
        memcpy(&bits, floats + i * fstep, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        truth[i] = magnitude != 0
        signaling |= (magnitude > <uint64_t>0x7FF0000000000000) & (
            (magnitude & <uint64_t>0x0008000000000000) == 0
        )
    if _bitwise_type is int64_t:
        nvarray_xor_three_truth_int64(integers, out, size, truth[0], truth[1], truth[2])
    else:
        for i in range(0, size, 3):
            out[i] = (integers[i] != 0) != truth[0]
            out[i + 1] = (integers[i + 1] != 0) != truth[1]
            out[i + 2] = (integers[i + 2] != 0) != truth[2]
    return signaling


cdef inline bint _logical_column_value(const _round_input_type *source) noexcept:
    cdef uint64_t bits
    if _round_input_type is double:
        memcpy(&bits, source, sizeof(bits))
        return (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) != 0
    else:
        return source[0] != 0


cdef void _strided_logical_three_columns(
    const _round_input_type *source,
    unsigned char *out,
    Py_ssize_t rows,
    Py_ssize_t row_step,
    Py_ssize_t column_step,
    Py_ssize_t output_row_step,
    Py_ssize_t output_column_step,
    const bint *and_mask,
    const bint *xor_mask,
) noexcept:
    cdef Py_ssize_t row
    cdef const _round_input_type *values
    cdef unsigned char *target
    for row in range(rows):
        values = source + row * row_step
        target = out + row * output_row_step
        target[0] = (_logical_column_value(values) & and_mask[0]) ^ xor_mask[0]
        target[output_column_step] = (
            _logical_column_value(values + column_step) & and_mask[1]
        ) ^ xor_mask[1]
        target[2 * output_column_step] = (
            _logical_column_value(values + 2 * column_step) & and_mask[2]
        ) ^ xor_mask[2]


cdef bint _broadcast_repeated_logical_row(
    nvarray source,
    nvarray repeated,
    nvarray result,
    int op,
) except -1:
    cdef Py_ssize_t i, offset, step
    cdef unsigned char *out
    cdef bint truth
    cdef bint and_mask[3]
    cdef bint xor_mask[3]
    cdef bint signaling = False
    if (
        result._ndim != 2
        or result._dims[1] != 3
        or source._shape != result._shape
        or not repeated._ndim
        or repeated._dims[repeated._ndim - 1] != 3
        or _array_size(repeated) != 3
        or (op == 2 and source._storage.kind == FLOAT)
    ):
        return False
    offset = repeated._offset
    step = repeated._steps[repeated._ndim - 1]
    for i in range(3):
        truth = _logical_value(repeated, offset + i * step)
        # The fixed operand either passes, flips, or replaces each source bit.
        and_mask[i] = op == 2 or truth != (op == 1)
        xor_mask[i] = op != 0 and truth
        if op == 2 and repeated._storage.kind == FLOAT:
            signaling |= _is_signaling_nan(repeated, offset + i * step)
    out = <unsigned char*>result._storage.data + result._offset
    if source._storage.kind == FLOAT:
        _strided_logical_three_columns(
            <double*>source._storage.data + source._offset,
            out,
            result._dims[0],
            source._steps[0],
            source._steps[1],
            result._steps[0],
            result._steps[1],
            &and_mask[0],
            &xor_mask[0],
        )
    elif source._storage.kind == INT:
        _strided_logical_three_columns(
            <int64_t*>source._storage.data + source._offset,
            out,
            result._dims[0],
            source._steps[0],
            source._steps[1],
            result._steps[0],
            result._steps[1],
            &and_mask[0],
            &xor_mask[0],
        )
    else:
        _strided_logical_three_columns(
            <unsigned char*>source._storage.data + source._offset,
            out,
            result._dims[0],
            source._steps[0],
            source._steps[1],
            result._steps[0],
            result._steps[1],
            &and_mask[0],
            &xor_mask[0],
        )
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef bint _broadcast_uniform_truth_xor(
    nvarray floats,
    nvarray integers,
    nvarray result,
    Py_ssize_t size,
    bint contiguous,
) except -1:
    cdef Py_ssize_t offset, step, i, j, count, output_step
    cdef bint truth, forward, signaling = False
    cdef double *source
    cdef unsigned char *target
    cdef unsigned char packed[128]
    if (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or integers._dims[integers._ndim - 1] != 3
        or _array_size(integers) != 3
        or floats._shape != result._shape
        or result._ndim != 2
    ):
        return False
    output_step = result._steps[1]
    if not contiguous and result._steps[0] != result._dims[1] * output_step:
        return False
    forward = _is_contiguous(floats)
    if not forward and (floats._steps[1] != -1 or floats._steps[0] != -floats._dims[1]):
        return False
    offset = integers._offset
    step = integers._steps[integers._ndim - 1]
    truth = _logical_value(integers, offset)
    if (
        _logical_value(integers, offset + step) != truth
        or _logical_value(integers, offset + 2 * step) != truth
    ):
        return False
    source = <double*>floats._storage.data + floats._offset
    target = <unsigned char*>result._storage.data + result._offset
    if forward and contiguous:
        signaling = _logical_float_scalar(source, target, size, 2, truth, False, False)
    else:
        for i in range(0, size, 128):
            count = min(size - i, 128)
            if forward:
                signaling |= _logical_float_scalar(
                    source + i, packed, count, 2, truth, False, False
                )
                for j in range(count):
                    target[(i + j) * output_step] = packed[j]
            else:
                signaling |= _logical_float_scalar(
                    source - i - count + 1,
                    packed,
                    count,
                    2,
                    truth,
                    False,
                    False,
                )
                for j in range(count):
                    target[(i + j) * output_step] = packed[count - 1 - j]
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef bint _broadcast_dominant_logical_row(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    bint truth,
    bint contiguous,
) noexcept:
    cdef nvarray repeated
    cdef Py_ssize_t columns, offset, step, column, row
    cdef unsigned char *target
    cdef unsigned char *target_row
    if result._ndim < 2 or (not contiguous and result._ndim != 2):
        return False
    if a._shape == result._shape:
        repeated = b
    elif b._shape == result._shape:
        repeated = a
    else:
        return False
    columns = result._dims[result._ndim - 1]
    if (
        not repeated._ndim
        or not 0 < columns <= 16
        or repeated._dims[repeated._ndim - 1] != columns
        or _array_size(repeated) != columns
    ):
        return False
    offset = repeated._offset
    step = repeated._steps[repeated._ndim - 1]
    for column in range(columns):
        if _logical_value(repeated, offset + column * step) != truth:
            return False
    target = <unsigned char*>result._storage.data + result._offset
    if contiguous:
        memset(target, truth, size)
    else:
        for row in range(result._dims[0]):
            target_row = target + row * result._steps[0]
            for column in range(columns):
                target_row[column * result._steps[1]] = <unsigned char>truth
    return True


cdef bint _broadcast_logical_native(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
    bint output_supplied=False,
) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef double *ap
    cdef double *bp
    cdef unsigned char *out
    cdef uint64_t abits, bbits, am, bm, signaling = 0
    cdef nvarray floats, integers
    cdef Py_ssize_t fi, ii, fs, ins
    cdef bint reverse
    cdef bint contiguous = not output_supplied or _is_contiguous(result)
    cdef bint columns
    cdef Py_ssize_t out_step = result._steps[result._ndim - 1]
    if (
        not NVARRAY_COMMON_KERNELS
        and size >= 128
        and contiguous
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._storage.kind == b._storage.kind == FLOAT
        and a._shape == b._shape == result._shape
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        _logical_float_binary(
            <double*
            >a._storage.data + a._offset,
            <double*
            >b._storage.data + b._offset,
            <unsigned char*
            >result._storage.data + result._offset,
            size,
            op,
            True,
        )
        return True
    if (
        not NVARRAY_COMMON_KERNELS
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and op < 2
        and size >= 96
        and _broadcast_dominant_logical_row(a, b, result, size, op == 1, contiguous)
    ):
        return True
    if (
        a._storage.kind == b._storage.kind == FLOAT
        and _packed_repeated_float_broadcast(a, b, result, size, op + 20)
    ):
        return True
    if (
        not NVARRAY_COMMON_KERNELS
        and size >= 24
        and (a._storage.kind == b._storage.kind or (op == 2 and size >= 96))
        and result._ndim == 2
        and result._dims[1] == 3
        and a._storage.kind != FLOAT
        and b._storage.kind != FLOAT
        and (
            (_array_size(b) == 3 and _broadcast_repeated_logical_row(a, b, result, op))
            or (
                _array_size(a) == 3
                and _broadcast_repeated_logical_row(b, a, result, op)
            )
        )
    ):
        return True
    if a._storage.kind != b._storage.kind:
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT:
            if op == 0 or not contiguous or result._offset != 0:
                return False
            _broadcast_mixed_math(a, b, result, size, op + 2)
            return True
        floats = a if a._storage.kind == FLOAT else b
        integers = b if floats is a else a
        if (
            op == 2
            and size >= 96
            and contiguous
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and floats._ndim
            and floats._dims[floats._ndim - 1] == 3
            and _array_size(floats) == 3
            and integers._shape == result._shape
            and integers._dims[integers._ndim - 1] == 3
            and _is_contiguous(integers)
        ):
            # A single float row repeats across the integer rows.
            ap = <double*>floats._storage.data + floats._offset
            fs = floats._steps[floats._ndim - 1]
            out = <unsigned char*>result._storage.data + result._offset
            if integers._storage.kind == INT:
                signaling = _mixed_float_xor_three_columns(
                    <int64_t*>integers._storage.data + integers._offset,
                    ap,
                    out,
                    size,
                    fs,
                )
            else:
                signaling = _mixed_float_xor_three_columns(
                    <unsigned char*>integers._storage.data + integers._offset,
                    ap,
                    out,
                    size,
                    fs,
                )
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
            return True
        if (
            not NVARRAY_COMMON_KERNELS
            and size >= 96
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and (
                _broadcast_repeated_logical_row(integers, floats, result, op)
                or (
                    op != 2
                    and _broadcast_repeated_logical_row(floats, integers, result, op)
                )
            )
        ):
            return True
        if (
            op == 2
            and size >= 96
            and _broadcast_uniform_truth_xor(
                floats,
                integers,
                result,
                size,
                contiguous,
            )
        ):
            return True
        reverse = floats is b
        _broadcast_rows_init(&it, a, b, result, size)
        columns = output_supplied and _broadcast_columns(&it)
        if columns:
            out_step = result._steps[0]
        for row in range(it.rows):
            fi, ii = (it.bi, it.ai) if reverse else (it.ai, it.bi)
            fs, ins = (it.step_b, it.step_a) if reverse else (it.step_a, it.step_b)
            out = <unsigned char*>result._storage.data + _output_row_offset(
                result, row, it.inner, contiguous, columns
            )
            if integers._storage.kind == INT:
                signaling |= _mixed_float_logical_row(
                    <double*
                    >floats._storage.data + fi,
                    <int64_t*
                    >integers._storage.data + ii,
                    out,
                    it.inner,
                    fs,
                    ins,
                    op,
                    out_step,
                )
            else:
                signaling |= _mixed_float_logical_row(
                    <double*
                    >floats._storage.data + fi,
                    <unsigned char*
                    >integers._storage.data + ii,
                    out,
                    it.inner,
                    fs,
                    ins,
                    op,
                    out_step,
                )
            _broadcast_rows_next(&it)
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return True
    _broadcast_rows_init(&it, a, b, result, size)
    columns = output_supplied and _broadcast_columns(&it)
    if columns:
        out_step = result._steps[0]
    for row in range(it.rows):
        out = <unsigned char*>result._storage.data + _output_row_offset(
            result, row, it.inner, contiguous, columns
        )
        if a._storage.kind == FLOAT:
            ap = <double*>a._storage.data + it.ai
            bp = <double*>b._storage.data + it.bi
            for i in range(it.inner):
                memcpy(&abits, ap + i * it.step_a, sizeof(abits))
                memcpy(&bbits, bp + i * it.step_b, sizeof(bbits))
                am = abits & <uint64_t>0x7FFFFFFFFFFFFFFF
                bm = bbits & <uint64_t>0x7FFFFFFFFFFFFFFF
                if op == 0:
                    out[i * out_step] = (am != 0) and (bm != 0)
                elif op == 1:
                    out[i * out_step] = (am != 0) or (bm != 0)
                else:
                    out[i * out_step] = (am != 0) != (bm != 0)
                    signaling |= (
                        (am > <uint64_t>0x7FF0000000000000)
                        & ((am & <uint64_t>0x0008000000000000) == 0)
                    ) | (
                        (bm > <uint64_t>0x7FF0000000000000)
                        & ((bm & <uint64_t>0x0008000000000000) == 0)
                    )
        elif a._storage.kind == INT:
            _broadcast_integer_logical_row(
                <int64_t*>a._storage.data + it.ai, <int64_t*>b._storage.data + it.bi,
                out,
                it.inner,
                it.step_a,
                it.step_b,
                op,
                out_step,
            )
        else:
            _broadcast_integer_logical_row(
                <unsigned char*
                >a._storage.data + it.ai,
                <unsigned char*
                >b._storage.data + it.bi,
                out,
                it.inner,
                it.step_a,
                it.step_b,
                op,
                out_step,
            )
        _broadcast_rows_next(&it)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef void _packed_logical_binary(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
) except *:
    if size:
        if (
            op == 2
            and a is b
            and (
                a._storage.kind != FLOAT
                or (
                    NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                    and not _contains_nan(<double*>a._storage.data + a._offset, size)
                )
            )
        ):
            memset(<unsigned char*>result._storage.data + result._offset, 0, size)
        elif a._storage.kind == FLOAT:
            _logical_float_binary(
                <double*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data + result._offset,
                size,
                op,
            )
        elif a._storage.kind == INT:
            _logical_integer_binary(
                <int64_t*
                >a._storage.data + a._offset,
                <int64_t*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data + result._offset,
                size,
                op,
            )
        else:
            _logical_integer_binary(
                <unsigned char*
                >a._storage.data + a._offset,
                <unsigned char*
                >b._storage.data + b._offset,
                <unsigned char*
                >result._storage.data + result._offset,
                size,
                op,
            )


cdef object _logical_binary(object left, object right, int op, object out=None):
    cdef nvarray a, b, result, output
    cdef Py_ssize_t size
    if out is None and type(left) is nvarray and type(right) is nvarray:
        a, b = <nvarray>left, <nvarray>right
        if (
            a._ndim == b._ndim == 1
            and a._dims[0] == b._dims[0]
            and a._steps[0] == b._steps[0] == 1
            and a._storage.kind == b._storage.kind
        ):
            size = a._dims[0]
            result = _new_vector(a._shape, size, BOOL, False)
            _packed_logical_binary(a, b, result, size, op)
            return result
    a, b = _as_array(left), _as_array(right)
    cdef tuple shape = (
        a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
    )
    cdef Py_ssize_t i, ai, bi
    cdef Py_ssize_t inner_pos = 0
    cdef _BroadcastRows broadcast_rows
    cdef bint x, y, value, signaling = False
    cdef bint options = out is not None
    if options:
        output = _validated_output(
            out, shape, BOOL, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if (
        a._shape == b._shape
        and a._storage.kind == b._storage.kind
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        size = _shape_size(shape)
        if (
            options
            and _is_contiguous(output)
            and _strided_output_safe(a, output, size)
            and _strided_output_safe(b, output, size)
        ):
            result = output
        else:
            result = _new_array(shape, BOOL, False)
        _packed_logical_binary(a, b, result, size, op)
        if options:
            return _copy_output(result, output)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    size = _shape_size(shape)
    if (
        options
        and _strided_output_safe(a, output, size)
        and _strided_output_safe(b, output, size)
    ):
        result = output
    else:
        result = _new_array(shape, BOOL, False)
    if (options or op != 0) and _broadcast_logical_native(
        a, b, result, size, op, options
    ):
        if options:
            return _copy_output(result, output)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    _broadcast_rows_init(&broadcast_rows, a, b, result, size)
    for i in range(size):
        ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
        bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
        inner_pos += 1
        if inner_pos == broadcast_rows.inner:
            inner_pos = 0
            _broadcast_rows_next(&broadcast_rows)
        x = _logical_value(a, ai)
        y = _logical_value(b, bi)
        if op == 2:
            signaling = (
                signaling or _is_signaling_nan(a, ai) or _is_signaling_nan(b, bi)
            )
        if op == 0:
            value = x and y
        elif op == 1:
            value = x or y
        else:
            value = x != y
        _write_int(
            result._storage, result._linear_offset(i) if result is output else i, value
        )
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    if out is not None:
        return _copy_output(result, output)
    return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))


cdef inline bint _packed_column_major_boolean_output(
    nvarray a,
    nvarray b,
    nvarray output,
    int op,
    bint comparison,
) except -1:
    cdef Py_ssize_t size
    cdef int source_kind = a._storage.kind
    if (
        output._storage.kind != BOOL
        or output._ndim != 2
        or output._dims[0] <= 1
        or output._dims[1] <= 1
        or output._steps[0] != 1
        or source_kind != b._storage.kind
        or not _matching_fortran_binary_output(a, b, output)
    ):
        return False
    if source_kind == FLOAT:
        if comparison:
            if not nvarray_can_reorder_float_elements():
                return False
        elif not NVARRAY_IEEE_BINARY64:
            return False
    size = output._dims[0] * output._dims[1]
    # A borrowed buffer can share addresses with a different storage owner.
    if (
        (
            a._storage == output._storage
            or a._storage.has_buffer
            or output._storage.has_buffer
        )
        and _contiguous_storage_overlaps(a, size, output, size)
    ) or (
        (
            b._storage == output._storage
            or b._storage.has_buffer
            or output._storage.has_buffer
        )
        and _contiguous_storage_overlaps(b, size, output, size)
    ):
        return False
    if output._storage.readonly:
        output._require_writable()
    if comparison:
        _contiguous_array_comparison(a, b, op, True, output)
    else:
        _packed_logical_binary(a, b, output, size, op)
    return True


cdef object _direct_logical_array_output(object left, object right, object out, int op):
    cdef nvarray a, b, output
    cdef tuple shape
    cdef Py_ssize_t size
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
        if type(out) is not nvarray:
            return None
    a, b, output = left, right, out
    if _packed_column_major_boolean_output(a, b, output, op, False):
        return output
    if (
        not NVARRAY_COMMON_KERNELS
        and output._storage.kind == BOOL
        and (
            (a._shape == output._shape and _broadcasts_to(b, output))
            or (b._shape == output._shape and _broadcasts_to(a, output))
        )
    ):
        size = _array_size(output)
    else:
        shape = (
            a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
        )
        if output._shape != shape or output._storage.kind != BOOL:
            return None
        size = _shape_size(shape)
    if not _strided_output_safe(a, output, size) or not _strided_output_safe(
        b, output, size
    ):
        return None
    if output._storage.readonly:
        output._require_writable()
    if not _direct_output_layout(output):
        _require_distinct_output_elements(output)
    if (
        a._storage.kind == b._storage.kind != FLOAT
        and a._shape == b._shape == output._shape
        and _is_contiguous(output)
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        _packed_logical_binary(a, b, output, size, op)
        return output
    if (
        not _is_contiguous(output)
        and a._storage.kind == b._storage.kind
        and (a._storage.kind != FLOAT or NVARRAY_IEEE_BINARY64)
        and _matching_fortran_binary_output(a, b, output)
    ):
        _packed_logical_binary(a, b, output, size, op)
        return output
    if (
        not NVARRAY_COMMON_KERNELS
        and op == 2
        and size >= 128
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._storage.kind == b._storage.kind == FLOAT
        and a._steps[a._ndim - 1] == b._steps[b._ndim - 1] == -1
        and a._shape == b._shape == output._shape
        and _is_contiguous(output)
        and _is_reversed_contiguous_unary(a)
        and _is_reversed_contiguous_unary(b)
    ):
        _logical_float_xor_reversed(
            <double*
            >a._storage.data + (a._offset - (size - 1)),
            <double*
            >b._storage.data + (b._offset - (size - 1)),
            <unsigned char*
            >output._storage.data + output._offset,
            size,
        )
        return output
    return output if _broadcast_logical_native(a, b, output, size, op, True) else None


cdef void _logical_float_xor_reversed(
    double *left,
    double *right,
    unsigned char *out,
    Py_ssize_t size,
) except *:
    cdef int vector_signaling = 0
    cdef Py_ssize_t i = nvarray_logical_xor_reversed(
        left, right, out, size, &vector_signaling
    )
    cdef uint64_t a, b, signaling = vector_signaling
    for i in range(i, size):
        a = _float_magnitude_bits(left[i])
        b = _float_magnitude_bits(right[i])
        out[size - i - 1] = (a != 0) != (b != 0)
        signaling |= _logical_signaling_bits(a) | _logical_signaling_bits(b)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


def logical_and(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical AND.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "logical_and", left, right, out, casting, order, -1, 0
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_logical_array_output(left, right, out, 0)
        if direct_array_output is not None:
            return direct_array_output
    if out is not None:
        fast_scalar_output = _logical_scalar(left, right, 0, out)
        if fast_scalar_output is not None:
            return fast_scalar_output
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(logical_and(left, right), out, casting)

    cdef object fast
    if out is None:
        if not (isinstance(left, nvarray) and isinstance(right, nvarray)):
            fast = _logical_scalar(left, right, 0)
            if fast is not None:
                return fast
        return _math_binary(left, right, 4)
    return _logical_binary(left, right, 0, out)


def logical_or(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical OR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "logical_or", left, right, out, casting, order, -1, 1
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_logical_array_output(left, right, out, 1)
        if direct_array_output is not None:
            return direct_array_output
    if out is not None:
        fast_scalar_output = _logical_scalar(left, right, 1, out)
        if fast_scalar_output is not None:
            return fast_scalar_output
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(logical_or(left, right), out, casting)

    cdef object fast
    if out is None and not (isinstance(left, nvarray) and isinstance(right, nvarray)):
        fast = _logical_scalar(left, right, 1)
        if fast is not None:
            return fast
    return _logical_binary(left, right, 1, out)


def logical_xor(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical XOR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Inputs of different numeric types are tested for truth without casting.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "logical_xor", left, right, out, casting, order, -1, 2
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_logical_array_output(left, right, out, 2)
        if direct_array_output is not None:
            return direct_array_output
    if out is not None:
        fast_scalar_output = _logical_scalar(left, right, 2, out)
        if fast_scalar_output is not None:
            return fast_scalar_output
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(logical_xor(left, right), out, casting)

    cdef object fast
    if out is None and not (isinstance(left, nvarray) and isinstance(right, nvarray)):
        fast = _logical_scalar(left, right, 2)
        if fast is not None:
            return fast
    return _logical_binary(left, right, 2, out)


cdef void _logical_packed_not(nvarray a, nvarray output, Py_ssize_t size) except *:
    cdef unsigned char *target
    if not size:
        return
    target = <unsigned char*>output._storage.data + output._offset
    if a._storage.kind == FLOAT:
        _logical_float_not(<double*>a._storage.data + a._offset, target, size)
    elif a._storage.kind == INT:
        _logical_integer_not(<int64_t*>a._storage.data + a._offset, target, size)
    else:
        _logical_integer_not(<unsigned char*>a._storage.data + a._offset, target, size)


def logical_not(value, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise logical NOT.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("logical_not", value, out, casting, order, 7)
        if ordered is not None:
            return ordered
    cdef nvarray a, result, output = None
    cdef Py_ssize_t i, offset, size, inner, row, step
    cdef bint signaling = False
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(value) is nvarray
        and type(casting) is str
        and casting == "same_kind"
        and (<nvarray>value)._ndim == 1
        and (<nvarray>value)._steps[0] == 1
    ):
        a = <nvarray>value
        size = a._dims[0]
        result = _new_vector(a._shape, size, BOOL, False)
        _logical_packed_not(a, result, size)
        return result
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        out = _normalize_out(out)
        if type(out) is nvarray and type(value) is nvarray:
            a = <nvarray>value
            output = _direct_unary_destination(a, out, BOOL, allow_fortran=True)
            if output is not None:
                _logical_packed_not(a, output, _array_size(a))
                return output
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(out, _as_array(value)._shape, BOOL, casting)
        ):
            return _store_result(logical_not(value), out, casting)

    a = _as_array(value)
    size = _array_size(a)
    if out is not None:
        output = _validated_output(out, a._shape, BOOL, _is_scalar_input(value))
    if output is not None and _strided_output_safe(a, output, size):
        result = output
    else:
        result = _new_array(a._shape, BOOL, False)
    if _is_contiguous(a) and _is_contiguous(result):
        _logical_packed_not(a, result, size)
        if output is not None:
            return _copy_output(result, output)
        return _scalar_result(result, _is_scalar_input(value))
    if _is_contiguous(result):
        if size:
            inner = a._dims[a._ndim - 1]
            step = a._steps[a._ndim - 1]
            for row in range(size // inner):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if a._storage.kind == FLOAT:
                    signaling |= _strided_logical_float_not(
                        <double*
                        >a._storage.data + offset,
                        <unsigned char*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                    )
                elif a._storage.kind == INT:
                    _strided_logical_integer_not(
                        <int64_t*
                        >a._storage.data + offset,
                        <unsigned char*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                    )
                else:
                    _strided_logical_integer_not(
                        <unsigned char*
                        >a._storage.data + offset,
                        <unsigned char*
                        >result._storage.data + result._offset + row * inner,
                        inner,
                        step,
                    )
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        if output is not None:
            return _copy_output(result, output)
        return _scalar_result(result, _is_scalar_input(value))
    for i in range(size):
        offset = a._linear_offset(i)
        _write_int(
            result._storage, result._linear_offset(i), not _logical_value(a, offset)
        )
        signaling = signaling or _is_signaling_nan(a, offset)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    if out is not None:
        return _copy_output(result, output)
    return _scalar_result(result, _is_scalar_input(value))


cdef object _direct_float_scalar_arithmetic(
    object left, object right, object out, int op
):
    cdef nvarray a, output
    cdef double scalar
    cdef double *source
    cdef double *target
    cdef bint reverse = False, expanded = False
    cdef Py_ssize_t size
    cdef int flags
    cdef fexcept_t saved
    if type(left) is nvarray and type(right) is float:
        a, scalar = left, PyFloat_AS_DOUBLE(right)
    elif type(right) is nvarray and type(left) is float:
        a, scalar, reverse = right, PyFloat_AS_DOUBLE(left), True
    else:
        return None
    if a._storage.kind != FLOAT:
        return None
    output = _direct_unary_destination(
        a,
        out,
        BOOL if 8 <= op <= 13 else FLOAT,
        allow_fortran=op <= 3 or 8 <= op <= 13,
    )
    if output is None:
        output = _expanded_scalar_destination(a, out, BOOL if 8 <= op <= 13 else FLOAT)
        if output is None:
            return None
        expanded = True
    size = _array_size(a)
    if expanded and not _array_size(output):
        return output
    source = <double*>a._storage.data + a._offset
    if 8 <= op <= 13:
        if reverse:
            if op == 8:
                op = 12
            elif op == 9:
                op = 13
            elif op == 12:
                op = 8
            elif op == 13:
                op = 9
        _float_scalar_compare(
            source, <unsigned char*>output._storage.data + output._offset,
            size,
            scalar,
            op,
        )
        if expanded:
            _repeat_output_prefix(output, size)
        return output
    target = <double*>output._storage.data + output._offset
    if (
        NVARRAY_ARM_NEON
        and NVARRAY_IEEE_BINARY64
        and op <= 3
        and size >= 128
        and _float_magnitude_bits(scalar) < _float_magnitude_bits(INFINITY)
        and nvarray_can_reorder_float_elements()
    ):
        if reverse:
            flags = nvarray_packed_arithmetic_flags(
                &scalar, source, target, size, op, 0, 1
            )
        else:
            flags = nvarray_packed_arithmetic_flags(
                source, &scalar, target, size, op, 1, 0
            )
        if flags >= 0:
            if flags:
                _warn_float_errors(flags, op, False, False)
            if expanded:
                _repeat_output_prefix(output, size)
            return output
    _begin_float_errors(&saved)
    if op < 3:
        _float_scalar_loop(source, target, size, scalar, op, reverse)
    elif op == 3:
        _float_scalar_divide(source, target, size, scalar, reverse)
    elif op == 4:
        if reverse:
            _contiguous_remainder_float(&scalar, source, target, size, 0, 1)
        else:
            _contiguous_remainder_float(source, &scalar, target, size, 1, 0)
    else:
        if reverse:
            _contiguous_power_float(&scalar, source, target, size, 0, 1)
        else:
            _contiguous_power_float(source, &scalar, target, size, 1, 0)
    _finish_float_errors(&saved, op, False, False)
    if expanded:
        _repeat_output_prefix(output, size)
    return output


cdef inline bint _packed_contains_nan(double *data, Py_ssize_t size) noexcept:
    cdef Py_ssize_t prefix = nvarray_packed_finite_prefix(data, size)
    return prefix < size and _contains_nan(data + prefix, size - prefix)


cdef bint _try_packed_float_array_output(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int op,
) except -1:
    cdef double *left_data = <double*>a._storage.data + a._offset
    cdef double *right_data = <double*>b._storage.data + b._offset
    cdef double *target = <double*>output._storage.data + output._offset
    cdef bint ordered = NVARRAY_ARM_NEON and size >= 8
    cdef int flags
    cdef fexcept_t saved
    if (ordered or a._ndim == 2) and not nvarray_can_reorder_float_elements():
        return False
    # A failed speculative kernel can replay only if both inputs are intact.
    if target != left_data and target != right_data:
        if (
            NVARRAY_PARALLEL_ELEMENTWISE
            and size >= 32768
            and (
                a._ndim == 1
                or ((NVARRAY_X64_SSE2 or NVARRAY_DARWIN_ARM64) and _is_contiguous(a))
            )
            and nvarray_parallel_elementwise(
                left_data, right_data, target, size, NVARRAY_PACKED_ADD + op
            )
        ):
            return True
        if NVARRAY_X64_SSE2 and size >= 128 and size % 4 == 0:
            if op == 0 and nvarray_add_contiguous_edges(left_data, right_data, size):
                if nvarray_add_contiguous_x64(left_data, right_data, target, size):
                    return True
            elif op == 2 and nvarray_multiply_contiguous_x64(
                left_data, right_data, target, size
            ):
                return True
        if (
            NVARRAY_PARALLEL_ELEMENTWISE
            and not ordered
            and op in (0, 2)
            and size >= 128
            and (not NVARRAY_X64_SSE2 or size % 4 != 0)
            and nvarray_can_reorder_float_elements()
        ):
            _begin_float_errors(&saved)
            if nvarray_serial_packed_commutative(
                left_data, right_data, target, size, op
            ):
                _finish_float_errors(&saved, op, False, False)
                return True
            if fesetexceptflag(&saved, FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW) != 0:
                raise RuntimeError("could not restore floating-point exception state")
    if ordered:
        flags = nvarray_packed_arithmetic_flags(
            left_data, right_data, target, size, op, 1, 1
        )
        if flags >= 0:
            if flags:
                _warn_float_errors(flags, op, False, False)
            return True
    elif (
        op != 1
        and not NVARRAY_ORDERED_X64_ARITHMETIC
        and _packed_contains_nan(right_data, size)
        and _packed_contains_nan(left_data, size)
    ):
        # Subtraction already fixes the operand order in the portable loop.
        return False

    _begin_float_errors(&saved)
    if ordered:
        # The packed loop retains operand order without checking each
        # group for pairs of NaNs as the arbitrary-stride loop does.
        nvarray_arithmetic_strided_neon(
            left_data, right_data, target, size, 1, 1, 1, op, True
        )
    else:
        _broadcast_float_row(left_data, right_data, target, size, 1, 1, op)
    _finish_float_errors(&saved, op, False, False)
    return True


cdef object _direct_native_array_output(object left, object right, object out, int op):
    cdef nvarray a, b, output
    cdef tuple shape
    cdef int kind, a_kind, b_kind
    cdef Py_ssize_t size, row, i, output_offset
    cdef uintptr_t target_address, left_address, right_address, left_distance, right_distance, width
    cdef _BroadcastRows it
    cdef int64_t *ap
    cdef int64_t *bp
    cdef int64_t *target
    cdef int64_t q, r
    cdef bint zero = False, overflow = False, performed, fortran
    cdef fexcept_t saved
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    a, b, output = left, right, out
    if (
        op <= 3
        and a._storage.kind == b._storage.kind == output._storage.kind
        and (
            (output._storage.kind == INT and op < 3)
            or (
                output._storage.kind == FLOAT
                and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
            )
        )
        and (
            (
                a._ndim == b._ndim == output._ndim == 1
                and a._dims[0] == b._dims[0] == output._dims[0]
                and a._steps[0] == b._steps[0] == output._steps[0] == 1
            )
            or (
                output._ndim == 2
                and output._dims[0] > 1
                and output._dims[1] > 1
                and output._steps[0] == 1
                and _matching_fortran_binary_output(a, b, output)
            )
            or (
                output._ndim > 1
                and _is_contiguous(output)
                and a._shape == b._shape == output._shape
                and _is_contiguous(a)
                and _is_contiguous(b)
            )
        )
    ):
        size = _array_size(output)
        # Matching dense layouts reduce the overlap check to three address ranges.
        width = <uintptr_t>size * sizeof(uint64_t)
        target_address = <uintptr_t>(<uint64_t*>output._storage.data + output._offset)
        left_address = <uintptr_t>(<uint64_t*>a._storage.data + a._offset)
        right_address = <uintptr_t>(<uint64_t*>b._storage.data + b._offset)
        left_distance = max(target_address, left_address) - min(
            target_address, left_address
        )
        right_distance = max(target_address, right_address) - min(
            target_address, right_address
        )
        if 0 < left_distance < width or 0 < right_distance < width:
            return None
        if output._storage.readonly:
            output._require_writable()
        if output._storage.kind == INT:
            return _contiguous_integer_arithmetic(a, b, op, False, output)
        if op == 3:
            if (
                left_distance >= width
                and right_distance >= width
                and nvarray_can_reorder_float_elements()
                and (
                    (
                        NVARRAY_PARALLEL_ELEMENTWISE
                        and size >= 32768
                        and (NVARRAY_X64_SSE2 or NVARRAY_DARWIN_ARM64)
                        and nvarray_parallel_elementwise(
                            <double*
                            >a._storage.data + a._offset,
                            <double*
                            >b._storage.data + b._offset,
                            <double*
                            >output._storage.data + output._offset,
                            size,
                            NVARRAY_PACKED_DIVIDE,
                        )
                    )
                    or _try_packed_float_divide(
                        <double*
                        >a._storage.data + a._offset,
                        <double*
                        >b._storage.data + b._offset,
                        <double*
                        >output._storage.data + output._offset,
                        size,
                    )
                )
            ):
                return output
        elif _try_packed_float_array_output(a, b, output, size, op):
            return output
    if a._shape == b._shape or (
        a._shape == output._shape and _broadcasts_to(b, output)
    ):
        shape = a._shape
    elif b._shape == output._shape and _broadcasts_to(a, output):
        shape = b._shape
    else:
        shape = _broadcast_shape(a._shape, b._shape)
    a_kind = a._storage.kind
    b_kind = b._storage.kind
    kind = BOOL
    if not 8 <= op <= 13:
        if a_kind == FLOAT or b_kind == FLOAT:
            kind = FLOAT
        elif a_kind == INT or b_kind == INT:
            kind = INT
    if op == 3:
        kind = FLOAT
    if output._shape != shape or output._storage.kind != kind:
        return None
    if op == 1 and a._storage.kind == b._storage.kind == BOOL:
        return None
    size = _array_size(output)
    if not _strided_output_safe(a, output, size) or not _strided_output_safe(
        b, output, size
    ):
        return None
    output._require_writable()
    fortran = (
        a_kind == b_kind
        and (
            8 <= op <= 13
            or (op <= 2 and a_kind == INT)
            or (op == 3 and a_kind == FLOAT)
        )
        and _matching_fortran_binary_output(a, b, output)
    )
    if not fortran:
        _require_distinct_output_elements(output)
    elif 8 <= op <= 13 and (a_kind != FLOAT or nvarray_can_reorder_float_elements()):
        return _contiguous_array_comparison(a, b, op, True, output)
    elif op <= 2 and a_kind == INT:
        return _contiguous_integer_arithmetic(a, b, op, True, output)
    if (
        fortran
        and op == 3
        and output._ndim != 2
        and not _is_contiguous(output)
        and nvarray_can_reorder_float_elements()
        and not _contiguous_storage_overlaps(output, size, a, size)
        and not _contiguous_storage_overlaps(output, size, b, size)
        and _try_packed_float_divide(
            <double*
            >a._storage.data + a._offset,
            <double*
            >b._storage.data + b._offset,
            <double*
            >output._storage.data + output._offset,
            size,
        )
    ):
        return output
    if op in (4, 5, 14) and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT):
        if (
            op == 5
            and b._storage.kind == FLOAT
            and b._ndim <= a._ndim
            and _array_size(b) == 1
            and _read_double(b._storage, b._offset) == 0.5
        ):
            # _binary handles shape-preserving half powers with the scalar provider.
            return None
        _begin_float_errors(&saved)
        performed = _broadcast_binary_native(a, b, output, size, op, True)
        _finish_float_errors(&saved, op, False, False)
        return output if performed else None
    if op in (4, 14) and a_kind == b_kind == FLOAT and output._ndim == 2:
        _begin_float_errors(&saved)
        performed = _broadcast_repeated_float_divmod_output(
            a, b, output, size, op, True
        )
        _finish_float_errors(&saved, op, False, False)
        return output if performed else None
    if op in (4, 5, 14):
        if a._storage.kind != INT or b._storage.kind != INT or output._ndim != 2:
            return None
        if size >= 32 and _broadcast_repeated_integer_output(
            a, b, output, size, op, &zero, &overflow
        ):
            if zero:
                warnings.warn(
                    (
                        "divide by zero encountered in floor_divide"
                        if op == 14
                        else "divide by zero encountered in remainder"
                    ),
                    RuntimeWarning,
                    stacklevel=2,
                )
            if overflow and op == 14:
                warnings.warn(
                    "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
                )
            return output
        _broadcast_rows_init(&it, a, b, output, size)
        if op == 5:
            for i in range(b.size):
                if _read_int(b._storage, b._linear_offset(i)) < 0:
                    raise ValueError("integers to negative powers are not supported")
        for row in range(it.rows):
            ap = <int64_t*>a._storage.data + it.ai
            bp = <int64_t*>b._storage.data + it.bi
            output_offset = output._offset + row * output._steps[0]
            target = <int64_t*>output._storage.data + output_offset
            if op == 5:
                for i in range(it.inner):
                    target[i * output._steps[1]] = _power_int(
                        ap[i * it.step_a], bp[i * it.step_b]
                    )
            else:
                for i in range(it.inner):
                    _divmod_int(
                        ap[i * it.step_a], bp[i * it.step_b], &q, &r, &zero, &overflow
                    )
                    target[i * output._steps[1]] = q if op == 14 else r
            _broadcast_rows_next(&it)
        if zero:
            warnings.warn(
                (
                    "divide by zero encountered in floor_divide"
                    if op == 14
                    else "divide by zero encountered in remainder"
                ),
                RuntimeWarning,
                stacklevel=2,
            )
        if overflow and op == 14:
            warnings.warn(
                "overflow encountered in floor_divide", RuntimeWarning, stacklevel=2
            )
        return output
    if op <= 3 and kind == FLOAT:
        _begin_float_errors(&saved)
    performed = _broadcast_binary_native(a, b, output, size, op, True)
    if op <= 3 and kind == FLOAT:
        _finish_float_errors(&saved, op, False, False)
    return output if performed else None


cdef object _direct_unsafe_add_output(
    object left, object right, object out, object casting
):
    cdef nvarray a, output
    cdef double scalar
    cdef double *source
    cdef int64_t *target
    cdef Py_ssize_t i, size
    cdef uint64_t limit
    if casting != "unsafe":
        return None
    if type(left) is nvarray and type(right) is float:
        a, scalar = left, PyFloat_AS_DOUBLE(right)
    elif type(right) is nvarray and type(left) is float:
        a, scalar = right, PyFloat_AS_DOUBLE(left)
    else:
        return None
    if a._storage.kind != FLOAT:
        return None
    output = _direct_unary_destination(a, out, INT)
    if (
        output is None
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
    ):
        return None
    limit = _float_magnitude_bits(1e15)
    if _float_magnitude_bits(scalar) > limit:
        return None
    size = _array_size(a)
    source = <double*>a._storage.data + a._offset
    target = <int64_t*>output._storage.data + output._offset
    if nvarray_unsafe_add_truncate(source, scalar, target, size):
        return output
    for i in range(size):
        if _float_magnitude_bits(source[i]) > limit:
            return None
    for i in range(size):
        target[i] = <int64_t>(source[i] + scalar)
    return output


cdef inline nvarray _direct_float_vector_add(object left, object right):
    cdef nvarray a, b, result
    cdef Py_ssize_t size
    cdef const double *left_data
    cdef const double *right_data
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    size = a._dims[0]
    if (
        a._ndim != 1
        or b._ndim != 1
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._steps[0] != 1
        or b._steps[0] != 1
        or not 128 <= size <= 4096
        or size != b._dims[0]
        or size % 4
    ):
        return None
    left_data = <const double*>a._storage.data + a._offset
    right_data = <const double*>b._storage.data + b._offset
    if not nvarray_add_contiguous_edges(left_data, right_data, size):
        return None
    result = _new_vector(a._shape, size, FLOAT, False)
    if not nvarray_add_contiguous_x64(
        left_data, right_data, <double*>result._storage.data, size
    ):
        return None
    return result


cdef inline nvarray _direct_packed_add_output(object left, object right, object out):
    cdef nvarray a, b, output
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef Py_ssize_t size
    cdef uintptr_t width, address, ad, bd
    cdef int flags
    if (
        type(left) is not nvarray
        or type(right) is not nvarray
        or type(out) is not nvarray
    ):
        return None
    a, b, output = <nvarray>left, <nvarray>right, <nvarray>out
    if (
        a._ndim != 1
        or b._ndim != 1
        or output._ndim != 1
        or a._dims[0] != b._dims[0]
        or a._dims[0] != output._dims[0]
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or output._storage.kind != FLOAT
        or a._steps[0] != 1
        or b._steps[0] != 1
        or output._steps[0] != 1
    ):
        return None
    size = a._dims[0]
    if size < 8 or not nvarray_can_reorder_float_elements():
        return None
    ap = <double*>a._storage.data + a._offset
    bp = <double*>b._storage.data + b._offset
    target = <double*>output._storage.data + output._offset
    address = <uintptr_t>target
    width = <uintptr_t>size * sizeof(double)
    ad = (
        address - <uintptr_t>ap if address >= <uintptr_t>ap else <uintptr_t>ap - address
    )
    bd = (
        address - <uintptr_t>bp if address >= <uintptr_t>bp else <uintptr_t>bp - address
    )
    if 0 < ad < width or 0 < bd < width:
        return None
    if output._storage.readonly:
        output._require_writable()
    if (
        NVARRAY_PARALLEL_ELEMENTWISE
        and size >= 32768
        and ad >= width
        and bd >= width
        and nvarray_parallel_elementwise(ap, bp, target, size, NVARRAY_PACKED_ADD)
    ):
        return output
    flags = nvarray_packed_arithmetic_flags(ap, bp, target, size, 0, 1, 1)
    if flags < 0:
        return None
    if flags:
        _warn_float_errors(flags, 0, False, False)
    return output


def add(left, right, out=None, *, casting="same_kind", order="C"):
    """Add elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        NVARRAY_ARM_NEON
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
        and out is not None
    ):
        direct = _direct_packed_add_output(left, right, out)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary("add", left, right, out, casting, order, 0)
        if ordered is not None:
            return ordered
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        if (
            NVARRAY_X64_SSE2
            and type(left) is nvarray
            and (<nvarray>left)._storage.kind == FLOAT
        ):
            direct = _direct_float_vector_add(left, right)
            if direct is not None:
                return direct
        direct = _direct_integer_vector_binary(left, right, 0)
        if direct is not None:
            return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(left, right, 0)
            if direct is not None:
                return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None and casting == "unsafe":
        direct_unsafe_output = _direct_unsafe_add_output(left, right, out, casting)
        if direct_unsafe_output is not None:
            return direct_unsafe_output
    if out is not None:
        direct_output = (
            _direct_float_scalar_arithmetic(left, right, out, 0)
            if type(left) is float or type(right) is float
            else _direct_native_array_output(left, right, out, 0)
        )
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                _promoted_kind(left, right),
                casting,
            )
        ):
            return _store_result(add(left, right), out, casting)

    return _binary(left, right, 0, out)


def subtract(left, right, out=None, *, casting="same_kind", order="C"):
    """Subtract elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "subtract", left, right, out, casting, order, 1
        )
        if ordered is not None:
            return ordered
    if out is None and type(casting) is str and casting == "same_kind":
        direct = _direct_integer_vector_binary(left, right, 1)
        if direct is not None:
            return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(left, right, 1)
            if direct is not None:
                return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = (
            _direct_float_scalar_arithmetic(left, right, out, 1)
            if type(left) is float or type(right) is float
            else _direct_native_array_output(left, right, out, 1)
        )
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                _promoted_kind(left, right),
                casting,
            )
        ):
            return _store_result(subtract(left, right), out, casting)

    return _binary(left, right, 1, out)


def multiply(left, right, out=None, *, casting="same_kind", order="C"):
    """Multiply elements, broadcasting operands.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "multiply", left, right, out, casting, order, 2
        )
        if ordered is not None:
            return ordered
    if out is None and type(casting) is str and casting == "same_kind":
        direct = _direct_integer_vector_binary(left, right, 2)
        if direct is not None:
            return direct
        if NVARRAY_ARM64_KERNELS:
            direct = _direct_float_vector_arithmetic(left, right, 2)
            if direct is not None:
                return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = (
            _direct_float_scalar_arithmetic(left, right, out, 2)
            if type(left) is float or type(right) is float
            else _direct_native_array_output(left, right, out, 2)
        )
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                _promoted_kind(left, right),
                casting,
            )
        ):
            return _store_result(multiply(left, right), out, casting)

    return _binary(left, right, 2, out)


cdef inline nvarray _direct_short_float_floor_divide(object left, object right):
    cdef nvarray a, b, result
    cdef const double *ap
    cdef const double *bp
    cdef Py_ssize_t size
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    if not _matching_short_float_vectors(a, b):
        return None
    size = a._dims[0]
    ap = <const double*>a._storage.data + a._offset
    bp = <const double*>b._storage.data + b._offset
    if not nvarray_small_float_floor_domain(ap, bp, size):
        return None
    result = _new_vector(a._shape, size, FLOAT, False)
    _contiguous_floor_divide_float(ap, bp, <double*>result._storage.data, size, 1, 1)
    return result


def floor_divide(left, right, out=None, *, casting="same_kind"):
    """Divide elements and round quotients downward.

    Divide elements, rounding quotients toward negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if (
        (NVARRAY_X64_LIBMVEC or NVARRAY_ARM64_KERNELS)
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_short_float_floor_divide(left, right)
        if direct is not None:
            return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None and type(left) is not float and type(right) is not float:
        direct_array_output = _direct_native_array_output(left, right, out, 14)
        if direct_array_output is not None:
            return direct_array_output
    if out is not None:
        direct_output = _direct_binary_math_output(left, right, out, 14)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT if _promoted_kind(left, right) == FLOAT else INT,
                casting,
            )
        ):
            return _store_result(floor_divide(left, right), out, casting)

    return _binary(left, right, 14, out)


def remainder(left, right, out=None, *, casting="same_kind"):
    """Return elementwise remainders; `mod` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray a, b, result
    cdef Py_ssize_t size
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and out is None
        and type(casting) is str
        and casting == "same_kind"
        and type(left) is nvarray
        and type(right) is nvarray
    ):
        a, b = left, right
        if _matching_short_float_vectors(a, b):
            size = a._dims[0]
            if _small_remainder_is_left(a, b, size):
                result = _new_vector(a._shape, size, FLOAT, False)
                memcpy(
                    result._storage.data, <double*>a._storage.data + a._offset,
                    size * sizeof(double),
                )
                return result
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = (
            _direct_float_scalar_arithmetic(left, right, out, 4)
            if type(left) is float or type(right) is float
            else _direct_native_array_output(left, right, out, 4)
        )
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT if _promoted_kind(left, right) == FLOAT else INT,
                casting,
            )
        ):
            return _store_result(remainder(left, right), out, casting)

    return _binary(left, right, 4, out)


mod = remainder


cdef inline bint _matching_short_float_vectors(nvarray a, nvarray b) noexcept:
    return (
        a._ndim == 1
        and b._ndim == 1
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
        and a._steps[0] == 1
        and b._steps[0] == 1
        and 0 < a._dims[0] <= 8
        and a._dims[0] == b._dims[0]
    )


cdef inline nvarray _direct_float_vector_arithmetic(object left, object right, int op):
    cdef nvarray a, b, result
    cdef const double *left_data
    cdef const double *right_data
    cdef double *target
    cdef Py_ssize_t i, size
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    if (
        NVARRAY_GCC_ARM64_ADD
        and op == 0
        and a._ndim == b._ndim == 1
        and a._storage.kind == b._storage.kind == FLOAT
        and a._steps[0] == b._steps[0] == 1
    ):
        size = a._dims[0]
        if 128 <= size <= 4096 and size % 8 == 0 and size == b._dims[0]:
            result = _new_vector(a._shape, size, FLOAT, False)
            if nvarray_add_quiet_neon(
                <const double*
                >a._storage.data + a._offset,
                <const double*
                >b._storage.data + b._offset,
                <double*
                >result._storage.data,
                size,
            ):
                return result
            return None
    if (
        NVARRAY_ARM_NEON
        and op != 0
        and a._ndim == b._ndim == 1
        and a._storage.kind == b._storage.kind == FLOAT
        and a._steps[0] == b._steps[0] == 1
        and 128 <= a._dims[0] <= 4096
        and a._dims[0] == b._dims[0]
    ):
        size = a._dims[0]
        result = _new_vector(a._shape, size, FLOAT, False)
        _fill_packed_float_arithmetic(a, b, result, size, op)
        return result
    if not _matching_short_float_vectors(a, b):
        return None
    size = a._dims[0]
    left_data = <const double*>a._storage.data + a._offset
    right_data = <const double*>b._storage.data + b._offset
    if not nvarray_small_float_arithmetic_domain(left_data, right_data, size):
        return None
    result = _new_vector(a._shape, size, FLOAT, False)
    target = <double*>result._storage.data
    if op == 0:
        for i in range(size):
            target[i] = left_data[i] + right_data[i]
    elif op == 1:
        for i in range(size):
            target[i] = left_data[i] - right_data[i]
    else:
        for i in range(size):
            target[i] = left_data[i] * right_data[i]
    return result


cdef inline nvarray _direct_short_float_power(object left, object right):
    cdef nvarray a, b, result
    cdef const double *bases
    cdef const double *exponents
    cdef double *target
    cdef Py_ssize_t i, size
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    a, b = <nvarray>left, <nvarray>right
    if not _matching_short_float_vectors(a, b):
        return None
    size = a._dims[0]
    bases = <const double*>a._storage.data + a._offset
    exponents = <const double*>b._storage.data + b._offset
    if not nvarray_small_float_power_domain(bases, exponents, size):
        return None
    result = _new_vector(a._shape, size, FLOAT, False)
    target = <double*>result._storage.data
    for i in range(size):
        target[i] = c_pow(bases[i], exponents[i])
    return result


def power(left, right, out=None, *, casting="same_kind"):
    """Raise elements to powers.

    `pow` is an alias. Vector floating-point results can differ slightly
    from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    if out is None and type(casting) is str and casting == "same_kind":
        direct = _direct_integer_vector_binary(left, right, 5)
        if direct is not None:
            return direct
    _snapshot_vector_math(mode)
    return _power(left, right, out, casting)


cdef object _power(object left, object right, object out, object casting):
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC)
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_short_float_power(left, right)
        if direct is not None:
            return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_native_array_output(left, right, out, 5)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 5)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT if _promoted_kind(left, right) == FLOAT else INT,
                casting,
            )
        ):
            return _store_result(_power(left, right, None, "same_kind"), out, casting)

    return _binary(left, right, 5, out)


pow = power


def bitwise_and(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise bitwise AND.

    Compute elementwise integer or Boolean bitwise AND.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "bitwise_and", left, right, out, casting, order, 6
        )
        if ordered is not None:
            return ordered
    return _bitwise(left, right, out, casting, 6)


def bitwise_or(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise integer or Boolean bitwise OR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "bitwise_or", left, right, out, casting, order, 7
        )
        if ordered is not None:
            return ordered
    return _bitwise(left, right, out, casting, 7)


def bitwise_xor(left, right, out=None, *, casting="same_kind", order="C"):
    """Compute elementwise bitwise XOR.

    Compute elementwise integer or Boolean bitwise XOR.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "bitwise_xor", left, right, out, casting, order, 15
        )
        if ordered is not None:
            return ordered
    return _bitwise(left, right, out, casting, 15)


cdef inline nvarray _try_packed_bitwise(nvarray a, nvarray b, nvarray output, int op):
    # The packed writer also handles shifted overlaps via a temporary.
    if (
        a._storage.kind == b._storage.kind == output._storage.kind
        and a._storage.kind != FLOAT
        and (
            _matching_fortran_binary_output(a, b, output)
            or (
                a._shape == b._shape == output._shape
                and _is_contiguous(a)
                and _is_contiguous(b)
                and _is_contiguous(output)
            )
        )
    ):
        return _write_packed_bitwise(a, b, output, _array_size(output), op)
    return None


cdef object _bitwise(object left, object right, object out, object casting, int op):
    if out is None and type(casting) is str and casting == "same_kind":
        direct = _direct_integer_vector_binary(left, right, op)
        if direct is not None:
            return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        if type(out) is not nvarray:
            out = _normalize_out(out)
        if type(casting) is str and casting == "same_kind":
            if (
                type(left) is nvarray
                and type(right) is nvarray
                and type(out) is nvarray
            ):
                direct = _try_packed_bitwise(left, right, out, op)
                if direct is not None:
                    return direct
            elif not NVARRAY_COMMON_KERNELS and out is not None:
                direct = _direct_integer_scalar_output(left, right, out, op)
                if direct is not None:
                    return direct
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                _promoted_kind(left, right),
                casting,
            )
        ):
            return _store_result(_binary(left, right, op), out, casting)

    return _binary(left, right, op, out)


cdef nvarray _direct_strided_integer_bitwise_output(
    nvarray source,
    object out,
    int64_t scalar,
    int op,
):
    cdef nvarray result
    cdef int64_t *input_data
    cdef int64_t *output_data
    cdef Py_ssize_t size = source._dims[0], step = source._steps[0], start = 0
    if type(out) is not nvarray:
        out = _normalize_out(out)
    if type(out) is not nvarray:
        return None
    result = out
    if (
        result._storage.kind != INT
        or result._ndim != 1
        or result._dims[0] != size
        or result._steps[0] != 1
        or not _strided_output_safe(source, result, size)
    ):
        return None
    result._require_writable()
    if size:
        input_data = <int64_t*>source._storage.data + source._offset
        output_data = <int64_t*>result._storage.data + result._offset
        if step == -1:
            start = nvarray_reversed_int_bitwise(
                input_data, output_data, size, scalar, op
            )
        if start < size:
            _strided_array_bitwise(
                input_data + start * step,
                &scalar,
                output_data + start,
                size - start,
                step,
                0,
                op,
            )
    return result


cdef nvarray _direct_integer_scalar_output(
    object left, object right, object out, int op
):
    cdef nvarray source, output
    cdef Py_ssize_t size
    cdef int overflow
    cdef int64_t value
    cdef int64_t *input_data
    cdef int64_t *output_data
    cdef bint shift_op = op >= 16
    if type(left) is not nvarray and not shift_op:
        left, right = right, left
    if type(left) is not nvarray or (
        type(right) is not int and type(right) is not bool
    ):
        return None
    source = left
    if source._storage.kind != INT:
        return None
    value = PyLong_AsLongLongAndOverflow(right, &overflow)
    if overflow:
        return None
    if not shift_op and source._ndim == 1 and source._steps[0] != 1:
        return _direct_strided_integer_bitwise_output(source, out, value, op)
    output = _direct_unary_destination(source, out, INT, allow_fortran=not shift_op)
    if output is None:
        return None
    size = _array_size(source)
    if size:
        input_data = <int64_t*>source._storage.data + source._offset
        output_data = <int64_t*>output._storage.data + output._offset
        if shift_op:
            _contiguous_scalar_shift(input_data, output_data, size, value, op, False)
        else:
            _scalar_bitwise(input_data, output_data, size, value, op)
    return output


def left_shift(left, right, out=None, *, casting="same_kind"):
    """Shift integer bits to the left.

    Shift integer or Boolean operands left, producing integers.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_integer_vector_binary(left, right, 16)
        if direct is not None:
            return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        if (
            not NVARRAY_COMMON_KERNELS
            and type(casting) is str
            and casting == "same_kind"
        ):
            direct = _direct_integer_scalar_output(left, right, out, 16)
            if direct is not None:
                return direct
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT if _promoted_kind(left, right) == FLOAT else INT,
                casting,
            )
        ):
            return _store_result(left_shift(left, right), out, casting)

    return _binary(left, right, 16, out)


def right_shift(left, right, out=None, *, casting="same_kind"):
    """Shift integer bits to the right.

    Shift integer or Boolean operands right, producing integers.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_integer_vector_binary(left, right, 17)
        if direct is not None:
            return direct
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        if (
            not NVARRAY_COMMON_KERNELS
            and type(casting) is str
            and casting == "same_kind"
        ):
            direct = _direct_integer_scalar_output(left, right, out, 17)
            if direct is not None:
                return direct
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                FLOAT if _promoted_kind(left, right) == FLOAT else INT,
                casting,
            )
        ):
            return _store_result(right_shift(left, right), out, casting)

    return _binary(left, right, 17, out)


cdef inline object _direct_comparison_array_output(
    object left, object right, object out, int op
):
    if (
        type(out) is nvarray
        and type(left) is nvarray
        and type(right) is nvarray
        and _packed_column_major_boolean_output(
            <nvarray>left, <nvarray>right, <nvarray>out,
            op,
            True,
        )
    ):
        return out
    return _direct_native_array_output(left, right, out, op)


def less(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with less-than.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 8)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary("less", left, right, out, casting, order, 8)
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 8)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 8)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(less(left, right), out, casting)

    return _binary(left, right, 8, out)


def less_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with less-than-or-equal.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 9)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "less_equal", left, right, out, casting, order, 9
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 9)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 9)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(less_equal(left, right), out, casting)

    return _binary(left, right, 9, out)


def equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements for equality.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 10)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "equal", left, right, out, casting, order, 10
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 10)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 10)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(equal(left, right), out, casting)

    return _binary(left, right, 10, out)


def not_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements for inequality.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 11)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "not_equal", left, right, out, casting, order, 11
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 11)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 11)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(not_equal(left, right), out, casting)

    return _binary(left, right, 11, out)


def greater(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with greater-than.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 12)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "greater", left, right, out, casting, order, 12
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 12)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 12)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(greater(left, right), out, casting)

    return _binary(left, right, 12, out)


def greater_equal(left, right, out=None, *, casting="same_kind", order="C"):
    """Compare elements with greater-than-or-equal.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    same-shaped column-major contiguous operands or a column-major array
    paired with a Python scalar. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct = _direct_vector_comparison(left, right, 13)
        if direct is not None:
            return direct
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_binary(
            "greater_equal", left, right, out, casting, order, 13
        )
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, left, right, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_array_output = _direct_comparison_array_output(left, right, out, 13)
        if direct_array_output is not None:
            return direct_array_output
        direct_scalar_output = _direct_float_scalar_arithmetic(left, right, out, 13)
        if direct_scalar_output is not None:
            return direct_scalar_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(left)
            or _output_fallback(
                out,
                _broadcast_shape(_operand_shape(left), _operand_shape(right)),
                BOOL,
                casting,
            )
        ):
            return _store_result(greater_equal(left, right), out, casting)

    return _binary(left, right, 13, out)


def divmod(left, right, out=None, *, casting="same_kind"):
    """Return floor quotients and remainders.

    `out` is a pair of arrays or None entries. Output arrays must be disjoint;
    `casting` controls result-to-output conversions. Broadcast outputs are
    permitted. Input overlaps use temporary storage when needed.
    """
    cdef nvarray first, second
    cdef tuple left_shape, right_shape, direct_shape, output_shape
    cdef object completed_first = None, completed
    if out is None and type(casting) is str and casting == "same_kind":
        return _divmod(left, right, None)
    if (
        type(left) is nvarray
        and type(right) is float
        and type(out) is tuple
        and len(out) == 2
        and type(casting) is str
        and casting == "same_kind"
    ):
        left_shape = (<nvarray>left)._shape
        if type(out[0]) is nvarray and type(out[1]) is nvarray:
            first, second = out[0], out[1]
            if (
                first._shape == second._shape == left_shape
                and first._storage.kind == second._storage.kind == FLOAT
            ):
                return _divmod(left, right, out)
        elif (out[0] is None or type(out[0]) is nvarray) and (
            out[1] is None or type(out[1]) is nvarray
        ):
            first, second = out[0], out[1]
            if (
                first is None
                or (first._shape == left_shape and first._storage.kind == FLOAT)
            ) and (
                second is None
                or (second._shape == left_shape and second._storage.kind == FLOAT)
            ):
                return _divmod(left, right, out)
    if casting != "same_kind":
        _check_input_casting(casting, left, right)
    _validate_casting(casting)
    if out is None:
        return _divmod(left, right, None)
    if not isinstance(out, tuple) or len(out) != 2:
        raise TypeError("divmod out must be a pair of arrays")
    left_shape, right_shape = _operand_shape(left), _operand_shape(right)
    direct_shape = (
        left_shape
        if left_shape == right_shape
        else _broadcast_shape(left_shape, right_shape)
    )
    direct_kind = FLOAT if _promoted_kind(left, right) == FLOAT else INT
    if (
        direct_shape
        and (
            out[0] is None
            or (
                type(out[0]) is nvarray
                and (<nvarray>out[0])._shape == direct_shape
                and (<nvarray>out[0])._storage.kind == direct_kind
            )
        )
        and (
            out[1] is None
            or (
                type(out[1]) is nvarray
                and (<nvarray>out[1])._shape == direct_shape
                and (<nvarray>out[1])._storage.kind == direct_kind
            )
        )
    ):
        first_output = (
            _new_array(direct_shape, direct_kind, False) if out[0] is None else out[0]
        )
        second_output = (
            _new_array(direct_shape, direct_kind, False) if out[1] is None else out[1]
        )
        return _divmod(left, right, (first_output, second_output))
    output_shape = direct_shape
    for destination in out:
        if destination is not None:
            output_shape = _broadcast_shape(
                output_shape, (<nvarray>_require_output(destination, False))._shape
            )
    for destination in out:
        if destination is not None and (<nvarray>destination)._shape != output_shape:
            raise ValueError("out arrays must have the common broadcast shape")
    results = _divmod(left, right, None)
    for result, destination in zip(results, out):
        if destination is not None:
            a = _as_array(result)
            _output_fallback(destination, a._shape, a._storage.kind, casting)
    if out[0] is not None and out[1] is not None:
        first, second = out
        if _output_arrays_overlap(first, second, first.size):
            raise ValueError("out arrays must not overlap")
    for index, (result, destination) in enumerate(zip(results, out)):
        if (
            destination is None
            and output_shape
            and _operand_shape(result) != output_shape
        ):
            completed = broadcast_to(result, output_shape).copy()
        else:
            completed = _store_result(result, destination, casting)
        if index == 0:
            completed_first = completed
    return completed_first, completed


_WHERE_MISSING = object()


def where(condition, x=_WHERE_MISSING, y=_WHERE_MISSING):
    """Select elements according to a condition.

    Select values from `x` wherever the condition is true and from `y`
    elsewhere. Both alternatives may be arrays or scalars and must broadcast
    with the condition. Supply both alternatives or omit both.

    With only a condition, return its nonzero coordinates.
    """
    cdef nvarray c, a, b, result, selected
    cdef tuple shape, coordinates
    cdef int kind
    cdef Py_ssize_t i, offset, size, astep, bstep, cstep, row, start
    cdef double scalar
    cdef double *source
    cdef double *target
    cdef unsigned char *mask
    cdef bint first, second, third
    cdef bint row_broadcast, column_broadcast
    cdef _BroadcastRows values, conditions
    if x is _WHERE_MISSING and y is _WHERE_MISSING:
        if type(condition) is nvarray and (<nvarray>condition)._dims[0] < 32:
            coordinates = _small_where_nonzero(<nvarray>condition)
            if coordinates is not None:
                return coordinates
        return nonzero(condition)
    if x is _WHERE_MISSING or y is _WHERE_MISSING:
        raise ValueError("either both or neither of x and y must be provided")
    if isinstance(condition, nvarray) and isinstance(x, nvarray) and type(y) is float:
        c, a = condition, x
        if (
            c._storage.kind == BOOL
            and a._storage.kind == FLOAT
            and c._shape == a._shape
        ):
            result = _new_array(a._shape, FLOAT, False)
            size = _array_size(a)
            if size:
                scalar = PyFloat_AS_DOUBLE(y)
                if _is_contiguous(c) and _is_contiguous(a):
                    _where_matching(
                        <double*>a._storage.data + a._offset,
                        &scalar,
                        <unsigned char*
                        >c._storage.data + c._offset,
                        <double*
                        >result._storage.data,
                        size,
                        1,
                        0,
                        1,
                    )
                else:
                    _broadcast_rows_init(&values, a, c, result, size)
                    for row in range(values.rows):
                        _where_matching(
                            <double*>a._storage.data + values.ai,
                            &scalar,
                            <unsigned char*
                            >c._storage.data + values.bi,
                            <double*
                            >result._storage.data + row * values.inner,
                            values.inner,
                            values.step_a,
                            0,
                            values.step_b,
                        )
                        _broadcast_rows_next(&values)
            return result
    if (
        isinstance(condition, nvarray)
        and isinstance(x, nvarray)
        and isinstance(y, nvarray)
    ):
        c, a, b = condition, x, y
        if (
            c._storage.kind == BOOL
            and a._storage.kind == b._storage.kind
            and a._ndim == 2
            and c._shape == a._shape
            and _is_contiguous(c)
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            row_broadcast = b._ndim == 1 and b._dims[0] == a._dims[1]
            column_broadcast = (
                b._ndim == 2 and b._dims[0] == a._dims[0] and b._dims[1] == 1
            )
            if row_broadcast or column_broadcast:
                size = _array_size(a)
                result = _new_array(a._shape, a._storage.kind, False)
                if size:
                    bstep = 1 if row_broadcast else 0
                    offset = 0 if row_broadcast else 1
                    if a._storage.kind == FLOAT:
                        _where_matching_2d(
                            <double*
                            >a._storage.data + a._offset,
                            <double*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >c._storage.data + c._offset,
                            <double*
                            >result._storage.data,
                            a._dims[0],
                            a._dims[1],
                            offset,
                            bstep,
                        )
                    elif a._storage.kind == INT:
                        _where_matching_2d(
                            <int64_t*
                            >a._storage.data + a._offset,
                            <int64_t*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >c._storage.data + c._offset,
                            <int64_t*
                            >result._storage.data,
                            a._dims[0],
                            a._dims[1],
                            offset,
                            bstep,
                        )
                    else:
                        _where_matching_2d(
                            <unsigned char*
                            >a._storage.data + a._offset,
                            <unsigned char*
                            >b._storage.data + b._offset,
                            <unsigned char*
                            >c._storage.data + c._offset,
                            <unsigned char*
                            >result._storage.data,
                            a._dims[0],
                            a._dims[1],
                            offset,
                            bstep,
                        )
                return result
        if (
            c._storage.kind == BOOL
            and a._storage.kind == b._storage.kind
            and a._ndim == 2
            and c._shape == a._shape == b._shape
        ):
            result = _new_array(a._shape, a._storage.kind, False)
            if (
                not NVARRAY_COMMON_KERNELS
                and a._dims[1] >= 16
                and (a._storage.kind != FLOAT or sizeof(double) == 8)
                and a._steps[1] not in (-1, 1)
                and 256 <= a._dims[0] * a._dims[1] <= 8192
                and c._steps[0] == a._dims[1]
                and c._steps[1] == 1
                and _paired_reversed_rows(a, b, a._dims[0])
            ):
                nvarray_where_mirrored_rows(
                    <unsigned char*
                    >a._storage.data + a._offset * _itemsize(a._storage.kind),
                    <unsigned char*
                    >c._storage.data + c._offset,
                    <unsigned char*
                    >result._storage.data,
                    a._dims[0],
                    a._dims[1],
                    a._steps[0],
                    a._steps[1],
                    a._storage.kind != BOOL,
                )
                return result
            if (
                (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
                and a._dims[0]
                and a._dims[1] >= 8
                and (
                    a._storage.kind == INT
                    or (a._storage.kind == FLOAT and sizeof(double) == 8)
                )
                and c._steps[1] == 1
                and a._steps[1] == b._steps[1]
                and (a._steps[1] == 1 or a._steps[1] == -1)
                and nvarray_where_packed_rows_64(
                    <char*
                    >a._storage.data + a._offset * 8,
                    <char*
                    >b._storage.data + b._offset * 8,
                    <unsigned char*
                    >c._storage.data + c._offset,
                    result._storage.data,
                    a._dims[0],
                    a._dims[1],
                    a._steps[0],
                    b._steps[0],
                    c._steps[0],
                    a._steps[1],
                )
            ):
                return result
            if a._dims[0] and a._dims[1]:
                for row in range(a._dims[0]):
                    if a._storage.kind == FLOAT:
                        _where_matching(
                            <double*
                            >a._storage.data + a._offset + row * a._steps[0],
                            <double*
                            >b._storage.data + b._offset + row * b._steps[0],
                            <unsigned char*
                            >c._storage.data + c._offset + row * c._steps[0],
                            <double*
                            >result._storage.data + row * a._dims[1],
                            a._dims[1],
                            a._steps[1],
                            b._steps[1],
                            c._steps[1],
                        )
                    elif a._storage.kind == INT:
                        _where_matching(
                            <int64_t*
                            >a._storage.data + a._offset + row * a._steps[0],
                            <int64_t*
                            >b._storage.data + b._offset + row * b._steps[0],
                            <unsigned char*
                            >c._storage.data + c._offset + row * c._steps[0],
                            <int64_t*
                            >result._storage.data + row * a._dims[1],
                            a._dims[1],
                            a._steps[1],
                            b._steps[1],
                            c._steps[1],
                        )
                    else:
                        _where_matching(
                            <unsigned char*
                            >a._storage.data + a._offset + row * a._steps[0],
                            <unsigned char*
                            >b._storage.data + b._offset + row * b._steps[0],
                            <unsigned char*
                            >c._storage.data + c._offset + row * c._steps[0],
                            <unsigned char*
                            >result._storage.data + row * a._dims[1],
                            a._dims[1],
                            a._steps[1],
                            b._steps[1],
                            c._steps[1],
                        )
            return result
    c = _as_array(condition)
    a = _as_array(x)
    b = _as_array(y)
    shape = _broadcast_shape(_broadcast_shape(c._shape, a._shape), b._shape)
    kind = (
        FLOAT
        if a._storage.kind == FLOAT or b._storage.kind == FLOAT
        else (BOOL if a._storage.kind == BOOL and b._storage.kind == BOOL else INT)
    )
    result = _new_array(shape, kind, False)
    if (
        c._storage.kind == BOOL
        and kind == FLOAT
        and a._storage.kind == FLOAT
        and a._shape == shape
        and a._ndim >= 2
        and a._dims[a._ndim - 1] == 3
        and c._dims[c._ndim - 1] == 3
        and _array_size(c) == 3
        and _array_size(b) == 1
        and _is_contiguous(a)
        and _is_contiguous(c)
    ):
        size = _array_size(a)
        if size:
            source = <double*>a._storage.data + a._offset
            target = <double*>result._storage.data
            mask = <unsigned char*>c._storage.data + c._offset
            first, second, third = mask[0] != 0, mask[1] != 0, mask[2] != 0
            if first and second and third:
                memcpy(target, source, size * sizeof(double))
            else:
                scalar = _read_double(b._storage, b._offset)
                for i in range(0, size, 3):
                    target[i] = source[i] if first else scalar
                    target[i + 1] = source[i + 1] if second else scalar
                    target[i + 2] = source[i + 2] if third else scalar
        return result
    if (
        c._storage.kind == BOOL
        and a._storage.kind == b._storage.kind
        and (c._shape == shape or _array_size(c) == 1)
        and (a._shape == shape or _array_size(a) == 1)
        and (b._shape == shape or _array_size(b) == 1)
        and _is_contiguous(c)
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        size = _shape_size(shape)
        astep = 1 if a._shape == shape else 0
        bstep = 1 if b._shape == shape else 0
        cstep = 1 if c._shape == shape else 0
        if size:
            if kind == FLOAT:
                _where_matching(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >b._storage.data + b._offset,
                    <unsigned char*
                    >c._storage.data + c._offset,
                    <double*
                    >result._storage.data,
                    size,
                    astep,
                    bstep,
                    cstep,
                )
            elif kind == INT:
                _where_matching(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    <unsigned char*
                    >c._storage.data + c._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    astep,
                    bstep,
                    cstep,
                )
            else:
                _where_matching(
                    <unsigned char*
                    >a._storage.data + a._offset,
                    <unsigned char*
                    >b._storage.data + b._offset,
                    <unsigned char*
                    >c._storage.data + c._offset,
                    <unsigned char*
                    >result._storage.data,
                    size,
                    astep,
                    bstep,
                    cstep,
                )
        return _scalar_result(
            result,
            _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
        )
    if _where_repeated_mask(c, a, b, result):
        return result
    if c._storage.kind == BOOL and a._storage.kind == b._storage.kind:
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            if kind == FLOAT:
                _where_matching(
                    <double*
                    >a._storage.data + values.ai,
                    <double*
                    >b._storage.data + values.bi,
                    <unsigned char*
                    >c._storage.data + conditions.ai,
                    <double*
                    >result._storage.data + row * values.inner,
                    values.inner,
                    values.step_a,
                    values.step_b,
                    conditions.step_a,
                )
            elif kind == INT:
                _where_matching(
                    <int64_t*
                    >a._storage.data + values.ai,
                    <int64_t*
                    >b._storage.data + values.bi,
                    <unsigned char*
                    >c._storage.data + conditions.ai,
                    <int64_t*
                    >result._storage.data + row * values.inner,
                    values.inner,
                    values.step_a,
                    values.step_b,
                    conditions.step_a,
                )
            else:
                _where_matching(
                    <unsigned char*
                    >a._storage.data + values.ai,
                    <unsigned char*
                    >b._storage.data + values.bi,
                    <unsigned char*
                    >c._storage.data + conditions.ai,
                    <unsigned char*
                    >result._storage.data + row * values.inner,
                    values.inner,
                    values.step_a,
                    values.step_b,
                    conditions.step_a,
                )
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result,
            _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
        )
    if sizeof(double) == sizeof(int64_t) and a._storage.kind != b._storage.kind:
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            start = nvarray_where_mixed_64(
                <char*
                >a._storage.data + values.ai * _itemsize(a._storage.kind),
                <char*
                >b._storage.data + values.bi * _itemsize(b._storage.kind),
                <char*
                >c._storage.data + conditions.ai * _itemsize(c._storage.kind),
                <char*
                >result._storage.data + row * values.inner * sizeof(int64_t),
                values.inner,
                values.step_a,
                values.step_b,
                conditions.step_a,
                a._storage.kind == BOOL,
                b._storage.kind == BOOL,
                kind == FLOAT,
                a._storage.kind == FLOAT,
                c._storage.kind == BOOL,
                c._storage.kind == FLOAT,
            )
            for i in range(start, values.inner):
                if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                    selected, offset = a, values.ai + i * values.step_a
                else:
                    selected, offset = b, values.bi + i * values.step_b
                if kind == FLOAT:
                    _write_double(
                        result._storage,
                        row * values.inner + i,
                        _read_double(selected._storage, offset),
                    )
                else:
                    _write_int(
                        result._storage,
                        row * values.inner + i,
                        _read_int(selected._storage, offset),
                    )
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result,
            _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
        )
    if (
        c._storage.kind in (FLOAT, INT)
        and sizeof(double) == sizeof(int64_t)
        and a._storage.kind == b._storage.kind
        and a._storage.kind in (FLOAT, INT)
    ):
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            start = nvarray_where_numeric_condition_64(
                <char*
                >a._storage.data + values.ai * sizeof(int64_t),
                <char*
                >b._storage.data + values.bi * sizeof(int64_t),
                <char*
                >c._storage.data + conditions.ai * sizeof(int64_t),
                <char*
                >result._storage.data + row * values.inner * sizeof(int64_t),
                values.inner,
                values.step_a,
                values.step_b,
                conditions.step_a,
                c._storage.kind == FLOAT,
            )
            for i in range(start, values.inner):
                if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                    selected, offset = a, values.ai + i * values.step_a
                else:
                    selected, offset = b, values.bi + i * values.step_b
                if kind == FLOAT:
                    _write_double(
                        result._storage,
                        row * values.inner + i,
                        _read_double(selected._storage, offset),
                    )
                else:
                    _write_int(
                        result._storage,
                        row * values.inner + i,
                        _read_int(selected._storage, offset),
                    )
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result,
            _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
        )
    if (
        c._storage.kind in (FLOAT, INT)
        and a._storage.kind == b._storage.kind == BOOL
        and sizeof(double) == sizeof(int64_t)
    ):
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            nvarray_where_numeric_condition_bool(
                <unsigned char*
                >a._storage.data + values.ai,
                <unsigned char*
                >b._storage.data + values.bi,
                <char*
                >c._storage.data + conditions.ai * sizeof(int64_t),
                <unsigned char*
                >result._storage.data + row * values.inner,
                values.inner,
                values.step_a,
                values.step_b,
                conditions.step_a,
                c._storage.kind == FLOAT,
            )
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result,
            _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
        )
    size = _shape_size(shape)
    _broadcast_rows_init(&values, a, b, result, size)
    _broadcast_rows_init(&conditions, c, a, result, size)
    for row in range(values.rows):
        for i in range(values.inner):
            if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                selected = a
                offset = values.ai + i * values.step_a
            else:
                selected = b
                offset = values.bi + i * values.step_b
            if kind == FLOAT:
                _write_double(
                    result._storage,
                    row * values.inner + i,
                    _read_double(selected._storage, offset),
                )
            else:
                _write_int(
                    result._storage,
                    row * values.inner + i,
                    _read_int(selected._storage, offset),
                )
        _broadcast_rows_next(&values)
        _broadcast_rows_next(&conditions)
    return _scalar_result(
        result,
        _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
    )


ctypedef fused _clip_bound_type:
    double
    int64_t


cdef inline _clip_bound_type _clip_select(
    _clip_bound_type x, _clip_bound_type y, int op, uint64_t *signaling
) noexcept:
    cdef uint64_t left, right, selected
    if _clip_bound_type is double:
        if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
            # Mask unordered operands before comparing. Preserve the original
            # input NaN and select the bound on a tie or a NaN bound.
            memcpy(&left, &x, sizeof(left))
            memcpy(&right, &y, sizeof(right))
            selected = _quiet_extreme_bits(left, right, op, signaling)
            memcpy(&x, &selected, sizeof(x))
            return x
        if c_isnan(x):
            return x
    if op == 0:
        return x if x > y else y
    return x if x < y else y


cdef uint64_t _clip_nan_row(
    double *source,
    double *lower,
    double *upper,
    double *target,
    Py_ssize_t size,
    Py_ssize_t width,
) noexcept:
    # With no NaN in the input, an unordered column always selects
    # the first NaN bound. Keep that payload out of packed comparisons.
    cdef double lows[512]
    cdef double highs[512]
    cdef uint64_t payload[512]
    cdef Py_ssize_t i, pos
    cdef uint64_t signaling = 0
    memcpy(lows, lower, width * sizeof(double))
    memcpy(highs, upper, width * sizeof(double))
    for i in range(width):
        if _float_magnitude_bits(lower[i]) > <uint64_t>0x7FF0000000000000:
            memcpy(payload + i, lower + i, sizeof(uint64_t))
        elif _float_magnitude_bits(upper[i]) > <uint64_t>0x7FF0000000000000:
            memcpy(payload + i, upper + i, sizeof(uint64_t))
        else:
            payload[i] = 0
            continue
        lows[i] = highs[i] = 0.0
        signaling |= (payload[i] & <uint64_t>0x0008000000000000) == 0
    nvarray_clip_repeated_row(source, lows, highs, target, size, width)
    for i in range(width):
        if payload[i] != 0:
            pos = i
            while pos < size:
                memcpy(target + pos, payload + i, sizeof(uint64_t))
                pos += width
    return signaling


cdef bint _clip_dense_view(
    nvarray a,
    double *target,
    double *low,
    double *high,
    Py_ssize_t width,
    Py_ssize_t size,
) noexcept:
    # For a dense flipped matrix the physical span is a single interval.
    # Inspect it once, then apply the bounds in logical column order.
    cdef Py_ssize_t rows, cols, row, i, row_step, step, offset
    cdef double *source
    cdef double x, y
    if a._ndim != 2 or size < 64:
        return False
    rows = a._dims[0]
    cols = a._dims[1]
    row_step = a._steps[0]
    step = a._steps[1]
    if step not in (-1, 1) or row_step not in (-cols, cols):
        return False
    if (
        not _nonzero_divisors(low, width)
        or not _nonzero_divisors(high, width)
        or nvarray_extreme_has_special(low, width)
        or nvarray_extreme_has_special(high, width)
    ):
        return False
    source = <double*>a._storage.data + a._offset
    offset = 0
    if step < 0:
        offset -= cols - 1
    if row_step < 0:
        offset -= size - cols
    if nvarray_extreme_has_special(source + offset, size):
        return False
    if width == 1:
        for row in range(rows):
            for i in range(cols):
                x = source[row * row_step + i * step]
                y = low[0] if x < low[0] else x
                target[row * cols + i] = high[0] if y > high[0] else y
    else:
        for row in range(rows):
            for i in range(cols):
                x = source[row * row_step + i * step]
                y = low[i] if x < low[i] else x
                target[row * cols + i] = high[i] if y > high[i] else y
    return True


cdef void _strided_clip_scalar(
    double *source,
    double *target,
    Py_ssize_t size,
    Py_ssize_t step,
    double low,
    double high,
    bint has_low,
    bint has_high,
    uint64_t *signaling,
) noexcept:
    cdef Py_ssize_t i
    cdef double x
    cdef uint64_t bits, mag, nan, mask, bound, converted
    cdef uint64_t raised = 0
    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        if has_low and _float_magnitude_bits(low) > <uint64_t>0x7FF0000000000000:
            memcpy(&bound, &low, sizeof(bound))
        elif has_high and _float_magnitude_bits(high) > <uint64_t>0x7FF0000000000000:
            memcpy(&bound, &high, sizeof(bound))
        else:
            # Mask the input once for both comparisons. Absent bounds
            # can only select the identical infinity.
            if not has_low:
                low = -INFINITY
            if not has_high:
                high = INFINITY
            for i in range(size):
                memcpy(&bits, source + i * step, sizeof(bits))
                mag = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
                nan = mag > <uint64_t>0x7FF0000000000000
                mask = <uint64_t>0 - nan
                raised |= nan & ((mag & <uint64_t>0x0008000000000000) == 0)
                converted = bits & ~mask
                memcpy(&x, &converted, sizeof(x))
                x = low if x <= low else x
                x = high if x >= high else x
                memcpy(&converted, &x, sizeof(x))
                converted = (converted & ~mask) | (bits & mask)
                memcpy(target + i, &converted, sizeof(converted))
            signaling[0] |= raised
            return
        # For a NaN bound the input wins only if it is already NaN.
        for i in range(size):
            memcpy(&bits, source + i * step, sizeof(bits))
            mag = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
            mask = <uint64_t>0 - <uint64_t>(mag > <uint64_t>0x7FF0000000000000)
            converted = (bits & mask) | (bound & ~mask)
            raised |= (converted & <uint64_t>0x0008000000000000) == 0
            memcpy(target + i, &converted, sizeof(converted))
        signaling[0] |= raised
        return
    if has_low and has_high:
        for i in range(size):
            x = source[i * step]
            x = _clip_select(x, low, 0, signaling)
            target[i] = _clip_select(x, high, 1, signaling)
    elif has_low:
        for i in range(size):
            x = source[i * step]
            target[i] = _clip_select(x, low, 0, signaling)
    else:
        for i in range(size):
            x = source[i * step]
            target[i] = _clip_select(x, high, 1, signaling)


cdef void _strided_clip_integer(
    _bitwise_type *source,
    _bitwise_result_type *target,
    Py_ssize_t size,
    Py_ssize_t step,
    int64_t low,
    int64_t high,
    bint has_low,
    bint has_high,
) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x
    if has_low and has_high:
        for i in range(size):
            x = _numeric_value(source[i * step])
            x = x if x > low else low
            target[i] = x if x < high else high
    elif has_low:
        for i in range(size):
            x = _numeric_value(source[i * step])
            target[i] = x if x > low else low
    else:
        for i in range(size):
            x = _numeric_value(source[i * step])
            target[i] = x if x < high else high


cdef void _strided_clip_bounds(
    _clip_bound_type *source,
    _clip_bound_type *lower,
    _clip_bound_type *upper,
    _clip_bound_type *target,
    Py_ssize_t size,
    Py_ssize_t astep,
    Py_ssize_t lstep,
    Py_ssize_t ustep,
    uint64_t *signaling,
) noexcept:
    cdef Py_ssize_t i
    cdef _clip_bound_type x, y
    if lower != NULL and upper != NULL:
        for i in range(size):
            x = source[i * astep]
            y = lower[i * lstep]
            x = _clip_select(x, y, 0, signaling)
            y = upper[i * ustep]
            target[i] = _clip_select(x, y, 1, signaling)
    elif lower != NULL:
        for i in range(size):
            x = source[i * astep]
            y = lower[i * lstep]
            target[i] = _clip_select(x, y, 0, signaling)
    else:
        for i in range(size):
            x = source[i * astep]
            y = upper[i * ustep]
            target[i] = _clip_select(x, y, 1, signaling)


cdef nvarray _direct_float_clip_output(nvarray a, double low, double high, object out):
    cdef nvarray output = _direct_unary_destination(a, out, FLOAT)
    cdef Py_ssize_t size, i
    cdef double *source
    cdef double *target
    cdef double y
    if output is None:
        return None
    size = _array_size(a)
    source = <double*>a._storage.data + a._offset
    if (
        not size
        or low == 0.0
        or high == 0.0
        or nvarray_extreme_has_special(&low, 1)
        or nvarray_extreme_has_special(&high, 1)
        or nvarray_extreme_has_special(source, size)
    ):
        return None
    target = <double*>output._storage.data + output._offset
    for i in range(size):
        y = source[i]
        y = low if y < low else y
        target[i] = high if y > high else y
    return output


def clip(
    value,
    minimum_value=_ARG_MISSING,
    maximum_value=_ARG_MISSING,
    out=None,
    *,
    min=_ARG_MISSING,
    max=_ARG_MISSING,
    casting="same_kind",
):
    """Limit elements to specified bounds.

    `min` and `max` are keyword synonyms for the lower and upper bounds.
    Supplying both spellings for a bound raises TypeError. None omits a bound.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    if (
        NVARRAY_IEEE_BINARY64
        and out is not None
        and type(casting) is str
        and casting == "same_kind"
        and type(value) is nvarray
        and (<nvarray>value)._storage.kind == FLOAT
        and type(minimum_value) is float
        and type(maximum_value) is float
        and min is _ARG_MISSING
        and max is _ARG_MISSING
    ):
        direct_clip = _direct_float_clip_output(
            value, minimum_value, maximum_value, out
        )
        if direct_clip is not None:
            return direct_clip
    if out is not None:
        return _store_result(
            clip(value, minimum_value, maximum_value, min=min, max=max), out, casting
        )

    cdef nvarray a, lower = None, upper = None, result
    cdef tuple shape
    cdef int middle_kind, kind, lower_kind = BOOL, upper_kind = BOOL
    cdef Py_ssize_t i, size, inner, row, offset, step
    cdef double x = 0.0, y, low = 0.0, high = 0.0
    cdef int64_t low_int = 0, high_int = 0
    cdef bint lower_scalar = False, upper_scalar = False
    cdef bint scalar_output
    cdef volatile bint input_nan  # Keep NaNs out of speculative vector comparisons.
    cdef double *source
    cdef double *target
    cdef double *lower_data
    cdef double *upper_data
    cdef int64_t *int_target
    cdef int64_t *int_lower
    cdef int64_t *int_upper
    cdef Py_ssize_t lower_step, upper_step
    cdef int64_t ix = 0, iy
    cdef _BroadcastRows lower_rows, upper_rows
    cdef nvarray lower_source, upper_source
    cdef uint64_t bits, low_bits, safe_bits, result_bits, nan_bit, nan_mask, signaling = 0
    if min is not _ARG_MISSING:
        if minimum_value is not _ARG_MISSING:
            raise TypeError("minimum_value and min cannot both be supplied")
        minimum_value = min
    if max is not _ARG_MISSING:
        if maximum_value is not _ARG_MISSING:
            raise TypeError("maximum_value and max cannot both be supplied")
        maximum_value = max
    if minimum_value is _ARG_MISSING:
        minimum_value = None
    if maximum_value is _ARG_MISSING:
        maximum_value = None
    if minimum_value is None and maximum_value is None:
        raise ValueError("at least one clip bound is required")
    scalar_output = (
        _is_scalar_input(value)
        and (minimum_value is None or _is_scalar_input(minimum_value))
        and (maximum_value is None or _is_scalar_input(maximum_value))
    )
    a = _as_array(value)
    shape = a._shape
    middle_kind = a._storage.kind
    if minimum_value is not None:
        if type(minimum_value) is float:
            lower_scalar = True
            lower_kind = FLOAT
            low = PyFloat_AsDouble(minimum_value)
        elif type(minimum_value) is int:
            lower_scalar = True
            lower_kind = INT
            low_int = PyLong_AsLongLong(minimum_value)
        elif type(minimum_value) is bool:
            lower_scalar = True
            low_int = minimum_value is True
        else:
            lower = _as_array(minimum_value)
            lower_kind = lower._storage.kind
            shape = _broadcast_shape(shape, lower._shape)
        if middle_kind == FLOAT or lower_kind == FLOAT:
            middle_kind = FLOAT
        elif middle_kind != BOOL or lower_kind != BOOL:
            middle_kind = INT
    kind = middle_kind
    if maximum_value is not None:
        if type(maximum_value) is float:
            upper_scalar = True
            upper_kind = FLOAT
            high = PyFloat_AsDouble(maximum_value)
        elif type(maximum_value) is int:
            upper_scalar = True
            upper_kind = INT
            high_int = PyLong_AsLongLong(maximum_value)
        elif type(maximum_value) is bool:
            upper_scalar = True
            high_int = maximum_value is True
        else:
            upper = _as_array(maximum_value)
            upper_kind = upper._storage.kind
            shape = _broadcast_shape(shape, upper._shape)
        if kind == FLOAT or upper_kind == FLOAT:
            kind = FLOAT
        elif kind != BOOL or upper_kind != BOOL:
            kind = INT
    result = _new_array(shape, kind, False)
    size = _shape_size(shape)
    if not size:
        return _scalar_result(result, scalar_output)
    if (
        a._storage.kind == FLOAT
        and _is_contiguous(a)
        and (minimum_value is None or lower_scalar or _array_size(lower) == 1)
        and (maximum_value is None or upper_scalar or _array_size(upper) == 1)
    ):
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data
        if minimum_value is not None:
            if not lower_scalar:
                low = _read_double(lower._storage, lower._offset)
            elif lower_kind != FLOAT:
                low = <double>low_int
        if maximum_value is not None:
            if not upper_scalar:
                high = _read_double(upper._storage, upper._offset)
            elif upper_kind != FLOAT:
                high = <double>high_int
        if (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and minimum_value is not None
            and maximum_value is not None
            and not c_isnan(low)
            and not c_isnan(high)
        ):
            # A NaN-free scan permits a clean vectorizable clip loop.
            bits = 0
            inner = nvarray_contains_nan_neon(source, size)
            if (
                inner == 0
                and size >= 16
                and low != 0.0
                and high != 0.0
                and not nvarray_extreme_has_special(&low, 1)
                and not nvarray_extreme_has_special(&high, 1)
                and not nvarray_extreme_has_special(source, size)
            ):
                # With nonzero bounds, equal values need no signed-zero tie handling.
                for i in range(size):
                    y = source[i]
                    y = low if y < low else y
                    target[i] = high if y > high else y
                return _scalar_result(result, scalar_output)
            if inner >= 0:
                for i in range(inner, size):
                    memcpy(&low_bits, source + i, sizeof(low_bits))
                    bits |= <uint64_t>(
                        (low_bits & <uint64_t>0x7FFFFFFFFFFFFFFF)
                        >
                        <uint64_t
                        >0x7FF0000000000000
                    )
                if not bits:
                    inner = nvarray_clip_scalar_neon(source, target, size, low, high)
                    for i in range(inner, size):
                        target[i] = c_fmin(c_fmax(source[i], low), high)
                    return _scalar_result(result, scalar_output)
            # Mask NaNs before comparisons and restore their original bits afterward.
            memcpy(&low_bits, &low, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
                )
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & ((bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = low if y <= low else y
                y = high if y >= high else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
        elif (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and minimum_value is not None
            and maximum_value is None
            and not c_isnan(low)
        ):
            memcpy(&low_bits, &low, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
                )
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & ((bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = low if y <= low else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
        elif (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and minimum_value is None
            and maximum_value is not None
            and not c_isnan(high)
        ):
            memcpy(&low_bits, &high, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
                )
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & ((bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = high if y >= high else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
        elif (
            minimum_value is not None
            and maximum_value is not None
            and not c_isnan(low)
            and not c_isnan(high)
        ):
            for i in range(size):
                x = source[i]
                input_nan = c_isnan(x)
                y = low if input_nan else x
                y = low if y <= low else y
                y = high if y >= high else y
                target[i] = x if input_nan else y
        else:
            _strided_clip_scalar(
                source,
                target,
                size,
                1,
                low,
                high,
                minimum_value is not None,
                maximum_value is not None,
                &signaling,
            )
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return _scalar_result(result, scalar_output)
    if (
        a._storage.kind == FLOAT
        and (minimum_value is None or lower_scalar)
        and (maximum_value is None or upper_scalar)
    ):
        if minimum_value is not None and lower_kind != FLOAT:
            low = <double>low_int
        if maximum_value is not None and upper_kind != FLOAT:
            high = <double>high_int
        inner = a._dims[a._ndim - 1]
        step = a._steps[a._ndim - 1]
        target = <double*>result._storage.data
        if (
            NVARRAY_IEEE_BINARY64
            and minimum_value is not None
            and maximum_value is not None
            and _clip_dense_view(a, target, &low, &high, 1, size)
        ):
            return _scalar_result(result, scalar_output)
        for row in range(size // inner):
            offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
            _strided_clip_scalar(
                <double*>a._storage.data + offset,
                target + row * inner,
                inner,
                step,
                low,
                high,
                minimum_value is not None,
                maximum_value is not None,
                &signaling,
            )
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return _scalar_result(result, scalar_output)
    if (
        a._storage.kind != FLOAT
        and kind != FLOAT
        and (minimum_value is None or lower_scalar)
        and (maximum_value is None or upper_scalar)
    ):
        inner = a._dims[a._ndim - 1]
        step = a._steps[a._ndim - 1]
        for row in range(size // inner):
            offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
            if a._storage.kind == INT:
                _strided_clip_integer(
                    <int64_t*
                    >a._storage.data + offset,
                    <int64_t*
                    >result._storage.data + row * inner,
                    inner,
                    step,
                    low_int,
                    high_int,
                    minimum_value is not None,
                    maximum_value is not None,
                )
            elif kind == INT:
                _strided_clip_integer(
                    <unsigned char*
                    >a._storage.data + offset,
                    <int64_t*
                    >result._storage.data + row * inner,
                    inner,
                    step,
                    low_int,
                    high_int,
                    minimum_value is not None,
                    maximum_value is not None,
                )
            else:
                _strided_clip_integer(
                    <unsigned char*
                    >a._storage.data + offset,
                    <unsigned char*
                    >result._storage.data + row * inner,
                    inner,
                    step,
                    low_int,
                    high_int,
                    minimum_value is not None,
                    maximum_value is not None,
                )
        return _scalar_result(result, scalar_output)
    if (
        a._storage.kind == INT
        and kind == INT
        and (lower is None or lower_kind == INT)
        and (upper is None or upper_kind == INT)
    ):
        lower_source = lower if lower is not None else a
        upper_source = upper if upper is not None else a
        _broadcast_rows_init(&lower_rows, a, lower_source, result, size)
        _broadcast_rows_init(&upper_rows, a, upper_source, result, size)
        int_target = <int64_t*>result._storage.data
        for row in range(lower_rows.rows):
            int_lower = NULL
            int_upper = NULL
            lower_step = upper_step = 0
            if lower is not None:
                int_lower = <int64_t*>lower._storage.data + lower_rows.bi
                lower_step = lower_rows.step_b
            elif lower_scalar:
                int_lower = &low_int
            if upper is not None:
                int_upper = <int64_t*>upper._storage.data + upper_rows.bi
                upper_step = upper_rows.step_b
            elif upper_scalar:
                int_upper = &high_int
            _strided_clip_bounds(
                <int64_t*>a._storage.data + lower_rows.ai,
                int_lower,
                int_upper,
                int_target,
                lower_rows.inner,
                lower_rows.step_a,
                lower_step,
                upper_step,
                &signaling,
            )
            int_target += lower_rows.inner
            if row + 1 < lower_rows.rows:
                _broadcast_rows_next(&lower_rows)
                _broadcast_rows_next(&upper_rows)
        return _scalar_result(result, scalar_output)
    if a._storage.kind == FLOAT:
        if (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and size >= 512
            and result._ndim >= 2
            and a._shape == shape
            and lower is not None
            and upper is not None
            and lower_kind == FLOAT
            and upper_kind == FLOAT
            and 1 < result._dims[result._ndim - 1] <= 512
            and _array_size(lower)
            == _array_size(upper)
            == result._dims[result._ndim - 1]
            and lower._dims[lower._ndim - 1] == result._dims[result._ndim - 1]
            and upper._dims[upper._ndim - 1] == result._dims[result._ndim - 1]
            and _is_contiguous(lower)
            and _is_contiguous(upper)
        ):
            inner = result._dims[result._ndim - 1]
            source = <double*>a._storage.data + a._offset
            lower_data = <double*>lower._storage.data + lower._offset
            upper_data = <double*>upper._storage.data + upper._offset
            if not _is_contiguous(a):
                if _clip_dense_view(
                    a, <double*>result._storage.data,
                    lower_data,
                    upper_data,
                    inner,
                    size,
                ):
                    return _scalar_result(result, scalar_output)
            elif (
                not _contains_nan(source, size)
                and _nonzero_divisors(lower_data, inner)
                and _nonzero_divisors(upper_data, inner)
            ):
                if _contains_nan(lower_data, inner) or _contains_nan(upper_data, inner):
                    signaling = _clip_nan_row(
                        source,
                        lower_data,
                        upper_data, <double*>result._storage.data,
                        size,
                        inner,
                    )
                    if signaling and feraiseexcept(FE_INVALID) != 0:
                        raise RuntimeError(
                            "could not raise floating-point invalid exception"
                        )
                else:
                    nvarray_clip_repeated_row(
                        source,
                        lower_data,
                        upper_data, <double*>result._storage.data,
                        size,
                        inner,
                    )
                return _scalar_result(result, scalar_output)
        lower_source = lower if lower is not None else a
        upper_source = upper if upper is not None else a
        _broadcast_rows_init(&lower_rows, a, lower_source, result, size)
        _broadcast_rows_init(&upper_rows, a, upper_source, result, size)
        target = <double*>result._storage.data
        if (lower is None or lower._storage.kind == FLOAT) and (
            upper is None or upper._storage.kind == FLOAT
        ):
            if minimum_value is not None and lower_scalar and lower_kind != FLOAT:
                low = <double>low_int
            if maximum_value is not None and upper_scalar and upper_kind != FLOAT:
                high = <double>high_int
            for row in range(lower_rows.rows):
                source = <double*>a._storage.data + lower_rows.ai
                lower_data = NULL
                upper_data = NULL
                lower_step = upper_step = 0
                if minimum_value is not None:
                    if lower_scalar:
                        lower_data = &low
                    else:
                        lower_data = <double*>lower._storage.data + lower_rows.bi
                        lower_step = lower_rows.step_b
                if maximum_value is not None:
                    if upper_scalar:
                        upper_data = &high
                    else:
                        upper_data = <double*>upper._storage.data + upper_rows.bi
                        upper_step = upper_rows.step_b
                _strided_clip_bounds(
                    source,
                    lower_data,
                    upper_data,
                    target + row * lower_rows.inner,
                    lower_rows.inner,
                    lower_rows.step_a,
                    lower_step,
                    upper_step,
                    &signaling,
                )
                _broadcast_rows_next(&lower_rows)
                _broadcast_rows_next(&upper_rows)
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
            return _scalar_result(result, scalar_output)
        for row in range(lower_rows.rows):
            source = <double*>a._storage.data + lower_rows.ai
            for i in range(lower_rows.inner):
                x = source[i * lower_rows.step_a]
                if minimum_value is not None:
                    if lower_scalar:
                        y = low if lower_kind == FLOAT else <double>low_int
                    else:
                        y = _read_double(
                            lower._storage, lower_rows.bi + i * lower_rows.step_b
                        )
                    x = _clip_select(x, y, 0, &signaling)
                if maximum_value is not None:
                    if upper_scalar:
                        y = high if upper_kind == FLOAT else <double>high_int
                    else:
                        y = _read_double(
                            upper._storage, upper_rows.bi + i * upper_rows.step_b
                        )
                    x = _clip_select(x, y, 1, &signaling)
                target[row * lower_rows.inner + i] = x
            _broadcast_rows_next(&lower_rows)
            _broadcast_rows_next(&upper_rows)
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return _scalar_result(result, scalar_output)
    for i in range(size):
        if a._storage.kind == FLOAT:
            x = _read_double(a._storage, _fast_broadcast_offset(a, result, i))
        else:
            ix = _read_int(a._storage, _fast_broadcast_offset(a, result, i))
        if minimum_value is not None:
            if middle_kind == FLOAT:
                if a._storage.kind != FLOAT:
                    x = <double>ix
                if lower_scalar:
                    y = low if lower_kind == FLOAT else <double>low_int
                else:
                    y = _read_double(
                        lower._storage, _fast_broadcast_offset(lower, result, i)
                    )
                x = _clip_select(x, y, 0, &signaling)
            else:
                if lower_scalar:
                    iy = low_int
                else:
                    iy = _read_int(
                        lower._storage, _fast_broadcast_offset(lower, result, i)
                    )
                ix = ix if ix > iy else iy
        if maximum_value is not None:
            if kind == FLOAT:
                if middle_kind != FLOAT:
                    x = <double>ix
                if upper_scalar:
                    y = high if upper_kind == FLOAT else <double>high_int
                else:
                    y = _read_double(
                        upper._storage, _fast_broadcast_offset(upper, result, i)
                    )
                x = _clip_select(x, y, 1, &signaling)
            else:
                if upper_scalar:
                    iy = high_int
                else:
                    iy = _read_int(
                        upper._storage, _fast_broadcast_offset(upper, result, i)
                    )
                ix = ix if ix < iy else iy
        if kind == FLOAT:
            _write_double(result._storage, i, x)
        else:
            _write_int(result._storage, i, ix)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return result

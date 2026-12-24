cdef bint _is_reversed_contiguous_unary(nvarray a) noexcept:
    cdef Py_ssize_t axis, expected_step = -1
    for axis in range(a._ndim - 1, -1, -1):
        if a._dims[axis] > 1 and a._steps[axis] != expected_step:
            return False
        expected_step *= a._dims[axis]
    return True


cdef inline double _libm_unary_value(double x, int op) noexcept:
    if op == 0:
        return c_log(x)
    if op == 1:
        return c_log10(x)
    if op == 2:
        return c_log2(x)
    if op == 3:
        return c_log1p(x)
    if op == 4:
        return c_exp(x)
    if op == 5:
        return c_expm1(x)
    if op == 6:
        return c_asin(x)
    if op == 7:
        return c_asinh(x)
    if op == 8:
        return c_atan(x)
    if op == 9:
        return c_sinh(x)
    return nvarray_libm_trunc(x)


cdef void _strided_libm_unary(
    _comparison_type *source, double *target, Py_ssize_t size, Py_ssize_t step, int op
) noexcept:
    cdef Py_ssize_t i = 0
    if _comparison_type is double:
        if op == 10 and step == -1:
            i = nvarray_directed_round_neon(source, target, size, step, op)
        elif NVARRAY_MSVC_X64 and step == 1:
            if op == 0:
                _grouped_scalar_libm(source, target, size, c_log)
                return
            if op == 1:
                _grouped_scalar_libm(source, target, size, c_log10)
                return
            if op == 2:
                _grouped_scalar_libm(source, target, size, c_log2)
                return
            if op == 3:
                _grouped_scalar_libm(source, target, size, c_log1p)
                return
            if op == 4:
                _grouped_scalar_libm(source, target, size, c_exp)
                return
            if op == 5:
                _grouped_scalar_libm(source, target, size, c_expm1)
                return
            if op == 6:
                _grouped_scalar_libm(source, target, size, c_asin)
                return
            if op == 7:
                _grouped_scalar_libm(source, target, size, c_asinh)
                return
            if op == 8:
                _grouped_scalar_libm(source, target, size, c_atan)
                return
            if op == 9:
                _grouped_scalar_libm(source, target, size, c_sinh)
                return
    if op == 0:
        for i in range(size):
            target[i] = c_log(<double>_numeric_value(source[i * step]))
    elif op == 1:
        for i in range(size):
            target[i] = c_log10(<double>_numeric_value(source[i * step]))
    elif op == 2:
        for i in range(size):
            target[i] = c_log2(<double>_numeric_value(source[i * step]))
    elif op == 3:
        for i in range(size):
            target[i] = c_log1p(<double>_numeric_value(source[i * step]))
    elif op == 4:
        for i in range(size):
            target[i] = c_exp(<double>_numeric_value(source[i * step]))
    elif op == 5:
        for i in range(size):
            target[i] = c_expm1(<double>_numeric_value(source[i * step]))
    elif op == 6:
        for i in range(size):
            target[i] = c_asin(<double>_numeric_value(source[i * step]))
    elif op == 7:
        for i in range(size):
            target[i] = c_asinh(<double>_numeric_value(source[i * step]))
    elif op == 8:
        for i in range(size):
            target[i] = c_atan(<double>_numeric_value(source[i * step]))
    elif op == 9:
        for i in range(size):
            target[i] = c_sinh(<double>_numeric_value(source[i * step]))
    else:
        for i in range(i, size):
            target[i] = nvarray_libm_trunc(<double>_numeric_value(source[i * step]))


cdef void _finish_libm_errors(fexcept_t *saved, int op) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags = fetestexcept(mask)
    cdef object name
    if fesetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if flags:
        name = (
            "log",
            "log10",
            "log2",
            "log1p",
            "exp",
            "expm1",
            "arcsin",
            "arcsinh",
            "arctan",
            "sinh",
            "trunc",
        )[op]
    if flags & FE_DIVBYZERO:
        warnings.warn(
            f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2
        )
    if flags & FE_OVERFLOW:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if flags & FE_INVALID:
        warnings.warn(
            f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2
        )


cdef object _libm_unary(
    object value,
    int op,
    object out=None,
    bint physical_span=False,
    Py_ssize_t source_offset=0,
    Py_ssize_t target_offset=0,
):
    # A supplied output has already validated the exact input type and both layouts.
    cdef nvarray a = _as_array(value) if out is None else <nvarray>value
    cdef nvarray result
    cdef Py_ssize_t i, start, row, inner, offset, last, step
    cdef Py_ssize_t length = _array_size(a)
    cdef double x
    cdef uint64_t bits, magnitude
    cdef bint ordinary, contiguous, vector_attempted = False
    cdef double *source = NULL
    cdef double *target = NULL
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags
    cdef fexcept_t saved
    cdef object name
    cdef bint packed_result = (
        out is None
        and a._ndim == 2
        and a._storage.kind == FLOAT
        and a._steps[1] == 1
        and a._steps[0] == a._dims[1]
    )
    cdef bint packed_arcsinh = (
        NVARRAY_AARCH64_GLIBC_239
        and op == 7
        and packed_result
        and type(value) is nvarray
        and 16 <= length <= 96
    )
    if packed_result:
        result = _new_packed_matrix_like(a, length)
    else:
        result = _new_array(a._shape, FLOAT, False) if out is None else out
    if (
        type(value) is nvarray
        and a._ndim == 1
        and a._steps[0] == 1
        and a._storage.kind == FLOAT
        and length <= 3
        and op != 10
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data + result._offset
        ordinary = True
        for i in range(length):
            memcpy(&bits, source + i, sizeof(bits))
            magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
            if (
                magnitude > <uint64_t>0x3FF0000000000000
                or (op <= 2 and (bits >> 63 or magnitude == 0))
                or (op == 3 and bits == <uint64_t>0xBFF0000000000000)
            ):
                ordinary = False
                break
        if ordinary:
            for i in range(length):
                target[i] = _libm_unary_value(source[i], op)
            return result
    contiguous = a._storage.kind == FLOAT and (
        out is not None or packed_result or _is_contiguous(a)
    )
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2)
        and op == 10
        and out is None
        and contiguous
        and type(value) is nvarray
    ):
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data + result._offset
        if nvarray_trunc_quiet_prefix(source, target, length):
            return result
    start = 0
    if op != 10 and contiguous:
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data + result._offset
        if (
            NVARRAY_AARCH64_GLIBC_239
            and (op <= 6 or op in (8, 9) or packed_arcsinh)
            and type(value) is nvarray
            and 16 <= length <= 96
            and length % 2 == 0
            and nvarray_glibc_libm_small(source, target, length, op)
        ):
            return result
        vector_attempted = (
            type(value) is nvarray
            and length >= 16
            and (
                NVARRAY_DARWIN_ARM64
                or (
                    NVARRAY_X64_LIBMVEC
                    and op <= 8
                    and length % 4 == 0
                    and (length <= 64 or (length <= 96 and (op <= 6 or op == 8)))
                )
            )
        )
        if vector_attempted:
            # A vector call without a scalar tail handles its own environment.
            if nvarray_vector_libm(source, target, length, op):
                return result
    _begin_float_errors(&saved)
    if op != 10 and contiguous:
        if length >= 16 and not vector_attempted:
            start = nvarray_vector_libm(source, target, length, op)
        if start and fetestexcept(mask):
            if feclearexcept(mask) != 0:
                raise RuntimeError("could not clear floating-point exception state")
            start = 0
    if op == 10 and contiguous:
        source = <double*>a._storage.data + (
            source_offset if physical_span else a._offset
        )
        target = <double*>result._storage.data + (
            target_offset if physical_span else result._offset
        )
        start = nvarray_trunc_neon(source, target, length)
        for i in range(start, length):
            target[i] = nvarray_libm_trunc(source[i])
    elif contiguous:
        if (
            not start
            and (
                NVARRAY_MSVC_SCALAR_LIBM
                or op in (3, 5, 7, 9)
                or (op == 1 and length >= 2048 and not nvarray_vector_math_enabled())
                or (NVARRAY_DARWIN_ARM64 and op == 4)
            )
            and nvarray_cached_scalar_libm(source, target, length, 1, op)
        ):
            start = length
        if start < length:
            _strided_libm_unary(source + start, target + start, length - start, 1, op)
    elif op != 10 and a._ndim > 0 and length and _is_reversed_contiguous_unary(a):
        target = <double*>result._storage.data + result._offset
        if a._storage.kind == FLOAT:
            source = <double*>a._storage.data + a._offset
            if NVARRAY_MSVC_ARM64 or (
                NVARRAY_MSVC_X64 and nvarray_vector_math_enabled()
            ):
                start = nvarray_reversed_vector_libm(source, target, length, op)
                if not start and nvarray_cached_scalar_libm(
                    source, target, length, -1, op
                ):
                    start = length
            elif (
                NVARRAY_MSVC_SCALAR_LIBM or op in (3, 7)
            ) and nvarray_cached_scalar_libm(source, target, length, -1, op):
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
            elif (
                NVARRAY_MSVC_SCALAR_LIBM
                or (
                    op not in (0, 1, 2, 3, 5, 7, 9)
                    and not (NVARRAY_DARWIN_ARM64 and op == 4)
                )
                or op in (3, 7)
                or not nvarray_cached_scalar_libm(source, target, length, -1, op)
            ):
                _strided_libm_unary(source, target, length, -1, op)
        elif a._storage.kind == INT:
            _strided_libm_unary(
                <int64_t*>a._storage.data + a._offset, target, length, -1, op
            )
        else:
            _strided_libm_unary(
                <unsigned char*>a._storage.data + a._offset, target, length, -1, op
            )
    elif a._ndim > 0 and length:
        last = a._ndim - 1
        while last and a._dims[last] == 1:
            last -= 1
        inner, step = a._dims[last], a._steps[last]
        _collapse_inner_span(a, &last, &inner, step)
        for row in range(length // inner):
            offset = a._offset if last == 0 else a._linear_offset(row * inner)
            target = <double*>result._storage.data + result._offset + row * inner
            if a._storage.kind == FLOAT:
                _strided_libm_unary(
                    <double*>a._storage.data + offset,
                    target,
                    inner,
                    step,
                    op,
                )
            elif a._storage.kind == INT:
                _strided_libm_unary(
                    <int64_t*>a._storage.data + offset,
                    target,
                    inner,
                    step,
                    op,
                )
            else:
                _strided_libm_unary(
                    <unsigned char*>a._storage.data + offset,
                    target,
                    inner,
                    step,
                    op,
                )
    else:
        for i in range(start, length):
            x = _read_double(a._storage, a._linear_offset(i))
            _write_double(result._storage, i, _libm_unary_value(x, op))
    _finish_libm_errors(&saved, op)
    if type(value) is nvarray:
        return result
    return _scalar_result(result, _is_scalar_input(value))


def log(value, out=None, *, casting="same_kind"):
    """Compute natural logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 0, direct_output)
        return _store_result(_libm_unary(value, 0), out, casting)

    return _libm_unary(value, 0)


def log10(value, out=None, *, casting="same_kind"):
    """Compute base-10 logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 1, direct_output)
        return _store_result(_libm_unary(value, 1), out, casting)

    return _libm_unary(value, 1)


def log2(value, out=None, *, casting="same_kind"):
    """Compute base-2 logarithms elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 2, direct_output)
        return _store_result(_libm_unary(value, 2), out, casting)

    return _libm_unary(value, 2)


def log1p(value, out=None, *, casting="same_kind"):
    """Compute log(1 + x) elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 3, direct_output)
        return _store_result(_libm_unary(value, 3), out, casting)

    return _libm_unary(value, 3)


def exp(value, out=None, *, casting="same_kind"):
    """Compute exponentials elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 4, direct_output)
        return _store_result(_libm_unary(value, 4), out, casting)

    return _libm_unary(value, 4)


def expm1(value, out=None, *, casting="same_kind"):
    """Compute exp(x) - 1 elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 5, direct_output)
        return _store_result(_libm_unary(value, 5), out, casting)

    return _libm_unary(value, 5)


def arcsin(value, out=None, *, casting="same_kind"):
    """Compute inverse sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 6, direct_output)
        return _store_result(_libm_unary(value, 6), out, casting)

    return _libm_unary(value, 6)


def arcsinh(value, out=None, *, casting="same_kind"):
    """Compute inverse hyperbolic sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 7, direct_output)
        return _store_result(_libm_unary(value, 7), out, casting)

    return _libm_unary(value, 7)


def arctan(value, out=None, *, casting="same_kind"):
    """Compute inverse tangents elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 8, direct_output)
        return _store_result(_libm_unary(value, 8), out, casting)

    return _libm_unary(value, 8)


def sinh(value, out=None, *, casting="same_kind"):
    """Compute hyperbolic sines elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is not None:
            return _libm_unary(value, 9, direct_output)
        return _store_result(_libm_unary(value, 9), out, casting)

    return _libm_unary(value, 9)


def trunc(value, out=None, *, casting="same_kind"):
    """Truncate elements toward zero.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray source, destination
    cdef Py_ssize_t length, i, source_offset, target_offset
    cdef double *data
    cdef uint64_t bits
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and out is None
        and type(value) is nvarray
        and type(casting) is str
        and casting == "same_kind"
    ):
        source = value
        if (
            source._ndim == 1
            and source._storage.kind == FLOAT
            and source._steps[0] == 1
        ):
            length = source._dims[0]
            if 0 < length <= 3:
                data = <double*>source._storage.data + source._offset
                for i in range(length):
                    memcpy(&bits, data + i, sizeof(bits))
                    if (
                        (bits & <uint64_t>0x7FFFFFFFFFFFFFFF)
                        >=
                        <uint64_t
                        >0x7FF0000000000000
                    ):
                        break
                else:
                    destination = _new_vector(source._shape, length, FLOAT, False)
                    for i in range(length):
                        (<double*>destination._storage.data)[i] = nvarray_libm_trunc(
                            data[i]
                        )
                    return destination
            elif (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2) and length >= 16:
                destination = _new_vector(source._shape, length, FLOAT, False)
                if nvarray_trunc_quiet_prefix(
                    <double*
                    >source._storage.data + source._offset,
                    <double*
                    >destination._storage.data,
                    length,
                ):
                    return destination
                return _libm_unary(source, 10, destination)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        destination = _direct_unary_destination(value, out, FLOAT)
        if destination is not None:
            source = value
            if (
                (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2)
                and source._storage.kind == FLOAT
                and nvarray_trunc_quiet_prefix(
                    <double*
                    >source._storage.data + source._offset,
                    <double*
                    >destination._storage.data + destination._offset,
                    _array_size(source),
                )
            ):
                return destination
            return _libm_unary(value, 10, destination)
        destination = _direct_unary_span_destination(
            value, out, FLOAT, False, &source_offset, &target_offset
        )
        if destination is not None:
            source = value
            if source._storage.kind == FLOAT:
                length = _array_size(source)
                data = <double*>source._storage.data + source_offset
                if not nvarray_trunc_quiet_prefix(
                    data, <double*>destination._storage.data + target_offset, length
                ):
                    return _libm_unary(
                        value, 10, destination, True, source_offset, target_offset
                    )
                return destination
        direct_output = _direct_strided_real_math_output(value, out, 10)
        if direct_output is not None:
            return direct_output
        return _store_result(trunc(value), out, casting)
    if _operand_kind(value) != FLOAT:
        return array(value)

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


cdef void _strided_absolute(
    _round_input_type *source,
    _round_input_type *target,
    Py_ssize_t size,
    Py_ssize_t step,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if step == 1:
        if size >= 16:
            if _round_input_type is double:
                start = nvarray_float_sign_unary(source, target, size, 1)
            elif _round_input_type is int64_t:
                start = nvarray_integer_unary(source, target, size, 1, 1)
        for i in range(start, size):
            target[i] = _absolute_value(source[i])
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
        for i in range(size):
            target[i] = _absolute_value(source[-i])
    else:
        for i in range(size):
            target[i] = _absolute_value(source[i * step])


cdef void _floor_ceil(
    _round_input_type *source, double *target, Py_ssize_t size, int op
) noexcept:
    cdef Py_ssize_t i = 0
    if _round_input_type is double:
        i = nvarray_directed_round_neon(source, target, size, 1, op)
    if op == 6:
        for i in range(i, size):
            target[i] = nvarray_libm_floor(<double>_numeric_value(source[i]))
    else:
        for i in range(i, size):
            target[i] = nvarray_libm_ceil(<double>_numeric_value(source[i]))


cdef void _contiguous_sqrt(
    _round_input_type *source, double *target, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = c_sqrt(<double>_numeric_value(source[i]))


cdef inline void _contiguous_sqrt_float(
    double *source, double *target, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i = nvarray_sqrt_neon(source, target, size, 1)
    if i < size:
        _contiguous_sqrt(source + i, target + i, size - i)


cdef inline void _grouped_scalar_libm(
    const double *source,
    double *target,
    Py_ssize_t size,
    double (*evaluate)(double) noexcept,
) noexcept:
    cdef Py_ssize_t i, end = size - size % 4
    for i in range(0, end, 4):
        target[i] = evaluate(source[i])
        target[i + 1] = evaluate(source[i + 1])
        target[i + 2] = evaluate(source[i + 2])
        target[i + 3] = evaluate(source[i + 3])
    for i in range(end, size):
        target[i] = evaluate(source[i])


cdef void _strided_math_unary(
    _round_input_type *source, double *target, Py_ssize_t size, Py_ssize_t step, int op
) noexcept:
    cdef Py_ssize_t i = 0
    cdef double x
    if op == 1:
        for i in range(size):
            target[i] = c_sin(<double>_numeric_value(source[i * step]))
    elif op == 2:
        if _round_input_type is double:
            if NVARRAY_MSVC_X64 and step == 1:
                _grouped_scalar_libm(source, target, size, c_cos)
                return
        for i in range(size):
            target[i] = c_cos(<double>_numeric_value(source[i * step]))
    elif op == 3:
        if _round_input_type is double:
            if NVARRAY_MSVC_X64 and step == 1:
                _grouped_scalar_libm(source, target, size, c_tan)
                return
        for i in range(size):
            target[i] = c_tan(<double>_numeric_value(source[i * step]))
    elif op == 4:
        if _round_input_type is double:
            if NVARRAY_MSVC_X64 and step == 1:
                _grouped_scalar_libm(source, target, size, acos)
                return
        for i in range(size):
            target[i] = acos(<double>_numeric_value(source[i * step]))
    elif op == 5:
        if _round_input_type is double:
            if step == -1 or (step in (2, -2) and nvarray_can_reorder_float_elements()):
                i = nvarray_sqrt_neon(source, target, size, step)
        for i in range(i, size):
            target[i] = c_sqrt(<double>_numeric_value(source[i * step]))
    elif op == 6:
        if _round_input_type is double:
            i = nvarray_directed_round_neon(source, target, size, step, op)
        for i in range(i, size):
            target[i] = nvarray_libm_floor(<double>_numeric_value(source[i * step]))
    elif op == 7:
        if _round_input_type is double:
            i = nvarray_directed_round_neon(source, target, size, step, op)
        for i in range(i, size):
            target[i] = nvarray_libm_ceil(<double>_numeric_value(source[i * step]))
    elif op == 9:
        if _round_input_type is double:
            if NVARRAY_MSVC_X64 and step == -1:
                i = nvarray_round_neon(source, target, size, -1)
        for i in range(i, size):
            target[i] = nvarray_libm_nearbyint(<double>_numeric_value(source[i * step]))
    else:
        for i in range(size):
            x = <double>_numeric_value(source[i * step])
            target[i] = x if c_isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))


cdef void _strided_math_integer(
    _bitwise_type *source,
    _bitwise_type *target,
    Py_ssize_t size,
    Py_ssize_t step,
    int op,
) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x
    if op == 9:
        for i in range(size):
            target[i] = _numeric_value(source[i * step])
    else:
        for i in range(size):
            x = _numeric_value(source[i * step])
            target[i] = (x > 0) - (x < 0)


cdef void _strided_scale(
    _round_input_type *source,
    double *target,
    Py_ssize_t size,
    Py_ssize_t step,
    double factor,
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = <double>_numeric_value(source[i * step]) * factor


cdef void _strided_scale_rows(
    nvarray a, double *out, Py_ssize_t size, double factor
) noexcept:
    cdef Py_ssize_t row, offset, last = a._ndim - 1, inner, step
    while last and a._dims[last] == 1:
        last -= 1
    inner, step = a._dims[last], a._steps[last]
    _collapse_inner_span(a, &last, &inner, step)
    for row in range(size // inner):
        offset = a._offset if last == 0 else a._linear_offset(row * inner)
        if a._storage.kind == FLOAT:
            _strided_scale(
                <double*>a._storage.data + offset,
                out + row * inner,
                inner,
                step,
                factor,
            )
        elif a._storage.kind == INT:
            _strided_scale(
                <int64_t*>a._storage.data + offset,
                out + row * inner,
                inner,
                step,
                factor,
            )
        else:
            _strided_scale(
                <unsigned char*>a._storage.data + offset,
                out + row * inner,
                inner,
                step,
                factor,
            )


cdef void _contiguous_sign_float(
    double *source, double *target, Py_ssize_t size
) except *:
    cdef Py_ssize_t i, block_start, block_end
    cdef uint64_t bits, magnitude, result, signaling = 0
    cdef uint64_t sign_bit = 0x8000000000000000
    cdef uint64_t infinity = 0x7FF0000000000000
    cdef uint64_t quiet_bit = 0x0008000000000000
    cdef uint64_t one = 0x3FF0000000000000
    cdef bint is_nan, has_nan
    cdef int vector_signaling = 0
    cdef Py_ssize_t start = 0
    if not NVARRAY_DARWIN_ARM64 or (size >= 512 and source != target):
        start = nvarray_sign_neon(source, target, size, &vector_signaling)
    signaling = vector_signaling
    for block_start in range(start, size, 128):
        block_end = block_start + min(size - block_start, 128)
        has_nan = False
        for i in range(block_start, block_end):
            memcpy(&bits, source + i, sizeof(bits))
            magnitude = bits & ~sign_bit
            is_nan = magnitude > infinity
            has_nan |= is_nan
            result = bits if is_nan else ((one | (bits & sign_bit)) if magnitude else 0)
            memcpy(target + i, &result, sizeof(result))
        if has_nan:
            # NaN payloads in the output remain available even for in-place writes.
            for i in range(block_start, block_end):
                memcpy(&bits, target + i, sizeof(bits))
                magnitude = bits & ~sign_bit
                signaling |= magnitude - infinity - 1 < quiet_bit - 1
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _contiguous_sign_integer(
    _bitwise_type *source, _bitwise_type *target, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = (source[i] > 0) - (source[i] < 0)


cdef inline void _contiguous_rint(
    double *source, double *target, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t i = nvarray_round_neon(source, target, size, 1)
    for i in range(i, size):
        target[i] = nvarray_libm_nearbyint(source[i])


cdef bint _blocked_arccos(
    const double *source, double *target, Py_ssize_t size, Py_ssize_t step
) noexcept:
    # A provider can reject an entire span for one cosine close to ±1 or
    # zero. Keep invalid inputs on the original fallback. For valid cosines
    # retry independent blocks with the same provider and domain checks.
    cdef Py_ssize_t i, j, count
    cdef uint64_t bits, bad = 0, outside = 0, one, low, span
    cdef bint done
    if (
        size < 64
        or not NVARRAY_IEEE_BINARY64
        or not nvarray_vector_math_enabled()
        or not nvarray_can_reorder_float_elements()
    ):
        return False
    one = _float_magnitude_bits(1.0)
    low = _float_magnitude_bits(2.0**-10)
    span = _float_magnitude_bits(0.99) - low
    # Check periodically so dense endpoint inputs stop the scan early
    # while the compiler can still vectorize the inner reduction.
    for i in range(0, size, 512):
        count = min(512, size - i)
        for j in range(i, i + count):
            bits = _float_magnitude_bits(source[j * step])
            bad |= bits > one
            outside += bits - low > span
        if bad or outside > <uint64_t>size // 8:
            return False
    for i in range(0, size, 32):
        count = min(32, size - i)
        if step == 1:
            done = nvarray_vector_trig(source + i, NULL, target + i, count, 4)
        else:
            done = nvarray_reversed_vector_trig(source - i, target + i, count, 4)
        if not done:
            for j in range(i, i + count):
                target[j] = acos(source[j * step])
    return True


cdef object _math_unary(object value, int op):
    cdef nvarray a
    cdef int kind
    cdef nvarray result
    cdef Py_ssize_t i, offset, size, inner, row, rows, step, last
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
        if a._storage.kind == FLOAT and (
            (a._ndim == 1 and a._steps[0] == 1) or (a._ndim == 2 and _is_contiguous(a))
        ):
            size = _array_size(a)
            if a._ndim == 2 and a._steps[1] == 1 and a._steps[0] == a._dims[1]:
                result = _new_packed_matrix_like(a, size)
            else:
                result = _new_array(a._shape, FLOAT, False)
            if size:
                source = <double*>a._storage.data + a._offset
                target = <double*>result._storage.data
                _contiguous_sqrt_float(source, target, size)
            return result
        if a._ndim > 0 and a._storage.kind == FLOAT:
            size = _array_size(a)
            if size and _is_reversed_contiguous_unary(a):
                result = _new_array(a._shape, FLOAT, False)
                _strided_math_unary(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    size,
                    -1,
                    op,
                )
                return result
    a = _as_array(value)
    kind = a._storage.kind if op in (0, 9, 10, 11) else FLOAT
    if op in (1, 2, 3, 4) and a._storage.kind == FLOAT and _is_contiguous(a):
        if a._ndim == 2 and a._steps[1] == 1 and a._steps[0] == a._dims[1]:
            size = a._dims[0] * a._dims[1]
            result = _new_packed_matrix_like(a, size)
        else:
            size = a._dims[0] if a._ndim == 1 else _array_size(a)
            result = _new_array(a._shape, FLOAT, False)
        if size:
            source = <double*>a._storage.data + a._offset
            target = <double*>result._storage.data
            if op == 1:
                if not nvarray_vector_trig(source, NULL, target, size, op):
                    for i in range(size):
                        target[i] = c_sin(source[i])
            elif op == 2:
                if not nvarray_vector_trig(source, NULL, target, size, op):
                    for i in range(size):
                        target[i] = c_cos(source[i])
            elif op == 3:
                if not nvarray_vector_tan(source, target, size):
                    for i in range(size):
                        target[i] = c_tan(source[i])
            else:
                if not nvarray_vector_trig(
                    source, NULL, target, size, op
                ) and not _blocked_arccos(source, target, size, 1):
                    for i in range(size):
                        target[i] = acos(source[i])
        return _scalar_result(result, _is_scalar_input(value))
    if op in (1, 2, 3, 4) and a._ndim > 0:
        size = _array_size(a)
        if size and _is_reversed_contiguous_unary(a):
            result = _new_array(a._shape, FLOAT, False)
            target = <double*>result._storage.data
            if a._storage.kind == FLOAT:
                source = <double*>a._storage.data + a._offset
                if not nvarray_reversed_vector_trig(source, target, size, op) and not (
                    op == 4 and _blocked_arccos(source, target, size, -1)
                ):
                    _strided_math_unary(source, target, size, -1, op)
            elif a._storage.kind == INT:
                _strided_math_unary(
                    <int64_t*>a._storage.data + a._offset, target, size, -1, op
                )
            else:
                _strided_math_unary(
                    <unsigned char*>a._storage.data + a._offset, target, size, -1, op
                )
            return _scalar_result(result, _is_scalar_input(value))
    if op == 9 and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _array_size(a)
        if size:
            if kind == FLOAT:
                source = <double*>a._storage.data + a._offset
                target = <double*>result._storage.data
                _contiguous_rint(source, target, size)
            else:
                memcpy(
                    result._storage.data,
                    <char*
                    >a._storage.data + a._offset * _itemsize(kind),
                    size * _itemsize(kind),
                )
        return _scalar_result(result, _is_scalar_input(value))
    if (
        NVARRAY_MSVC_X64
        and op == 9
        and kind == FLOAT
        and _is_reversed_contiguous_unary(a)
    ):
        result = _new_array(a._shape, FLOAT, False)
        size = _array_size(a)
        if size:
            _strided_math_unary(
                <double*>a._storage.data + a._offset, <double*>result._storage.data,
                size,
                -1,
                op,
            )
        return _scalar_result(result, _is_scalar_input(value))
    if (
        op in (5, 10)
        and _is_contiguous(a)
        and (
            op != 10
            or kind != FLOAT
            or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
        )
    ):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _array_size(a)
        if size:
            if op == 5:
                target = <double*>result._storage.data
                if a._storage.kind == FLOAT:
                    source = <double*>a._storage.data + a._offset
                    _contiguous_sqrt_float(source, target, size)
                elif a._storage.kind == INT:
                    _contiguous_sqrt(
                        <int64_t*>a._storage.data + a._offset, target, size
                    )
                else:
                    _contiguous_sqrt(
                        <unsigned char*>a._storage.data + a._offset, target, size
                    )
            elif kind == FLOAT:
                _contiguous_sign_float(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    size,
                )
            elif kind == INT:
                _contiguous_sign_integer(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                )
            else:
                _contiguous_sign_integer(
                    <unsigned char*
                    >a._storage.data + a._offset,
                    <unsigned char*
                    >result._storage.data,
                    size,
                )
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0 and a._ndim == 1 and 2 <= a._dims[0] <= 3 and kind == FLOAT:
        result = _new_array(a._shape, FLOAT, False)
        source = <double*>a._storage.data + a._offset
        target = <double*>result._storage.data
        for i in range(a._dims[0]):
            target[i] = c_fabs(source[i * a._steps[0]])
        return result
    if op == 0 and a._ndim == 1:
        size = a._dims[0]
        result = _new_array(a._shape, kind, False)
        if size:
            if kind == FLOAT:
                _strided_absolute(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    size,
                    a._steps[0],
                )
            elif kind == INT:
                _strided_absolute(
                    <int64_t*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >result._storage.data,
                    size,
                    a._steps[0],
                )
            else:
                _strided_absolute(
                    <unsigned char*
                    >a._storage.data + a._offset,
                    <unsigned char*
                    >result._storage.data,
                    size,
                    a._steps[0],
                )
        return _scalar_result(result, _is_scalar_input(value))
    if op in (0, 6, 7) and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _array_size(a)
        if size:
            if op == 0:
                if kind == FLOAT:
                    source = <double*>a._storage.data + a._offset
                    target = <double*>result._storage.data
                    _strided_absolute(source, target, size, 1)
                elif kind == INT:
                    int_source = <int64_t*>a._storage.data + a._offset
                    int_target = <int64_t*>result._storage.data
                    for i in range(size):
                        ix = int_source[i]
                        int_target[i] = -ix if ix < 0 else ix
                else:
                    bool_source = <unsigned char*>a._storage.data + a._offset
                    bool_target = <unsigned char*>result._storage.data
                    for i in range(size):
                        bool_target[i] = bool_source[i] != 0
            else:
                target = <double*>result._storage.data
                if a._storage.kind == FLOAT:
                    _floor_ceil(<double*>a._storage.data + a._offset, target, size, op)
                elif a._storage.kind == INT:
                    _floor_ceil(<int64_t*>a._storage.data + a._offset, target, size, op)
                else:
                    _floor_ceil(
                        <unsigned char*>a._storage.data + a._offset, target, size, op
                    )
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0:
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _array_size(a)
        if size:
            last = a._ndim - 1
            while last and a._dims[last] == 1:
                last -= 1
            inner, step = a._dims[last], a._steps[last]
            _collapse_inner_span(a, &last, &inner, step)
            rows = size // inner
            for row in range(rows):
                offset = a._offset if last == 0 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    _strided_absolute(
                        <double*
                        >a._storage.data + offset,
                        <double*
                        >result._storage.data + row * inner,
                        inner,
                        step,
                    )
                elif kind == INT:
                    _strided_absolute(
                        <int64_t*
                        >a._storage.data + offset,
                        <int64_t*
                        >result._storage.data + row * inner,
                        inner,
                        step,
                    )
                else:
                    _strided_absolute(
                        <unsigned char*
                        >a._storage.data + offset,
                        <unsigned char*
                        >result._storage.data + row * inner,
                        inner,
                        step,
                    )
        return _scalar_result(result, _is_scalar_input(value))
    if op in (1, 2, 3, 4, 5, 6, 7, 9, 10):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _array_size(a)
        if size:
            last = a._ndim - 1
            while last and a._dims[last] == 1:
                last -= 1
            inner, step = a._dims[last], a._steps[last]
            _collapse_inner_span(a, &last, &inner, step)
            rows = size // inner
            for row in range(rows):
                offset = a._offset if last == 0 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    target = <double*>result._storage.data + row * inner
                    if a._storage.kind == FLOAT:
                        _strided_math_unary(
                            <double*>a._storage.data + offset, target, inner, step, op
                        )
                    elif a._storage.kind == INT:
                        _strided_math_unary(
                            <int64_t*>a._storage.data + offset, target, inner, step, op
                        )
                    else:
                        _strided_math_unary(
                            <unsigned char*>a._storage.data + offset,
                            target,
                            inner,
                            step,
                            op,
                        )
                elif kind == INT:
                    _strided_math_integer(
                        <int64_t*
                        >a._storage.data + offset,
                        <int64_t*
                        >result._storage.data + row * inner,
                        inner,
                        step,
                        op,
                    )
                else:
                    _strided_math_integer(
                        <unsigned char*
                        >a._storage.data + offset,
                        <unsigned char*
                        >result._storage.data + row * inner,
                        inner,
                        step,
                        op,
                    )
        return _scalar_result(result, _is_scalar_input(value))
    result = _new_array(a._shape, kind)
    for i in range(a.size):
        offset = a._linear_offset(i)
        if kind != FLOAT:
            ix = _read_int(a._storage, offset)
            if op == 0:
                ix = -ix if ix < 0 else ix
            elif op == 10:
                ix = (ix > 0) - (ix < 0)
            _write_int(result._storage, i, ix)
            continue
        x = _read_double(a._storage, offset)
        if op == 0:
            z = c_fabs(x)
        elif op == 1:
            z = c_sin(x)
        elif op == 2:
            z = c_cos(x)
        elif op == 3:
            z = c_tan(x)
        elif op == 4:
            z = acos(x)
        elif op == 5:
            z = c_sqrt(x)
        elif op == 6:
            z = nvarray_libm_floor(x)
        elif op == 7:
            z = nvarray_libm_ceil(x)
        elif op == 9:
            z = nvarray_libm_nearbyint(x)
        elif op == 10:
            z = x if c_isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))
        else:
            z = x
        _write_double(result._storage, i, z)
    return _scalar_result(result, _is_scalar_input(value))


cdef bint _bounded_integer_sine_repeats(nvarray a, Py_ssize_t size) noexcept:
    cdef const int64_t *source = <const int64_t*>a._storage.data
    cdef uint64_t seen[4]
    cdef uint64_t key, mask
    cdef Py_ssize_t i, stride = size // 64, repeated = 0
    memset(seen, 0, sizeof(seen))
    for i in range(64):
        key = <uint64_t>source[a._linear_offset(i * stride)] + 128
        if key < 256:
            mask = <uint64_t>1 << (key & 63)
            if seen[key >> 6] & mask:
                repeated += 1
            seen[key >> 6] |= mask
    return repeated >= 8


cdef void _cached_integer_sine_span(
    const int64_t *source,
    double *target,
    Py_ssize_t count,
    Py_ssize_t source_step,
    Py_ssize_t target_step,
    double *cache,
    uint64_t *seen,
) noexcept:
    cdef Py_ssize_t i
    cdef int64_t value
    cdef uint64_t key, mask
    cdef double sine
    # Exact integer conversions and finite sine calls can reuse sticky
    # status from the first evaluation while floating-point traps are masked.
    for i in range(count):
        value = source[i * source_step]
        key = <uint64_t>value + 128
        if key < 256:
            mask = <uint64_t>1 << (key & 63)
            if not (seen[key >> 6] & mask):
                cache[key] = c_sin(<double>value)
                seen[key >> 6] |= mask
            sine = cache[key]
        else:
            sine = c_sin(<double>value)
        target[i * target_step] = sine


@cython.cdivision(True)
cdef void _transcendental_output_rows(
    nvarray a,
    nvarray result,
    const _round_input_type *source,
    Py_ssize_t size,
    int op,
) noexcept:
    cdef Py_ssize_t last = a._ndim - 1
    cdef Py_ssize_t inner, source_step, target_step, target_last, target_inner
    cdef Py_ssize_t source_offset = a._offset, target_offset = result._offset
    cdef Py_ssize_t rows, row, i, start
    cdef Py_ssize_t source_coordinates[4]
    cdef Py_ssize_t target_coordinates[4]
    cdef const _round_input_type *src
    cdef double *dst
    cdef bint vector_int_sqrt = False
    cdef bint cached_integer_sine = False
    cdef double sine_cache[256]
    cdef uint64_t seen[4]
    while last and a._dims[last] == 1:
        last -= 1
    inner, source_step, target_step = a._dims[last], a._steps[last], result._steps[last]
    target_last, target_inner = last, inner
    _collapse_inner_span(a, &last, &inner, source_step)
    _collapse_inner_span(result, &target_last, &target_inner, target_step)
    if target_last > last:
        last, inner = target_last, target_inner
    if _round_input_type is int64_t:
        cached_integer_sine = (
            op == 1
            and size >= 1024
            and nvarray_can_reorder_float_elements()
            and _bounded_integer_sine_repeats(a, size)
        )
        if cached_integer_sine:
            memset(seen, 0, sizeof(seen))
        vector_int_sqrt = (
            op == 5
            and source_step == 2
            and target_step == 2
            and (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_PARALLEL_ELEMENTWISE)
        )
    if _round_input_type is int64_t:
        if (
            vector_int_sqrt
            and NVARRAY_PARALLEL_ELEMENTWISE
            and size >= 16384
            and last <= 1
            and (last == 0 or result._steps[0] >= 2 * inner)
            and not _strided_storage_overlaps_output(a, result, size)
        ):
            if nvarray_parallel_sqrt_step_two(
                source + source_offset, <double*>result._storage.data + target_offset,
                size,
                inner,
                a._steps[0] if last == 1 else 0,
                result._steps[0] if last == 1 else 0,
            ):
                return
    rows = size // inner
    for i in range(last):
        source_coordinates[i] = target_coordinates[i] = 0
    for row in range(rows):
        src = source + source_offset
        dst = <double*>result._storage.data + target_offset
        if op == 1:
            if _round_input_type is int64_t and cached_integer_sine:
                _cached_integer_sine_span(
                    src, dst, inner, source_step, target_step, sine_cache, seen
                )
            else:
                for i in range(inner):
                    if _round_input_type is double or _round_input_type is int64_t:
                        dst[i * target_step] = c_sin(<double>src[i * source_step])
                    else:
                        # Keep the constant arguments used for Boolean sine.
                        dst[i * target_step] = (
                            c_sin(1.0) if src[i * source_step] else c_sin(0.0)
                        )
        else:
            start = 0
            if _round_input_type is int64_t:
                if vector_int_sqrt:
                    start = nvarray_int64_sqrt_step_two(src, dst, inner)
            elif _round_input_type is double:
                if (
                    target_step == 1
                    and source_step in (2, -2)
                    and nvarray_can_reorder_float_elements()
                ):
                    start = nvarray_sqrt_neon(src, dst, inner, source_step)
            for i in range(start, inner):
                dst[i * target_step] = c_sqrt(
                    <double>_numeric_value(src[i * source_step])
                )
        if row + 1 < rows:
            source_offset = _next_strided_row(
                a, source_offset, source_coordinates, last
            )
            target_offset = _next_strided_row(
                result, target_offset, target_coordinates, last
            )


cdef object _transcendental_output(object value, int op, object out):
    cdef nvarray a = _as_array(value), result, output
    cdef Py_ssize_t i, j, block, size
    cdef double *source
    cdef double *target
    output = _validated_output(out, a._shape, FLOAT, _is_scalar_input(value))
    size = _array_size(a)
    if (
        a._storage.kind == FLOAT
        and _is_contiguous(a)
        and _is_contiguous(output)
        and a._storage != output._storage
        and not a._storage.has_buffer
        and not output._storage.has_buffer
    ):
        source = <double*>a._storage.data + a._offset
        target = <double*>output._storage.data + output._offset
        if op == 5 and size:
            _contiguous_sqrt_float(source, target, size)
        elif op == 1:
            for i in range(0, size, 32):
                block = size - i if size - i < 32 else 32
                if not nvarray_vector_trig(source + i, NULL, target + i, block, op):
                    for j in range(block):
                        target[i + j] = c_sin(source[i + j])
        return output
    if (
        op == 5
        and size
        and a._storage.kind == FLOAT
        and _is_contiguous(output)
        and _is_reversed_contiguous_unary(a)
        and not _strided_storage_overlaps_output(a, output, size)
    ):
        _strided_math_unary(
            <double*
            >a._storage.data + a._offset,
            <double*
            >output._storage.data + output._offset,
            size,
            -1,
            op,
        )
        return output
    if (
        NVARRAY_MSVC_ARM64
        and op == 1
        and size >= 16
        and a._storage.kind == FLOAT
        and _is_contiguous(output)
        and _is_reversed_contiguous_unary(a)
        and not _strided_storage_overlaps_output(a, output, size)
    ):
        source = <double*>a._storage.data + a._offset
        target = <double*>output._storage.data + output._offset
        if nvarray_reversed_vector_trig(source, target, size, op):
            return output
    result = (
        output
        if _strided_output_safe(a, output, size)
        else _new_array(a._shape, FLOAT, False)
    )
    if size:
        if a._storage.kind == FLOAT:
            _transcendental_output_rows(a, result, <double*>a._storage.data, size, op)
        elif a._storage.kind == INT:
            _transcendental_output_rows(a, result, <int64_t*>a._storage.data, size, op)
        else:
            _transcendental_output_rows(
                a, result, <unsigned char*>a._storage.data, size, op
            )
    return _copy_output(result, output)


cdef object _direct_strided_real_math_output(object value, object out, int op):
    cdef nvarray a, output
    cdef _BroadcastRows it
    cdef Py_ssize_t size, row, i, start
    cdef double *src
    cdef double *dst
    cdef fexcept_t saved
    if type(value) is not nvarray or (<nvarray>value)._storage.kind != FLOAT:
        return None
    output = _direct_strided_unary_destination(value, out, FLOAT)
    if output is None:
        return None
    a = value
    size = _array_size(a)
    if not size:
        return output
    if op in (0, 10):
        _begin_float_errors(&saved)
    _broadcast_rows_init(&it, a, output, output, size)
    _collapse_matching_output_span(&it)
    for row in range(it.rows):
        src = <double*>a._storage.data + it.ai
        dst = <double*>output._storage.data + it.bi
        start = 0
        # MSVC ARM64 generates faster scalar floor and ceil for this layout.
        if (
            it.step_b != 1
            and op in (6, 7, 9, 10)
            and it.inner >= 8
            and (not NVARRAY_MSVC_ARM64 or op in (9, 10))
        ):
            start = nvarray_round_strided_output(
                src, dst, it.inner, it.step_a, it.step_b, op
            )
        if op == 0:
            for i in range(start, it.inner):
                dst[i * it.step_b] = src[i * it.step_a] * src[i * it.step_a]
        elif op == 1:
            for i in range(start, it.inner):
                dst[i * it.step_b] = c_fabs(src[i * it.step_a])
        elif op == 3:
            for i in range(start, it.inner):
                dst[i * it.step_b] = -src[i * it.step_a]
        elif it.step_b == 1:
            if op == 10:
                _strided_libm_unary(src, dst, it.inner, it.step_a, op)
            else:
                _strided_math_unary(src, dst, it.inner, it.step_a, op)
        elif op == 5:
            for i in range(start, it.inner):
                dst[i * it.step_b] = c_sqrt(src[i * it.step_a])
        elif op == 6:
            for i in range(start, it.inner):
                dst[i * it.step_b] = nvarray_libm_floor(src[i * it.step_a])
        elif op == 7:
            for i in range(start, it.inner):
                dst[i * it.step_b] = nvarray_libm_ceil(src[i * it.step_a])
        elif op == 9:
            for i in range(start, it.inner):
                dst[i * it.step_b] = nvarray_libm_nearbyint(src[i * it.step_a])
        else:
            for i in range(start, it.inner):
                dst[i * it.step_b] = nvarray_libm_trunc(src[i * it.step_a])
        _broadcast_rows_next(&it)
    if op == 0:
        _finish_float_errors(&saved, 2, False, False)
    elif op == 10:
        _finish_libm_errors(&saved, 10)
    return output


cdef object _direct_math_unary(object value, object out, int op):
    cdef nvarray a, output
    cdef Py_ssize_t source_offset, target_offset
    if op in (5, 6, 7, 9):
        output = _direct_unary_span_destination(
            value, out, FLOAT, op in (5, 6, 7), &source_offset, &target_offset
        )
    else:
        output = _direct_unary_destination(value, out, FLOAT)
        if output is not None:
            a = value
            source_offset, target_offset = a._offset, output._offset
    cdef double *source
    cdef double *target
    cdef Py_ssize_t size
    if output is None:
        if op in (5, 6, 7, 9):
            return _direct_strided_real_math_output(value, out, op)
        return None
    a = value
    if a._storage.kind != FLOAT:
        return None
    size = _array_size(a)
    source = <double*>a._storage.data + source_offset
    target = <double*>output._storage.data + target_offset
    if op == 5:
        _contiguous_sqrt_float(source, target, size)
    elif op == 1:
        if not nvarray_vector_trig(source, NULL, target, size, op):
            if NVARRAY_MSVC_X64:
                _grouped_scalar_libm(source, target, size, c_sin)
            else:
                _strided_math_unary(source, target, size, 1, op)
    elif op in (6, 7):
        _floor_ceil(source, target, size, op)
    elif op == 9:
        _contiguous_rint(source, target, size)
    elif op == 10 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        _contiguous_sign_float(source, target, size)
    elif op == 2:
        if not nvarray_vector_trig(source, NULL, target, size, op):
            _strided_math_unary(source, target, size, 1, op)
    elif op == 3:
        if not nvarray_vector_tan(source, target, size):
            _strided_math_unary(source, target, size, 1, op)
    elif op == 4:
        if not nvarray_vector_trig(
            source, NULL, target, size, op
        ) and not _blocked_arccos(source, target, size, 1):
            _strided_math_unary(source, target, size, 1, op)
    else:
        _strided_math_unary(source, target, size, 1, op)
    return output


def abs(value, out=None, *, casting="same_kind", order="C"):
    """Return elementwise absolute values.

    Return elementwise absolute values; `absolute` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("abs", value, out, casting, order, 1)
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_real_output(value, out, 1)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(
                out, _as_array(value)._shape, _as_array(value)._storage.kind, casting
            )
        ):
            return _store_result(abs(value), out, casting)

    if out is None:
        return _math_unary(value, 0)
    return _unary(value, 1, out)


absolute = abs


def negative(value, out=None, *, casting="same_kind", order="C"):
    """Negate elements; Boolean inputs are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("negative", value, out, casting, order, 0)
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_real_output(value, out, 3)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(
                out, _as_array(value)._shape, _as_array(value)._storage.kind, casting
            )
        ):
            return _store_result(negative(value), out, casting)

    return _unary(value, 0, out)


def positive(value, out=None, *, casting="same_kind"):
    """Return an elementwise positive copy.

    Return a positive copy; Boolean inputs are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_real_output(value, out, 2)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(
                out, _as_array(value)._shape, _as_array(value)._storage.kind, casting
            )
        ):
            return _store_result(positive(value), out, casting)

    return _unary(value, 3, out)


def invert(value, out=None, *, casting="same_kind", order="C"):
    """Invert integer bits or Boolean values elementwise.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("invert", value, out, casting, order, 2)
        if ordered is not None:
            return ordered
    cdef nvarray source, destination
    cdef const int64_t *data
    cdef int64_t *target
    cdef Py_ssize_t size, start, i
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        if type(value) is nvarray and (<nvarray>value)._storage.kind == INT:
            destination = _direct_unary_destination(value, out, INT, allow_fortran=True)
            if destination is not None:
                source = value
                size = _array_size(source)
                data = <const int64_t*>source._storage.data + source._offset
                target = <int64_t*>destination._storage.data + destination._offset
                start = 0
                if size >= 16 and (
                    NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2
                ):
                    start = nvarray_integer_unary(data, target, size, 2, 1)
                for i in range(start, size):
                    target[i] = ~data[i]
                return destination
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(
                out, _as_array(value)._shape, _as_array(value)._storage.kind, casting
            )
        ):
            return _store_result(invert(value), out, casting)

    return _unary(value, 2, out)


bitwise_not = invert
bitwise_invert = invert


cdef object _allocated_sin(object value):
    cdef nvarray a, result
    cdef Py_ssize_t size
    cdef double *source
    cdef double *target
    if NVARRAY_AARCH64_GLIBC_239 and type(value) is nvarray:
        a = value
        if (
            a._storage.kind == FLOAT
            and a._ndim == 2
            and a._steps[1] == 1
            and a._steps[0] == a._dims[1]
        ):
            size = a._dims[0] * a._dims[1]
            if 64 <= size <= 96:
                result = _new_packed_matrix_like(a, size)
                source = <double*>a._storage.data + a._offset
                target = <double*>result._storage.data
                if not nvarray_vector_trig(source, NULL, target, size, 1):
                    _strided_math_unary(source, target, size, 1, 1)
                return result
    return _math_unary(value, 1)


def sin(value, out=None, *, casting="same_kind"):
    """Compute elementwise sines.

    Compute sines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 1)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(out, _as_array(value)._shape, FLOAT, casting)
        ):
            return _store_result(_allocated_sin(value), out, casting)

    if out is None:
        return _allocated_sin(value)
    return _transcendental_output(value, 1, out)


def cos(value, out=None, *, casting="same_kind"):
    """Compute elementwise cosines.

    Compute cosines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 2)
        if direct_output is not None:
            return direct_output
        return _store_result(_math_unary(value, 2), out, casting)

    return _math_unary(value, 2)


def tan(value, out=None, *, casting="same_kind"):
    """Compute tangents elementwise.

    Vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 3)
        if direct_output is not None:
            return direct_output
        return _store_result(_math_unary(value, 3), out, casting)

    return _math_unary(value, 3)


def arccos(value, out=None, *, casting="same_kind"):
    """Compute elementwise inverse cosines.

    Compute inverse cosines elementwise; vector results can differ slightly from scalar results.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray_vector_math_scope mode
    _snapshot_vector_math(mode)
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 4)
        if direct_output is not None:
            return direct_output
        return _store_result(_math_unary(value, 4), out, casting)

    return _math_unary(value, 4)


def sqrt(value, out=None, *, casting="same_kind", order="C"):
    """Compute square roots elementwise.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("sqrt", value, out, casting, order, 5)
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 5)
        if direct_output is not None:
            return direct_output
    if out is not None:
        out = _normalize_out(out)
        if out is not None and (
            _is_scalar_input(value)
            or _output_fallback(out, _as_array(value)._shape, FLOAT, casting)
        ):
            return _store_result(sqrt(value), out, casting)

    if out is None:
        return _math_unary(value, 5)
    return _transcendental_output(value, 5, out)


cdef nvarray _fresh_directed_rounding(object value, int op):
    cdef nvarray source, result
    cdef Py_ssize_t size
    if type(value) is not nvarray:
        return None
    source = value
    if source._storage.kind != FLOAT or not _is_contiguous(source):
        return None
    if source._ndim == 1:
        size = source._dims[0]
        result = _new_vector(source._shape, size, FLOAT, False)
    else:
        size = _array_size(source)
        result = _new_array(source._shape, FLOAT, False)
    if size:
        _floor_ceil(
            <double*
            >source._storage.data + source._offset,
            <double*
            >result._storage.data,
            size,
            op,
        )
    return result


def floor(value, out=None, *, casting="same_kind", order="C"):
    """Round elements toward negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("floor", value, out, casting, order, 6)
        if ordered is not None:
            return ordered
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 6)
        if direct_output is not None:
            return direct_output
        return _store_result(floor(value), out, casting)
    if NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64:
        result = _fresh_directed_rounding(value, 6)
        if result is not None:
            return result
    if _operand_kind(value) != FLOAT:
        return array(value)

    return _math_unary(value, 6)


def ceil(value, out=None, *, casting="same_kind"):
    """Round elements toward positive infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 7)
        if direct_output is not None:
            return direct_output
        return _store_result(ceil(value), out, casting)
    if NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64:
        result = _fresh_directed_rounding(value, 7)
        if result is not None:
            return result
    if _operand_kind(value) != FLOAT:
        return array(value)

    return _math_unary(value, 7)


def radians(value, out=None, *, casting="same_kind"):
    """Convert angles from degrees to radians.

    Convert angles from degrees to float64 radians; `deg2rad` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    cdef nvarray direct_output = None
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is None:
            return _store_result(radians(value), out, casting)

    cdef nvarray a = <nvarray>value if type(value) is nvarray else _as_array(value)
    cdef Py_ssize_t i, size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef nvarray result = direct_output
    if result is None:
        result = (
            _new_vector(a._shape, size, FLOAT, False)
            if a._ndim == 1
            else _new_array(a._shape, FLOAT, False)
        )
    cdef double factor
    cdef double *target_data
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef object pi
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    pi = math.pi
    if PyFloat_CheckExact(pi):
        factor = PyFloat_AS_DOUBLE(pi) / 180.0
    else:
        factor = pi / 180.0
    pi = None
    target_data = <double*>result._storage.data + result._offset
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double*>a._storage.data + a._offset
            for i in range(size):
                target_data[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t*>a._storage.data + a._offset
            for i in range(size):
                target_data[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char*>a._storage.data + a._offset
            for i in range(size):
                target_data[i] = <double>(bools[i] != 0) * factor
    else:
        _strided_scale_rows(a, target_data, size, factor)
    if value is not a and out is None and type(value) in (int, float, bool):
        return _scalar_result(result, True)
    return result


def degrees(value, out=None, *, casting="same_kind"):
    """Convert angles from radians to degrees.

    Convert angles from radians to float64 degrees; `rad2deg` is an alias.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    cdef nvarray direct_output = None
    if out is not None:
        direct_output = _direct_unary_destination(value, out, FLOAT)
        if direct_output is None:
            return _store_result(degrees(value), out, casting)

    cdef nvarray a = <nvarray>value if type(value) is nvarray else _as_array(value)
    cdef Py_ssize_t i, blocks, size = a._dims[0] if a._ndim == 1 else _array_size(a)
    cdef nvarray result = direct_output
    if result is None:
        result = (
            _new_vector(a._shape, size, FLOAT, False)
            if a._ndim == 1
            else _new_array(a._shape, FLOAT, False)
        )
    cdef double factor
    cdef double *target_data
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef fexcept_t saved_overflow
    cdef int overflow
    cdef object pi
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    pi = math.pi
    if PyFloat_CheckExact(pi) and PyFloat_AS_DOUBLE(pi) != 0.0:
        with cython.cdivision(True):
            factor = 180.0 / PyFloat_AS_DOUBLE(pi)
    else:
        factor = 180.0 / pi
    pi = None
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._ndim == 1
        and 2 <= size <= 3
        and a._storage.kind == FLOAT
    ):
        floats = <double*>a._storage.data + a._offset
        for i in range(size):
            if not _small_float_safe(floats[i * a._steps[0]]):
                break
        else:
            target_data = <double*>result._storage.data + result._offset
            for i in range(size):
                target_data[i] = floats[i * a._steps[0]] * factor
            return result
    target_data = <double*>result._storage.data + result._offset
    if (
        NVARRAY_IEEE_BINARY64
        and not NVARRAY_ARM64_KERNELS
        and direct_output is not None
        and 4 <= size <= 32
        and a._storage.kind == FLOAT
        and _small_float_safe(factor)
    ):
        floats = <double*>a._storage.data + a._offset
        if _small_float_array_safe(floats, size):
            for i in range(size):
                target_data[i] = floats[i] * factor
            return result
    if NVARRAY_ARM64_KERNELS and a._storage.kind == FLOAT and _is_contiguous(a):
        floats = <double*>a._storage.data + a._offset
        overflow = nvarray_scale_float_status(floats, target_data, size, factor)
        if overflow >= 0:
            if overflow:
                warnings.warn(
                    "overflow encountered in degrees", RuntimeWarning, stacklevel=2
                )
            if value is not a and out is None and type(value) in (int, float, bool):
                return _scalar_result(result, True)
            return result
    if fegetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(FE_OVERFLOW) != 0:
        raise RuntimeError("could not clear floating-point exception state")
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double*>a._storage.data + a._offset
            blocks = size & ~<Py_ssize_t>3
            for i in range(0, blocks, 4):
                target_data[i] = floats[i] * factor
                target_data[i + 1] = floats[i + 1] * factor
                target_data[i + 2] = floats[i + 2] * factor
                target_data[i + 3] = floats[i + 3] * factor
            for i in range(blocks, size):
                target_data[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t*>a._storage.data + a._offset
            for i in range(size):
                target_data[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char*>a._storage.data + a._offset
            for i in range(size):
                target_data[i] = <double>(bools[i] != 0) * factor
    else:
        _strided_scale_rows(a, target_data, size, factor)
    overflow = fetestexcept(FE_OVERFLOW)
    if fesetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if overflow:
        warnings.warn("overflow encountered in degrees", RuntimeWarning, stacklevel=2)
    if value is not a and out is None and type(value) in (int, float, bool):
        return _scalar_result(result, True)
    return result


deg2rad = radians
rad2deg = degrees


def round(value, decimals=0, out=None):
    """Round elements to the specified decimal places.

    Round to decimal places with ties to even; `around` is an alias.
    Boolean inputs retain their type at zero decimal places. Nonzero decimal
    places require numeric input. Integer inputs retain their integer type.

    Scaling can differ from Python's scalar `round` and can overflow for
    extreme magnitudes. `out` reuses a writable destination with the exact
    result shape and permits conversion to its dtype. A Python scalar result
    has no array-shaped output.
    """
    cdef object direct_output
    if out is not None:
        out = _normalize_out(out)
        if (
            type(value) is nvarray
            and (<nvarray>value)._storage.kind == FLOAT
            and type(out) is nvarray
            and type(decimals) is int
            and decimals == 0
        ):
            direct_output = _direct_math_unary(value, out, 9)
            if direct_output is not None:
                return direct_output
        if out is not None and (
            <nvarray>_require_output(out, _is_scalar_input(value))
        )._storage.kind != _operand_kind(value):
            return _store_result(round(value, decimals=decimals), out, "unsafe", False)

    cdef object digits
    cdef nvarray a, output = None
    cdef int input_kind
    cdef object result
    cdef nvarray rounded
    cdef Py_ssize_t size
    cdef double *source
    cdef double scale
    if out is None and type(decimals) is int and decimals == 0:
        return _math_unary(value, 9)
    digits = operator.index(decimals)
    a = _as_array(value)
    input_kind = a._storage.kind
    if input_kind == BOOL and digits != 0:
        raise TypeError("decimal rounding is not supported for Boolean arrays")
    if out is not None:
        output = _validated_output(out, a._shape, input_kind, _is_scalar_input(value))
    if digits == 0 or (a._storage.kind == INT and digits > 0):
        result = _math_unary(value, 9)
    else:
        if a._storage.kind != FLOAT:
            a = a.astype(float)
        scale = (
            INFINITY
            if builtins.abs(digits) > 308
            else c_pow(10.0, <double>builtins.abs(digits))
        )
        if (
            (NVARRAY_X64_SSE2 or NVARRAY_ARM64_KERNELS)
            and output is None
            and type(value) is nvarray
            and input_kind == FLOAT
            and _is_contiguous(a)
        ):
            size = _array_size(a)
            source = <double*>a._storage.data + a._offset
            if nvarray_decimal_round_supported(source, size, scale):
                rounded = _new_array(a._shape, FLOAT, False)
                nvarray_decimal_round(
                    source, <double*>rounded._storage.data,
                    size,
                    scale,
                    digits > 0,
                )
                return rounded
        if digits > 0:
            result = divide(rint(multiply(a, scale)), scale)
        else:
            result = multiply(rint(divide(a, scale)), scale)
        if input_kind == INT:
            result = (<nvarray>result).astype(int)
        if _is_scalar_input(value):
            result = _scalar_result(result, True)
    if output is not None:
        return _copy_output(result, output)
    return result


around = round


def rint(value, out=None, *, casting="same_kind"):
    """Round elements to the nearest even integers.

    Round elements to the nearest integer as floats, with ties to even.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray a, result
    cdef Py_ssize_t size
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 9)
        if direct_output is not None:
            return direct_output
        return _store_result(rint(value), out, casting)

    if type(value) is nvarray:
        a = value
        if a._storage.kind == FLOAT and _is_contiguous(a):
            size = _array_size(a)
            if a._ndim == 1:
                result = _new_vector(a._shape, size, FLOAT, False)
            elif a._ndim == 2 and a._steps[1] == 1 and a._steps[0] == a._dims[1]:
                result = _new_packed_matrix_like(a, size)
            else:
                result = _new_array(a._shape, FLOAT, False)
            if size:
                _contiguous_rint(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    size,
                )
            return result

    a = _as_array(value)
    if a._storage.kind != FLOAT:
        a = a.astype(float)
    result = _math_unary(a, 9)
    return _scalar_result(result, _is_scalar_input(value))


def sign(value, out=None, *, casting="same_kind"):
    """Return the sign of each element.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_math_unary(value, out, 10)
        if direct_output is not None:
            return direct_output
        return _store_result(sign(value), out, casting)

    return _math_unary(value, 10)

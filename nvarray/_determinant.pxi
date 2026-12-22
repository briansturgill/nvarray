cdef object _determinant(object value):
    cdef nvarray a = _as_array(value)
    cdef nvarray result = None
    cdef double small[9]
    cdef double *work = small
    cdef double determinant_value = 1.0
    cdef Py_ssize_t n, size, batch_count = 1, batch, linear, offset, i, j
    cdef Py_ssize_t axis, coordinate
    cdef tuple shape
    cdef fexcept_t saved_errors
    cdef int flags, mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef bint invalid = False, overflow = False
    if a._ndim < 2:
        raise ValueError("determinant requires an array of square matrices")
    n = a._dims[a._ndim - 1]
    if n != a._dims[a._ndim - 2]:
        raise ValueError("determinant requires square matrices")
    if n and n > PY_SSIZE_T_MAX // <Py_ssize_t>sizeof(double) // n:
        raise OverflowError("matrix is too large")
    size = n * n
    if a._ndim > 2:
        shape = a._shape[: a._ndim - 2]
        result = _new_array(shape, FLOAT, False)
        batch_count = _shape_size(shape)
    if n > 3:
        work = <double*>malloc(size * sizeof(double))
        if work == NULL:
            raise MemoryError()
    try:
        _begin_float_errors(&saved_errors)
        for batch in range(batch_count):
            offset = a._offset
            linear = batch
            for axis in range(a._ndim - 3, -1, -1):
                coordinate = linear % a._dims[axis]
                linear //= a._dims[axis]
                offset += coordinate * a._steps[axis]
            if (
                size
                and a._storage.kind == FLOAT
                and a._steps[a._ndim - 1] == 1
                and a._steps[a._ndim - 2] == n
            ):
                memcpy(work, <double*>a._storage.data + offset, size * sizeof(double))
            else:
                for i in range(n):
                    for j in range(n):
                        work[i * n + j] = _read_double(
                            a._storage,
                            offset
                            + i * a._steps[a._ndim - 2]
                            + j * a._steps[a._ndim - 1],
                        )
            determinant_value = _determinant_lu(work, n, &invalid, &overflow)
            if result is not None:
                _write_double(result._storage, batch, determinant_value)
        flags = fetestexcept(mask)
        if fesetexceptflag(&saved_errors, mask) != 0:
            raise RuntimeError("could not restore floating-point exception state")
    finally:
        if n > 3:
            free(work)
    if flags & FE_DIVBYZERO:
        warnings.warn("divide by zero encountered in det", RuntimeWarning, stacklevel=2)
    if overflow or flags & FE_OVERFLOW:
        warnings.warn("overflow encountered in det", RuntimeWarning, stacklevel=2)
    if invalid or flags & FE_INVALID:
        warnings.warn("invalid value encountered in det", RuntimeWarning, stacklevel=2)
    if result is not None:
        return result
    return determinant_value


def _norm_line(nvarray a, Py_ssize_t offset, Py_ssize_t length, Py_ssize_t step):
    cdef Py_ssize_t i
    for i in range(length):
        yield (<double*>a._storage.data)[offset + i * step]


cdef extern from *:
    """
    #include <cfloat>
    #ifdef FLT_EVAL_METHOD
    static constexpr bool NVARRAY_NORM_DOUBLE_EVAL = FLT_EVAL_METHOD == 0;
    #else
    static constexpr bool NVARRAY_NORM_DOUBLE_EVAL = false;
    #endif
    """
    bint NVARRAY_NORM_DOUBLE_EVAL


@cython.cdivision(True)
cdef double _bounded_hypot(const double *values, Py_ssize_t count) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t factor_bits
    cdef double magnitude, largest = 0.0, factor, scaled, square, updated, root
    cdef double total = 1.0, product_errors = 0.0, sum_errors = 0.0
    for i in range(count):
        magnitude = c_fabs(values[i])
        if magnitude == 0.0:
            continue
        if not 1e-60 <= magnitude <= 1e60:
            return -1.0
        if magnitude > largest:
            largest = magnitude
    if not largest or count == 1:
        return largest

    # Scale by a power of two, accumulate exact square residuals and
    # addition residuals separately, and correct the rounded square root.
    factor_bits = (<uint64_t>2045 - (_float_magnitude_bits(largest) >> 52)) << 52
    memcpy(&factor, &factor_bits, sizeof(double))
    for i in range(count):
        scaled = c_fabs(values[i]) * factor
        square = scaled * scaled
        updated = total + square
        product_errors += c_fma(scaled, scaled, -square)
        sum_errors += (total - updated) + square
        total = updated
    root = c_sqrt((total - 1.0) + (product_errors + sum_errors))
    square = -(root * root)
    updated = total + square
    product_errors += c_fma(-root, root, -square)
    sum_errors += (total - updated) + square
    return (
        root + ((updated - 1.0) + (product_errors + sum_errors)) / (2.0 * root)
    ) / factor


cdef inline double _singular_column_norm(
    nvarray workspace,
    Py_ssize_t column,
    Py_ssize_t length,
    bint native,
) except? -1:
    cdef Py_ssize_t offset = column * length
    cdef double norm
    if native:
        norm = _bounded_hypot(<double*>workspace._storage.data + offset, length)
        if norm >= 0.0:
            return norm
    return math.hypot(*_norm_line(workspace, offset, length, 1))


cdef inline double _rotation_hypot(double x, double y, bint native) except? -1:
    cdef double pair[2]
    cdef double norm
    if native:
        pair[0], pair[1] = x, y
        norm = _bounded_hypot(pair, 2)
        if norm >= 0.0:
            return norm
    return math.hypot(x, y)


@cython.cdivision(True)
cdef double _norm_correlation(
    const double *left,
    const double *right,
    Py_ssize_t size,
    double left_norm,
    double right_norm,
    bint normalized,
    double *partials,
) noexcept:
    cdef Py_ssize_t i, j, used, count = 0
    cdef double x, y, high = 0.0, low = 0.0, rounded
    # Keep the rounding residuals as nonoverlapping partial sums.
    for i in range(size):
        if normalized:
            x = left[i] * right[i]
        else:
            x = (left[i] / left_norm) * (right[i] / right_norm)
        used = 0
        for j in range(count):
            y = partials[j]
            if c_fabs(x) < c_fabs(y):
                x, y = y, x
            high = x + y
            rounded = high - x
            low = y - rounded
            if low:
                partials[used] = low
                used += 1
            x = high
        count = used
        if x:
            partials[count] = x
            count += 1
    if not count:
        return 0.0
    count -= 1
    high = partials[count]
    low = 0.0
    while count:
        x = high
        count -= 1
        y = partials[count]
        high = x + y
        rounded = high - x
        low = y - rounded
        if low:
            break
    # The remaining terms on the same side of a halfway case break the tie.
    if count and (
        (low < 0.0 and partials[count - 1] < 0.0)
        or (low > 0.0 and partials[count - 1] > 0.0)
    ):
        y = low * 2.0
        x = high + y
        if x - high == y:
            high = x
    return high


cdef double _singular_norm_fallback(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    object order,
) except? -1:
    cdef Py_ssize_t m = rows, n = cols, i, j, p, q, sweep, limit
    cdef nvarray workspace, normalized_workspace
    cdef vector[double] norms, partials
    cdef vector[unsigned char] normalized
    cdef double *columns
    cdef double *left
    cdef double *right
    cdef double *unit_columns = NULL
    cdef double *unit_left
    cdef double *unit_right
    cdef double x, y, scale = 0, left_norm, right_norm, correlation
    cdef double common, alpha, beta, gamma, difference, tangent, cosine, sine
    cdef double smallest = INFINITY, largest = 0
    cdef volatile double first, second
    cdef bint changed
    cdef bint native_hypot = (
        NVARRAY_IEEE_BINARY64
        and NVARRAY_NORM_DOUBLE_EVAL
        and fegetround() == FE_TONEAREST
    )
    cdef bint cache_normalized = (
        native_hypot and rows > 1 and cols > 1 and nvarray_can_reorder_float_elements()
    )
    cdef volatile double power_exponent = 2.0
    if not m or not n:
        if order in (2, "nuc"):
            return 0.0
        raise ValueError("minimum singular value of an empty matrix")
    if m < n:
        m, n = n, m
        row_step, col_step = col_step, row_step
    for i in range(m):
        for j in range(n):
            x = _read_double(a._storage, offset + i * row_step + j * col_step)
            if not math.isfinite(x):
                raise ValueError("singular value computation requires finite values")
            x = c_fabs(x)
            if x > scale:
                scale = x
    if scale == 0:
        return 0.0
    workspace = _new_array((n, m), FLOAT, False)
    columns = <double*>workspace._storage.data
    norms.resize(n, -1.0)
    partials.resize(m)
    if cache_normalized:
        normalized_workspace = _new_array((n, m), FLOAT, False)
        unit_columns = <double*>normalized_workspace._storage.data
        normalized.resize(n, 0)
    for j in range(n):
        for i in range(m):
            columns[j * m + i] = (
                _read_double(a._storage, offset + i * row_step + j * col_step) / scale
            )
    limit = builtins.max(30, 6 * n)
    for sweep in range(limit):
        changed = False
        for p in range(n):
            left = columns + p * m
            for q in range(p + 1, n):
                right = columns + q * m
                # A rotation changes only its two columns.
                if norms[p] < 0:
                    norms[p] = _singular_column_norm(workspace, p, m, native_hypot)
                if norms[q] < 0:
                    norms[q] = _singular_column_norm(workspace, q, m, native_hypot)
                left_norm, right_norm = norms[p], norms[q]
                if left_norm == 0 or right_norm == 0:
                    continue
                if cache_normalized:
                    unit_left = unit_columns + p * m
                    unit_right = unit_columns + q * m
                    if not normalized[p]:
                        for i in range(m):
                            unit_left[i] = left[i] / left_norm
                        normalized[p] = 1
                    if not normalized[q]:
                        for i in range(m):
                            unit_right[i] = right[i] / right_norm
                        normalized[q] = 1
                    correlation = _norm_correlation(
                        unit_left,
                        unit_right,
                        m,
                        left_norm,
                        right_norm,
                        True,
                        partials.data(),
                    )
                else:
                    correlation = _norm_correlation(
                        left, right, m, left_norm, right_norm, False, partials.data()
                    )
                if c_fabs(correlation) <= 2.220446049250313e-16:
                    continue
                common = left_norm if left_norm >= right_norm else right_norm
                x = left_norm / common
                y = right_norm / common
                if native_hypot:
                    alpha = c_pow(x, power_exponent)
                    beta = c_pow(y, power_exponent)
                else:
                    alpha = (<object>x) ** 2
                    beta = (<object>y) ** 2
                gamma = correlation * x
                gamma *= y
                if gamma == 0:
                    continue
                difference = beta - alpha
                if difference == 0:
                    tangent = c_copysign(1.0, gamma)
                else:
                    tangent = (2 * gamma) / (
                        difference
                        + c_copysign(
                            _rotation_hypot(difference, 2 * gamma, native_hypot),
                            difference,
                        )
                    )
                cosine = 1.0 / _rotation_hypot(1.0, tangent, native_hypot)
                sine = cosine * tangent
                for i in range(m):
                    x = left[i]
                    y = right[i]
                    first = cosine * x
                    second = sine * y
                    left[i] = first - second
                    first = sine * x
                    second = cosine * y
                    right[i] = first + second
                norms[p] = norms[q] = -1.0
                if cache_normalized:
                    normalized[p] = normalized[q] = 0
                changed = True
        if not changed:
            break
    else:
        raise ArithmeticError("singular value computation did not converge")
    for j in range(n):
        x = norms[j]
        if x < 0:
            x = _singular_column_norm(workspace, j, m, native_hypot)
        x *= scale
        columns[j * m] = x
        if x < smallest:
            smallest = x
        if x > largest:
            largest = x
    if order == "nuc":
        return builtins.sum(_norm_line(workspace, 0, n, m))
    return largest if order == 2 else smallest


def _norm_terms(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    bint square,
):
    cdef Py_ssize_t i, j
    cdef double value
    for i in range(rows):
        for j in range(cols):
            value = _read_double(a._storage, offset + i * row_step + j * col_step)
            if square:
                yield value * value
            else:
                yield c_fabs(value)


cdef inline void _accumulate_power_norm_term(
    double term,
    double *total,
    double *correction,
) noexcept:
    cdef double previous = total[0]
    cdef double updated = previous + term
    if previous >= term:
        correction[0] += (previous - updated) + term
    else:
        correction[0] += (term - updated) + previous
    total[0] = updated


@cython.cdivision(True)
cdef double _bounded_float_power_norm(
    const double *source,
    Py_ssize_t size,
    Py_ssize_t step,
    double exponent,
) noexcept:
    cdef Py_ssize_t i = 0, start, end, done = 0
    cdef uint64_t outside, low = _float_magnitude_bits(0.0625)
    cdef uint64_t width = _float_magnitude_bits(16.0) - low
    cdef double terms[4]
    cdef double total = 0.0, correction = 0.0
    for start in range(0, size, 64):
        end = start + min(64, size - start)
        outside = 0
        for i in range(start, end):
            outside |= _float_magnitude_bits(source[i * step]) - low > width
        if outside:
            return -1.0
    if step == 1 and size >= 32 and nvarray_can_reorder_float_elements():
        # Keep the compensated accumulation in logical order. Group the
        # scalar power calls so the processor can overlap independent work.
        done = size - size % 4
        for i in range(0, done, 4):
            terms[0] = c_pow(c_fabs(source[i]), exponent)
            terms[1] = c_pow(c_fabs(source[i + 1]), exponent)
            terms[2] = c_pow(c_fabs(source[i + 2]), exponent)
            terms[3] = c_pow(c_fabs(source[i + 3]), exponent)
            _accumulate_power_norm_term(terms[0], &total, &correction)
            _accumulate_power_norm_term(terms[1], &total, &correction)
            _accumulate_power_norm_term(terms[2], &total, &correction)
            _accumulate_power_norm_term(terms[3], &total, &correction)
    for i in range(done, size):
        _accumulate_power_norm_term(
            c_pow(c_fabs(source[i * step]), exponent), &total, &correction
        )
    if correction:
        total += correction
    return c_pow(total, 1.0 / exponent)


cdef double _vector_norm_fallback(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t n,
    Py_ssize_t step,
    object order,
) except? -1:
    cdef Py_ssize_t i, nonzero_count = 0
    cdef double x, smallest = INFINITY, largest = 0.0
    cdef double exponent, reciprocal, term, updated, total = 0.0, correction = 0.0
    cdef bint count_nonzero = order == 0
    if count_nonzero:
        for i in range(n):
            nonzero_count += _read_double(a._storage, offset + i * step) != 0
        return <double>nonzero_count
    if (
        a._storage.kind == FLOAT
        and n
        and type(order) is float
        and NVARRAY_IEEE_BINARY64
    ):
        exponent = PyFloat_AS_DOUBLE(order)
        if (
            0.125 <= c_fabs(exponent) <= 8.0
            and not _scalar_power_mode(exponent)
            and not _current_vector_math()
        ):
            x = _bounded_float_power_norm(
                <const double*>a._storage.data + offset, n, step, exponent
            )
            if x >= 0.0:
                return x
    for i in range(n):
        x = c_fabs(_read_double(a._storage, offset + i * step))
        if c_isnan(x):
            return float("nan")
        if x < smallest:
            smallest = x
        if x > largest:
            largest = x
    if order == math.inf or order == -math.inf:
        if not n and order == -math.inf:
            raise ValueError("minimum norm of an empty vector")
        return largest if order == math.inf else smallest
    if order is None or order == 2:
        return math.sqrt(builtins.sum(_norm_terms(a, offset, 1, n, 0, step, True)))
    if order == 1:
        return builtins.sum(_norm_terms(a, offset, 1, n, 0, step, False))
    if not isinstance(order, numbers.Real):
        raise ValueError("invalid norm order for vectors")
    if order < 0 and smallest == 0:
        warnings.warn(
            "divide by zero encountered in power", RuntimeWarning, stacklevel=2
        )
        return 0.0
    # This domain keeps both the power terms and the final power finite.
    # Accumulate in input order with the same compensation as Python sum().
    if n and type(order) is float and smallest >= 0.0625 and largest <= 16.0:
        exponent = PyFloat_AS_DOUBLE(order)
        if (
            0.125 <= c_fabs(exponent) <= 8.0
            and not _scalar_power_mode(exponent)
            and not _current_vector_math()
        ):
            reciprocal = 1.0 / exponent
            for i in range(n):
                x = c_fabs(_read_double(a._storage, offset + i * step))
                term = c_pow(x, exponent)
                updated = total + term
                if total >= term:
                    correction += (total - updated) + term
                else:
                    correction += (term - updated) + total
                total = updated
            if correction:
                total += correction
            return c_pow(total, reciprocal)
    return power(
        builtins.sum(
            power(x, order) for x in _norm_terms(a, offset, 1, n, 0, step, False)
        ),
        1.0 / order,
    )


def _norm_vector_values(values, order):
    cdef nvarray a = _as_array(values)
    return _vector_norm_fallback(a, a._offset, a._dims[0], a._steps[0], order)


@cython.cdivision(True)
cdef bint _ordinary_vector_norm(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t n,
    Py_ssize_t step,
    object order,
    double *answer,
) except -1:
    cdef double *source
    cdef double x, term, total = 0.0, correction = 0.0, next_total, exponent
    cdef double power_terms[2048]
    cdef Py_ssize_t i
    cdef uint64_t magnitude
    cdef int mode, guarded = -1
    if (
        a._storage.kind != FLOAT
        or not n
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or fegetround() != FE_TONEAREST
        or (type(order) is not int and type(order) is not float)
    ):
        return False
    if order == 0:
        mode = 0
    elif order == 1:
        mode = 1
    elif order == 2:
        mode = 2
    elif order == -1:
        mode = -1
    elif order == -2:
        mode = -2
    elif order == 3:
        mode = 3
    elif order == INFINITY:
        mode = 4
    elif order == -INFINITY:
        mode = -4
    else:
        return False
    source = <double*>a._storage.data + offset
    if (
        mode == 1
        and step == 1
        and n >= 128
        and nvarray_norm_exact_abs_sum(source, n, answer)
    ):
        return True
    if mode in (4, -4) and step == 1 and n >= 16:
        guarded = nvarray_norm_extreme(source, n, mode == 4, answer)
        if guarded >= 0:
            return guarded == 1
    if (
        NVARRAY_ARM64_KERNELS
        and step == 1
        and n >= 64
        and (mode == 1 or (mode == 2 and n % 8 == 0))
    ):
        guarded = nvarray_norm_abs_sum_neon(source, n, answer, mode == 2)
        if guarded >= 0:
            if guarded == 1 and mode == 2:
                answer[0] = c_sqrt(answer[0])
            return guarded == 1
    if NVARRAY_ARM64_KERNELS and -2 <= mode <= 3 and step == 1 and n >= 16:
        guarded = nvarray_norm_guard_neon(source, n, mode >= 0)
        if guarded == 0:
            return False
    if guarded < 0:
        for i in range(n):
            magnitude = _float_magnitude_bits(source[i * step])
            if (
                magnitude > _float_magnitude_bits(1e50)
                or (magnitude != 0 and magnitude < _float_magnitude_bits(1e-50))
                or (magnitude == 0 and mode in (-1, -2))
            ):
                return False
    if mode == 0:
        for i in range(n):
            total += source[i * step] != 0
        answer[0] = total
        return True
    if mode in (4, -4):
        total = c_fabs(source[0])
        for i in range(1, n):
            x = c_fabs(source[i * step])
            if (mode == 4 and x > total) or (mode == -4 and x < total):
                total = x
        answer[0] = total
        return True
    if mode == 1:
        if step == 1:
            for i in range(n):
                term = c_fabs(source[i])
                next_total = total + term
                if total >= term:
                    correction += (total - next_total) + term
                else:
                    correction += (term - next_total) + total
                total = next_total
        else:
            for i in range(n):
                term = c_fabs(source[i * step])
                next_total = total + term
                if total >= term:
                    correction += (total - next_total) + term
                else:
                    correction += (term - next_total) + total
                total = next_total
        answer[0] = total + correction
        return True
    if mode == 2 and step == 1:
        for i in range(n):
            term = source[i] * source[i]
            next_total = total + term
            if total >= term:
                correction += (total - next_total) + term
            else:
                correction += (term - next_total) + total
            total = next_total
        answer[0] = c_sqrt(total + correction)
        return True
    if not NVARRAY_COMMON_KERNELS and mode in (-2, 3) and step == 1 and n >= 64:
        exponent = -2.0 if mode == -2 else 3.0
        if 512 <= n <= 2048 and nvarray_parallel_power_norm(
            source, power_terms, n, 0, exponent
        ):
            for i in range(n):
                _accumulate_power_norm_term(power_terms[i], &total, &correction)
        else:
            for i in range(n):
                _accumulate_power_norm_term(
                    c_pow(c_fabs(source[i]), exponent), &total, &correction
                )
        answer[0] = c_pow(total + correction, -0.5 if mode == -2 else 1.0 / 3.0)
        return True
    for i in range(n):
        x = c_fabs(source[i * step])
        if mode == 1:
            term = x
        elif mode == 2:
            term = x * x
        elif mode == -1:
            term = 1.0 / x
        else:
            exponent = -2.0 if mode == -2 else 3.0
            term = c_pow(x, exponent)
        next_total = total + term
        if c_fabs(total) >= c_fabs(term):
            correction += (total - next_total) + term
        else:
            correction += (term - next_total) + total
        total = next_total
    total += correction
    if mode == 1:
        answer[0] = total
    elif mode == 2:
        answer[0] = c_sqrt(total)
    elif mode == -1:
        answer[0] = 1.0 / total
    elif mode == -2:
        answer[0] = c_pow(total, -0.5)
    else:
        answer[0] = c_pow(total, 1.0 / 3.0)
    return True


@cython.cdivision(True)
cdef bint _ordinary_matrix_norm(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    object order,
    double *answer,
) except -1:
    cdef double *source
    cdef double x, term, total = 0.0, correction = 0.0, next_total, value
    cdef Py_ssize_t i, j, count, length, outer_step, inner_step
    cdef uint64_t magnitude
    cdef bint frobenius, minimum
    if (
        a._storage.kind != FLOAT
        or not rows
        or not cols
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or fegetround() != FE_TONEAREST
    ):
        return False
    frobenius = order is None or (type(order) is str and order in ("fro", "f"))
    if not frobenius and type(order) is not int and type(order) is not float:
        return False
    if not frobenius and order not in (1, -1, INFINITY, -INFINITY):
        return False
    source = <double*>a._storage.data + offset
    if frobenius:
        for i in range(rows):
            for j in range(cols):
                x = source[i * row_step + j * col_step]
                magnitude = _float_magnitude_bits(x)
                if magnitude > _float_magnitude_bits(1e50) or (
                    magnitude != 0 and magnitude < _float_magnitude_bits(1e-50)
                ):
                    return False
        for i in range(rows):
            for j in range(cols):
                x = source[i * row_step + j * col_step]
                term = x * x
                next_total = total + term
                if c_fabs(total) >= c_fabs(term):
                    correction += (total - next_total) + term
                else:
                    correction += (term - next_total) + total
                total = next_total
        answer[0] = c_sqrt(total + correction)
        return True
    if order == 1 or order == -1:
        count, length, outer_step, inner_step = cols, rows, col_step, row_step
    else:
        count, length, outer_step, inner_step = rows, cols, row_step, col_step
    minimum = order == -1 or order == -INFINITY
    for i in range(count):
        if not _ordinary_vector_norm(
            a, offset + i * outer_step, length, inner_step, 1, &value
        ):
            return False
        if i == 0 or (minimum and value < total) or (not minimum and value > total):
            total = value
    answer[0] = total
    return True


cdef inline double _jacobi_squared_norm(const double *column, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t magnitude
    cdef uint64_t smallest = _float_magnitude_bits(1.0)
    cdef double x, total = 0.0
    # A nonzero entry in this domain can be squared without underflow.
    for i in range(size):
        magnitude = _float_magnitude_bits(column[i])
        if magnitude and magnitude < smallest:
            smallest = magnitude
    if smallest < _float_magnitude_bits(1e-100):
        return -1.0
    for i in range(size):
        x = column[i]
        total += x * x
    return total


@cython.cdivision(True)
cdef inline double _norm_dot(
    const double *left,
    const double *right,
    Py_ssize_t size,
) noexcept:
    cdef Py_ssize_t i, stop = size - size % 4
    cdef double sum0 = 0.0, sum1 = 0.0, sum2 = 0.0, sum3 = 0.0
    for i in range(0, stop, 4):
        sum0 += left[i] * right[i]
        sum1 += left[i + 1] * right[i + 1]
        sum2 += left[i + 2] * right[i + 2]
        sum3 += left[i + 3] * right[i + 3]
    sum0 = (sum0 + sum1) + (sum2 + sum3)
    for i in range(stop, size):
        sum0 += left[i] * right[i]
    return sum0


@cython.cdivision(True)
cdef bint _gram_nuclear_norm(
    const double *columns,
    Py_ssize_t m,
    Py_ssize_t n,
    double *answer,
) noexcept:
    cdef double gram[32][32]
    cdef double diagonal[32]
    cdef double edge[32]
    cdef double u[32]
    cdef double work[32]
    cdef double length, component, projection, shift, radius, gap, g, p, q
    cdef double sine, cosine, lower, upper, total = 0.0
    cdef Py_ssize_t i, j, k, end, iteration
    for i in range(n):
        for j in range(i + 1):
            gram[i][j] = gram[j][i] = _norm_dot(columns + i * m, columns + j * m, m)

    # Householder similarity reduces the Gram matrix to tridiagonal form.
    for k in range(n - 2):
        diagonal[k] = gram[k][k]
        length = c_sqrt(_norm_dot(&gram[k][k + 1], &gram[k][k + 1], n - k - 1))
        if length <= 2.220446049250313e-16 * (diagonal[k] + 1.0):
            edge[k] = 0.0
            continue
        edge[k] = -c_copysign(length, gram[k][k + 1])
        component = gram[k][k + 1] - edge[k]
        shift = 1.0 / c_sqrt(2.0 * length * c_fabs(component))
        u[k + 1] = component * shift
        for i in range(k + 2, n):
            u[i] = gram[k][i] * shift
        for i in range(k + 1, n):
            work[i] = 2.0 * _norm_dot(&gram[i][k + 1], &u[k + 1], n - k - 1)
        projection = _norm_dot(&u[k + 1], &work[k + 1], n - k - 1)
        for i in range(k + 1, n):
            work[i] -= projection * u[i]
        for i in range(k + 1, n):
            for j in range(k + 1, i + 1):
                gram[i][j] = gram[j][i] = gram[i][j] - u[i] * work[j] - work[i] * u[j]
    diagonal[n - 2] = gram[n - 2][n - 2]
    diagonal[n - 1] = gram[n - 1][n - 1]
    edge[n - 2] = gram[n - 2][n - 1]
    edge[n - 1] = 0.0

    # Implicit QL steps with Wilkinson shifts need only the two diagonals.
    # See Bowdler, Martin, Reinsch and Wilkinson, Numer. Math. 11 (1968).
    for k in range(n):
        for iteration in range(30):
            for end in range(k, n - 1):
                if c_fabs(edge[end]) <= 2.220446049250313e-16 * (
                    c_fabs(diagonal[end]) + c_fabs(diagonal[end + 1])
                ):
                    break
            else:
                end = n - 1
            if end == k:
                break
            gap = 0.5 * (diagonal[k + 1] - diagonal[k])
            radius = c_sqrt(gap * gap + edge[k] * edge[k])
            shift = edge[k] * (edge[k] / (gap + c_copysign(radius, gap)))
            g = diagonal[end] - diagonal[k] + shift
            sine, cosine, p = 1.0, 1.0, 0.0
            for i in range(end - 1, k - 1, -1):
                q = sine * edge[i]
                component = cosine * edge[i]
                radius = c_sqrt(g * g + q * q)
                edge[i + 1] = radius
                if radius <= 1e-140:
                    return False
                sine, cosine = q / radius, g / radius
                g = diagonal[i + 1] - p
                length = (diagonal[i] - g) * sine + 2.0 * cosine * component
                p = sine * length
                diagonal[i + 1] = g + p
                g = cosine * length - component
            diagonal[k] -= p
            edge[k] = g
            edge[end] = 0.0
        else:
            return False
    lower, upper = INFINITY, 0.0
    for i in range(n):
        if not diagonal[i] > 0.0:
            return False
        if diagonal[i] < lower:
            lower = diagonal[i]
        if diagonal[i] > upper:
            upper = diagonal[i]
    # Forming A^T A squares the condition number. Use the direct Jacobi
    # iteration when small singular values could lose significant digits.
    if lower <= 1e-4 * upper:
        return False
    for i in range(n):
        total += c_sqrt(diagonal[i])
    answer[0] = total
    return True


@cython.cdivision(True)
cdef bint _ordinary_matrix_singular_norm(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    object order,
    double *answer,
) except -1:
    cdef double data[1024]
    cdef double squared_norms[32]
    cdef double norms[32]
    cdef const double *source
    cdef double *left
    cdef double *right
    cdef double x, y, scale = 0.0, alpha, beta, gamma, difference, magnitude_x, magnitude_difference
    cdef double tangent, cosine, sine, smallest = INFINITY, largest = 0.0, total = 0.0
    cdef Py_ssize_t i, j, p, q, m, n, sweep, limit
    cdef uint64_t magnitude
    cdef bint changed, used_gram
    cdef fexcept_t saved_errors
    cdef int speculative_flags = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW | FE_UNDERFLOW
    if (
        a._storage.kind != FLOAT
        or rows <= 0
        or cols <= 0
        or rows > 32
        or cols > 32
        or not NVARRAY_IEEE_BINARY64
        or not NVARRAY_NORM_DOUBLE_EVAL
        or fegetround() != FE_TONEAREST
        or not nvarray_can_reorder_float_elements()
        or (type(order) is not int and type(order) is not str)
        or order not in (2, -2, "nuc")
    ):
        return False
    source = <double*>a._storage.data + offset
    m, n = rows, cols
    if m < n:
        m, n = n, m
        row_step, col_step = col_step, row_step
    for j in range(n):
        for i in range(m):
            x = source[i * row_step + j * col_step]
            magnitude = _float_magnitude_bits(x)
            if magnitude > _float_magnitude_bits(1e50) or (
                magnitude != 0 and magnitude < _float_magnitude_bits(1e-50)
            ):
                return False
            x = c_fabs(x)
            if x > scale:
                scale = x
    if scale == 0.0:
        answer[0] = 0.0
        return True
    for j in range(n):
        squared_norms[j] = -1.0
        for i in range(m):
            data[j * m + i] = source[i * row_step + j * col_step] / scale
    if (
        n > 8
        and order == "nuc"
        and fegetexceptflag(&saved_errors, speculative_flags) == 0
    ):
        used_gram = _gram_nuclear_norm(data, m, n, answer)
        if fesetexceptflag(&saved_errors, speculative_flags) != 0:
            raise RuntimeError("could not restore floating-point exception state")
        if used_gram:
            answer[0] *= scale
            return True
    limit = 6 * n if 6 * n > 30 else 30
    for sweep in range(limit):
        changed = False
        for p in range(n):
            left = data + p * m
            for q in range(p + 1, n):
                right = data + q * m
                if squared_norms[p] < 0.0:
                    squared_norms[p] = _jacobi_squared_norm(left, m)
                    if squared_norms[p] < 0.0:
                        return False
                    norms[p] = c_sqrt(squared_norms[p])
                if squared_norms[q] < 0.0:
                    squared_norms[q] = _jacobi_squared_norm(right, m)
                    if squared_norms[q] < 0.0:
                        return False
                    norms[q] = c_sqrt(squared_norms[q])
                alpha, beta = squared_norms[p], squared_norms[q]
                if alpha == 0.0 or beta == 0.0:
                    continue
                gamma = _norm_dot(left, right, m)
                # Allow for rounding in the dot product of the scaled columns.
                if c_fabs(gamma) <= 8.881784197001252e-16 * norms[p] * norms[q]:
                    continue
                difference = beta - alpha
                if difference == 0.0:
                    tangent = c_copysign(1.0, gamma)
                else:
                    x = 2.0 * gamma
                    magnitude_x = c_fabs(x)
                    magnitude_difference = c_fabs(difference)
                    # Avoid squaring a negligible term or an unscaled tiny pair.
                    if magnitude_x < 1.4901161193847656e-8 * magnitude_difference:
                        y = magnitude_difference
                    elif magnitude_difference < 1.4901161193847656e-8 * magnitude_x:
                        y = magnitude_x
                    elif magnitude_x < 1e-140 or magnitude_difference < 1e-140:
                        return False
                    else:
                        y = c_sqrt(difference * difference + x * x)
                    tangent = x / (difference + c_copysign(y, difference))
                    if c_fabs(tangent) < 1e-100:
                        return False
                cosine = 1.0
                if c_fabs(tangent) >= 1.4901161193847656e-8:
                    cosine = 1.0 / c_sqrt(1.0 + tangent * tangent)
                sine = cosine * tangent
                for i in range(m):
                    x = left[i]
                    y = right[i]
                    left[i] = cosine * x - sine * y
                    right[i] = sine * x + cosine * y
                squared_norms[p] = squared_norms[q] = -1.0
                changed = True
        if not changed:
            break
    else:
        return False
    for j in range(n):
        if squared_norms[j] < 0.0:
            x = _jacobi_squared_norm(data + j * m, m)
            if x < 0.0:
                return False
            norms[j] = c_sqrt(x)
        x = norms[j] * scale
        if x < smallest:
            smallest = x
        if x > largest:
            largest = x
        total += x
    if smallest < largest * 1e-10:
        return False
    if order == 2:
        answer[0] = largest
    elif order == -2:
        answer[0] = smallest
    else:
        answer[0] = total
    return True


@cython.cdivision(True)
cdef bint _exact_integral_norm(
    nvarray a,
    Py_ssize_t offset,
    Py_ssize_t size,
    Py_ssize_t step,
    bint squared,
    double *answer,
) noexcept:
    cdef const int64_t *ints
    cdef const unsigned char *bools
    cdef Py_ssize_t i
    cdef uint64_t limit, largest = 0, total = 0, magnitude
    cdef int64_t x
    if not size:
        return False
    if step < 0:
        offset += (size - 1) * step
        step = -step
    # Every term and the accumulated sum must be exactly representable
    # in binary64. Unsigned accumulation also makes the rejected trial
    # safe for INT64_MIN and values outside this bounded domain.
    limit = (<uint64_t>1 << 53) // size
    if not limit:
        return False
    if a._storage.kind == BOOL:
        bools = <const unsigned char*>a._storage.data + offset
        if step == 1:
            for i in range(size):
                total += bools[i] != 0
        else:
            for i in range(size):
                total += bools[i * step] != 0
        if total > (<uint64_t>1 << 53):
            return False
    else:
        ints = <const int64_t*>a._storage.data + offset
        if squared:
            magnitude = <uint64_t>1 << 26
            while magnitude > limit // magnitude:
                magnitude >>= 1
            limit = magnitude
            if step == 1:
                for i in range(size):
                    x = ints[i]
                    magnitude = -<uint64_t>x if x < 0 else <uint64_t>x
                    largest = max(largest, magnitude)
                    total += magnitude * magnitude
            else:
                for i in range(size):
                    x = ints[i * step]
                    magnitude = -<uint64_t>x if x < 0 else <uint64_t>x
                    largest = max(largest, magnitude)
                    total += magnitude * magnitude
        else:
            if step == 1:
                for i in range(size):
                    x = ints[i]
                    magnitude = -<uint64_t>x if x < 0 else <uint64_t>x
                    largest = max(largest, magnitude)
                    total += magnitude
            else:
                for i in range(size):
                    x = ints[i * step]
                    magnitude = -<uint64_t>x if x < 0 else <uint64_t>x
                    largest = max(largest, magnitude)
                    total += magnitude
        if largest > limit:
            return False
    answer[0] = c_sqrt(<double>total) if squared else <double>total
    return True


@cython.cdivision(True)
cdef bint _short_integral_squared_norm_rows(
    nvarray a, double *target, Py_ssize_t rows, Py_ssize_t width
) noexcept:
    cdef const int64_t *ints
    cdef const unsigned char *bools
    cdef Py_ssize_t i, j
    cdef uint64_t total
    cdef int64_t x
    cdef int64_t bound = <int64_t>1 << (25 if width <= 4 else 24)
    if a._storage.kind == BOOL:
        bools = <const unsigned char*>a._storage.data + a._offset
        for i in range(rows):
            total = 0
            for j in range(width):
                total += bools[i * width + j] != 0
            target[i] = c_sqrt(<double>total)
    else:
        ints = <const int64_t*>a._storage.data + a._offset
        # Up to sixteen terms of the selected size sum exactly in binary64.
        for i in range(rows * width):
            if ints[i] < -bound or ints[i] > bound:
                return False
        for i in range(rows):
            total = 0
            for j in range(width):
                x = ints[i * width + j]
                total += <uint64_t>(x * x)
            target[i] = c_sqrt(<double>total)
    return True


@cython.cdivision(True)
cdef bint _short_squared_norm_rows(
    const double *source, double *target, Py_ssize_t rows, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t i, j, lane, done = 0
    cdef uint64_t magnitude
    cdef double term, total, correction, updated
    cdef double totals[4], corrections[4]
    for i in range(rows * width):
        magnitude = _float_magnitude_bits(source[i])
        if magnitude > _float_magnitude_bits(1e50) or (
            magnitude != 0 and magnitude < _float_magnitude_bits(1e-50)
        ):
            return False
    if width > 4:
        done = rows - rows % 4
        for i in range(0, done, 4):
            for lane in range(4):
                totals[lane] = corrections[lane] = 0.0
            for j in range(width):
                for lane in range(4):
                    term = (
                        source[(i + lane) * width + j] * source[(i + lane) * width + j]
                    )
                    _accumulate_power_norm_term(term, &totals[lane], &corrections[lane])
            for lane in range(4):
                target[i + lane] = c_sqrt(totals[lane] + corrections[lane])
    for i in range(done, rows):
        total = correction = 0.0
        for j in range(width):
            term = source[i * width + j] * source[i * width + j]
            updated = total + term
            if total >= term:
                correction += (total - updated) + term
            else:
                correction += (term - updated) + total
            total = updated
        target[i] = c_sqrt(total + correction)
    return True


ctypedef fused _norm_input_type:
    double
    int64_t
    unsigned char


@cython.cdivision(True)
cdef bint _short_norm_batch(
    const _norm_input_type *source,
    double *target,
    Py_ssize_t batches,
    Py_ssize_t batch_step,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    bint squared,
    bint minimum,
) noexcept:
    cdef Py_ssize_t b, i, j
    cdef const _norm_input_type *matrix
    cdef _norm_input_type x
    cdef uint64_t magnitude
    cdef int64_t bound = (<int64_t>1 << 24) if squared else (<int64_t>1 << 48)
    cdef double total, correction, term, best, line
    cdef uint64_t integer_total
    if _norm_input_type is double or _norm_input_type is int64_t:
        for b in range(batches):
            matrix = source + b * batch_step
            for i in range(rows):
                for j in range(cols):
                    x = matrix[i * row_step + j * col_step]
                    if _norm_input_type is double:
                        magnitude = _float_magnitude_bits(x)
                        if magnitude > _float_magnitude_bits(1e50) or (
                            magnitude != 0 and magnitude < _float_magnitude_bits(1e-50)
                        ):
                            return False
                    else:
                        if x < -bound or x > bound:
                            return False
    for b in range(batches):
        matrix = source + b * batch_step
        total = correction = 0.0
        integer_total = 0
        best = INFINITY if minimum else 0.0
        for i in range(rows):
            if not squared:
                total = correction = 0.0
                integer_total = 0
            for j in range(cols):
                x = matrix[i * row_step + j * col_step]
                if _norm_input_type is double:
                    term = x * x if squared else c_fabs(x)
                    _accumulate_power_norm_term(term, &total, &correction)
                elif _norm_input_type is not int64_t:
                    integer_total += x != 0
                else:
                    integer_total += <uint64_t>(
                        x * x if squared else (-x if x < 0 else x)
                    )
            if not squared:
                if _norm_input_type is double:
                    line = total + correction
                else:
                    line = <double>integer_total
                if (minimum and line < best) or (not minimum and line > best):
                    best = line
        if squared:
            if _norm_input_type is double:
                best = c_sqrt(total + correction)
            else:
                best = c_sqrt(<double>integer_total)
        target[b] = best
    return True


cdef bint _short_norm_batch_typed(
    nvarray a,
    nvarray result,
    Py_ssize_t batch_step,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    bint squared,
    bint minimum,
) noexcept:
    cdef double *target = <double*>result._storage.data
    cdef Py_ssize_t batches = _array_size(result)
    if a._storage.kind == FLOAT:
        return _short_norm_batch(
            <const double*>a._storage.data + a._offset,
            target,
            batches,
            batch_step,
            rows,
            cols,
            row_step,
            col_step,
            squared,
            minimum,
        )
    if a._storage.kind == INT:
        return _short_norm_batch(
            <const int64_t*>a._storage.data + a._offset,
            target,
            batches,
            batch_step,
            rows,
            cols,
            row_step,
            col_step,
            squared,
            minimum,
        )
    return _short_norm_batch(
        <const unsigned char*>a._storage.data + a._offset,
        target,
        batches,
        batch_step,
        rows,
        cols,
        row_step,
        col_step,
        squared,
        minimum,
    )


cdef object _norm_options(object value, object order, object axis, bint keepdims):
    cdef nvarray a = _as_array(value), result
    cdef tuple axes, shape
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t result_ndim = 0, lines, width, outer_step, inner_step
    cdef Py_ssize_t remaining_dims[4]
    cdef Py_ssize_t remaining_steps[4]
    cdef Py_ssize_t remaining_ndim = 0
    cdef Py_ssize_t i, j, k, linear, coord, offset, row_axis, col_axis = 0
    cdef double answer, total, exponent
    cdef double *target
    cdef const double *source
    cdef uint64_t low, span, outside
    cdef bint minimum, saw_nan
    if axis is None:
        if order is None:
            axes = tuple(range(a._ndim))
        elif a._ndim <= 2:
            axes = tuple(range(a._ndim))
        else:
            raise ValueError("improper number of dimensions to norm")
    else:
        axes = _axes_tuple(axis, a._ndim)
    if len(axes) not in (1, 2):
        raise ValueError("axis must specify one vector axis or two matrix axes")
    if len(axes) == 1 and order is None:
        order = 2
    if not _array_size(a):
        # Validate even when the output has no elements and no reduction
        # body will execute.
        row_axis = axes[0]
        if len(axes) == 1:
            if not isinstance(order, numbers.Real):
                raise ValueError("invalid norm order for vectors")
            if order == -INFINITY and not a._dims[row_axis]:
                raise ValueError("minimum norm of an empty vector")
        else:
            col_axis = axes[1]
            if order not in (
                None,
                "fro",
                "f",
                "nuc",
                1,
                -1,
                2,
                -2,
                INFINITY,
                -INFINITY,
            ):
                raise ValueError("invalid norm order for matrices")
            if (
                (order == -1 and not a._dims[col_axis])
                or (order == -INFINITY and not a._dims[row_axis])
                or (order == -2 and (not a._dims[row_axis] or not a._dims[col_axis]))
            ):
                raise ValueError("minimum norm of an empty matrix")
    if (
        a._storage.kind != FLOAT
        and not keepdims
        and NVARRAY_IEEE_BINARY64
        and fegetround() == FE_TONEAREST
        and nvarray_can_reorder_float_elements()
    ):
        if (
            a._ndim == 1
            and len(axes) == 1
            and type(order) in (int, float)
            and order in (1, 2)
        ):
            if _exact_integral_norm(
                a, a._offset, a._dims[0], a._steps[0], order == 2, &answer
            ):
                return answer
        elif (
            a._ndim == 2
            and len(axes) == 2
            and (order is None or type(order) is str and order in ("fro", "f"))
            and (
                (a._dims[1] <= 1 or a._steps[1] in (1, -1))
                and (a._dims[0] <= 1 or a._steps[0] in (a._dims[1], -a._dims[1]))
                or (a._dims[0] <= 1 or a._steps[0] in (1, -1))
                and (a._dims[1] <= 1 or a._steps[1] in (a._dims[0], -a._dims[0]))
            )
        ):
            offset = a._offset
            for j in range(2):
                if a._steps[j] < 0:
                    offset += (a._dims[j] - 1) * a._steps[j]
            if _exact_integral_norm(a, offset, _array_size(a), 1, True, &answer):
                return answer
    if (
        a._storage.kind != FLOAT
        and a._ndim >= 2
        and NVARRAY_IEEE_BINARY64
        and fegetround() == FE_TONEAREST
        and nvarray_can_reorder_float_elements()
        and type(order) in (int, float)
    ):
        if a._ndim == 2 and len(axes) == 2 and order in (1, -1, INFINITY, -INFINITY):
            row_axis = axes[0]
            col_axis = axes[1]
            if order in (INFINITY, -INFINITY):
                row_axis, col_axis = col_axis, row_axis
            lines, width = a._dims[col_axis], a._dims[row_axis]
            outer_step, inner_step = a._steps[col_axis], a._steps[row_axis]
            if lines and width:
                minimum = order == -1 or order == -INFINITY
                total = INFINITY if minimum else 0.0
                for i in range(lines):
                    if not _exact_integral_norm(
                        a, a._offset + i * outer_step, width, inner_step, False, &answer
                    ):
                        break
                    if (minimum and answer < total) or (not minimum and answer > total):
                        total = answer
                else:
                    if not keepdims:
                        return total
                    result = _new_array((1, 1), FLOAT, False)
                    (<double*>result._storage.data)[0] = total
                    return result
        elif (
            len(axes) == 1
            and axes[0] == a._ndim - 1
            and order == 2
            and _is_contiguous(a)
            and 1 <= a._dims[a._ndim - 1] <= 4
        ):
            shape = a._shape[: a._ndim - 1]
            if keepdims:
                shape += (1,)
            result = _new_array(shape, FLOAT, False)
            if _short_integral_squared_norm_rows(
                a, <double*>result._storage.data,
                _array_size(result),
                a._dims[a._ndim - 1],
            ):
                return result
    if (
        a._ndim >= 2
        and NVARRAY_IEEE_BINARY64
        and fegetround() == FE_TONEAREST
        and nvarray_can_reorder_float_elements()
    ):
        if (
            len(axes) == 1
            and axes[0] == a._ndim - 1
            and type(order) in (int, float)
            and order == 2
            and 1 <= a._dims[a._ndim - 1] <= 4
            and _regular_prefix_step(a._dims, a._steps, a._ndim - 1, &outer_step)
        ):
            shape = a._shape[: a._ndim - 1]
            if keepdims:
                shape += (1,)
            result = _new_array(shape, FLOAT, False)
            width = a._dims[a._ndim - 1]
            if a._storage.kind == FLOAT and _is_contiguous(a):
                if _short_squared_norm_rows(
                    <const double*
                    >a._storage.data + a._offset,
                    <double*
                    >result._storage.data,
                    _array_size(result),
                    width,
                ):
                    return result
            elif _short_norm_batch_typed(
                a, result, outer_step, 1, width, 0, a._steps[a._ndim - 1], True, False
            ):
                return result
        elif (
            a._ndim >= 3
            and len(axes) == 2
            and axes in ((a._ndim - 2, a._ndim - 1), (a._ndim - 1, a._ndim - 2))
            and 1 <= a._dims[a._ndim - 2] <= 4
            and 1 <= a._dims[a._ndim - 1] <= 4
            and _regular_prefix_step(a._dims, a._steps, a._ndim - 2, &outer_step)
        ):
            row_axis, col_axis = axes
            shape = a._shape[: a._ndim - 2]
            if keepdims:
                shape += (1, 1)
            if order is None or type(order) is str and order in ("fro", "f"):
                result = _new_array(shape, FLOAT, False)
                width = a._dims[row_axis] * a._dims[col_axis]
                if _is_contiguous(a) and (
                    a._storage.kind != FLOAT or row_axis < col_axis
                ):
                    if a._storage.kind == FLOAT:
                        if _short_squared_norm_rows(
                            <const double*
                            >a._storage.data + a._offset,
                            <double*
                            >result._storage.data,
                            _array_size(result),
                            width,
                        ):
                            return result
                    elif _short_integral_squared_norm_rows(
                        a, <double*>result._storage.data, _array_size(result), width
                    ):
                        return result
                elif _short_norm_batch_typed(
                    a,
                    result,
                    outer_step,
                    a._dims[row_axis],
                    a._dims[col_axis],
                    a._steps[row_axis],
                    a._steps[col_axis],
                    True,
                    False,
                ):
                    return result
            elif type(order) in (int, float) and order in (1, -1, INFINITY, -INFINITY):
                if order in (1, -1):
                    row_axis, col_axis = col_axis, row_axis
                result = _new_array(shape, FLOAT, False)
                if _short_norm_batch_typed(
                    a,
                    result,
                    outer_step,
                    a._dims[row_axis],
                    a._dims[col_axis],
                    a._steps[row_axis],
                    a._steps[col_axis],
                    False,
                    order in (-1, -INFINITY),
                ):
                    return result
    if (
        a._storage.kind != FLOAT
        and NVARRAY_IEEE_BINARY64
        and fegetround() == FE_TONEAREST
        and nvarray_can_reorder_float_elements()
    ):
        if len(axes) == 2 and (
            order is None
            or type(order) is str
            and order in ("fro", "f", "nuc")
            or type(order) in (int, float)
            and order in (1, -1, 2, -2, INFINITY, -INFINITY)
        ):
            a = a.astype(float)
        elif (
            len(axes) == 1
            and type(order) in (int, float)
            and order in (1, -1, 2, -2, 3)
        ):
            a = a.astype(float)
    for j in range(a._ndim):
        if j not in axes:
            remaining_dims[remaining_ndim] = a._dims[j]
            remaining_steps[remaining_ndim] = a._steps[j]
            remaining_ndim += 1
            dims[result_ndim] = a._dims[j]
            result_ndim += 1
        elif keepdims:
            dims[result_ndim] = 1
            result_ndim += 1
    shape = _layout_tuple(dims, result_ndim)
    result = _new_array(shape if shape else (1,), FLOAT, False)
    if (
        len(axes) == 1
        and a._ndim == 2
        and a._storage.kind == FLOAT
        and NVARRAY_IEEE_BINARY64
        and type(order) is float
    ):
        exponent = PyFloat_AS_DOUBLE(order)
        row_axis = axes[0]
        width = a._dims[row_axis]
        if (
            width
            and 0.125 <= c_fabs(exponent) <= 8.0
            and exponent != -2.0
            and exponent != 3.0
            and not _scalar_power_mode(exponent)
            and not _current_vector_math()
        ):
            lines = a._dims[1 - row_axis]
            inner_step, outer_step = a._steps[row_axis], a._steps[1 - row_axis]
            target = <double*>result._storage.data
            if (
                NVARRAY_PARALLEL_ELEMENTWISE
                and inner_step == 1
                and outer_step == width
                and lines >= 16
                and lines * width >= 2048
            ):
                source = <const double*>a._storage.data + a._offset
                low = _float_magnitude_bits(0.0625)
                span = _float_magnitude_bits(16.0) - low
                outside = 0
                for i in range(lines * width):
                    outside |= _float_magnitude_bits(source[i]) - low > span
                if not outside and nvarray_parallel_power_norm(
                    source, target, lines, width, exponent
                ):
                    return result
            for i in range(lines):
                offset = a._offset + i * outer_step
                answer = _bounded_float_power_norm(
                    <const double*>a._storage.data + offset,
                    width,
                    inner_step,
                    exponent,
                )
                if answer < 0.0:
                    answer = _vector_norm_fallback(a, offset, width, inner_step, order)
                target[i] = answer
            return result
    row_axis = axes[0]
    if len(axes) == 2:
        col_axis = axes[1]
    target = <double*>result._storage.data
    for i in range(_array_size(result)):
        linear = i
        offset = a._offset
        if remaining_ndim == 1:
            offset += i * remaining_steps[0]
        else:
            for j in range(remaining_ndim - 1, -1, -1):
                coord = linear % remaining_dims[j]
                linear //= remaining_dims[j]
                offset += coord * remaining_steps[j]
        if len(axes) == 1:
            if not _ordinary_vector_norm(
                a, offset, a._dims[row_axis], a._steps[row_axis], order, &answer
            ):
                answer = _vector_norm_fallback(
                    a, offset, a._dims[row_axis], a._steps[row_axis], order
                )
        else:
            if not _ordinary_matrix_norm(
                a,
                offset,
                a._dims[row_axis],
                a._dims[col_axis],
                a._steps[row_axis],
                a._steps[col_axis],
                order,
                &answer,
            ) and not _ordinary_matrix_singular_norm(
                a,
                offset,
                a._dims[row_axis],
                a._dims[col_axis],
                a._steps[row_axis],
                a._steps[col_axis],
                order,
                &answer,
            ):
                if order is None or order == "fro" or order == "f":
                    answer = math.sqrt(
                        builtins.sum(
                            _norm_terms(
                                a,
                                offset,
                                a._dims[row_axis],
                                a._dims[col_axis],
                                a._steps[row_axis],
                                a._steps[col_axis],
                                True,
                            )
                        )
                    )
                elif order in (1, -1, math.inf, -math.inf):
                    if order == 1 or order == -1:
                        lines, width = a._dims[col_axis], a._dims[row_axis]
                        outer_step, inner_step = a._steps[col_axis], a._steps[row_axis]
                    else:
                        lines, width = a._dims[row_axis], a._dims[col_axis]
                        outer_step, inner_step = a._steps[row_axis], a._steps[col_axis]
                    minimum = order == -1 or order == -math.inf
                    if not lines and minimum:
                        raise ValueError("minimum norm of an empty matrix")
                    answer = INFINITY if minimum else 0.0
                    saw_nan = False
                    for j in range(lines):
                        total = builtins.sum(
                            _norm_terms(
                                a,
                                offset + j * outer_step,
                                1,
                                width,
                                0,
                                inner_step,
                                False,
                            )
                        )
                        saw_nan = saw_nan or math.isnan(total)
                        if not saw_nan and (
                            (minimum and total < answer)
                            or (not minimum and total > answer)
                        ):
                            answer = total
                    if saw_nan:
                        answer = NAN
                elif order in (2, -2, "nuc"):
                    answer = _singular_norm_fallback(
                        a,
                        offset,
                        a._dims[row_axis],
                        a._dims[col_axis],
                        a._steps[row_axis],
                        a._steps[col_axis],
                        order,
                    )
                else:
                    raise ValueError("invalid norm order for matrices")
        target[i] = answer
    return result if shape else result._get(0)


class _Linalg:
    def det(self, a):
        """Compute determinants of square matrices.

        Return determinants of square matrices, including batches.

        A single matrix returns a float; batches up to four dimensions return
        an array. This uses partial-pivoting elimination rather than LAPACK, so
        rounding and non-finite results may differ from NumPy. NaN input
        produces NaN and an invalid-value warning.
        """
        return _determinant(a)

    def norm(self, value, axis=None, keepdims=False, *, ord=None):
        """Compute vector or matrix norms.

        `axis=None` uses all dimensions for the default norm. An integer or
        one-axis tuple selects a vector axis. A two-axis tuple selects a matrix.
        `ord` selects the norm order, with supported matrix orders 1, -1,
        2, -2, positive or negative infinity, Frobenius and nuclear norms.
        `keepdims=True` retains reduced axes as dimensions of length one.
        Maximum-norm and largest-singular-value reductions over empty
        dimensions return zero. Minimum-magnitude vector reductions and
        minimum row-sum, column-sum or singular-value matrix reductions
        over empty dimensions raise ValueError.
        """
        cdef nvarray vector, result
        cdef Py_ssize_t size, rows, cols
        cdef double values[3]
        cdef double length
        cdef double *source
        cdef fexcept_t saved_errors
        if (
            type(value) is nvarray
            and keepdims is False
            and type(axis) is int
            and axis in (0, -1)
            and ord is not None
        ):
            vector = value
            if vector._ndim == 1:
                if (
                    NVARRAY_ARM64_KERNELS
                    and vector._storage.kind == FLOAT
                    and vector._steps[0] == 1
                    and vector._dims[0] >= 64
                    and (type(ord) is int or type(ord) is float)
                    and (ord == 1 or (ord == 2 and vector._dims[0] % 8 == 0))
                    and fegetround() == FE_TONEAREST
                ):
                    source = <double*>vector._storage.data + vector._offset
                    if ord == 1 and nvarray_norm_exact_abs_sum(
                        source, vector._dims[0], &length
                    ):
                        return length
                    if (
                        nvarray_norm_abs_sum_neon(
                            source, vector._dims[0], &length, ord == 2
                        )
                        == 1
                    ):
                        return c_sqrt(length) if ord == 2 else length
                if (
                    NVARRAY_X64_SSE2
                    and vector._storage.kind == FLOAT
                    and vector._steps[0] == 1
                    and vector._dims[0] >= 64
                    and (type(ord) is int or type(ord) is float)
                    and ord == 1
                    and fegetround() == FE_TONEAREST
                ):
                    source = <double*>vector._storage.data + vector._offset
                    if (
                        nvarray_norm_exact_abs_sum(source, vector._dims[0], &length)
                        or nvarray_norm_abs_sum_x64(source, vector._dims[0], &length)
                        == 1
                    ):
                        return length
                if _ordinary_vector_norm(
                    vector,
                    vector._offset,
                    vector._dims[0],
                    vector._steps[0],
                    ord,
                    &length,
                ):
                    return length
        if ord is not None or isinstance(axis, tuple):
            return _norm_options(value, ord, axis, keepdims)
        if (
            axis is None
            and keepdims is False
            and isinstance(value, nvarray)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            vector = value
            if _small_float_norm(vector, values, &length):
                return length
            if vector._storage.kind == FLOAT and _is_contiguous(vector):
                size = _array_size(vector)
                if not size:
                    return 0.0
                source = <double*>vector._storage.data + vector._offset
                if nvarray_norm_squared_tree(source, size, &length):
                    return c_sqrt(length)
                if _small_float_array_safe(source, size):
                    return c_sqrt(_contiguous_squared_sum(source, size))
        if (
            keepdims is False
            and type(axis) is int
            and isinstance(value, nvarray)
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
        ):
            vector = value
            if (
                vector._ndim == 2
                and (axis == 1 or axis == -1)
                and 1 <= vector._dims[1] <= 4
            ):
                if vector._storage.kind != FLOAT:
                    vector = vector.astype(float)
                elif not _is_contiguous(vector):
                    vector = _copy_array(vector)
                    size = _array_size(vector)
                    source = <double*>vector._storage.data + vector._offset
                    if size and not _small_float_array_safe(source, size):
                        a = _as_array(value)
                        return sqrt(_reduce(a * a, axis, keepdims, 0))
                rows = vector._dims[0]
                cols = vector._dims[1]
                result = _new_array((rows,), FLOAT, False)
                if rows:
                    _begin_float_errors(&saved_errors)
                    nvarray_row_norm(
                        <double*
                        >vector._storage.data + vector._offset,
                        <double*
                        >result._storage.data,
                        rows,
                        cols,
                    )
                    _finish_float_errors(&saved_errors, 2, False, False)
                return result
        a = _as_array(value)
        if a.dtype is not float:
            a = a.astype(float)
        return sqrt(_reduce(a * a, axis, keepdims, 0))


linalg = _Linalg()
determinant = linalg.det
pi = math.pi

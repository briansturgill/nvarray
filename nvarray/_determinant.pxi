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


def _norm_singular_values(rows):
    """Compute singular values using scaled one-sided Jacobi rotations."""
    m = len(rows)
    n = len(rows[0]) if m else 0
    if not m or not n:
        return []
    if m < n:
        rows = [list(column) for column in zip(*rows)]
        m, n = n, m
    if builtins.any(not math.isfinite(x) for row in rows for x in row):
        raise ValueError("singular value computation requires finite values")
    scale = builtins.max(builtins.abs(x) for row in rows for x in row)
    if scale == 0:
        return [0.0] * n
    columns = [[rows[i][j] / scale for i in range(m)] for j in range(n)]
    for sweep in range(builtins.max(30, 6 * n)):
        changed = False
        for p in range(n):
            for q in range(p + 1, n):
                left, right = columns[p], columns[q]
                left_norm = math.hypot(*left)
                right_norm = math.hypot(*right)
                if left_norm == 0 or right_norm == 0:
                    continue
                correlation = math.fsum(
                    (x / left_norm) * (y / right_norm) for x, y in zip(left, right)
                )
                if builtins.abs(correlation) <= 2.220446049250313e-16:
                    continue
                common = builtins.max(left_norm, right_norm)
                alpha = (left_norm / common) ** 2
                beta = (right_norm / common) ** 2
                gamma = correlation * (left_norm / common) * (right_norm / common)
                if gamma == 0:
                    continue
                difference = beta - alpha
                if difference == 0:
                    tangent = math.copysign(1.0, gamma)
                else:
                    tangent = (
                        2
                        * gamma
                        / (
                            difference
                            + math.copysign(
                                math.hypot(difference, 2 * gamma), difference
                            )
                        )
                    )
                cosine = 1.0 / math.hypot(1.0, tangent)
                sine = cosine * tangent
                columns[p] = [cosine * x - sine * y for x, y in zip(left, right)]
                columns[q] = [sine * x + cosine * y for x, y in zip(left, right)]
                changed = True
        if not changed:
            break
    else:
        raise ArithmeticError("singular value computation did not converge")
    return [math.hypot(*column) * scale for column in columns]


def _norm_vector_values(values, order):
    magnitudes = [builtins.abs(x) for x in values]
    if order == 0:
        return float(builtins.sum(x != 0 for x in values))
    if builtins.any(math.isnan(x) for x in magnitudes):
        return float("nan")
    if order == math.inf or order == -math.inf:
        return (builtins.max if order == math.inf else builtins.min)(magnitudes)
    if order is None or order == 2:
        return math.sqrt(builtins.sum(x * x for x in magnitudes))
    if order == 1:
        return builtins.sum(magnitudes)
    if not isinstance(order, numbers.Real):
        raise ValueError("invalid norm order for vectors")
    if order < 0 and 0 in magnitudes:
        warnings.warn(
            "divide by zero encountered in power", RuntimeWarning, stacklevel=2
        )
        return 0.0
    return power(builtins.sum(power(x, order) for x in magnitudes), 1.0 / order)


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
    if mode in (4, -4) and step == 1 and n >= 16:
        guarded = nvarray_norm_extreme(source, n, mode == 4, answer)
        if guarded >= 0:
            return guarded == 1
    if NVARRAY_ARM64_KERNELS and mode == 1 and step == 1 and n >= 64:
        guarded = nvarray_norm_abs_sum_neon(source, n, answer)
        if guarded >= 0:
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
        for i in range(n):
            term = c_pow(c_fabs(source[i]), exponent)
            next_total = total + term
            if total >= term:
                correction += (total - next_total) + term
            else:
                correction += (term - next_total) + total
            total = next_total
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
    cdef double data[256], norms[16]
    cdef double *source
    cdef double x, y, scale = 0, left_norm, right_norm, correlation, correction
    cdef double left_inverse, right_inverse
    cdef double term, next_total, common, alpha, beta, gamma, difference
    cdef double tangent, cosine, sine, smallest = INFINITY, largest = 0, total = 0
    cdef Py_ssize_t i, j, p, q, m, n, sweep, limit, tmp
    cdef uint64_t magnitude
    cdef bint changed, have_left, have_right
    cdef unsigned int valid_norms = 0, left_bit, right_bit
    if (
        a._storage.kind != FLOAT
        or rows <= 0
        or cols <= 0
        or rows > 16
        or cols > 16
        or not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or fegetround() != FE_TONEAREST
        or (type(order) is not int and type(order) is not str)
        or order not in (2, -2, "nuc")
    ):
        return False
    source = <double*>a._storage.data + offset
    if rows < cols:
        m, n = cols, rows
        tmp = row_step
        row_step, col_step = col_step, tmp
    else:
        m, n = rows, cols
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
    if scale == 0:
        answer[0] = 0.0
        return True
    for j in range(n):
        for i in range(m):
            data[j * m + i] = source[i * row_step + j * col_step] / scale
    limit = 6 * n if 6 * n > 30 else 30
    for sweep in range(limit):
        changed = False
        for p in range(n):
            left_bit = 1 << p
            for q in range(p + 1, n):
                right_bit = 1 << q
                have_left = valid_norms & left_bit
                have_right = valid_norms & right_bit
                left_norm = norms[p] if have_left else 0.0
                right_norm = norms[q] if have_right else 0.0
                if not have_left or not have_right:
                    for i in range(m):
                        x = data[p * m + i]
                        y = data[q * m + i]
                        magnitude = _float_magnitude_bits(x)
                        if magnitude != 0 and magnitude < _float_magnitude_bits(1e-100):
                            return False
                        magnitude = _float_magnitude_bits(y)
                        if magnitude != 0 and magnitude < _float_magnitude_bits(1e-100):
                            return False
                        if not have_left:
                            left_norm += x * x
                        if not have_right:
                            right_norm += y * y
                    if not have_left:
                        left_norm = c_sqrt(left_norm)
                        norms[p] = left_norm
                    if not have_right:
                        right_norm = c_sqrt(right_norm)
                        norms[q] = right_norm
                    valid_norms |= left_bit | right_bit
                if left_norm == 0 or right_norm == 0:
                    continue
                correlation = 0
                correction = 0
                left_inverse = 1.0 / left_norm
                right_inverse = 1.0 / right_norm
                for i in range(m):
                    term = (data[p * m + i] * left_inverse) * (
                        data[q * m + i] * right_inverse
                    )
                    next_total = correlation + term
                    if c_fabs(correlation) >= c_fabs(term):
                        correction += (correlation - next_total) + term
                    else:
                        correction += (term - next_total) + correlation
                    correlation = next_total
                correlation += correction
                if c_fabs(correlation) <= 2.220446049250313e-16:
                    continue
                common = left_norm if left_norm > right_norm else right_norm
                alpha = (left_norm / common) * (left_norm / common)
                beta = (right_norm / common) * (right_norm / common)
                gamma = correlation * (left_norm / common) * (right_norm / common)
                if gamma == 0:
                    continue
                difference = beta - alpha
                if difference == 0:
                    tangent = c_copysign(1.0, gamma)
                else:
                    tangent = (2 * gamma) / (
                        difference
                        + c_copysign(c_hypot(difference, 2 * gamma), difference)
                    )
                # The stable rotation formula bounds abs(tangent) by one.
                # Below 2**-26 hypot(1,tangent) rounds to one; avoid t*t
                # underflow while preserving that rounded cosine.
                if c_fabs(tangent) < 1.4901161193847656e-8:
                    cosine = 1.0
                else:
                    cosine = 1.0 / c_sqrt(1.0 + tangent * tangent)
                sine = cosine * tangent
                for i in range(m):
                    x = data[p * m + i]
                    y = data[q * m + i]
                    data[p * m + i] = cosine * x - sine * y
                    data[q * m + i] = sine * x + cosine * y
                valid_norms &= ~(left_bit | right_bit)
                changed = True
        if not changed:
            break
    else:
        return False
    for j in range(n):
        x = 0
        for i in range(m):
            y = data[j * m + i]
            magnitude = _float_magnitude_bits(y)
            if magnitude != 0 and magnitude < _float_magnitude_bits(1e-100):
                return False
            x += y * y
        x = c_sqrt(x) * scale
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


cdef object _norm_options(object value, object order, object axis, bint keepdims):
    cdef nvarray a = _as_array(value), result
    cdef tuple axes, shape
    cdef list dims = [], rows, values, singular
    cdef Py_ssize_t i, j, k, linear, coord, offset, row_axis, col_axis
    cdef double answer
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
    for j in range(a._ndim):
        if j in axes:
            if keepdims:
                dims.append(1)
        else:
            dims.append(a._dims[j])
    shape = tuple(dims)
    result = _new_array(shape if shape else (1,), FLOAT, False)
    for i in range(result.size):
        linear = i
        offset = a._offset
        for j in range(a._ndim - 1, -1, -1):
            if j not in axes:
                coord = linear % a._dims[j]
                linear //= a._dims[j]
                offset += coord * a._steps[j]
        row_axis = axes[0]
        if len(axes) == 1:
            if not _ordinary_vector_norm(
                a, offset, a._dims[row_axis], a._steps[row_axis], order, &answer
            ):
                values = [
                    _read_double(a._storage, offset + j * a._steps[row_axis])
                    for j in range(a._dims[row_axis])
                ]
                answer = _norm_vector_values(values, order)
        else:
            col_axis = axes[1]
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
                rows = [
                    [
                        _read_double(
                            a._storage,
                            offset + j * a._steps[row_axis] + k * a._steps[col_axis],
                        )
                        for k in range(a._dims[col_axis])
                    ]
                    for j in range(a._dims[row_axis])
                ]
                if order is None or order == "fro" or order == "f":
                    answer = math.sqrt(builtins.sum(x * x for row in rows for x in row))
                elif order in (1, -1, math.inf, -math.inf):
                    if order in (1, -1):
                        values = [
                            builtins.sum(builtins.abs(row[k]) for row in rows)
                            for k in range(a._dims[col_axis])
                        ]
                    else:
                        values = [
                            builtins.sum(builtins.abs(x) for x in row) for row in rows
                        ]
                    if builtins.any(math.isnan(x) for x in values):
                        answer = NAN
                    else:
                        answer = (
                            builtins.max if order in (1, math.inf) else builtins.min
                        )(values)
                elif order in (2, -2, "nuc"):
                    singular = _norm_singular_values(rows)
                    if order == "nuc":
                        answer = builtins.sum(singular)
                    else:
                        answer = (builtins.max if order == 2 else builtins.min)(
                            singular
                        )
                else:
                    raise ValueError("invalid norm order for matrices")
        _write_double(result._storage, i, answer)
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

        Compute vector or matrix norms over the specified axes."""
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
                    NVARRAY_X64_SSE2 and vector._storage.kind == FLOAT
                    and vector._steps[0] == 1 and vector._dims[0] >= 64
                    and (type(ord) is int or type(ord) is float) and ord == 1
                    and fegetround() == FE_TONEAREST
                ):
                    source = <double*>vector._storage.data + vector._offset
                    if nvarray_norm_abs_sum_x64(source, vector._dims[0], &length) == 1:
                        return length
                if _ordinary_vector_norm(
                    vector, vector._offset, vector._dims[0], vector._steps[0], ord, &length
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

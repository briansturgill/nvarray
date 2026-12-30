# Norms and determinants. The work is done in _kernels/norm.cpp, and by the usual
# instructions where a norm is made of them.


cdef extern from "_kernels/norm.h":
    enum:
        nvarray_not_finite
        nvarray_not_found
        nvarray_no_memory

    bint nvarray_norm_sums(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        unsigned folded,
        bint squares,
        double *out,
    ) noexcept

    int nvarray_singular_values(
        const nvarray_side *matrix, const Py_ssize_t *dims, double *values
    ) noexcept

    double nvarray_determinant(double *work, Py_ssize_t n, int *status) noexcept


cdef object _determinant(object value):
    cdef nvarray a = _as_array(value), result = None
    cdef nvarray_side side, matrix
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t steps[2]
    cdef Py_ssize_t n, batch, linear, axis, batches = 1, last = a._ndim - 1
    cdef vector[double] work
    cdef double answer = 1.0
    cdef int status = 0
    cdef fexcept_t saved_errors
    if a._ndim < 2:
        raise ValueError("determinant requires an array of square matrices")
    n = a._dims[last]
    if n != a._dims[last - 1]:
        raise ValueError("determinant requires square matrices")
    if n and n > PY_SSIZE_T_MAX // <Py_ssize_t>sizeof(double) // n:
        raise OverflowError("matrix is too large")
    if a._ndim > 2:
        result = _new_array(a._shape[: last - 1], FLOAT, False)
        batches = _array_size(result)
    work.resize(n * n + 1)
    steps[0], steps[1] = n, 1
    _side_without(a, -1, &side, dims)
    matrix.kind = side.kind
    matrix.steps[0], matrix.steps[1] = a._steps[last - 1], a._steps[last]
    _begin_float_errors(&saved_errors)
    for batch in range(batches):
        linear = batch
        matrix.data = side.data
        for axis in range(last - 2, -1, -1):
            matrix.data = <const char*>matrix.data + (
                linear % a._dims[axis] * a._steps[axis] * _itemsize(side.kind)
            )
            linear //= a._dims[axis]
        nvarray_convert(&matrix, work.data(), FLOAT, steps, a._dims + last - 1, 2)
        answer = nvarray_determinant(work.data(), n, &status)
        if result is not None:
            (<double*>result._storage.data)[batch] = answer
    if fetestexcept(FE_OVERFLOW):
        status |= nvarray_overflow
    if fetestexcept(FE_INVALID):
        status |= nvarray_invalid
    fesetexceptflag(&saved_errors, FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW)
    if status:
        _warn_calculation(status, "det")
    return answer if result is None else result


cdef object _line_sums(nvarray a, unsigned folded, bint keepdims, bint squares):
    # The sums of |x|, or the roots of the sums of x * x.
    cdef nvarray target = _fold_target(a, folded, keepdims, FLOAT, None)
    cdef nvarray_side side
    cdef _HeldNumber held
    _array_side(a, a._ndim, &side)
    if nvarray_norm_sums(
        &side,
        a._dims, <int>a._ndim,
        folded,
        squares, <double*>_fold_data(target, &held),
    ):
        _warn_calculation(nvarray_overflow, "norm")
    return held.floating if target is None else target


cdef inline nvarray _magnitudes(nvarray a):
    return absolute(a if a._storage.kind == FLOAT else a.astype(float))


cdef object _vector_norm(nvarray a, unsigned axis, bint keepdims, object order):
    cdef unsigned folded = 1 << axis
    if order == 1 or order == 2:
        return _line_sums(a, folded, keepdims, order == 2)
    if (
        type(order) is not int
        and type(order) is not float
        and not isinstance(order, numbers.Real)
    ):
        raise ValueError("invalid norm order for vectors")
    if order == 0:
        result = _finish_fold(a, folded, keepdims, nvarray_fold_count, INT, None)
        return result.astype(float) if isinstance(result, nvarray) else float(result)
    if order == INFINITY or order == -INFINITY:
        if a._dims[axis]:
            return _finish_fold(
                _magnitudes(a),
                folded,
                keepdims,
                nvarray_fold_maximum if order > 0 else nvarray_fold_minimum,
                FLOAT,
                None,
            )
        if order < 0:
            raise ValueError("minimum norm of an empty vector")
        return _line_sums(a, folded, keepdims, False)
    # A zero to a negative power gives its own warning.
    terms = power(_magnitudes(a), order)
    return power(_line_sums(terms, folded, keepdims, False), 1.0 / order)


cdef object _matrix_norm(
    nvarray a, unsigned rows, unsigned columns, bint keepdims, object order
):
    cdef unsigned both = 1 << rows | 1 << columns, folded
    cdef bint smallest
    if order is None or order == "fro" or order == "f":
        return _line_sums(a, both, keepdims, True)
    if order in (2, -2, "nuc"):
        return _singular_norm(a, rows, columns, keepdims, order)
    if order not in (1, -1, INFINITY, -INFINITY):
        raise ValueError("invalid norm order for matrices")
    # Add up each column, or each row, and take the largest or smallest sum.
    smallest = order < 0
    folded = rows if order == 1 or order == -1 else columns
    if not a._dims[columns if folded == rows else rows]:
        if smallest:
            raise ValueError("minimum norm of an empty matrix")
        return _line_sums(a, both, keepdims, False)
    return _finish_fold(
        _line_sums(a, 1 << folded, True, False),
        both,
        keepdims,
        nvarray_fold_minimum if smallest else nvarray_fold_maximum,
        FLOAT,
        None,
    )


cdef object _singular_norm(
    nvarray a, unsigned rows, unsigned columns, bint keepdims, object order
):
    cdef nvarray target
    cdef nvarray_side side, matrix
    cdef Py_ssize_t dims[2]
    cdef Py_ssize_t cell, axis, linear, count
    cdef vector[double] values
    cdef double answer = 0.0
    cdef int status
    dims[0], dims[1] = a._dims[rows], a._dims[columns]
    count = dims[0] if dims[0] < dims[1] else dims[1]
    if not count and order == -2:
        raise ValueError("minimum norm of an empty matrix")
    target = _fold_target(a, 1 << rows | 1 << columns, keepdims, FLOAT, None)
    _array_side(a, a._ndim, &side)
    matrix.kind = side.kind
    matrix.steps[0], matrix.steps[1] = side.steps[rows], side.steps[columns]
    values.resize(count + 1)
    for cell in range(1 if target is None else _array_size(target)):
        linear = cell
        matrix.data = side.data
        for axis in range(a._ndim - 1, -1, -1):
            if axis != rows and axis != columns:
                matrix.data = <const char*>matrix.data + (
                    linear % a._dims[axis] * side.steps[axis] * _itemsize(side.kind)
                )
                linear //= a._dims[axis]
        status = nvarray_singular_values(&matrix, dims, values.data())
        if status == nvarray_not_finite:
            raise ValueError("singular value computation requires finite values")
        if status == nvarray_not_found:
            raise ArithmeticError("singular value computation did not converge")
        if status:
            raise MemoryError()
        answer = values[0] if count else 0.0
        for axis in range(1, count):
            if order == 2:
                answer = values[axis] if values[axis] > answer else answer
            elif order == -2:
                answer = values[axis] if values[axis] < answer else answer
            else:
                answer += values[axis]
        if target is not None:
            (<double*>target._storage.data)[cell] = answer
    return answer if target is None else target


def _norm_vector_values(values, order):
    """Calculate one vector norm. For tests."""
    return _vector_norm(_as_array(values), 0, False, 2 if order is None else order)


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

    def norm(self, value, *, axis=None, keepdims=False, ord=None):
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
        cdef nvarray a
        cdef unsigned folded
        cdef double values[3]
        cdef double length
        cdef nvarray target
        cdef _HeldNumber held
        cdef tuple axes
        cdef bint keep
        if (
            type(value) is nvarray
            and ord is None
            and axis is None
            and keepdims is False
            and _small_float_norm(value, values, &length)
        ):
            return length
        keep = _keeps(keepdims)
        if ord is not None and type(ord) is not str:
            _refuse_foreign(ord)
        a = _as_array(value)
        if ord is None and not isinstance(axis, tuple):
            folded = _axis_bits(axis, a._ndim, False)
            target = _fold_target(a, folded, keep, FLOAT, None)
            if _fold(a, folded, nvarray_fold_own_squares, FLOAT, target, &held, NULL):
                # Something went wrong. Go step by step for the usual warnings.
                a = a.astype(float)
                return sqrt(_sum(a * a, axis, keep, None, None, False))
            if target is None:
                return c_sqrt(held.floating)
            return _single(target, nvarray_square_root, "sqrt", target)
        if axis is None:
            if a._ndim > 2:
                raise ValueError("improper number of dimensions to norm")
            axes = tuple(range(a._ndim))
        else:
            axes = _axes_tuple(axis, a._ndim)
        if len(axes) == 1:
            return _vector_norm(a, axes[0], keep, 2 if ord is None else ord)
        if len(axes) == 2:
            return _matrix_norm(a, axes[0], axes[1], keep, ord)
        raise ValueError("axis must specify one vector axis or two matrix axes")


linalg = _Linalg()
determinant = linalg.det
pi = math.pi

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
        shape = a._shape[:a._ndim - 2]
        result = _new_array(shape, FLOAT, False)
        batch_count = _shape_size(shape)
    if n > 3:
        work = <double *>malloc(size * sizeof(double))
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
            for i in range(n):
                for j in range(n):
                    work[i * n + j] = _read_double(
                        a._storage, offset + i * a._steps[a._ndim - 2]
                        + j * a._steps[a._ndim - 1]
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


class _Linalg:
    def det(self, a):
        """Return determinants of square matrices, including batches.

        A single matrix returns a float; batches up to four dimensions return
        an array. This uses partial-pivoting elimination rather than LAPACK, so
        rounding and non-finite results may differ from NumPy. NaN input
        produces NaN and an invalid-value warning.
        """
        return _determinant(a)

    def norm(self, value, axis=None, keepdims=False):
        """Compute the Euclidean norm over one axis or the entire array."""
        cdef nvarray vector, result
        cdef Py_ssize_t size, rows, cols
        cdef double values[3]
        cdef double length
        cdef double *source
        cdef fexcept_t saved_errors
        if (axis is None and keepdims is False and isinstance(value, nvarray)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            vector = value
            if _small_float_norm(vector, values, &length):
                return length
            if vector._storage.kind == FLOAT and _is_contiguous(vector):
                size = _shape_size(vector._shape)
                if not size:
                    return 0.0
                source = <double *>vector._storage.data + vector._offset
                if _small_float_array_safe(source, size):
                    return c_sqrt(_contiguous_squared_sum(source, size))
        if (keepdims is False and type(axis) is int and isinstance(value, nvarray)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            vector = value
            if (vector._ndim == 2 and (axis == 1 or axis == -1)
                    and vector._storage.kind == FLOAT and _is_contiguous(vector)
                    and 1 <= vector._dims[1] <= 4):
                # Fused squared-sum and square root over short contiguous rows.
                rows = vector._dims[0]
                cols = vector._dims[1]
                result = _new_array((rows,), FLOAT, False)
                if rows:
                    _begin_float_errors(&saved_errors)
                    nvarray_row_norm(<double *>vector._storage.data + vector._offset,
                                     <double *>result._storage.data, rows, cols)
                    _finish_float_errors(&saved_errors, 2, False, False)
                return result
        a = _as_array(value)
        if a.dtype is not float:
            a = a.astype(float)
        return sqrt(_reduce(a * a, axis, keepdims, 0))


linalg = _Linalg()
determinant = linalg.det
pi = math.pi

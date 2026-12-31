# Reductions. Each public function says what it wants; _fold() finds the shape of the
# answer and hands the work to _kernels/fold.cpp.

from libc.string cimport memcmp


cdef extern from "_kernels/fold.h":
    enum nvarray_folding:
        nvarray_fold_sum
        nvarray_fold_product
        nvarray_fold_minimum
        nvarray_fold_maximum
        nvarray_fold_all
        nvarray_fold_any
        nvarray_fold_count
        nvarray_fold_nansum
        nvarray_fold_nanmin
        nvarray_fold_nanmax
        nvarray_fold_squares
        nvarray_fold_own_squares

    int nvarray_fold(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        unsigned folded,
        int number,
        void *out,
        int op,
        const double *centers,
    ) noexcept

    void nvarray_fold_index(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        int axis,
        int64_t *out,
        bint largest,
    ) noexcept

    void nvarray_scan(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        int axis,
        int number,
        void *out,
        bint product,
    ) noexcept


cdef inline unsigned _axis_bits(object axis, Py_ssize_t ndim, bint several) except? 0:
    # One bit for each axis to fold. Only sums and means take several axes.
    cdef unsigned bits = 0
    cdef Py_ssize_t one
    if axis is None:
        return (1 << ndim) - 1
    if several and isinstance(axis, tuple):
        for one in _axes_tuple(axis, ndim):
            bits |= 1 << one
        return bits
    return 1 << _axis_index(axis, ndim)


cdef inline bint _keeps(object keepdims) except -1:
    # Only True and False will do, so a dtype or an output in its place raises.
    if keepdims is True:
        return True
    if keepdims is False:
        return False
    raise TypeError(f"keepdims must be True or False, not {type(keepdims).__name__}")


cdef inline Py_ssize_t _folded_size(nvarray a, unsigned folded) noexcept:
    # How many elements go into each answer.
    cdef Py_ssize_t axis, size = 1
    for axis in range(a._ndim):
        if folded >> axis & 1:
            size *= a._dims[axis]
    return size


cdef nvarray _fold_target(
    nvarray a, unsigned folded, bint keepdims, int kind, object out
):
    # An array for the answers, or None when there is only one. `out` is that array
    # when it fits; otherwise the caller copies the answers to it.
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t axis, count = 0
    cdef nvarray output
    for axis in range(a._ndim):
        if not folded >> axis & 1:
            dims[count] = a._dims[axis]
            count += 1
        elif keepdims:
            dims[count] = 1
            count += 1
    if not count:
        return None
    if isinstance(out, nvarray):
        output = out
        if (
            output._storage.kind == kind
            and not output._storage.readonly
            and output._ndim == count
            and memcmp(output._dims, dims, count * sizeof(Py_ssize_t)) == 0
            and _is_contiguous(output)
            and not _strided_storage_overlaps_output(a, output, _array_size(output))
        ):
            return output
    return _new_array(_layout_tuple(dims, count), kind, False)


cdef inline int _fold_kind(nvarray a, int op, int number) noexcept:
    if op in (nvarray_fold_all, nvarray_fold_any):
        return BOOL
    if op == nvarray_fold_count:
        return INT
    if op in (nvarray_fold_minimum, nvarray_fold_maximum):
        return a._storage.kind
    return number


cdef inline int _fold(
    nvarray a,
    unsigned folded,
    int op,
    int number,
    nvarray target,
    _HeldNumber *held,
    const double *centers,
) noexcept:
    # The answers go to `target`, or to `held` when there is only one.
    cdef nvarray_side side
    _array_side(a, a._ndim, &side)
    return nvarray_fold(
        &side,
        a._dims, <int>a._ndim,
        folded,
        number,
        _fold_data(target, held),
        op,
        centers,
    )


cdef inline void *_fold_data(nvarray target, _HeldNumber *held) noexcept:
    if target is None:
        return held
    return <char*>target._storage.data + target._offset * _itemsize(
        target._storage.kind
    )


cdef inline object _fold_answer(
    nvarray target, _HeldNumber *held, int kind, object out
):
    if target is None:
        if out is not None:
            _require_output(out, True)
        if kind == FLOAT:
            return held.floating
        if kind == INT:
            return held.integer
        return held.boolean != 0
    if out is None or target is out:
        return target
    return _store_result(target, out, "unsafe", False)


cdef object _finish_fold(
    nvarray a, unsigned folded, bint keepdims, int op, int number, object out
):
    """Fold with nothing left to do afterwards."""
    cdef _HeldNumber held
    cdef int kind = _fold_kind(a, op, number)
    cdef nvarray target
    out = _normalize_out(out)
    target = _fold_target(a, folded, keepdims, kind, out)
    _fold(a, folded, op, number, target, &held, NULL)
    return _fold_answer(target, &held, kind, out)


cdef object _sum(
    object value, object axis, bint keepdims, object dtype, object out, bint is_mean
):
    cdef nvarray a = _as_array(value), target
    cdef unsigned folded = _axis_bits(axis, a._ndim, True)
    cdef int kind
    cdef Py_ssize_t i, size, count
    cdef _HeldNumber held
    cdef double *numbers
    cdef int64_t *integers
    if dtype is not None:
        kind = _dtype_code(dtype)
    else:
        kind = FLOAT if is_mean or a._storage.kind == FLOAT else INT
    if a._storage.kind != kind and (
        kind == INT and a._storage.kind == FLOAT or type(a) is not nvarray
    ):
        a = a.astype(_dtype_object(kind))
    if not is_mean:
        # Bools add up to a bool with "or".
        return _finish_fold(
            a,
            folded,
            keepdims,
            nvarray_fold_any if kind == BOOL else nvarray_fold_sum,
            kind,
            out,
        )
    out = _normalize_out(out)
    count = _folded_size(a, folded)
    # A warning may be raised as an error, and then `out` has to be as it was.
    target = _fold_target(a, folded, keepdims, kind, out if count else None)
    _fold(
        a,
        folded,
        nvarray_fold_any if kind == BOOL else nvarray_fold_sum,
        kind,
        target,
        &held,
        NULL,
    )
    size = 1 if target is None else _array_size(target)
    if not count:
        return _empty_mean(target, &held, kind, size, out)
    if kind == FLOAT:
        numbers = <double*>_fold_data(target, &held)
        for i in range(size):
            numbers[i] /= <double>count
    elif kind == INT:
        integers = <int64_t*>_fold_data(target, &held)
        for i in range(size):
            integers[i] = <int64_t>(<double>integers[i] / <double>count)
    return _fold_answer(target, &held, kind, out)


cdef extern from *:
    """
    static inline int64_t nvarray_empty_integer_mean() noexcept {
        // NumPy's empty integer mean uses the native invalid conversion
        // result. Express it directly instead of casting NaN to an integer.
    #if defined(__aarch64__) || defined(_M_ARM64)
        return 0;
    #else
        return INT64_MIN;
    #endif
    }
    """
    int64_t nvarray_empty_integer_mean() noexcept


cdef object _empty_mean(
    nvarray target, _HeldNumber *held, int kind, Py_ssize_t size, object out
):
    cdef Py_ssize_t i
    cdef int64_t invalid = 0
    cdef void *data = _fold_data(target, held)
    if kind == INT and size:
        invalid = nvarray_empty_integer_mean()
        warnings.warn("invalid value encountered in cast", RuntimeWarning, stacklevel=2)
    for i in range(size):
        if kind == FLOAT:
            (<double*>data)[i] = NAN
        elif kind == INT:
            (<int64_t*>data)[i] = invalid
        else:
            (<unsigned char*>data)[i] = 1
    warnings.warn("Mean of empty slice.", RuntimeWarning, stacklevel=2)
    return _fold_answer(target, held, kind, out)


cdef object _product(
    object value, object axis, bint keepdims, object dtype, object out
):
    cdef nvarray a = _as_array(value)
    cdef unsigned folded = _axis_bits(axis, a._ndim, False)
    cdef int kind = FLOAT if a._storage.kind == FLOAT else INT
    if a._storage.kind == BOOL:
        _refuse_math("use all(), or .astype(int) to multiply")
    if dtype is not None:
        kind = _dtype_code(dtype)
        if kind == INT and a._storage.kind == FLOAT:
            a = a.astype(int)
    return _finish_fold(
        a,
        folded,
        keepdims,
        nvarray_fold_all if kind == BOOL else nvarray_fold_product,
        kind,
        out,
    )


cdef object _truth(object value, object axis, bint keepdims, object out, int op):
    cdef nvarray a = _as_array(value)
    return _finish_fold(a, _axis_bits(axis, a._ndim, False), keepdims, op, BOOL, out)


cdef object _extreme(object value, object axis, bint keepdims, object out, int op):
    cdef nvarray a = _as_array(value), target
    cdef unsigned folded = _axis_bits(axis, a._ndim, False)
    cdef _HeldNumber held
    if a._storage.kind == BOOL:
        _refuse_math("use any() for the largest and all() for the smallest")
    if not _folded_size(a, folded):
        raise ValueError("zero-size array has no identity for min/max")
    if a._storage.kind != FLOAT:
        # Only floats have NaNs to skip.
        if op == nvarray_fold_nanmin:
            op = nvarray_fold_minimum
        elif op == nvarray_fold_nanmax:
            op = nvarray_fold_maximum
    out = _normalize_out(out)
    target = _fold_target(
        a,
        folded,
        keepdims,
        a._storage.kind,
        # An all-NaN warning may be raised as an error, and then `out` has to be as it was.
        None if op in (nvarray_fold_nanmin, nvarray_fold_nanmax) else out,
    )
    if _fold(a, folded, op, FLOAT, target, &held, NULL):
        warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
    return _fold_answer(target, &held, a._storage.kind, out)


cdef object _place(object value, object axis, bint keepdims, object out, bint largest):
    """Find where the extremes are."""
    cdef nvarray a = _as_array(value), target
    cdef unsigned folded = _axis_bits(axis, a._ndim, False)
    cdef nvarray_side side
    cdef _HeldNumber held
    out = _normalize_out(out)
    if out is not None and _require_output(out, False)._storage.kind == FLOAT:
        raise TypeError("index outputs require an integer or Boolean dtype")
    if not _folded_size(a, folded):
        raise ValueError("attempt to get an index of an empty sequence")
    target = _fold_target(a, folded, keepdims, INT, out)
    if target is None or _array_size(target):
        _array_side(a, a._ndim, &side)
        nvarray_fold_index(
            &side,
            a._dims, <int>a._ndim,
            -1 if axis is None else <int>_axis_index(axis, a._ndim),
            <int64_t*
            >_fold_data(target, &held),
            largest,
        )
    return _fold_answer(target, &held, INT, out)


cdef object _variance(
    object value,
    object axis,
    object ddof,
    bint keepdims,
    object out,
    object dtype,
    object correction,
    bint root,
):
    cdef nvarray a = _as_array(value), centers, target
    cdef unsigned folded = _axis_bits(axis, a._ndim, False)
    cdef Py_ssize_t i, size, count = _folded_size(a, folded)
    cdef int kind = FLOAT if dtype is None else _dtype_code(dtype)
    cdef double delta, denominator
    cdef _HeldNumber center, held
    cdef double *data
    if a._storage.kind == BOOL:
        _refuse_math(_CONVERT)
    if kind == BOOL:
        raise TypeError("variance requires an int or float dtype")
    if root and kind != FLOAT:
        raise TypeError("standard deviation requires a floating dtype")
    if correction is not _ARG_MISSING:
        if ddof is not _ARG_MISSING:
            raise ValueError("ddof and correction cannot both be supplied")
        ddof = correction
    if ddof is not _ARG_MISSING:
        _refuse_foreign(ddof)
    delta = 0 if ddof is _ARG_MISSING else ddof
    denominator = count - delta
    out = _normalize_out(out)
    if kind == FLOAT and count and denominator >= 1:
        centers = _fold_target(a, folded, keepdims, FLOAT, None)
        _fold(a, folded, nvarray_fold_sum, FLOAT, centers, &center, NULL)
        size = 1 if centers is None else _array_size(centers)
        data = <double*>_fold_data(centers, &center)
        for i in range(size):
            data[i] /= <double>count
        target = _fold_target(a, folded, keepdims, FLOAT, None)
        if not _fold(a, folded, nvarray_fold_squares, FLOAT, target, &held, data):
            data = <double*>_fold_data(target, &held)
            for i in range(size):
                data[i] = (
                    c_sqrt(data[i] / denominator) if root else data[i] / denominator
                )
            return _fold_answer(target, &held, FLOAT, out)
    # Something went wrong or there is too little to go on. Go step by step, so
    # that each step gives its own warning.
    if delta >= count:
        warnings.warn("Degrees of freedom <= 0 for slice", RuntimeWarning, stacklevel=2)
    if dtype is None and a._storage.kind != FLOAT:
        a = a.astype(float)
    differences = subtract(a, _sum(a, axis, True, dtype, None, True))
    result = divide(
        _sum(multiply(differences, differences), axis, keepdims, dtype, None, False),
        denominator if denominator > 0 else 0,
    )
    if dtype is not None:
        result = asarray(result, dtype=dtype)
    if root:
        result = sqrt(result)
    return result if out is None else _store_result(result, out, "unsafe", False)


def sum(a, *, axis=None, dtype=None, out=None, keepdims=False):
    """Sum over axes, with optional dtype and output.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    return _sum(a, axis, _keeps(keepdims), dtype, out, False)


def amin(a, *, axis=None, out=None, keepdims=False):
    """Find minimum values along an axis.

    Find the minimum over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _extreme(a, axis, _keeps(keepdims), out, nvarray_fold_minimum)


def amax(a, *, axis=None, out=None, keepdims=False):
    """Find maximum values along an axis.

    Find the maximum over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _extreme(a, axis, _keeps(keepdims), out, nvarray_fold_maximum)


def all(a, *, axis=None, out=None, keepdims=False):
    """Test whether all elements are true.

    Test whether all elements are true over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _truth(a, axis, _keeps(keepdims), out, nvarray_fold_all)


def any(a, *, axis=None, out=None, keepdims=False):
    """Test whether any element is true.

    Test whether any element is true over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _truth(a, axis, _keeps(keepdims), out, nvarray_fold_any)


def prod(a, *, axis=None, dtype=None, out=None, keepdims=False):
    """Compute products along an axis.

    `dtype` selects float, int, or bool accumulation.
    Multiply elements over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _product(a, axis, _keeps(keepdims), dtype, out)


def argmin(a, *, axis=None, out=None, keepdims=False):
    """Find indices of minimum values.

    Return indices of minima over one axis or the flattened array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _place(a, axis, _keeps(keepdims), out, False)


def argmax(a, *, axis=None, out=None, keepdims=False):
    """Find indices of maximum values.

    Return indices of maxima over one axis or the flattened array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _place(a, axis, _keeps(keepdims), out, True)


def ptp(a, *, axis=None, out=None, keepdims=False):
    """Compute the range between minimum and maximum.

    Return the maximum minus the minimum over an axis or the whole array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    out = _normalize_out(out)
    result = subtract(
        _extreme(a, axis, _keeps(keepdims), None, nvarray_fold_maximum),
        _extreme(a, axis, _keeps(keepdims), None, nvarray_fold_minimum),
    )
    return result if out is None else _store_result(result, out, "unsafe", False)


def nansum(a, *, axis=None, dtype=None, out=None, keepdims=False):
    """Sum elements while treating NaNs as zero.

    Sum over axes or the whole array, treating NaNs as zero.
    `dtype` selects the accumulation type after NaNs are replaced.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    cdef nvarray source = _as_array(a)
    cdef double *data
    cdef Py_ssize_t i
    if source._storage.kind == FLOAT and (dtype is None or _dtype_code(dtype) == FLOAT):
        return _finish_fold(
            source,
            _axis_bits(axis, source._ndim, True),
            _keeps(keepdims),
            nvarray_fold_nansum,
            FLOAT,
            out,
        )
    if source._storage.kind == FLOAT:
        # The NaNs have to go before the numbers are converted.
        source = _copy_array(source)
        data = <double*>source._storage.data + source._offset
        for i in range(_array_size(source)):
            if c_isnan(data[i]):
                data[i] = 0.0
    return _sum(source, axis, _keeps(keepdims), dtype, out, False)


def nanmin(a, *, axis=None, out=None, keepdims=False):
    """Find minimum values while ignoring NaNs.

    Return minima ignoring NaNs; all-NaN slices warn and return NaN.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _extreme(a, axis, _keeps(keepdims), out, nvarray_fold_nanmin)


def nanmax(a, *, axis=None, out=None, keepdims=False):
    """Find maximum values while ignoring NaNs.

    Return maxima ignoring NaNs; all-NaN slices warn and return NaN.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _extreme(a, axis, _keeps(keepdims), out, nvarray_fold_nanmax)


def mean(a, *, axis=None, dtype=None, out=None, keepdims=False):
    """Compute arithmetic means.

    Return arithmetic means; integer and Boolean inputs use float64.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    return _sum(a, axis, _keeps(keepdims), dtype, out, True)


def var(
    a,
    *,
    axis=None,
    dtype=None,
    out=None,
    ddof=_ARG_MISSING,
    keepdims=False,
    correction=_ARG_MISSING,
):
    """Compute variance.

    `dtype` selects the accumulator and result type.
    `correction` is a keyword synonym for `ddof` (default zero).
    Supplying both raises ValueError. Fractional corrections are allowed.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _variance(a, axis, ddof, _keeps(keepdims), out, dtype, correction, False)


def std(
    a,
    *,
    axis=None,
    dtype=None,
    out=None,
    ddof=_ARG_MISSING,
    keepdims=False,
    correction=_ARG_MISSING,
):
    """Compute standard deviation.

    `dtype` may be float; integral standard deviation is unsupported.
    `correction` is a keyword synonym for `ddof` (default zero).
    Supplying both raises ValueError. Fractional corrections are allowed.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    return _variance(a, axis, ddof, _keeps(keepdims), out, dtype, correction, True)

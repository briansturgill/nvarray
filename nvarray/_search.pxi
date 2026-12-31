cdef extern from "_kernels/places.h":
    void nvarray_nonzero(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        Py_ssize_t count,
        int64_t **targets,
        Py_ssize_t step,
    ) noexcept
    bint nvarray_unravel(
        const int64_t *indices,
        Py_ssize_t size,
        const Py_ssize_t *dims,
        const int *order,
        int ndim,
        int64_t **targets,
    ) noexcept
    void nvarray_count_bins(
        const int64_t *bins, Py_ssize_t size, int64_t *counts, Py_ssize_t length
    ) noexcept
    void nvarray_add_weights(
        const int64_t *bins, const double *weights, Py_ssize_t size, double *sums
    ) noexcept


cdef object _coordinates(nvarray a, bint together):
    # Where the elements are that are not zero: one array of rows, or one per axis.
    cdef nvarray_side side
    cdef int64_t *targets[4]
    cdef int64_t count = 0
    cdef Py_ssize_t axis
    cdef nvarray one, rows = None
    cdef tuple parts = ()
    _array_side(a, a._ndim, &side)
    if _array_size(a):
        nvarray_fold(
            &side,
            a._dims, <int>a._ndim,
            (1 << a._ndim) - 1,
            INT,
            &count,
            nvarray_fold_count,
            NULL,
        )
    if together:
        rows = _new_array((count, a._ndim), INT, False)
    for axis in range(a._ndim):
        if together:
            targets[axis] = <int64_t*>rows._storage.data + axis
        else:
            one = _new_vector((count,), count, INT, False)
            targets[axis] = <int64_t*>one._storage.data
            parts += (one,)
    if count:
        nvarray_nonzero(
            &side,
            a._dims, <int>a._ndim,
            count,
            targets,
            a._ndim if together else 1,
        )
    return rows if together else parts


def argwhere(a):
    """Return coordinates of nonzero elements.

    Return coordinates of nonzero elements as an integer array."""
    return _coordinates(_as_array(a), True)


def nonzero(a):
    """Return indices of nonzero elements for each axis.

    Return a tuple of integer coordinate arrays for nonzero elements."""
    if _is_scalar_input(a):
        raise ValueError("nonzero requires an array of at least one dimension")
    return _coordinates(_as_array(a), False)


def flatnonzero(a):
    """Return flattened indices of nonzero elements."""
    cdef nvarray source = _as_array(a)
    if source._ndim == 1 and source._steps[0] == 1:
        return nonzero(source)[0]
    return nonzero(source.ravel())[0]


def count_nonzero(a, *, axis=None, keepdims=False):
    """Count nonzero elements.

    Count nonzero elements over axes or the entire array.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    cdef nvarray source = _as_array(a)
    return _finish_fold(
        source,
        _axis_bits(axis, source._ndim, True),
        _keeps(keepdims),
        nvarray_fold_count,
        INT,
        None,
    )


cdef int _coordinate_steps(
    tuple shape, object order, Py_ssize_t *dims, Py_ssize_t *steps, int *axes
) except -1:
    # The axes from the fastest to the slowest, and how far apart their places are.
    cdef Py_ssize_t step = 1, axis, i, ndim = len(shape)
    if order not in ("C", "F"):
        raise ValueError("order must be 'C' or 'F'")
    for i in range(ndim):
        axis = ndim - 1 - i if order == "C" else i
        axes[i] = <int>axis
        dims[axis] = shape[axis]
        steps[axis] = step
        if dims[axis] and step > PY_SSIZE_T_MAX // dims[axis]:
            raise OverflowError("array is too large")
        step *= dims[axis]
    return 0


cdef tuple _grid_shape(object shape):
    return _shape_tuple(shape if hasattr(shape, "__iter__") else (shape,))


def unravel_index(indices, shape, *, order="C"):
    """Convert flat indices to coordinates.

    Convert flat indices into coordinates in C or Fortran order."""
    cdef tuple dimensions = _grid_shape(shape), outputs = ()
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t steps[4]
    cdef int axes[4]
    cdef int64_t *targets[4]
    cdef Py_ssize_t axis, total = _shape_size(dimensions), index
    cdef nvarray idx, one
    _coordinate_steps(dimensions, order, dims, steps, axes)
    if isinstance(indices, (int, float)):
        _whole(indices)
        if indices < 0 or indices >= total:
            raise ValueError("index out of bounds")
        index = indices
        for axis in range(len(dimensions)):
            dims[axis] = index // steps[axis] % dims[axis]
        return _layout_tuple(dims, len(dimensions))
    idx = _index_array(indices)
    if idx._storage.kind == FLOAT:
        raise TypeError("indices must be integers")
    if idx._storage.kind == BOOL:
        idx = _converted(idx, INT)
    elif not _is_contiguous(idx):
        idx = _copy_array(idx)
    for axis in range(len(dimensions)):
        one = _new_array(idx._shape, INT, False)
        targets[axis] = <int64_t*>one._storage.data
        outputs += (one,)
    if _array_size(idx) and not nvarray_unravel(
        <const int64_t*>_first_element(idx),
        _array_size(idx),
        dims,
        axes, <int>len(dimensions),
        targets,
    ):
        raise ValueError("index out of bounds")
    if _is_scalar_input(indices):
        return tuple([(<nvarray>output)._get(0) for output in outputs])
    return outputs


def ravel_multi_index(multi_index, dims, *, mode="raise", order="C"):
    """Convert coordinates to flat indices.

    Convert coordinates to flat indices in C or Fortran order.

    Out-of-bounds modes are `raise`, `wrap`, and `clip`.
    """
    cdef tuple dimensions = _grid_shape(dims), shape = ()
    cdef Py_ssize_t lengths[4]
    cdef Py_ssize_t steps[4]
    cdef Py_ssize_t index_steps[4]
    cdef int axes[4]
    cdef Py_ssize_t i, axis, missing, ndim = len(dimensions)
    cdef list arrays = [], modes
    cdef nvarray idx, result
    cdef bint scalar = True, numbered
    cdef int how
    if len(multi_index) != ndim:
        raise ValueError("number of indices must match dimensions")
    modes = list(mode) if isinstance(mode, (tuple, list)) else [mode] * ndim
    if len(modes) != ndim or builtins.any(
        one not in ("raise", "wrap", "clip") for one in modes
    ):
        raise ValueError("invalid mode")
    _coordinate_steps(dimensions, order, lengths, steps, axes)
    for value in multi_index:
        scalar = scalar and _is_scalar_input(value)
        numbered = isinstance(value, (int, float))
        idx = _as_array(_whole(value)) if numbered else _index_array(value)
        if idx._storage.kind == FLOAT:
            raise TypeError("indices must be integers")
        if idx._storage.kind == BOOL:
            idx = _converted(idx, INT)
        arrays.append(idx)
        shape = _broadcast_shape(shape, idx._shape)
    result = _new_array(shape, INT)
    if _array_size(result) and 0 in dimensions:
        raise ValueError("cannot index into an empty dimension")
    for i in range(ndim if _array_size(result) else 0):
        idx = arrays[i]
        how = (
            nvarray_index_strict
            if modes[i] == "raise"
            else nvarray_index_wrap if modes[i] == "wrap" else nvarray_index_clip
        )
        missing = result._ndim - idx._ndim
        for axis in range(result._ndim):
            index_steps[axis] = (
                idx._steps[axis - missing]
                if axis >= missing and idx._dims[axis - missing] != 1
                else 0
            )
        if not nvarray_add_places(
            <const int64_t*>_first_element(idx),
            index_steps,
            result._dims, <int>result._ndim,
            lengths[i],
            steps[i],
            how, <int64_t*>result._storage.data,
        ):
            raise ValueError("invalid entry in coordinates array")
    return _scalar_result(result, scalar)


cdef inline nvarray _packed_as(nvarray value, int kind):
    # The same elements in this type and in one run, copied only if they are not yet.
    if value._storage.kind != kind:
        return _converted(value, kind)
    return value if _is_contiguous(value) else _copy_array(value)


def bincount(x, *, weights=None, minlength=0):
    """Count occurrences of nonnegative integers.

    Count nonnegative one-dimensional integers, optionally using weights."""
    cdef nvarray a = _as_array(x), w, result
    cdef Py_ssize_t length = _whole(minlength), size = a._dims[0], i
    cdef const int64_t *bins
    cdef int64_t low = 0, high = -1
    if _is_scalar_input(x) or a._ndim != 1:
        raise ValueError("input must be one-dimensional")
    if a._storage.kind == FLOAT and size:
        raise TypeError("bincount input must contain integers")
    if length < 0:
        raise ValueError("minlength must not be negative")
    a = _packed_as(a, INT)
    bins = <const int64_t*>_first_element(a)
    for i in range(size):
        low = min(low, bins[i])
        high = max(high, bins[i])
    if low < 0:
        raise ValueError("bincount input must not contain negative values")
    if high >= PY_SSIZE_T_MAX:
        raise OverflowError("bincount result is too large")
    length = max(length, high + 1)
    if weights is not None:
        w = _as_array(weights)
        if _is_scalar_input(weights) or w._ndim != 1 or w._dims[0] != size:
            raise ValueError(
                "weights must be one-dimensional and match the input length"
            )
        if size:
            w = _packed_as(w, FLOAT)
            result = _new_vector((length,), length, FLOAT, True)
            nvarray_add_weights(
                bins, <const double*>_first_element(w),
                size, <double*>result._storage.data,
            )
            return result
    result = _new_vector((length,), length, INT, True)
    nvarray_count_bins(bins, size, <int64_t*>result._storage.data, length)
    return result


cdef extern from "_kernels/search.h":
    void nvarray_search(
        const nvarray_side *data,
        Py_ssize_t size,
        const void *queries,
        Py_ssize_t count,
        int kind,
        bint right,
        int64_t *out,
    ) noexcept
    void nvarray_interp(
        const double *queries,
        Py_ssize_t count,
        const double *points,
        Py_ssize_t point_step,
        const double *values,
        Py_ssize_t value_step,
        Py_ssize_t size,
        double left,
        double right,
        double *out,
    ) noexcept


def searchsorted(a, v, *, side="left"):
    """Find insertion positions in sorted values.

    Find insertion indices in sorted values; a sorter is not supported."""
    cdef nvarray source = _as_array(a), wanted = _as_array(v), result
    cdef nvarray_side data
    cdef int kind
    if _is_scalar_input(a) or source._ndim != 1:
        raise ValueError("input must be one-dimensional")
    if side not in ("left", "right"):
        raise ValueError("side must be 'left' or 'right'")
    result = _new_array(wanted._shape, INT, False)
    if _array_size(wanted):
        kind = FLOAT if FLOAT in (source._storage.kind, wanted._storage.kind) else INT
        wanted = _packed_as(wanted, kind)
        _array_side(source, 1, &data)
        nvarray_search(
            &data,
            source._dims[0],
            _first_element(wanted),
            _array_size(wanted),
            kind,
            side == "right", <int64_t*>result._storage.data,
        )
    return _scalar_result(result, _is_scalar_input(v))


@cython.cdivision(True)
def interp(x, xp, fp, *, left=None, right=None, period=None):
    """Interpolate values from one-dimensional samples.

    Interpolate real values at `x` from one-dimensional samples.

    `xp` and `fp` must be nonempty and have equal length. Query arrays retain
    their shape. Without a period, sample points are expected to increase and
    boundary values default to the first and last sample values. A nonzero
    period normalizes and stably sorts sample points and ignores `left` and
    `right`. Complex values are not supported.
    """
    cdef nvarray points, values, queries, result, order, padded_points, padded_values
    cdef Py_ssize_t n, count, i, index, pstep, fstep
    cdef double left_value, right_value, cycle
    cdef double *p
    cdef double *f
    cdef double *query_data = NULL
    cdef double *output
    cdef fexcept_t saved_errors
    cdef int error_mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if _is_scalar_input(xp) or _is_scalar_input(fp):
        raise ValueError("sample points and values must be one-dimensional")
    points = _as_array(xp)
    values = _as_array(fp)
    if points._ndim != 1 or values._ndim != 1:
        raise ValueError("sample points and values must be one-dimensional")
    n = points._dims[0]
    if n != values._dims[0]:
        raise ValueError("sample points and values must have the same length")
    if not n:
        raise ValueError("array of sample points is empty")
    queries = _as_array(x)
    if period is not None:
        cycle = c_fabs(_plain_float(period))
        if cycle == 0:
            raise ValueError("period must be a non-zero value")
        if points._storage.kind == BOOL:
            points = points.astype(float)
        if queries._storage.kind == BOOL:
            queries = queries.astype(float)
        points = remainder(points, cycle)
        queries = remainder(queries, cycle)
        order = argsort(points)
        if n > PY_SSIZE_T_MAX - 2:
            raise OverflowError("array is too large")
        padded_points = _new_array((n + 2,), FLOAT, False)
        padded_values = _new_array((n + 2,), FLOAT, False)
        for i in range(n):
            index = <Py_ssize_t>_read_int(order._storage, i)
            _write_double(
                padded_points._storage,
                i + 1,
                _read_double(
                    points._storage, points._offset + index * points._steps[0]
                ),
            )
            _write_double(
                padded_values._storage,
                i + 1,
                _read_double(
                    values._storage, values._offset + index * values._steps[0]
                ),
            )
        _begin_float_errors(&saved_errors)
        _write_double(
            padded_points._storage, 0, _read_double(padded_points._storage, n) - cycle
        )
        _write_double(
            padded_points._storage,
            n + 1,
            _read_double(padded_points._storage, 1) + cycle,
        )
        if fesetexceptflag(&saved_errors, error_mask) != 0:
            raise RuntimeError("could not restore floating-point exception state")
        _write_double(
            padded_values._storage, 0, _read_double(padded_values._storage, n)
        )
        _write_double(
            padded_values._storage, n + 1, _read_double(padded_values._storage, 1)
        )
        points, values = padded_points, padded_values
        n += 2
        left_value = _read_double(values._storage, 0)
        right_value = _read_double(values._storage, n - 1)
    else:
        left_value = (
            _read_double(values._storage, values._offset)
            if left is None
            else _plain_float(left)
        )
        right_value = (
            _read_double(values._storage, values._offset + (n - 1) * values._steps[0])
            if right is None
            else _plain_float(right)
        )
    if points._storage.kind != FLOAT:
        points = _converted(points, FLOAT)
    if values._storage.kind != FLOAT:
        values = _converted(values, FLOAT)
    result = _new_array(queries._shape, FLOAT, False)
    queries = _packed_as(queries, FLOAT)
    _begin_float_errors(&saved_errors)
    nvarray_interp(
        <const double*>_first_element(queries),
        _array_size(queries), <const double*>_first_element(points),
        points._steps[0], <const double*>_first_element(values),
        values._steps[0],
        n,
        left_value,
        right_value, <double*>result._storage.data,
    )
    if fesetexceptflag(&saved_errors, error_mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    return _scalar_result(result, _is_scalar_input(x))


cdef extern from "_kernels/sort.h":
    bint nvarray_sort(
        const nvarray_side *source,
        const Py_ssize_t *dims,
        int ndim,
        int axis,
        bint descending,
        bint places,
        void *out,
    ) noexcept
    void nvarray_sort_rows(
        const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, int64_t *order
    ) noexcept
    Py_ssize_t nvarray_groups(
        const nvarray_side *source,
        Py_ssize_t rows,
        Py_ssize_t cols,
        const int64_t *order,
        bint equal_nan,
        int64_t *starts,
    ) noexcept
    Py_ssize_t nvarray_distinct(void *, int, Py_ssize_t, bint, int64_t *) noexcept


cdef nvarray _sort_axis(
    object value, object axis, object kind, bint places, bint descending=False
):
    cdef nvarray a = _as_array(value), result
    cdef nvarray_side side
    cdef Py_ssize_t ax = 0
    if kind is not None and kind not in ("mergesort", "stable"):
        raise ValueError("unsupported sort kind")
    if axis is None:
        a = a.ravel()
    elif _is_scalar_input(value):
        raise ValueError("sorting requires an array of at least one dimension")
    else:
        ax = _axis_index(axis, a._ndim)
    result = _new_array(a._shape, INT if places else a._storage.kind, False)
    if _array_size(a):
        _array_side(a, a._ndim, &side)
        if not nvarray_sort(
            &side,
            a._dims, <int>a._ndim, <int>ax,
            descending,
            places,
            result._storage.data,
        ):
            raise MemoryError
    return result


def sort(a, *, axis=-1, kind=None, descending=False):
    """Return a stably sorted copy.

    `kind` may be `stable` or `mergesort`. `descending=True` reverses
    value order (NaNs first), preserving the input order of ties.
    """
    return _sort_axis(a, axis, kind, False, descending)


def argsort(a, *, axis=-1, kind=None, descending=False):
    """Return stable sorting indices.

    `kind` may be `stable` or `mergesort`. `descending=True` reverses
    value order (NaNs first), preserving the input order of ties.
    """
    return _sort_axis(a, axis, kind, True, descending)


def ix_(*values):
    """Create an open mesh of index vectors.

    Create an open mesh from one-dimensional numeric or Boolean inputs."""
    cdef nvarray a, indices
    cdef list result = []
    cdef tuple shape
    cdef Py_ssize_t i, j, count
    cdef unsigned char *source
    cdef int64_t *target
    if len(values) > 4:
        raise ValueError("arrays support at most four dimensions")
    for i, value in enumerate(values):
        if _is_scalar_input(value):
            raise ValueError("ix_ inputs must be one-dimensional")
        a = _as_array(value)
        if a.ndim != 1:
            raise ValueError("ix_ inputs must be one-dimensional")
        if type(value) in (list, tuple) and not value:
            a = _new_array((0,), INT, False)
        if a._storage.kind == BOOL:
            source = <unsigned char*>a._storage.data + a._offset
            count = 0
            for j in range(a._dims[0]):
                count += source[j * a._steps[0]] != 0
            indices = _new_array((count,), INT, False)
            target = <int64_t*>indices._storage.data
            count = 0
            for j in range(a._dims[0]):
                if source[j * a._steps[0]]:
                    target[count] = j
                    count += 1
            a = indices
        shape = (1,) * i + (a.size,) + (1,) * (len(values) - i - 1)
        result.append(a.reshape(shape))
    return tuple(result)


cdef nvarray _first_few(nvarray a, Py_ssize_t count):
    # A copy of the start of a packed vector.
    cdef nvarray result = _new_vector((count,), count, a._storage.kind, False)
    memcpy(
        result._storage.data,
        _first_element(a),
        count * _itemsize(a._storage.kind),
    )
    return result


def unique(
    ar,
    *,
    return_index=False,
    return_inverse=False,
    return_counts=False,
    axis=None,
    equal_nan=True,
):
    """Find sorted unique values and their indices.

    Return sorted unique values and optional indices, inverse indices and counts.

    `axis` may be None or 0. With axis=None, equal_nan=True combines
    repeated NaNs; False keeps them distinct. Rows containing NaNs remain
    distinct when axis=0, matching NumPy.
    """
    cdef nvarray a = _as_array(ar), order, starts, first, matrix, inverse, counts
    cdef nvarray_side side
    cdef Py_ssize_t rows, cols = 1, count, i, j, end
    cdef const int64_t *places
    cdef int64_t *start
    cdef int64_t *group
    cdef bint by_rows = axis is not None and a._ndim > 1
    cdef list outputs
    if axis is not None and _whole(axis) != 0:
        raise NotImplementedError("unique supports axis=None or axis=0")
    rows = a._dims[0] if by_rows else _array_size(a)
    if by_rows:
        # Each row is one long element.
        cols = _shape_size(a._shape[1:])
        matrix = a if a._ndim == 2 else a.reshape(rows, cols)
        _array_side(matrix, 2, &side)
        order = _new_vector((rows,), rows, INT, False)
        nvarray_sort_rows(&side, rows, cols, <int64_t*>order._storage.data)
    else:
        if a._ndim > 1:
            a = a.ravel()
        if return_index or return_inverse:
            order = _sort_axis(a, 0, None, True)
        else:
            # Nothing has to be found again in `ar`, so the values settle it.
            if a._storage.kind == BOOL and rows and not return_counts:
                low, high = all(a), any(a)
                return _as_array([low] if low == high else [low, high])
            a = _sort_axis(a, 0, None, False)
            if return_counts:
                starts = _new_vector((rows + 1,), rows + 1, INT, False)
                start = <int64_t*>starts._storage.data
            else:
                start = NULL
            count = nvarray_distinct(
                a._storage.data, a._storage.kind, rows, equal_nan, start
            )
            first = a if count == rows else _first_few(a, count)
            if not return_counts:
                return first
            start[count] = rows
            counts = _new_vector((count,), count, INT, False)
            group = <int64_t*>counts._storage.data
            for i in range(count):
                group[i] = start[i + 1] - start[i]
            return first, counts
        _array_side(a, 1, &side)
        side.steps[1] = 0
    places = <const int64_t*>order._storage.data
    starts = _new_vector((rows,), rows, INT, False)
    start = <int64_t*>starts._storage.data
    count = nvarray_groups(&side, rows, cols, places, equal_nan and not by_rows, start)
    # The first of equals stands for them all.
    first = _new_vector((count,), count, INT, False)
    group = <int64_t*>first._storage.data
    for i in range(count):
        group[i] = places[start[i]]
    outputs = [_gather(a, first)]
    if return_index:
        outputs.append(first)
    if return_inverse:
        inverse = _new_vector((rows,), rows, INT, False)
        group = <int64_t*>inverse._storage.data
        for i in range(count):
            end = start[i + 1] if i + 1 < count else rows
            for j in range(start[i], end):
                group[places[j]] = i
        if axis is None and (<nvarray>_as_array(ar))._ndim > 1:
            inverse = inverse.reshape((<nvarray>_as_array(ar))._shape)
        outputs.append(inverse)
    if return_counts:
        counts = _new_vector((count,), count, INT, False)
        group = <int64_t*>counts._storage.data
        for i in range(count):
            group[i] = (start[i + 1] if i + 1 < count else rows) - start[i]
        outputs.append(counts)
    return tuple(outputs) if len(outputs) > 1 else outputs[0]

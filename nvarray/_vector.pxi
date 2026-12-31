# Products of vectors and matrices. _contract() and vecdot() find the shape of the answer
# and hand the work to _kernels/product.cpp.


cdef extern from "_kernels/product.h":
    void nvarray_product(
        const nvarray_side *left,
        const Py_ssize_t *left_dims,
        int left_ndim,
        Py_ssize_t left_step,
        const nvarray_side *right,
        const Py_ssize_t *right_dims,
        int right_ndim,
        Py_ssize_t right_step,
        Py_ssize_t length,
        int kind,
        void *out,
    ) noexcept

    int nvarray_cross(
        const nvarray_side *left,
        Py_ssize_t left_size,
        Py_ssize_t left_step,
        const nvarray_side *right,
        Py_ssize_t right_size,
        Py_ssize_t right_step,
        const Py_ssize_t *dims,
        int ndim,
        int kind,
        void *out,
    ) noexcept

    int nvarray_paired_product(
        const nvarray_side *left,
        Py_ssize_t left_step,
        const nvarray_side *right,
        Py_ssize_t right_step,
        const Py_ssize_t *dims,
        int ndim,
        Py_ssize_t length,
        int kind,
        void *out,
    ) noexcept


cdef inline Py_ssize_t _side_without(
    nvarray a, Py_ssize_t axis, nvarray_side *side, Py_ssize_t *dims
) noexcept:
    # All axes but the one that is summed. Return how many there are.
    cdef Py_ssize_t i, count = 0
    side.kind = a._storage.kind
    side.data = <char*>a._storage.data + a._offset * _itemsize(side.kind)
    for i in range(a._ndim):
        if i != axis:
            dims[count] = a._dims[i]
            side.steps[count] = a._steps[i]
            count += 1
    return count


cdef inline int _product_kind(nvarray a, nvarray b) noexcept:
    if a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        return FLOAT
    return BOOL if a._storage.kind == BOOL and b._storage.kind == BOOL else INT


cdef inline object _held_value(_HeldNumber *held, int kind):
    if kind == FLOAT:
        return held.floating
    return held.integer if kind == INT else held.boolean != 0


cdef Py_ssize_t _line_up(
    nvarray_side *left,
    const Py_ssize_t *left_dims,
    Py_ssize_t left_count,
    nvarray_side *right,
    const Py_ssize_t *right_dims,
    Py_ssize_t right_count,
    Py_ssize_t *dims,
) except -1:
    # Broadcast two sides to the same axes, which go in `dims`.
    cdef Py_ssize_t i, m, n, x, y, count = left_count
    if right_count > count:
        count = right_count
    for i in range(1, count + 1):
        x, y = left_count - i, right_count - i
        m = left_dims[x] if x >= 0 else 1
        n = right_dims[y] if y >= 0 else 1
        if m != n and m != 1 and n != 1:
            raise ValueError("operands could not be broadcast together")
        dims[count - i] = n if m == 1 else m
    for i in range(count - 1, -1, -1):
        x, y = i - count + left_count, i - count + right_count
        left.steps[i] = left.steps[x] if x >= 0 and left_dims[x] != 1 else 0
        right.steps[i] = right.steps[y] if y >= 0 and right_dims[y] != 1 else 0
    return count


cdef nvarray _product_target(
    nvarray a, nvarray b, const Py_ssize_t *dims, Py_ssize_t count, int kind, object out
):
    # `out` itself when it fits. Otherwise the caller copies the answer to it.
    cdef nvarray output
    cdef Py_ssize_t size
    if isinstance(out, nvarray):
        output = out
        size = _array_size(output)
        if (
            output._storage.kind == kind
            and not output._storage.readonly
            and output._ndim == count
            and memcmp(output._dims, dims, count * sizeof(Py_ssize_t)) == 0
            and _is_contiguous(output)
            and not _strided_storage_overlaps_output(a, output, size)
            and not _strided_storage_overlaps_output(b, output, size)
        ):
            return output
    return _new_array(_layout_tuple(dims, count), kind, False)


cdef object _contract(nvarray a, nvarray b, Py_ssize_t axis, object out):
    """Sum over the last axis of `a` and one axis of `b`."""
    cdef nvarray_side left, right
    cdef Py_ssize_t left_dims[4]
    cdef Py_ssize_t right_dims[4]
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t i, rows, columns, last = a._ndim - 1, n = a._dims[last]
    cdef int kind = _product_kind(a, b)
    cdef _HeldNumber held
    cdef nvarray target = None
    if n != b._dims[axis]:
        raise ValueError("shapes are not aligned for the product")
    rows = _side_without(a, last, &left, left_dims)
    columns = _side_without(b, axis, &right, right_dims)
    if rows + columns > 4:
        raise ValueError("the product would have more than four dimensions")
    if rows + columns:
        for i in range(rows):
            dims[i] = left_dims[i]
        for i in range(columns):
            dims[rows + i] = right_dims[i]
        target = _product_target(a, b, dims, rows + columns, kind, out)
    nvarray_product(
        &left,
        left_dims, <int>rows,
        a._steps[last],
        &right,
        right_dims, <int>columns,
        b._steps[axis],
        n,
        kind,
        _fold_data(target, &held),
    )
    return _held_value(&held, kind) if target is None else target


cdef inline bint _few_floats(object left, object right) noexcept:
    # Two float vectors of one short length.
    return (
        type(left) is nvarray
        and type(right) is nvarray
        and (<nvarray>left)._ndim == 1
        and (<nvarray>right)._ndim == 1
        and (<nvarray>left)._dims[0] == (<nvarray>right)._dims[0] < 8
        and (<nvarray>left)._storage.kind == FLOAT
        and (<nvarray>right)._storage.kind == FLOAT
    )


cdef inline double _dot_few(nvarray a, nvarray b) noexcept:
    cdef const double *x = <const double*>_first_element(a)
    cdef const double *y = <const double*>_first_element(b)
    cdef double total = 0.0
    cdef Py_ssize_t i
    for i in range(a._dims[0]):
        total += x[i * a._steps[0]] * y[i * b._steps[0]]
    return total


cdef inline object _dot_vectors(nvarray a, nvarray b):
    if _few_floats(a, b):
        return _dot_few(a, b)
    return _contract(a, b, 0, None)


def dot(a, b, *, out=None):
    """Compute a dot product over array axes.

    Return the dot product, multiplying scalars or contracting array axes.

    The result cannot exceed four dimensions. Vector accumulation order may
    differ for long float inputs.


    `out` reuses a writable destination. Its shape must match the result.
    The destination must have the exact result dtype.
    """
    cdef nvarray other
    cdef double u[3]
    cdef double v[3]
    cdef double total = 0.0
    cdef Py_ssize_t i, size
    if out is None and _few_floats(a, b):
        return _dot_few(<nvarray>a, <nvarray>b)
    out = _normalize_out(out)
    if out is None and type(a) is tuple:
        size = _read_point(a, u)
        if size and _read_point(b, v) == size:
            for i in range(size):
                total += u[i] * v[i]
            return total
    if _is_scalar_input(a) or _is_scalar_input(b):
        result = _calculate(a, b, nvarray_multiply)
    else:
        other = _as_array(b)
        result = _contract(
            _as_array(a), other, other._ndim - 2 if other._ndim > 1 else 0, out
        )
    if out is None or result is out:
        return result
    return _store_result(result, out, "no", False)


def squared_distance(a, b):
    """Compute squared Euclidean distance.

    Return the squared Euclidean distance between equal-length vectors."""
    cdef nvarray source, other, difference
    cdef Py_ssize_t i, n
    cdef double av[3]
    cdef double bv[3]
    cdef double delta[3]
    cdef double total = 0.0
    if _is_scalar_input(a) or _is_scalar_input(b):
        raise ValueError("squared distance requires one-dimensional vectors")
    source = _as_array(a)
    other = _as_array(b)
    if source._ndim != 1 or other._ndim != 1:
        raise ValueError("squared distance requires one-dimensional vectors")
    n = source._dims[0]
    if n != other._dims[0]:
        raise ValueError("squared distance requires vectors of equal length")
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and 2 <= n <= 3
        and source._storage.kind == FLOAT
        and other._storage.kind == FLOAT
    ):
        for i in range(n):
            av[i] = (<double*>source._storage.data)[
                source._offset + i * source._steps[0]
            ]
            bv[i] = (<double*>other._storage.data)[other._offset + i * other._steps[0]]
            if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
                break
        else:
            for i in range(n):
                delta[i] = bv[i] - av[i]
            for i in range(n):
                total += delta[i] * delta[i]
            return total
    if source._storage.kind == BOOL or other._storage.kind == BOOL:
        _refuse_math(_CONVERT)
    difference = _calculate(other, source, nvarray_subtract)
    return _dot_vectors(difference, difference)


def squared_length(a):
    """Compute the squared length of a vector.

    Return the squared length of a one-dimensional vector.

    For Boolean vectors this counts the true elements.
    """
    cdef nvarray source
    if _is_scalar_input(a):
        raise ValueError("squared length requires a one-dimensional vector")
    source = _as_array(a)
    if source._ndim != 1:
        raise ValueError("squared length requires a one-dimensional vector")
    if source._storage.kind == BOOL:
        return _sum(source, None, False, None, None, False)
    return _dot_vectors(source, source)


def distance(a, b):
    """Compute Euclidean distance.

    Return the Euclidean distance between equal-length vectors."""
    cdef nvarray source, other
    if _is_scalar_input(a) or _is_scalar_input(b):
        raise ValueError("distance requires one-dimensional vectors")
    source = _as_array(a)
    other = _as_array(b)
    if source._ndim != 1 or other._ndim != 1:
        raise ValueError("distance requires one-dimensional vectors")
    if source._dims[0] != other._dims[0]:
        raise ValueError("distance requires vectors of equal length")
    if source._storage.kind == BOOL or other._storage.kind == BOOL:
        _refuse_math(_CONVERT)
    if source._storage.kind != FLOAT:
        source = source.astype(float)
    if other._storage.kind != FLOAT:
        other = other.astype(float)
    return c_sqrt(squared_distance(source, other))


@cython.cdivision(True)
def normalize(a):
    """Scale a vector to unit Euclidean length.

    Return a float vector divided by its Euclidean length.

    Zero vectors produce NaNs and an invalid-value warning. The direct length
    calculation can overflow or underflow for extreme finite inputs.
    """
    cdef nvarray source, result
    cdef double values[3]
    cdef double length
    cdef double *out
    cdef Py_ssize_t i
    if _is_scalar_input(a):
        raise ValueError("normalize requires a one-dimensional vector")
    source = _as_array(a)
    if source._ndim != 1:
        raise ValueError("normalize requires a one-dimensional vector")
    if (
        _small_float_norm(source, values, &length)
        and _small_float_safe(length)
        and _float_magnitude_bits(length) >= _float_magnitude_bits(1e-150)
    ):
        result = _new_array(source._shape, FLOAT, False)
        out = <double*>result._storage.data
        for i in range(source._dims[0]):
            out[i] = values[i] / length
        return result
    return _calculate(source, linalg.norm(source), nvarray_divide)


cdef bint _coplanar_float(
    const double *points, Py_ssize_t count, Py_ssize_t row_step, Py_ssize_t col_step
) noexcept:
    cdef const double *other = points + row_step
    cdef const double *third = other + row_step
    cdef const double *point
    cdef double x = points[0], y = points[col_step], z = points[2 * col_step]
    cdef double u[3]
    cdef double v[3]
    cdef double normal[3]
    cdef nvarray_side first, second
    cdef volatile double dx, dy, dz
    cdef Py_ssize_t i
    u[0], u[1], u[2] = other[0] - x, other[col_step] - y, other[2 * col_step] - z
    v[0], v[1], v[2] = third[0] - x, third[col_step] - y, third[2 * col_step] - z
    first.data, second.data = <const void*>u, <const void*>v
    first.kind = second.kind = FLOAT
    nvarray_cross(&first, 3, 1, &second, 3, 1, NULL, 0, FLOAT, normal)
    for i in range(3, count):
        point = points + i * row_step
        # Round each product before adding, as Python float arithmetic does.
        dx = normal[0] * (point[0] - x)
        dy = normal[1] * (point[col_step] - y)
        dz = normal[2] * (point[2 * col_step] - z)
        if c_fabs((dx + dy) + dz) > 1e-12:
            return False
    return True


cdef int _coplanar_bounded_integer(
    nvarray points, Py_ssize_t count, Py_ssize_t row_step, Py_ssize_t col_step
) noexcept:
    # With |coordinate| <= 2**18, differences are at most 2**19,
    # cross products at most 2**39, and the triple product < 2**60.
    # Return -1 to repeat with arbitrary precision if a coordinate is wider.
    cdef int64_t xyz[3][3]
    cdef int64_t x, y, z, ux, uy, uz, vx, vy, vz, nx, ny, nz
    cdef Py_ssize_t i, j, offset
    for i in range(3):
        offset = points._offset + i * row_step
        for j in range(3):
            x = _read_int(points._storage, offset + j * col_step)
            if x < -262144 or x > 262144:
                return -1
            xyz[i][j] = x
    ux, uy, uz = xyz[1][0] - xyz[0][0], xyz[1][1] - xyz[0][1], xyz[1][2] - xyz[0][2]
    vx, vy, vz = xyz[2][0] - xyz[0][0], xyz[2][1] - xyz[0][1], xyz[2][2] - xyz[0][2]
    nx, ny, nz = uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx
    for i in range(3, count):
        offset = points._offset + i * row_step
        x = _read_int(points._storage, offset)
        y = _read_int(points._storage, offset + col_step)
        z = _read_int(points._storage, offset + 2 * col_step)
        if (
            x < -262144
            or x > 262144
            or y < -262144
            or y > 262144
            or z < -262144
            or z > 262144
        ):
            return -1
        if nx * (x - xyz[0][0]) + ny * (y - xyz[0][1]) + nz * (z - xyz[0][2]):
            return 0
    return 1


def coplanar(points):
    """Test whether points lie in one plane.

    Test whether points are coplanar using an absolute tolerance of 1e-12.

    Fewer than four points are coplanar. Otherwise, the first three determine
    the normal; collinear first points produce a zero normal.
    """
    cdef nvarray a
    cdef Py_ssize_t i, n, o, row_step, col_step
    cdef object x0, y0, z0, ux, uy, uz, vx, vy, vz, nx, ny, nz
    _refuse_foreign(points)
    n = len(points)
    if n < 4:
        return True
    a = _as_array(points)
    if a._ndim != 2 or a._dims[0] != n or a._dims[1] < 3:
        raise ValueError("coplanarity requires points with at least three coordinates")
    o = a._offset
    row_step = a._steps[0]
    col_step = a._steps[1]
    if a._storage.kind == FLOAT:
        return _coplanar_float(
            <const double*>a._storage.data + o, n, row_step, col_step
        )
    cdef int bounded = _coplanar_bounded_integer(a, n, row_step, col_step)
    if bounded >= 0:
        return bool(bounded)
    x0 = a._get(o)
    y0 = a._get(o + col_step)
    z0 = a._get(o + 2 * col_step)
    ux = a._get(o + row_step) - x0
    uy = a._get(o + row_step + col_step) - y0
    uz = a._get(o + row_step + 2 * col_step) - z0
    vx = a._get(o + 2 * row_step) - x0
    vy = a._get(o + 2 * row_step + col_step) - y0
    vz = a._get(o + 2 * row_step + 2 * col_step) - z0
    nx, ny, nz = uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx
    for i in range(3, n):
        o = a._offset + i * row_step
        if (
            builtins.abs(
                nx * (a._get(o) - x0)
                + ny * (a._get(o + col_step) - y0)
                + nz * (a._get(o + 2 * col_step) - z0)
            )
            > 1e-12
        ):
            return False
    return True


def matmul(x1, x2, *, out=None, casting="same_kind"):
    """Multiply vectors or matrices.

    Multiply vectors or matrices, as with `@`; batches are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    cdef nvarray a, b
    if type(x1) is nvarray and type(x2) is nvarray:
        a, b = x1, x2
    else:
        if _is_scalar_input(x1) or _is_scalar_input(x2):
            raise ValueError("matrix multiplication requires at least one dimension")
        a, b = _as_array(x1), _as_array(x2)
    if a._ndim > 2 or b._ndim > 2:
        raise NotImplementedError("batched matrix multiplication is not supported")
    out = _normalize_out(out)
    result = _contract(a, b, 0, out)
    if out is None or result is out:
        return result
    return _store_result(result, out, casting)

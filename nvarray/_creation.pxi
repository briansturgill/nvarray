# New arrays. The loops are in _kernels/range.cpp and _kernels/random.cpp.


cdef extern from "_kernels/range.h":
    void nvarray_int_range(
        int64_t *out, Py_ssize_t size, int64_t start, int64_t step
    ) noexcept
    void nvarray_float_range(
        double *out, Py_ssize_t size, double start, double step
    ) noexcept
    bint nvarray_float_range_as_int(
        int64_t *out, Py_ssize_t size, double start, double step
    ) noexcept
    void nvarray_float_range_as_bool(
        unsigned char *out, Py_ssize_t size, double start, double step
    ) noexcept
    void nvarray_spread(
        double *out,
        Py_ssize_t outer,
        Py_ssize_t count,
        Py_ssize_t inner,
        const double *first,
        const double *last,
        double *steps,
        Py_ssize_t parts,
        bint endpoint,
    ) noexcept


cdef extern from "_kernels/random.h":
    cppclass nvarray_random_engine:
        void seed(uint32_t value) noexcept
    void nvarray_random_real(
        nvarray_random_engine &engine,
        double *out,
        Py_ssize_t count,
        double low,
        double high,
    ) noexcept
    void nvarray_random_int(
        nvarray_random_engine &engine,
        int64_t *out,
        Py_ssize_t count,
        int64_t low,
        int64_t high,
    ) noexcept
    void nvarray_random_bool(
        nvarray_random_engine &engine,
        unsigned char *out,
        Py_ssize_t count,
        int64_t low,
        int64_t high,
    ) noexcept


cdef inline nvarray _new_shape_array(object shape, object dtype, bint zero_fill):
    cdef Py_ssize_t dim
    cdef tuple dimensions
    if type(shape) is int:
        dim = shape
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        if dim == 0:
            dimensions = (0,)
        elif dim == 1:
            dimensions = (1,)
        elif dim == 2:
            dimensions = (2,)
        elif dim == 3:
            dimensions = (3,)
        else:
            dimensions = (shape,)
        return _new_vector(
            dimensions, dim, FLOAT if dtype is float else _dtype_code(dtype), zero_fill
        )
    if not isinstance(shape, (tuple, list)):
        shape = (shape,)
    return _new_array(_shape_tuple(shape), _dtype_code(dtype), zero_fill)


cdef class _NativeRandom:
    cdef nvarray_random_engine engine


cdef object _random_real_values(
    _NativeRandom generator, object size, double low, double high
):
    cdef nvarray result
    cdef double scalar
    if generator is None:
        raise TypeError("random generator cannot be None")
    if size is None or (isinstance(size, (tuple, list)) and not size):
        nvarray_random_real(generator.engine, &scalar, 1, low, high)
        return scalar
    result = _new_shape_array(size, float, False)
    nvarray_random_real(
        generator.engine, <double*>result._storage.data, _array_size(result), low, high
    )
    return result


cdef object _random_int_values(
    _NativeRandom generator, object size, int kind, int64_t low, int64_t high
):
    cdef nvarray result
    cdef int64_t scalar
    if generator is None:
        raise TypeError("random generator cannot be None")
    if size is None or (isinstance(size, (tuple, list)) and not size):
        nvarray_random_int(generator.engine, &scalar, 1, low, high)
        if kind == BOOL:
            return bool(scalar)
        return scalar
    result = _new_shape_array(size, _dtype_object(kind), False)
    if kind == INT:
        nvarray_random_int(
            generator.engine, <int64_t*>result._storage.data,
            _array_size(result),
            low,
            high,
        )
    else:
        nvarray_random_bool(
            generator.engine, <unsigned char*>result._storage.data,
            _array_size(result),
            low,
            high,
        )
    return result


class _Random:
    def __init__(self):
        self._generator = _NativeRandom()
        self.seed()

    def seed(self, seed=None):
        """Seed the independent C++ generator.

        Integer seeds are reduced modulo 2**32. Other supported seed types
        are converted with Python's standard-library seeding. Sequences do not
        reproduce Python or NumPy. They are the same on every platform.
        This does not change Python's global random generator.
        """
        cdef _NativeRandom generator = self._generator
        if generator is None:
            raise TypeError("random generator cannot be None")
        if not isinstance(seed, int):
            _refuse_numpy_number(seed)
            seed = _python_random.Random(seed).getrandbits(32)
        generator.engine.seed(<uint32_t>PyLong_AsUnsignedLongMask(seed))

    def rand(self, *dimensions):
        """Return uniform samples in [0, 1).

        Return a scalar if no shape is given. Array shapes are limited to four
        dimensions.
        """
        return _random_real_values(self._generator, dimensions, 0.0, 1.0)

    def uniform(self, low=0.0, high=1.0, *, size=None):
        """Return uniform samples between scalar bounds.

        Rounding may include `high`. A missing size or empty shape returns
        a scalar.
        """
        cdef double first = _plain_float(low), last = _plain_float(high)
        if not math.isfinite(last - first):
            raise OverflowError("range exceeds valid bounds")
        return _random_real_values(self._generator, size, first, last)

    def randint(self, low, high=None, *, size=None, dtype=int):
        """Return random integers or Booleans.

        The upper bound is exclusive. If `high` is omitted, sample from zero
        up to `low`. A missing size or empty shape returns a scalar. The dtype
        is int or bool.
        """
        cdef int kind = _dtype_code(dtype)
        if kind not in (INT, BOOL):
            raise TypeError("randint dtype must be int or bool")
        low = _whole(low)
        if high is None:
            low, high = 0, low
        else:
            high = _whole(high)
        if kind == BOOL:
            if low < 0 or high > 2:
                raise ValueError("bounds are out of range for bool")
        elif low < -(1 << 63) or high > (1 << 63):
            raise ValueError("bounds are out of range for int64")
        if low >= high:
            raise ValueError("low must be less than high")
        return _random_int_values(self._generator, size, kind, low, high - 1)


random = _Random()


def zeros(shape, *, dtype=float):
    """Create an array filled with zeros.

    Create zeros of the given shape and dtype; an empty shape is a scalar."""
    if type(shape) is int:
        return _new_shape_array(shape, dtype, True)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, True)


def empty(shape, *, dtype=float):
    """Allocate an uninitialized array.

    Create uninitialized array storage; write every element before reading.

    An empty shape returns a zero scalar. The dtype defaults to float.
    """
    if type(shape) is int:
        return _new_shape_array(shape, dtype, False)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, False)


def zeros_like(a, *, dtype=None, shape=None):
    """Create zeros with the shape of `a`.

    Create zeros with the shape and optional dtype of `a`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        _refuse_foreign(a)
        target_dtype = (
            asarray(a).dtype
            if dtype is None and not _is_scalar_input(a)
            else (type(a) if dtype is None else dtype)
        )
        return full(shape, 0, dtype=target_dtype)
    cdef object converted = (array(a) if _is_scalar_input(a) else _as_array(a))
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(0)
    cdef nvarray source = converted
    return _new_array(
        source._shape, source._storage.kind if dtype is None else _dtype_code(dtype)
    )


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def empty_like(prototype, *, dtype=None, shape=None):
    """Allocate uninitialized storage like an input.

    Create uninitialized storage with the shape and optional dtype of `prototype`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    cdef nvarray native
    if shape is None and type(prototype) is nvarray:
        native = <nvarray>prototype
        if native._ndim == 1:
            return _new_vector(
                native._shape,
                native._dims[0],
                native._storage.kind if dtype is None else _dtype_code(dtype),
                False,
            )
        return _new_array(
            native._shape,
            native._storage.kind if dtype is None else _dtype_code(dtype),
            False,
        )
    if shape is not None:
        if type(prototype) is nvarray and type(shape) is tuple and shape:
            if dtype is None:
                return _new_array(
                    _shape_tuple(shape), (<nvarray>prototype)._storage.kind, False
                )
            if dtype is float or dtype is int or dtype is bool:
                return _new_array(_shape_tuple(shape), _dtype_code(dtype), False)
        _refuse_foreign(prototype)
        target_dtype = (
            asarray(prototype).dtype
            if dtype is None and not _is_scalar_input(prototype)
            else (type(prototype) if dtype is None else dtype)
        )
        return empty(shape, dtype=target_dtype)
    cdef object converted = (
        array(prototype) if _is_scalar_input(prototype) else _as_array(prototype)
    )
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(0)
    cdef nvarray a = converted
    return _new_array(
        a._shape, _dtype_code(dtype) if dtype is not None else a._storage.kind, False
    )


def ones_like(a, *, dtype=None, shape=None):
    """Create ones with the shape of `a`.

    Create ones with the shape and optional dtype of `a`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        _refuse_foreign(a)
        target_dtype = (
            asarray(a).dtype
            if dtype is None and not _is_scalar_input(a)
            else (type(a) if dtype is None else dtype)
        )
        return full(shape, 1, dtype=target_dtype)
    cdef object converted = (array(a) if _is_scalar_input(a) else _as_array(a))
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(1)
    cdef nvarray source = converted
    cdef nvarray result = _new_array(
        source._shape,
        source._storage.kind if dtype is None else _dtype_code(dtype),
        False,
    )
    _fill(result, 1)
    return result


def full(shape, fill_value, *, dtype=None):
    """Create an array filled with specified values.

    Create an array of the given shape filled with broadcastable values.

    The dtype is inferred from the fill value unless supplied.
    """
    cdef int kind
    if dtype is None and type(fill_value) is float:
        kind = FLOAT
    elif dtype is None and PyBool_Check(fill_value):
        kind = BOOL
    else:
        _refuse_foreign(fill_value)
        kind = _dtype_code(result_type(fill_value) if dtype is None else dtype)
    return _filled(shape, fill_value, kind)


cdef object _filled(object shape, object fill_value, int kind):
    cdef nvarray result
    cdef Py_ssize_t dim
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(kind)(fill_value)
    if type(shape) is int:
        dim = shape
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        result = _new_array((shape,), kind, False)
    else:
        result = _new_shape_array(shape, _dtype_object(kind), False)
    if _is_scalar_input(fill_value):
        _fill(result, fill_value)
    else:
        if isinstance(fill_value, (tuple, list)) or (
            isinstance(fill_value, nvarray)
            and ((<nvarray>fill_value)._storage.kind == BOOL) != (kind == BOOL)
        ):
            fill_value = array(fill_value, dtype=_dtype_object(kind))
        result._assign(fill_value)
    return result


cdef inline int _check_like(int kind, object value) except -1:
    # The result takes the type of the array it is like, so the value has to fit it.
    if type(value) is not nvarray:
        if _is_number(value):
            return _check_stored(kind, value)
        value = _as_array(value)
    if ((<nvarray>value)._storage.kind == BOOL) != (kind == BOOL):
        _refuse_stored(kind)
    return 0


def full_like(a, fill_value, *, dtype=None, shape=None):
    """Create a filled array like `a`.

    Create an array like `a`, filled with `fill_value`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        _refuse_foreign(a)
        target_dtype = (
            asarray(a).dtype
            if dtype is None and not _is_scalar_input(a)
            else (type(a) if dtype is None else dtype)
        )
        if dtype is None:
            _check_like(_dtype_code(target_dtype), fill_value)
        return full(shape, fill_value, dtype=target_dtype)
    cdef object converted = (array(a) if _is_scalar_input(a) else _as_array(a))
    cdef nvarray source
    if not isinstance(converted, nvarray):
        if dtype is None:
            dtype = type(converted)
            _check_like(_dtype_code(dtype), fill_value)
        return _dtype_object(_dtype_code(dtype))(fill_value)
    source = converted
    if dtype is None:
        _check_like(source._storage.kind, fill_value)
    return _filled(
        source._shape,
        fill_value,
        source._storage.kind if dtype is None else _dtype_code(dtype),
    )


def eye(N, M=None, *, k=0, dtype=float):
    """Create a matrix with a diagonal of ones.

    Create a matrix with ones on diagonal `k` and zeros elsewhere.

    The dtype determines the element type and defaults to float.
    """
    cdef Py_ssize_t rows = _whole(N)
    cdef Py_ssize_t columns = rows if M is None else _whole(M)
    cdef Py_ssize_t diagonal = _whole(k)
    cdef Py_ssize_t i, row, column, count
    cdef nvarray result
    if rows < 0 or columns < 0:
        raise ValueError("negative dimensions are not allowed")
    result = _new_array((rows, columns), _dtype_code(dtype))
    row = -diagonal if diagonal < 0 and diagonal != -PY_SSIZE_T_MAX - 1 else 0
    column = diagonal if diagonal > 0 else 0
    if diagonal == -PY_SSIZE_T_MAX - 1 or row >= rows or column >= columns:
        return result
    count = builtins.min(rows - row, columns - column)
    for i in range(count):
        if result._storage.kind == FLOAT:
            _write_double(result._storage, (row + i) * columns + column + i, 1.0)
        else:
            _write_int(result._storage, (row + i) * columns + column + i, 1)
    return result


def identity(n, *, dtype=float):
    """Create an n-by-n identity matrix.

    The dtype determines the element type and defaults to float.
    """
    return eye(n, dtype=dtype)


cdef void _fill(nvarray result, object value) except *:
    # One value for a new array. It is converted once and then repeated.
    cdef Py_ssize_t i, size = _array_size(result)
    cdef double number
    cdef int64_t whole
    if not size:
        return
    result._set(0, value)
    if result._storage.kind == FLOAT:
        number = (<double*>result._storage.data)[0]
        for i in range(size):
            (<double*>result._storage.data)[i] = number
    elif result._storage.kind == INT:
        whole = (<int64_t*>result._storage.data)[0]
        for i in range(size):
            (<int64_t*>result._storage.data)[i] = whole
    else:
        memset(result._storage.data, (<unsigned char*>result._storage.data)[0], size)


def ones(shape, *, dtype=float):
    """Create an array filled with ones.

    Create ones of the given shape and dtype; an empty shape is a scalar."""
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(1)
    cdef nvarray result = _new_shape_array(shape, dtype, False)
    _fill(result, 1)
    return result


def linspace(start, stop, num=50, *, endpoint=True, retstep=False, dtype=None, axis=0):
    """Create evenly spaced samples between endpoints.

    Return evenly spaced samples between broadcastable endpoints.

    The dtype defaults to float. Integer outputs round down.
    """
    cdef Py_ssize_t n = _whole(num)
    cdef Py_ssize_t ax, inner, parts
    cdef int kind = FLOAT if dtype is None else _dtype_code(dtype)
    cdef double first, last, step
    cdef nvarray result, starts, stops, steps
    cdef tuple shape
    cdef bint to_end = bool(endpoint)
    if n < 0:
        raise ValueError("number of samples must be non-negative")
    parts = n - 1 if to_end else n
    if _is_scalar_input(start) and _is_scalar_input(stop):
        first, last = float(start), float(stop)
        ax = _whole(axis)
        if ax != 0 and ax != -1:
            raise ValueError("axis out of bounds")
        result = _new_vector((n,), n, FLOAT, False)
        nvarray_spread(
            <double*>result._storage.data, 1, n, 1, &first, &last, &step, parts, to_end
        )
        return _linspace_result(result, step, kind, retstep)
    starts = _as_array(start)
    stops = _as_array(stop)
    shape = _broadcast_shape(
        () if _is_scalar_input(start) else starts._shape,
        () if _is_scalar_input(stop) else stops._shape,
    )
    ax = _whole(axis)
    if ax < 0:
        ax += len(shape) + 1
    if ax < 0 or ax > len(shape):
        raise ValueError("axis out of bounds")
    result = _new_array(shape[:ax] + (n,) + shape[ax:], FLOAT, False)
    steps = _new_array(shape, FLOAT, False)
    starts = _linspace_ends(starts, shape)
    stops = _linspace_ends(stops, shape)
    inner = _shape_size(shape[ax:]) if ax < len(shape) else 1
    nvarray_spread(
        <double*>result._storage.data,
        _shape_size(shape[:ax]) if ax else 1,
        n,
        inner,
        <double*
        >starts._storage.data,
        <double*
        >stops._storage.data,
        <double*
        >steps._storage.data,
        parts,
        to_end,
    )
    return _linspace_result(result, NAN if parts <= 0 else steps, kind, retstep)


cdef inline nvarray _linspace_ends(nvarray value, tuple shape):
    if value._storage.kind == FLOAT and value._shape == shape:
        if not value._offset and _is_contiguous(value):
            return value
    return broadcast_to(value, shape).astype(float)


cdef object _linspace_result(nvarray result, object step, int kind, object retstep):
    # A whole number is rounded down, as in NumPy, where a conversion cuts off.
    if kind == INT:
        result = floor(result)
    if kind != FLOAT:
        result = result.astype(_dtype_object(kind))
    return (result, step) if retstep else result


def arange(start_or_stop, stop=None, step=1, *, dtype=None):
    """Create evenly spaced values in a half-open range.

    A single argument supplies the exclusive stop. Each value is computed
    as `start + i * step` before conversion to the requested dtype.
    Boolean output converts each value to its truth value.
    """
    cdef Py_ssize_t n, i
    cdef int kind, overflow
    cdef nvarray result
    cdef object delta, last
    cdef bint small
    cdef int64_t first, stride
    cdef int64_t *target
    cdef double *real
    cdef unsigned char *truth
    cdef double origin, increment
    if (
        stop is None
        and type(start_or_stop) is int
        and type(step) is int
        and step == 1
        and (dtype is None or dtype is int or dtype is float or dtype is bool)
    ):
        first = PyLong_AsLongLongAndOverflow(start_or_stop, &overflow)
        if (
            not overflow
            and -(<int64_t>1 << 53) <= first <= (<int64_t>1 << 53)
            and first <= PY_SSIZE_T_MAX
        ):
            n = <Py_ssize_t>first if first > 0 else 0
            if dtype is float:
                result = _new_vector((n,), n, FLOAT, False)
                nvarray_float_range(<double*>result._storage.data, n, 0.0, 1.0)
            elif dtype is bool:
                result = _new_vector((n,), n, BOOL, False)
                if n:
                    truth = <unsigned char*>result._storage.data
                    truth[0] = 0
                    memset(truth + 1, 1, n - 1)
            else:
                result = _new_vector((n,), n, INT, False)
                target = <int64_t*>result._storage.data
                nvarray_int_range(target, n, 0, 1)
            return result
    if not _is_number(start_or_stop):
        _refuse_foreign(start_or_stop)
    if stop is not None and not _is_number(stop):
        _refuse_foreign(stop)
    if not _is_number(step):
        _refuse_foreign(step)
    if stop is None:
        start_or_stop, stop = 0, start_or_stop
    if step == 0:
        raise ZeroDivisionError("step must not be zero")
    n = builtins.max(0, math.ceil((stop - start_or_stop) / step))
    if dtype is None:
        kind = (
            INT
            if isinstance(start_or_stop, int)
            and isinstance(stop, int)
            and isinstance(step, int)
            else FLOAT
        )
    else:
        kind = _dtype_code(dtype)
    result = _new_vector((n,), n, kind, False)
    if not n:
        return result
    if type(start_or_stop) is int and type(step) is int:
        # With these limits the product and both endpoints fit exactly
        # in binary64 as well as int64. Check wider cases before narrowing.
        first = PyLong_AsLongLongAndOverflow(start_or_stop, &overflow)
        small = not overflow and -2147483647 <= first <= 2147483647
        stride = PyLong_AsLongLongAndOverflow(step, &overflow)
        small = (
            small
            and not overflow
            and -2147483647 <= stride <= 2147483647
            and n <= 4194304
        )
        if not small:
            delta = (n - 1) * step
            last = start_or_stop + delta
        if small or (
            -(1 << 63) <= start_or_stop < (1 << 63)
            and -(1 << 63) <= step < (1 << 63)
            and -(1 << 63) <= delta < (1 << 63)
            and -(1 << 63) <= last < (1 << 63)
        ):
            if kind == INT:
                target = <int64_t*>result._storage.data
                nvarray_int_range(target, n, first, stride)
            elif kind == BOOL:
                truth = <unsigned char*>result._storage.data
                for i in range(n):
                    truth[i] = (first + i * stride) != 0
            else:
                real = <double*>result._storage.data
                # Integer arguments perform exact integer arithmetic before conversion.
                if (
                    small
                    or (
                        -(1 << 53) <= start_or_stop <= (1 << 53)
                        and -(1 << 53) <= last <= (1 << 53)
                        and -(1 << 53) <= delta <= (1 << 53)
                    )
                ) and fegetround() == FE_TONEAREST:
                    nvarray_float_range(real, n, first, stride)
                else:
                    for i in range(n):
                        real[i] = nvarray_int64_to_double(first + i * stride)
            return result
    elif (type(start_or_stop) is int or type(start_or_stop) is float) and (
        type(step) is float
        or (type(step) is int and -(1 << 53) <= (n - 1) * step <= (1 << 53) and n > 1)
    ):
        origin = start_or_stop
        increment = step
        if kind == FLOAT:
            real = <double*>result._storage.data
            nvarray_float_range(real, n, origin, increment)
            # The object arithmetic returns the other operand unchanged when
            # adding an integer zero. Preserve the sign of the first element.
            if type(step) is int and origin == 0.0:
                real[0] = origin
            elif type(start_or_stop) is int and origin == 0.0 and increment < 0.0:
                real[0] = -0.0
            return result
        if kind == BOOL:
            nvarray_float_range_as_bool(
                <unsigned char*>result._storage.data, n, origin, increment
            )
            return result
        if nvarray_float_range_as_int(
            <int64_t*>result._storage.data, n, origin, increment
        ):
            return result
        # Some value has no int64. The loop below finds it and says which way.
    for i in range(n):
        result._set(i, start_or_stop + i * step)
    return result


ctypedef fused _extreme_type:
    double
    int64_t
    unsigned char

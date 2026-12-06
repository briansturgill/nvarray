cdef inline nvarray _new_shape_array(object shape, object dtype, bint zero_fill):
    cdef Py_ssize_t dim
    if type(shape) is int:
        dim = shape
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        return _new_array((shape,), _dtype_code(dtype), zero_fill)
    if not isinstance(shape, (tuple, list)):
        shape = (shape,)
    return _new_array(_shape_tuple(shape), _dtype_code(dtype), zero_fill)


cdef class _NativeRandom:
    cdef mt19937 engine


cdef object _random_real_values(_NativeRandom generator, object size,
                                double low, double high):
    cdef nvarray result
    cdef double scalar
    if generator is None:
        raise TypeError("random generator cannot be None")
    if size is None or (isinstance(size, (tuple, list)) and not size):
        nvarray_random_real(generator.engine, &scalar, 1, low, high)
        return scalar
    result = _new_shape_array(size, float, False)
    nvarray_random_real(generator.engine, <double *>result._storage.data,
                        _shape_size(result._shape), low, high)
    return result


cdef object _random_int_values(_NativeRandom generator, object size, int kind,
                               int64_t low, int64_t high):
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
        nvarray_random_int(generator.engine, <int64_t *>result._storage.data,
                           _shape_size(result._shape), low, high)
    else:
        nvarray_random_bool(generator.engine, <unsigned char *>result._storage.data,
                            _shape_size(result._shape), low, high)
    return result


class _Random:
    def __init__(self):
        self._generator = _NativeRandom()
        self.seed()

    def seed(self, seed=None):
        """Seed the independent C++ generator, without changing global state.

        Integer seeds are reduced modulo 2**32. Other supported seed types
        are converted with Python's standard-library seeding. Sequences do not
        reproduce Python or NumPy, and distributions can vary between C++ libraries.
        """
        cdef _NativeRandom generator = self._generator
        if generator is None:
            raise TypeError("random generator cannot be None")
        if not isinstance(seed, int):
            seed = _python_random.Random(seed).getrandbits(32)
        generator.engine.seed(<uint32_t>PyLong_AsUnsignedLongMask(seed))

    def rand(self, *dimensions):
        """Return uniform samples in [0, 1), as a scalar if no shape is given.

        Array shapes are limited to four dimensions.
        """
        return _random_real_values(self._generator, dimensions, 0.0, 1.0)

    def uniform(self, low=0.0, high=1.0, size=None):
        """Return samples between scalar bounds; rounding may include `high`.

        A missing size or empty shape returns a scalar.
        """
        cdef double first = float(low), last = float(high)
        if not math.isfinite(last - first):
            raise OverflowError("range exceeds valid bounds")
        return _random_real_values(self._generator, size, first, last)

    def randint(self, low, high=None, size=None, dtype=int):
        """Return integer or Boolean samples with an exclusive upper bound.

        If `high` is omitted, sample from zero up to `low`. A missing size or
        empty shape returns a scalar.
        """
        cdef int kind = _dtype_code(dtype)
        if kind not in (INT, BOOL):
            raise TypeError("randint dtype must be int or bool")
        low = operator.index(low)
        if high is None:
            low, high = 0, low
        else:
            high = operator.index(high)
        if kind == BOOL:
            if low < 0 or high > 2:
                raise ValueError("bounds are out of range for bool")
        elif low < -(1 << 63) or high > (1 << 63):
            raise ValueError("bounds are out of range for int64")
        if low >= high:
            raise ValueError("low must be less than high")
        return _random_int_values(self._generator, size, kind, low, high - 1)


random = _Random()


def zeros(shape, dtype=float):
    """Create zeros of the given shape and dtype; an empty shape is a scalar."""
    if type(shape) is int:
        return _new_shape_array(shape, dtype, True)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, True)


def empty(shape, dtype=float):
    """Create uninitialized array storage; write every element before reading.

    An empty shape returns a zero scalar.
    """
    if type(shape) is int:
        return _new_shape_array(shape, dtype, False)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, False)


def zeros_like(value):
    """Create zeros with the shape and dtype of `value`."""
    if _is_scalar_input(value):
        return _dtype_object(_dtype_code(type(array(value))))(0)
    cdef nvarray a = _as_array(value)
    return _new_array(a._shape, a._storage.kind)


def empty_like(value, dtype=None):
    """Create uninitialized storage with the shape and optional dtype of `value`."""
    cdef object converted = array(value) if _is_scalar_input(value) else _as_array(value)
    if not isinstance(converted, nvarray):
        return _dtype_object(_dtype_code(dtype if dtype is not None else type(converted)))(0)
    cdef nvarray a = converted
    return _new_array(a._shape, _dtype_code(dtype) if dtype is not None else a._storage.kind, False)


def ones_like(value, dtype=None):
    """Create ones with the shape and optional dtype of `value`."""
    cdef object converted = array(value) if _is_scalar_input(value) else _as_array(value)
    if not isinstance(converted, nvarray):
        return _dtype_object(_dtype_code(dtype if dtype is not None else type(converted)))(1)
    cdef nvarray a = converted
    return ones(a._shape, dtype=_dtype_object(a._storage.kind) if dtype is None else dtype)


def full(shape, fill_value, dtype=None):
    """Create an array of the given shape filled with broadcastable values."""
    cdef int kind
    cdef nvarray result
    cdef Py_ssize_t i, size, dim
    cdef double float_value
    cdef int64_t int_value
    cdef unsigned char bool_value
    if dtype is None and type(fill_value) is float:
        kind = FLOAT
    elif dtype is None and type(fill_value) is bool:
        kind = BOOL
    else:
        kind = _dtype_code(result_type(fill_value) if dtype is None else dtype)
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
        size = _shape_size(result._shape)
        if size:
            if kind == FLOAT and type(fill_value) is float:
                float_value = fill_value
                for i in range(size):
                    (<double *>result._storage.data)[i] = float_value
                return result
            result._set(0, fill_value)
            if kind == FLOAT:
                float_value = (<double *>result._storage.data)[0]
                for i in range(1, size):
                    (<double *>result._storage.data)[i] = float_value
            elif kind == INT:
                int_value = (<int64_t *>result._storage.data)[0]
                for i in range(1, size):
                    (<int64_t *>result._storage.data)[i] = int_value
            else:
                bool_value = (<unsigned char *>result._storage.data)[0]
                memset(result._storage.data, bool_value, size)
    else:
        result._assign(fill_value)
    return result


def full_like(value, fill_value, dtype=None):
    """Create an array like `value`, filled with `fill_value`."""
    cdef object converted = array(value) if _is_scalar_input(value) else _as_array(value)
    cdef nvarray a
    if not isinstance(converted, nvarray):
        return _dtype_object(_dtype_code(dtype if dtype is not None else type(converted)))(fill_value)
    a = converted
    return full(a._shape, fill_value, _dtype_object(a._storage.kind) if dtype is None else dtype)


def eye(N, M=None, k=0, dtype=float):
    """Create a matrix with ones on diagonal `k` and zeros elsewhere."""
    cdef Py_ssize_t rows = operator.index(N)
    cdef Py_ssize_t columns = rows if M is None else operator.index(M)
    cdef Py_ssize_t diagonal = operator.index(k)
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


def identity(n, dtype=float):
    """Create an n-by-n identity matrix."""
    return eye(n, dtype=dtype)


def ones(shape, dtype=float):
    """Create ones of the given shape and dtype; an empty shape is a scalar."""
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(1)
    cdef nvarray result = _new_shape_array(shape, dtype, False)
    cdef Py_ssize_t i, size = _shape_size(result._shape)
    cdef double *float_data
    cdef int64_t *int_data
    if result._storage.kind == FLOAT:
        float_data = <double *>result._storage.data
        for i in range(size):
            float_data[i] = 1.0
    elif result._storage.kind == INT:
        int_data = <int64_t *>result._storage.data
        for i in range(size):
            int_data[i] = 1
    else:
        memset(result._storage.data, 1, size)
    return result


def linspace(start, stop, num=50):
    """Return `num` evenly spaced values between scalar endpoints, inclusive."""
    cdef Py_ssize_t n = operator.index(num)
    cdef Py_ssize_t i
    cdef double first = float(start), last = float(stop), step
    cdef nvarray result
    if n < 0:
        raise ValueError("number of samples must be non-negative")
    result = _new_array((n,), FLOAT)
    if n == 1:
        _write_double(result._storage, 0, first)
    elif n > 1:
        step = (last - first) / (n - 1)
        for i in range(n):
            _write_double(result._storage, i, first + i * step)
        _write_double(result._storage, n - 1, last)
    return result


def arange(start, stop=None, step=1, dtype=None):
    """Return evenly spaced values from `start` up to but excluding `stop`."""
    cdef Py_ssize_t n, i
    cdef int kind
    cdef nvarray result
    cdef object delta, last
    cdef int64_t first, stride
    cdef int64_t *target
    if stop is None:
        start, stop = 0, start
    if step == 0:
        raise ZeroDivisionError("step must not be zero")
    n = builtins.max(0, math.ceil((stop - start) / step))
    if dtype is None:
        kind = INT if isinstance(start, int) and isinstance(stop, int) and isinstance(step, int) else FLOAT
    else:
        kind = _dtype_code(dtype)
    if (n and kind == INT and type(start) is int and type(stop) is int
            and type(step) is int):
        delta = (n - 1) * step
        last = start + delta
        if (-(1 << 63) <= start < (1 << 63)
                and -(1 << 63) <= step < (1 << 63)
                and -(1 << 63) <= delta < (1 << 63)
                and -(1 << 63) <= last < (1 << 63)):
            first = start
            stride = step
            result = _new_array((n,), kind, False)
            target = <int64_t *>result._storage.data
            for i in range(n):
                target[i] = first + i * stride
            return result
    result = _new_array((n,), kind)
    for i in range(n):
        result._set(i, start + i * step)
    return result


ctypedef fused _extreme_type:
    double
    int64_t
    unsigned char



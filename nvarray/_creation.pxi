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
        reproduce Python or NumPy, and distributions can vary between C++ libraries.
        This does not change Python's global random generator.
        """
        cdef _NativeRandom generator = self._generator
        if generator is None:
            raise TypeError("random generator cannot be None")
        if not isinstance(seed, int):
            seed = _python_random.Random(seed).getrandbits(32)
        generator.engine.seed(<uint32_t>PyLong_AsUnsignedLongMask(seed))

    def rand(self, *dimensions):
        """Return uniform samples in [0, 1).

        Return a scalar if no shape is given. Array shapes are limited to four
        dimensions.
        """
        return _random_real_values(self._generator, dimensions, 0.0, 1.0)

    def uniform(self, low=0.0, high=1.0, size=None):
        """Return uniform samples between scalar bounds.

        Rounding may include `high`. A missing size or empty shape returns
        a scalar.
        """
        cdef double first = float(low), last = float(high)
        if not math.isfinite(last - first):
            raise OverflowError("range exceeds valid bounds")
        return _random_real_values(self._generator, size, first, last)

    def randint(self, low, high=None, size=None, dtype=int):
        """Return random integers or Booleans.

        The upper bound is exclusive. If `high` is omitted, sample from zero
        up to `low`. A missing size or
        empty shape returns a scalar. The dtype is int or bool.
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
    """Create an array filled with zeros.

    Create zeros of the given shape and dtype; an empty shape is a scalar."""
    if type(shape) is int:
        return _new_shape_array(shape, dtype, True)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, True)


def empty(shape, dtype=float):
    """Allocate an uninitialized array.

    Create uninitialized array storage; write every element before reading.

    An empty shape returns a zero scalar. The dtype defaults to float.
    """
    if type(shape) is int:
        return _new_shape_array(shape, dtype, False)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, False)


def zeros_like(value, dtype=None, *, shape=None):
    """Create zeros with the shape of `value`.

    Create zeros with the shape and optional dtype of `value`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        target_dtype = (
            asarray(value).dtype
            if dtype is None and not _is_scalar_input(value)
            else (type(value) if dtype is None else dtype)
        )
        return full(shape, 0, dtype=target_dtype)
    cdef object converted = (
        array(value) if _is_scalar_input(value) else _as_array(value)
    )
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(0)
    cdef nvarray a = converted
    return _new_array(
        a._shape, a._storage.kind if dtype is None else _dtype_code(dtype)
    )


@cython.binding(False)
@cython.embedsignature(True)
@cython.embedsignature.format("clinic")
def empty_like(value, dtype=None, *, shape=None):
    """Allocate uninitialized storage like an input.

    Create uninitialized storage with the shape and optional dtype of `value`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    cdef nvarray native
    if shape is None and type(value) is nvarray:
        native = <nvarray>value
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
        if type(value) is nvarray and type(shape) is tuple and shape:
            if dtype is None:
                return _new_array(
                    _shape_tuple(shape), (<nvarray>value)._storage.kind, False
                )
            if dtype is float or dtype is int or dtype is bool:
                return _new_array(_shape_tuple(shape), _dtype_code(dtype), False)
        target_dtype = (
            asarray(value).dtype
            if dtype is None and not _is_scalar_input(value)
            else (type(value) if dtype is None else dtype)
        )
        return empty(shape, dtype=target_dtype)
    cdef object converted = (
        array(value) if _is_scalar_input(value) else _as_array(value)
    )
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(0)
    cdef nvarray a = converted
    return _new_array(
        a._shape, _dtype_code(dtype) if dtype is not None else a._storage.kind, False
    )


def ones_like(value, dtype=None, *, shape=None):
    """Create ones with the shape of `value`.

    Create ones with the shape and optional dtype of `value`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        target_dtype = (
            asarray(value).dtype
            if dtype is None and not _is_scalar_input(value)
            else (type(value) if dtype is None else dtype)
        )
        return full(shape, 1, dtype=target_dtype)
    cdef object converted = (
        array(value) if _is_scalar_input(value) else _as_array(value)
    )
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(1)
    cdef nvarray a = converted
    cdef nvarray result = _new_array(
        a._shape, a._storage.kind if dtype is None else _dtype_code(dtype), False
    )
    _fill_ones(result)
    return result


def full(shape, fill_value, dtype=None):
    """Create an array filled with specified values.

    Create an array of the given shape filled with broadcastable values.

    The dtype is inferred from the fill value unless supplied.
    """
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
        size = _array_size(result)
        if size:
            if kind == FLOAT and type(fill_value) is float:
                float_value = fill_value
                for i in range(size):
                    (<double*>result._storage.data)[i] = float_value
                return result
            result._set(0, fill_value)
            if kind == FLOAT:
                float_value = (<double*>result._storage.data)[0]
                for i in range(1, size):
                    (<double*>result._storage.data)[i] = float_value
            elif kind == INT:
                int_value = (<int64_t*>result._storage.data)[0]
                for i in range(1, size):
                    (<int64_t*>result._storage.data)[i] = int_value
            else:
                bool_value = (<unsigned char*>result._storage.data)[0]
                memset(result._storage.data, bool_value, size)
    else:
        result._assign(fill_value)
    return result


def full_like(value, fill_value, dtype=None, *, shape=None):
    """Create a filled array like `value`.

    Create an array like `value`, filled with `fill_value`.
    `shape` overrides the input shape; dtype still defaults to the input.
    """
    if shape is not None:
        target_dtype = (
            asarray(value).dtype
            if dtype is None and not _is_scalar_input(value)
            else (type(value) if dtype is None else dtype)
        )
        return full(shape, fill_value, dtype=target_dtype)
    cdef object converted = (
        array(value) if _is_scalar_input(value) else _as_array(value)
    )
    cdef nvarray a
    if not isinstance(converted, nvarray):
        return _dtype_object(
            _dtype_code(dtype if dtype is not None else type(converted))
        )(fill_value)
    a = converted
    return full(
        a._shape, fill_value, _dtype_object(a._storage.kind) if dtype is None else dtype
    )


def eye(N, M=None, k=0, dtype=float):
    """Create a matrix with a diagonal of ones.

    Create a matrix with ones on diagonal `k` and zeros elsewhere.

    The dtype determines the element type and defaults to float.
    """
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
    """Create an n-by-n identity matrix.

    The dtype determines the element type and defaults to float.
    """
    return eye(n, dtype=dtype)


cdef void _fill_ones(nvarray result) except *:
    cdef Py_ssize_t i, size = (
        result._dims[0] if result._ndim == 1 else _array_size(result)
    )
    cdef double *float_data
    cdef int64_t *int_data
    if result._storage.kind == FLOAT:
        float_data = <double*>result._storage.data
        for i in range(size):
            float_data[i] = 1.0
    elif result._storage.kind == INT:
        int_data = <int64_t*>result._storage.data
        for i in range(size):
            int_data[i] = 1
    else:
        memset(result._storage.data, 1, size)


def ones(shape, dtype=float):
    """Create an array filled with ones.

    Create ones of the given shape and dtype; an empty shape is a scalar."""
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(1)
    cdef nvarray result = _new_shape_array(shape, dtype, False)
    _fill_ones(result)
    return result


cdef inline void _linspace_scalar_fill(
    double *target,
    Py_ssize_t n,
    double first,
    double last,
    double delta,
    double step,
    Py_ssize_t divisor,
    bint endpoint,
) noexcept:
    cdef Py_ssize_t k
    cdef Py_ssize_t row_count = n - 1 if endpoint and n > 1 else n
    if divisor <= 0:
        for k in range(row_count):
            target[k] = first + k * delta
    elif step == 0:
        for k in range(row_count):
            target[k] = first + (<double>k / divisor) * delta
    else:
        for k in range(row_count):
            target[k] = first + k * step
    if row_count < n:
        target[row_count] = last


def linspace(start, stop, num=50, endpoint=True, retstep=False, dtype=None, axis=0):
    """Create evenly spaced samples between endpoints.

    Return evenly spaced samples between broadcastable endpoints.

    The dtype defaults to float. Integer outputs round down.
    """
    cdef Py_ssize_t n = operator.index(num)
    cdef Py_ssize_t i, k, ax, inner, base_size, position, divisor, row_count
    cdef int output_kind
    cdef double first, last, step, delta
    cdef double *target
    cdef nvarray result, starts, stops, steps
    cdef tuple base_shape, output_shape
    cdef bint start_scalar = _is_scalar_input(start)
    cdef bint stop_scalar = _is_scalar_input(stop)
    cdef bint exact_endpoint = endpoint is True or endpoint is False
    cdef object step_result
    if n < 0:
        raise ValueError("number of samples must be non-negative")
    if (
        start_scalar
        and stop_scalar
        and endpoint is True
        and retstep is False
        and dtype is None
        and axis == 0
    ):
        first, last = float(start), float(stop)
        result = _new_array((n,), FLOAT, False)
        target = <double*>result._storage.data
        if n:
            delta = last - first
            divisor = n - 1
            step = delta / divisor if divisor > 0 else NAN
            _linspace_scalar_fill(target, n, first, last, delta, step, divisor, True)
        return result
    if start_scalar and stop_scalar:
        if type(start) is float and type(stop) is float:
            first = PyFloat_AS_DOUBLE(start)
            last = PyFloat_AS_DOUBLE(stop)
        else:
            starts = _as_array(start)
            stops = _as_array(stop)
            first = _read_double(starts._storage, starts._offset)
            last = _read_double(stops._storage, stops._offset)
        ax = operator.index(axis)
        if ax != 0 and ax != -1:
            raise ValueError("axis out of bounds")
        result = _new_array((n,), FLOAT, False)
        target = <double*>result._storage.data
        delta = last - first
        divisor = n - 1 if endpoint else n
        step = delta / divisor if divisor > 0 else NAN
        if exact_endpoint:
            _linspace_scalar_fill(
                target, n, first, last, delta, step, divisor, endpoint is True
            )
        else:
            for k in range(n):
                if endpoint and n > 1 and k == n - 1:
                    target[k] = last
                elif divisor <= 0:
                    target[k] = first + k * delta
                elif step == 0:
                    target[k] = first + (<double>k / divisor) * delta
                else:
                    target[k] = first + k * step
        if dtype is not None:
            output_kind = _dtype_code(dtype)
            if output_kind == INT:
                result = floor(result)
            if output_kind != FLOAT:
                result = result.astype(dtype)
        if retstep:
            return result, step
        return result
    starts = _as_array(start)
    stops = _as_array(stop)
    base_shape = _broadcast_shape(
        () if start_scalar else starts._shape, () if stop_scalar else stops._shape
    )
    ax = operator.index(axis)
    if ax < 0:
        ax += len(base_shape) + 1
    if ax < 0 or ax > len(base_shape):
        raise ValueError("axis out of bounds")
    output_shape = base_shape[:ax] + (n,) + base_shape[ax:]
    result = _new_array(output_shape, FLOAT, False)
    steps = _new_array(base_shape if base_shape else (1,), FLOAT, False)
    base_size = _shape_size(base_shape) if base_shape else 1
    inner = _shape_size(base_shape[ax:]) if ax < len(base_shape) else 1
    divisor = n - 1 if endpoint else n
    row_count = n - 1 if endpoint is True and n > 1 else n
    target = <double*>result._storage.data
    for i in range(base_size):
        first = _read_double(
            starts._storage,
            (
                starts._offset
                if start_scalar
                else _broadcast_offset(starts, base_shape, i)
            ),
        )
        last = _read_double(
            stops._storage,
            stops._offset if stop_scalar else _broadcast_offset(stops, base_shape, i),
        )
        delta = last - first
        step = delta / divisor if divisor > 0 else NAN
        _write_double(steps._storage, i, step)
        if exact_endpoint:
            position = (i // inner * n) * inner + i % inner
            if divisor <= 0:
                for k in range(row_count):
                    target[position + k * inner] = first + k * delta
            elif step == 0:
                for k in range(row_count):
                    target[position + k * inner] = first + (<double>k / divisor) * delta
            else:
                for k in range(row_count):
                    target[position + k * inner] = first + k * step
            if row_count < n:
                target[position + row_count * inner] = last
            continue
        for k in range(n):
            position = (i // inner * n + k) * inner + i % inner
            if endpoint and n > 1 and k == n - 1:
                _write_double(result._storage, position, last)
            elif divisor <= 0:
                _write_double(result._storage, position, first + k * delta)
            elif step == 0:
                _write_double(
                    result._storage, position, first + (<double>k / divisor) * delta
                )
            else:
                _write_double(result._storage, position, first + k * step)
    if dtype is not None:
        output_kind = _dtype_code(dtype)
        if output_kind == INT:
            result = floor(result)
        if output_kind != FLOAT:
            result = result.astype(dtype)
    if retstep:
        step_result = NAN if divisor <= 0 else steps if base_shape else steps._get(0)
        return result, step_result
    return result


cdef extern from *:
    """
    #include <cmath>
    template<class T>
    struct nvarray_unit_range_prefix {
        static constexpr int size = 1024;
        T values[size];
        constexpr nvarray_unit_range_prefix() : values{} {
            for (int i = 0; i < size; ++i) values[i] = i;
        }
    };

    template<class T>
    static bool nvarray_copy_unit_range(T *target, Py_ssize_t count) noexcept {
        if (count < 32 || count > nvarray_unit_range_prefix<T>::size) return false;
        static constexpr nvarray_unit_range_prefix<T> prefix;
        memcpy(target, prefix.values, count * sizeof(T));
        return true;
    }

    // Independent lanes expose vector stores even on targets where converting
    // a vector of 64-bit indexes to doubles requires several instructions.
    static constexpr int nvarray_range_lanes = 16;

    static void nvarray_fill_int_range(int64_t *target, Py_ssize_t count,
                                         int64_t start, int64_t step) noexcept {
        if (start == 0 && step == 1 && nvarray_copy_unit_range(target, count)) return;
        constexpr int lanes = 8;
        uint64_t offsets[lanes];
        const uint64_t stride = static_cast<uint64_t>(step);
        uint64_t base = static_cast<uint64_t>(start);
        for (int j = 0; j < lanes; ++j)
            offsets[j] = j * stride;
        Py_ssize_t i = 0;
        for (; i <= count - lanes; i += lanes) {
            for (int j = 0; j < lanes; ++j)
                reinterpret_cast<uint64_t *>(target)[i + j] = base + offsets[j];
            base += lanes * stride;
        }
        for (; i < count; ++i)
            reinterpret_cast<uint64_t *>(target)[i] = static_cast<uint64_t>(start) + i * stride;
    }

    // Python rounds the product before adding the start, even on FMA targets.
    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((noinline, optimize("fp-contract=off")))
    #endif
    static void nvarray_fill_float_range(double *target, Py_ssize_t count,
                                         double start, double step) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        const bool unit = start == 0.0 && step == 1.0 && !std::signbit(start);
        if (unit && nvarray_copy_unit_range(target, count)) return;
        constexpr int lanes = nvarray_range_lanes;
        Py_ssize_t i = 0;
        if (count <= (INT64_C(1) << 53) - lanes) {
            // Increment only the exactly representable indices. Accumulating
            // the floating-point step itself changes rounding over the range.
            double indices[lanes];
            for (int j = 0; j < lanes; ++j) indices[j] = j;
            for (; i <= count - lanes; i += lanes) {
                for (int j = 0; j < lanes; ++j) {
                    target[i + j] = unit ? indices[j] : start + indices[j] * step;
                    indices[j] += lanes;
                }
            }
        }
        for (; i < count; ++i) target[i] = start + static_cast<double>(i) * step;
    }

    // Conversion is per value. In particular a fractional step need not
    // become zero when producing integers. Replay exceptional casts in Python.
    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((noinline, optimize("fp-contract=off")))
    #endif
    static bool nvarray_cast_real_range(int64_t *integer, unsigned char *boolean,
                                         Py_ssize_t count, double start, double step) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        for (Py_ssize_t i = 0; i < count; ++i) {
            const double value = start + static_cast<double>(i) * step;
            if (integer) {
                if (!(value >= -0x1p63 && value < 0x1p63)) return false;
                integer[i] = static_cast<int64_t>(value);
            } else {
                boolean[i] = value != 0.0;
            }
        }
        return true;
    }
    """
    bint nvarray_copy_unit_range(int64_t *target, Py_ssize_t count) noexcept
    bint nvarray_cast_real_range(
        int64_t *integer,
        unsigned char *boolean,
        Py_ssize_t count,
        double start,
        double step,
    ) noexcept
    void nvarray_fill_int_range(
        int64_t *target, Py_ssize_t count, int64_t start, int64_t step
    ) noexcept
    void nvarray_fill_float_range(
        double *target, Py_ssize_t count, double start, double step
    ) noexcept


def arange(start, stop=None, step=1, dtype=None):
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
        and type(start) is int
        and type(step) is int
        and step == 1
        and (dtype is None or dtype is int or dtype is float or dtype is bool)
    ):
        first = PyLong_AsLongLongAndOverflow(start, &overflow)
        if (
            not overflow
            and -(<int64_t>1 << 53) <= first <= (<int64_t>1 << 53)
            and first <= PY_SSIZE_T_MAX
        ):
            n = <Py_ssize_t>first if first > 0 else 0
            if dtype is float:
                result = _new_vector((n,), n, FLOAT, False)
                nvarray_fill_float_range(<double*>result._storage.data, n, 0.0, 1.0)
            elif dtype is bool:
                result = _new_vector((n,), n, BOOL, False)
                if n:
                    truth = <unsigned char*>result._storage.data
                    truth[0] = 0
                    memset(truth + 1, 1, n - 1)
            else:
                result = _new_vector((n,), n, INT, False)
                target = <int64_t*>result._storage.data
                nvarray_fill_int_range(target, n, 0, 1)
            return result
    if stop is None:
        start, stop = 0, start
    if step == 0:
        raise ZeroDivisionError("step must not be zero")
    n = builtins.max(0, math.ceil((stop - start) / step))
    if dtype is None:
        kind = (
            INT
            if isinstance(start, int)
            and isinstance(stop, int)
            and isinstance(step, int)
            else FLOAT
        )
    else:
        kind = _dtype_code(dtype)
    result = _new_vector((n,), n, kind, False)
    if not n:
        return result
    if type(start) is int and type(step) is int:
        # With these limits the product and both endpoints fit exactly
        # in binary64 as well as int64. Check wider cases before narrowing.
        first = PyLong_AsLongLongAndOverflow(start, &overflow)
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
            last = start + delta
        if small or (
            -(1 << 63) <= start < (1 << 63)
            and -(1 << 63) <= step < (1 << 63)
            and -(1 << 63) <= delta < (1 << 63)
            and -(1 << 63) <= last < (1 << 63)
        ):
            if kind == INT:
                target = <int64_t*>result._storage.data
                nvarray_fill_int_range(target, n, first, stride)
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
                        -(1 << 53) <= start <= (1 << 53)
                        and -(1 << 53) <= last <= (1 << 53)
                        and -(1 << 53) <= delta <= (1 << 53)
                    )
                ) and fegetround() == FE_TONEAREST:
                    nvarray_fill_float_range(real, n, first, stride)
                else:
                    for i in range(n):
                        real[i] = nvarray_int64_to_double(first + i * stride)
            return result
    elif (type(start) is int or type(start) is float) and (
        type(step) is float
        or (type(step) is int and -(1 << 53) <= (n - 1) * step <= (1 << 53) and n > 1)
    ):
        origin = start
        increment = step
        if kind == FLOAT:
            real = <double*>result._storage.data
            nvarray_fill_float_range(real, n, origin, increment)
            # The object arithmetic returns the other operand unchanged when
            # adding an integer zero. Preserve the sign of the first element.
            if type(step) is int and origin == 0.0:
                real[0] = origin
            elif type(start) is int and origin == 0.0 and increment < 0.0:
                real[0] = -0.0
            return result
        if nvarray_cast_real_range(
            <int64_t*>result._storage.data if kind == INT else NULL,
            <unsigned char*>result._storage.data if kind == BOOL else NULL,
            n,
            origin,
            increment,
        ):
            return result
    for i in range(n):
        result._set(i, start + i * step)
    return result


ctypedef fused _extreme_type:
    double
    int64_t
    unsigned char

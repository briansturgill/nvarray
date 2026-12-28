ctypedef fused _comparison_type:
    double
    int64_t
    unsigned char


ctypedef fused _bitwise_type:
    int64_t
    unsigned char


ctypedef fused _bitwise_result_type:
    int64_t
    unsigned char


cdef bint _direct_output_layout(nvarray output) noexcept:
    return (
        _is_contiguous(output)
        or (output._ndim == 1 and output._steps[0] != 0)
        or (
            output._ndim == 2
            and output._steps[1] > 0
            and output._steps[0] > 0
            and output._steps[0] // output._steps[1] >= output._dims[1]
        )
        or _has_fortran_layout(output)
    )


cdef struct _BroadcastRows:
    Py_ssize_t inner, rows, ai, bi, step_a, step_b, ndim
    Py_ssize_t coordinates[4]
    Py_ssize_t a_steps[4]
    Py_ssize_t b_steps[4]
    Py_ssize_t dims[4]


cdef inline uint64_t _float_magnitude_bits(double value) noexcept:
    cdef uint64_t bits
    memcpy(&bits, &value, sizeof(bits))
    return bits & <uint64_t>0x7FFFFFFFFFFFFFFF


cdef inline bint _small_float_safe(double value) noexcept:
    cdef double limit = 1e150
    return _float_magnitude_bits(value) <= _float_magnitude_bits(limit)


cdef bint _small_float_norm(nvarray vector, double *values, double *length) noexcept:
    cdef Py_ssize_t i, n = vector._dims[0]
    cdef double total = 0.0
    cdef volatile double square
    if (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or vector._ndim != 1
        or n < 2
        or n > 3
        or vector._storage.kind != FLOAT
    ):
        return False
    for i in range(n):
        values[i] = (<double*>vector._storage.data)[
            vector._offset + i * vector._steps[0]
        ]
        if not _small_float_safe(values[i]):
            return False
    for i in range(n):
        square = values[i] * values[i]
        total += square
    length[0] = c_sqrt(total)
    return True


cdef void _begin_float_errors(fexcept_t *saved) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if fegetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(mask) != 0:
        raise RuntimeError("could not clear floating-point exception state")


cdef void _require_distinct_output_elements(nvarray output) except *:
    cdef size_t strides[4]
    cdef size_t widths[4]
    cdef size_t stride, span = 0
    cdef Py_ssize_t axis, dimension, count = 0, i, slot, size
    cdef vector[Py_ssize_t] offsets
    if _direct_output_layout(output):
        return
    # Sliced row-major buffers usually retain increasing stride magnitudes.
    for axis in range(output._ndim - 1, -1, -1):
        dimension = output._dims[axis]
        if dimension == 0:
            return
        if dimension > 1:
            stride = <size_t>output._steps[axis]
            if output._steps[axis] < 0:
                stride = 0 - stride
            if stride <= span:
                break
            span += (dimension - 1) * stride
    else:
        return
    span = 0
    # The axis count is bounded by four. Insert each nontrivial stride in order.
    for axis in range(output._ndim):
        dimension = output._dims[axis]
        if dimension == 0:
            return
        if dimension > 1:
            stride = <size_t>output._steps[axis]
            if output._steps[axis] < 0:
                stride = 0 - stride
            slot = count
            while slot and strides[slot - 1] > stride:
                strides[slot] = strides[slot - 1]
                widths[slot] = widths[slot - 1]
                slot -= 1
            strides[slot] = stride
            widths[slot] = dimension - 1
            count += 1
    # A stride larger than the span of all faster axes cannot alias them.
    for i in range(count):
        stride = strides[i]
        if stride == 0:
            raise ValueError("out elements must not overlap")
        if stride <= span:
            break
        span += widths[i] * stride
    else:
        return
    # Unusual buffer exporters can provide injective layouts beyond that test.
    size = _array_size(output)
    offsets.resize(size)
    for i in range(size):
        offsets[i] = output._linear_offset(i)
    cpp_sort(offsets.begin(), offsets.end())
    for i in range(1, size):
        if offsets[i] == offsets[i - 1]:
            raise ValueError("out elements must not overlap")


cdef int _operand_kind(object value):
    if type(value) is int:
        return INT
    if type(value) is float:
        return FLOAT
    if PyBool_Check(value):
        return BOOL
    return _as_array(value)._storage.kind


cdef inline object _float_number(object number):
    # For functions that always calculate in float64.
    if type(number) is int:
        return PyLong_AsDouble(number)
    if PyBool_Check(number):
        return 1.0 if number is True else 0.0
    return number


cdef inline int _promoted_kind(object left, object right):
    cdef int a = _operand_kind(left), b = _operand_kind(right)
    return FLOAT if a == FLOAT or b == FLOAT else INT if a == INT or b == INT else BOOL


cdef void _check_input_casting(
    object casting, object left, object right=_ARG_MISSING, bint floating=False
) except *:
    cdef int first, second
    if casting not in ("no", "equiv"):
        return
    first = _operand_kind(left)
    if right is not _ARG_MISSING:
        second = _operand_kind(right)
        # Python integer scalars can adapt to an existing floating loop.
        if casting == "no" and type(left) is int and second == FLOAT:
            first = FLOAT
        if casting == "no" and type(right) is int and first == FLOAT:
            second = FLOAT
        if first != second or (floating and second != FLOAT):
            raise TypeError("input dtypes require conversion under this casting rule")
    if floating and first != FLOAT:
        raise TypeError("input dtype requires conversion under this casting rule")


cdef tuple _operand_shape(object value):
    return () if _is_scalar_input(value) else _as_array(value)._shape


cdef inline object _normalize_out(object out):
    if out is None:
        return None
    if isinstance(out, tuple):
        if len(out) != 1:
            raise ValueError("a single-result call needs one output")
        return out[0]
    return out


cdef void _validate_casting(object casting) except *:
    if casting not in ("no", "equiv", "safe", "same_kind", "unsafe"):
        raise ValueError("invalid casting rule")


cdef inline bint _can_cast_output(int source, int target, object casting):
    if source == target or casting == "unsafe":
        return True
    if casting in ("no", "equiv"):
        return False
    # Only native bool, int64 and float64 are supported.
    return source == BOOL or (source == INT and target == FLOAT)


cdef bint _output_fallback(object out, tuple shape, int kind, object casting):
    cdef nvarray output = _require_output(out, False)
    if not _can_cast_output(kind, output._storage.kind, casting):
        raise TypeError("result dtype cannot be cast to out under the casting rule")
    if (
        output._shape != shape
        and _broadcast_shape(shape, output._shape) != output._shape
    ):
        raise ValueError("out has an incompatible shape")
    return output._shape != shape or output._storage.kind != kind


cdef object _store_result(
    object result, object out, object casting="same_kind", bint broadcast=True
):
    cdef nvarray output, converted
    cdef tuple dimensions
    out = _normalize_out(out)
    if out is None:
        return result
    output = _require_output(out, False)
    dimensions = (<nvarray>result)._shape if isinstance(result, nvarray) else ()
    if not broadcast and dimensions != output._shape:
        raise ValueError("out must have the exact result shape")
    if broadcast and _broadcast_shape(dimensions, output._shape) != output._shape:
        raise ValueError("out has an incompatible shape")
    converted = _as_array(result)
    if not _can_cast_output(converted._storage.kind, output._storage.kind, casting):
        raise TypeError("result dtype cannot be cast to out under the casting rule")
    if converted._storage.kind != output._storage.kind:
        converted = converted.astype(output.dtype)
    if (
        dimensions == output._shape
        and converted._storage.kind == output._storage.kind
        and (
            converted is output
            or not _strided_storage_overlaps_output(converted, output, output.size)
        )
    ):
        return _copy_output(converted, output)
    # The computed result has independent storage, so assignments may overlap
    # any original operand without corrupting unread input.
    output._assign(converted if dimensions else converted._get(converted._offset))
    return output


cdef inline nvarray _require_output(object out, bint scalar):
    cdef nvarray output
    if not isinstance(out, nvarray):
        raise TypeError("out must be a nvarray")
    if scalar:
        raise ValueError("out is not supported for a scalar result")
    output = out
    output._require_writable()
    _require_distinct_output_elements(output)
    return output


@cython.cdivision(True)
cdef size_t _output_stride_gcd(nvarray a, size_t period, size_t width) noexcept:
    cdef Py_ssize_t axis
    cdef size_t stride, remainder
    for axis in range(a._ndim):
        if a._dims[axis] <= 1:
            continue
        stride = <size_t>a._steps[axis]
        if a._steps[axis] < 0:
            stride = 0 - stride
        if stride > <size_t>PY_SSIZE_T_MAX // width:
            return 1
        stride *= width
        while stride:
            remainder = period % stride
            period = stride
            stride = remainder
    return period


@cython.cdivision(True)
cdef bint _disjoint_interleaved_outputs(
    nvarray left, nvarray right, size_t width, size_t right_width
) noexcept:
    # Every element starts at the same residue as its own view's origin
    # modulo the gcd of all active byte strides. Check the entire element,
    # including both directions around the period for unaligned buffers.
    cdef size_t a, b, gap
    cdef size_t period = _output_stride_gcd(left, 0, width)
    period = _output_stride_gcd(right, period, right_width)
    if period < width + right_width:
        return False
    a = (
        <uintptr_t>(
            <char*>left._storage.data + left._offset * <Py_ssize_t>width
        ) % period
    )
    b = (
        <uintptr_t>(
            <char*>right._storage.data + right._offset * <Py_ssize_t>right_width
        ) % period
    )
    gap = b - a if b >= a else period - (a - b)
    return gap >= width and period - gap >= right_width


cdef bint _output_arrays_overlap(
    nvarray left, nvarray right, Py_ssize_t size
) except -1:
    cdef Py_ssize_t i, byte, width = _itemsize(left._storage.kind)
    cdef Py_ssize_t right_width = _itemsize(right._storage.kind)
    cdef uintptr_t left_start = <uintptr_t>left._storage.data
    cdef uintptr_t right_start = <uintptr_t>right._storage.data
    cdef uintptr_t address
    cdef set addresses
    if (
        not left.size
        or not right.size
        or not _strided_storage_overlaps_output(left, right, right.size)
    ):
        return False
    if _is_contiguous(left) and _is_contiguous(right):
        return True
    if _disjoint_interleaved_outputs(left, right, width, right_width):
        return False
    addresses = set()
    for i in range(left.size):
        address = left_start + left._linear_offset(i) * width
        for byte in range(width):
            addresses.add(address + byte)
    for i in range(right.size):
        address = right_start + right._linear_offset(i) * right_width
        for byte in range(right_width):
            if address + byte in addresses:
                return True
    return False

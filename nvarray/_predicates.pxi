cdef extern from *:
    """
    template<class Source, int op>
    static inline unsigned char nvarray_classify_word(const Source *source) noexcept {
        if (std::is_same<Source, int64_t>::value) return *source < 0;
        uint64_t bits;
        memcpy(&bits, source, sizeof(bits));
        const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        switch (op) {
            case 0: return magnitude > infinity;
            case 1: return magnitude == infinity;
            case 2: return (static_cast<uint16_t>(bits >> 48) & 0x7ff0u) != 0x7ff0u;
            case 3: return bits >> 63;
            case 4: return bits == UINT64_C(0xfff0000000000000);
            default: return bits == infinity;
        }
    }

    template<int op>
    static Py_ssize_t nvarray_predicate_stride_two(
        const double *source, unsigned char *target, Py_ssize_t length
    ) noexcept {
        Py_ssize_t i = 0;
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        const auto magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const auto infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        // A deinterleaved load also reads the byte span after the last
        // selected value. Leave at least one selected value for the tail.
        for (; i < length - 8; i += 8) {
            uint64x2_t masks[4];
            for (int j = 0; j < 4; ++j) {
                const auto values = vld2q_f64(source + 2*i + 4*j).val[0];
                const auto absolute = vandq_u64(vreinterpretq_u64_f64(values), magnitude);
                if (op == 0) masks[j] = vcgtq_u64(absolute, infinity);
                else if (op == 1) masks[j] = vceqq_u64(absolute, infinity);
                else masks[j] = vcltq_u64(absolute, infinity);
            }
            nvarray_store_bool_masks(target + i, masks);
        }
    #endif
        return i;
    }

    template<class Source, int op>
    static void nvarray_predicate_remaining(
        const Source *__restrict source, unsigned char *__restrict target,
        Py_ssize_t length, Py_ssize_t step
    ) noexcept {
        if (step == 1) {
            for (Py_ssize_t i = 0; i < length; ++i)
                target[i] = nvarray_classify_word<Source, op>(source + i);
        } else if (step == -1) {
            // Forward loads let GCC vectorize the classification and reverse the output lanes.
            const Source *first = source - (length - 1);
            for (Py_ssize_t i = 0; i < length; ++i)
                target[length - 1 - i] = nvarray_classify_word<Source, op>(first + i);
        } else if (step == 2 || step == -2) {
            const Source *first = step == 2 ? source : source - 2 * (length - 1);
            if (step == 2) {
                Py_ssize_t i = 0;
                if (std::is_same<Source, double>::value && op <= 2) {
                    i = nvarray_predicate_stride_two<op>(
                        reinterpret_cast<const double *>(source), target, length
                    );
                }
                for (; i < length; ++i)
                    target[i] = nvarray_classify_word<Source, op>(first + 2 * i);
            } else {
                for (Py_ssize_t i = 0; i < length; ++i)
                    target[length - 1 - i] = nvarray_classify_word<Source, op>(first + 2 * i);
            }
        } else {
            for (Py_ssize_t i = 0; i < length; ++i)
                target[i] = nvarray_classify_word<Source, op>(source + i * step);
        }
    }

    template<class Source, int op>
    static void nvarray_predicate_transposed(
        const Source *data, unsigned char *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t column_step
    ) noexcept {
        constexpr Py_ssize_t block = 16;
        for (Py_ssize_t y = 0; y < rows; y += block) {
            const Py_ssize_t height = std::min(block, rows - y);
            for (Py_ssize_t x = 0; x < columns; x += block) {
                const Py_ssize_t width = std::min(block, columns - x);
                unsigned char tile[block][block];
                for (Py_ssize_t j = 0; j < width; ++j) {
                    const Source *column = data + (x + j) * column_step + y * row_step;
                    Py_ssize_t done = 0;
                    if (std::is_same<Source, double>::value && row_step == 1)
                        done = nvarray_float_predicate(
                            reinterpret_cast<const double *>(column), tile[j], height, op
                        );
                    if (done < height)
                        nvarray_predicate_remaining<Source, op>(
                            column + done * row_step, tile[j] + done, height - done, row_step
                        );
                }
                for (Py_ssize_t i = 0; i < height; ++i) {
                    unsigned char *row = target + (y + i) * columns + x;
                    for (Py_ssize_t j = 0; j < width; ++j) row[j] = tile[j][i];
                }
            }
        }
    }

    static void nvarray_signbit_transposed(
        const int64_t *source, unsigned char *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t column_step
    ) noexcept {
        nvarray_predicate_transposed<int64_t, 3>(source, target, rows, columns, row_step, column_step);
    }

    static void nvarray_signbit_int_span(
        const int64_t *source, unsigned char *target, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        nvarray_predicate_remaining<int64_t, 3>(source, target, size, step);
    }

    template<int op>
    static void nvarray_float_predicate_layout(
        const double *source, unsigned char *target, Py_ssize_t length,
        Py_ssize_t step, Py_ssize_t rows, Py_ssize_t column_step
    ) noexcept {
        if (rows)
            nvarray_predicate_transposed<double, op>(source, target, rows, length, step, column_step);
        else
            nvarray_predicate_remaining<double, op>(source, target, length, step);
    }

    static void nvarray_float_predicate_portable(
        const double *source, unsigned char *target, Py_ssize_t length,
        Py_ssize_t step, int op, Py_ssize_t rows, Py_ssize_t column_step
    ) noexcept {
        switch (op) {
            case 0: return nvarray_float_predicate_layout<0>(source, target, length, step, rows, column_step);
            case 1: return nvarray_float_predicate_layout<1>(source, target, length, step, rows, column_step);
            case 2: return nvarray_float_predicate_layout<2>(source, target, length, step, rows, column_step);
            case 3: return nvarray_float_predicate_layout<3>(source, target, length, step, rows, column_step);
            case 4: return nvarray_float_predicate_layout<4>(source, target, length, step, rows, column_step);
            default: return nvarray_float_predicate_layout<5>(source, target, length, step, rows, column_step);
        }
    }

    template<int op>
    static void nvarray_predicate_strided_destination(
            const double *source, unsigned char *target, Py_ssize_t length,
            Py_ssize_t source_step, Py_ssize_t target_step) noexcept {
        for (Py_ssize_t i = 0; i < length; ++i)
            target[i * target_step] = nvarray_classify_word<double, op>(source + i * source_step);
    }

    static void nvarray_float_predicate_strided_output(
            const double *source, unsigned char *target, Py_ssize_t length,
            Py_ssize_t source_step, Py_ssize_t target_step, int op) noexcept {
        switch (op) {
            case 0: return nvarray_predicate_strided_destination<0>(source, target, length, source_step, target_step);
            case 1: return nvarray_predicate_strided_destination<1>(source, target, length, source_step, target_step);
            case 2: return nvarray_predicate_strided_destination<2>(source, target, length, source_step, target_step);
            case 3: return nvarray_predicate_strided_destination<3>(source, target, length, source_step, target_step);
            case 4: return nvarray_predicate_strided_destination<4>(source, target, length, source_step, target_step);
            default: return nvarray_predicate_strided_destination<5>(source, target, length, source_step, target_step);
        }
    }

    static bool nvarray_all_finite(const double *source, Py_ssize_t size) noexcept {
        // Reduce one cache-sized block at a time so sparse exceptional
        // values still fail promptly and the compiler can vectorize.
        constexpr Py_ssize_t block = 128;
        for (Py_ssize_t start = 0; start < size; start += block) {
            const Py_ssize_t length = std::min(block, size - start);
            unsigned int nonfinite = 0;
            for (Py_ssize_t i = 0; i < length; ++i)
                nonfinite |= !nvarray_classify_word<double, 2>(source + start + i);
            if (nonfinite) return false;
        }
        return true;
    }
    """
    void nvarray_float_predicate_portable(
        const double *source,
        unsigned char *target,
        Py_ssize_t length,
        Py_ssize_t step,
        int op,
        Py_ssize_t rows,
        Py_ssize_t column_step,
    ) noexcept
    void nvarray_signbit_transposed(
        const int64_t *data,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    void nvarray_float_predicate_strided_output(
        const double *, unsigned char *, Py_ssize_t, Py_ssize_t, Py_ssize_t, int
    ) noexcept
    bint nvarray_all_finite(const double *source, Py_ssize_t size) noexcept
    void nvarray_signbit_int_span(
        const int64_t *source,
        unsigned char *target,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept


cdef void _float_predicate_bits(
    double *source, unsigned char *target, Py_ssize_t length, Py_ssize_t step, int op
) noexcept:
    cdef Py_ssize_t start = 0, width, done
    cdef double *block_source
    cdef unsigned char block[256]
    if NVARRAY_X64_SSE2 and step == -1 and op in (0, 2) and length >= 128:
        start = nvarray_reversed_predicate_avx2_prefix(source, target, length, op)
        if start:
            nvarray_float_predicate_portable(
                source - start, target + start, length - start, -1, op, 0, 0
            )
            return
    if (
        NVARRAY_PARALLEL_ELEMENTWISE
        and length >= 32768
        and nvarray_parallel_predicate(source, target, length, step, op)
    ):
        return
    if step == 1:
        start = nvarray_float_predicate(source, target, length, op)
    elif step == -1 and NVARRAY_COMMON_KERNELS:
        start = nvarray_reversed_finite_predicate(source, target, length, op)
    elif step == -1 and (
        NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_DARWIN_ARM64
    ):
        start = nvarray_reversed_float_predicate(source, target, length, op)
    elif step == -1 and op == 0:
        start = nvarray_reversed_isnan_zero_prefix(source, target, length)
    if not NVARRAY_COMMON_KERNELS and step == -1 and length - start >= 256:
        while start < length:
            width = min(256, length - start)
            block_source = source - (start + width - 1)
            done = nvarray_float_predicate(block_source, block, width, op)
            if done < width:
                nvarray_float_predicate_portable(
                    block_source + done,
                    block + done,
                    width - done,
                    1,
                    op,
                    0,
                    0,
                )
            _copy_reversed_bytes(
                <char*>block + width - 1, <char*>target + start, width, 1
            )
            start += width
        return
    if start < length:
        nvarray_float_predicate_portable(
            source + start * step,
            target + start,
            length - start,
            step,
            op,
            0,
            0,
        )


@cython.cdivision(True)
cdef void _strided_float_predicate_bits(
    nvarray a,
    unsigned char *target,
    Py_ssize_t length,
    int op,
) noexcept:
    cdef double *source = <double*>a._storage.data
    cdef Py_ssize_t last = a._ndim - 1, offset = a._offset, row, axis, width, rows, step
    cdef Py_ssize_t coordinates[4]
    if _is_reversed_contiguous_unary(a):
        _float_predicate_bits(source + offset, target, length, -1, op)
        return
    if last == 1 and a._steps[0] in (-1, 1) and a._dims[0] >= 8 and a._dims[1] >= 8:
        if (
            op == 2
            and _has_fortran_layout(a)
            and nvarray_all_finite(source + offset, length)
        ):
            memset(target, 1, length)
            return
        nvarray_float_predicate_portable(
            source + offset,
            target,
            a._dims[1],
            a._steps[0],
            op,
            a._dims[0],
            a._steps[1],
        )
        return
    while last and a._dims[last] == 1:
        last -= 1
    width, step = a._dims[last], a._steps[last]
    _collapse_inner_span(a, &last, &width, step)
    rows = length // width
    for axis in range(last):
        coordinates[axis] = 0
    for row in range(rows):
        _float_predicate_bits(source + offset, target + row * width, width, step, op)
        if row + 1 < rows:
            offset = _next_strided_row(a, offset, coordinates, last)


@cython.cdivision(True)
cdef void _integer_signbit(
    nvarray a,
    unsigned char *target,
    Py_ssize_t length,
    bint contiguous,
) noexcept:
    cdef int64_t *source = <int64_t*>a._storage.data + a._offset
    cdef Py_ssize_t i, step, width, rows, last = a._ndim - 1, offset = 0
    cdef Py_ssize_t coordinates[4]
    if contiguous:
        for i in range(length):
            target[i] = source[i] < 0
        return
    if a._ndim == 1:
        nvarray_signbit_int_span(source, target, length, a._steps[0])
        return
    if _is_reversed_contiguous_unary(a):
        for i in range(length):
            target[i] = source[-i] < 0
        return
    if last == 1 and a._steps[0] in (-1, 1) and a._dims[0] >= 16 and a._dims[1] >= 16:
        nvarray_signbit_transposed(
            source, target, a._dims[0], a._dims[1], a._steps[0], a._steps[1]
        )
        return
    while last and a._dims[last] == 1:
        last -= 1
    width, step = a._dims[last], a._steps[last]
    _collapse_inner_span(a, &last, &width, step)
    rows = length // width
    for i in range(last):
        coordinates[i] = 0
    for i in range(rows):
        nvarray_signbit_int_span(source + offset, target + i * width, width, step)
        if i + 1 < rows:
            offset = _next_strided_row(a, offset, coordinates, last)


cdef object _numeric_predicate(
    object value, int op, nvarray out=None, bint keep_order=False
):
    cdef nvarray a, result
    cdef Py_ssize_t i, length
    cdef double x
    cdef double *source
    cdef unsigned char *target
    cdef bint negative, nan, infinity, contiguous, fortran = False
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(value) is nvarray
        and (NVARRAY_IEEE_BINARY64 or NVARRAY_DARWIN_ARM64)
        and sizeof(double) == sizeof(uint64_t)
    ):
        a = value
        if a._ndim == 1 and a._steps[0] == 1 and a._storage.kind == FLOAT:
            length = a._dims[0]
            result = _new_vector(a._shape, length, BOOL, False)
            if length:
                _float_predicate_bits(
                    <double*
                    >a._storage.data + a._offset,
                    <unsigned char*
                    >result._storage.data,
                    length,
                    1,
                    op,
                )
            return result
    a = value if out is not None else _as_array(value)
    if out is None:
        fortran = keep_order and _prefers_column_major(a)
        if fortran:
            result = _new_column_major_result(a, BOOL)
        else:
            result = _new_array(a._shape, BOOL, False)
    else:
        result = out
    length = _array_size(a)
    if length:
        target = <unsigned char*>result._storage.data + result._offset
        if a._storage.kind != FLOAT:
            if op == 3 and a._storage.kind == INT:
                _integer_signbit(
                    a, target, length, fortran or out is not None or _is_contiguous(a)
                )
            else:
                memset(target, op == 2, length)
        elif (NVARRAY_IEEE_BINARY64 or NVARRAY_DARWIN_ARM64) and sizeof(
            double
        ) == sizeof(uint64_t):
            # The direct-output caller already checked both layouts.
            contiguous = fortran or out is not None or _is_contiguous(a)
            if contiguous or a._ndim == 1:
                _float_predicate_bits(
                    <double*>a._storage.data + a._offset,
                    target,
                    length,
                    1 if contiguous else a._steps[0],
                    op,
                )
            else:
                _strided_float_predicate_bits(a, target, length, op)
        else:
            source = <double*>a._storage.data
            for i in range(length):
                x = source[a._offset + i if fortran else a._linear_offset(i)]
                nan = c_isnan(x)
                infinity = c_isinf(x)
                negative = c_copysign(1.0, x) < 0
                if op == 0:
                    target[i] = nan
                elif op == 1:
                    target[i] = infinity
                elif op == 2:
                    target[i] = not nan and not infinity
                elif op == 3:
                    target[i] = negative
                elif op == 4:
                    target[i] = infinity and negative
                else:
                    target[i] = infinity and not negative
    return (
        result if out is not None else _scalar_result(result, _is_scalar_input(value))
    )


cdef inline object _predicate_output(nvarray source, nvarray destination, int op):
    # The direct-output caller checked shape, contiguity, and overlap.
    if (
        source._storage.kind == FLOAT
        and (NVARRAY_IEEE_BINARY64 or NVARRAY_DARWIN_ARM64)
        and sizeof(double) == sizeof(uint64_t)
    ):
        _float_predicate_bits(
            <double*
            >source._storage.data + source._offset,
            <unsigned char*
            >destination._storage.data + destination._offset,
            _array_size(source),
            1,
            op,
        )
        return destination
    return _numeric_predicate(source, op, destination)


cdef inline bint _keep_elementwise_order(object order) except -1:
    if not isinstance(order, str):
        raise TypeError("order must be a string")
    if order == "C":
        return False
    if order == "K":
        return True
    raise ValueError("order must be 'C' or 'K'")


cdef inline bint _needs_elementwise_order_dispatch(object order, object out):
    return type(order) is not str or (
        order != "C"
        and (
            order != "K"
            or type(out) is not nvarray
            or (
                NVARRAY_PARALLEL_ELEMENTWISE
                and (<nvarray>out)._ndim == 2
                and (<nvarray>out)._dims[0] * (<nvarray>out)._dims[1] >= 32768
            )
        )
    )


cdef inline nvarray _column_major_operand(object value):
    if type(value) is nvarray:
        return <nvarray>value
    if _is_exact_numpy_ndarray(value):
        return asarray(value)
    return None


cdef inline bint _prefers_column_major(nvarray a) noexcept:
    if a._ndim == 2 and a._dims[0] > 1 and a._dims[1] > 1:
        return a._steps[0] == 1 and a._steps[1] == a._dims[0]
    return a._ndim > 1 and not _is_contiguous(a) and _has_fortran_layout(a)


cdef nvarray _try_column_major_unary(
    object function_name,
    object value,
    object out,
    object casting,
    object order,
    int unary_op,
):
    cdef nvarray a, result
    cdef int kind, target_kind, packed_op
    cdef Py_ssize_t size
    cdef char *source
    cdef char *target
    if not (type(order) is str and order == "K") and not _keep_elementwise_order(order):
        return None
    if out is not None and type(out) is not nvarray:
        out = _normalize_out(out)
    if out is not None and (type(out) is not nvarray or type(value) is not nvarray):
        return None
    a = _column_major_operand(value)
    if a is None or not _prefers_column_major(a):
        return None
    kind = a._storage.kind
    if (
        type(casting) is str
        and casting == "same_kind"
        and (
            unary_op == 7
            or unary_op == 1
            or (unary_op == 0 and kind != BOOL)
            or (unary_op == 2 and kind != FLOAT)
            or (4 <= unary_op <= 6 and kind == FLOAT)
        )
    ):
        target_kind = BOOL if unary_op == 7 else kind
        size = _array_size(a)
        if out is None:
            result = _new_column_major_result(a, target_kind)
        else:
            result = out
            if (
                result._storage.kind != target_kind
                or not _matching_fortran_binary_output(a, a, result)
                or _contiguous_storage_overlaps(a, size, result, size)
            ):
                return None
            if result._storage.readonly:
                result._require_writable()
        source = <char*>a._storage.data + a._offset * _itemsize(kind)
        target = <char*>result._storage.data + result._offset * _itemsize(target_kind)
        if NVARRAY_PARALLEL_ELEMENTWISE and a._ndim == 2 and size >= 32768:
            packed_op = -1
            if unary_op == 4:
                packed_op = NVARRAY_PACKED_SQUARE
            elif unary_op == 5:
                packed_op = NVARRAY_PACKED_SQRT
            elif unary_op == 6:
                packed_op = NVARRAY_PACKED_FLOOR
            elif unary_op == 0 and kind == FLOAT:
                packed_op = NVARRAY_PACKED_NEGATIVE
            elif unary_op == 1 and kind == FLOAT:
                packed_op = NVARRAY_PACKED_ABSOLUTE
            elif unary_op == 2 and kind == INT:
                packed_op = NVARRAY_PACKED_INVERT
            if packed_op >= 0 and nvarray_parallel_elementwise(
                source, NULL, target, size, packed_op
            ):
                return result
        if unary_op == 7:
            _logical_packed_not(a, result, size)
        elif unary_op == 4:
            _square_packed(<double*>source, <double*>target, size)
        elif unary_op == 5:
            _contiguous_sqrt_float(<double*>source, <double*>target, size)
        elif unary_op == 6:
            _floor_ceil(<double*>source, <double*>target, size, 6)
        else:
            _packed_unary(a, result, size, 1, unary_op)
        return result
    if out is not None:
        return None
    result = globals()[function_name](a.T, casting=casting)
    return result.T


cdef nvarray _try_column_major_binary(
    object function_name,
    object left,
    object right,
    object out,
    object casting,
    object order,
    int op=-1,
    int logical_op=-1,
):
    cdef nvarray a, b, result
    cdef int kind, target_kind, packed_op
    cdef Py_ssize_t size
    cdef char *left_data
    cdef char *right_data
    cdef char *target
    cdef bint comparison = 8 <= op <= 13
    cdef bint bitwise = op == 6 or op == 7 or op == 15
    if not (type(order) is str and order == "K") and not _keep_elementwise_order(order):
        return None
    if out is not None and type(out) is not nvarray:
        out = _normalize_out(out)
    if out is not None and (
        type(out) is not nvarray
        or type(left) is not nvarray
        or type(right) is not nvarray
    ):
        return None
    a = _column_major_operand(left)
    b = _column_major_operand(right)
    if a is not None and b is not None:
        if a._ndim == b._ndim == 2 and a._dims[0] > 1 and a._dims[1] > 1:
            if not _matching_fortran_binary_output(a, b, a):
                return None
        elif (
            a._shape != b._shape
            or not _prefers_column_major(a)
            or not _has_fortran_layout(b)
        ):
            return None
        if (
            (op >= 0 or logical_op >= 0)
            and type(casting) is str
            and casting == "same_kind"
            and a._storage.kind == b._storage.kind
        ):
            kind = a._storage.kind
            size = _array_size(a)
            if out is not None:
                result = out
                target_kind = BOOL if comparison or logical_op >= 0 else kind
                if (
                    result._storage.kind != target_kind
                    or not _matching_fortran_binary_output(a, b, result)
                    or (
                        (
                            a._storage == result._storage
                            or a._storage.has_buffer
                            or result._storage.has_buffer
                        )
                        and _contiguous_storage_overlaps(a, size, result, size)
                    )
                    or (
                        (
                            b._storage == result._storage
                            or b._storage.has_buffer
                            or result._storage.has_buffer
                        )
                        and _contiguous_storage_overlaps(b, size, result, size)
                    )
                ):
                    return None
                if (
                    comparison
                    and kind == FLOAT
                    and not nvarray_can_reorder_float_elements()
                ):
                    return None
                if result._storage.readonly:
                    result._require_writable()
            else:
                result = None
            if logical_op >= 0 and (
                kind != FLOAT
                or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
            ):
                if result is None:
                    result = _new_column_major_result(a, BOOL)
                    if logical_op == 0:
                        _contiguous_logical_and(a, b, result)
                        return result
                _packed_logical_binary(a, b, result, size, logical_op)
                return result
            if (
                comparison
                or (bitwise and kind != FLOAT)
                or (0 <= op <= 2 and kind == INT)
                or (
                    0 <= op <= 3
                    and kind == FLOAT
                    and (
                        (
                            op < 3
                            and size
                            and (
                                size <= 256
                                or (
                                    NVARRAY_IEEE_BINARY64
                                    and sizeof(double) == sizeof(uint64_t)
                                )
                            )
                        )
                        or (
                            op == 3
                            and size > 1
                            and NVARRAY_IEEE_BINARY64
                            and sizeof(double) == sizeof(uint64_t)
                        )
                    )
                )
            ):
                if result is None:
                    result = _new_column_major_result(a, BOOL if comparison else kind)
                if NVARRAY_PARALLEL_ELEMENTWISE and a._ndim == 2 and size >= 32768:
                    packed_op = -1
                    if kind == FLOAT:
                        if comparison:
                            packed_op = NVARRAY_PACKED_LESS + op - 8
                        elif 0 <= op <= 3:
                            packed_op = NVARRAY_PACKED_ADD + op
                    elif kind == INT:
                        if op == 0:
                            packed_op = NVARRAY_PACKED_INT_ADD
                        elif bitwise:
                            packed_op = (
                                NVARRAY_PACKED_XOR
                                if op == 15
                                else NVARRAY_PACKED_AND + op - 6
                            )
                    if packed_op >= 0 and nvarray_parallel_elementwise(
                        <char*
                        >a._storage.data + a._offset * sizeof(uint64_t),
                        <char*
                        >b._storage.data + b._offset * sizeof(uint64_t),
                        <char*
                        >result._storage.data
                        + result._offset * _itemsize(result._storage.kind),
                        size,
                        packed_op,
                    ):
                        return result
                if comparison:
                    return _contiguous_array_comparison(a, b, op, True, result)
                if bitwise:
                    return _write_packed_bitwise(a, b, result, size, op, True)
                if kind == INT:
                    return _contiguous_integer_arithmetic(a, b, op, True, result)
                if 0 <= op < 3 and (
                    size <= 256
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t))
                ):
                    if out is None:
                        _fill_packed_float_arithmetic(a, b, result, size, op)
                        return result
                    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
                        if _try_packed_float_array_output(a, b, result, size, op):
                            return result
                if (
                    op == 3
                    and NVARRAY_IEEE_BINARY64
                    and sizeof(double) == sizeof(uint64_t)
                ):
                    if size > 1 and (
                        out is None or nvarray_can_reorder_float_elements()
                    ):
                        if _try_packed_float_divide(
                            <double*
                            >a._storage.data + a._offset,
                            <double*
                            >b._storage.data + b._offset,
                            <double*
                            >result._storage.data + result._offset,
                            size,
                        ):
                            return result
        if out is not None:
            return None
        result = globals()[function_name](a.T, b.T, casting=casting)
    elif out is not None:
        return None
    elif a is not None and type(right) in (bool, int, float):
        if not _prefers_column_major(a):
            return None
        result = globals()[function_name](a.T, right, casting=casting)
    elif b is not None and type(left) in (bool, int, float):
        if not _prefers_column_major(b):
            return None
        result = globals()[function_name](left, b.T, casting=casting)
    else:
        return None
    return result.T


cdef inline object _apply_predicate(
    object value,
    object out,
    object casting,
    int op,
    bint keep_order,
):
    cdef nvarray a, direct_output
    cdef Py_ssize_t source_offset, target_offset, size, row, i
    cdef _BroadcastRows it
    cdef unsigned char *target
    cdef double *source
    if out is not None:
        direct_output = _direct_unary_destination(value, out, BOOL, allow_fortran=True)
        if direct_output is not None:
            return _predicate_output(<nvarray>value, direct_output, op)
        direct_output = _direct_unary_span_destination(
            value, out, BOOL, True, &source_offset, &target_offset
        )
        if direct_output is not None:
            a = value
            if a._storage.kind == FLOAT and not (
                (NVARRAY_IEEE_BINARY64 or NVARRAY_DARWIN_ARM64)
                and sizeof(double) == sizeof(uint64_t)
            ):
                return _store_result(
                    _numeric_predicate(value, op, None, keep_order), out, casting
                )
            size = _array_size(a)
            if size:
                target = <unsigned char*>direct_output._storage.data + target_offset
                if a._storage.kind == FLOAT:
                    _float_predicate_bits(
                        <double*>a._storage.data + source_offset, target, size, 1, op
                    )
                elif op == 3 and a._storage.kind == INT:
                    nvarray_signbit_int_span(
                        <int64_t*>a._storage.data + source_offset, target, size, 1
                    )
                else:
                    memset(target, op == 2, size)
            return direct_output
        if (
            type(value) is nvarray
            and (<nvarray>value)._storage.kind == FLOAT
            and (NVARRAY_IEEE_BINARY64 or NVARRAY_DARWIN_ARM64)
            and sizeof(double) == sizeof(uint64_t)
        ):
            direct_output = _direct_strided_unary_destination(value, out, BOOL)
            if direct_output is not None:
                a = value
                size = _array_size(a)
                if size:
                    _broadcast_rows_init(&it, a, direct_output, direct_output, size)
                    _collapse_matching_output_span(&it)
                    for row in range(it.rows):
                        source = <double*>a._storage.data + it.ai
                        target = <unsigned char*>direct_output._storage.data + it.bi
                        if it.step_b == 1:
                            _float_predicate_bits(
                                source, target, it.inner, it.step_a, op
                            )
                        else:
                            nvarray_float_predicate_strided_output(
                                source, target, it.inner, it.step_a, it.step_b, op
                            )
                        _broadcast_rows_next(&it)
                return direct_output
        return _store_result(
            _numeric_predicate(value, op, None, keep_order), out, casting
        )
    return _numeric_predicate(value, op, None, keep_order)


def isnan(value, out=None, *, casting="same_kind", order="C"):
    """Test elementwise for NaN.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    return _apply_predicate(value, out, casting, 0, _keep_elementwise_order(order))


def isinf(value, out=None, *, casting="same_kind", order="C"):
    """Test elements for infinite values.

    Test elementwise for positive or negative infinity.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    return _apply_predicate(value, out, casting, 1, _keep_elementwise_order(order))


def isfinite(value, out=None, *, casting="same_kind", order="C"):
    """Test elementwise for finite values.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    return _apply_predicate(value, out, casting, 2, _keep_elementwise_order(order))


def signbit(value, out=None, *, casting="same_kind", order="C"):
    """Test the sign bit of each element.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Integer and Boolean inputs require a conversion-permitting casting rule.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    return _apply_predicate(value, out, casting, 3, _keep_elementwise_order(order))


def isneginf(value, out=None, *, order="C"):
    """Test elementwise for negative infinity.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _apply_predicate(value, out, "unsafe", 4, _keep_elementwise_order(order))


def isposinf(value, out=None, *, order="C"):
    """Test elementwise for positive infinity.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `order="C"` allocates a row-major result. `order="K"` preserves
    column-major layout for column-major contiguous inputs and allocates
    row-major results otherwise. A supplied `out` sets the result layout.
    """
    return _apply_predicate(value, out, "unsafe", 5, _keep_elementwise_order(order))


cdef void _square_packed(
    const double *source, double *target, Py_ssize_t length
) except *:
    cdef int flags
    cdef Py_ssize_t i, start
    cdef fexcept_t saved
    if (
        NVARRAY_X64_SSE2
        and source != target
        and 128 <= length <= 4096
        and length % 4 == 0
        and nvarray_multiply_contiguous_x64(source, source, target, length)
    ):
        return
    flags = nvarray_square_float_status(source, target, length)
    if flags >= 0:
        if flags:
            _warn_float_errors(flags, 2, False, False)
        return
    _begin_float_errors(&saved)
    start = nvarray_square_neon(source, target, length) if length >= 16 else 0
    for i in range(start, length):
        target[i] = source[i] * source[i]
    _finish_float_errors(&saved, 2, False, False)


cdef object _direct_real_output(object value, object out, int op):
    cdef nvarray a, output
    cdef Py_ssize_t i, length, start, source_offset, target_offset
    cdef double *source
    cdef double *target
    if type(value) is not nvarray:
        return None
    a = value
    if a._storage.kind != FLOAT:
        return None
    output = _direct_unary_span_destination(
        a, out, FLOAT, True, &source_offset, &target_offset
    )
    if output is None:
        if op in (0, 1, 3):
            return _direct_strided_real_math_output(value, out, op)
        return None
    source = <double*>a._storage.data + source_offset
    target = <double*>output._storage.data + target_offset
    length = _array_size(a)
    if op == 0:
        _square_packed(source, target, length)
    elif op == 1:
        start = (
            nvarray_float_sign_unary(source, target, length, 1) if length >= 16 else 0
        )
        for i in range(start, length):
            target[i] = c_fabs(source[i])
    elif op == 3:
        start = (
            nvarray_float_sign_unary(source, target, length, 0) if length >= 16 else 0
        )
        for i in range(start, length):
            target[i] = -source[i]
    elif length and source != target:
        memcpy(target, source, length * sizeof(double))
    return output


cdef inline nvarray _square_new_contiguous(nvarray source):
    cdef Py_ssize_t length
    cdef nvarray result
    if source._ndim == 1:
        length = source._dims[0]
        result = _new_vector(source._shape, length, FLOAT, False)
    else:
        length = _array_size(source)
        result = _new_array(source._shape, FLOAT, False)
    _square_packed(
        <double*>source._storage.data + source._offset, <double*>result._storage.data,
        length,
    )
    return result


def square(value, out=None, *, casting="same_kind", order="C"):
    """Return elementwise squares.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.

    `order="C"` allocates a row-major result. `order="K"` preserves layout for
    a column-major contiguous input. Other inputs use row-major allocation.
    A supplied `out` sets the result layout.
    """
    if (
        out is not None
        and type(order) is str
        and order == "C"
        and type(casting) is str
        and casting == "same_kind"
    ):
        direct_output = _direct_real_output(value, out, 0)
        if direct_output is not None:
            return direct_output
    if _needs_elementwise_order_dispatch(order, out):
        ordered = _try_column_major_unary("square", value, out, casting, order, 4)
        if ordered is not None:
            return ordered
    cdef nvarray a
    if (
        out is None
        and type(value) is nvarray
        and type(casting) is str
        and casting == "same_kind"
    ):
        a = <nvarray>value
        if a._storage.kind == FLOAT and _is_contiguous(a):
            return _square_new_contiguous(a)

    if casting in ("no", "equiv") and _operand_kind(value) == BOOL:
        raise TypeError("Boolean squares require integer promotion")
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=False)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_real_output(value, out, 0)
        if direct_output is not None:
            return direct_output
        return _store_result(square(value), out, casting)

    a = _as_array(value)
    if type(value) is nvarray and a._storage.kind == FLOAT and _is_contiguous(a):
        return _square_new_contiguous(a)
    if a._storage.kind == BOOL:
        a = a.astype(int)
    result = multiply(a, a)
    if _is_scalar_input(value):
        return (<nvarray>result)._get(0)
    return result


def fabs(value, out=None, *, casting="same_kind"):
    """Return elementwise absolute values as floats.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    cdef nvarray a, result
    cdef Py_ssize_t length
    if (
        out is None
        and type(value) is nvarray
        and type(casting) is str
        and casting == "same_kind"
    ):
        a = <nvarray>value
        if a._ndim == 1 and a._storage.kind == FLOAT and a._steps[0] == 1:
            length = a._dims[0]
            result = _new_vector(a._shape, length, FLOAT, False)
            _strided_unary(
                <double*>a._storage.data + a._offset, <double*>result._storage.data,
                length,
                1,
                1,
            )
            return result
    if casting != "same_kind":
        _check_input_casting(casting, value, _ARG_MISSING, floating=True)

    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_real_output(value, out, 1)
        if direct_output is not None:
            return direct_output
        return _store_result(fabs(value), out, casting)

    a = _as_array(value)
    if a._storage.kind != FLOAT:
        a = a.astype(float)
    result = abs(a)
    if _is_scalar_input(value):
        return (<nvarray>result)._get(0)
    return result


def array_equal(left, right, equal_nan=False):
    """Test whether shapes and all elements match.

    Test whether shapes and elements match, optionally considering NaNs equal."""
    cdef nvarray a
    cdef Py_ssize_t length
    if type(left) is nvarray and left is right and type(equal_nan) is bool:
        a = left
        if a._storage.kind != FLOAT:
            return True
        if (
            NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and _is_contiguous(a)
        ):
            length = a._dims[0] if a._ndim == 1 else _array_size(a)
            if not _contains_nan(<double*>a._storage.data + a._offset, length):
                return True
    if shape(left) != shape(right):
        return False
    result = equal(left, right)
    if equal_nan:
        result = logical_or(result, logical_and(isnan(left), isnan(right)))
    return all(result)


def array_equiv(left, right):
    """Test equality after broadcasting inputs.

    Test whether broadcastable arrays have equal elements."""
    try:
        _broadcast_shape(shape(left), shape(right))
    except ValueError:
        return False
    return all(equal(left, right))


cdef inline bint _close_double(
    double x, double y, double rel, double absolute, bint equal_nan
) noexcept:
    if x == y:
        return True
    if c_isnan(x) or c_isnan(y):
        return equal_nan and c_isnan(x) and c_isnan(y)
    if c_isinf(x) or c_isinf(y):
        return False
    return c_fabs(x - y) <= absolute + rel * c_fabs(y)


cdef void _isclose_rows(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t length,
    const _numeric_input *left,
    const _numeric_input *right,
    double rel,
    double absolute,
    bint equal_nan,
) noexcept:
    cdef _BroadcastRows rows
    cdef Py_ssize_t i, row
    cdef double x, y, tolerance = 0
    cdef bint tolerance_ready
    cdef unsigned char *target = <unsigned char*>result._storage.data
    _broadcast_rows_init(&rows, a, b, result, length)
    for row in range(rows.rows):
        if rows.step_b == 0 and rows.inner >= 4:
            y = <double>_numeric_value(right[rows.bi])
            if _numeric_input is not double or c_isfinite(y):
                tolerance_ready = False
                for i in range(rows.inner):
                    x = <double>_numeric_value(left[rows.ai + i * rows.step_a])
                    if x == y:
                        target[i] = 1
                    elif _numeric_input is double and not c_isfinite(x):
                        target[i] = 0
                    else:
                        if not tolerance_ready:
                            tolerance = absolute + rel * c_fabs(y)
                            tolerance_ready = True
                        target[i] = c_fabs(x - y) <= tolerance
            else:
                for i in range(rows.inner):
                    target[i] = _close_double(
                        left[rows.ai + i * rows.step_a], y, rel, absolute, equal_nan
                    )
        else:
            for i in range(rows.inner):
                target[i] = _close_double(
                    <double
                    >_numeric_value(left[rows.ai + i * rows.step_a]),
                    <double
                    >_numeric_value(right[rows.bi + i * rows.step_b]),
                    rel,
                    absolute, <bint>equal_nan,
                )
        target += rows.inner
        if row + 1 < rows.rows:
            _broadcast_rows_next(&rows)


def isclose(left, right, rtol=1e-5, atol=1e-8, equal_nan=False):
    """Compare elements using numeric tolerances.

    For finite values, the comparison uses the absolute difference and the
    tolerance `atol + rtol * abs(right)`. The right operand is the reference.
    `equal_nan=True` treats two NaN values as equal.
    """
    cdef nvarray a = _as_array(left), b = _as_array(right)
    cdef tuple dimensions = _broadcast_shape(a._shape, b._shape)
    cdef nvarray result = _new_array(dimensions, BOOL, False)
    cdef Py_ssize_t i, length = _shape_size(dimensions)
    cdef double x, y, rel = rtol, absolute = atol
    cdef double *ap
    cdef double *bp
    cdef unsigned char *target
    cdef fexcept_t saved
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if (
        a is b
        and a._storage.kind == FLOAT
        and _is_contiguous(a)
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and type(equal_nan) is bool
        and not _contains_nan(<double*>a._storage.data + a._offset, length)
    ):
        memset(result._storage.data, 1, length)
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    _begin_float_errors(&saved)
    if (
        a._storage.kind == b._storage.kind == FLOAT
        and a._shape == b._shape
        and _is_contiguous(a)
        and _is_contiguous(b)
        and type(equal_nan) is bool
    ):
        ap = <double*>a._storage.data + a._offset
        bp = <double*>b._storage.data + b._offset
        target = <unsigned char*>result._storage.data
        if equal_nan is True:
            for i in range(length):
                target[i] = _close_double(ap[i], bp[i], rel, absolute, True)
        else:
            for i in range(length):
                target[i] = _close_double(ap[i], bp[i], rel, absolute, False)
    elif a._storage.kind == b._storage.kind and type(equal_nan) is bool:
        if a._storage.kind == FLOAT:
            _isclose_rows(
                a,
                b,
                result,
                length, <double*>a._storage.data, <double*>b._storage.data,
                rel,
                absolute, <bint>equal_nan,
            )
        elif a._storage.kind == INT:
            _isclose_rows(
                a,
                b,
                result,
                length, <int64_t*>a._storage.data, <int64_t*>b._storage.data,
                rel,
                absolute, <bint>equal_nan,
            )
        else:
            _isclose_rows(
                a,
                b,
                result,
                length,
                <unsigned char*
                >a._storage.data,
                <unsigned char*
                >b._storage.data,
                rel,
                absolute, <bint>equal_nan,
            )
    else:
        for i in range(length):
            x = _read_double(a._storage, _broadcast_offset(a, dimensions, i))
            y = _read_double(b._storage, _broadcast_offset(b, dimensions, i))
            if x == y:
                _write_int(result._storage, i, 1)
            elif c_isnan(x) or c_isnan(y):
                _write_int(result._storage, i, equal_nan and c_isnan(x) and c_isnan(y))
            elif c_isinf(x) or c_isinf(y):
                _write_int(result._storage, i, 0)
            else:
                _write_int(
                    result._storage, i, c_fabs(x - y) <= absolute + rel * c_fabs(y)
                )
    if fesetexceptflag(&saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))


def allclose(left, right, rtol=1e-5, atol=1e-8, equal_nan=False):
    """Test whether all corresponding elements are close.

    Return true when every corresponding element satisfies `isclose` with
    the supplied `rtol`, `atol`, and `equal_nan` arguments.
    """
    cdef nvarray a, b
    cdef Py_ssize_t i, length
    cdef double rel, absolute
    cdef double *ap
    cdef double *bp
    cdef bint result = True
    cdef fexcept_t saved
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if (
        type(left) is nvarray
        and type(right) is nvarray
        and left is not right
        and type(equal_nan) is bool
        and type(rtol) in (float, int, bool)
        and type(atol) in (float, int, bool)
    ):
        a, b = left, right
        if (
            a._storage.kind == b._storage.kind == FLOAT
            and a._shape == b._shape
            and _is_contiguous(a)
            and _is_contiguous(b)
        ):
            rel, absolute = rtol, atol
            length = _array_size(a)
            ap = <double*>a._storage.data + a._offset
            bp = <double*>b._storage.data + b._offset
            _begin_float_errors(&saved)
            for i in range(length):
                if not _close_double(ap[i], bp[i], rel, absolute, equal_nan):
                    result = False
            if fesetexceptflag(&saved, mask) != 0:
                raise RuntimeError("could not restore floating-point exception state")
            return bool(result)
    return all(isclose(left, right, rtol=rtol, atol=atol, equal_nan=equal_nan))


def outer(left, right, out=None):
    """Compute the outer product of flattened inputs.

    `out` reuses a writable destination. Its shape may expand the result.
    Output conversion follows the same_kind casting rule.
    """
    if out is not None:
        return _store_result(outer(left, right), out, "same_kind")

    cdef nvarray a = _as_array(left), b = _as_array(right), result
    cdef Py_ssize_t i, j, rows, columns
    cdef double *a_data
    cdef double *b_data
    cdef double *target
    cdef fexcept_t saved
    if (
        a._ndim == 1
        and b._ndim == 1
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        rows, columns = a._dims[0], b._dims[0]
        result = _new_array((rows, columns), FLOAT, False)
        a_data = <double*>a._storage.data + a._offset
        b_data = <double*>b._storage.data + b._offset
        target = <double*>result._storage.data
        _begin_float_errors(&saved)
        for i in range(rows):
            for j in range(columns):
                target[i * columns + j] = (
                    a_data[i * a._steps[0]] * b_data[j * b._steps[0]]
                )
        _finish_float_errors(&saved, 2, False, False)
        return result
    a = a.ravel()
    b = b.ravel()
    return multiply(a.reshape((a.size, 1)), b.reshape((1, b.size)))


def inner(left, right):
    """Compute inner products along the last axes."""
    cdef nvarray a = _as_array(left), b = _as_array(right), result
    cdef tuple dimensions
    cdef Py_ssize_t n, rows, columns, i, j, k, ao, bo, astep, bstep
    cdef int kind
    cdef bint same_dtype
    cdef volatile double product
    cdef volatile double bool_factor
    cdef double total
    cdef double *left_data
    cdef double *right_data
    cdef uint64_t integer_total
    if _is_scalar_input(left) or _is_scalar_input(right):
        return multiply(left, right)
    n = a._dims[a._ndim - 1]
    if n != b._dims[b._ndim - 1]:
        raise ValueError("inner dimensions must match")
    if a._ndim == b._ndim == 1 and a._storage.kind == b._storage.kind == BOOL:
        return _dot_vectors(a, b)
    if (
        a._ndim == 1
        and b._ndim == 1
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        left_data = <double*>a._storage.data + a._offset
        right_data = <double*>b._storage.data + b._offset
        if n >= 32 and a._steps[0] == 1 and b._steps[0] == 1:
            return _contiguous_float_dot(left_data, right_data, n)
        return _ordered_float_dot(left_data, right_data, n, a._steps[0], b._steps[0])
    dimensions = a._shape[: a._ndim - 1] + b._shape[: b._ndim - 1]
    if len(dimensions) > 4:
        raise ValueError("arrays support at most four dimensions")
    kind = (
        FLOAT
        if a._storage.kind == FLOAT or b._storage.kind == FLOAT
        else BOOL if a._storage.kind == BOOL and b._storage.kind == BOOL else INT
    )
    result = _new_array(dimensions if dimensions else (1,), kind, False)
    if kind == BOOL and _boolean_inner_rows(a, b, result):
        return result
    if _try_tiled_contractions(a, b, result, b._ndim - 1, n, True):
        return result
    rows = _shape_size(a._shape[: a._ndim - 1])
    columns = _shape_size(b._shape[: b._ndim - 1])
    astep, bstep = a._steps[a._ndim - 1], b._steps[b._ndim - 1]
    same_dtype = a._storage.kind == b._storage.kind
    for i in range(rows):
        for j in range(columns):
            total = 0
            integer_total = 0
            if n:
                ao = a._linear_offset(i * n)
                bo = b._linear_offset(j * n)
                if kind == BOOL:
                    (<unsigned char*>result._storage.data)[i * columns + j] = (
                        _boolean_dot(
                            <unsigned char*
                            >a._storage.data + ao,
                            <unsigned char*
                            >b._storage.data + bo,
                            n,
                            astep,
                            bstep,
                        )
                    )
                    continue
                if same_dtype and kind == FLOAT:
                    left_data = <double*>a._storage.data + ao
                    right_data = <double*>b._storage.data + bo
                    for k in range(n):
                        # Round each product before adding it to the running total.
                        product = left_data[k * astep] * right_data[k * bstep]
                        total += product
                elif same_dtype:
                    integer_total = <uint64_t>_ordered_integer_dot(
                        <int64_t*>a._storage.data + ao, <int64_t*>b._storage.data + bo,
                        n,
                        astep,
                        bstep,
                    )
                elif kind == FLOAT and a._storage.kind == BOOL:
                    # Evaluate the product even when the left factor is one.
                    for k in range(n):
                        bool_factor = (<unsigned char*>a._storage.data)[
                            ao + k * astep
                        ] != 0
                        product = (
                            bool_factor * (<double*>b._storage.data)[bo + k * bstep]
                        )
                        total += product
                elif kind == FLOAT:
                    for k in range(n):
                        product = _read_double(
                            a._storage, ao + k * astep
                        ) * _read_double(b._storage, bo + k * bstep)
                        total += product
                else:
                    for k in range(n):
                        integer_total += (
                            <uint64_t
                            >_read_int(a._storage, ao + k * astep) *
                            <uint64_t
                            >_read_int(b._storage, bo + k * bstep)
                        )
            if kind == FLOAT:
                _write_double(result._storage, i * columns + j, total)
            else:
                _write_int(result._storage, i * columns + j, <int64_t>integer_total)
    return _scalar_result(result, not dimensions)


_VECDOT_AXIS_MISSING = object()


cdef object _short_float_vecdot(
    nvarray a,
    nvarray b,
    Py_ssize_t ax1,
    Py_ssize_t ax2,
    bint keepdims,
    object output_axis,
    object out,
    object casting,
):
    cdef Py_ssize_t n = a._dims[ax1], rows, outer_a, outer_b, i, k, ao, bo, position
    cdef Py_ssize_t arow, brow, astep = a._steps[ax1], bstep = b._steps[ax2]
    cdef tuple prefix, dimensions
    cdef nvarray result, output = None
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef double total
    cdef volatile double product
    cdef bint packed_rows
    cdef Py_ssize_t start = 0
    if (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or a._ndim > 2
        or b._ndim > 2
        or n > 4
    ):
        return _ARG_MISSING
    outer_a = a._dims[1 - ax1] if a._ndim == 2 else 1
    outer_b = b._dims[1 - ax2] if b._ndim == 2 else 1
    prefix = (
        ()
        if a._ndim == b._ndim == 1
        else (
            (outer_a,)
            if outer_a == outer_b
            else _broadcast_shape((outer_a,), (outer_b,))
        )
    )
    rows = prefix[0] if prefix else 1
    arow = a._steps[1 - ax1] if a._ndim == 2 and outer_a != 1 else 0
    brow = b._steps[1 - ax2] if b._ndim == 2 and outer_b != 1 else 0
    dimensions = prefix
    if keepdims:
        position = (
            <Py_ssize_t>output_axis
            if type(output_axis) is int
            else operator.index(output_axis)
        )
        if position < 0:
            position += len(prefix) + 1
        if position < 0 or position > len(prefix):
            raise ValueError("output axis out of bounds")
        if not prefix:
            dimensions = (1,)
        elif position == 0:
            dimensions = (1, rows)
        else:
            dimensions = (rows, 1)
    ap = <double*>a._storage.data + a._offset
    bp = <double*>b._storage.data + b._offset
    packed_rows = (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2)
        and n == 3
        and rows >= 8
        and astep == bstep == 1
        and arow == brow == 3
    )
    if packed_rows:
        if not nvarray_vecdot_three_bounded(ap, bp, rows):
            return _ARG_MISSING
    else:
        for i in range(rows):
            for k in range(n):
                if (
                    _float_magnitude_bits(ap[i * arow + k * astep])
                    >
                    <uint64_t
                    >0x54B249AD2594C37D
                    or _float_magnitude_bits(bp[i * brow + k * bstep])
                    >
                    <uint64_t
                    >0x54B249AD2594C37D
                ):
                    return _ARG_MISSING
    if out is not None:
        out = _normalize_out(out)
        if out is not None:
            if _output_fallback(out, dimensions, FLOAT, casting) or not _is_contiguous(
                out
            ):
                return _ARG_MISSING
            output = out
    if output is None and not dimensions:
        total = 0.0
        for k in range(n):
            product = ap[k * astep] * bp[k * bstep]
            total += product
        return total
    if (
        output is not None
        and _strided_output_safe(a, output, rows)
        and _strided_output_safe(b, output, rows)
    ):
        result = output
    else:
        result = _new_array(dimensions if dimensions else (1,), FLOAT, False)
    target = <double*>result._storage.data + result._offset
    if packed_rows:
        start = nvarray_vecdot_three_rows(ap, bp, target, rows)
    for i in range(start, rows):
        total = 0.0
        for k in range(n):
            product = ap[i * arow + k * astep] * bp[i * brow + k * bstep]
            total += product
        target[i] = total
    if output is not None:
        return _copy_output(result, output)
    return result if dimensions else result._get(0)


def vecdot(
    left,
    right,
    axis=_VECDOT_AXIS_MISSING,
    out=None,
    *,
    axes=_VECDOT_AXIS_MISSING,
    keepdims=False,
    casting="same_kind",
):
    """Compute broadcasted vector dot products.

    By default, use the last axis of each input. Use `axis` to select the
    same axis number for both inputs, or `axes` to select them separately.
    For example, `axes=[(-1,), (0,), ()]` uses the last axis of the left
    input and the first axis of the right input. The empty output tuple
    is optional because the dot product usually removes the vector dimension.
    With `keepdims=True`, retain a length-one axis. Its position follows
    `axis`, or defaults to last when `axes` omits the output position.


    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    cdef nvarray a = _as_array(left), b = _as_array(right)
    cdef Py_ssize_t ax1, ax2, size
    cdef const double *ap
    cdef const double *bp
    cdef double total
    cdef object product, result, output_axis = -1
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("vecdot requires arrays of at least one dimension")
    if axes is _VECDOT_AXIS_MISSING:
        left_axis = right_axis = -1 if axis is _VECDOT_AXIS_MISSING else axis
        output_axis = left_axis
    else:
        if axis is not _VECDOT_AXIS_MISSING:
            raise TypeError("cannot specify both 'axis' and 'axes'")
        if not isinstance(axes, list):
            raise TypeError("axes must be a list")
        if len(axes) not in (2, 3):
            raise ValueError("axes must specify two inputs and an optional output")
        if len(axes) == 3:
            output = axes[2]
            if keepdims:
                if isinstance(output, tuple):
                    (output,) = output
                output_axis = output if type(output) is int else operator.index(output)
            elif not isinstance(output, tuple) or len(output) != 0:
                raise ValueError("the vecdot output has no core axes")
        if type(axes) is list:
            left_axis = (<list>axes)[0]
            right_axis = (<list>axes)[1]
        else:
            left_axis, right_axis = axes[:2]
        if isinstance(left_axis, tuple):
            (left_axis,) = left_axis
        if isinstance(right_axis, tuple):
            (right_axis,) = right_axis
    if (
        not keepdims
        and a._ndim == 1
        and b._ndim == 1
        and type(left_axis) is int
        and left_axis in (-1, 0)
        and type(right_axis) is int
        and right_axis in (-1, 0)
    ):
        if a._dims[0] != b._dims[0]:
            raise ValueError("vector dimensions must match")
        if out is None and a._storage.kind == b._storage.kind == BOOL:
            return _dot_vectors(a, b)
        if (
            (NVARRAY_X64_LIBMVEC or NVARRAY_MSVC_X64 or NVARRAY_ARM64_KERNELS)
            and out is None
            and a._dims[0] >= 128
            and a._steps[0] == b._steps[0] == 1
            and a._storage.kind == b._storage.kind == FLOAT
        ):
            size = a._dims[0]
            ap = <double*>a._storage.data + a._offset
            bp = <double*>b._storage.data + b._offset
            if nvarray_vecdot_product_tree(ap, bp, size, &total):
                return total
        elif (
            NVARRAY_MSVC_X64
            and out is None
            and a._dims[0] >= 128
            and a._steps[0] == b._steps[0] == -1
            and a._storage.kind == b._storage.kind == FLOAT
        ):
            size = a._dims[0]
            ap = <double*>a._storage.data + a._offset
            bp = <double*>b._storage.data + b._offset
            if nvarray_vecdot_product_tree_reversed(ap, bp, size, &total):
                return total
        result = _short_float_vecdot(a, b, 0, 0, False, -1, out, casting)
        if result is not _ARG_MISSING:
            return result
        if out is not None:
            return _store_result(
                vecdot(left, right, axis=axis, axes=axes), out, casting
            )
        product = _binary(a, b, 2)
        return _reduce(
            product,
            -1,
            False,
            4 if a._storage.kind == BOOL and b._storage.kind == BOOL else 0,
        )
    ax1 = _axis_index(left_axis, a._ndim)
    ax2 = _axis_index(right_axis, b._ndim)
    if a._dims[ax1] != b._dims[ax2]:
        raise ValueError("vector dimensions must match")
    result = _short_float_vecdot(a, b, ax1, ax2, keepdims, output_axis, out, casting)
    if result is not _ARG_MISSING:
        return result
    if out is not None:
        return _store_result(
            vecdot(left, right, axis=axis, axes=axes, keepdims=keepdims), out, casting
        )
    a = moveaxis(a, ax1, -1)
    b = moveaxis(b, ax2, -1)
    product = multiply(a, b)
    if a._storage.kind == BOOL and b._storage.kind == BOOL:
        result = any(product, axis=-1, keepdims=keepdims)
    else:
        result = sum(product, axis=-1, keepdims=keepdims)
    if keepdims and output_axis != -1:
        return moveaxis(result, -1, output_axis)
    return result

cdef double _contiguous_float_dot(double *left, double *right, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i = 0
    cdef double a = 0, b = 0, c = 0, d = 0
    cdef double e = 0, f = 0, g = 0, h = 0
    cdef double total
    if n >= 256 and nvarray_dot_neon(left, right, n, &total):
        return total
    while i <= n - 8:
        a += left[i] * right[i]
        b += left[i + 1] * right[i + 1]
        c += left[i + 2] * right[i + 2]
        d += left[i + 3] * right[i + 3]
        e += left[i + 4] * right[i + 4]
        f += left[i + 5] * right[i + 5]
        g += left[i + 6] * right[i + 6]
        h += left[i + 7] * right[i + 7]
        i += 8
    total = ((a + b) + (c + d)) + ((e + f) + (g + h))
    while i < n:
        total += left[i] * right[i]
        i += 1
    return total


cdef bint _boolean_dot_tail(
    const unsigned char *left,
    const unsigned char *right,
    Py_ssize_t n,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t i = 0, j
    cdef unsigned int found
    if left_step == 1 and right_step == 1:
        while i <= n - 32:
            found = 0
            for j in range(i, i + 32):
                found |= (left[j] != 0) & (right[j] != 0)
            if found:
                return True
            i += 32
    else:
        while i <= n - 8:
            found = 0
            for j in range(i, i + 8):
                found |= (left[j * left_step] != 0) & (right[j * right_step] != 0)
            if found:
                return True
            i += 8
    for j in range(i, n):
        if (left[j * left_step] != 0) & (right[j * right_step] != 0):
            return True
    return False


cdef inline bint _boolean_dot(
    const unsigned char *left,
    const unsigned char *right,
    Py_ssize_t n,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t k, head = n if n < 8 else 8
    for k in range(head):
        if left[k * left_step] != 0 and right[k * right_step] != 0:
            return True
    if n > head:
        return _boolean_dot_tail(
            left + head * left_step,
            right + head * right_step,
            n - head,
            left_step,
            right_step,
        )
    return False


cdef inline uint64_t _boolean_truth_word(const unsigned char *source) noexcept:
    cdef uint64_t word
    cdef uint64_t low = <uint64_t>0x7F7F7F7F7F7F7F7F
    memcpy(&word, source, sizeof(word))
    # Each high bit marks a nonzero byte, including noncanonical true bytes.
    return (word | ((word & low) + low)) & <uint64_t>0x8080808080808080


cdef bint _boolean_inner_rows(nvarray a, nvarray b, nvarray result) noexcept:
    cdef Py_ssize_t rows, columns, n, step, words, i, j, k
    cdef const unsigned char *left
    cdef const unsigned char *right
    cdef const unsigned char *source
    cdef unsigned char *out
    cdef unsigned char selected[8]
    cdef uint64_t lane_mask = <uint64_t>-1
    cdef uint64_t left_masks[32][4]
    cdef uint64_t right_masks[32][4]
    cdef uint64_t found
    if a._ndim != 2 or b._ndim != 2:
        return False
    rows, columns, n = a._dims[0], b._dims[0], a._dims[1]
    step = a._steps[1]
    if (
        rows < 2
        or columns < 2
        or rows > 32
        or columns > 32
        or n < 32
        or step not in (1, 2)
        or b._steps[1] != step
    ):
        return False
    if step == 2:
        for i in range(8):
            selected[i] = 255 if i % 2 == 0 else 0
        memcpy(&lane_mask, selected, sizeof(lane_mask))
    words = 2 * step
    left = <const unsigned char*>a._storage.data + a._offset
    right = <const unsigned char*>b._storage.data + b._offset
    out = <unsigned char*>result._storage.data
    # Pack the first sixteen logical truth positions once per input row.
    # The remaining contraction is needed only for pairs without a match.
    for i in range(rows):
        source = left + i * a._steps[0]
        for k in range(words):
            left_masks[i][k] = _boolean_truth_word(source + 8 * k) & lane_mask
        for k in range(words, 4):
            left_masks[i][k] = 0
    for j in range(columns):
        source = right + j * b._steps[0]
        for k in range(words):
            right_masks[j][k] = _boolean_truth_word(source + 8 * k) & lane_mask
        for k in range(words, 4):
            right_masks[j][k] = 0
    for i in range(rows):
        for j in range(columns):
            found = (
                (left_masks[i][0] & right_masks[j][0])
                | (left_masks[i][1] & right_masks[j][1])
                | (left_masks[i][2] & right_masks[j][2])
                | (left_masks[i][3] & right_masks[j][3])
            )
            if found:
                out[i * columns + j] = 1
            else:
                out[i * columns + j] = _boolean_dot(
                    left + i * a._steps[0] + 16 * step,
                    right + j * b._steps[0] + 16 * step,
                    n - 16,
                    step,
                    step,
                )
    return True


cdef double _ordered_float_dot(
    const double *left,
    const double *right,
    Py_ssize_t n,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t k
    cdef double total = 0.0
    for k in range(n):
        total += left[k * left_step] * right[k * right_step]
    return total


cdef int64_t _ordered_integer_dot(
    const int64_t *left,
    const int64_t *right,
    Py_ssize_t n,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t k
    cdef uint64_t total = 0
    for k in range(n):
        total += <uint64_t>left[k * left_step] * <uint64_t>right[k * right_step]
    return <int64_t>total


cdef extern from *:
    """
    #if defined(__x86_64__) || defined(_M_X64)
    #include <xmmintrin.h>
    #elif defined(_MSC_VER) && defined(_M_ARM64)
    #include <intrin.h>
    #include <arm64intr.h>
    #endif

    // Check whether traps are masked independently of the selected kernels.
    static bool nvarray_can_group_float_contractions() noexcept {
    #if defined(__x86_64__) || defined(_M_X64)
        return (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK;
    #elif defined(_MSC_VER) && defined(_M_ARM64)
        constexpr uint64_t traps = (UINT64_C(0x1f) << 8) | (UINT64_C(1) << 15);
        return !(static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR)) & traps);
    #elif defined(__aarch64__) && (defined(__GNUC__) || defined(__clang__))
        constexpr uint64_t traps = (UINT64_C(0x1f) << 8) | (UINT64_C(1) << 15);
        uint64_t fpcr;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        return !(fpcr & traps);
    #else
        return false;
    #endif
    }

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    #include <immintrin.h>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2,no-fma"), noinline))
    #endif
    static void nvarray_float_tile_avx2(const double *left, const double *packed,
                                       double *out, Py_ssize_t size, Py_ssize_t step) noexcept {
        __m256d a = _mm256_setzero_pd(), b = a;
        for (Py_ssize_t k = 0; k < size; ++k) {
            const auto value = _mm256_broadcast_sd(left + k * step);
            a = _mm256_add_pd(a, _mm256_mul_pd(value, _mm256_loadu_pd(packed + 8 * k)));
            b = _mm256_add_pd(b, _mm256_mul_pd(value, _mm256_loadu_pd(packed + 8 * k + 4)));
        }
        _mm256_storeu_pd(out, a);
        _mm256_storeu_pd(out + 4, b);
    }
    #endif

    static void nvarray_dot_float_tile(
        const double *left, const double *packed, double *out,
        Py_ssize_t size, Py_ssize_t step
    ) noexcept {
    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
        if (nvarray_avx2_supported()) {
            nvarray_float_tile_avx2(left, packed, out, size, step);
            return;
        }
    #endif
        double sums[8] = {};
        for (Py_ssize_t k = 0; k < size; ++k) {
            const double value = left[k * step];
            for (int lane = 0; lane < 8; ++lane)
                sums[lane] += value * packed[8 * k + lane];
        }
        std::copy_n(sums, 8, out);
    }

    // Batched inner rounds the products before adding them, even on FMA targets.
    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((optimize("fp-contract=off")))
    #endif
    static void nvarray_inner_float_tile(
        const double *left, const double *packed, double *out,
        Py_ssize_t size, Py_ssize_t step
    ) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
        if (nvarray_avx2_supported()) {
            nvarray_float_tile_avx2(left, packed, out, size, step);
            return;
        }
    #endif
        double sums[8] = {};
        for (Py_ssize_t k = 0; k < size; ++k) {
            const double value = left[k * step];
            for (int lane = 0; lane < 8; ++lane) {
    #if defined(_MSC_VER) && !defined(__clang__)
                volatile const double product = value * packed[8 * k + lane];
    #else
                const double product = value * packed[8 * k + lane];
    #endif
                sums[lane] += product;
            }
        }
        std::copy_n(sums, 8, out);
    }

    static void nvarray_integer_dot_tile(
        const uint64_t *left, const uint64_t *const *right, uint64_t *out,
        Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step
    ) noexcept {
        uint64_t sums[8] = {};
        for (Py_ssize_t k = 0; k < size; ++k) {
            const uint64_t value = left[k * left_step];
            for (int lane = 0; lane < 8; ++lane)
                sums[lane] += value * right[lane][k * right_step];
        }
        std::copy_n(sums, 8, out);
    }
    """
    bint nvarray_can_group_float_contractions() noexcept
    void nvarray_dot_float_tile(
        const double *left,
        const double *packed,
        double *out,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    void nvarray_inner_float_tile(
        const double *left,
        const double *packed,
        double *out,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    void nvarray_integer_dot_tile(
        const uint64_t *left,
        const uint64_t *const *right,
        uint64_t *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept


cdef bint _bounded_float_contractions(
    nvarray a,
    Py_ssize_t axis,
    Py_ssize_t rows,
    Py_ssize_t width,
) noexcept:
    cdef const double *data = <double*>a._storage.data
    cdef const double *row
    cdef Py_ssize_t i, k, step = a._steps[axis]
    cdef uint64_t magnitude, outside = 0
    cdef uint64_t low = _float_magnitude_bits(1e-100)
    cdef uint64_t span = _float_magnitude_bits(1e100) - low
    for i in range(rows):
        row = data + _reduction_axis_offset(a, axis, i)
        for k in range(width):
            magnitude = _float_magnitude_bits(row[k * step])
            outside |= (magnitude != 0) & (magnitude - low > span)
    return outside == 0


@cython.cdivision(True)
cdef bint _try_tiled_contractions(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t axis,
    Py_ssize_t n,
    bint inner,
) noexcept:
    cdef Py_ssize_t rows, columns, i, j, k, lane, width, source_offset
    cdef Py_ssize_t last = a._ndim - 1, astep = a._steps[last], bstep = b._steps[axis]
    cdef Py_ssize_t positions[4]
    cdef Py_ssize_t right_offsets[8]
    cdef const uint64_t *right_words[8]
    cdef const uint64_t *left_int = <uint64_t*>a._storage.data
    cdef const uint64_t *right_int = <uint64_t*>b._storage.data
    cdef const double *left_float = <double*>a._storage.data
    cdef const double *right_float = <double*>b._storage.data
    cdef uint64_t integer_tile[8]
    cdef double float_tile[8]
    cdef double packed[8 * 256]
    cdef char *out = <char*>result._storage.data
    cdef bint floating = a._storage.kind == FLOAT
    if (
        n < 16
        or n > 256
        or a._storage.kind != b._storage.kind
        or a._storage.kind == BOOL
    ):
        return False
    rows = _array_size(a) // n
    if rows < 8:
        return False
    columns = _array_size(result) // rows
    if columns < 8:
        return False
    if floating and (
        not NVARRAY_IEEE_BINARY64
        or sizeof(double) != sizeof(uint64_t)
        or not nvarray_can_group_float_contractions()
        or not _bounded_float_contractions(a, last, rows, n)
        or not _bounded_float_contractions(b, axis, columns, n)
    ):
        return False
    for j in range(0, columns, 8):
        width = min(8, columns - j)
        for lane in range(8):
            # Pad partial tiles by repeating an existing, valid right operand.
            right_offsets[lane] = _reduction_axis_offset(
                b, axis, j + (lane if lane < width else 0)
            )
        if floating:
            for k in range(n):
                for lane in range(8):
                    packed[8 * k + lane] = right_float[right_offsets[lane] + k * bstep]
        else:
            for lane in range(8):
                right_words[lane] = right_int + right_offsets[lane]
        source_offset = a._offset
        for k in range(last):
            positions[k] = 0
        for i in range(rows):
            if floating:
                if inner:
                    nvarray_inner_float_tile(
                        left_float + source_offset, packed, float_tile, n, astep
                    )
                else:
                    nvarray_dot_float_tile(
                        left_float + source_offset, packed, float_tile, n, astep
                    )
                memcpy(out + (i * columns + j) * 8, float_tile, width * 8)
            else:
                nvarray_integer_dot_tile(
                    left_int + source_offset, right_words, integer_tile, n, astep, bstep
                )
                memcpy(out + (i * columns + j) * 8, integer_tile, width * 8)
            if i + 1 < rows:
                source_offset = _next_strided_row(a, source_offset, positions, last)
    return True


cdef object _dot_vectors(nvarray a, nvarray b):
    cdef Py_ssize_t k, n = a._dims[0]
    cdef double total = 0
    cdef double *left
    cdef double *right
    cdef int64_t total_int = 0
    cdef uint64_t total_bits = 0
    cdef uint64_t sum1 = 0, sum2 = 0, sum3 = 0
    cdef uint64_t *left_int
    cdef uint64_t *right_int
    if n != b._dims[0]:
        raise ValueError("shapes are not aligned for dot product")
    if a._storage.kind == b._storage.kind == BOOL:
        return _boolean_dot(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            n,
            a._steps[0],
            b._steps[0],
        )
    if a._storage.kind == FLOAT and b._storage.kind == FLOAT:
        if n == 0:
            return total
        left = <double*>a._storage.data + a._offset
        right = <double*>b._storage.data + b._offset
        if n >= 32 and a._steps[0] == 1 and b._steps[0] == 1:
            return _contiguous_float_dot(left, right, n)
        return _ordered_float_dot(left, right, n, a._steps[0], b._steps[0])
    if a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        for k in range(n):
            total += _read_double(
                a._storage, a._offset + k * a._steps[0]
            ) * _read_double(b._storage, b._offset + k * b._steps[0])
        return total
    if a._storage.kind == b._storage.kind == INT:
        left_int = <uint64_t*>a._storage.data + a._offset
        right_int = <uint64_t*>b._storage.data + b._offset
        if a._steps[0] == 1 and b._steps[0] == 1:
            k = 0
            if not NVARRAY_COMMON_KERNELS and n >= 32:
                # Independent accumulators shorten the multiply-add chains.
                while k <= n - 4:
                    total_bits += left_int[k] * right_int[k]
                    sum1 += left_int[k + 1] * right_int[k + 1]
                    sum2 += left_int[k + 2] * right_int[k + 2]
                    sum3 += left_int[k + 3] * right_int[k + 3]
                    k += 4
                total_bits += sum1 + sum2 + sum3
            for k in range(k, n):
                total_bits += left_int[k] * right_int[k]
        else:
            for k in range(n):
                total_bits += left_int[k * a._steps[0]] * right_int[k * b._steps[0]]
        return int(<int64_t>total_bits)
    for k in range(n):
        total_int += _read_int(a._storage, a._offset + k * a._steps[0]) * _read_int(
            b._storage, b._offset + k * b._steps[0]
        )
    return int(total_int)


cdef nvarray _contiguous_float_matmul(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t rows = a._dims[0], columns = b._dims[1]
    cdef nvarray result = _new_array((a._shape[0], b._shape[1]), FLOAT, False)
    cdef double *left = <double*>a._storage.data + a._offset
    cdef double *right = <double*>b._storage.data + b._offset
    cdef double *out = <double*>result._storage.data
    cdef double value, x0, x1, x2, x3, x4, x5, x6, x7
    cdef Py_ssize_t i, j, k
    for i in range(rows):
        j = 0
        while j <= columns - 8:
            x0 = x1 = x2 = x3 = x4 = x5 = x6 = x7 = 0.0
            for k in range(n):
                value = left[i * n + k]
                x0 += value * right[k * columns + j]
                x1 += value * right[k * columns + j + 1]
                x2 += value * right[k * columns + j + 2]
                x3 += value * right[k * columns + j + 3]
                x4 += value * right[k * columns + j + 4]
                x5 += value * right[k * columns + j + 5]
                x6 += value * right[k * columns + j + 6]
                x7 += value * right[k * columns + j + 7]
            out[i * columns + j] = x0
            out[i * columns + j + 1] = x1
            out[i * columns + j + 2] = x2
            out[i * columns + j + 3] = x3
            out[i * columns + j + 4] = x4
            out[i * columns + j + 5] = x5
            out[i * columns + j + 6] = x6
            out[i * columns + j + 7] = x7
            j += 8
        while j <= columns - 4:
            x0 = x1 = x2 = x3 = 0.0
            for k in range(n):
                value = left[i * n + k]
                x0 += value * right[k * columns + j]
                x1 += value * right[k * columns + j + 1]
                x2 += value * right[k * columns + j + 2]
                x3 += value * right[k * columns + j + 3]
            out[i * columns + j] = x0
            out[i * columns + j + 1] = x1
            out[i * columns + j + 2] = x2
            out[i * columns + j + 3] = x3
            j += 4
        while j < columns:
            x0 = 0.0
            for k in range(n):
                x0 += left[i * n + k] * right[k * columns + j]
            out[i * columns + j] = x0
            j += 1
    return result


cdef nvarray _small_float_matvec(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t i, rows = a._dims[0]
    cdef Py_ssize_t row_step = a._steps[0], column_step = a._steps[1]
    cdef double *left = <double*>a._storage.data + a._offset
    cdef double *right = <double*>b._storage.data + b._offset
    cdef nvarray result = _new_array((rows,), FLOAT, False)
    cdef double *out = <double*>result._storage.data
    cdef double x0 = right[0], x1 = right[b._steps[0]], x2, total
    if n == 3:
        x2 = right[2 * b._steps[0]]
        for i in range(rows):
            total = 0.0
            total += left[i * row_step] * x0
            total += left[i * row_step + column_step] * x1
            total += left[i * row_step + 2 * column_step] * x2
            out[i] = total
    else:
        for i in range(rows):
            total = 0.0
            total += left[i * row_step] * x0
            total += left[i * row_step + column_step] * x1
            out[i] = total
    return result


cdef nvarray _small_float_matmul_3(nvarray a, nvarray b):
    cdef Py_ssize_t i, j, rows = a._dims[0]
    cdef Py_ssize_t ar = a._steps[0], ac = a._steps[1]
    cdef Py_ssize_t br = b._steps[0], bc = b._steps[1]
    cdef double *left = <double*>a._storage.data + a._offset
    cdef double *right = <double*>b._storage.data + b._offset
    cdef nvarray result = _new_array((rows, 3), FLOAT, False)
    cdef double *out = <double*>result._storage.data
    cdef double total
    for i in range(rows):
        for j in range(3):
            total = 0.0
            total += left[i * ar] * right[j * bc]
            total += left[i * ar + ac] * right[br + j * bc]
            total += left[i * ar + 2 * ac] * right[2 * br + j * bc]
            out[i * 3 + j] = total
    return result


ctypedef fused _matrix_left_type:
    double
    int64_t
    unsigned char


ctypedef fused _matrix_right_type:
    double
    int64_t
    unsigned char


ctypedef fused _matrix_int_right_type:
    int64_t
    unsigned char


cdef void _matrix_float_rows(
    _matrix_left_type *left,
    _matrix_right_type *right,
    double *out,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t n,
    Py_ssize_t ar,
    Py_ssize_t ac,
    Py_ssize_t br,
    Py_ssize_t bc,
) noexcept:
    cdef Py_ssize_t i, j, k
    cdef double total
    for i in range(rows):
        for j in range(columns):
            total = 0.0
            for k in range(n):
                total += (
                    <double
                    >_numeric_value(left[i * ar + k * ac]) *
                    <double
                    >_numeric_value(right[k * br + j * bc])
                )
            out[i * columns + j] = total


cdef void _matrix_integer_rows(
    _bitwise_type *left,
    _matrix_int_right_type *right,
    int64_t *out,
    unsigned char *bool_out,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t n,
    Py_ssize_t ar,
    Py_ssize_t ac,
    Py_ssize_t br,
    Py_ssize_t bc,
) noexcept:
    cdef Py_ssize_t i, j, k
    cdef int64_t total
    for i in range(rows):
        for j in range(columns):
            if _bitwise_type is not int64_t and _matrix_int_right_type is not int64_t:
                bool_out[i * columns + j] = _boolean_dot(
                    left + i * ar,
                    right + j * bc,
                    n,
                    ac,
                    br,
                )
                continue
            else:
                total = 0
                for k in range(n):
                    total += (
                        <int64_t
                        >_numeric_value(left[i * ar + k * ac]) *
                        <int64_t
                        >_numeric_value(right[k * br + j * bc])
                    )
                out[i * columns + j] = total


cdef Py_ssize_t _matrix_integer_row_tiles(
    uint64_t *left,
    uint64_t *right,
    uint64_t *out,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t n,
    Py_ssize_t ar,
    Py_ssize_t ac,
    Py_ssize_t br,
    Py_ssize_t bc,
) noexcept:
    cdef Py_ssize_t i = 0, j, k
    cdef uint64_t x, y, z, value
    cdef uint64_t *first
    cdef uint64_t *second
    cdef uint64_t *third
    cdef uint64_t *right_row
    while i <= rows - 3:
        first = out + i * columns
        second = first + columns
        third = second + columns
        memset(first, 0, 3 * columns * sizeof(uint64_t))
        for k in range(n):
            x = left[i * ar + k * ac]
            y = left[(i + 1) * ar + k * ac]
            z = left[(i + 2) * ar + k * ac]
            right_row = right + k * br
            if bc == 1:
                for j in range(columns):
                    value = right_row[j]
                    first[j] += x * value
                    second[j] += y * value
                    third[j] += z * value
            else:
                for j in range(columns):
                    value = right_row[-j]
                    first[j] += x * value
                    second[j] += y * value
                    third[j] += z * value
        i += 3
    return i


cdef extern from *:
    """
    #include <memory>
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    constexpr uint64_t nvarray_matrix_lane_bound = 4095;

    static inline int16x8_t nvarray_pack_bounded_matrix_lanes(const int64_t *values,
                                                             uint64x2_t &outside) noexcept {
        const uint64x2_t bound = vdupq_n_u64(nvarray_matrix_lane_bound);
        const int64x2_t a = vld1q_s64(values);
        const int64x2_t b = vld1q_s64(values + 2);
        const int64x2_t c = vld1q_s64(values + 4);
        const int64x2_t d = vld1q_s64(values + 6);
        const uint64x2_t ab = vorrq_u64(vreinterpretq_u64_s64(vabsq_s64(a)),
                                        vreinterpretq_u64_s64(vabsq_s64(b)));
        const uint64x2_t cd = vorrq_u64(vreinterpretq_u64_s64(vabsq_s64(c)),
                                        vreinterpretq_u64_s64(vabsq_s64(d)));
        outside = vorrq_u64(outside, vcgtq_u64(vorrq_u64(ab, cd), bound));
        const int32x4_t low = vcombine_s32(vmovn_s64(a), vmovn_s64(b));
        const int32x4_t high = vcombine_s32(vmovn_s64(c), vmovn_s64(d));
        return vcombine_s16(vmovn_s32(low), vmovn_s32(high));
    }

    static inline void nvarray_store_matrix_four(int64_t *out, int32x4_t totals) noexcept {
        vst1q_s64(out, vmovl_s32(vget_low_s32(totals)));
        vst1q_s64(out + 2, vmovl_s32(vget_high_s32(totals)));
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    #define NVARRAY_MATRIX_AVX2 __declspec(noinline)
    #else
    #define NVARRAY_MATRIX_AVX2 __attribute__((target("avx2")))
    #endif

    #if !defined(_MSC_VER)
    __attribute__((target("avx2")))
    #endif
    static inline __m128i nvarray_matrix_four_low_words(__m256i value) noexcept {
        const auto pairs = _mm256_shuffle_epi32(value, _MM_SHUFFLE(2, 0, 2, 0));
        return _mm_unpacklo_epi64(_mm256_castsi256_si128(pairs), _mm256_extracti128_si256(pairs, 1));
    }

    NVARRAY_MATRIX_AVX2
    static bool nvarray_matrix_three_avx2(
            const uint64_t *left, const uint64_t *right, uint64_t *output,
            Py_ssize_t columns, Py_ssize_t size,
            Py_ssize_t ar, Py_ssize_t ac, Py_ssize_t br, Py_ssize_t bc) noexcept {
        constexpr int64_t bound = 4095;
        constexpr int max_contract = 128;
        int16_t lhs[3][max_contract];
        for (int row = 0; row < 3; ++row)
            for (Py_ssize_t k = 0; k < size; ++k) {
                const auto value = left[row * ar + k * ac];
                if (value + bound > 2 * bound) return false;
                lhs[row][k] = static_cast<int16_t>(value);
            }
        std::unique_ptr<int16_t[]> packed(new (std::nothrow) int16_t[size * columns]);
        if (!packed) return false;
        const auto bias = _mm256_set1_epi64x(bound);
        const auto sign = _mm256_set1_epi64x(INT64_MIN);
        const auto limit = _mm256_set1_epi64x(INT64_MIN + 2 * bound);
        if (bc == -1) right -= columns - 1;
        for (Py_ssize_t k = 0; k < size; ++k) {
            auto outside = _mm256_setzero_si256();
            for (Py_ssize_t j = 0; j < columns; j += 8) {
                const auto x = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(right + k * br + j));
                const auto y = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(right + k * br + j + 4));
                const auto a = _mm256_cmpgt_epi64(_mm256_xor_si256(_mm256_add_epi64(x, bias), sign), limit);
                const auto b = _mm256_cmpgt_epi64(_mm256_xor_si256(_mm256_add_epi64(y, bias), sign), limit);
                outside = _mm256_or_si256(outside, _mm256_or_si256(a, b));
                const auto values = _mm_packs_epi32(
                    nvarray_matrix_four_low_words(x), nvarray_matrix_four_low_words(y));
                _mm_storeu_si128(reinterpret_cast<__m128i *>(packed.get() + k * columns + j), values);
            }
            if (!_mm256_testz_si256(outside, outside)) return false;
        }

        // Each lane holds one column sum. Two contraction terms fit in one madd.
        const auto reversal = _mm256_setr_epi32(7, 6, 5, 4, 3, 2, 1, 0);
        for (Py_ssize_t j = 0; j < columns; j += 8) {
            __m256i total[3] = {_mm256_setzero_si256(), _mm256_setzero_si256(), _mm256_setzero_si256()};
            for (Py_ssize_t k = 0; k < size; k += 2) {
                const auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(packed.get() + k * columns + j));
                const auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(packed.get() + (k + 1) * columns + j));
                const auto pairs = _mm256_set_m128i(_mm_unpackhi_epi16(a, b), _mm_unpacklo_epi16(a, b));
                for (int row = 0; row < 3; ++row) {
                    int32_t two;
                    memcpy(&two, lhs[row] + k, sizeof(two));
                    total[row] = _mm256_add_epi32(total[row], _mm256_madd_epi16(pairs, _mm256_set1_epi32(two)));
                }
            }
            for (int row = 0; row < 3; ++row) {
                auto values = total[row];
                if (bc == -1) values = _mm256_permutevar8x32_epi32(values, reversal);
                auto *destination = output + row * columns + (bc == 1 ? j : columns - j - 8);
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(destination),
                    _mm256_cvtepi32_epi64(_mm256_castsi256_si128(values)));
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(destination + 4),
                    _mm256_cvtepi32_epi64(_mm256_extracti128_si256(values, 1)));
            }
        }
        return true;
    }
    #undef NVARRAY_MATRIX_AVX2
    #endif

    static bool nvarray_matrix_integer_three_bounded(
            const uint64_t *left, const uint64_t *right, uint64_t *output,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t size,
            Py_ssize_t ar, Py_ssize_t ac, Py_ssize_t br, Py_ssize_t bc) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        constexpr int64_t bound = nvarray_matrix_lane_bound;
        constexpr int max_contract = 128;
        if (rows != 3 || columns < 16 || columns > 128 || columns % 8 ||
            size < 16 || size > max_contract || (bc != 1 && bc != -1)) return false;
        if (right[0] + nvarray_matrix_lane_bound > 2 * nvarray_matrix_lane_bound ||
            right[(size - 1) * br + (columns - 1) * bc] + nvarray_matrix_lane_bound >
                2 * nvarray_matrix_lane_bound) return false;
        int16_t lhs[3][max_contract];
        for (int i = 0; i < 3; ++i) {
            for (Py_ssize_t k = 0; k < size; ++k) {
                int64_t value;
                memcpy(&value, left + i * ar + k * ac, sizeof(value));
                if (value < -bound || value > bound) return false;
                lhs[i][k] = static_cast<int16_t>(value);
            }
        }
        std::unique_ptr<int16_t[]> packed(new (std::nothrow) int16_t[size * columns]);
        if (!packed) return false;
        auto data = reinterpret_cast<const int64_t *>(right);
        if (bc == -1) data -= columns - 1;
        uint64x2_t outside = vdupq_n_u64(0);
        for (Py_ssize_t k = 0; k < size; ++k) {
            for (Py_ssize_t j = 0; j < columns; j += 8) {
                const int16x8_t values = nvarray_pack_bounded_matrix_lanes(data + k * br + j, outside);
                vst1q_s16(packed.get() + k * columns + j, values);
            }
            if (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) return false;
        }

        auto out = reinterpret_cast<int64_t *>(output);
        const int32x4_t zero = vdupq_n_s32(0);
        // At most 128 products of operands bounded by 4095 fit into int32.
        for (Py_ssize_t j = 0; j < columns; j += 8) {
            int32x4_t a0 = zero, a1 = zero, b0 = zero, b1 = zero, c0 = zero, c1 = zero;
            for (Py_ssize_t k = 0; k < size; ++k) {
                const int16x8_t values = vld1q_s16(packed.get() + k * columns + j);
                const int16x4_t lo = vget_low_s16(values), hi = vget_high_s16(values);
                a0 = vmlal_n_s16(a0, lo, lhs[0][k]);
                a1 = vmlal_n_s16(a1, hi, lhs[0][k]);
                b0 = vmlal_n_s16(b0, lo, lhs[1][k]);
                b1 = vmlal_n_s16(b1, hi, lhs[1][k]);
                c0 = vmlal_n_s16(c0, lo, lhs[2][k]);
                c1 = vmlal_n_s16(c1, hi, lhs[2][k]);
            }
            nvarray_store_matrix_four(out + j, a0);
            nvarray_store_matrix_four(out + j + 4, a1);
            nvarray_store_matrix_four(out + columns + j, b0);
            nvarray_store_matrix_four(out + columns + j + 4, b1);
            nvarray_store_matrix_four(out + 2 * columns + j, c0);
            nvarray_store_matrix_four(out + 2 * columns + j + 4, c1);
        }
        if (bc == -1)
            for (int i = 0; i < 3; ++i) std::reverse(out + i * columns, out + (i + 1) * columns);
        return true;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (rows != 3 || columns < 16 || columns > 128 || columns % 8 ||
            size < 16 || size > 128 || size % 2 || (bc != 1 && bc != -1) ||
            !nvarray_avx2_supported()) return false;
        if (right[0] + UINT64_C(4095) > UINT64_C(8190) ||
            right[(size - 1) * br + (columns - 1) * bc] + UINT64_C(4095) > UINT64_C(8190))
            return false;
        return nvarray_matrix_three_avx2(left, right, output, columns, size, ar, ac, br, bc);
    #else
        return false;
    #endif
    }
    """
    bint nvarray_matrix_integer_three_bounded(
        const uint64_t *left,
        const uint64_t *right,
        uint64_t *out,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t size,
        Py_ssize_t ar,
        Py_ssize_t ac,
        Py_ssize_t br,
        Py_ssize_t bc,
    ) noexcept


cdef void _matrix_integer_columns(
    uint64_t *left,
    uint64_t *right,
    uint64_t *out,
    Py_ssize_t rows,
    Py_ssize_t columns,
    Py_ssize_t n,
    Py_ssize_t ar,
    Py_ssize_t ac,
    Py_ssize_t br,
    Py_ssize_t bc,
) noexcept:
    cdef Py_ssize_t i, j, k, start = 0
    cdef uint64_t x
    cdef uint64_t *target_row
    cdef uint64_t *right_row
    if (
        rows == 3
        and columns >= 16
        and n >= 16
        and nvarray_matrix_integer_three_bounded(
            left, right, out, rows, columns, n, ar, ac, br, bc
        )
    ):
        return
    if (NVARRAY_MSVC_X64 or NVARRAY_MSVC_ARM64) and rows >= 3:
        start = _matrix_integer_row_tiles(
            left, right, out, rows, columns, n, ar, ac, br, bc
        )
    # Read both layouts in increasing physical column order. Reverse the
    # remaining output rows once after all of the multiply-accumulate work.
    if bc == -1:
        right -= columns - 1
    for i in range(start, rows):
        target_row = out + i * columns
        memset(target_row, 0, columns * sizeof(uint64_t))
        for k in range(n):
            x = left[i * ar + k * ac]
            right_row = right + k * br
            for j in range(columns):
                target_row[j] += x * right_row[j]
    if bc == -1:
        for i in range(start, rows):
            target_row = out + i * columns
            for j in range(columns // 2):
                x = target_row[j]
                target_row[j] = target_row[columns - 1 - j]
                target_row[columns - 1 - j] = x


cdef nvarray _matrix_rows(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t rows = a._dims[0], columns = b._dims[1]
    cdef Py_ssize_t ar = a._steps[0], ac = a._steps[1]
    cdef Py_ssize_t br = b._steps[0], bc = b._steps[1]
    cdef int ak = a._storage.kind, bk = b._storage.kind
    cdef int kind = (
        FLOAT if ak == FLOAT or bk == FLOAT else BOOL if ak == bk == BOOL else INT
    )
    cdef nvarray result = _new_array((rows, columns), kind, False)
    cdef double *out = <double*>result._storage.data
    cdef int64_t *int_out = <int64_t*>result._storage.data
    cdef unsigned char *bool_out = <unsigned char*>result._storage.data
    if kind == FLOAT:
        if ak == FLOAT:
            if bk == FLOAT:
                _matrix_float_rows(
                    <double*
                    >a._storage.data + a._offset,
                    <double*
                    >b._storage.data + b._offset,
                    out,
                    rows,
                    columns,
                    n,
                    ar,
                    ac,
                    br,
                    bc,
                )
            elif bk == INT:
                _matrix_float_rows(
                    <double*
                    >a._storage.data + a._offset,
                    <int64_t*
                    >b._storage.data + b._offset,
                    out,
                    rows,
                    columns,
                    n,
                    ar,
                    ac,
                    br,
                    bc,
                )
            else:
                _matrix_float_rows(
                    <double*
                    >a._storage.data + a._offset,
                    <unsigned char*
                    >b._storage.data + b._offset,
                    out,
                    rows,
                    columns,
                    n,
                    ar,
                    ac,
                    br,
                    bc,
                )
        elif ak == INT:
            _matrix_float_rows(
                <int64_t*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                out,
                rows,
                columns,
                n,
                ar,
                ac,
                br,
                bc,
            )
        else:
            _matrix_float_rows(
                <unsigned char*
                >a._storage.data + a._offset,
                <double*
                >b._storage.data + b._offset,
                out,
                rows,
                columns,
                n,
                ar,
                ac,
                br,
                bc,
            )
    elif ak == INT and bk == INT:
        if rows and columns >= 8 and n >= 8 and (bc == 1 or bc == -1):
            _matrix_integer_columns(
                <uint64_t*
                >a._storage.data + a._offset,
                <uint64_t*
                >b._storage.data + b._offset,
                <uint64_t*
                >result._storage.data,
                rows,
                columns,
                n,
                ar,
                ac,
                br,
                bc,
            )
        else:
            _matrix_integer_rows(
                <int64_t*
                >a._storage.data + a._offset,
                <int64_t*
                >b._storage.data + b._offset,
                int_out,
                bool_out,
                rows,
                columns,
                n,
                ar,
                ac,
                br,
                bc,
            )
    elif ak == INT:
        _matrix_integer_rows(
            <int64_t*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            int_out,
            bool_out,
            rows,
            columns,
            n,
            ar,
            ac,
            br,
            bc,
        )
    elif bk == INT:
        _matrix_integer_rows(
            <unsigned char*
            >a._storage.data + a._offset,
            <int64_t*
            >b._storage.data + b._offset,
            int_out,
            bool_out,
            rows,
            columns,
            n,
            ar,
            ac,
            br,
            bc,
        )
    else:
        _matrix_integer_rows(
            <unsigned char*
            >a._storage.data + a._offset,
            <unsigned char*
            >b._storage.data + b._offset,
            int_out,
            bool_out,
            rows,
            columns,
            n,
            ar,
            ac,
            br,
            bc,
        )
    return result


cdef object _direct_float_matrix_output(object left, object right, object out):
    cdef nvarray a, b, output
    cdef Py_ssize_t size, i, n, rows, row_step, column_step
    cdef double *ap
    cdef double *row
    cdef double *bp
    cdef double *target
    cdef double total, x0, x1, x2
    if type(left) is not nvarray or type(right) is not nvarray:
        return None
    if type(out) is not nvarray:
        out = _normalize_out(out)
        if type(out) is not nvarray:
            return None
    a, b, output = left, right, out
    if (
        a._ndim != 2
        or b._ndim != 2
        or a._storage.kind != FLOAT
        or b._storage.kind != FLOAT
        or output._storage.kind != FLOAT
        or a._dims[1] != b._dims[0]
        or output._ndim != 2
        or output._dims[0] != a._dims[0]
        or output._dims[1] != b._dims[1]
        or not _is_contiguous(output)
    ):
        return None
    size = output._dims[0] * output._dims[1]
    output._require_writable()
    if _strided_storage_overlaps_output(
        a, output, size
    ) or _strided_storage_overlaps_output(b, output, size):
        return None
    n, rows = a._dims[1], a._dims[0]
    row_step, column_step = a._steps[0], a._steps[1]
    ap = <double*>a._storage.data + a._offset
    bp = <double*>b._storage.data + b._offset
    target = <double*>output._storage.data + output._offset
    if b._dims[1] == 1 and n == 3:
        x0, x1, x2 = bp[0], bp[b._steps[0]], bp[2 * b._steps[0]]
        for i in range(rows):
            row = ap + i * row_step
            total = 0.0
            total += row[0] * x0
            total += row[column_step] * x1
            total += row[2 * column_step] * x2
            target[i] = total
    else:
        _matrix_float_rows(
            ap,
            bp,
            target,
            rows,
            b._dims[1],
            n,
            row_step,
            column_step,
            b._steps[0],
            b._steps[1],
        )
    return output


def dot(left, right, out=None):
    """Compute a dot product over array axes.

    Return the dot product, multiplying scalars or contracting array axes.

    The result cannot exceed four dimensions. Vector accumulation order may
    differ for long contiguous float inputs.


    `out` reuses a writable destination. Its shape must match the result.
    The destination must have the exact result dtype.
    """
    if out is not None:
        direct_output = _direct_float_matrix_output(left, right, out)
        if direct_output is not None:
            return direct_output
    if out is not None:
        return _store_result(dot(left, right), out, "no", False)

    cdef nvarray a, b
    cdef Py_ssize_t ad, bd
    cdef Py_ssize_t i, j, k, n, coordinate, linear, ao, bo, size, astep, bstep
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t asteps[4]
    cdef Py_ssize_t bsteps[4]
    cdef Py_ssize_t axes = 0
    cdef int kind
    cdef bint same_dtype
    cdef double total
    cdef int64_t total_int
    cdef nvarray result
    if isinstance(left, nvarray) and isinstance(right, nvarray):
        a = left
        b = right
        if a._ndim == 1 and b._ndim == 1:
            return _dot_vectors(a, b)
    if _is_scalar_input(left) or _is_scalar_input(right):
        return _binary(left, right, 2)
    a = _as_array(left)
    b = _as_array(right)
    ad, bd = len(a._shape), len(b._shape)
    n = a._dims[ad - 1]
    if n != b._dims[bd - 2 if bd > 1 else 0]:
        raise ValueError("shapes are not aligned for dot product")
    if (ad - 1) + builtins.max(bd - 2, 0) + (bd > 1) > 4:
        raise ValueError("dot result exceeds four dimensions")
    if (
        ad == 2
        and bd == 2
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
        and _is_contiguous(a)
        and _is_contiguous(b)
    ):
        return _contiguous_float_matmul(a, b, n)
    if (
        ad == 2
        and bd == 2
        and n == 3
        and b._dims[1] == 3
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        return _small_float_matmul_3(a, b)
    if ad == 2 and bd == 2:
        return _matrix_rows(a, b, n)
    if (
        ad == 2
        and bd == 1
        and n in (2, 3)
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        return _small_float_matvec(a, b, n)
    for i in range(ad - 1):
        dims[axes] = a._shape[i]
        asteps[axes] = a._strides[i]
        bsteps[axes] = 0
        axes += 1
    for i in range(bd - 2):
        dims[axes] = b._shape[i]
        asteps[axes] = 0
        bsteps[axes] = b._strides[i]
        axes += 1
    if bd > 1:
        dims[axes] = b._dims[bd - 1]
        asteps[axes] = 0
        bsteps[axes] = b._steps[bd - 1]
        axes += 1
    if a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        kind = FLOAT
    elif a._storage.kind == BOOL and b._storage.kind == BOOL:
        kind = BOOL
    else:
        kind = INT
    if not axes:
        return _dot_vectors(a, b)
    result = _new_array(_layout_tuple(dims, axes), kind)
    if bd > 1 and _try_tiled_contractions(a, b, result, bd - 2, n, False):
        return result
    size = _array_size(result)
    astep, bstep = a._steps[ad - 1], b._steps[bd - 2 if bd > 1 else 0]
    same_dtype = a._storage.kind == b._storage.kind
    for i in range(size):
        linear = i
        ao, bo = a._offset, b._offset
        for j in range(axes - 1, -1, -1):
            coordinate = linear % dims[j]
            linear //= dims[j]
            ao += coordinate * asteps[j]
            bo += coordinate * bsteps[j]
        if n and same_dtype and kind == FLOAT:
            (<double*>result._storage.data)[i] = _ordered_float_dot(
                <double*>a._storage.data + ao, <double*>b._storage.data + bo,
                n,
                astep,
                bstep,
            )
        elif n and same_dtype and kind == INT:
            (<int64_t*>result._storage.data)[i] = _ordered_integer_dot(
                <int64_t*>a._storage.data + ao, <int64_t*>b._storage.data + bo,
                n,
                astep,
                bstep,
            )
        elif kind == FLOAT:
            total = 0
            for k in range(n):
                total += _read_double(a._storage, ao + k * astep) * _read_double(
                    b._storage, bo + k * bstep
                )
            _write_double(result._storage, i, total)
        elif kind == BOOL:
            (<unsigned char*>result._storage.data)[i] = _boolean_dot(
                <unsigned char*
                >a._storage.data + ao,
                <unsigned char*
                >b._storage.data + bo,
                n,
                astep,
                bstep,
            )
        else:
            total_int = 0
            for k in range(n):
                total_int += _read_int(a._storage, ao + k * astep) * _read_int(
                    b._storage, bo + k * bstep
                )
            _write_int(result._storage, i, total_int)
    return result


def squared_distance(left, right):
    """Compute squared Euclidean distance.

    Return the squared Euclidean distance between equal-length vectors."""
    cdef nvarray a, b, difference
    cdef Py_ssize_t i, n
    cdef double av[3]
    cdef double bv[3]
    cdef double delta[3]
    cdef double total = 0.0
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("squared distance requires one-dimensional vectors")
    a = _as_array(left)
    b = _as_array(right)
    if a._ndim != 1 or b._ndim != 1:
        raise ValueError("squared distance requires one-dimensional vectors")
    n = a._dims[0]
    if n != b._dims[0]:
        raise ValueError("squared distance requires vectors of equal length")
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and 2 <= n <= 3
        and a._storage.kind == FLOAT
        and b._storage.kind == FLOAT
    ):
        for i in range(n):
            av[i] = (<double*>a._storage.data)[a._offset + i * a._steps[0]]
            bv[i] = (<double*>b._storage.data)[b._offset + i * b._steps[0]]
            if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
                break
        else:
            for i in range(n):
                delta[i] = bv[i] - av[i]
            for i in range(n):
                total += delta[i] * delta[i]
            return total
    difference = _binary(b, a, 1)
    return _dot_vectors(difference, difference)


def squared_length(value):
    """Compute the squared length of a vector.

    Return the squared length of a one-dimensional vector.

    For Boolean vectors this counts the true elements.
    """
    cdef nvarray a
    cdef Py_ssize_t size, step
    cdef unsigned char *source
    if _is_scalar_input(value):
        raise ValueError("squared length requires a one-dimensional vector")
    a = _as_array(value)
    if a._ndim != 1:
        raise ValueError("squared length requires a one-dimensional vector")
    if a._storage.kind == BOOL:
        size, step = a._dims[0], a._steps[0]
        if not size:
            return 0
        source = <unsigned char*>a._storage.data + a._offset
        if step == 1:
            return _contiguous_sum_integer(source, size)
        if step == -1:
            return _contiguous_sum_integer(source - (size - 1), size)
        return _count_nonzero_vector(source, size, step)
    return _dot_vectors(a, a)


def distance(left, right):
    """Compute Euclidean distance.

    Return the Euclidean distance between equal-length vectors."""
    cdef nvarray a, b
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("distance requires one-dimensional vectors")
    a = _as_array(left)
    b = _as_array(right)
    if a._ndim != 1 or b._ndim != 1:
        raise ValueError("distance requires one-dimensional vectors")
    if a._dims[0] != b._dims[0]:
        raise ValueError("distance requires vectors of equal length")
    if a._storage.kind != FLOAT:
        a = a.astype(float)
    if b._storage.kind != FLOAT:
        b = b.astype(float)
    return c_sqrt(squared_distance(a, b))


@cython.cdivision(True)
def normalize(value):
    """Scale a vector to unit Euclidean length.

    Return a float vector divided by its Euclidean length.

    Zero vectors produce NaNs and an invalid-value warning. The direct length
    calculation can overflow or underflow for extreme finite inputs.
    """
    cdef nvarray a, result
    cdef double values[3]
    cdef double length
    cdef double *out
    cdef Py_ssize_t i
    if _is_scalar_input(value):
        raise ValueError("normalize requires a one-dimensional vector")
    a = _as_array(value)
    if a._ndim != 1:
        raise ValueError("normalize requires a one-dimensional vector")
    if (
        _small_float_norm(a, values, &length)
        and _small_float_safe(length)
        and _float_magnitude_bits(length) >= _float_magnitude_bits(1e-150)
    ):
        result = _new_array(a._shape, FLOAT, False)
        out = <double*>result._storage.data
        for i in range(a._dims[0]):
            out[i] = values[i] / length
        return result
    return _binary(a, linalg.norm(a), 3)


cdef bint _coplanar_float(
    const double *points, Py_ssize_t count, Py_ssize_t row_step, Py_ssize_t col_step
) noexcept:
    cdef const double *second = points + row_step
    cdef const double *third = second + row_step
    cdef const double *point
    cdef double x = points[0], y = points[col_step], z = points[2 * col_step]
    cdef double u[3]
    cdef double v[3]
    cdef double normal[3]
    cdef volatile double dx, dy, dz
    cdef Py_ssize_t i
    u[0], u[1], u[2] = second[0] - x, second[col_step] - y, second[2 * col_step] - z
    v[0], v[1], v[2] = third[0] - x, third[col_step] - y, third[2 * col_step] - z
    nvarray_cross_float(u, v, normal, 1)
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


def matmul(left, right, out=None, *, casting="same_kind"):
    """Multiply vectors or matrices.

    Multiply vectors or matrices, as with `@`; batches are unsupported.

    `out` reuses a writable destination. `casting` controls result-to-output
    conversion; supported rules are no, equiv, safe, same_kind, and unsafe.
    Outputs may expand the broadcast shape.
    """
    if casting != "same_kind":
        _validate_casting(casting)
    if out is not None:
        direct_output = _direct_float_matrix_output(left, right, out)
        if direct_output is not None:
            return direct_output
    if out is not None:
        return _store_result(matmul(left, right), out, casting)

    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("matrix multiplication requires at least one dimension")
    return _as_array(left) @ _as_array(right)

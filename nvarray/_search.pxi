ctypedef fused _nonzero_type:
    double
    int64_t
    unsigned char


def argwhere(value):
    """Return coordinates of nonzero elements.

    Return coordinates of nonzero elements as an integer array."""
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t size = _array_size(a)
    if not size:
        return _new_array((0, a._ndim), INT, False)
    if a._storage.kind == FLOAT:
        return _nonzero_coordinates(<double*>a._storage.data, a, size)
    if a._storage.kind == INT:
        return _nonzero_coordinates(<int64_t*>a._storage.data, a, size)
    return _nonzero_coordinates(<unsigned char*>a._storage.data, a, size)


@cython.cdivision(True)
cdef nvarray _nonzero_coordinates(_nonzero_type *data, nvarray a, Py_ssize_t size):
    cdef Py_ssize_t last = a._ndim - 1, width = a._dims[last], step = a._steps[last]
    cdef Py_ssize_t offset = a._offset, row, column, axis, count = 0, written = 0
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t rows = size // width
    cdef int64_t *target
    cdef _nonzero_type *span
    cdef nvarray result
    if not last:
        span = data + offset
        if _nonzero_type is double and step == 1:
            for column in range(size):
                count += span[column] != 0
        else:
            count = _count_nonzero_vector(span, size, step)
        result = _new_array((count, 1), INT, False)
        _write_nonzero_indices(span, size, step, <int64_t*>result._storage.data, count)
        return result
    for axis in range(last):
        coordinates[axis] = 0
    for row in range(rows):
        count += _count_nonzero_vector(data + offset, width, step)
        if row + 1 < rows:
            offset = _next_strided_row(a, offset, coordinates, last)
    result = _new_array((count, a._ndim), INT, False)
    if not count:
        return result
    target = <int64_t*>result._storage.data
    offset = a._offset
    for axis in range(last):
        coordinates[axis] = 0
    for row in range(rows):
        span = data + offset
        for column in range(width):
            if span[column * step] != 0:
                for axis in range(last):
                    target[written + axis] = coordinates[axis]
                target[written + last] = column
                written += a._ndim
        if row + 1 < rows:
            offset = nvarray_next_axis_slice(
                a._dims,
                a._steps,
                coordinates,
                a._ndim,
                last,
                offset,
            )
    return result


cdef Py_ssize_t _count_nonzero_vector(
    _nonzero_type *data, Py_ssize_t n, Py_ssize_t step
) noexcept:
    cdef Py_ssize_t i, count = 0
    if _nonzero_type is not double and _nonzero_type is not int64_t:
        return nvarray_count_nonzero_bool_strided(data, n, step)
    else:
        if step == 1:
            if _nonzero_type is double and n >= 32:
                count = nvarray_count_nonzero_float(data, n)
                if count >= 0:
                    return count
                count = 0
            if _nonzero_type is int64_t and n >= 64:
                return nvarray_count_nonzero_int64(data, n)
            for i in range(n):
                count += data[i] != 0
        else:
            for i in range(n):
                count += data[i * step] != 0
        return count


cdef void _count_nonzero_rows(
    _nonzero_type *source, int64_t *target, Py_ssize_t rows, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t row
    for row in range(rows):
        target[row] = _count_nonzero_vector(source + row * width, width, 1)


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Step>
    static inline uint8x16_t nvarray_load_bool_lanes(const unsigned char *src) noexcept {
        return Step == 1 ? vld1q_u8(src) : vld2q_u8(src).val[0];
    }
    #elif NVARRAY_X64_SSE2
    template<int Step>
    static inline __m128i nvarray_load_bool_lanes(const unsigned char *src) noexcept {
        const auto left = _mm_loadu_si128(reinterpret_cast<const __m128i *>(src));
        if (Step == 1) return left;
        const auto right = _mm_loadu_si128(reinterpret_cast<const __m128i *>(src + 16));
        const auto even = _mm_set1_epi16(0x00ff);
        return _mm_packus_epi16(_mm_and_si128(left, even), _mm_and_si128(right, even));
    }
    #endif

    template<int Step>
    static Py_ssize_t nvarray_count_bool_lanes(
        const unsigned char *data, Py_ssize_t size
    ) noexcept {
        Py_ssize_t i = 0, count = 0;
        // Leave storage for the unused byte after a step-two load.
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        const auto zero = vdupq_n_u8(0);
        for (; i <= size - 1024 - (Step - 1); i += 1024) {
            uint8x16_t lanes[4] = {zero, zero, zero, zero};
            for (Py_ssize_t j = 0; j < 1024; j += 64)
                for (int k = 0; k < 4; ++k) {
                    const auto values = nvarray_load_bool_lanes<Step>(data + (i + j + 16*k)*Step);
                    lanes[k] = vsubq_u8(lanes[k], vcgtq_u8(values, zero));
                }
            count += vaddlvq_u8(vaddq_u8(vaddq_u8(lanes[0], lanes[1]), vaddq_u8(lanes[2], lanes[3])));
        }
        for (; i <= size - 16 - (Step - 1); i += 16) {
            const auto values = nvarray_load_bool_lanes<Step>(data + i*Step);
            count += vaddlvq_u8(vandq_u8(vcgtq_u8(values, zero), vdupq_n_u8(1)));
        }
    #elif NVARRAY_X64_SSE2
        const auto zero = _mm_setzero_si128();
        auto totals = zero;
        for (; i <= size - 1024 - (Step - 1); i += 1024) {
            __m128i lanes[4] = {zero, zero, zero, zero};
            for (Py_ssize_t j = 0; j < 1024; j += 64)
                for (int k = 0; k < 4; ++k) {
                    const auto values = nvarray_load_bool_lanes<Step>(data + (i + j + 16*k)*Step);
                    lanes[k] = _mm_sub_epi8(lanes[k], _mm_cmpeq_epi8(values, zero));
                }
            totals = _mm_add_epi64(totals, _mm_sad_epu8(
                _mm_add_epi8(_mm_add_epi8(lanes[0], lanes[1]), _mm_add_epi8(lanes[2], lanes[3])), zero));
        }
        for (; i <= size - 16 - (Step - 1); i += 16) {
            const auto values = nvarray_load_bool_lanes<Step>(data + i*Step);
            const auto empty = _mm_sub_epi8(zero, _mm_cmpeq_epi8(values, zero));
            totals = _mm_add_epi64(totals, _mm_sad_epu8(empty, zero));
        }
        count = i - _mm_cvtsi128_si64(totals) - _mm_cvtsi128_si64(_mm_srli_si128(totals, 8));
    #else
        constexpr Py_ssize_t block = 256;
        for (; i <= size - block - (Step - 1); i += block) {
            unsigned char lanes[16] = {};
            for (Py_ssize_t j = 0; j < block; j += 16)
                for (int k = 0; k < 16; ++k)
                    lanes[k] += data[(i + j + k) * Step] != 0;
            for (unsigned char lane : lanes)
                count += lane;
        }
    #endif
        for (; i < size; ++i)
            count += data[i * Step] != 0;
        return count;
    }

    static Py_ssize_t nvarray_count_nonzero_bool(
        const unsigned char *data, Py_ssize_t size
    ) noexcept {
        return nvarray_count_bool_lanes<1>(data, size);
    }

    #if NVARRAY_MSVC_ARM64
    // The inlined small-mask counting dispatch stalled on MSVC ARM64.
    __declspec(noinline)
    #endif
    static Py_ssize_t nvarray_count_nonzero_bool_strided(
        const unsigned char *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        if (size <= 0) return 0;
        if (size >= 16) {
            if (step == 1) return nvarray_count_bool_lanes<1>(data, size);
            if (step == -1) return nvarray_count_bool_lanes<1>(data - (size - 1), size);
            if (step == 2) return nvarray_count_bool_lanes<2>(data, size);
            if (step == -2) return nvarray_count_bool_lanes<2>(data - (size - 1)*2, size);
        }
        Py_ssize_t count = 0;
        for (Py_ssize_t i = 0; i < size; ++i) count += data[i * step] != 0;
        return count;
    }

    static Py_ssize_t nvarray_count_nonzero_int64(const int64_t *data, Py_ssize_t size) noexcept {
        constexpr Py_ssize_t block = 16;
        Py_ssize_t by_lane[block] = {};
        Py_ssize_t i = 0, count = 0;
        for (; i <= size - block; i += block) {
            for (Py_ssize_t lane = 0; lane < block; ++lane)
                by_lane[lane] += data[i + lane] != 0;
        }
        for (const auto lane_count : by_lane) count += lane_count;
        for (; i < size; ++i) count += data[i] != 0;
        return count;
    }

    template<class Source, int Step>
    static void nvarray_count_adjacent_truth_loop(
        const Source *source, int64_t *__restrict target,
        Py_ssize_t batches, Py_ssize_t rows, Py_ssize_t columns
    ) noexcept {
        constexpr Py_ssize_t tile = 64;
        for (Py_ssize_t batch = 0; batch < batches; ++batch) {
            for (Py_ssize_t start = 0; start < columns; start += tile) {
                const Py_ssize_t width = std::min(tile, columns - start);
                uint32_t counts[tile] = {};
                for (Py_ssize_t row = 0; row < rows; ++row) {
                    const Source *values = source + (row * columns + start) * Step;
                    for (Py_ssize_t col = 0; col < width; ++col)
                        counts[col] += values[col * Step] != 0;
                }
                std::copy_n(counts, width, target + start);
            }
            source += rows * columns * Step;
            target += columns;
        }
    }

    template<class Source>
    static void nvarray_count_adjacent_truth(
        const Source *source, int64_t *target,
        Py_ssize_t batches, Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t step
    ) noexcept {
        if (step == 2)
            nvarray_count_adjacent_truth_loop<Source, 2>(source, target, batches, rows, columns);
        else
            nvarray_count_adjacent_truth_loop<Source, 1>(source, target, batches, rows, columns);
    }

    template<int Step>
    static Py_ssize_t nvarray_zero_prefix(const double *source, Py_ssize_t size) noexcept {
        Py_ssize_t i = 0;
        for (; i <= size - 32; i += 32) {
            if (nvarray_or_binary64_block<Step, 32>(source + i * Step)
                & UINT64_C(0x7fffffffffffffff)) break;
        }
        return i;
    }

    static Py_ssize_t nvarray_float_zero_prefix(
        const double *source, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        if (step == 1) return nvarray_zero_prefix<1>(source, size);
        if (step == 2) return nvarray_zero_prefix<2>(source, size);
        return 0;
    }

    static void nvarray_write_dense_nonzero_offsets(
            const double *data, Py_ssize_t size, int64_t *target,
            Py_ssize_t count) noexcept {
        constexpr Py_ssize_t block = 32;
        constexpr uint32_t exponent = 0x7ff00000;
        Py_ssize_t i = 0, position = 0;
        for (; i <= size - block && position <= count - block; i += block) {
            uint32_t combined_or = 0, combined_and = UINT32_MAX;
            for (Py_ssize_t lane = 0; lane < block; ++lane) {
                uint64_t bits;
                memcpy(&bits, data + i + lane, sizeof(bits));
                const auto high = static_cast<uint32_t>(bits >> 32);
                combined_or |= high;
                combined_and &= high;
            }
            // A shared exponent bit and a missing exponent bit together
            // prove that every value in the block is finite and normal.
            if ((combined_or & exponent) != exponent && (combined_and & exponent)) {
                for (Py_ssize_t lane = 0; lane < block; ++lane)
                    target[position + lane] = i + lane;
                position += block;
            } else {
                for (Py_ssize_t lane = 0; lane < block; ++lane) {
                    target[position] = i + lane;
                    position += data[i + lane] != 0.0;
                }
            }
        }
        for (; i < size && position < count; ++i) {
            target[position] = i;
            position += data[i] != 0.0;
        }
    }
    """
    Py_ssize_t nvarray_count_nonzero_bool(
        const unsigned char *data, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_count_nonzero_bool_strided(
        const unsigned char *data,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    Py_ssize_t nvarray_count_nonzero_int64(
        const int64_t *data, Py_ssize_t size
    ) noexcept
    void nvarray_count_adjacent_truth[Source](
        const Source *source,
        int64_t *target,
        Py_ssize_t batches,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t step,
    ) noexcept
    Py_ssize_t nvarray_float_zero_prefix(
        const double *source, Py_ssize_t size, Py_ssize_t step
    ) noexcept
    void nvarray_write_dense_nonzero_offsets(
        const double *data, Py_ssize_t size, int64_t *target, Py_ssize_t count
    ) noexcept


cdef void _write_nonzero_indices(
    _nonzero_type *data,
    Py_ssize_t n,
    Py_ssize_t step,
    int64_t *target,
    Py_ssize_t count,
) noexcept:
    cdef Py_ssize_t i, position = 0
    if _nonzero_type is double:
        if NVARRAY_IEEE_BINARY64 and step == 1 and n >= 128 and count >= n - n // 8:
            nvarray_write_dense_nonzero_offsets(data, n, target, count)
            return
    for i in range(n):
        if position == count:
            break
        target[position] = i
        position += data[i * step] != 0


cdef tuple _nonzero_small_vector(_nonzero_type *data, Py_ssize_t n, Py_ssize_t step):
    cdef int64_t indices[32]
    cdef Py_ssize_t i, count = 0
    cdef nvarray result
    for i in range(n):
        indices[count] = i
        count += data[i * step] != 0
    result = _new_vector((count,), count, INT, False)
    if count:
        memcpy(result._storage.data, indices, count * sizeof(int64_t))
    return (result,)


cdef tuple _nonzero_small_matrix(
    _nonzero_type *data,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
):
    cdef int64_t row_snapshot[32]
    cdef int64_t column_snapshot[32]
    cdef Py_ssize_t row, col, count = 0
    cdef nvarray row_indices, col_indices
    for row in range(rows):
        for col in range(cols):
            row_snapshot[count] = row
            column_snapshot[count] = col
            count += data[row * row_step + col * col_step] != 0
    row_indices = _new_vector((count,), count, INT, False)
    col_indices = _new_vector((count,), count, INT, False)
    if count:
        memcpy(row_indices._storage.data, row_snapshot, count * sizeof(int64_t))
        memcpy(col_indices._storage.data, column_snapshot, count * sizeof(int64_t))
    return row_indices, col_indices


cdef tuple _small_where_nonzero(nvarray a):
    cdef Py_ssize_t n = a._dims[0]
    cdef Py_ssize_t m
    cdef int kind = a._storage.kind
    if a._ndim == 1:
        if kind == FLOAT:
            return _nonzero_small_vector(
                <double*>a._storage.data + a._offset, n, a._steps[0]
            )
        if kind == INT:
            return _nonzero_small_vector(
                <int64_t*>a._storage.data + a._offset, n, a._steps[0]
            )
        return _nonzero_small_vector(
            <unsigned char*>a._storage.data + a._offset, n, a._steps[0]
        )
    if a._ndim == 2:
        m = a._dims[1]
        if m < 32 and n * m < 32:
            if kind == FLOAT:
                return _nonzero_small_matrix(
                    <double*>a._storage.data + a._offset,
                    n,
                    m,
                    a._steps[0],
                    a._steps[1],
                )
            if kind == INT:
                return _nonzero_small_matrix(
                    <int64_t*>a._storage.data + a._offset,
                    n,
                    m,
                    a._steps[0],
                    a._steps[1],
                )
            return _nonzero_small_matrix(
                <unsigned char*>a._storage.data + a._offset,
                n,
                m,
                a._steps[0],
                a._steps[1],
            )
    return None


cdef tuple _nonzero_matrix(
    _nonzero_type *data,
    Py_ssize_t rows,
    Py_ssize_t cols,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
):
    cdef Py_ssize_t i, j, count = 0, position = 0
    cdef nvarray row_indices, col_indices
    cdef int64_t *row_target
    cdef int64_t *col_target
    for i in range(rows):
        for j in range(cols):
            count += data[i * row_step + j * col_step] != 0
    row_indices = _new_array((count,), INT, False)
    col_indices = _new_array((count,), INT, False)
    row_target = <int64_t*>row_indices._storage.data
    col_target = <int64_t*>col_indices._storage.data
    for i in range(rows):
        for j in range(cols):
            if data[i * row_step + j * col_step] != 0:
                row_target[position] = i
                col_target[position] = j
                position += 1
    return row_indices, col_indices


def nonzero(value):
    """Return indices of nonzero elements for each axis.

    Return a tuple of integer coordinate arrays for nonzero elements."""
    cdef nvarray a, result, indices
    cdef Py_ssize_t count, n, step, axis
    cdef tuple shape, strides
    cdef list columns
    cdef int64_t *target
    cdef double *floats = NULL
    cdef int64_t *integers = NULL
    cdef unsigned char *bools = NULL
    cdef int kind
    if _is_scalar_input(value):
        raise ValueError("nonzero requires an array of at least one dimension")
    a = _as_array(value)
    if a._ndim == 2:
        if a._storage.kind == FLOAT:
            return _nonzero_matrix(
                <double*>a._storage.data + a._offset,
                a._dims[0],
                a._dims[1],
                a._steps[0],
                a._steps[1],
            )
        if a._storage.kind == INT:
            return _nonzero_matrix(
                <int64_t*>a._storage.data + a._offset,
                a._dims[0],
                a._dims[1],
                a._steps[0],
                a._steps[1],
            )
        return _nonzero_matrix(
            <unsigned char*>a._storage.data + a._offset,
            a._dims[0],
            a._dims[1],
            a._steps[0],
            a._steps[1],
        )
    if a._ndim == 1:
        n = a._dims[0]
        step = a._steps[0]
        kind = a._storage.kind
        if kind == FLOAT:
            floats = <double*>a._storage.data + a._offset
            count = _count_nonzero_vector(floats, n, step)
        elif kind == INT:
            integers = <int64_t*>a._storage.data + a._offset
            count = _count_nonzero_vector(integers, n, step)
        else:
            bools = <unsigned char*>a._storage.data + a._offset
            count = _count_nonzero_vector(bools, n, step)
        result = _new_array((count,), INT, False)
        target = <int64_t*>result._storage.data
        if kind == FLOAT:
            _write_nonzero_indices(floats, n, step, target, count)
        elif kind == INT:
            _write_nonzero_indices(integers, n, step, target, count)
        else:
            _write_nonzero_indices(bools, n, step, target, count)
        return (result,)
    indices = argwhere(a)
    shape = (indices._dims[0],)
    strides = (indices._steps[0],)
    columns = [None] * a._ndim
    for axis in range(a._ndim):
        columns[axis] = _view(indices, shape, strides, indices._offset + axis)
    return tuple(columns)


def flatnonzero(value):
    """Return flattened indices of nonzero elements."""
    return nonzero(_as_array(value).ravel())[0]


cdef inline bint _any_nonzero_vector(
    _nonzero_type *data,
    Py_ssize_t n,
    Py_ssize_t step,
) noexcept:
    cdef Py_ssize_t i, start = 0
    if _nonzero_type is double and NVARRAY_IEEE_BINARY64 and n >= 32:
        start = nvarray_float_zero_prefix(data, n, step)
    for i in range(start, n):
        if data[i * step] != 0:
            return True
    return False


@cython.cdivision(True)
cdef Py_ssize_t _reduce_truth_typed(
    _nonzero_type *data,
    nvarray a,
    Py_ssize_t n,
    Py_ssize_t ax,
    Py_ssize_t slices,
    void *target,
    bint any_value,
) noexcept:
    cdef Py_ssize_t sample, step, offset = a._offset, total = 0, width, rows, columns
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t dimension = a._ndim - 1
    cdef Py_ssize_t dense_axis, dense_width, dense_step
    if ax < 0:
        if n:
            if a._ndim == 1:
                width, step = n, a._steps[0]
            elif _is_contiguous(a):
                width, step = n, 1
            else:
                while a._dims[dimension] == 1 and dimension:
                    dimension -= 1
                width, step = a._dims[dimension], a._steps[dimension]
                _collapse_inner_span(a, &dimension, &width, step)
            rows = n // width
            for sample in range(dimension):
                coordinates[sample] = 0
            for sample in range(rows):
                if any_value:
                    if _any_nonzero_vector(data + offset, width, step):
                        total = 1
                        break
                else:
                    total += _count_nonzero_vector(data + offset, width, step)
                if sample + 1 < rows:
                    offset = _next_strided_row(a, offset, coordinates, dimension)
        if target != NULL:
            if any_value:
                (<unsigned char*>target)[0] = total
            else:
                (<int64_t*>target)[0] = total
        return total
    step = a._steps[ax]
    if target == NULL:
        if not n:
            return 0
        if any_value:
            return _any_nonzero_vector(data + offset, n, step)
        return _count_nonzero_vector(data + offset, n, step)
    if not n:
        memset(
            target,
            0,
            slices * (sizeof(unsigned char) if any_value else sizeof(int64_t)),
        )
        return 0
    if (
        not any_value
        and 8 <= n <= 0xFFFFFFFF
        and ax < dimension
        and (step >= 8 or step <= -8)
    ):
        dense_axis, dense_width, dense_step = (
            dimension,
            a._dims[dimension],
            a._steps[dimension],
        )
        if dense_step == 1 or dense_step == 2:
            _collapse_inner_span(a, &dense_axis, &dense_width, dense_step)
            if dense_axis == 0 and step > 0:
                columns = step // dense_step
                nvarray_count_adjacent_truth(
                    data + offset, <int64_t*>target,
                    slices // columns,
                    n,
                    columns,
                    dense_step,
                )
                return 0
            if (
                ax == 0
                and dense_axis == 1
                and step == -dense_width * dense_step
                and (
                    _nonzero_type is not double or nvarray_can_reorder_float_elements()
                )
            ):
                nvarray_count_adjacent_truth(
                    data + offset + (n - 1) * step, <int64_t*>target,
                    1,
                    n,
                    dense_width,
                    dense_step,
                )
                return 0
    for sample in range(a._ndim):
        coordinates[sample] = 0
    for sample in range(slices):
        if any_value:
            (<unsigned char*>target)[sample] = _any_nonzero_vector(
                data + offset, n, step
            )
        else:
            (<int64_t*>target)[sample] = _count_nonzero_vector(data + offset, n, step)
        if sample + 1 < slices:
            offset = nvarray_next_axis_slice(
                a._dims, a._steps, coordinates, a._ndim, ax, offset
            )
    return 0


cdef Py_ssize_t _reduce_truth(
    nvarray a,
    Py_ssize_t n,
    Py_ssize_t ax,
    Py_ssize_t slices,
    nvarray result,
    bint any_value,
) noexcept:
    cdef void *target = NULL if result is None else result._storage.data
    if not slices:
        return 0
    if a._storage.kind == FLOAT:
        return _reduce_truth_typed(
            <double*>a._storage.data, a, n, ax, slices, target, any_value
        )
    if a._storage.kind == INT:
        return _reduce_truth_typed(
            <int64_t*>a._storage.data, a, n, ax, slices, target, any_value
        )
    return _reduce_truth_typed(
        <unsigned char*>a._storage.data, a, n, ax, slices, target, any_value
    )


def count_nonzero(value, axis=None, keepdims=False):
    """Count nonzero elements.

    Count nonzero elements over one axis or the entire array."""
    cdef nvarray a, result
    cdef Py_ssize_t n, step, rows, ax
    cdef int64_t *target
    cdef tuple shape
    if type(value) is nvarray and type(axis) is int and axis in (-1, 1):
        a = value
        if a._ndim == 2 and _is_contiguous(a):
            rows, n = a._dims[0], a._dims[1]
            if keepdims:
                shape = (rows, 1)
            else:
                shape = (rows,)
            result = _new_array(shape, INT, not n)
            if rows and n:
                target = <int64_t*>result._storage.data
                if a._storage.kind == FLOAT:
                    _count_nonzero_rows(
                        <double*>a._storage.data + a._offset, target, rows, n
                    )
                elif a._storage.kind == INT:
                    _count_nonzero_rows(
                        <int64_t*>a._storage.data + a._offset, target, rows, n
                    )
                else:
                    _count_nonzero_rows(
                        <unsigned char*>a._storage.data + a._offset, target, rows, n
                    )
            return result
    if axis is None and not keepdims and type(value) is nvarray:
        a = value
        if a._ndim == 1:
            n, step = a._dims[0], a._steps[0]
            if a._storage.kind == FLOAT:
                return _count_nonzero_vector(
                    <double*>a._storage.data + a._offset, n, step
                )
            if a._storage.kind == INT:
                return _count_nonzero_vector(
                    <int64_t*>a._storage.data + a._offset, n, step
                )
            return _count_nonzero_vector(
                <unsigned char*>a._storage.data + a._offset, n, step
            )
    if type(value) is nvarray:
        a = value
        if a._storage.kind == BOOL:
            return sum(a, axis=axis, keepdims=keepdims)
        if axis is None:
            n = _array_size(a)
            if not keepdims:
                return _reduce_truth(a, n, -1, 1, None, False)
            result = _new_array((1,) * a._ndim, INT, False)
            _reduce_truth(a, n, -1, 1, result, False)
            return result
        if type(axis) is int and -a._ndim <= axis < a._ndim:
            ax = axis
            if ax < 0:
                ax += a._ndim
            n = a._dims[ax]
            if keepdims:
                shape = a._shape[:ax] + (1,) + a._shape[ax + 1 :]
            else:
                shape = a._shape[:ax] + a._shape[ax + 1 :]
            if not shape:
                return _reduce_truth(a, n, ax, 1, None, False)
            result = _new_array(shape, INT, False)
            _reduce_truth(a, n, ax, _array_size(result), result, False)
            return result
    return sum(not_equal(value, 0), axis=axis, keepdims=keepdims)


@cython.cdivision(True)
@cython.cdivision(True)
cdef tuple _unravel_three_small(
    nvarray idx, tuple dimensions, Py_ssize_t total, bint fortran
):
    cdef nvarray first = _new_array(idx._shape, INT, False)
    cdef nvarray second = _new_array(idx._shape, INT, False)
    cdef nvarray third = _new_array(idx._shape, INT, False)
    cdef int64_t *outer = <int64_t*>first._storage.data
    cdef int64_t *middle = <int64_t*>second._storage.data
    cdef int64_t *inner = <int64_t*>third._storage.data
    cdef const int64_t *source = <const int64_t*>idx._storage.data
    cdef Py_ssize_t axis = idx._ndim - 1
    cdef Py_ssize_t width = idx._dims[axis], step = idx._steps[axis]
    cdef Py_ssize_t offset = idx._offset, row, column, rows, j
    cdef Py_ssize_t coordinates[4]
    cdef int64_t *swap
    cdef uint32_t d1 = dimensions[1]
    cdef uint32_t d2 = dimensions[0] if fortran else dimensions[2]
    cdef uint64_t raw
    cdef uint32_t v, q, top
    if fortran:
        swap = outer
        outer = inner
        inner = swap
    _collapse_inner_span(idx, &axis, &width, step)
    rows = _array_size(idx) // width
    for j in range(axis):
        coordinates[j] = 0
    for row in range(rows):
        for column in range(width):
            raw = <uint64_t>source[offset + column * step]
            if raw >= <uint64_t>total:
                raise ValueError("index out of bounds")
            v = <uint32_t>raw
            q = v // d2
            top = q // d1
            outer[column] = top
            middle[column] = q - top * d1
            inner[column] = v - q * d2
        outer += width
        middle += width
        inner += width
        if row + 1 < rows:
            offset = _next_strided_row(idx, offset, coordinates, axis)
    return first, second, third


def unravel_index(indices, shape, order="C"):
    """Convert flat indices to coordinates.

    Convert flat indices into coordinates in C or Fortran order."""
    if type(shape) is not tuple:
        try:
            shape = (operator.index(shape),)
        except TypeError:
            pass
    cdef tuple dimensions = _shape_tuple(shape)
    cdef nvarray idx, output
    cdef list outputs = []
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t total, length, i, j, current, dim, dim0, dim1, dim2
    cdef Py_ssize_t ndims = len(dimensions)
    cdef Py_ssize_t native_dims[4]
    cdef int64_t *destinations[4]
    cdef int64_t *source
    cdef int64_t index
    if type(indices) is int and -9223372036854775808 <= indices <= 9223372036854775807:
        index = indices
        total = _shape_size(dimensions)
        if order not in ("C", "F"):
            raise ValueError("order must be 'C' or 'F'")
        if index < 0 or index >= total:
            raise ValueError("index out of bounds")
        if ndims == 3:
            dim0, dim1, dim2 = dimensions
            if order == "C":
                return (index // (dim1 * dim2), (index // dim2) % dim1, index % dim2)
            return (index % dim0, (index // dim0) % dim1, index // (dim0 * dim1))
        current = <Py_ssize_t>index
        for j in (range(ndims - 1, -1, -1) if order == "C" else range(ndims)):
            dim = dimensions[j]
            coordinates[j] = current % dim
            current //= dim
        return _layout_tuple(coordinates, ndims)
    idx = _index_array(indices)
    total = _shape_size(dimensions)
    if order not in ("C", "F"):
        raise ValueError("order must be 'C' or 'F'")
    if idx._storage.kind not in (INT, BOOL):
        raise TypeError("indices must be integers")
    length = _array_size(idx)
    if (
        ndims == 3
        and 0 < total <= 0xFFFFFFFF
        and length
        and idx._storage.kind == INT
        and type(indices) is nvarray
        and type(order) is str
    ):
        return _unravel_three_small(idx, dimensions, total, order == "F")
    for j in range(len(dimensions)):
        outputs.append(_new_array(idx._shape, INT, False))
    if not _is_contiguous(idx) or (
        idx._storage.kind == BOOL and type(idx) is not nvarray
    ):
        idx = _copy_array(idx)
    if idx._storage.kind == BOOL:
        idx = idx.astype(int)
    source = <int64_t*>idx._storage.data + idx._offset
    for j in range(ndims):
        output = outputs[j]
        destinations[j] = <int64_t*>output._storage.data
        native_dims[j] = dimensions[j]
    if ndims == 1:
        for i in range(length):
            index = source[i]
            if index < 0 or index >= total:
                raise ValueError("index out of bounds")
            destinations[0][i] = index
    elif ndims == 2 and order == "C" and native_dims[1] == 1:
        for i in range(length):
            index = source[i]
            if index < 0 or index >= total:
                raise ValueError("index out of bounds")
            destinations[0][i] = index
            destinations[1][i] = 0
    elif ndims == 2 and order == "F" and native_dims[0] == 1:
        for i in range(length):
            index = source[i]
            if index < 0 or index >= total:
                raise ValueError("index out of bounds")
            destinations[0][i] = 0
            destinations[1][i] = index
    elif order == "C":
        for i in range(length):
            index = source[i]
            if index < 0 or index >= total:
                raise ValueError("index out of bounds")
            current = <Py_ssize_t>index
            for j in range(ndims - 1, -1, -1):
                dim = native_dims[j]
                if j == 0:
                    destinations[j][i] = current
                elif dim == 1:
                    destinations[j][i] = 0
                else:
                    destinations[j][i] = current % dim
                    current //= dim
    else:
        for i in range(length):
            index = source[i]
            if index < 0 or index >= total:
                raise ValueError("index out of bounds")
            current = <Py_ssize_t>index
            for j in range(ndims):
                dim = native_dims[j]
                if j == ndims - 1:
                    destinations[j][i] = current
                elif dim == 1:
                    destinations[j][i] = 0
                else:
                    destinations[j][i] = current % dim
                    current //= dim
    if _is_scalar_input(indices):
        return tuple((<nvarray>output)._get(0) for output in outputs)
    return tuple(outputs)


@cython.cdivision(True)
cdef inline int64_t _ravel_coordinate(
    int64_t coordinate, Py_ssize_t dim, int mode
) except? -1:
    if <uint64_t>coordinate >= <uint64_t>dim:
        if mode == 1:
            if coordinate < 0:
                coordinate += dim
                if coordinate < 0:
                    coordinate %= dim
                    if coordinate < 0:
                        coordinate += dim
            else:
                coordinate -= dim
                if coordinate >= dim:
                    coordinate %= dim
        elif mode == 2:
            coordinate = 0 if coordinate < 0 else dim - 1
        else:
            raise ValueError("invalid entry in coordinates array")
    return coordinate


@cython.cdivision(True)
cdef void _accumulate_ravel_coordinates(
    nvarray a,
    nvarray result,
    const _index_span_type *data,
    Py_ssize_t length,
    Py_ssize_t dim,
    Py_ssize_t stride,
    int mode,
) except *:
    cdef _BroadcastRows rows
    cdef Py_ssize_t row, i
    cdef int64_t coordinate, contribution
    cdef int64_t *target = <int64_t*>result._storage.data
    cdef int64_t short_contributions[128]
    cdef int64_t *contributions = short_contributions
    cdef vector[int64_t] larger_contributions
    _broadcast_rows_init(&rows, a, a, result, length)
    if rows.ndim == 2 and rows.a_steps[0] == 0 and rows.rows > 1:
        if rows.inner > 128:
            larger_contributions.resize(rows.inner)
            contributions = larger_contributions.data()
        for i in range(rows.inner):
            coordinate = _ravel_coordinate(
                _index_span_value(data[rows.ai + i * rows.step_a]),
                dim,
                mode,
            )
            contributions[i] = coordinate * stride
        for row in range(rows.rows):
            for i in range(rows.inner):
                target[i] += contributions[i]
            target += rows.inner
        return
    for row in range(rows.rows):
        if rows.step_a == 0:
            coordinate = _ravel_coordinate(_index_span_value(data[rows.ai]), dim, mode)
            contribution = coordinate * stride
            for i in range(rows.inner):
                target[i] += contribution
        else:
            for i in range(rows.inner):
                coordinate = _ravel_coordinate(
                    _index_span_value(data[rows.ai + i * rows.step_a]),
                    dim,
                    mode,
                )
                target[i] += coordinate * stride
        target += rows.inner
        if row + 1 < rows.rows:
            _broadcast_rows_next(&rows)


def ravel_multi_index(multi_index, dims, mode="raise", order="C"):
    """Convert coordinates to flat indices.

    Convert coordinates to flat indices in C or Fortran order.

    Out-of-bounds modes are `raise`, `wrap`, and `clip`.
    """
    if type(dims) is not tuple:
        try:
            dims = (operator.index(dims),)
        except TypeError:
            pass
    cdef tuple dimensions = _shape_tuple(dims), result_shape = ()
    cdef list arrays, modes
    cdef nvarray a, result
    cdef Py_ssize_t i, j, length, stride = 1, dim, position
    cdef Py_ssize_t ndims = len(dimensions)
    cdef Py_ssize_t native_dims[4]
    cdef Py_ssize_t native_strides[4]
    cdef Py_ssize_t source_steps[4]
    cdef char *sources[4]
    cdef int kinds[4]
    cdef int mode_codes[4]
    cdef int64_t *target
    cdef int64_t *native_source
    cdef Py_ssize_t first_dim, second_dim, native_length, multiplier, addend
    cdef int64_t constant
    cdef int64_t coordinate
    cdef int mode_code
    cdef bint scalar = True, native = True, typed_modes = True, empty_dim = False
    cdef object value, mode_entry
    if order not in ("C", "F"):
        raise ValueError("order must be 'C' or 'F'")
    if len(multi_index) != len(dimensions):
        raise ValueError("number of indices must match dimensions")
    if (
        ndims == 2
        and type(mode) is str
        and mode == "raise"
        and type(multi_index) in (tuple, list)
        and type(multi_index[0]) is nvarray
        and type(multi_index[1]) in (int, bool)
    ):
        a = multi_index[0]
        if a._storage.kind == INT and _is_contiguous(a):
            _shape_size(dimensions)
            first_dim = dimensions[0]
            second_dim = dimensions[1]
            constant = multi_index[1]
            native_length = _array_size(a)
            if native_length and (
                constant < 0 or constant >= second_dim or first_dim == 0
            ):
                raise ValueError("invalid entry in coordinates array")
            result = _new_array(a._shape, INT, False)
            if not native_length:
                return result
            target = <int64_t*>result._storage.data
            native_source = <int64_t*>a._storage.data + a._offset
            multiplier = second_dim if order == "C" else 1
            addend = (
                <Py_ssize_t>constant
                if order == "C"
                else <Py_ssize_t>constant * first_dim
            )
            for i in range(native_length):
                coordinate = native_source[i]
                if coordinate < 0 or coordinate >= first_dim:
                    raise ValueError("invalid entry in coordinates array")
                target[i] = <Py_ssize_t>coordinate * multiplier + addend
            return result
    arrays = []
    modes = list(mode) if isinstance(mode, (tuple, list)) else [mode] * ndims
    if len(modes) != ndims:
        raise ValueError("invalid mode")
    for j in range(ndims):
        mode_entry = modes[j]
        if type(mode_entry) is not str:
            if mode_entry not in ("raise", "wrap", "clip"):
                raise ValueError("invalid mode")
            typed_modes = False
        elif mode_entry == "raise":
            mode_codes[j] = 0
        elif mode_entry == "wrap":
            mode_codes[j] = 1
        elif mode_entry == "clip":
            mode_codes[j] = 2
        else:
            raise ValueError("invalid mode")
    _shape_size(dimensions)
    for j in (range(ndims - 1, -1, -1) if order == "C" else range(ndims)):
        dim = dimensions[j]
        native_dims[j] = dim
        native_strides[j] = stride
        if not dim:
            empty_dim = True
        elif stride > PY_SSIZE_T_MAX // dim:
            raise OverflowError("array is too large")
        stride *= dim
    for value in multi_index:
        scalar = scalar and _is_scalar_input(value)
        a = _index_array(value)
        if a._storage.kind not in (INT, BOOL):
            raise TypeError("indices must be integers")
        arrays.append(a)
        result_shape = _broadcast_shape(result_shape, a._shape)
    result = _new_array(result_shape, INT, False)
    length = _shape_size(result_shape)
    if length and empty_dim:
        raise ValueError("cannot index into an empty dimension")
    for j in range(ndims):
        a = arrays[j]
        if (
            (mode_codes[j] != 0 if typed_modes else modes[j] != "raise")
            or not _is_contiguous(a)
            or (a._shape != result_shape and _array_size(a) != 1)
        ):
            native = False
            break
        kinds[j] = a._storage.kind
        sources[j] = <char*>a._storage.data + a._offset * _itemsize(a._storage.kind)
        source_steps[j] = 0 if _array_size(a) == 1 else 1
    if native:
        target = <int64_t*>result._storage.data
        for i in range(length):
            position = 0
            for j in range(ndims):
                if kinds[j] == INT:
                    coordinate = (<int64_t*>sources[j])[i * source_steps[j]]
                else:
                    coordinate = (<unsigned char*>sources[j])[i * source_steps[j]] != 0
                if coordinate < 0 or coordinate >= native_dims[j]:
                    raise ValueError("invalid entry in coordinates array")
                position += <Py_ssize_t>coordinate * native_strides[j]
            target[i] = position
        return _scalar_result(result, scalar)
    if typed_modes:
        if length:
            memset(result._storage.data, 0, length * sizeof(int64_t))
            for j in range(ndims):
                a = arrays[j]
                dim = native_dims[j]
                stride = native_strides[j]
                mode_code = mode_codes[j]
                if a._storage.kind == INT:
                    _accumulate_ravel_coordinates(
                        a,
                        result, <int64_t*>a._storage.data,
                        length,
                        dim,
                        stride,
                        mode_code,
                    )
                else:
                    _accumulate_ravel_coordinates(
                        a,
                        result, <unsigned char*>a._storage.data,
                        length,
                        dim,
                        stride,
                        mode_code,
                    )
        return _scalar_result(result, scalar)
    for i in range(length):
        position = 0
        for j in range(ndims):
            a = arrays[j]
            coordinate = _read_int(a._storage, _broadcast_offset(a, result_shape, i))
            dim = native_dims[j]
            if modes[j] == "wrap":
                coordinate %= dim
            elif modes[j] == "clip":
                coordinate = builtins.min(builtins.max(coordinate, 0), dim - 1)
            elif coordinate < 0 or coordinate >= dim:
                raise ValueError("invalid entry in coordinates array")
            position += <Py_ssize_t>coordinate * native_strides[j]
        _write_int(result._storage, i, position)
    return _scalar_result(result, scalar)


cdef extern from *:
    """
    static Py_ssize_t nvarray_weighted_bin_period(const int64_t *source,
            Py_ssize_t length, Py_ssize_t *needed) noexcept {
        if (length < 128 || !nvarray_can_reorder_float_elements()) return 0;
        Py_ssize_t period = 0;
        for (Py_ssize_t i = 1; i <= 8; ++i) {
            if (source[i] == source[0] && source[i + 1] == source[1]) { period = i; break; }
        }
        if (!period || memcmp(source, source + period, (length - period) * sizeof(int64_t))) return 0;
        uint64_t seen = 0;
        for (Py_ssize_t i = 0; i < period; ++i) {
            const uint64_t bin = source[i];
            if (bin >= 64 || (seen & (UINT64_C(1) << bin))) return 0;
            seen |= UINT64_C(1) << bin;
        }
        *needed = nvarray_sort_bit_length(seen);
        return period;
    }
    template<int period>
    static bool nvarray_weighted_period_loop(const int64_t *source, const double *weights,
                                             Py_ssize_t length, double *target) noexcept {
        double sums[period] = {};
        Py_ssize_t i = 0;
        for (; i + period <= length; i += period)
            for (int bin = 0; bin < period; ++bin) sums[bin] += weights[i + bin];
        for (int bin = 0; i + bin < length; ++bin) sums[bin] += weights[i + bin];
        // A NaN means that payload selection may matter. Replay the original
        // serial bin updates, leaving the fresh destination untouched here.
        for (double sum : sums) if (std::isnan(sum)) return false;
        for (int bin = 0; bin < period; ++bin) target[source[bin]] = sums[bin];
        return true;
    }
    static bool nvarray_weighted_period(const int64_t *source, const double *weights,
                   Py_ssize_t length, Py_ssize_t period, double *target) noexcept {
        switch (period) {
            case 1: return nvarray_weighted_period_loop<1>(source, weights, length, target);
            case 2: return nvarray_weighted_period_loop<2>(source, weights, length, target);
            case 3: return nvarray_weighted_period_loop<3>(source, weights, length, target);
            case 4: return nvarray_weighted_period_loop<4>(source, weights, length, target);
            case 5: return nvarray_weighted_period_loop<5>(source, weights, length, target);
            case 6: return nvarray_weighted_period_loop<6>(source, weights, length, target);
            case 7: return nvarray_weighted_period_loop<7>(source, weights, length, target);
            case 8: return nvarray_weighted_period_loop<8>(source, weights, length, target);
            default: return false;
        }
    }
    static bool nvarray_indices_within(const int64_t *source, Py_ssize_t length,
                                       Py_ssize_t bound) noexcept {
        uint64_t bits = 0;
        for (Py_ssize_t i = 0; i < length; ++i) bits |= static_cast<uint64_t>(source[i]);
        return bits < static_cast<uint64_t>(bound);
    }

    template<int source_step, int weight_step>
    static bool nvarray_weighted_small_histogram_loop(const int64_t *source,
            const double *weights, Py_ssize_t count, double *bins, Py_ssize_t *needed) noexcept {
        std::fill_n(bins, 64, 0.0);
        uint64_t seen = 0;
        Py_ssize_t i = 0;
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        for (; i + 4 <= count; i += 4) {
            const uint64_t a = source[i * source_step], b = source[(i+1) * source_step];
            const uint64_t c = source[(i+2) * source_step], d = source[(i+3) * source_step];
            if ((a | b | c | d) >= 64) return false;
            const double w0 = weights[i * weight_step], w1 = weights[(i+1) * weight_step];
            const double w2 = weights[(i+2) * weight_step], w3 = weights[(i+3) * weight_step];
            uint64_t bits[4];
            memcpy(bits, &w0, 8); memcpy(bits + 1, &w1, 8);
            memcpy(bits + 2, &w2, 8); memcpy(bits + 3, &w3, 8);
            if ((bits[0] & magnitude) > infinity || (bits[1] & magnitude) > infinity ||
                (bits[2] & magnitude) > infinity || (bits[3] & magnitude) > infinity) return false;
            seen |= (UINT64_C(1) << a) | (UINT64_C(1) << b) |
                    (UINT64_C(1) << c) | (UINT64_C(1) << d);
            bins[a] += w0; bins[b] += w1; bins[c] += w2; bins[d] += w3;
        }
        for (; i < count; ++i) {
            const uint64_t index = source[i * source_step];
            const double weight = weights[i * weight_step];
            uint64_t bits;
            memcpy(&bits, &weight, 8);
            if (index >= 64 || (bits & magnitude) > infinity) return false;
            seen |= UINT64_C(1) << index;
            bins[index] += weight;
        }
        *needed = seen ? nvarray_sort_bit_length(seen) : 0;
        return true;
    }
    static bool nvarray_weighted_small_histogram(const int64_t *source, const double *weights,
            Py_ssize_t count, Py_ssize_t source_step, Py_ssize_t weight_step, double *bins,
            Py_ssize_t *needed, fexcept_t *flags) noexcept {
        if (count < 256 || !NVARRAY_IEEE_BINARY64 || sizeof(double) != 8 ||
            weight_step != 2 || (source_step != -2 && source_step != 2) ||
            !nvarray_can_reorder_float_elements()) return false;
        // The accumulator is private. Speculative work must not leave flags
        // behind if a bad index, NaN, or allocation failure forces a retry.
        fenv_t saved;
        if (fegetenv(&saved)) return false;
        const bool valid = source_step == -2
            ? nvarray_weighted_small_histogram_loop<-2, 2>(source, weights, count, bins, needed)
            : nvarray_weighted_small_histogram_loop<2, 2>(source, weights, count, bins, needed);
        const bool ready = valid && fegetexceptflag(flags, FE_ALL_EXCEPT) == 0;
        return fesetenv(&saved) == 0 && ready;
    }
    static void nvarray_weighted_histogram_flags(const fexcept_t *flags) noexcept {
        fesetexceptflag(flags, FE_ALL_EXCEPT);
    }
    static bool nvarray_count_small_bins(const int64_t *source, Py_ssize_t size,
                                          int64_t *counts, Py_ssize_t *needed) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        constexpr uint64_t bins = 64;
        if (size < 64 || size > UINT32_MAX ||
            (static_cast<uint64_t>(source[0]) | static_cast<uint64_t>(source[size / 2]) |
             static_cast<uint64_t>(source[size - 1])) >= bins)
            return false;
        if (size >= 128) {
            const Py_ssize_t period = nvarray_candidate_period(source, size, 64);
            if (period && memcmp(source, source + period, (size - period) * sizeof(int64_t)) == 0) {
                std::fill_n(counts, bins, INT64_C(0));
                const Py_ssize_t repeats = size / period, tail = size % period;
                uint64_t maximum = 0;
                for (Py_ssize_t i = 0; i < period; ++i) {
                    const uint64_t value = static_cast<uint64_t>(source[i]);
                    if (value >= bins) return false;
                    counts[value] += repeats + (i < tail);
                    maximum = (std::max)(maximum, value);
                }
                *needed = static_cast<Py_ssize_t>(maximum) + 1;
                return true;
            }
        }
        uint32_t by_lane[4][bins] = {};
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const uint64_t a = static_cast<uint64_t>(source[i]);
            const uint64_t b = static_cast<uint64_t>(source[i + 1]);
            const uint64_t c = static_cast<uint64_t>(source[i + 2]);
            const uint64_t d = static_cast<uint64_t>(source[i + 3]);
            if ((a | b | c | d) >= bins) return false;
            ++by_lane[0][a];
            ++by_lane[1][b];
            ++by_lane[2][c];
            ++by_lane[3][d];
        }
        for (; i < size; ++i) {
            const uint64_t value = static_cast<uint64_t>(source[i]);
            if (value >= bins) return false;
            ++by_lane[0][value];
        }
        for (unsigned j = 0; j < bins; ++j)
            counts[j] = by_lane[0][j] + by_lane[1][j] + by_lane[2][j] + by_lane[3][j];
        Py_ssize_t end = bins;
        while (end > 0 && counts[end - 1] == 0) --end;
        *needed = end;
        return true;
    #else
        return false;
    #endif
    }
    """
    Py_ssize_t nvarray_weighted_bin_period(
        const int64_t *, Py_ssize_t, Py_ssize_t *
    ) noexcept
    bint nvarray_weighted_period(
        const int64_t *, const double *, Py_ssize_t, Py_ssize_t, double *
    ) noexcept
    bint nvarray_indices_within(const int64_t *, Py_ssize_t, Py_ssize_t) noexcept
    bint nvarray_weighted_small_histogram(
        const int64_t *,
        const double *,
        Py_ssize_t,
        Py_ssize_t,
        Py_ssize_t,
        double *,
        Py_ssize_t *,
        fexcept_t *,
    ) noexcept
    void nvarray_weighted_histogram_flags(const fexcept_t *) noexcept
    bint nvarray_count_small_bins(
        const int64_t *source, Py_ssize_t length, int64_t *counts, Py_ssize_t *needed
    ) noexcept


def bincount(value, weights=None, minlength=0):
    """Count occurrences of nonnegative integers.

    Count nonnegative one-dimensional integers, optionally using weights."""
    cdef nvarray a, w, result
    cdef Py_ssize_t i, length, output_size, index, source_step, weight_step
    cdef int64_t item, minimum, maximum
    cdef int64_t *source
    cdef int64_t *target
    cdef double *weight_data
    cdef double *weighted_target
    cdef int64_t small_counts[64]
    cdef double small_weights[64]
    cdef fexcept_t histogram_flags
    cdef Py_ssize_t small_size = 0, copied, period = 0
    cdef bint direct_weights = False
    # Validate tiny packed native inputs in one pass, then accumulate directly
    # into the fresh result. General conversions and invalid inputs fall back.
    if type(value) is nvarray and type(weights) is nvarray and type(minlength) is int:
        a = <nvarray>value
        w = <nvarray>weights
        if (
            a._ndim == 1
            and a._storage.kind == INT
            and a._steps[0] == 1
            and 0 < a._dims[0] <= 16
            and w._ndim == 1
            and w._storage.kind == FLOAT
            and w._dims[0] == a._dims[0]
            and w._steps[0] == 1
        ):
            output_size = minlength
            if output_size >= 0:
                source = <int64_t*>a._storage.data + a._offset
                length = a._dims[0]
                for i in range(length):
                    item = source[i]
                    if item < 0 or item >= PY_SSIZE_T_MAX:
                        break
                    if item >= output_size:
                        output_size = item + 1
                else:
                    result = _new_vector((output_size,), output_size, FLOAT, True)
                    weight_data = <double*>w._storage.data + w._offset
                    weighted_target = <double*>result._storage.data
                    for i in range(length):
                        weighted_target[<Py_ssize_t>source[i]] += weight_data[i]
                    return result
    a = _as_array(value)
    output_size = minlength if type(minlength) is int else operator.index(minlength)
    if (type(value) is not nvarray and _is_scalar_input(value)) or a._ndim != 1:
        raise ValueError("input must be one-dimensional")
    if a._storage.kind == FLOAT and a.size:
        raise TypeError("bincount input must contain integers")
    if output_size < 0:
        raise ValueError("minlength must not be negative")
    length = a._dims[0]
    if type(weights) is nvarray:
        w = weights
        direct_weights = (
            w._ndim == 1 and w._dims[0] == length and w._storage.kind == FLOAT
        )
        if (
            direct_weights
            and a._storage.kind == INT
            and output_size <= 64
            and nvarray_weighted_small_histogram(
                <int64_t*
                >a._storage.data + a._offset,
                <double*
                >w._storage.data + w._offset,
                length,
                a._steps[0],
                w._steps[0],
                small_weights,
                &small_size,
                &histogram_flags,
            )
        ):
            output_size = max(output_size, small_size)
            result = _new_vector((output_size,), output_size, FLOAT, False)
            memcpy(result._storage.data, small_weights, output_size * sizeof(double))
            nvarray_weighted_histogram_flags(&histogram_flags)
            return result
        if (
            direct_weights
            and a._storage.kind == INT
            and (a._steps[0] != 1 or w._steps[0] != 1)
        ):
            # Keep the existing generic accumulation for NaN payloads.
            direct_weights = (
                NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and not _contains_nan_strided(
                    <double*>w._storage.data + w._offset,
                    length,
                    w._steps[0],
                )
            )
    if (weights is None or direct_weights) and a._storage.kind == INT:
        source = <int64_t*>a._storage.data + a._offset
        source_step = a._steps[0]
        if (
            weights is None
            and source_step == 1
            and length >= 64
            and nvarray_count_small_bins(source, length, small_counts, &small_size)
        ):
            output_size = max(output_size, small_size)
            result = _new_vector((output_size,), output_size, INT, output_size > 64)
            copied = min(output_size, 64)
            memcpy(result._storage.data, small_counts, copied * sizeof(int64_t))
            return result
        if direct_weights and source_step == 1 and w._steps[0] == 1:
            period = nvarray_weighted_bin_period(source, length, &small_size)
        if period:
            output_size = max(output_size, small_size)
        elif (
            direct_weights
            and source_step == 1
            and length >= 32
            and output_size > 0
            and nvarray_indices_within(
                source,
                length,
                output_size,
            )
        ):
            pass
        elif (
            source_step == 1
            and length >= 32
            and nvarray_int_minmax(
                source,
                length,
                &minimum,
                &maximum,
            )
        ):
            if minimum < 0 or maximum >= PY_SSIZE_T_MAX:
                for i in range(length):
                    item = source[i]
                    if item < 0:
                        raise ValueError(
                            "bincount input must not contain negative values"
                        )
                    if item >= PY_SSIZE_T_MAX:
                        raise OverflowError("bincount result is too large")
            if maximum >= output_size:
                output_size = maximum + 1
        else:
            for i in range(length):
                item = source[i * source_step]
                if item < 0:
                    raise ValueError("bincount input must not contain negative values")
                if item >= PY_SSIZE_T_MAX:
                    raise OverflowError("bincount result is too large")
                if item >= output_size:
                    output_size = item + 1
        if direct_weights and length:
            result = _new_vector((output_size,), output_size, FLOAT, True)
            weight_data = <double*>w._storage.data + w._offset
            weight_step = w._steps[0]
            weighted_target = <double*>result._storage.data
            if period and nvarray_weighted_period(
                source, weight_data, length, period, weighted_target
            ):
                return result
            if source_step == 1 and weight_step == 1:
                for i in range(length):
                    weighted_target[<Py_ssize_t>source[i]] += weight_data[i]
            else:
                for i in range(length):
                    index = <Py_ssize_t>source[i * source_step]
                    weighted_target[index] += weight_data[i * weight_step]
        else:
            result = _new_array((output_size,), INT)
            target = <int64_t*>result._storage.data
            for i in range(length):
                target[<Py_ssize_t>source[i * source_step]] += 1
        return result
    for i in range(length):
        item = _read_int(a._storage, a._offset + i * a._steps[0])
        if item < 0:
            raise ValueError("bincount input must not contain negative values")
        if item >= PY_SSIZE_T_MAX:
            raise OverflowError("bincount result is too large")
        if item >= output_size:
            output_size = item + 1
    if weights is not None:
        w = _as_array(weights)
        if _is_scalar_input(weights) or w._ndim != 1 or w._dims[0] != length:
            raise ValueError(
                "weights must be one-dimensional and match the input length"
            )
    result = _new_array(
        (output_size,), FLOAT if weights is not None and length else INT
    )
    for i in range(length):
        index = <Py_ssize_t>_read_int(a._storage, a._offset + i * a._steps[0])
        if weights is None:
            (<int64_t*>result._storage.data)[index] += 1
        else:
            (<double*>result._storage.data)[index] += _read_double(
                w._storage, w._offset + i * w._steps[0]
            )
    return result


cdef bint _ordered_float_without_nan(double *data, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    cdef double previous = data[0], current
    if _float_magnitude_bits(previous) > <uint64_t>0x7FF0000000000000:
        return False
    for i in range(1, size):
        current = data[i]
        if (
            _float_magnitude_bits(current) > <uint64_t>0x7FF0000000000000
            or current < previous
        ):
            return False
        previous = current
    return True


cdef extern from *:
    """
    template<class Compare, class Value>
    static inline Compare nvarray_search_value(Value value) noexcept {
        if (std::is_same<Value, unsigned char>::value) return value != 0;
        return static_cast<Compare>(value);
    }

    template<class Value>
    static bool nvarray_search_plain(Value value) noexcept {
        if (std::is_same<Value, double>::value) {
            uint64_t bits;
            const double number = static_cast<double>(value);
            memcpy(&bits, &number, sizeof(bits));
            const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            return magnitude == 0 || (magnitude >= UINT64_C(0x0010000000000000)
                                      && magnitude < UINT64_C(0x7ff0000000000000));
        }
        return true;
    }

    template<class Compare, class Source>
    static bool nvarray_search_is_ordered(const Source *data, Py_ssize_t size,
                                          Py_ssize_t step) noexcept {
        if (!nvarray_search_plain(data[0])) return false;
        Compare previous = nvarray_search_value<Compare>(data[0]);
        Py_ssize_t i = 1;
        if (std::is_same<Compare, int64_t>::value) {
            for (; i <= size - 8; i += 8) {
                unsigned unordered = 0;
                for (Py_ssize_t lane = 0; lane < 8; ++lane) {
                    const Compare current = nvarray_search_value<Compare>(data[(i + lane) * step]);
                    unordered |= current < previous;
                    previous = current;
                }
                if (unordered) return false;
            }
        }
        for (; i < size; ++i) {
            const Source value = data[i * step];
            if (!nvarray_search_plain(value)) return false;
            const Compare current = nvarray_search_value<Compare>(value);
            if (current < previous) return false;
            previous = current;
        }
        return true;
    }

    template<class Compare, class Source, class Query, bool right>
    static void nvarray_search_ordered_block(
        const Source *data, Py_ssize_t size, Py_ssize_t step,
        const Query *queries, Py_ssize_t query_step, int64_t *target
    ) noexcept {
        constexpr Py_ssize_t block = 8;
        Compare keys[block];
        Py_ssize_t base[block] = {};
        for (Py_ssize_t lane = 0; lane < block; ++lane)
            keys[lane] = nvarray_search_value<Compare>(queries[lane * query_step]);
        // Each lane keeps the start of its remaining sorted search interval.
        for (Py_ssize_t length = size; length > 1; length -= length / 2) {
            const Py_ssize_t half = length / 2;
            for (Py_ssize_t lane = 0; lane < block; ++lane) {
                const auto item = nvarray_search_value<Compare>(data[(base[lane] + half - 1) * step]);
                base[lane] += (right ? item <= keys[lane] : item < keys[lane]) ? half : 0;
            }
        }
        for (Py_ssize_t lane = 0; lane < block; ++lane) {
            const auto item = nvarray_search_value<Compare>(data[base[lane] * step]);
            target[lane] = base[lane] + (right ? item <= keys[lane] : item < keys[lane]);
        }
    }

    template<class Source, class Query>
    static void nvarray_search_typed(
        const Source *data, Py_ssize_t size, Py_ssize_t step, const Query *queries,
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t count, bool right, int64_t *target
    ) noexcept {
        using Compare = typename std::conditional<
            std::is_same<Source, double>::value || std::is_same<Query, double>::value,
            double, int64_t
        >::type;
        const Py_ssize_t last = ndim - 1, width = dims[last], rows = count / width;
        const Py_ssize_t query_step = steps[last];
        Py_ssize_t coordinates[4] = {}, offset = 0;
        // Bit screening leaves only normal values and zeros, whose comparisons
        // are exact under all rounding and denormal modes.
        const bool can_batch_float = std::is_same<Source, double>::value
            && std::is_same<Query, double>::value && NVARRAY_IEEE_BINARY64
            && sizeof(double) == sizeof(uint64_t);
        const bool batch = width >= 8 && count >= 64 && count >= size / 4
            && (std::is_same<Compare, int64_t>::value || can_batch_float)
            && nvarray_search_is_ordered<Compare>(data, size, step);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            for (Py_ssize_t col = 0; col < width;) {
                if (batch && col <= width - 8) {
                    const Query *start = queries + offset + col * query_step;
                    bool plain = true;
                    if (std::is_same<Compare, double>::value) {
                        for (Py_ssize_t lane = 0; lane < 8; ++lane)
                            plain &= nvarray_search_plain(start[lane * query_step]);
                    }
                    if (plain) {
                        if (right)
                            nvarray_search_ordered_block<Compare, Source, Query, true>(
                                data, size, step, start, query_step, target
                            );
                        else
                            nvarray_search_ordered_block<Compare, Source, Query, false>(
                                data, size, step, start, query_step, target
                            );
                        col += 8;
                        target += 8;
                        continue;
                    }
                }
                const Compare query = nvarray_search_value<Compare>(queries[offset + col * query_step]);
                Py_ssize_t low = 0, high = size;
                while (low < high) {
                    const Py_ssize_t mid = low + (high - low) / 2;
                    const Compare item = nvarray_search_value<Compare>(data[mid * step]);
                    bool move_right;
                    if (std::is_same<Compare, double>::value) {
                        const bool less = !std::isnan(item) && (std::isnan(query) || item < query);
                        const bool equal = (std::isnan(item) && std::isnan(query)) || item == query;
                        move_right = less | (right & equal);
                    } else {
                        move_right = item < query || (right && item == query);
                    }
                    if (move_right) low = mid + 1;
                    else high = mid;
                }
                *target++ = low;
                ++col;
            }
            if (row + 1 < rows)
                offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, last, offset);
        }
    }

    template<class Source>
    static void nvarray_search_queries(
        const Source *data, Py_ssize_t size, Py_ssize_t step, const void *queries,
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t count, int query_kind, bool right, int64_t *target
    ) noexcept {
        if (query_kind == 0)
            nvarray_search_typed(data, size, step, static_cast<const double *>(queries),
                                 dims, steps, ndim, count, right, target);
        else if (query_kind == 1)
            nvarray_search_typed(data, size, step, static_cast<const int64_t *>(queries),
                                 dims, steps, ndim, count, right, target);
        else
            nvarray_search_typed(data, size, step, static_cast<const unsigned char *>(queries),
                                 dims, steps, ndim, count, right, target);
    }

    template<int stride>
    static bool nvarray_uniform_int_grid(const int64_t *data, Py_ssize_t size,
                                         Py_ssize_t step, uint64_t gap) noexcept {
        const Py_ssize_t pitch = stride ? stride : step;
        const uint64_t first = static_cast<uint64_t>(data[0]);
        uint64_t different = 0;
        for (Py_ssize_t i = 1; i < size - 1; ++i)
            different |= static_cast<uint64_t>(data[i * pitch]) ^ (first + i * gap);
        return different == 0;
    }

    static bool nvarray_search_uniform_int(
        const int64_t *data, Py_ssize_t size, Py_ssize_t step, const int64_t *queries,
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t count, bool right, int64_t *target
    ) noexcept {
        if (size < 16 || count < 64 || count < size / 4) return false;
        const int64_t first = data[0], last = data[(size - 1) * step];
        if (last <= first || data[step] <= first) return false;
        const uint64_t gap = static_cast<uint64_t>(data[step]) - static_cast<uint64_t>(first);
        const uint64_t distance = static_cast<uint64_t>(last) - static_cast<uint64_t>(first);
        const Py_ssize_t middle = size / 2;
        if (distance / (size - 1) != gap || distance % (size - 1) ||
                static_cast<uint64_t>(data[middle * step]) != static_cast<uint64_t>(first) + middle * gap)
            return false;
        const bool uniform = step == 1 ? nvarray_uniform_int_grid<1>(data, size, step, gap)
            : step == 2 ? nvarray_uniform_int_grid<2>(data, size, step, gap)
            : nvarray_uniform_int_grid<0>(data, size, step, gap);
        if (!uniform) return false;

        // Unsigned differences cover even a grid spanning both signed extremes.
        const bool binary_gap = (gap & (gap - 1)) == 0;
        int shift = 0;
        if (binary_gap)
            for (uint64_t remaining = gap; remaining > 1; remaining >>= 1) ++shift;
        const Py_ssize_t inner_axis = ndim - 1, width = dims[inner_axis], rows = count / width;
        Py_ssize_t coordinates[4] = {}, offset = 0;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            for (Py_ssize_t column = 0; column < width; ++column) {
                const int64_t query = queries[offset + column * steps[inner_axis]];
                if (query < first) {
                    *target++ = 0;
                } else if (query > last) {
                    *target++ = size;
                } else {
                    const uint64_t delta = static_cast<uint64_t>(query) - static_cast<uint64_t>(first);
                    const uint64_t slot = binary_gap ? delta >> shift : delta / gap;
                    *target++ = slot + (right || slot * gap != delta);
                }
            }
            if (row + 1 < rows)
                offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, inner_axis, offset);
        }
        return true;
    }

    // Integral binary64 values in this range convert exactly in every rounding mode.
    static bool nvarray_search_float_integer(double value, int64_t *result) noexcept {
        uint64_t bits;
        memcpy(&bits, &value, 8);
        const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
        if (!magnitude) { *result = 0; return true; }
        const int exponent = static_cast<int>(magnitude >> 52) - 1023;
        if (exponent < 0 || exponent > 52) return false;
        const int shift = 52 - exponent;
        const uint64_t mantissa = (magnitude & UINT64_C(0x000fffffffffffff)) | UINT64_C(0x0010000000000000);
        if (mantissa & ((UINT64_C(1) << shift) - 1)) return false;
        const auto integer = static_cast<int64_t>(mantissa >> shift);
        *result = bits >> 63 ? -integer : integer;
        return true;
    }
    template<int stride>
    static bool nvarray_search_float_grid_check(const double *source, Py_ssize_t size,
            Py_ssize_t step, int64_t first, int64_t gap) noexcept {
        const Py_ssize_t pitch = stride ? stride : step;
        uint64_t different = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            const double expected = static_cast<double>(first + i * gap);
            uint64_t actual, wanted;
            memcpy(&actual, source + i * pitch, 8);
            memcpy(&wanted, &expected, 8);
            if (!wanted) actual &= UINT64_C(0x7fffffffffffffff);
            different |= actual ^ wanted;
        }
        return different == 0;
    }
    static bool nvarray_search_uniform_float(const double *source, Py_ssize_t size, Py_ssize_t step,
            const double *queries, const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
            Py_ssize_t count, bool right, int64_t *target) noexcept {
        if (!NVARRAY_IEEE_BINARY64 || sizeof(double) != 8 || size < 32 || count < 64 || count < size / 4)
            return false;
        int64_t first, second, last, check;
        if (!nvarray_search_float_integer(source[0], &first) ||
            !nvarray_search_float_integer(source[step], &second) ||
            !nvarray_search_float_integer(source[(size - 1) * step], &last) || second <= first || last <= second ||
            !nvarray_search_float_integer(queries[0], &check)) return false;
        const int64_t gap = second - first, distance = last - first;
        if (distance / (size - 1) != gap || distance % (size - 1)) return false;
        const bool uniform = step == 1 ? nvarray_search_float_grid_check<1>(source, size, step, first, gap)
            : step == 2 ? nvarray_search_float_grid_check<2>(source, size, step, first, gap)
            : nvarray_search_float_grid_check<0>(source, size, step, first, gap);
        if (!uniform) return false;
        const bool binary_gap = (gap & (gap - 1)) == 0;
        const int shift = binary_gap ? nvarray_sort_bit_length(static_cast<uint64_t>(gap)) - 1 : 0;
        const Py_ssize_t axis = ndim - 1, width = dims[axis], rows = count / width;
        Py_ssize_t coordinates[4] = {}, offset = 0;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            for (Py_ssize_t col = 0; col < width; ++col) {
                const double *query = queries + offset + col * steps[axis];
                int64_t integer;
                if (!nvarray_search_float_integer(*query, &integer)) {
                    const Py_ssize_t scalar_dim = 1, scalar_step = 1;
                    nvarray_search_typed(source, size, step, query, &scalar_dim, &scalar_step, 1,
                                         1, right, target++);
                } else if (integer < first) *target++ = 0;
                else if (integer > last) *target++ = size;
                else {
                    const auto delta = static_cast<uint64_t>(integer - first);
                    const auto slot = binary_gap ? delta >> shift : delta / static_cast<uint64_t>(gap);
                    *target++ = slot + (right || slot * gap != delta);
                }
            }
            if (row + 1 < rows) offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, axis, offset);
        }
        return true;
    }

    static void nvarray_search(
        const void *data, Py_ssize_t size, Py_ssize_t step, int source_kind, const void *queries,
        const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t count, int query_kind, bool right, int64_t *target
    ) noexcept {
        if (!count) return;
        if (!size) {
            std::fill_n(target, count, INT64_C(0));
            return;
        }
        if (source_kind == 1 && query_kind == 1 && nvarray_search_uniform_int(
                static_cast<const int64_t *>(data), size, step,
                static_cast<const int64_t *>(queries), dims, steps, ndim, count, right, target))
            return;
        if (source_kind == 0 && query_kind == 0 && nvarray_search_uniform_float(
                static_cast<const double *>(data), size, step,
                static_cast<const double *>(queries), dims, steps, ndim, count, right, target))
            return;
        if (source_kind == 0)
            nvarray_search_queries(static_cast<const double *>(data), size, step, queries,
                                   dims, steps, ndim, count, query_kind, right, target);
        else if (source_kind == 1)
            nvarray_search_queries(static_cast<const int64_t *>(data), size, step, queries,
                                   dims, steps, ndim, count, query_kind, right, target);
        else
            nvarray_search_queries(static_cast<const unsigned char *>(data), size, step, queries,
                                   dims, steps, ndim, count, query_kind, right, target);
    }
    """
    void nvarray_search(
        const void *data,
        Py_ssize_t size,
        Py_ssize_t step,
        int source_kind,
        const void *queries,
        const Py_ssize_t *dims,
        const Py_ssize_t *steps,
        Py_ssize_t ndim,
        Py_ssize_t count,
        int query_kind,
        bint right,
        int64_t *target,
    ) noexcept


def searchsorted(value, values, side="left"):
    """Find insertion positions in sorted values.

    Find insertion indices in sorted values; a sorter is not supported."""
    cdef nvarray a = _as_array(value), v = _as_array(values), result
    cdef Py_ssize_t i, length, low, high, mid, offset, j
    cdef double x, y, previous
    cdef int64_t ix, iy
    cdef bint less, equal
    cdef bint right = side == "right"
    cdef double *source
    cdef double *queries
    cdef int64_t *target
    cdef bint sorted_inputs
    if _is_scalar_input(value) or a._ndim != 1:
        raise ValueError("input must be one-dimensional")
    if side not in ("left", "right"):
        raise ValueError("side must be 'left' or 'right'")
    result = _new_array(v._shape, INT, False)
    length = _array_size(v)
    if (
        a._storage.kind == FLOAT
        and v._storage.kind == FLOAT
        and _is_contiguous(a)
        and _is_contiguous(v)
    ):
        source = <double*>a._storage.data + a._offset
        queries = <double*>v._storage.data + v._offset
        target = <int64_t*>result._storage.data
        if length >= 64 and a._dims[0] >= 64:
            if (
                nvarray_ordered_search_fp_supported()
                and _ordered_float_without_nan(source, a._dims[0])
                and (
                    (source == queries and length == a._dims[0])
                    or _ordered_float_without_nan(queries, length)
                )
            ):
                j = 0
                if right:
                    for i in range(length):
                        y = queries[i]
                        while j < a._dims[0] and source[j] <= y:
                            j += 1
                        target[i] = j
                else:
                    for i in range(length):
                        y = queries[i]
                        while j < a._dims[0] and source[j] < y:
                            j += 1
                        target[i] = j
                return result
            sorted_inputs = True
            previous = source[0]
            for i in range(1, a._dims[0]):
                x = source[i]
                if (
                    c_isnan(previous)
                    and not c_isnan(x)
                    or not c_isnan(previous)
                    and not c_isnan(x)
                    and x < previous
                ):
                    sorted_inputs = False
                    break
                previous = x
            if sorted_inputs:
                previous = queries[0]
                for i in range(1, length):
                    y = queries[i]
                    if (
                        c_isnan(previous)
                        and not c_isnan(y)
                        or not c_isnan(previous)
                        and not c_isnan(y)
                        and y < previous
                    ):
                        sorted_inputs = False
                        break
                    previous = y
            if sorted_inputs:
                j = 0
                for i in range(length):
                    y = queries[i]
                    while j < a._dims[0]:
                        x = source[j]
                        less = not c_isnan(x) and (c_isnan(y) or x < y)
                        equal = (c_isnan(x) and c_isnan(y)) or x == y
                        if not (less or (right and equal)):
                            break
                        j += 1
                    target[i] = j
                return _scalar_result(result, _is_scalar_input(values))
        for i in range(length):
            y = queries[i]
            low, high = 0, a._dims[0]
            while low < high:
                mid = low + (high - low) // 2
                x = source[mid]
                less = not c_isnan(x) and (c_isnan(y) or x < y)
                equal = (c_isnan(x) and c_isnan(y)) or x == y
                if less or (right and equal):
                    low = mid + 1
                else:
                    high = mid
            target[i] = low
        return _scalar_result(result, _is_scalar_input(values))
    if type(side) is str:
        nvarray_search(
            <char*>a._storage.data + a._offset * _itemsize(a._storage.kind),
            a._dims[0],
            a._steps[0],
            a._storage.kind,
            <char*
            >v._storage.data + v._offset * _itemsize(v._storage.kind),
            v._dims,
            v._steps,
            v._ndim,
            length,
            v._storage.kind,
            right, <int64_t*>result._storage.data,
        )
        return _scalar_result(result, _is_scalar_input(values))
    for i in range(length):
        offset = v._linear_offset(i)
        low, high = 0, a._dims[0]
        while low < high:
            mid = low + (high - low) // 2
            if a._storage.kind != FLOAT and v._storage.kind != FLOAT:
                ix = _read_int(a._storage, a._offset + mid * a._steps[0])
                iy = _read_int(v._storage, offset)
                less, equal = ix < iy, ix == iy
            else:
                x = _read_double(a._storage, a._offset + mid * a._steps[0])
                y = _read_double(v._storage, offset)
                less = not c_isnan(x) and (c_isnan(y) or x < y)
                equal = (c_isnan(x) and c_isnan(y)) or x == y
            if less or (side == "right" and equal):
                low = mid + 1
            else:
                high = mid
        _write_int(result._storage, i, low)
    return _scalar_result(result, _is_scalar_input(values))


cdef extern from *:
    """
    static bool nvarray_interp_identity(const double *samples, const double *queries,
                                        Py_ssize_t size,
                                        double *output) noexcept {
        constexpr uint64_t exponent_step = UINT64_C(0x0010000000000000);
        constexpr uint64_t finite_limit = UINT64_C(0x7fefffffffffffff);
        // At this magnitude even a one-ulp gap between samples is normal.
        constexpr uint64_t min_sample = UINT64_C(0x03f0000000000000);
        uint64_t first, last, last_query;
        memcpy(&first, samples, sizeof(first));
        memcpy(&last, samples + size - 1, sizeof(last));
        memcpy(&last_query, queries + size - 1, sizeof(last_query));
        if ((first != 0 && first < min_sample) ||
            last > finite_limit || last <= first ||
            last_query < last || last_query > finite_limit) return false;

        Py_ssize_t i = 0;
        if (!first) {
            uint64_t second, query;
            memcpy(&second, samples + 1, sizeof(second));
            memcpy(&query, queries, sizeof(query));
            if (second < min_sample || second > last || query >= second ||
                (query != 0 && query < exponent_step)) return false;
            memcpy(output, &query, sizeof(query));
            ++i;
        }
        unsigned invalid = 0;
        for (; i < size - 1; ++i) {
            uint64_t current, next, query;
            memcpy(&current, samples + i, sizeof(current));
            memcpy(&next, samples + i + 1, sizeof(next));
            memcpy(&query, queries + i, sizeof(query));
            // A query in each successive interval avoids the index
            // conversion in the general search, which can raise inexact.
            // Ordered positive samples with adjacent ratio at most two.
            // Sterbenz's lemma makes the two differences exact, and the
            // resulting unit slope reconstructs the original query exactly.
            invalid |= (query < current) | (query >= next) | (next - current > exponent_step);
            memcpy(output + i, &query, sizeof(query));
        }
        memcpy(output + i, &last, sizeof(last));
        return !invalid;
    }
    static int64_t nvarray_interp_fixed_coordinate(double value, int exponent) noexcept {
        uint64_t bits;
        memcpy(&bits, &value, 8);
        const int e = static_cast<int>((bits >> 52) & 2047);
        const auto mantissa = (bits & UINT64_C(0x000fffffffffffff)) |
            (e ? UINT64_C(0x0010000000000000) : UINT64_C(0));
        const int shift = (std::min)(63, 22 + exponent - (std::max)(1, e));
        const auto coordinate = static_cast<int64_t>(mantissa >> shift);
        return bits >> 63 ? -coordinate : coordinate;
    }
    static bool nvarray_interp_grid128(const double *points, int *exponent, int64_t *base,
                                        uint64_t *scale) noexcept {
        uint64_t first, last;
        memcpy(&first, points, 8); memcpy(&last, points + 127, 8);
        *exponent = static_cast<int>((std::max)((first >> 52) & 2047, (last >> 52) & 2047));
        *base = nvarray_interp_fixed_coordinate(points[0], *exponent);
        const auto span = nvarray_interp_fixed_coordinate(points[127], *exponent) - *base;
        if (span <= 0) return false;
        *scale = (UINT64_C(127) << 32) / static_cast<uint64_t>(span);
        // Avoid the approximate lookup for poorly distributed tables.
        for (int i = 16; i < 127; i += 16) {
            const auto offset = nvarray_interp_fixed_coordinate(points[i], *exponent) - *base;
            const auto estimate = static_cast<int>((static_cast<uint64_t>(offset) * *scale) >> 32);
            if (estimate < i - 2 || estimate > i + 2) return false;
        }
        return true;
    }
    static Py_ssize_t nvarray_interp_interval128(const double *points, double query) noexcept {
        Py_ssize_t index = 0;
        for (Py_ssize_t step = 64; step; step >>= 1)
            index += step & -static_cast<Py_ssize_t>(points[index + step] <= query);
        return index;
    }
    static Py_ssize_t nvarray_interp_grid_interval128(const double *points, double query,
            int exponent, int64_t base, uint64_t scale) noexcept {
        const auto offset = nvarray_interp_fixed_coordinate(query, exponent) - base;
        const auto estimate = offset <= 0 ? Py_ssize_t{0} : (std::min)(Py_ssize_t{127},
            static_cast<Py_ssize_t>((static_cast<uint64_t>(offset) * scale) >> 32));
        if (query < points[estimate]) {
            if (estimate && query >= points[estimate - 1]) return estimate - 1;
        } else {
            if (estimate == 127 || query < points[estimate + 1]) return estimate;
            if (estimate == 126 || query < points[estimate + 2]) return estimate + 1;
        }
        return nvarray_interp_interval128(points, query);
    }
    """
    Py_ssize_t nvarray_interp_interval128(const double *, double) noexcept
    bint nvarray_interp_grid128(const double *, int *, int64_t *, uint64_t *) noexcept
    Py_ssize_t nvarray_interp_grid_interval128(
        const double *, double, int, int64_t, uint64_t
    ) noexcept
    bint nvarray_interp_identity(
        const double *samples, const double *queries, Py_ssize_t size, double *output
    ) noexcept


@cython.cdivision(True)
cdef void _interp_two_queries(
    nvarray queries,
    const _numeric_input *data,
    Py_ssize_t count,
    const double *p,
    const double *f,
    double *target,
    Py_ssize_t fstep,
    double left_value,
    double right_value,
) noexcept:
    cdef Py_ssize_t width, rows, step, offset = queries._offset, row, j
    cdef Py_ssize_t positions[4]
    cdef double p0 = p[0], p1 = p[1], f0 = f[0], f1 = f[fstep], slope = 0
    cdef double t, y
    cdef bint slope_ready = False
    if _is_contiguous(queries):
        width, step = count, 1
    else:
        width = queries._dims[queries._ndim - 1]
        step = queries._steps[queries._ndim - 1]
    rows = count // width
    for j in range(queries._ndim - 1):
        positions[j] = 0
    for row in range(rows):
        for j in range(width):
            t = <double>_numeric_value(data[offset + j * step])
            if c_isnan(t):
                y = t
            elif t < p0:
                y = left_value
            elif t > p1:
                y = right_value
            elif t == p0:
                y = f0
            elif t == p1:
                y = f1
            else:
                if not slope_ready:
                    slope = (f1 - f0) / (p1 - p0)
                    slope_ready = True
                y = slope * (t - p0) + f0
                if c_isnan(y):
                    y = slope * (t - p1) + f1
                    if c_isnan(y) and f0 == f1:
                        y = f0
            target[j] = y
        target += width
        if row + 1 < rows:
            offset = _next_strided_row(queries, offset, positions, queries._ndim - 1)


@cython.cdivision(True)
cdef void _interp_queries(
    nvarray queries,
    const _numeric_input *data,
    Py_ssize_t count,
    const double *p,
    const double *f,
    double *target,
    Py_ssize_t n,
    Py_ssize_t pstep,
    Py_ssize_t fstep,
    double left_value,
    double right_value,
) noexcept:
    cdef Py_ssize_t row, j, width, step, rows, offset = queries._offset
    cdef Py_ssize_t positions[4]
    cdef Py_ssize_t low, high, mid, half, index, previous = 0
    cdef double t, p0, p1, f0, f1, slope, y, grid_step, estimate
    cdef bint uniform_grid = False, ordered_table = False, grid_checked = False
    cdef bint approximate_grid = False
    cdef int grid_exponent = 0, grid_misses = 0
    cdef int64_t grid_base = 0
    cdef uint64_t grid_scale = 0
    cdef bint cache_slopes = n <= 256 and nvarray_can_reorder_float_elements()
    cdef unsigned char slope_ready[256]
    cdef double slopes[256]
    if not count:
        return
    if (
        n == 2
        and count >= 64
        and cache_slopes
        and pstep == 1
        and NVARRAY_IEEE_BINARY64
        and _strict_finite_float_order(p, n)
    ):
        _interp_two_queries(
            queries, data, count, p, f, target, fstep, left_value, right_value
        )
        return
    if cache_slopes:
        memset(slope_ready, 0, n)
    if _is_contiguous(queries):
        width, step = count, 1
    else:
        width = queries._dims[queries._ndim - 1]
        step = queries._steps[queries._ndim - 1]
    rows = count // width
    for j in range(queries._ndim - 1):
        positions[j] = 0
    for row in range(rows):
        for j in range(width):
            t = <double>_numeric_value(data[offset + j * step])
            if n == 1:
                p0 = p[0]
                y = left_value if t < p0 else right_value if t > p0 else f[0]
            elif c_isnan(t):
                y = t
            elif t < p[0]:
                y = left_value
            elif t > p[(n - 1) * pstep]:
                y = right_value
            else:
                if approximate_grid and grid_misses >= 4:
                    index = nvarray_interp_grid_interval128(
                        p, t, grid_exponent, grid_base, grid_scale
                    )
                elif (
                    previous + 1 < n
                    and t >= p[(previous + 1) * pstep]
                    and (previous + 2 == n or t < p[(previous + 2) * pstep])
                ):
                    index = previous + 1
                elif t >= p[previous * pstep] and (
                    previous == n - 1 or t < p[(previous + 1) * pstep]
                ):
                    index = previous
                else:
                    if not grid_checked:
                        grid_checked = True
                        if n >= 64 and count >= 64 and pstep == 1:
                            grid_step = p[1] - p[0]
                            if (
                                grid_step > 0
                                and not c_isinf(grid_step)
                                and not c_isinf(p[0])
                                and not c_isinf(p[n - 1])
                            ):
                                uniform_grid = True
                                for mid in range(1, n):
                                    if p[mid] - p[mid - 1] != grid_step:
                                        uniform_grid = False
                                        break
                            if not uniform_grid and NVARRAY_IEEE_BINARY64:
                                ordered_table = _strict_finite_float_order(p, n)
                                if ordered_table and n == 128:
                                    approximate_grid = nvarray_interp_grid128(
                                        p, &grid_exponent, &grid_base, &grid_scale
                                    )
                    if uniform_grid:
                        estimate = (t - p[0]) / grid_step
                        if estimate >= n - 1:
                            index = n - 1
                        elif estimate <= 0:
                            index = 0
                        else:
                            index = <Py_ssize_t>estimate
                        while index > 0 and t < p[index]:
                            index -= 1
                        while index + 1 < n and t >= p[index + 1]:
                            index += 1
                    elif approximate_grid:
                        grid_misses += 1
                        index = nvarray_interp_grid_interval128(
                            p, t, grid_exponent, grid_base, grid_scale
                        )
                    elif ordered_table and n == 128:
                        index = nvarray_interp_interval128(p, t)
                    elif ordered_table:
                        # The boundary checks already established p[0] <= t.
                        low, high = 0, n
                        while high > 1:
                            half = high // 2
                            low += half & -<Py_ssize_t>(p[low + half] <= t)
                            high -= half
                        index = low
                    else:
                        low, high = 0, n
                        while low < high:
                            mid = low + (high - low) // 2
                            if p[mid * pstep] <= t:
                                low = mid + 1
                            else:
                                high = mid
                        index = low - 1
                if index >= 0:
                    previous = index
                if index < 0:
                    y = left_value
                elif index == n - 1:
                    y = f[index * fstep]
                else:
                    p0 = p[index * pstep]
                    f0 = f[index * fstep]
                    if t == p0:
                        y = f0
                    else:
                        p1 = p[(index + 1) * pstep]
                        f1 = f[(index + 1) * fstep]
                        if cache_slopes:
                            if not slope_ready[index]:
                                slopes[index] = (f1 - f0) / (p1 - p0)
                                slope_ready[index] = 1
                            slope = slopes[index]
                        else:
                            slope = (f1 - f0) / (p1 - p0)
                        y = slope * (t - p0) + f0
                        if c_isnan(y):
                            y = slope * (t - p1) + f1
                            if c_isnan(y) and f0 == f1:
                                y = f0
            target[j] = y
        target += width
        if row + 1 < rows:
            offset = _next_strided_row(queries, offset, positions, queries._ndim - 1)


@cython.cdivision(True)
def interp(x, xp, fp, left=None, right=None, period=None):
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
        cycle = c_fabs(float(period))
        if cycle == 0:
            raise ValueError("period must be a non-zero value")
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
            else float(left)
        )
        right_value = (
            _read_double(values._storage, values._offset + (n - 1) * values._steps[0])
            if right is None
            else float(right)
        )
    if points._storage.kind != FLOAT:
        points = points.astype(float)
    if values._storage.kind != FLOAT:
        values = values.astype(float)
    p = <double*>points._storage.data + points._offset
    f = <double*>values._storage.data + values._offset
    pstep, fstep = points._steps[0], values._steps[0]
    result = _new_array(queries._shape, FLOAT, False)
    count = _array_size(queries)
    if queries._ndim == 1 and queries._storage.kind == FLOAT:
        query_data = <double*>queries._storage.data + queries._offset
    output = <double*>result._storage.data
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and period is None
        and left is None
        and right is None
        and n >= 64
        and count == n
        and p == f
        and pstep == 1
        and fstep == 1
        and query_data != NULL
        and queries._steps[0] == 1
        and nvarray_interp_identity(p, query_data, n, output)
    ):
        return result
    _begin_float_errors(&saved_errors)
    if queries._storage.kind == FLOAT:
        _interp_queries(
            queries, <double*>queries._storage.data,
            count,
            p,
            f,
            output,
            n,
            pstep,
            fstep,
            left_value,
            right_value,
        )
    elif queries._storage.kind == INT:
        _interp_queries(
            queries, <int64_t*>queries._storage.data,
            count,
            p,
            f,
            output,
            n,
            pstep,
            fstep,
            left_value,
            right_value,
        )
    else:
        _interp_queries(
            queries, <unsigned char*>queries._storage.data,
            count,
            p,
            f,
            output,
            n,
            pstep,
            fstep,
            left_value,
            right_value,
        )
    if fesetexceptflag(&saved_errors, error_mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    return _scalar_result(result, _is_scalar_input(x))


@cython.cdivision(True)
cdef object _sort_axis(
    object value, object axis, object kind, bint return_indices, bint descending=False
):
    cdef nvarray a = _as_array(value), result, indices
    cdef Py_ssize_t ax, n, size, rows, row, j, k, linear, coord, source, target, original
    cdef Py_ssize_t width, source_step, target_step
    cdef int direction, storage_kind
    cdef bint integer_values, boolean_values
    cdef int64_t *positions = NULL
    cdef int64_t *integer_source
    cdef int64_t *integer_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    cdef double *float_source
    cdef double *float_target
    cdef const char *source_bytes
    cdef char *target_bytes
    cdef nvarray_sort_scratch scratch
    if kind is not None and kind not in ("mergesort", "stable"):
        raise ValueError("unsupported sort kind")
    if axis is None:
        a = a.ravel()
        ax = 0
    else:
        if _is_scalar_input(value):
            raise ValueError("sorting requires an array of at least one dimension")
        if a._ndim == 1 and type(axis) is int and axis in (0, -1):
            ax = 0
        else:
            ax = _axis_index(axis, a._ndim)
    n = a._dims[ax]
    result = _new_array(a._shape, INT if return_indices else a._storage.kind, False)
    if not n:
        return result
    size = _array_size(a)
    rows = size // n
    if not rows:
        return result
    storage_kind = a._storage.kind
    width = _itemsize(storage_kind)
    source_step = a._steps[ax]
    target_step = result._steps[ax]
    integer_values = not return_indices and storage_kind == INT and n >= 32
    boolean_values = not return_indices and storage_kind == BOOL and n > 16
    if a._ndim == 1:
        if (
            not descending
            and not return_indices
            and n >= 32
            and a._storage.kind != BOOL
            and (a._steps[0] == 1 or a._steps[0] == -1)
        ):
            direction = nvarray_sort_direction(
                <char*>a._storage.data + a._offset * width,
                a._steps[0],
                n,
                a._storage.kind,
            )
            if direction == a._steps[0]:
                source = a._offset if direction == 1 else a._offset - n + 1
                memcpy(
                    result._storage.data, <char*>a._storage.data + source * width,
                    n * width,
                )
                return result
            if (
                a._storage.kind == FLOAT
                and a._steps[0] == 1
                and nvarray_sort_float_values(
                    <double*>a._storage.data + a._offset, <double*>result._storage.data,
                    n,
                )
            ):
                return result
        if integer_values:
            nvarray_sort_integer_values(
                <int64_t*>a._storage.data + a._offset,
                source_step,
                n, <int64_t*>result._storage.data,
                1,
                NULL,
                descending,
                scratch,
            )
            return result
        if boolean_values:
            nvarray_sort_boolean_values(
                <unsigned char*>a._storage.data + a._offset,
                source_step,
                n, <unsigned char*>result._storage.data,
                1,
                descending,
            )
            return result
        if return_indices:
            positions = <int64_t*>result._storage.data
            if (
                n >= 128
                and a._storage.kind == FLOAT
                and a._steps[0] == 1
                and nvarray_argsort_float_values(
                    <double*>a._storage.data + a._offset, positions, n, descending
                )
            ):
                return result
        else:
            indices = _new_array((n,), INT, False)
            positions = <int64_t*>indices._storage.data
        nvarray_sort_indices(
            <char*>a._storage.data + a._offset * width,
            a._steps[0],
            n,
            a._storage.kind,
            positions,
            descending,
            scratch,
            NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t),
        )
        if return_indices:
            return result
        if a._storage.kind == FLOAT:
            float_source = <double*>a._storage.data + a._offset
            float_target = <double*>result._storage.data
            for k in range(n):
                float_target[k] = float_source[positions[k] * a._steps[0]]
        elif a._storage.kind == INT:
            integer_source = <int64_t*>a._storage.data + a._offset
            integer_target = <int64_t*>result._storage.data
            for k in range(n):
                integer_target[k] = integer_source[positions[k] * a._steps[0]]
        else:
            bool_source = <unsigned char*>a._storage.data + a._offset
            bool_target = <unsigned char*>result._storage.data
            for k in range(n):
                bool_target[k] = bool_source[positions[k] * a._steps[0]] != 0
        return result
    if a._ndim == 2 and ax == 0 and storage_kind != BOOL and 16 <= n <= 256:
        source_bytes = <char*>a._storage.data + a._offset * width
        target_bytes = <char*>result._storage.data
        if (
            n == 16
            and not descending
            and (storage_kind == INT or (NVARRAY_IEEE_BINARY64 and sizeof(double) == 8))
            and nvarray_sort16_columns(
                source_bytes,
                target_bytes,
                rows,
                source_step,
                a._steps[1],
                storage_kind,
                return_indices,
            )
        ):
            return result
        if nvarray_sort_columns(
            source_bytes,
            target_bytes,
            n,
            rows,
            source_step,
            a._steps[1],
            0,
            rows,
            storage_kind,
            return_indices,
            descending,
            NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t),
        ):
            return result
    if a._ndim == 2 and ax == 1 and n <= 16:
        if not NVARRAY_COMMON_KERNELS and n == 3 and a._storage.kind == FLOAT:
            nvarray_sort_float_triplets(
                <double*>a._storage.data + a._offset,
                result._storage.data,
                rows,
                a._steps[0],
                a._steps[1],
                descending,
                return_indices,
            )
            return result
        indices = _new_array((n,), INT, False)
        positions = <int64_t*>indices._storage.data
        for row in range(rows):
            source = a._offset + row * a._steps[0]
            target = row * n
            nvarray_small_sort_indices(
                <char*>a._storage.data + source * width,
                a._steps[1],
                n,
                a._storage.kind,
                positions,
                descending,
            )
            if return_indices:
                memcpy(
                    <int64_t*>result._storage.data + target,
                    positions,
                    n * sizeof(int64_t),
                )
            elif a._storage.kind == FLOAT:
                for k in range(n):
                    (<double*>result._storage.data)[target + k] = (
                        <double*>a._storage.data
                    )[source + positions[k] * a._steps[1]]
            elif a._storage.kind == INT:
                for k in range(n):
                    (<int64_t*>result._storage.data)[target + k] = (
                        <int64_t*>a._storage.data
                    )[source + positions[k] * a._steps[1]]
            else:
                for k in range(n):
                    (<unsigned char*>result._storage.data)[target + k] = (
                        <unsigned char*>a._storage.data
                    )[source + positions[k] * a._steps[1]] != 0
        return result
    if not boolean_values and (not integer_values or target_step != 1):
        indices = _new_array((n,), INT, False)
        positions = <int64_t*>indices._storage.data
    for row in range(rows):
        linear = row
        source = a._offset
        target = 0
        for j in range(a._ndim - 1, -1, -1):
            if j == ax:
                continue
            coord = linear % a._dims[j]
            linear //= a._dims[j]
            source += coord * a._steps[j]
            target += coord * result._steps[j]
        source_bytes = <char*>a._storage.data + source * width
        if integer_values:
            nvarray_sort_integer_values(
                <const int64_t*>source_bytes,
                source_step,
                n, <int64_t*>result._storage.data + target,
                target_step,
                positions,
                descending,
                scratch,
            )
        elif boolean_values:
            nvarray_sort_boolean_values(
                <const unsigned char*>source_bytes,
                source_step,
                n, <unsigned char*>result._storage.data + target,
                target_step,
                descending,
            )
        else:
            nvarray_sort_indices(
                source_bytes,
                source_step,
                n,
                storage_kind,
                positions,
                descending,
                scratch,
                NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t),
            )
            if return_indices:
                integer_target = <int64_t*>result._storage.data + target
                for k in range(n):
                    integer_target[k * target_step] = positions[k]
            elif storage_kind == BOOL:
                bool_target = <unsigned char*>result._storage.data + target
                for k in range(n):
                    bool_target[k * target_step] = (
                        source_bytes[positions[k] * source_step] != 0
                    )
            else:
                target_bytes = <char*>result._storage.data + target * width
                for k in range(n):
                    original = <Py_ssize_t>positions[k]
                    memcpy(
                        target_bytes + k * target_step * width,
                        source_bytes + original * source_step * width,
                        sizeof(int64_t),
                    )
    return result


def sort(value, axis=-1, kind=None, *, descending=False):
    """Return a stably sorted copy.

    `kind` may be `stable` or `mergesort`. `descending=True` reverses
    value order (NaNs first), preserving the input order of ties.
    """
    return _sort_axis(value, axis, kind, False, descending)


def argsort(value, axis=-1, kind=None, *, descending=False):
    """Return stable sorting indices.

    `kind` may be `stable` or `mergesort`. `descending=True` reverses
    value order (NaNs first), preserving the input order of ties.
    """
    return _sort_axis(value, axis, kind, True, descending)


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


cdef nvarray _unique_flat(nvarray a):
    cdef Py_ssize_t i, count = 0, size = _array_size(a)
    cdef int kind = a._storage.kind
    cdef nvarray work, result
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef double x, first_zero = 0.0
    cdef bint sorted_input = True, seen_zero = False
    cdef bint seen_false = False, seen_true = False
    if kind == BOOL:
        for i in range(size):
            if _read_int(a._storage, a._linear_offset(i)):
                seen_true = True
            else:
                seen_false = True
            if seen_false and seen_true:
                break
        count = seen_false + seen_true
        result = _new_array((count,), BOOL, False)
        bools = <unsigned char*>result._storage.data
        if seen_false:
            bools[0] = 0
        if seen_true:
            bools[count - 1] = 1
        return result
    work = _new_array((size,), kind, False)
    if size == 0:
        return work
    if _is_contiguous(a):
        memcpy(
            work._storage.data, <char*>a._storage.data + a._offset * _itemsize(kind),
            size * _itemsize(kind),
        )
    else:
        _copy_strided_to_contiguous(a, <char*>work._storage.data, size, _itemsize(kind))
    if kind == FLOAT:
        floats = <double*>work._storage.data
        for i in range(size):
            x = floats[i]
            if c_isnan(x):
                raise NotImplementedError("unique with NaN values is not yet supported")
            if x == 0 and not seen_zero:
                first_zero = x
                seen_zero = True
            if i and x < floats[i - 1]:
                sorted_input = False
        if not sorted_input:
            cpp_sort(floats, floats + size)
            count = cpp_unique(floats, floats + size) - floats
            if seen_zero:
                # Sorting need not preserve which signed zero appeared first.
                for i in range(count):
                    if floats[i] == 0:
                        floats[i] = first_zero
                        break
            result = _new_array((count,), FLOAT, False)
            memcpy(result._storage.data, floats, count * sizeof(double))
            return result
        for i in range(size):
            x = floats[i]
            if count == 0 or x != floats[count - 1]:
                floats[count] = first_zero if x == 0 else x
                count += 1
    else:
        ints = <int64_t*>work._storage.data
        for i in range(1, size):
            if ints[i] < ints[i - 1]:
                sorted_input = False
                break
        if not sorted_input:
            cpp_sort(ints, ints + size)
            count = cpp_unique(ints, ints + size) - ints
            result = _new_array((count,), INT, False)
            memcpy(result._storage.data, ints, count * sizeof(int64_t))
            return result
        for i in range(size):
            if count == 0 or ints[i] != ints[count - 1]:
                ints[count] = ints[i]
                count += 1
    result = _new_array((count,), kind, False)
    memcpy(result._storage.data, work._storage.data, count * _itemsize(kind))
    return result


cdef tuple _unique_vector_inverse(nvarray a):
    cdef Py_ssize_t n = a._dims[0], i, position, offset, count = 0
    cdef int kind = a._storage.kind
    cdef nvarray indices, result, inverse = None
    cdef int64_t *order
    cdef int64_t *inverse_data
    cdef int64_t integer, previous_integer = 0
    cdef double value, previous_value = 0
    cdef double bounded[64]
    if kind == FLOAT and n >= 128:
        inverse = _new_array((n,), INT, False)
        count = nvarray_unique_float_inverse(
            <double*>a._storage.data + a._offset,
            a._steps[0],
            n,
            bounded, <int64_t*>inverse._storage.data,
        )
        if count:
            result = _new_array((count,), FLOAT, False)
            memcpy(result._storage.data, bounded, count * sizeof(double))
            return result, inverse
    indices = _sort_axis(a, -1, None, True)
    order = <int64_t*>indices._storage.data
    for i in range(n):
        offset = a._offset + <Py_ssize_t>order[i] * a._steps[0]
        if kind == FLOAT:
            value = _read_double(a._storage, offset)
            if c_isnan(value):
                raise NotImplementedError("unique with NaN values is not yet supported")
            if i == 0 or value != previous_value:
                count += 1
                previous_value = value
        else:
            integer = _read_int(a._storage, offset)
            if i == 0 or integer != previous_integer:
                count += 1
                previous_integer = integer
    result = _new_array((count,), kind, False)
    if inverse is None:
        inverse = _new_array((n,), INT, False)
    inverse_data = <int64_t*>inverse._storage.data
    count = 0
    for i in range(n):
        position = <Py_ssize_t>order[i]
        offset = a._offset + position * a._steps[0]
        if kind == FLOAT:
            value = _read_double(a._storage, offset)
            if i == 0 or value != previous_value:
                _write_double(result._storage, count, value)
                previous_value = value
                count += 1
        else:
            integer = _read_int(a._storage, offset)
            if i == 0 or integer != previous_integer:
                _write_int(result._storage, count, integer)
                previous_integer = integer
                count += 1
        inverse_data[position] = count - 1
    return result, inverse


cdef Py_ssize_t _mark_unique_row_groups(
    const _numeric_input *source,
    Py_ssize_t row_step,
    Py_ssize_t col_step,
    Py_ssize_t rows,
    Py_ssize_t cols,
    int64_t *order,
) noexcept:
    cdef Py_ssize_t i, j, offset, column, count = 1
    cdef Py_ssize_t previous = <Py_ssize_t>order[0] * row_step
    # Negative indices encode the first position in each group.
    order[0] = -1 - order[0]
    for i in range(1, rows):
        offset = <Py_ssize_t>order[i] * row_step
        for j in range(cols):
            column = j * col_step
            if _numeric_value(source[offset + column]) != _numeric_value(
                source[previous + column]
            ):
                order[i] = -1 - order[i]
                count += 1
                break
        previous = offset
    return count


cdef object _unique_matrix_axis0(
    nvarray a,
    bint return_index,
    bint return_inverse,
    bint return_counts,
    bint has_nan=False,
):
    cdef Py_ssize_t n = a._dims[0], width = a._dims[1], i, count = 0
    cdef Py_ssize_t position, offset, row_step = a._steps[0], col_step = a._steps[1]
    cdef int kind = a._storage.kind
    cdef nvarray indices = _new_array((n,), INT, False)
    cdef nvarray result, first = None, inverse = None, counts = None
    cdef int64_t *order = <int64_t*>indices._storage.data
    cdef int64_t *first_positions = NULL
    cdef int64_t *inverse_positions = NULL
    cdef int64_t *frequency = NULL
    cdef Py_ssize_t itemsize = _itemsize(kind)
    cdef const char *source
    cdef char *target
    cdef bint sorted_pairs = False
    cdef list outputs
    if n:
        source = <const char*>a._storage.data + a._offset * _itemsize(kind)
        if kind != BOOL and width == 2 and n >= 64:
            sorted_pairs = nvarray_bucket_sort_pairs(
                source, row_step, col_step, n, kind, has_nan, order
            )
            if not sorted_pairs and has_nan:
                sorted_pairs = nvarray_sort_float_pairs(
                    <const double*>source, row_step, col_step, n, order
                )
        if not sorted_pairs:
            nvarray_sort_rows(source, row_step, col_step, n, width, kind, order)
        if kind == FLOAT:
            count = _mark_unique_row_groups(
                <const double*>source, row_step, col_step, n, width, order
            )
        elif kind == INT:
            count = _mark_unique_row_groups(
                <const int64_t*>source, row_step, col_step, n, width, order
            )
        else:
            count = _mark_unique_row_groups(
                <const unsigned char*>source, row_step, col_step, n, width, order
            )
    result = _new_array((count, width), kind, False)
    if return_index:
        first = _new_array((count,), INT, False)
        first_positions = <int64_t*>first._storage.data
    if return_inverse:
        inverse = _new_array((n,), INT, False)
        inverse_positions = <int64_t*>inverse._storage.data
    if return_counts:
        counts = _new_array((count,), INT)
        frequency = <int64_t*>counts._storage.data
    target = <char*>result._storage.data
    count = 0
    for i in range(n):
        position = <Py_ssize_t>order[i]
        if position < 0:
            position = -1 - position
            offset = a._offset + position * row_step
            if width:
                _copy_normalized_span(
                    <char*>a._storage.data + offset * itemsize,
                    target,
                    width,
                    col_step,
                    itemsize,
                )
                target += width * itemsize
            if return_index:
                first_positions[count] = position
            count += 1
        if return_inverse:
            inverse_positions[position] = count - 1
        if return_counts:
            frequency[count - 1] += 1
    outputs = [result]
    if return_index:
        outputs.append(first)
    if return_inverse:
        outputs.append(inverse)
    if return_counts:
        outputs.append(counts)
    return tuple(outputs) if len(outputs) > 1 else result


cdef tuple _unique_vector_counts(nvarray a):
    cdef int64_t histogram[64]
    cdef Py_ssize_t needed, distinct = 0, bucket, at = 0
    cdef nvarray values_result, counts_result
    if (
        a._storage.kind == INT
        and a._steps[0] == 1
        and nvarray_count_small_bins(
            <int64_t*>a._storage.data + a._offset,
            a._dims[0],
            histogram,
            &needed,
        )
    ):
        for bucket in range(needed):
            distinct += histogram[bucket] != 0
        values_result = _new_vector((distinct,), distinct, INT, False)
        counts_result = _new_vector(values_result._shape, distinct, INT, False)
        for bucket in range(needed):
            if histogram[bucket]:
                (<int64_t*>values_result._storage.data)[at] = bucket
                (<int64_t*>counts_result._storage.data)[at] = histogram[bucket]
                at += 1
        return values_result, counts_result
    cdef Py_ssize_t n = a._dims[0], i, count = 0, offset
    cdef int kind = a._storage.kind
    cdef nvarray work = _new_array((n,), kind, False), result, counts
    cdef double *floats = <double*>work._storage.data
    cdef int64_t *ints = <int64_t*>work._storage.data
    cdef unsigned char *bools = <unsigned char*>work._storage.data
    cdef int64_t *target
    cdef double x, first_zero = 0
    cdef bint seen_zero = False, new_value
    for i in range(n):
        offset = a._offset + i * a._steps[0]
        if kind == FLOAT:
            x = _read_double(a._storage, offset)
            if c_isnan(x):
                raise NotImplementedError("unique with NaN values is not yet supported")
            if x == 0 and not seen_zero:
                first_zero, seen_zero = x, True
            floats[i] = x
        elif kind == INT:
            ints[i] = _read_int(a._storage, offset)
        else:
            bools[i] = _read_int(a._storage, offset) != 0
    if n:
        if kind == FLOAT:
            cpp_sort(floats, floats + n)
        elif kind == INT:
            cpp_sort(ints, ints + n)
        else:
            cpp_sort(bools, bools + n)
    for i in range(n):
        if kind == FLOAT:
            new_value = i == 0 or floats[i] != floats[i - 1]
        elif kind == INT:
            new_value = i == 0 or ints[i] != ints[i - 1]
        else:
            new_value = i == 0 or bools[i] != bools[i - 1]
        count += new_value
    result = _new_array((count,), kind, False)
    counts = _new_array((count,), INT, False)
    target = <int64_t*>counts._storage.data
    count = 0
    for i in range(n):
        if kind == FLOAT:
            new_value = i == 0 or floats[i] != floats[i - 1]
        elif kind == INT:
            new_value = i == 0 or ints[i] != ints[i - 1]
        else:
            new_value = i == 0 or bools[i] != bools[i - 1]
        if new_value:
            if kind == FLOAT:
                _write_double(
                    result._storage, count, first_zero if floats[i] == 0 else floats[i]
                )
            elif kind == INT:
                _write_int(result._storage, count, ints[i])
            else:
                _write_int(result._storage, count, bools[i])
            target[count] = 0
            count += 1
        target[count - 1] += 1
    return result, counts


cdef Py_ssize_t _mark_unique_vector_groups(
    const _numeric_input *source,
    Py_ssize_t step,
    Py_ssize_t size,
    int64_t *order,
    bint equal_nan,
) noexcept:
    cdef Py_ssize_t i, count = 0
    cdef _numeric_input value, previous = 0
    cdef bint new_value
    for i in range(size):
        value = _numeric_value(source[order[i] * step])
        new_value = i == 0 or value != previous
        if _numeric_input is double:
            if i and new_value and equal_nan and c_isnan(value) and c_isnan(previous):
                new_value = False
        if new_value:
            previous = value
            order[i] = -1 - order[i]
            count += 1
    return count


cdef tuple _unique_vector_options(
    nvarray a,
    bint return_index,
    bint return_inverse,
    bint return_counts,
    bint equal_nan=True,
):
    cdef Py_ssize_t n = a._dims[0], i, position, count, step = a._steps[0]
    cdef int kind = a._storage.kind
    cdef nvarray indices = _sort_axis(a, -1, None, True)
    cdef nvarray result, first = None, inverse = None, counts = None
    cdef int64_t *order = <int64_t*>indices._storage.data
    cdef Py_ssize_t width = _itemsize(kind)
    cdef char *source = <char*>a._storage.data + a._offset * width
    cdef char *target
    cdef int64_t *first_positions = NULL
    cdef int64_t *inverse_positions = NULL
    cdef int64_t *frequency = NULL
    cdef list outputs
    if kind == FLOAT:
        count = _mark_unique_vector_groups(
            <const double*>source, step, n, order, equal_nan
        )
    elif kind == INT:
        count = _mark_unique_vector_groups(
            <const int64_t*>source, step, n, order, equal_nan
        )
    else:
        count = _mark_unique_vector_groups(
            <const unsigned char*>source, step, n, order, equal_nan
        )
    result = _new_array((count,), kind, False)
    target = <char*>result._storage.data
    if return_index:
        first = _new_array((count,), INT, False)
        first_positions = <int64_t*>first._storage.data
    if return_inverse:
        inverse = _new_array((n,), INT, False)
        inverse_positions = <int64_t*>inverse._storage.data
    if return_counts:
        counts = _new_array((count,), INT)
        frequency = <int64_t*>counts._storage.data
    count = 0
    for i in range(n):
        position = <Py_ssize_t>order[i]
        if position < 0:
            position = -1 - position
            if width == 8:
                memcpy(target + count * 8, source + position * step * 8, 8)
            else:
                target[count] = source[position * step] != 0
            if return_index:
                first_positions[count] = position
            count += 1
        if return_inverse:
            inverse_positions[position] = count - 1
        if return_counts:
            frequency[count - 1] += 1
    outputs = [result]
    if return_index:
        outputs.append(first)
    if return_inverse:
        outputs.append(inverse)
    if return_counts:
        outputs.append(counts)
    return tuple(outputs)


cdef object _unique_float_nan_values(nvarray a, bint equal_nan, bint return_counts):
    cdef Py_ssize_t n = a._dims[0], finite = 0, nan_count = 0, groups = 0, i, group = -1
    cdef nvarray work = _new_array((n,), FLOAT, False), result, counts = None
    cdef double *data = <double*>a._storage.data + a._offset
    cdef double *values = <double*>work._storage.data
    cdef double *target
    cdef int64_t *frequency = NULL
    cdef double value, first_zero = 0, first_nan = 0
    cdef bint seen_zero = False
    for i in range(n):
        value = data[i * a._steps[0]]
        if c_isnan(value):
            if nan_count == 0:
                first_nan = value
            nan_count += 1
        else:
            if value == 0 and not seen_zero:
                first_zero, seen_zero = value, True
            values[finite] = value
            finite += 1
    if finite:
        cpp_sort(values, values + finite)
    for i in range(finite):
        groups += i == 0 or values[i] != values[i - 1]
    result = _new_array((groups + (1 if equal_nan else nan_count),), FLOAT, False)
    target = <double*>result._storage.data
    if return_counts:
        counts = _new_array(result._shape, INT, False)
        frequency = <int64_t*>counts._storage.data
    for i in range(finite):
        if i == 0 or values[i] != values[i - 1]:
            group += 1
            target[group] = first_zero if values[i] == 0 else values[i]
            if return_counts:
                frequency[group] = 0
        if return_counts:
            frequency[group] += 1
    if equal_nan:
        target[groups] = first_nan
        if return_counts:
            frequency[groups] = nan_count
    else:
        for i in range(n):
            value = data[i * a._steps[0]]
            if c_isnan(value):
                target[groups] = value
                if return_counts:
                    frequency[groups] = 1
                groups += 1
    return (result, counts) if return_counts else result


cdef object _unique_axis0_rows(
    nvarray a,
    bint return_index,
    bint return_inverse,
    bint return_counts,
    bint has_nan,
):
    cdef nvarray matrix = a, values
    cdef Py_ssize_t width
    cdef object output
    if a._ndim > 2:
        width = _shape_size(a._shape[1:])
        if not _is_contiguous(a):
            matrix = _copy_array(a)
        matrix = _view(matrix, (a._dims[0], width), (width, 1), matrix._offset)
    output = _unique_matrix_axis0(
        matrix, return_index, return_inverse, return_counts, has_nan
    )
    if a._ndim == 2:
        return output
    if isinstance(output, tuple):
        values = output[0]
        return (values.reshape((values._dims[0],) + a._shape[1:]),) + output[1:]
    values = output
    return values.reshape((values._dims[0],) + a._shape[1:])


cdef object _unique_with_nan(
    nvarray a,
    bint return_index,
    bint return_inverse,
    bint return_counts,
    object axis,
    bint equal_nan,
):
    cdef nvarray flat
    cdef list outputs
    cdef Py_ssize_t inverse_position = 1 + return_index
    if axis is None or (axis == 0 and a._ndim == 1):
        flat = a if a._ndim == 1 else a.ravel()
        if not return_index and not return_inverse:
            return _unique_float_nan_values(flat, equal_nan, return_counts)
        outputs = list(
            _unique_vector_options(
                flat, return_index, return_inverse, return_counts, equal_nan
            )
        )
        if return_inverse and axis is None and a._ndim > 1:
            outputs[inverse_position] = outputs[inverse_position].reshape(a._shape)
    elif axis == 0:
        return _unique_axis0_rows(a, return_index, return_inverse, return_counts, True)
    else:
        raise NotImplementedError("unique supports axis=None or axis=0")
    return tuple(outputs) if len(outputs) > 1 else outputs[0]


cdef bint _unique_has_nan(nvarray a) noexcept:
    cdef Py_ssize_t i, size = _array_size(a)
    cdef double *data = <double*>a._storage.data + a._offset
    if _is_contiguous(a):
        return _contains_nan(data, size)
    if a._ndim == 1:
        for i in range(size):
            if c_isnan(data[i * a._steps[0]]):
                return True
    else:
        for i in range(size):
            if c_isnan(_read_double(a._storage, a._linear_offset(i))):
                return True
    return False


cdef inline uint64_t _finite_float_order_key(const double *source) noexcept:
    cdef uint64_t sign = <uint64_t>0x8000000000000000
    cdef uint64_t normal = <uint64_t>0x0010000000000000
    cdef uint64_t infinity = <uint64_t>0x7FF0000000000000
    cdef uint64_t bits, magnitude
    memcpy(&bits, source, sizeof(bits))
    magnitude = bits & ~sign
    if magnitude == 0:
        return sign
    if magnitude - normal >= infinity - normal:
        # Keep NaNs, infinities and subnormal comparisons on the original path.
        return 0
    return ~bits if bits & sign else bits | sign


cdef bint _strict_finite_float_order(const double *source, Py_ssize_t size) noexcept:
    cdef uint64_t previous = _finite_float_order_key(source)
    cdef uint64_t following = _finite_float_order_key(source + size - 1)
    cdef uint64_t left, right
    cdef Py_ssize_t i, midpoint = size // 2
    if not previous or not following or previous >= following:
        return False
    # Check from both ends so late inversions also exit without scanning the vector.
    for i in range(1, midpoint):
        left = _finite_float_order_key(source + i)
        right = _finite_float_order_key(source + size - 1 - i)
        if left <= previous or right == 0 or right >= following:
            return False
        previous, following = left, right
    if size & 1:
        left = _finite_float_order_key(source + midpoint)
        return previous < left < following
    return previous < following


cdef extern from *:
    """
    static Py_ssize_t nvarray_unique_float_period(const double *source, Py_ssize_t size) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        const Py_ssize_t period = nvarray_candidate_period(source, size, 64);
        if (period && !memcmp(source, source + period, (size - period) * sizeof(double)))
            return period;
    #endif
        return 0;
    }
    """
    Py_ssize_t nvarray_unique_float_period(
        const double *source, Py_ssize_t size
    ) noexcept


def unique(
    value,
    return_inverse=False,
    axis=None,
    *,
    return_index=False,
    return_counts=False,
    equal_nan=True,
):
    """Find sorted unique values and their indices.

    Return sorted unique values and optional indices, inverse indices and counts.

    `axis` may be None or 0. With axis=None, equal_nan=True combines
    repeated NaNs; False keeps them distinct. Rows containing NaNs remain
    distinct when axis=0, matching NumPy.
    """
    cdef nvarray a = _as_array(value)
    cdef nvarray result, flat
    cdef list outputs
    cdef Py_ssize_t i, length, period
    cdef double *source
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and a._ndim == 1
        and a._storage.kind == FLOAT
        and a._steps[0] == 1
        and axis is None
        and return_inverse is False
        and return_index is False
        and return_counts is False
    ):
        length = a._dims[0]
        if length >= 64:
            source = <double*>a._storage.data + a._offset
            if _strict_finite_float_order(source, length):
                result = _new_vector(a._shape, length, FLOAT, False)
                memcpy(result._storage.data, source, length * sizeof(double))
                return result
            if length >= 256:
                period = nvarray_unique_float_period(source, length)
                if period:
                    for i in range(period):
                        if not _finite_float_order_key(source + i):
                            break
                    else:
                        # The first period includes every distinct value and
                        # preserves the sign of the first zero occurrence.
                        return _unique_flat(_view(a, (period,), (1,), a._offset))
    if a._storage.kind == FLOAT and _unique_has_nan(a):
        return _unique_with_nan(
            a, return_index, return_inverse, return_counts, axis, equal_nan
        )
    if (
        axis is None
        and return_inverse is False
        and not return_index
        and not return_counts
    ):
        return _unique_flat(a)
    if (
        axis is None
        and return_inverse is True
        and not return_index
        and not return_counts
        and a._ndim == 1
    ):
        return _unique_vector_inverse(a)
    if (
        axis is None
        and a._ndim == 1
        and return_counts
        and not return_index
        and not return_inverse
    ):
        return _unique_vector_counts(a)
    if axis is None and a._ndim == 1 and (return_index or return_counts):
        return _unique_vector_options(a, return_index, return_inverse, return_counts)
    if axis == 0 and a._ndim > 1:
        return _unique_axis0_rows(a, return_index, return_inverse, return_counts, False)
    if axis is not None and axis != 0:
        raise NotImplementedError("unique supports axis=None or axis=0")
    if a._ndim == 1:
        flat = a
    elif _is_contiguous(a):
        flat = _view(a, (_array_size(a),), (1,), a._offset)
    else:
        flat = _copy_array(a, True)
    outputs = list(
        _unique_vector_options(flat, return_index, return_inverse, return_counts)
    )
    if return_inverse and a._ndim > 1:
        i = 1 + bool(return_index)
        outputs[i] = outputs[i].reshape(a._shape)
    return tuple(outputs) if len(outputs) > 1 else outputs[0]


@cython.cdivision(True)
cdef double _determinant_lu(
    double *work, Py_ssize_t n, bint *invalid, bint *overflow
) noexcept:
    cdef Py_ssize_t i, j, k, pivot_row
    cdef double pivot, candidate, factor, temp, mantissa = 1.0
    cdef uint64_t bits, magnitude
    cdef Py_ssize_t exponent = 0
    cdef int part, adjustment
    cdef int sign = 1
    cdef bint infinite = False, triangular = False
    if n >= 16 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        triangular = True
        for i in range(n):
            for j in range(n):
                memcpy(&bits, work + i * n + j, sizeof(bits))
                magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
                if (
                    magnitude >= <uint64_t>0x7FF0000000000000
                    or (magnitude != 0 and magnitude < <uint64_t>0x0010000000000000)
                    or (j < i and magnitude != 0)
                    or (j == i and magnitude == 0)
                ):
                    triangular = False
                    break
            if not triangular:
                break
    if not triangular:
        for i in range(n * n):
            if c_isnan(work[i]):
                invalid[0] = True
                return NAN
    for k in range(n):
        if not triangular:
            pivot_row = k
            pivot = c_fabs(work[k * n + k])
            for i in range(k + 1, n):
                candidate = c_fabs(work[i * n + k])
                if candidate > pivot:
                    pivot = candidate
                    pivot_row = i
            if c_isnan(pivot):
                invalid[0] = True
                return NAN
            if pivot == 0:
                return 0.0
            if pivot_row != k:
                for j in range(n):
                    temp = work[k * n + j]
                    work[k * n + j] = work[pivot_row * n + j]
                    work[pivot_row * n + j] = temp
                sign = -sign
        pivot = work[k * n + k]
        if pivot < 0:
            sign = -sign
        if c_isinf(pivot):
            infinite = True
        else:
            factor = frexp(c_fabs(pivot), &part)
            mantissa *= factor
            mantissa = frexp(mantissa, &adjustment)
            exponent += part + adjustment
        if triangular:
            continue
        for i in range(k + 1, n):
            factor = work[i * n + k] / pivot
            for j in range(k + 1, n):
                work[i * n + j] -= factor * work[k * n + j]
                if c_isnan(work[i * n + j]):
                    invalid[0] = True
                    return NAN
    if infinite:
        return c_copysign(INFINITY, <double>sign)
    if exponent > 1100:
        overflow[0] = True
        return c_copysign(INFINITY, <double>sign)
    if exponent < -1200:
        return c_copysign(0.0, <double>sign)
    return ldexp(sign * mantissa, <int>exponent)

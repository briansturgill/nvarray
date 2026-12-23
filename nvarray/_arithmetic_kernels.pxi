@cython.cdivision(True)
cdef inline int64_t _floor_divide_int(int64_t left, int64_t right) noexcept:
    cdef int64_t quotient = left / right
    if ((left < 0) != (right < 0)) and left % right != 0:
        quotient -= 1
    return quotient


cdef inline bint _floor_divide_by_power_of_two(
    const int64_t *left,
    int64_t divisor,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t out_step,
    bint *overflow,
) noexcept:
    cdef Py_ssize_t i, shift = 0
    cdef int64_t x, y = divisor
    cdef uint64_t magnitude, quotient, mask
    magnitude = <uint64_t>y if y >= 0 else <uint64_t>0 - <uint64_t>y
    if magnitude and (magnitude & (magnitude - 1)) == 0:
        while magnitude >> shift != 1:
            shift += 1
        if shift == 0:
            if y > 0:
                for i in range(size):
                    out[i * out_step] = left[i * left_step]
            else:
                for i in range(size):
                    x = left[i * left_step]
                    out[i * out_step] = <int64_t>(<uint64_t>0 - <uint64_t>x)
                    overflow[0] |= x == INT64_MIN
            return True
        mask = magnitude - 1
        if y > 0:
            for i in range(size):
                x = left[i * left_step]
                out[i * out_step] = <int64_t>(
                    <uint64_t>x >> shift if x >= 0 else ~((~<uint64_t>x) >> shift)
                )
        else:
            for i in range(size):
                x = left[i * left_step]
                quotient = (
                    <uint64_t>x >> shift if x >= 0 else ~((~<uint64_t>x) >> shift)
                )
                out[i * out_step] = <int64_t>(~quotient + ((<uint64_t>x & mask) == 0))
        return True
    return False


cdef void _contiguous_floor_divide_int(
    const int64_t *left,
    const int64_t *right,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
    bint *divide_by_zero,
    bint *overflow,
) noexcept:
    cdef Py_ssize_t i, slot, repeats, period, compute = size, start = 0
    cdef int64_t x, y
    cdef int64_t keys[32]
    cdef int64_t values[32]
    cdef unsigned char valid[32]
    cdef uint64_t mask, sampled
    if (
        left_step == 0
        and size >= 128
        and nvarray_reflected_divide_small(
            left[0], right, out, NULL, 1, size, 0, right_step
        )
    ):
        return
    if left_step == 0 and size >= 64 and (right_step == 1 or right_step == -1):
        sampled = 0
        repeats = 0
        for i in range(8):
            y = right[i * right_step]
            slot = <Py_ssize_t>(<uint64_t>y & 31)
            mask = (<uint64_t>1) << slot
            if sampled & mask and keys[slot] == y:
                repeats += 1
            keys[slot] = y
            sampled |= mask
        if repeats >= 2:
            memset(valid, 0, sizeof(valid))
            x = left[0]
            for i in range(size):
                y = right[i * right_step]
                slot = <Py_ssize_t>(<uint64_t>y & 31)
                if valid[slot] and keys[slot] == y:
                    out[i] = values[slot]
                else:
                    if y == 0:
                        out[i] = 0
                        divide_by_zero[0] = True
                    elif x == INT64_MIN and y == -1:
                        out[i] = x
                        overflow[0] = True
                    else:
                        out[i] = _floor_divide_int(x, y)
                    keys[slot] = y
                    values[slot] = out[i]
                    valid[slot] = 1
            return
    if right_step == 0 and _floor_divide_by_power_of_two(
        left, right[0], out, size, left_step, 1, overflow
    ):
        return
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC)
        and size >= 512
        and left_step == right_step == 1
    ):
        period = nvarray_int64_pair_period_with_suffix(left, right, size, 32)
        if period:
            compute = period
    start = nvarray_int_divmod(left, right, out, NULL, compute, left_step, right_step)
    for i in range(start, compute):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 1:
            out[i] = x
        elif y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = x
            overflow[0] = True
        else:
            out[i] = _floor_divide_int(x, y)
    _repeat_int64_prefix(out, compute, size)


cdef inline bint _divmod_less_than_zero(double value) noexcept:
    cdef uint64_t bits, magnitude
    if NVARRAY_MSVC_ARM64:
        memcpy(&bits, &value, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        if magnitude == 0:
            return False
        if <uint64_t>0x0010000000000000 <= magnitude <= <uint64_t>0x7FF0000000000000:
            return bits >> 63
    return isless(value, 0.0)


cdef inline bint _divmod_round_up(double value) noexcept:
    cdef uint64_t bits, magnitude
    if NVARRAY_MSVC_ARM64:
        memcpy(&bits, &value, sizeof(bits))
        magnitude = bits & <uint64_t>0x7FFFFFFFFFFFFFFF
        if magnitude == 0:
            return False
        if <uint64_t>0x0010000000000000 <= magnitude <= <uint64_t>0x7FF0000000000000:
            return <int64_t>bits > <int64_t>0x3FE0000000000000
    return isgreater(value, 0.5)


cdef inline double _rounded_divmod_quotient(double quotient) noexcept:
    cdef double rounded = c_floor(quotient)
    cdef volatile double incremented
    if _divmod_round_up(quotient - rounded):
        rounded += 1.0
    elif (
        NVARRAY_DARWIN_ARM64
        and
        <uint64_t
        >0x4340000000000000
        <= _float_magnitude_bits(rounded)
        <
        <uint64_t
        >0x7FF0000000000000
    ):
        # The packed Apple binary-scale loop evaluates this increment even
        # when it selects the unincremented result. Retain the established
        # scalar inexact status under compilers that do not speculate it.
        incremented = rounded + 1.0
    return rounded


@cython.cdivision(True)
cdef inline double _floor_divide_float(double x, double y) noexcept:
    cdef double remainder, quotient
    if y == 0:
        return x / y
    remainder = fmod(x, y)
    quotient = (x - remainder) / y
    if remainder != 0 and _divmod_less_than_zero(remainder) != _divmod_less_than_zero(
        y
    ):
        quotient -= 1.0
    if quotient == 0:
        return c_copysign(0.0, x / y)
    return _rounded_divmod_quotient(quotient)


cdef extern from *:
    """
    #if !NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__GLIBC__) && defined(__x86_64__)
    #define NVARRAY_GLIBC_SCALE_COLUMNS 1
    #else
    #define NVARRAY_GLIBC_SCALE_COLUMNS 0
    #endif
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && defined(__linux__) && defined(__GLIBC__)
    #define NVARRAY_GLIBC_ARM64_SCALE_COLUMNS 1
    #else
    #define NVARRAY_GLIBC_ARM64_SCALE_COLUMNS 0
    #endif
    #if NVARRAY_DARWIN_ARM64 || NVARRAY_GLIBC_SCALE_COLUMNS || NVARRAY_GLIBC_ARM64_SCALE_COLUMNS
    template<class Source, class Divisor, bool Remainder = false>
    static bool nvarray_binary_scale_columns_impl(
        const Source *source, const Divisor *divisors, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row,
        Py_ssize_t source_col, Py_ssize_t divisor_col, Py_ssize_t target_row,
        Py_ssize_t target_col) noexcept {
        double scale[16];
        if (columns > 16) return false;
        for (Py_ssize_t j = 0; j < columns; ++j) {
            const Divisor divisor = divisors[j * divisor_col];
            if (std::is_same<Divisor, double>::value) {
                uint64_t bits;
                memcpy(&bits, &divisor, sizeof(bits));
                if (bits < UINT64_C(0x3ff0000000000000) ||
                    bits > UINT64_C(0x43d0000000000000) ||
                    (bits & UINT64_C(0x000fffffffffffff))) return false;
            } else {
                const int64_t integer = static_cast<int64_t>(divisor);
                if (integer <= 0 || (integer & (integer - 1))) return false;
            }
            scale[j] = 1.0 / static_cast<double>(divisor);
        }

        constexpr uint64_t min_normal_input = UINT64_C(0x20b0000000000000);
        constexpr uint64_t max_normal_input = UINT64_C(0x7fefffffffffffff);
        const auto valid_row = [&](const Source *row) {
            unsigned outside = 0;
            for (Py_ssize_t j = 0; j < columns; ++j) {
                if (std::is_same<Source, double>::value) {
                    uint64_t bits;
                    memcpy(&bits, row + j * source_col, sizeof(bits));
                    const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
                    outside |= magnitude != 0 &&
                        magnitude - min_normal_input > max_normal_input - min_normal_input;
                } else {
                    constexpr int64_t exact = INT64_C(1) << 53;
                    const int64_t value = static_cast<int64_t>(row[j * source_col]);
                    outside |= value < -exact || value > exact;
                }
            }
            return !outside;
        };
        if (!valid_row(source + (rows - 1) * source_row)) return false;
        for (Py_ssize_t i = 0; i < rows - 1; ++i)
            if (!valid_row(source + i * source_row)) return false;

        // Scaling by powers of two is exact throughout the screened range.
        // The platform floor operations used here leave inexact untouched.
        for (Py_ssize_t i = 0; i < rows; ++i) {
            for (Py_ssize_t j = 0; j < columns; ++j) {
                const double value = source[i * source_row + j * source_col];
                const double quotient = nvarray_libm_floor(value * scale[j]);
                double result = quotient;
                if (Remainder) {
                    const double rest = value - quotient * static_cast<double>(divisors[j * divisor_col]);
                    result = rest == 0.0 ? 0.0 : rest;
                }
                target[i * target_row + j * target_col] = result;
            }
        }
        return true;
    }
    #endif

    #if defined(__GNUC__) || defined(__clang__)
    __attribute__((noinline))
    #endif
    static bool nvarray_binary_scale_columns(
        const void *source, const void *divisors, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row,
        Py_ssize_t source_col, Py_ssize_t divisor_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool float_source, bool remainder) noexcept {
    #if NVARRAY_GLIBC_ARM64_SCALE_COLUMNS
        if (float_source || remainder || !nvarray_arm64_libm::default_mode()) return false;
        return nvarray_binary_scale_columns_impl(
            static_cast<const int64_t *>(source), static_cast<const double *>(divisors),
            target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
    #else
    #if NVARRAY_GLIBC_SCALE_COLUMNS
        if (!float_source) {
            const uint32_t mask = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
            unsigned short control;
            __asm__ volatile ("fnstcw %0" : "=m"(control));
            if ((_mm_getcsr() & mask) != _MM_MASK_MASK || (control & 0xc3f) != 0x3f)
                return false;
            const auto *integers = static_cast<const int64_t *>(source);
            const auto *floating_divisors = static_cast<const double *>(divisors);
            if (remainder)
                return nvarray_binary_scale_columns_impl<int64_t, double, true>(
                    integers, floating_divisors, target, rows, columns, source_row,
                    source_col, divisor_col, target_row, target_col);
            return nvarray_binary_scale_columns_impl(
                integers, floating_divisors, target, rows, columns, source_row,
                source_col, divisor_col, target_row, target_col);
        }
        if (remainder)
            return nvarray_binary_scale_columns_impl<double, int64_t, true>(
                static_cast<const double *>(source), static_cast<const int64_t *>(divisors),
                target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
    #endif
    #if NVARRAY_DARWIN_ARM64
        if (!nvarray_arm64_libm::default_mode()) return false;
        if (!float_source)
            return nvarray_binary_scale_columns_impl(
                static_cast<const int64_t *>(source), static_cast<const double *>(divisors),
                target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
    #endif
    #if NVARRAY_DARWIN_ARM64 || (!NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && \
        defined(__GLIBC__) && defined(__x86_64__))
        return nvarray_binary_scale_columns_impl(
            static_cast<const double *>(source), static_cast<const int64_t *>(divisors),
            target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
    #else
        return false;
    #endif
    #endif
    }

    static bool nvarray_darwin_remainder_columns(
        const void *source, const void *divisors, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t source_row,
        Py_ssize_t source_col, Py_ssize_t divisor_col, Py_ssize_t target_row,
        Py_ssize_t target_col, bool float_source) noexcept {
    #if NVARRAY_DARWIN_ARM64
        if (!nvarray_arm64_libm::default_mode()) return false;
        if (float_source)
            return nvarray_binary_scale_columns_impl<double, int64_t, true>(
                static_cast<const double *>(source), static_cast<const int64_t *>(divisors),
                target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
        return nvarray_binary_scale_columns_impl<int64_t, double, true>(
            static_cast<const int64_t *>(source), static_cast<const double *>(divisors),
            target, rows, columns, source_row, source_col, divisor_col, target_row, target_col);
    #else
        return false;
    #endif
    }
    """
    int NVARRAY_GLIBC_SCALE_COLUMNS
    int NVARRAY_GLIBC_ARM64_SCALE_COLUMNS
    bint nvarray_binary_scale_columns(
        const void *source,
        const void *divisors,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t source_row,
        Py_ssize_t source_col,
        Py_ssize_t divisor_col,
        Py_ssize_t target_row,
        Py_ssize_t target_col,
        bint float_source,
        bint remainder,
    ) noexcept
    bint nvarray_darwin_remainder_columns(
        const void *source,
        const void *divisors,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t source_row,
        Py_ssize_t source_col,
        Py_ssize_t divisor_col,
        Py_ssize_t target_row,
        Py_ssize_t target_col,
        bint float_source,
    ) noexcept


cdef void _contiguous_floor_divide_float(
    const double *left,
    const double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t i, period, start = 0
    if NVARRAY_MSVC_X64 and size >= 512 and left_step == right_step == 1:
        period = nvarray_periodic_bounded_pair(left, right, size)
        if period:
            for i in range(period):
                out[i] = _floor_divide_float(left[i], right[i])
            nvarray_repeat_double_period(out, size, period)
            return
    if (
        size >= 64
        and left_step == 1
        and right_step == 0
        and (nvarray_bounded_scalar_divmod(left, right[0], NULL, out, size & ~1))
    ):
        start = size & ~1
    if (
        (NVARRAY_ARM64_LIBM or NVARRAY_DARWIN_ARM64 or NVARRAY_MSVC_X64)
        and size >= 32
        and left_step == 1
        and (
            right_step == 0
            or ((NVARRAY_MSVC_ARM64 or NVARRAY_DARWIN_ARM64) and right_step == 1)
        )
    ):
        start = nvarray_float_division(left, right, out, NULL, size, right_step == 0)
    for i in range(start, size):
        out[i] = _floor_divide_float(left[i * left_step], right[i * right_step])


@cython.cdivision(True)
cdef inline int64_t _remainder_int(int64_t x, int64_t y) noexcept:
    cdef int64_t result
    if (
        NVARRAY_MSVC_X64
        and x >= 0
        and y > 0
        and (<uint64_t>x | <uint64_t>y) <= <uint64_t>0xFFFFFFFF
    ):
        return <uint32_t>x % <uint32_t>y
    result = x % y
    if result != 0 and ((x < 0) != (y < 0)):
        result += y
    return result


cdef inline void _repeat_int64_prefix(
    int64_t *out, Py_ssize_t filled, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t count
    while filled < size:
        count = min(filled, size - filled)
        memcpy(out + filled, out, count * sizeof(int64_t))
        filled += count


cdef void _contiguous_remainder_int(
    const int64_t *left,
    const int64_t *right,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
    bint *divide_by_zero,
) noexcept:
    cdef Py_ssize_t i, start, period, compute = size
    cdef int64_t x, y
    if (
        (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC)
        and size >= 512
        and left_step == right_step == 1
    ):
        period = nvarray_int64_pair_period(left, right, size)
        if period:
            compute = period
    start = nvarray_int_divmod(left, right, NULL, out, compute, left_step, right_step)
    for i in range(start, compute):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = 0
        else:
            out[i] = _remainder_int(x, y)
    _repeat_int64_prefix(out, compute, size)


cdef inline bint _small_remainder_is_left(
    nvarray a, nvarray b, Py_ssize_t size
) noexcept:
    cdef const double *left = <double*>a._storage.data + a._offset
    cdef const double *right = <double*>b._storage.data + b._offset
    cdef uint64_t lhs, rhs, x, y
    cdef Py_ssize_t i
    for i in range(size):
        memcpy(&lhs, left + i, sizeof(lhs))
        memcpy(&rhs, right + i, sizeof(rhs))
        x = lhs & <uint64_t>0x7FFFFFFFFFFFFFFF
        y = rhs & <uint64_t>0x7FFFFFFFFFFFFFFF
        # For same-sign normal operands with |x| < |y|, fmod returns x exactly.
        if (
            (lhs ^ rhs) >> 63
            or x < <uint64_t>0x0010000000000000
            or y >= <uint64_t>0x7FF0000000000000
            or x >= y
        ):
            return False
    return True


cdef inline double _remainder_float(double x, double y) noexcept:
    cdef double result
    if c_isnan(x) or c_isnan(y):
        return x + y
    result = fmod(x, y)
    if not c_isnan(result):
        if result == 0:
            result = c_copysign(0.0, y)
        elif (result < 0) != (y < 0):
            result += y
    return result


@cython.cdivision(True)
cdef void _contiguous_integer_true_division(
    const int64_t *left,
    const int64_t *right,
    double *out,
    Py_ssize_t size,
    bint *divide_by_zero,
    bint *invalid,
) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        if right[i] == 0:
            break
    else:
        for i in range(size):
            out[i] = <double>left[i] / <double>right[i]
        return
    for i in range(size):
        out[i] = _divide_with_zero(
            <double>left[i], <double>right[i], divide_by_zero, invalid
        )


cdef extern from *:
    """
    #if NVARRAY_DARWIN_ARM64 || (!NVARRAY_COMMON_KERNELS && NVARRAY_X64_SSE2 && defined(__GLIBC__))
    __attribute__((noinline))
    #endif
    static bool nvarray_bounded_scalar_divmod(const double *source, double divisor,
                                             double *target, double *quotient,
                                             Py_ssize_t size) noexcept {
    #if NVARRAY_IEEE_BINARY64 && (defined(__GLIBC__) || NVARRAY_DARWIN_ARM64)
    #if NVARRAY_DARWIN_ARM64
        if (!nvarray_arm64_libm::default_mode()) return false;
    #endif
        if (quotient) {
    #if NVARRAY_X64_SSE2
            if ((_mm_getcsr() & _MM_MASK_MASK) != _MM_MASK_MASK) return false;
    #else
            if (target || NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64) return false;
    #endif
        }
        uint64_t divisor_bits;
        memcpy(&divisor_bits, &divisor, sizeof(divisor_bits));
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t min_normal = UINT64_C(0x0010000000000000);
        constexpr uint64_t min_divisor = UINT64_C(0x20b0000000000000);
        constexpr uint64_t max_divisor = UINT64_C(0x5f30000000000000);
        const uint64_t divisor_magnitude = divisor_bits & ~sign;
        if (divisor_magnitude < min_divisor || divisor_magnitude > max_divisor)
            return false;
        const uint64_t divisor_sign = divisor_bits & sign;
        const uint64_t bound = divisor_magnitude + UINT64_C(0x0020000000000000);
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t magnitude = bits ^ divisor_sign;
            if (magnitude - min_normal >= bound - min_normal) return false;
        }

        const double unit = std::fabs(divisor);
        const double twice = unit * 2.0;
    #if NVARRAY_X64_SSE2
        if (quotient) {
            const auto zero = _mm_setzero_pd();
            const auto one = _mm_set1_pd(1.0);
            const auto half = _mm_set1_pd(0.5);
            const auto signed_bit = _mm_set1_pd(-0.0);
            const auto y = _mm_set1_pd(divisor);
            const auto unit_pair = _mm_set1_pd(unit);
            const auto twice_pair = _mm_set1_pd(twice);
            const auto sign = _mm_and_pd(y, signed_bit);
            for (Py_ssize_t i = 0; i < size; i += 2) {
                const auto x = _mm_loadu_pd(source + i);
                auto rest = _mm_andnot_pd(signed_bit, x);
                rest = _mm_sub_pd(rest, _mm_and_pd(_mm_cmpge_pd(rest, twice_pair), twice_pair));
                rest = _mm_sub_pd(rest, _mm_and_pd(_mm_cmpge_pd(rest, unit_pair), unit_pair));
                rest = _mm_or_pd(_mm_andnot_pd(signed_bit, rest), sign);
                const auto div = _mm_div_pd(_mm_sub_pd(x, rest), y);
                // Division is nonnegative and at most four. A nonintegral
                // quotient requires inexact in the preceding arithmetic.
                const auto floor = _mm_cvtepi32_pd(_mm_cvttpd_epi32(div));
                const auto increment = _mm_and_pd(_mm_cmpgt_pd(_mm_sub_pd(div, floor), half), one);
                auto whole = _mm_add_pd(floor, increment);
                const auto zero_div = _mm_cmpeq_pd(div, zero);
                if (_mm_movemask_pd(zero_div)) {
                    // Match the scalar signed-zero expression and its flags.
                    const auto divided = _mm_div_pd(_mm_and_pd(zero_div, x), y);
                    const auto signed_zero = _mm_and_pd(divided, signed_bit);
                    whole = _mm_or_pd(_mm_andnot_pd(zero_div, whole), _mm_and_pd(zero_div, signed_zero));
                }
                _mm_storeu_pd(quotient + i, whole);
                if (target) _mm_storeu_pd(target + i, rest);
            }
            return true;
        }
    #else
        if (quotient) {
            for (Py_ssize_t i = 0; i < size; ++i) {
                const double x = source[i];
                const double magnitude = std::fabs(x);
                if (magnitude < unit) {
                    // The signed-zero expression also raises the division's flags.
                    const volatile double divided = x / divisor;
                    quotient[i] = std::copysign(0.0, divided);
                } else if (magnitude < twice) {
                    // Reconstructing one or two times the divisor is exact.
                    quotient[i] = 1.0;
                } else {
                    const double rest = magnitude - twice;
                    if (rest < unit) {
                        quotient[i] = 2.0;
                    } else {
                        // Three times the divisor may round. Keep the scalar
                        // quotient reconstruction and its floating-point flags.
                        const double div = (x - std::copysign(rest - unit, divisor)) / divisor;
                        const double whole = std::floor(div);
                        quotient[i] = div - whole > 0.5 ? whole + 1.0 : whole;
                    }
                }
            }
            return true;
        }
    #endif
        for (Py_ssize_t i = 0; i < size; ++i) {
            double rest = std::fabs(source[i]);
            // Every nonzero subtrahend is within a factor of two of rest.
            rest -= rest >= twice ? twice : 0.0;
            rest -= rest >= unit ? unit : 0.0;
            target[i] = std::copysign(rest, divisor);
        }
        return true;
    #else
        return false;
    #endif
    }
    """
    bint nvarray_bounded_scalar_divmod(
        const double *source,
        double divisor,
        double *target,
        double *quotient,
        Py_ssize_t size,
    ) noexcept


cdef void _contiguous_remainder_float(
    const double *left,
    const double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t i, start = 0, stop = size, period = 0
    if (
        size >= 64
        and left_step == 1
        and right_step == 0
        and (nvarray_bounded_scalar_divmod(left, right[0], out, NULL, size))
    ):
        return
    if (
        NVARRAY_MSVC_ARM64
        and size >= 32
        and left_step == right_step == 1
        and nvarray_remainder_same_sign(left, right, out, size)
    ):
        return
    if (
        (NVARRAY_DARWIN_ARM64 or NVARRAY_AARCH64_GLIBC_239)
        and size >= 64
        and left_step == right_step == 1
    ):
        if NVARRAY_DARWIN_ARM64 and size >= 512:
            period = nvarray_periodic_bounded_pair(left, right, size)
            if period:
                stop = period
        start = nvarray_bounded_array_remainder(left, right, out, stop)
    for i in range(start, stop):
        out[i] = _remainder_float(left[i * left_step], right[i * right_step])
    if period:
        nvarray_repeat_double_period(out, size, period)


cdef inline int64_t _power_int(int64_t x, int64_t y) noexcept:
    cdef uint64_t base = <uint64_t>x, exponent = <uint64_t>y, result = 1
    while exponent:
        if exponent & 1:
            result *= base
        base *= base
        exponent >>= 1
    return <int64_t>result


cdef void _contiguous_power_int(
    const int64_t *left,
    const int64_t *right,
    int64_t *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) except *:
    cdef Py_ssize_t i, start = 0, period, compute = size
    cdef int64_t exponent
    if size >= 32 and left_step == 1 and right_step == 1:
        if (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC) and size >= 512:
            period = nvarray_int64_pair_period(left, right, size)
            if period:
                compute = period
        start = nvarray_small_integer_power(left, right, out, compute)
    for i in range(start, compute):
        exponent = right[i * right_step]
        if exponent < 0:
            raise ValueError("integers to negative powers are not supported")
        out[i] = _power_int(left[i * left_step], exponent)
    _repeat_int64_prefix(out, compute, size)


@cython.cdivision(True)
cdef inline double _special_power_float(double value, int mode) noexcept:
    if mode == 1:
        return 1.0
    if mode == 2:
        return value
    if mode == 3:
        return value * value
    if mode == 4:
        return 1.0 / value
    return c_sqrt(value)


cdef int _scalar_power_mode(double exponent) noexcept:
    cdef uint64_t bits
    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        memcpy(&bits, &exponent, sizeof(bits))
        if bits & <uint64_t>0x7FFFFFFFFFFFFFFF == 0:
            return 1
        if bits == <uint64_t>0x3FF0000000000000:
            return 2
        if bits == <uint64_t>0x4000000000000000:
            return 3
        if bits == <uint64_t>0xBFF0000000000000:
            return 4
        if bits == <uint64_t>0x3FE0000000000000:
            return 5
    else:
        if exponent == 0.0:
            return 1
        if exponent == 1.0:
            return 2
        if exponent == 2.0:
            return 3
        if exponent == -1.0:
            return 4
        if exponent == 0.5:
            return 5
    return 0


cdef extern from "_kernels/arithmetic.h":
    void nvarray_scalar_power_arithmetic(
        const double *source, double *out, Py_ssize_t size, Py_ssize_t step, int mode
    ) noexcept
    bint nvarray_bounded_mixed_divmod(
        const double *floating,
        const int64_t *integer,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t width,
        Py_ssize_t float_row,
        Py_ssize_t float_col,
        Py_ssize_t int_row,
        Py_ssize_t int_col,
        Py_ssize_t target_row,
        Py_ssize_t target_col,
        bint quotient,
        bint integer_left,
    ) noexcept


cdef void _contiguous_power_float(
    const double *left,
    const double *right,
    double *out,
    Py_ssize_t size,
    Py_ssize_t left_step,
    Py_ssize_t right_step,
) noexcept:
    cdef Py_ssize_t i
    cdef double exponent
    cdef int mode = _scalar_power_mode(right[0]) if right_step == 0 else 0
    if mode == 1:
        for i in range(size):
            out[i] = 1.0
    elif mode == 2:
        for i in range(size):
            out[i] = left[i * left_step]
    elif mode:
        nvarray_scalar_power_arithmetic(left, out, size, left_step, mode)
    elif NVARRAY_MSVC_X64 and left_step == 1 and right_step == 0 and size >= 8:
        if nvarray_vector_math_enabled() and nvarray_vector_power_float(
            left, right, out, size, left_step, right_step
        ):
            return
        exponent = right[0]
        for i in range(0, size - size % 4, 4):
            out[i] = c_pow(left[i], exponent)
            out[i + 1] = c_pow(left[i + 1], exponent)
            out[i + 2] = c_pow(left[i + 2], exponent)
            out[i + 3] = c_pow(left[i + 3], exponent)
        for i in range(size - size % 4, size):
            out[i] = c_pow(left[i], exponent)
    else:
        if not nvarray_vector_power_float(
            left, right, out, size, left_step, right_step
        ):
            for i in range(size):
                out[i] = c_pow(left[i * left_step], right[i * right_step])


cdef void _repeated_integer_floor_divide(
    const int64_t *source,
    int64_t divisor,
    int64_t *target,
    Py_ssize_t size,
    Py_ssize_t source_step,
    Py_ssize_t out_step,
    bint *divide_by_zero,
    bint *overflow,
) noexcept:
    cdef Py_ssize_t i
    if divisor == 0:
        divide_by_zero[0] = True
        for i in range(size):
            target[i * out_step] = 0
    elif not _floor_divide_by_power_of_two(
        source, divisor, target, size, source_step, out_step, overflow
    ):
        for i in range(size):
            target[i * out_step] = _floor_divide_int(source[i * source_step], divisor)


cdef void _repeated_integer_remainder(
    const int64_t *source,
    int64_t divisor,
    int64_t *target,
    Py_ssize_t size,
    Py_ssize_t source_step,
    Py_ssize_t out_step,
    bint *divide_by_zero,
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t magnitude, mask, residue
    if divisor in (0, 1, -1):
        if divisor == 0:
            divide_by_zero[0] = True
        for i in range(size):
            target[i * out_step] = 0
        return
    magnitude = <uint64_t>divisor if divisor > 0 else <uint64_t>0 - <uint64_t>divisor
    if (magnitude & (magnitude - 1)) == 0:
        mask = magnitude - 1
        if divisor > 0:
            for i in range(size):
                target[i * out_step] = <int64_t>(
                    <uint64_t>source[i * source_step] & mask
                )
        else:
            for i in range(size):
                residue = <uint64_t>source[i * source_step] & mask
                target[i * out_step] = <int64_t>(residue - magnitude if residue else 0)
        return
    for i in range(size):
        target[i * out_step] = _remainder_int(source[i * source_step], divisor)


cdef void _repeated_integer_power(
    const int64_t *source,
    int64_t exponent,
    int64_t *target,
    Py_ssize_t size,
    Py_ssize_t source_step,
    Py_ssize_t out_step,
) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t x, square
    if exponent == 0:
        for i in range(size):
            target[i * out_step] = 1
    elif exponent == 1:
        for i in range(size):
            target[i * out_step] = source[i * source_step]
    elif exponent == 2:
        for i in range(size):
            x = <uint64_t>source[i * source_step]
            target[i * out_step] = <int64_t>(x * x)
    elif exponent == 3:
        for i in range(size):
            x = <uint64_t>source[i * source_step]
            target[i * out_step] = <int64_t>(x * x * x)
    elif exponent == 4:
        for i in range(size):
            x = <uint64_t>source[i * source_step]
            square = x * x
            target[i * out_step] = <int64_t>(square * square)
    else:
        for i in range(size):
            target[i * out_step] = _power_int(source[i * source_step], exponent)


cdef bint _broadcast_repeated_integer_output(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int op,
    bint *divide_by_zero,
    bint *overflow,
) except -1:
    cdef _BroadcastRows rows
    cdef Py_ssize_t column, out_step
    cdef int64_t *left
    cdef int64_t *right
    cdef int64_t *target
    if a._ndim == 0 or b._ndim == 0:
        return False
    _broadcast_rows_init(&rows, a, b, output, size)
    if rows.b_steps[0] != 0 or not _broadcast_columns(&rows):
        return False
    if op == 5:
        # A negative exponent errors before writing any destination elements.
        right = <int64_t*>b._storage.data + rows.bi
        for column in range(rows.rows):
            if right[column * rows.b_steps[0]] < 0:
                raise ValueError("integers to negative powers are not supported")
    out_step = output._steps[0]
    for column in range(rows.rows):
        left = <int64_t*>a._storage.data + rows.ai
        right = <int64_t*>b._storage.data + rows.bi
        target = (
            <int64_t*>output._storage.data + output._offset + column * output._steps[1]
        )
        if op == 4:
            _repeated_integer_remainder(
                left,
                right[0],
                target,
                rows.inner,
                rows.step_a,
                out_step,
                divide_by_zero,
            )
        elif op == 5:
            _repeated_integer_power(
                left, right[0], target, rows.inner, rows.step_a, out_step
            )
        else:
            _repeated_integer_floor_divide(
                left,
                right[0],
                target,
                rows.inner,
                rows.step_a,
                out_step,
                divide_by_zero,
                overflow,
            )
        _broadcast_rows_next(&rows)
    return True


cdef extern from "_kernels/arithmetic.h":
    bint nvarray_bounded_broadcast_divmod(
        const double *left,
        const double *right,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t width,
        Py_ssize_t left_row,
        Py_ssize_t left_col,
        Py_ssize_t right_row,
        Py_ssize_t right_col,
        Py_ssize_t target_row,
        Py_ssize_t target_col,
        bint quotient,
    ) noexcept


cdef bint _broadcast_bounded_float_divmod(
    nvarray a, nvarray b, nvarray output, _BroadcastRows *rows, int op
) noexcept:
    cdef Py_ssize_t block_rows, row, count, j, k
    cdef double *left
    cdef double *right
    cdef double *target
    if (
        not NVARRAY_IEEE_BINARY64
        or rows.ndim != 2
        or rows.rows < 32
        or rows.inner <= 1
        or rows.inner > 512
        or rows.rows * rows.inner < 128
        or (
            rows.step_a != 0
            and rows.step_b != 0
            and rows.a_steps[0] != 0
            and rows.b_steps[0] != 0
        )
        or fegetround() != FE_TONEAREST
    ):
        return False
    left = <double*>a._storage.data + rows.ai
    right = <double*>b._storage.data + rows.bi
    target = <double*>output._storage.data + output._offset
    block_rows = 512 // rows.inner
    for row in range(0, rows.rows, block_rows):
        count = min(block_rows, rows.rows - row)
        if not nvarray_bounded_broadcast_divmod(
            left + row * rows.a_steps[0],
            right + row * rows.b_steps[0],
            target + row * output._steps[0],
            count,
            rows.inner,
            rows.a_steps[0],
            rows.step_a,
            rows.b_steps[0],
            rows.step_b,
            output._steps[0],
            output._steps[1],
            op == 14,
        ):
            if row == 0:
                return False
            for j in range(row, row + count):
                for k in range(rows.inner):
                    if op == 4:
                        target[j * output._steps[0] + k * output._steps[1]] = (
                            _remainder_float(
                                left[j * rows.a_steps[0] + k * rows.step_a],
                                right[j * rows.b_steps[0] + k * rows.step_b],
                            )
                        )
                    else:
                        target[j * output._steps[0] + k * output._steps[1]] = (
                            _floor_divide_float(
                                left[j * rows.a_steps[0] + k * rows.step_a],
                                right[j * rows.b_steps[0] + k * rows.step_b],
                            )
                        )
    return True


cdef bint _broadcast_bounded_mixed_divmod(
    nvarray a, nvarray b, nvarray output, _BroadcastRows *it, int op
) noexcept:
    cdef double *floating
    cdef double *target = <double*>output._storage.data + output._offset
    cdef int64_t *integer
    cdef bint integer_left = a._storage.kind == INT
    cdef Py_ssize_t int_row, int_column, float_row, float_column
    cdef Py_ssize_t row, count, block_rows, j, k
    cdef double x, y
    if (
        not NVARRAY_IEEE_BINARY64
        or it.ndim != 2
        or it.inner <= 1
        or it.inner > 512
        or it.rows * it.inner < 24
        or (
            it.step_a != 0
            and it.step_b != 0
            and it.a_steps[0] != 0
            and it.b_steps[0] != 0
        )
        or fegetround() != FE_TONEAREST
    ):
        return False
    if integer_left:
        integer = <int64_t*>a._storage.data + it.ai
        floating = <double*>b._storage.data + it.bi
        int_row, int_column = it.a_steps[0], it.step_a
        float_row, float_column = it.b_steps[0], it.step_b
    else:
        integer = <int64_t*>b._storage.data + it.bi
        floating = <double*>a._storage.data + it.ai
        int_row, int_column = it.b_steps[0], it.step_b
        float_row, float_column = it.a_steps[0], it.step_a
    block_rows = 512 // it.inner
    for row in range(0, it.rows, block_rows):
        count = min(block_rows, it.rows - row)
        if not nvarray_bounded_mixed_divmod(
            floating + row * float_row,
            integer + row * int_row,
            target + row * output._steps[0],
            count,
            it.inner,
            float_row,
            float_column,
            int_row,
            int_column,
            output._steps[0],
            output._steps[1],
            op == 14,
            integer_left,
        ):
            if row == 0:
                return False
            # Earlier blocks have committed, so replay only this block.
            for j in range(row, row + count):
                for k in range(it.inner):
                    x = _read_double(
                        a._storage, it.ai + j * it.a_steps[0] + k * it.step_a
                    )
                    y = _read_double(
                        b._storage, it.bi + j * it.b_steps[0] + k * it.step_b
                    )
                    if op == 4:
                        target[j * output._steps[0] + k * output._steps[1]] = (
                            _remainder_float(x, y)
                        )
                    else:
                        target[j * output._steps[0] + k * output._steps[1]] = (
                            _floor_divide_float(x, y)
                        )
    return True


cdef bint _broadcast_repeated_float_divmod_output(
    nvarray a,
    nvarray b,
    nvarray output,
    Py_ssize_t size,
    int op,
    bint allow_short=False,
) noexcept:
    cdef _BroadcastRows rows
    cdef Py_ssize_t row, i, out_step, row_step, left_step, right_step
    cdef bint columns
    cdef double *left
    cdef double *right
    cdef double *target
    # Process short broadcast rows directly, including the transposed
    # repeated-row traversal. Longer rows retain their packed providers.
    if a._ndim == 0 or b._ndim == 0 or not nvarray_can_reorder_float_elements():
        return False
    _broadcast_rows_init(&rows, a, b, output, size)
    if _broadcast_bounded_float_divmod(a, b, output, &rows, op):
        return True
    columns = _broadcast_columns(&rows)
    if not columns and (
        rows.ndim != 2
        or rows.inner <= 1
        or rows.inner >= 32
        or (rows.rows < 32 and not allow_short)
        or (
            rows.step_a != 0
            and rows.step_b != 0
            and (rows.rows >= 32 or (rows.a_steps[0] != 0 and rows.b_steps[0] != 0))
        )
    ):
        return False
    out_step = output._steps[0] if columns else output._steps[1]
    row_step = output._steps[1] if columns else output._steps[0]
    left_step, right_step = rows.step_a, rows.step_b
    for row in range(rows.rows):
        left = <double*>a._storage.data + rows.ai
        right = <double*>b._storage.data + rows.bi
        target = <double*>output._storage.data + output._offset + row * row_step
        if op == 4:
            for i in range(rows.inner):
                target[i * out_step] = _remainder_float(
                    left[i * left_step], right[i * right_step]
                )
        else:
            for i in range(rows.inner):
                target[i * out_step] = _floor_divide_float(
                    left[i * left_step], right[i * right_step]
                )
        _broadcast_rows_next(&rows)
    return True


cdef bint _broadcast_division_rows(
    nvarray a,
    nvarray b,
    nvarray result,
    Py_ssize_t size,
    int op,
    bint *divide_by_zero,
    bint *overflow,
) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iout
    cdef double *xp
    cdef double *yp
    cdef double *fout
    if op not in (4, 5, 14) or a._storage.kind != b._storage.kind:
        return False
    if a._storage.kind not in (INT, FLOAT):
        return False
    if (
        a._storage.kind == INT
        and result._ndim == 2
        and _broadcast_repeated_integer_output(
            a, b, result, size, op, divide_by_zero, overflow
        )
    ):
        return True
    if (
        a._storage.kind == FLOAT
        and op in (4, 14)
        and result._ndim == 2
        and _broadcast_repeated_float_divmod_output(a, b, result, size, op)
    ):
        return True
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT:
            ip = <int64_t*>a._storage.data + it.ai
            jp = <int64_t*>b._storage.data + it.bi
            iout = <int64_t*>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_int(
                    ip, jp, iout, it.inner, it.step_a, it.step_b, divide_by_zero
                )
            elif op == 5:
                _contiguous_power_int(ip, jp, iout, it.inner, it.step_a, it.step_b)
            else:
                _contiguous_floor_divide_int(
                    ip,
                    jp,
                    iout,
                    it.inner,
                    it.step_a,
                    it.step_b,
                    divide_by_zero,
                    overflow,
                )
        else:
            xp = <double*>a._storage.data + it.ai
            yp = <double*>b._storage.data + it.bi
            fout = <double*>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_float(
                    xp, yp, fout, it.inner, it.step_a, it.step_b
                )
            elif op == 5:
                for i in range(it.inner):
                    fout[i] = c_pow(xp[i * it.step_a], yp[i * it.step_b])
            else:
                _contiguous_floor_divide_float(
                    xp, yp, fout, it.inner, it.step_a, it.step_b
                )
        _broadcast_rows_next(&it)
    return True


@cython.cdivision(True)
cdef inline void _divmod_int(
    int64_t x,
    int64_t y,
    int64_t *quotient,
    int64_t *remainder,
    bint *divide_by_zero,
    bint *overflow,
) noexcept:
    if y == 0:
        quotient[0] = remainder[0] = 0
        divide_by_zero[0] = True
    elif x == INT64_MIN and y == -1:
        quotient[0], remainder[0] = x, 0
        overflow[0] = True
    else:
        quotient[0] = x / y
        remainder[0] = x % y
        if remainder[0] != 0 and ((x < 0) != (y < 0)):
            quotient[0] -= 1
            remainder[0] += y


@cython.cdivision(True)
cdef inline void _divmod_float(
    double x, double y, double *quotient, double *remainder
) noexcept:
    cdef double rem = fmod(x, y)
    cdef double div
    remainder[0] = rem
    if y == 0:
        quotient[0] = x / y
        return
    div = (x - rem) / y
    if rem != 0 and _divmod_less_than_zero(rem) != _divmod_less_than_zero(y):
        remainder[0] = rem + y
        div -= 1.0
    elif rem == 0:
        remainder[0] = c_copysign(0.0, y)
    if div == 0:
        quotient[0] = c_copysign(0.0, x / y)
    else:
        quotient[0] = _rounded_divmod_quotient(div)


cdef bint _periodic_divmod_float(
    const double *left,
    const double *right,
    double *quotient,
    double *remainder,
    Py_ssize_t size,
) noexcept:
    cdef Py_ssize_t i, period = nvarray_periodic_bounded_pair(left, right, size)
    cdef Py_ssize_t start = 0
    cdef double x, y
    if not period:
        return False
    if NVARRAY_MSVC_X64:
        start = min(period, 8)
        for i in range(start):
            _divmod_float(left[i], right[i], quotient + i, remainder + i)
        # A same-sign dividend smaller than its divisor has a zero
        # quotient. The omitted UCRT calls can only repeat inexact.
        if fetestexcept(FE_INEXACT):
            for i in range(start, period):
                x, y = left[i], right[i]
                if (x > 0.0 and x < y) or (x < 0.0 and x > y):
                    quotient[i], remainder[i] = 0.0, x
                else:
                    _divmod_float(x, y, quotient + i, remainder + i)
            start = period
    for i in range(start, period):
        _divmod_float(left[i], right[i], quotient + i, remainder + i)
    nvarray_repeat_double_period(quotient, size, period)
    nvarray_repeat_double_period(remainder, size, period)
    return True


cdef object _divmod(object left, object right, object out):
    cdef nvarray a = None, b = None, scalar_array = None
    cdef nvarray quotient, remainder, partial_output
    cdef nvarray quotient_out = None, remainder_out = None
    cdef object scalar_value = None
    cdef tuple shape
    cdef int kind, scalar_kind, scalar_overflow
    cdef bint reverse = False, options = out is not None
    cdef bint divide_by_zero = False, overflow = False, contiguous
    cdef bint direct = False
    cdef bint safe_short
    cdef Py_ssize_t i, ai, bi, size, left_step, right_step, row
    cdef Py_ssize_t inner_pos = 0, start = 0, compute, period
    cdef _BroadcastRows broadcast_rows
    cdef int64_t scalar_int = 0, ix, iy, iq, ir
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iqp
    cdef int64_t *irp
    cdef double scalar = 0.0, x, y, q, r
    cdef double *xp
    cdef double *yp
    cdef double *qp
    cdef double *rp
    cdef fexcept_t saved_errors

    if out is not None:
        if not isinstance(out, tuple) or len(out) != 2:
            raise ValueError("out must contain exactly two arrays")
        if out[0] is not None:
            quotient_out = _require_output(
                out[0], _is_scalar_input(left) and _is_scalar_input(right)
            )
        if out[1] is not None:
            remainder_out = _require_output(out[1], False)

    if not options and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (
            a._ndim == 1
            and b._ndim == 1
            and a._storage.kind == FLOAT
            and b._storage.kind == FLOAT
            and 0 < a._dims[0] <= 4
            and a._dims[0] == b._dims[0]
            and a._steps[0] == 1
            and b._steps[0] == 1
        ):
            size = a._dims[0]
            quotient = _new_vector(a._shape, size, FLOAT, False)
            remainder = _new_vector(a._shape, size, FLOAT, False)
            xp = <double*>a._storage.data + a._offset
            yp = <double*>b._storage.data + b._offset
            qp = <double*>quotient._storage.data + quotient._offset
            rp = <double*>remainder._storage.data + remainder._offset
            safe_short = nvarray_small_float_floor_domain(xp, yp, size)
            if not safe_short:
                _begin_float_errors(&saved_errors)
            for i in range(size):
                _divmod_float(xp[i], yp[i], qp + i, rp + i)
            if not safe_short:
                _finish_float_errors(&saved_errors, 18, False, False)
            return quotient, remainder

    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        a = scalar_array = left
        scalar_value = right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        b = scalar_array = right
        scalar_value = left
        reverse = True

    if scalar_array is not None:
        if type(scalar_value) is int:
            scalar_kind = INT
            scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
            if scalar_overflow:
                if scalar_array._storage.kind == FLOAT:
                    scalar = PyLong_AsDouble(scalar_value)
                else:
                    scalar_int = PyLong_AsLongLong(scalar_value)
            else:
                scalar = <double>scalar_int
        elif type(scalar_value) is bool:
            scalar_kind = BOOL
            scalar_int = scalar_value is True
            scalar = <double>scalar_int
        else:
            scalar_kind = FLOAT
            scalar = PyFloat_AsDouble(scalar_value)
        shape = scalar_array._shape
        kind = (
            FLOAT
            if scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT
            else INT
        )
    else:
        a, b = _as_array(left), _as_array(right)
        shape = (
            a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
        )
        kind = FLOAT if a._storage.kind == FLOAT or b._storage.kind == FLOAT else INT

    size = _shape_size(shape)
    if quotient_out is not None and remainder_out is not None:
        _check_output_result(quotient_out, shape, kind)
        _check_output_result(remainder_out, shape, kind)
        if _output_arrays_overlap(quotient_out, remainder_out, size):
            raise ValueError("out arrays must not overlap")
        direct = (
            _is_contiguous(quotient_out)
            and _is_contiguous(remainder_out)
            and (
                a is None
                or (
                    _strided_output_safe(a, quotient_out, size)
                    and _strided_output_safe(a, remainder_out, size)
                )
            )
            and (
                b is None
                or (
                    _strided_output_safe(b, quotient_out, size)
                    and _strided_output_safe(b, remainder_out, size)
                )
            )
        )
    elif options:
        partial_output = remainder_out if quotient_out is None else quotient_out
        if partial_output is not None:
            _check_output_result(partial_output, shape, kind)
            direct = (
                _is_contiguous(partial_output)
                and (a is None or _strided_output_safe(a, partial_output, size))
                and (b is None or _strided_output_safe(b, partial_output, size))
            )
    if direct:
        quotient = (
            _new_array(shape, kind, False) if quotient_out is None else quotient_out
        )
        remainder = (
            _new_array(shape, kind, False) if remainder_out is None else remainder_out
        )
    else:
        quotient = _new_array(shape, kind, False)
        remainder = _new_array(shape, kind, False)

    if kind == FLOAT and size:
        _begin_float_errors(&saved_errors)

    contiguous = (
        scalar_array is not None
        and scalar_array._shape == quotient._shape
        and scalar_array._storage.kind == kind
        and _is_contiguous(scalar_array)
    ) or (
        scalar_array is None
        and a._shape == quotient._shape
        and b._shape == quotient._shape
        and a._storage.kind == kind
        and b._storage.kind == kind
        and _is_contiguous(a)
        and _is_contiguous(b)
    )
    if contiguous and size:
        left_step, right_step = 1, 1
        if scalar_array is not None:
            if reverse:
                left_step = 0
            else:
                right_step = 0
        if kind == INT:
            ip = &scalar_int if reverse else <int64_t*>a._storage.data + a._offset
            jp = (
                &scalar_int
                if scalar_array is not None and not reverse
                else <int64_t*>b._storage.data + b._offset
            )
            iqp = <int64_t*>quotient._storage.data + quotient._offset
            irp = <int64_t*>remainder._storage.data + remainder._offset
            compute = size
            if (
                (NVARRAY_ARM64_KERNELS or NVARRAY_X64_LIBMVEC)
                and size >= 512
                and left_step == right_step == 1
            ):
                period = nvarray_int64_pair_period(ip, jp, size)
                if period:
                    compute = period
            if (
                left_step == 0
                and size >= 128
                and nvarray_reflected_divide_small(
                    scalar_int, jp, iqp, irp, 1, size, 0, 1
                )
            ):
                start = size
            else:
                start = nvarray_int_divmod(
                    ip, jp, iqp, irp, compute, left_step, right_step
                )
            for i in range(start, compute):
                _divmod_int(
                    ip[i * left_step],
                    jp[i * right_step],
                    iqp + i,
                    irp + i,
                    &divide_by_zero,
                    &overflow,
                )
            if compute < size:
                _repeat_int64_prefix(iqp, compute, size)
                _repeat_int64_prefix(irp, compute, size)
        else:
            xp = &scalar if reverse else <double*>a._storage.data + a._offset
            yp = (
                &scalar
                if scalar_array is not None and not reverse
                else <double*>b._storage.data + b._offset
            )
            qp = <double*>quotient._storage.data + quotient._offset
            rp = <double*>remainder._storage.data + remainder._offset
            if (
                (
                    NVARRAY_ARM64_LIBM
                    or NVARRAY_DARWIN_ARM64
                    or NVARRAY_MSVC_X64
                    or NVARRAY_X64_LIBMVEC
                )
                and size >= (
                    16
                    if NVARRAY_DARWIN_ARM64 and right_step == 0
                    else (
                        24
                        if NVARRAY_X64_LIBMVEC
                        or (NVARRAY_AARCH64_GLIBC_239 and right_step == 0)
                        else 32
                    )
                )
                and left_step == 1
                and (right_step == 0 or NVARRAY_MSVC_ARM64)
            ):
                start = nvarray_float_division(xp, yp, qp, rp, size, right_step == 0)
            if (
                not start
                and size >= 64
                and left_step == 1
                and right_step == 0
                and (nvarray_bounded_scalar_divmod(xp, yp[0], rp, qp, size & ~1))
            ):
                start = size & ~1
            if (
                (NVARRAY_ARM64_KERNELS or NVARRAY_MSVC_X64)
                and not start
                and not options
                and size >= 512
                and left_step == right_step == 1
                and _periodic_divmod_float(xp, yp, qp, rp, size)
            ):
                start = size
            if (
                NVARRAY_DARWIN_ARM64
                and not start
                and size >= 64
                and left_step == right_step == 1
            ):
                start = nvarray_float_division(xp, yp, qp, rp, size, False)
            for i in range(start, size):
                _divmod_float(xp[i * left_step], yp[i * right_step], qp + i, rp + i)
    elif (
        size >= 128
        and not options
        and reverse
        and scalar_array is not None
        and scalar_array._ndim == 2
        and scalar_array._storage.kind == kind == INT
        and nvarray_reflected_divide_small(
            scalar_int,
            <int64_t*
            >scalar_array._storage.data + scalar_array._offset,
            <int64_t*
            >quotient._storage.data + quotient._offset,
            <int64_t*
            >remainder._storage.data + remainder._offset,
            scalar_array._dims[0],
            scalar_array._dims[1],
            scalar_array._steps[0],
            scalar_array._steps[1],
        )
    ):
        pass
    elif (
        size
        and not options
        and scalar_array is not None
        and scalar_array._ndim >= 1
        and scalar_array._storage.kind == kind == INT
    ):
        _broadcast_rows_init(
            &broadcast_rows, scalar_array, scalar_array, quotient, size
        )
        for row in range(broadcast_rows.rows):
            ip = <int64_t*>scalar_array._storage.data + broadcast_rows.ai
            iqp = <int64_t*>quotient._storage.data + row * broadcast_rows.inner
            irp = <int64_t*>remainder._storage.data + row * broadcast_rows.inner
            if reverse:
                start = nvarray_int_divmod(
                    &scalar_int,
                    ip,
                    iqp,
                    irp,
                    broadcast_rows.inner,
                    0,
                    broadcast_rows.step_a,
                )
                for i in range(start, broadcast_rows.inner):
                    _divmod_int(
                        scalar_int,
                        ip[i * broadcast_rows.step_a],
                        iqp + i,
                        irp + i,
                        &divide_by_zero,
                        &overflow,
                    )
            else:
                for i in range(broadcast_rows.inner):
                    _divmod_int(
                        ip[i * broadcast_rows.step_a],
                        scalar_int,
                        iqp + i,
                        irp + i,
                        &divide_by_zero,
                        &overflow,
                    )
            _broadcast_rows_next(&broadcast_rows)
    elif (
        size
        and not options
        and scalar_array is None
        and a._storage.kind == b._storage.kind == kind
    ):
        _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for row in range(broadcast_rows.rows):
            if kind == INT:
                ip = <int64_t*>a._storage.data + broadcast_rows.ai
                jp = <int64_t*>b._storage.data + broadcast_rows.bi
                iqp = <int64_t*>quotient._storage.data + row * broadcast_rows.inner
                irp = <int64_t*>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_int(
                        ip[i * broadcast_rows.step_a],
                        jp[i * broadcast_rows.step_b],
                        iqp + i,
                        irp + i,
                        &divide_by_zero,
                        &overflow,
                    )
            else:
                xp = <double*>a._storage.data + broadcast_rows.ai
                yp = <double*>b._storage.data + broadcast_rows.bi
                qp = <double*>quotient._storage.data + row * broadcast_rows.inner
                rp = <double*>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_float(
                        xp[i * broadcast_rows.step_a],
                        yp[i * broadcast_rows.step_b],
                        qp + i,
                        rp + i,
                    )
            _broadcast_rows_next(&broadcast_rows)
    else:
        if scalar_array is None and not options:
            _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for i in range(size):
            if scalar_array is None and not options:
                ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
                bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
                inner_pos += 1
                if inner_pos == broadcast_rows.inner:
                    inner_pos = 0
                    _broadcast_rows_next(&broadcast_rows)
            elif scalar_array is None:
                ai = _fast_broadcast_offset(a, quotient, i)
                bi = _fast_broadcast_offset(b, quotient, i)
            else:
                ai = bi = _fast_broadcast_offset(scalar_array, quotient, i)
            if kind == INT:
                ix = scalar_int if reverse else _read_int(a._storage, ai)
                iy = (
                    scalar_int
                    if scalar_array is not None and not reverse
                    else _read_int(b._storage, bi)
                )
                _divmod_int(ix, iy, &iq, &ir, &divide_by_zero, &overflow)
                _write_int(quotient._storage, quotient._offset + i, iq)
                _write_int(remainder._storage, remainder._offset + i, ir)
            else:
                x = scalar if reverse else _read_double(a._storage, ai)
                y = (
                    scalar
                    if scalar_array is not None and not reverse
                    else _read_double(b._storage, bi)
                )
                _divmod_float(x, y, &q, &r)
                _write_double(quotient._storage, quotient._offset + i, q)
                _write_double(remainder._storage, remainder._offset + i, r)

    if kind == FLOAT and size:
        _finish_float_errors(&saved_errors, 18, False, False)
    elif divide_by_zero:
        warnings.warn(
            "divide by zero encountered in divmod", RuntimeWarning, stacklevel=2
        )
    if overflow:
        warnings.warn("overflow encountered in divmod", RuntimeWarning, stacklevel=2)

    if options:
        return (
            quotient if quotient_out is None else _copy_output(quotient, quotient_out),
            (
                remainder
                if remainder_out is None
                else _copy_output(remainder, remainder_out)
            ),
        )
    if _is_scalar_input(left) and _is_scalar_input(right):
        return _scalar_result(quotient, True), _scalar_result(remainder, True)
    return quotient, remainder

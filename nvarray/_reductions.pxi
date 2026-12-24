cdef _extreme_type _contiguous_extreme(
    _extreme_type *data, Py_ssize_t n, int op
) noexcept:
    cdef Py_ssize_t i
    cdef _extreme_type a, b, c, d, x
    a = data[0]
    if n < 4:
        for i in range(1, n):
            x = data[i]
            if (op == 1 and x < a) or (op == 2 and x > a):
                a = x
        return a
    b, c, d = data[1], data[2], data[3]
    i = 4
    if op == 1:
        while i <= n - 4:
            if data[i] < a:
                a = data[i]
            if data[i + 1] < b:
                b = data[i + 1]
            if data[i + 2] < c:
                c = data[i + 2]
            if data[i + 3] < d:
                d = data[i + 3]
            i += 4
        if b < a:
            a = b
        if c < a:
            a = c
        if d < a:
            a = d
        while i < n:
            if data[i] < a:
                a = data[i]
            i += 1
    else:
        while i <= n - 4:
            if data[i] > a:
                a = data[i]
            if data[i + 1] > b:
                b = data[i + 1]
            if data[i + 2] > c:
                c = data[i + 2]
            if data[i + 3] > d:
                d = data[i + 3]
            i += 4
        if b > a:
            a = b
        if c > a:
            a = c
        if d > a:
            a = d
        while i < n:
            if data[i] > a:
                a = data[i]
            i += 1
    if _extreme_type is double:
        if a == 0:
            for i in range(n):
                if data[i] == 0:
                    return data[i]
    return a


cdef bint _contains_float_nan(double *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, found = 0
    for i in range(n):
        memcpy(&bits, data + i, sizeof(bits))
        found |= (bits & <uint64_t>0x7FFFFFFFFFFFFFFF) > <uint64_t>0x7FF0000000000000
    return found != 0


cdef int64_t _contiguous_sum_integer(_bitwise_type *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i
    cdef int64_t total = 0
    if _bitwise_type is not int64_t and n >= 1024:
        return nvarray_count_nonzero_bool(data, n)
    for i in range(n):
        total += _numeric_value(data[i])
    return total


cdef double _contiguous_sum_float(double *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i, middle
    cdef double total = 0
    cdef double a = 0, b = 0, c = 0, d = 0
    cdef double e = 0, f = 0, g = 0, h = 0
    if n < 32:
        for i in range(n):
            total += data[i]
        return total
    if n > 128:
        middle = (n // 2) & ~7
        return _contiguous_sum_float(data, middle) + _contiguous_sum_float(
            data + middle, n - middle
        )
    i = 0
    while i <= n - 8:
        a += data[i]
        b += data[i + 1]
        c += data[i + 2]
        d += data[i + 3]
        e += data[i + 4]
        f += data[i + 5]
        g += data[i + 6]
        h += data[i + 7]
        i += 8
    total = ((a + b) + (c + d)) + ((e + f) + (g + h))
    while i < n:
        total += data[i]
        i += 1
    return total


cdef extern from *:
    """
    #include <cmath>

    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((optimize("fp-contract=off")))
    #endif
    static void nvarray_three_float_variance(const double *source, double *target,
            Py_ssize_t rows, double denominator, bool square_root) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        for (Py_ssize_t row = 0; row < rows; ++row, source += 3) {
            const double center = (((0.0 + source[0]) + source[1]) + source[2]) / 3.0;
            volatile double d0 = source[0] - center, d1 = source[1] - center, d2 = source[2] - center;
            volatile double a = d0 * d0, b = d1 * d1, c = d2 * d2;
            const double variance = (((0.0 + a) + b) + c) / denominator;
            target[row] = square_root ? std::sqrt(variance) : variance;
        }
    }

    static inline double nvarray_nan_as_zero(double value) noexcept {
        return std::isnan(value) ? 0.0 : value;
    }

    // Match the addition order of _contiguous_sum_float after replacing NaNs.
    template<bool strided>
    static double nvarray_nansum_ordered(
        const double *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        if (!strided) step = 1;
        double total = 0.0;
        if (size < 32) {
            for (Py_ssize_t i = 0; i < size; ++i)
                total += nvarray_nan_as_zero(data[i * step]);
            return total;
        }
        if (size > 128) {
            const Py_ssize_t middle = (size / 2) & ~Py_ssize_t(7);
            const double left = nvarray_nansum_ordered<strided>(data, middle, step);
            const double right = nvarray_nansum_ordered<strided>(
                data + middle * step, size - middle, step
            );
            return left + right;
        }
        double a = 0, b = 0, c = 0, d = 0;
        double e = 0, f = 0, g = 0, h = 0;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            a += nvarray_nan_as_zero(data[i * step]);
            b += nvarray_nan_as_zero(data[(i + 1) * step]);
            c += nvarray_nan_as_zero(data[(i + 2) * step]);
            d += nvarray_nan_as_zero(data[(i + 3) * step]);
            e += nvarray_nan_as_zero(data[(i + 4) * step]);
            f += nvarray_nan_as_zero(data[(i + 5) * step]);
            g += nvarray_nan_as_zero(data[(i + 6) * step]);
            h += nvarray_nan_as_zero(data[(i + 7) * step]);
        }
        total = ((a + b) + (c + d)) + ((e + f) + (g + h));
        for (; i < size; ++i) total += nvarray_nan_as_zero(data[i * step]);
        return total;
    }

    static double nvarray_nansum_float(const double *data, Py_ssize_t size) noexcept {
        return nvarray_nansum_ordered<false>(data, size, 1);
    }

    static double nvarray_nansum_float_strided(
        const double *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        return step == 1 ? nvarray_nansum_float(data, size)
                         : nvarray_nansum_ordered<true>(data, size, step);
    }

    template<int op, bool grouped = false>
    static bool nvarray_nan_columns_loop(
        const double *source, double *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step
    ) noexcept {
        constexpr Py_ssize_t tile = 32;
        const double identity = op == 6 ? 0.0 : op == 5 ? -INFINITY : INFINITY;
        bool missing = false;
        for (Py_ssize_t start = 0; start < columns; start += tile) {
            const Py_ssize_t width = std::min(tile, columns - start);
            double best[tile];
            std::fill_n(best, width, grouped ? NAN : identity);
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double *values = source + row * row_step + start;
                for (Py_ssize_t col = 0; col < width; ++col) {
                    if (grouped) {
                        best[col] = op == 5 ? std::fmax(best[col], values[col])
                                            : std::fmin(best[col], values[col]);
                    } else {
                        const double value = std::isnan(values[col]) ? identity : values[col];
                        if (op == 6) best[col] += value;
                        else if (op == 5 ? value > best[col] : value < best[col]) best[col] = value;
                    }
                }
            }
            for (Py_ssize_t col = 0; col < width; ++col) {
                if (grouped) {
                    if (std::isnan(best[col])) {
                        best[col] = NAN;
                        missing = true;
                    } else if (best[col] == 0.0) {
                        for (Py_ssize_t row = 0; row < rows; ++row) {
                            const double value = source[row * row_step + start + col];
                            if (!std::isnan(value) && value == 0.0) {
                                best[col] = value;
                                break;
                            }
                        }
                    }
                } else if (op != 6 && best[col] == identity) {
                    // The identity can also be a valid infinity. Check only these slices.
                    bool found = false;
                    for (Py_ssize_t row = 0; row < rows && !found; ++row)
                        found = !std::isnan(source[row * row_step + start + col]);
                    if (!found) {
                        best[col] = NAN;
                        missing = true;
                    }
                }
                target[start + col] = best[col];
            }
        }
        return missing;
    }

    #if NVARRAY_COMMON_KERNELS && defined(__aarch64__) && defined(__GNUC__) && \
        !defined(__clang__) && NVARRAY_IEEE_BINARY64
    #define NVARRAY_COMPILER_NAN_EXTREMA 1
    static bool nvarray_nan_extreme_default_mode() noexcept {
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
        // Non-default NaN and denormal modes can alter both the result and FPSR.
        constexpr uint64_t mask = UINT64_C(3) << 24 | UINT64_C(3) |
                                  UINT64_C(0x1f) << 8 | UINT64_C(1) << 15;
        return (control & mask) == 0;
    }

    __attribute__((noinline)) static bool nvarray_nan_columns_grouped(
        const double *source, double *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, int op
    ) noexcept {
        return op == 5 ? nvarray_nan_columns_loop<5, true>(source, target, rows, columns, row_step)
                       : nvarray_nan_columns_loop<4, true>(source, target, rows, columns, row_step);
    }
    #else
    #define NVARRAY_COMPILER_NAN_EXTREMA 0
    #endif

    static bool nvarray_nan_columns(const double *source, double *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step,
        Py_ssize_t column_step, int op
    ) noexcept {
        if (column_step == -1) source -= columns - 1;
    #if NVARRAY_COMPILER_NAN_EXTREMA
        if (op != 6 && rows >= 32 && nvarray_nan_extreme_default_mode()) {
            fenv_t saved;
            if (feholdexcept(&saved) == 0) {
                const bool missing = nvarray_nan_columns_grouped(
                    source, target, rows, columns, row_step, op);
                const bool replay = fetestexcept(FE_INVALID) != 0;
                fesetenv(&saved);
                if (!replay) {
                    if (column_step == -1) std::reverse(target, target + columns);
                    return missing;
                }
            }
        }
    #endif
        const bool missing = op == 6
            ? nvarray_nan_columns_loop<6>(source, target, rows, columns, row_step)
            : op == 5
                ? nvarray_nan_columns_loop<5>(source, target, rows, columns, row_step)
                : nvarray_nan_columns_loop<4>(source, target, rows, columns, row_step);
        if (column_step == -1) std::reverse(target, target + columns);
        return missing;
    }

    #if NVARRAY_COMPILER_NAN_EXTREMA
    template<bool maximum, int fixed_step>
    static bool nvarray_nan_rows(
        const double *source, double *__restrict target, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step
    ) noexcept {
        constexpr int lanes = 8;
        const Py_ssize_t step = fixed_step ? fixed_step : column_step;
        bool missing = false;
        const auto combine = [](double a, double b) {
            return maximum ? std::fmax(a, b) : std::fmin(a, b);
        };
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const double *values = source + row * row_step;
            double best[lanes];
            std::fill_n(best, lanes, NAN);
            Py_ssize_t col = 0;
            for (; columns - col >= lanes; col += lanes) {
                for (int lane = 0; lane < lanes; ++lane)
                    best[lane] = combine(best[lane], values[(col + lane) * step]);
            }
            double result = combine(combine(combine(best[0], best[1]), combine(best[2], best[3])),
                                    combine(combine(best[4], best[5]), combine(best[6], best[7])));
            for (; col < columns; ++col) result = combine(result, values[col * step]);
            if (std::isnan(result)) {
                result = NAN;
                missing = true;
            } else if (result == 0.0) {
                // Grouping can change the sign of a zero tie.
                for (col = 0; col < columns; ++col) {
                    const double value = values[col * step];
                    if (!std::isnan(value) && value == 0.0) {
                        result = value;
                        break;
                    }
                }
            }
            target[row] = result;
        }
        return missing;
    }

    template<bool maximum>
    __attribute__((noinline)) static bool nvarray_nan_rows_layout(
        const double *source, double *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t step
    ) noexcept {
        switch (step) {
            case 1: return nvarray_nan_rows<maximum, 1>(source, target, rows, columns, row_step, step);
            case -1: return nvarray_nan_rows<maximum, -1>(source, target, rows, columns, row_step, step);
            case 2: return nvarray_nan_rows<maximum, 2>(source, target, rows, columns, row_step, step);
            default: return nvarray_nan_rows<maximum, 0>(source, target, rows, columns, row_step, step);
        }
    }

    #endif

    static int nvarray_nan_rows_portable(
        const double *source, double *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t step, bool maximum
    ) noexcept {
    #if NVARRAY_COMPILER_NAN_EXTREMA
        // GCC lowers fmin/fmax to FMINNM/FMAXNM on AArch64. Replay in logical
        // order when a signaling NaN invalidates the grouped reduction.
        fenv_t saved;
        if (!nvarray_nan_extreme_default_mode() || feholdexcept(&saved)) return -1;
        const bool missing = maximum
            ? nvarray_nan_rows_layout<true>(source, target, rows, columns, row_step, step)
            : nvarray_nan_rows_layout<false>(source, target, rows, columns, row_step, step);
        const bool replay = fetestexcept(FE_INVALID) != 0;
        fesetenv(&saved);
        return replay ? -1 : static_cast<int>(missing);
    #else
        return -1;
    #endif
    }

    #if NVARRAY_COMPILER_NAN_EXTREMA
    template<bool maximum>
    static Py_ssize_t nvarray_grouped_arg_row(
        const double *source, Py_ssize_t size, bool reversed
    ) noexcept {
        constexpr int lanes = 8;
        double best[lanes];
        std::fill_n(best, lanes, maximum ? -INFINITY : INFINITY);
        unsigned any_nan = 0;
        const auto update = [&any_nan](double value, double &current) {
            any_nan |= std::isnan(value);
            current = maximum ? std::fmax(current, value) : std::fmin(current, value);
        };
        Py_ssize_t i = 0;
        for (; size - i >= lanes; i += lanes)
            for (int lane = 0; lane < lanes; ++lane)
                update(source[i + lane], best[lane]);
        double extreme = maximum ? *std::max_element(best, best + lanes)
                                 : *std::min_element(best, best + lanes);
        for (; i < size; ++i) update(source[i], extreme);
        if (any_nan) return -1;

        const double *start = reversed ? source + size - 1 : source;
        const Py_ssize_t step = reversed ? -1 : 1;
        for (i = 0; size - i >= 16; i += 16) {
            unsigned any_match = 0;
            for (int lane = 0; lane < 16; ++lane)
                any_match |= start[(i + lane) * step] == extreme;
            if (any_match) break;
        }
        for (; i < size; ++i)
            if (start[i * step] == extreme) return i;
        return -1;
    }

    template<bool maximum>
    __attribute__((noinline)) static bool nvarray_grouped_arg_rows(
        const double *source, int64_t *target, Py_ssize_t rows, Py_ssize_t width,
        bool reversed
    ) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto index = nvarray_grouped_arg_row<maximum>(source + row * width, width, reversed);
            if (index < 0) return false;
            target[row] = index;
        }
        return true;
    }
    #endif

    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && (defined(__GNUC__) || defined(__clang__))
    template<bool maximum>
    static double nvarray_arg_block32(const double *source) noexcept {
        auto a = vld1q_f64(source), b = vld1q_f64(source + 2);
        auto c = vld1q_f64(source + 4), d = vld1q_f64(source + 6);
        for (int i = 8; i < 32; i += 8) {
            a = maximum ? vmaxq_f64(a, vld1q_f64(source + i)) : vminq_f64(a, vld1q_f64(source + i));
            b = maximum ? vmaxq_f64(b, vld1q_f64(source + i + 2)) : vminq_f64(b, vld1q_f64(source + i + 2));
            c = maximum ? vmaxq_f64(c, vld1q_f64(source + i + 4)) : vminq_f64(c, vld1q_f64(source + i + 4));
            d = maximum ? vmaxq_f64(d, vld1q_f64(source + i + 6)) : vminq_f64(d, vld1q_f64(source + i + 6));
        }
        return maximum ? vmaxvq_f64(vmaxq_f64(vmaxq_f64(a, b), vmaxq_f64(c, d)))
                       : vminvq_f64(vminq_f64(vminq_f64(a, b), vminq_f64(c, d)));
    }
    template<bool maximum, int fixed_width = 0>
    static bool nvarray_arg_rows_neon(const double *source, int64_t *target,
                                      Py_ssize_t rows, Py_ssize_t width) noexcept {
        if (fixed_width) width = fixed_width;
        for (Py_ssize_t row = 0; row < rows; ++row, source += width) {
            double best = nvarray_arg_block32<maximum>(source);
            if (std::isnan(best)) return false;
            Py_ssize_t block = 0;
            for (Py_ssize_t i = 32; i < width; i += 32) {
                const double value = nvarray_arg_block32<maximum>(source + i);
                if (std::isnan(value)) return false;
                if (maximum ? value > best : value < best) { best = value; block = i; }
            }
            const auto value = vdupq_n_f64(best);
            Py_ssize_t i = block;
            for (; i + 8 <= block + 32; i += 8) {
                const auto matches = vorrq_u64(
                    vorrq_u64(vceqq_f64(vld1q_f64(source + i), value),
                              vceqq_f64(vld1q_f64(source + i + 2), value)),
                    vorrq_u64(vceqq_f64(vld1q_f64(source + i + 4), value),
                              vceqq_f64(vld1q_f64(source + i + 6), value)));
                if (vgetq_lane_u64(matches, 0) | vgetq_lane_u64(matches, 1)) break;
            }
            while (i < block + 32 && source[i] != best) ++i;
            if (i == block + 32) return false;
            target[row] = i;
        }
        return true;
    }
    #endif

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    template<bool maximum>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2"), noinline))
    #endif
    static bool nvarray_arg_rows_avx2(const double *source, int64_t *target,
                                     Py_ssize_t rows, Py_ssize_t width) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row, source += width) {
            double best = maximum ? -INFINITY : INFINITY;
            Py_ssize_t block = 0;
            for (Py_ssize_t i = 0; i < width; i += 32) {
                auto a = _mm256_loadu_pd(source + i), b = _mm256_loadu_pd(source + i + 4);
                auto c = _mm256_loadu_pd(source + i + 8), d = _mm256_loadu_pd(source + i + 12);
                auto bad = _mm256_or_pd(_mm256_or_pd(_mm256_cmp_pd(a, a, _CMP_UNORD_Q), _mm256_cmp_pd(b, b, _CMP_UNORD_Q)),
                                        _mm256_or_pd(_mm256_cmp_pd(c, c, _CMP_UNORD_Q), _mm256_cmp_pd(d, d, _CMP_UNORD_Q)));
                for (int j = 16; j < 32; j += 4) {
                    auto v = _mm256_loadu_pd(source + i + j);
                    bad = _mm256_or_pd(bad, _mm256_cmp_pd(v, v, _CMP_UNORD_Q));
                    if (j == 16) a = maximum ? _mm256_max_pd(a, v) : _mm256_min_pd(a, v);
                    else if (j == 20) b = maximum ? _mm256_max_pd(b, v) : _mm256_min_pd(b, v);
                    else if (j == 24) c = maximum ? _mm256_max_pd(c, v) : _mm256_min_pd(c, v);
                    else d = maximum ? _mm256_max_pd(d, v) : _mm256_min_pd(d, v);
                }
                if (_mm256_movemask_pd(bad)) return false;
                a = maximum ? _mm256_max_pd(a, b) : _mm256_min_pd(a, b);
                c = maximum ? _mm256_max_pd(c, d) : _mm256_min_pd(c, d);
                a = maximum ? _mm256_max_pd(a, c) : _mm256_min_pd(a, c);
                auto pair = maximum ? _mm_max_pd(_mm256_castpd256_pd128(a), _mm256_extractf128_pd(a, 1))
                                    : _mm_min_pd(_mm256_castpd256_pd128(a), _mm256_extractf128_pd(a, 1));
                const auto other = _mm_unpackhi_pd(pair, pair);
                const double value = _mm_cvtsd_f64(maximum ? _mm_max_sd(pair, other) : _mm_min_sd(pair, other));
                if (i == 0 || (maximum ? value > best : value < best)) { best = value; block = i; }
            }
            const auto value = _mm256_set1_pd(best);
            Py_ssize_t i = block;
            for (; i < block + 32; i += 4) {
                if (_mm256_movemask_pd(_mm256_cmp_pd(_mm256_loadu_pd(source + i), value, _CMP_EQ_OQ))) break;
            }
            while (i < block + 32 && source[i] != best) ++i;
            if (i == block + 32) return false;
            target[row] = i;
        }
        return true;
    }
    #endif

    static bool nvarray_arg_rows(
        const double *source, int64_t *target, Py_ssize_t rows, Py_ssize_t width,
        bool maximum, bool reversed
    ) noexcept {
    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
        if (!reversed && rows >= 8 && width >= 64 && width % 32 == 0 && nvarray_avx2_supported()) {
            const unsigned control = _mm_getcsr();
            if ((control & (_MM_MASK_MASK | UINT32_C(0x8040))) == _MM_MASK_MASK) {
                const bool usable = maximum ? nvarray_arg_rows_avx2<true>(source, target, rows, width)
                                            : nvarray_arg_rows_avx2<false>(source, target, rows, width);
                const unsigned raised = _mm_getcsr() & ~control;
                _mm_setcsr(control);
                return usable && !(raised & _MM_EXCEPT_DENORM);
            }
        }
    #endif
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && (defined(__GNUC__) || defined(__clang__))
        if (!reversed && rows >= 8 && width >= 64 && width % 32 == 0) {
            uint64_t control;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
            constexpr uint64_t mask = UINT64_C(3) << 24 | UINT64_C(3) |
                                      UINT64_C(0x1f) << 8 | UINT64_C(1) << 15;
            fenv_t saved;
            if ((control & mask) || feholdexcept(&saved)) return false;
            const bool usable = width == 128
                ? (maximum ? nvarray_arg_rows_neon<true, 128>(source, target, rows, width)
                           : nvarray_arg_rows_neon<false, 128>(source, target, rows, width))
                : (maximum ? nvarray_arg_rows_neon<true>(source, target, rows, width)
                           : nvarray_arg_rows_neon<false>(source, target, rows, width));
            fesetenv(&saved);
            return usable;
        }
    #endif
    #if NVARRAY_COMPILER_NAN_EXTREMA
        // The original traversal owns all NaN cases, including their flags.
        fenv_t saved;
        if (!nvarray_nan_extreme_default_mode() || feholdexcept(&saved)) return false;
        const bool usable = maximum
            ? nvarray_grouped_arg_rows<true>(source, target, rows, width, reversed)
            : nvarray_grouped_arg_rows<false>(source, target, rows, width, reversed);
        fesetenv(&saved);
        return usable;
    #else
        return false;
    #endif
    }

    """
    void nvarray_three_float_variance(
        const double *, double *, Py_ssize_t, double, bint
    ) noexcept
    double nvarray_nansum_float(const double *data, Py_ssize_t size) noexcept
    double nvarray_nansum_float_strided(
        const double *data,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    bint nvarray_nan_columns(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int op,
    ) noexcept
    int nvarray_nan_rows_portable(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t step,
        bint maximum,
    ) noexcept
    int NVARRAY_COMPILER_NAN_EXTREMA
    bint nvarray_arg_rows(
        const double *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t width,
        bint maximum,
        bint reversed,
    ) noexcept


cdef double _contiguous_squared_sum(double *data, Py_ssize_t n) noexcept:
    cdef double squares[128]
    cdef Py_ssize_t i, middle
    if n > 128:
        middle = (n // 2) & ~7
        return _contiguous_squared_sum(data, middle) + _contiguous_squared_sum(
            data + middle, n - middle
        )
    for i in range(n):
        squares[i] = data[i] * data[i]
    return _contiguous_sum_float(squares, n)


cdef int64_t _strided_sum_integer(
    _bitwise_type *data, Py_ssize_t n, Py_ssize_t step
) noexcept:
    cdef Py_ssize_t i
    cdef int64_t total = 0
    for i in range(n):
        total += _numeric_value(data[i * step])
    return total


cdef double _strided_sum_float(double *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    cdef double total = 0
    for i in range(n):
        total += data[i * step]
    return total


cdef bint _all_float(double *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i = 0, j
    cdef uint64_t magnitude
    cdef unsigned int outside
    if (
        step == 1
        and n >= 64
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        # Preserve the scalar early exit for the first few values. A block of
        # normal nonzero magnitudes (or infinities) needs no FP comparisons.
        for i in range(8):
            if data[i] == 0:
                return False
        i = 8
        while i + 32 <= n:
            outside = 0
            for j in range(i, i + 32):
                magnitude = _float_magnitude_bits(data[j])
                outside |= (
                    magnitude -
                    <uint64_t
                    >0x0010000000000000
                    >
                    <uint64_t
                    >0x7FE0000000000000
                )
            if outside:
                for j in range(i, i + 32):
                    if data[j] == 0:
                        return False
            i += 32
    for j in range(i, n):
        if data[j * step] == 0:
            return False
    return True


cdef bint _all_integer(_bitwise_type *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    if _bitwise_type is not int64_t:
        if n >= 32 and (step == 1 or step == -1):
            return nvarray_arg_first_false(data, n, step) < 0
    for i in range(n):
        if data[i * step] == 0:
            return False
    return True


cdef bint _all_slice(
    nvarray a, Py_ssize_t offset, Py_ssize_t n, Py_ssize_t step
) noexcept:
    if not n:
        return True
    if a._storage.kind == FLOAT:
        return _all_float(<double*>a._storage.data + offset, n, step)
    if a._storage.kind == INT:
        return _all_integer(<int64_t*>a._storage.data + offset, n, step)
    return _all_integer(<unsigned char*>a._storage.data + offset, n, step)


cdef double _float_extreme_accumulate(
    double result, double *data, Py_ssize_t n, Py_ssize_t step, int op
) noexcept:
    cdef Py_ssize_t i
    cdef double x
    for i in range(n):
        x = data[i * step]
        if c_isnan(x) or (
            not c_isnan(result)
            and ((op == 1 and x < result) or (op == 2 and x > result))
        ):
            result = x
    return result


cdef double _small_float_extreme(
    double *data, Py_ssize_t n, Py_ssize_t step, int op
) noexcept:
    cdef double result
    cdef double *start
    cdef Py_ssize_t i
    cdef int status
    if n >= 8 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        status = nvarray_strided_float_extreme(data, n, step, op, &result)
        if status == 1:
            return result
        if status == 0 and (step == 1 or step == -1):
            start = data if step == 1 else data - (n - 1)
            if not nvarray_extreme_has_special(start, n):
                result = _contiguous_extreme(start, n, op)
                if step == -1 and result == 0:
                    for i in range(n):
                        if data[-i] == 0:
                            return data[-i]
                return result
    if n == 1:
        return data[0]
    return _float_extreme_accumulate(data[0], data + step, n - 1, step, op)


cdef _bitwise_type _small_integer_extreme(
    _bitwise_type *data, Py_ssize_t n, Py_ssize_t step, int op
) noexcept:
    cdef Py_ssize_t i
    cdef _bitwise_type x, result = data[0]
    if _bitwise_type is int64_t:
        if n >= 8:
            return nvarray_strided_int_extreme(data, n, step, op)
        for i in range(1, n):
            x = data[i * step]
            if (op == 1 and x < result) or (op == 2 and x > result):
                result = x
        return result
    else:
        if op == 1:
            for i in range(n):
                if data[i * step] == 0:
                    return 0
            return 1
        for i in range(n):
            if data[i * step] != 0:
                return 1
        return 0


cdef void _copy_reduction_identity(
    nvarray source, nvarray output, Py_ssize_t size
) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, step, offset, itemsize
    cdef char *src
    cdef char *dst = <char*>output._storage.data
    if not size:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    step = source._steps[axis]
    itemsize = _itemsize(source._storage.kind)
    for row in range(rows):
        offset = source._linear_offset(row * inner)
        src = <char*>source._storage.data + offset * itemsize
        if step == 1:
            memcpy(dst + row * inner * itemsize, src, inner * itemsize)
        elif source._storage.kind == INT:
            for i in range(inner):
                (<int64_t*>dst)[row * inner + i] = (<int64_t*>src)[i * step]
        elif source._storage.kind == BOOL:
            for i in range(inner):
                (<unsigned char*>dst)[row * inner + i] = (<unsigned char*>src)[i * step]
        else:
            for i in range(inner):
                memcpy(
                    (<double*>dst) + row * inner + i,
                    (<double*>src) + i * step,
                    sizeof(double),
                )


cdef object _reduce(object value, object axis, bint keepdims, int op):
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t ndim = len(
        a._shape
    ), ax, i, j, k, n, size, linear, coord, offset, step
    cdef Py_ssize_t inner, rows, row, inner_axis
    cdef Py_ssize_t dimensions[4]
    cdef Py_ssize_t result_ndim = 0
    cdef tuple output_shape
    cdef nvarray result = None
    cdef int kind, extreme_status
    cdef bint scalar_output
    cdef double acc, x
    cdef double *float_data
    cdef int64_t *int_data
    cdef int64_t *int_result
    cdef unsigned char *bool_data
    cdef int64_t iacc, ix
    cdef uint64_t product
    cdef Py_ssize_t product_start
    if (
        op in (1, 2)
        and axis is None
        and not keepdims
        and ndim == 1
        and a._dims[0] > 0
        and (a._dims[0] <= 3 or a._steps[0] != 1)
    ):
        n = a._dims[0]
        step = a._steps[0]
        if a._storage.kind == FLOAT:
            return _small_float_extreme(
                <double*>a._storage.data + a._offset, n, step, op
            )
        if a._storage.kind == INT:
            return int(
                _small_integer_extreme(
                    <int64_t*>a._storage.data + a._offset, n, step, op
                )
            )
        return bool(
            _small_integer_extreme(
                <unsigned char*>a._storage.data + a._offset, n, step, op
            )
        )
    if op == 3 and axis is None and not keepdims and (ndim == 1 or _is_contiguous(a)):
        n = a._dims[0] if ndim == 1 else _array_size(a)
        step = a._steps[0] if ndim == 1 else 1
        return bool(_all_slice(a, a._offset, n, step))
    if op == 0 and axis is None and not keepdims and (ndim == 1 or _is_contiguous(a)):
        n = a._dims[0] if a._ndim == 1 else _array_size(a)
        step = a._steps[0] if ndim == 1 else 1
        if a._storage.kind == FLOAT:
            if n:
                float_data = <double*>a._storage.data + a._offset
                if step == 1:
                    return _contiguous_sum_float(float_data, n)
                return _strided_sum_float(float_data, n, step)
            return 0.0
        if n:
            if a._storage.kind == INT:
                if step == 1:
                    return int(
                        _contiguous_sum_integer(
                            <int64_t*>a._storage.data + a._offset, n
                        )
                    )
                return int(
                    _strided_sum_integer(<int64_t*>a._storage.data + a._offset, n, step)
                )
            if step == 1:
                return int(
                    _contiguous_sum_integer(
                        <unsigned char*>a._storage.data + a._offset, n
                    )
                )
            return int(
                _strided_sum_integer(
                    <unsigned char*>a._storage.data + a._offset, n, step
                )
            )
        return 0
    if op == 5 and axis is None and not keepdims and (ndim == 1 or _is_contiguous(a)):
        n = a._dims[0] if ndim == 1 else _array_size(a)
        step = a._steps[0] if ndim == 1 else 1
        if a._storage.kind == FLOAT:
            float_data = <double*>a._storage.data + a._offset
            acc = 1.0
            product_start = 0
            if step == 1 and n >= 128:
                product_start = nvarray_leading_zero_product_prefix(float_data, n, &acc)
            for i in range(product_start, n):
                acc *= float_data[i * step]
            return acc
        product = 1
        if a._storage.kind == INT:
            int_data = <int64_t*>a._storage.data + a._offset
            for i in range(n):
                product *= <uint64_t>int_data[i * step]
        else:
            bool_data = <unsigned char*>a._storage.data + a._offset
            if not NVARRAY_COMMON_KERNELS:
                product = _all_integer(bool_data, n, step)
            else:
                for i in range(n):
                    product *= bool_data[i * step] != 0
        return int(<int64_t>product)
    if axis is None:
        ax = -1
        n = a.size
        if keepdims:
            result_ndim = ndim
            for i in range(ndim):
                dimensions[i] = 1
    else:
        ax = operator.index(axis)
        if ax < 0:
            ax += ndim
        if ax < 0 or ax >= ndim:
            raise ValueError("axis out of bounds")
        n = a._shape[ax]
        for i in range(ndim):
            if i != ax or keepdims:
                dimensions[result_ndim] = a._dims[i] if i != ax else 1
                result_ndim += 1
    if op in (1, 2) and n == 0:
        raise ValueError("zero-size array has no identity for min/max")
    output_shape = _layout_tuple(dimensions, result_ndim)
    kind = (
        BOOL
        if op in (3, 4)
        else (INT if op in (0, 5) and a._storage.kind == BOOL else a._storage.kind)
    )
    scalar_output = not output_shape
    if not scalar_output:
        result = _new_array(output_shape, kind, op != 4)
    size = 1 if scalar_output else _shape_size(output_shape)
    if op == 4:
        iacc = _reduce_truth(a, n, ax, size, result, True)
        return bool(iacc) if scalar_output else result
    if op == 5:
        if (
            a._storage.kind == INT
            and ndim == 2
            and ax == 1
            and n >= 8
            and size
            and nvarray_axis1_int64_product(
                <int64_t*>a._storage.data + a._offset, <int64_t*>result._storage.data,
                size,
                n,
                a._steps[0],
                a._steps[1],
            )
        ):
            return result
        if (
            a._storage.kind == INT
            and ndim == 2
            and ax == 0
            and n
            and size >= 4
            and nvarray_axis0_int64_reduce(
                <int64_t*>a._storage.data + a._offset, <int64_t*>result._storage.data,
                n,
                size,
                a._steps[0],
                a._steps[1],
                True,
            )
        ):
            return result
        if (
            kind == FLOAT
            and ndim == 2
            and ax == 1
            and nvarray_axis1_float_reduce(
                <double*>a._storage.data + a._offset, <double*>result._storage.data,
                size,
                n,
                a._steps[0],
                a._steps[1],
                True,
            )
        ):
            return result
        if (
            kind == FLOAT
            and ndim == 2
            and ax == 0
            and n
            and size >= 2
            and (
                a._steps[1] == 1
                or (
                    (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
                    and a._steps[1] == -1
                )
            )
            and a._steps[0] != 1
            and nvarray_axis0_reduce(
                <double*>a._storage.data + a._offset, <double*>result._storage.data,
                n,
                size,
                a._steps[0],
                a._steps[1],
                True,
            )
        ):
            return result
        for i in range(size):
            offset = a._offset
            if ax >= 0:
                linear = i
                for j in range(ndim - 1, -1, -1):
                    if j == ax:
                        continue
                    coord = linear % a._dims[j]
                    linear //= a._dims[j]
                    offset += coord * a._steps[j]
            acc = 1.0
            product = 1
            if ax >= 0 and n:
                step = a._steps[ax]
                if kind == FLOAT:
                    float_data = <double*>a._storage.data + offset
                    for k in range(n):
                        acc *= float_data[k * step]
                elif a._storage.kind == INT:
                    int_data = <int64_t*>a._storage.data + offset
                    for k in range(n):
                        product *= <uint64_t>int_data[k * step]
                else:
                    bool_data = <unsigned char*>a._storage.data + offset
                    if not NVARRAY_COMMON_KERNELS:
                        product = _all_integer(bool_data, n, step)
                    else:
                        for k in range(n):
                            product *= bool_data[k * step] != 0
            elif ax < 0:
                for k in range(n):
                    j = a._linear_offset(k)
                    if kind == FLOAT:
                        acc *= _read_double(a._storage, j)
                    else:
                        product *= <uint64_t>_read_int(a._storage, j)
            if scalar_output:
                return acc if kind == FLOAT else int(<int64_t>product)
            if kind == FLOAT:
                _write_double(result._storage, i, acc)
            else:
                _write_int(result._storage, i, <int64_t>product)
        return result
    if op in (1, 2) and ax >= 0 and n == 1 and not scalar_output:
        _copy_reduction_identity(a, result, size)
        return result
    if op == 3 and _is_contiguous(a) and (ax < 0 or ndim == 1):
        iacc = _all_slice(a, a._offset, n, 1)
        if scalar_output:
            return bool(iacc)
        _write_int(result._storage, 0, iacc)
        return result
    if (
        op == 0
        and kind == FLOAT
        and ndim == 2
        and ax == 1
        and a._steps[1] != 1
        and nvarray_axis1_float_reduce(
            <double*>a._storage.data + a._offset, <double*>result._storage.data,
            size,
            n,
            a._steps[0],
            a._steps[1],
            False,
        )
    ):
        return result
    if op == 0 and _is_contiguous(a) and (ax < 0 or ndim == 1):
        if kind == FLOAT:
            acc = 0
            if n:
                float_data = <double*>a._storage.data + a._offset
                acc = _contiguous_sum_float(float_data, n)
            if scalar_output:
                return acc
            _write_double(result._storage, 0, acc)
        else:
            iacc = 0
            if n:
                if a._storage.kind == INT:
                    iacc = _contiguous_sum_integer(
                        <int64_t*>a._storage.data + a._offset, n
                    )
                else:
                    iacc = _contiguous_sum_integer(
                        <unsigned char*>a._storage.data + a._offset, n
                    )
            if scalar_output:
                return int(iacc)
            _write_int(result._storage, 0, iacc)
        return result
    if (
        op == 0
        and kind == FLOAT
        and ndim == 2
        and ax == 0
        and n
        and size >= 2
        and (
            a._steps[1] == 1
            or (
                (NVARRAY_ARM_NEON or NVARRAY_MSVC_ARM64 or NVARRAY_X64_SSE2)
                and a._steps[1] == -1
            )
        )
        and a._steps[0] != 1
        and nvarray_axis0_reduce(
            <double*>a._storage.data + a._offset, <double*>result._storage.data,
            n,
            size,
            a._steps[0],
            a._steps[1],
            False,
        )
    ):
        return result
    if (
        op == 0
        and a._storage.kind == BOOL
        and ndim == 2
        and ax == 0
        and n
        and size >= 16
        and a._steps[1] in (-1, 1)
    ):
        nvarray_sum_boolean_columns(
            <unsigned char*>a._storage.data + a._offset, <int64_t*>result._storage.data,
            n,
            size,
            a._steps[0],
            a._steps[1],
        )
        return result
    if (
        op == 0
        and a._storage.kind == INT
        and ndim == 2
        and ax == 0
        and n
        and size >= 4
        and nvarray_axis0_int64_reduce(
            <int64_t*>a._storage.data + a._offset, <int64_t*>result._storage.data,
            n,
            size,
            a._steps[0],
            a._steps[1],
            False,
        )
    ):
        return result
    if (
        op == 0
        and ndim == 2
        and ax == 1
        and n
        and size
        and a._storage.kind in (INT, BOOL)
        and nvarray_axis1_integer_sum(
            <char*
            >a._storage.data + a._offset * _itemsize(a._storage.kind),
            <int64_t*
            >result._storage.data,
            size,
            n,
            a._steps[0],
            a._steps[1],
            a._storage.kind == BOOL,
        )
    ):
        return result
    if (
        op in (1, 2)
        and kind == FLOAT
        and ndim == 2
        and ax == 0
        and n
        and size >= 2
        and a._steps[1] in (-1, 1)
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and nvarray_axis0_extreme(
            <double*>a._storage.data + a._offset, <double*>result._storage.data,
            n,
            size,
            a._steps[0],
            a._steps[1],
            op,
        )
        == 1
    ):
        return result
    if (
        op in (1, 2)
        and kind == INT
        and ndim == 2
        and ax == 1
        and n >= 16
        and size
        and a._steps[1] in (-1, 1)
        and not NVARRAY_COMMON_KERNELS
    ):
        # Integer extrema are unchanged by visiting each row in storage order.
        offset = a._offset if a._steps[1] == 1 else a._offset - n + 1
        step = a._steps[0]
        int_data = <int64_t*>a._storage.data + offset
        int_result = <int64_t*>result._storage.data
        for i in range(size):
            int_result[i] = nvarray_strided_int_extreme(int_data + i * step, n, 1, op)
        return result
    if (
        op in (1, 2)
        and kind == INT
        and ndim == 2
        and ax == 0
        and n >= 8
        and size >= 16
        and a._steps[1] in (-1, 1)
    ):
        nvarray_axis0_int_extreme(
            <int64_t*>a._storage.data + a._offset, <int64_t*>result._storage.data,
            n,
            size,
            a._steps[0],
            a._steps[1],
            op,
        )
        return result
    if op in (1, 2) and n and _is_contiguous(a) and (ax < 0 or ndim == 1):
        if kind == FLOAT:
            if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
                extreme_status = nvarray_extreme_neon(
                    <double*>a._storage.data + a._offset, n, op, &acc
                )
                if extreme_status == 0:
                    if n >= 64:
                        extreme_status = nvarray_contiguous_float_extreme(
                            <double*>a._storage.data + a._offset, n, op, &acc
                        )
                    elif not _contains_float_nan(
                        <double*>a._storage.data + a._offset, n
                    ):
                        acc = _contiguous_extreme(
                            <double*>a._storage.data + a._offset, n, op
                        )
                        extreme_status = 1
                if extreme_status == 1:
                    if scalar_output:
                        return acc
                    _write_double(result._storage, 0, acc)
                    return result
        else:
            if kind == INT:
                iacc = _small_integer_extreme(
                    <int64_t*>a._storage.data + a._offset, n, 1, op
                )
            else:
                iacc = _small_integer_extreme(
                    <unsigned char*>a._storage.data + a._offset, n, 1, op
                )
            if scalar_output:
                return bool(iacc) if kind == BOOL else int(iacc)
            _write_int(result._storage, 0, iacc)
            return result
    if op in (0, 3) and ax < 0 and ndim > 1:
        acc = 0
        iacc = 1 if op == 3 else 0
        if n:
            inner_axis = ndim - 1
            while inner_axis > 0 and a._dims[inner_axis] == 1:
                inner_axis -= 1
            inner = a._dims[inner_axis]
            rows = n // inner
            step = a._steps[inner_axis]
            for row in range(rows):
                offset = a._linear_offset(row * inner)
                if op == 3:
                    if not _all_slice(a, offset, inner, step):
                        iacc = 0
                        break
                elif kind == FLOAT:
                    float_data = <double*>a._storage.data + offset
                    for k in range(inner):
                        acc += float_data[k * step]
                elif a._storage.kind == INT:
                    for k in range(inner):
                        iacc += (<int64_t*>a._storage.data)[offset + k * step]
                else:
                    for k in range(inner):
                        iacc += (<unsigned char*>a._storage.data)[
                            offset + k * step
                        ] != 0
        if scalar_output:
            if op == 3:
                return bool(iacc)
            return acc if kind == FLOAT else int(iacc)
        if kind == FLOAT:
            _write_double(result._storage, 0, acc)
        else:
            _write_int(result._storage, 0, iacc)
        return result
    if op in (1, 2) and ax < 0 and ndim > 1 and kind != FLOAT:
        inner_axis = ndim - 1
        while inner_axis > 0 and a._dims[inner_axis] == 1:
            inner_axis -= 1
        inner = a._dims[inner_axis]
        rows = n // inner
        step = a._steps[inner_axis]
        iacc = _read_int(a._storage, a._offset)
        for row in range(rows):
            offset = a._linear_offset(row * inner)
            if kind == INT:
                ix = _small_integer_extreme(
                    <int64_t*>a._storage.data + offset, inner, step, op
                )
            else:
                ix = _small_integer_extreme(
                    <unsigned char*>a._storage.data + offset, inner, step, op
                )
            if (op == 1 and ix < iacc) or (op == 2 and ix > iacc):
                iacc = ix
            if kind == BOOL and ((op == 1 and iacc == 0) or (op == 2 and iacc != 0)):
                break
        if scalar_output:
            return bool(iacc) if kind == BOOL else int(iacc)
        _write_int(result._storage, 0, iacc)
        return result
    if op in (1, 2) and ax < 0 and ndim > 1 and kind == FLOAT:
        inner_axis = ndim - 1
        while inner_axis > 0 and a._dims[inner_axis] == 1:
            inner_axis -= 1
        inner = a._dims[inner_axis]
        rows = n // inner
        step = a._steps[inner_axis]
        acc = (<double*>a._storage.data)[a._offset]
        for row in range(rows):
            offset = a._linear_offset(row * inner)
            float_data = <double*>a._storage.data + offset
            if row == 0:
                if inner > 1:
                    acc = _float_extreme_accumulate(
                        acc, float_data + step, inner - 1, step, op
                    )
            else:
                acc = _float_extreme_accumulate(acc, float_data, inner, step, op)
        if scalar_output:
            return acc
        _write_double(result._storage, 0, acc)
        return result
    for i in range(size):
        offset = a._offset
        if ax >= 0:
            linear = i
            for j in range(ndim - 1, -1, -1):
                if j == ax:
                    continue
                coord = linear % a._dims[j]
                linear //= a._dims[j]
                offset += coord * a._steps[j]
        acc = 1 if op == 3 else 0
        iacc = 1 if op == 3 else 0
        if op == 0 and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            if n:
                if kind == FLOAT:
                    float_data = <double*>a._storage.data + offset
                    if step == 1:
                        acc = _contiguous_sum_float(float_data, n)
                    else:
                        acc = _strided_sum_float(float_data, n, step)
                elif a._storage.kind == INT:
                    if step == 1:
                        iacc = _contiguous_sum_integer(
                            <int64_t*>a._storage.data + offset, n
                        )
                    else:
                        iacc = _strided_sum_integer(
                            <int64_t*>a._storage.data + offset, n, step
                        )
                else:
                    if step == 1:
                        iacc = _contiguous_sum_integer(
                            <unsigned char*>a._storage.data + offset, n
                        )
                    else:
                        iacc = _strided_sum_integer(
                            <unsigned char*>a._storage.data + offset, n, step
                        )
        elif op == 3 and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            iacc = _all_slice(a, offset, n, step)
        elif op in (1, 2) and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            if kind == FLOAT:
                acc = _small_float_extreme(
                    <double*>a._storage.data + offset, n, step, op
                )
            elif kind == INT:
                iacc = _small_integer_extreme(
                    <int64_t*>a._storage.data + offset, n, step, op
                )
            else:
                iacc = _small_integer_extreme(
                    <unsigned char*>a._storage.data + offset, n, step, op
                )
        else:
            for k in range(n):
                j = a._linear_offset(k) if ax < 0 else offset + k * a._steps[ax]
                if a._storage.kind == FLOAT:
                    x = _read_double(a._storage, j)
                    if op == 0:
                        acc += x
                    elif op == 3:
                        iacc = iacc and x != 0
                    elif (
                        k == 0
                        or c_isnan(x)
                        or (
                            not c_isnan(acc)
                            and ((op == 1 and x < acc) or (op == 2 and x > acc))
                        )
                    ):
                        acc = x
                else:
                    ix = _read_int(a._storage, j)
                    if op == 0:
                        iacc += ix
                    elif op == 3:
                        iacc = iacc and ix != 0
                    elif k == 0 or (op == 1 and ix < iacc) or (op == 2 and ix > iacc):
                        iacc = ix
        if scalar_output:
            if kind == FLOAT:
                return acc
            return bool(iacc) if kind == BOOL else int(iacc)
        if kind == FLOAT:
            _write_double(result._storage, i, acc)
        else:
            _write_int(result._storage, i, iacc)
    return result


@cython.cdivision(True)
cdef void _sum_mean_3d(nvarray a, nvarray result, bint *reduced, int kind) noexcept:
    cdef Py_ssize_t i, j, k, offset, target, stride = 1
    cdef Py_ssize_t steps[3]
    cdef double *floats = <double*>a._storage.data
    cdef double *float_result = <double*>result._storage.data + result._offset
    cdef const double *row
    cdef Py_ssize_t column_step = a._steps[2]
    cdef double first, second, third
    cdef unsigned char first_truth, second_truth, third_truth
    cdef int64_t *ints = <int64_t*>a._storage.data
    cdef int64_t *int_result = <int64_t*>result._storage.data + result._offset
    cdef unsigned char *bools = <unsigned char*>a._storage.data
    cdef unsigned char *bool_result = <unsigned char*>result._storage.data + result._offset
    for i in range(2, -1, -1):
        steps[i] = 0 if reduced[i] else stride
        if not reduced[i]:
            stride *= a._dims[i]
    if (
        kind == FLOAT
        and not reduced[0]
        and reduced[1]
        and not reduced[2]
        and a._dims[2] == 3
        and a._steps[2] == 1
        and nvarray_can_reorder_float_columns(True, 3, 1, 3)
    ):
        for i in range(a._dims[0]):
            offset = a._offset + i * a._steps[0]
            first = second = third = 0.0
            for j in range(a._dims[1]):
                row = floats + offset + j * a._steps[1]
                first += row[0]
                second += row[1]
                third += row[2]
            float_result[3 * i] = first
            float_result[3 * i + 1] = second
            float_result[3 * i + 2] = third
    elif kind == BOOL and a._storage.kind == FLOAT:
        for i in range(a._dims[0]):
            offset = a._offset + i * a._steps[0]
            first_truth = second_truth = third_truth = 0
            for j in range(a._dims[1]):
                row = floats + offset + j * a._steps[1]
                first_truth |= <unsigned char>(row[0] != 0)
                second_truth |= <unsigned char>(row[1] != 0)
                third_truth |= <unsigned char>(row[2] != 0)
            bool_result[3 * i] = first_truth
            bool_result[3 * i + 1] = second_truth
            bool_result[3 * i + 2] = third_truth
    elif kind == FLOAT and not reduced[2] and a._steps[2] == 1:
        for i in range(a._dims[0]):
            for j in range(a._dims[1]):
                offset = a._offset + i * a._steps[0] + j * a._steps[1]
                target = i * steps[0] + j * steps[1]
                for k in range(a._dims[2]):
                    float_result[target + k] += floats[offset + k]
    elif (
        kind == FLOAT
        and reduced[2]
        and nvarray_can_reorder_float_columns(True, 1, 1, 1)
    ):
        for i in range(a._dims[0]):
            for j in range(a._dims[1]):
                row = floats + a._offset + i * a._steps[0] + j * a._steps[1]
                target = i * steps[0] + j * steps[1]
                first = float_result[target]
                for k in range(a._dims[2]):
                    first += row[k * column_step]
                float_result[target] = first
    elif kind == FLOAT:
        for i in range(a._dims[0]):
            for j in range(a._dims[1]):
                offset = a._offset + i * a._steps[0] + j * a._steps[1]
                target = i * steps[0] + j * steps[1]
                for k in range(a._dims[2]):
                    float_result[target + k * steps[2]] += floats[
                        offset + k * a._steps[2]
                    ]
    elif kind == INT:
        for i in range(a._dims[0]):
            for j in range(a._dims[1]):
                offset = a._offset + i * a._steps[0] + j * a._steps[1]
                target = i * steps[0] + j * steps[1]
                for k in range(a._dims[2]):
                    int_result[target + k * steps[2]] = <int64_t>(
                        <uint64_t
                        >int_result[target + k * steps[2]] +
                        <uint64_t
                        >ints[offset + k * a._steps[2]]
                    )
    else:
        for i in range(a._dims[0]):
            for j in range(a._dims[1]):
                offset = a._offset + i * a._steps[0] + j * a._steps[1]
                target = i * steps[0] + j * steps[1]
                for k in range(a._dims[2]):
                    bool_result[target + k * steps[2]] = (
                        bool_result[target + k * steps[2]] != 0
                        or bools[offset + k * a._steps[2]] != 0
                    )


cdef enum:
    _ROW_MIN = 9
    _ROW_MAX = 10
    _ROW_ALL = 11
    _ROW_ANY = 12
    _ROW_PROD = 13
    _ROW_PTP = 14


cdef extern from "_kernels/arithmetic.h":
    void nvarray_short_column_sum(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t column_step,
        bint mean,
    ) noexcept
    void nvarray_short_column_truth(
        const double *source,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t column_step,
        bint all_values,
    ) noexcept


cdef object _short_row_reduce(
    object value,
    object axis,
    bint keepdims,
    object dtype,
    object out,
    int op,
    double correction=0,
):
    # Ops: sum, mean, argmin, argmax, nanmin, nanmax, nansum, var, std.
    cdef nvarray a, result, output = None
    cdef tuple shape
    cdef Py_ssize_t i, j, n, rows, best, start = 0
    cdef int kind, result_kind, status
    cdef double *source
    cdef double *target
    cdef int64_t *indices
    cdef int64_t *integer_source
    cdef unsigned char *truth
    cdef uint64_t product
    cdef double x, total, center, denominator
    cdef double squares[16]
    cdef volatile double difference
    cdef bint found, missing = False, column_rows = False
    if type(value) is not nvarray or type(axis) is not int:
        return _ARG_MISSING
    a = value
    kind = a._storage.kind
    column_rows = (
        a._ndim == 2
        and kind == FLOAT
        and a._dims[0] >= 32
        and 2 <= a._dims[1] <= 16
        and a._steps[0] == 1
        and a._steps[1] != 1
        and op in (0, 1, _ROW_MIN, _ROW_MAX, _ROW_ALL, _ROW_ANY)
        and nvarray_can_reorder_float_elements()
    )
    if (
        a._ndim < 2
        or axis not in (-1, a._ndim - 1)
        or (kind != FLOAT and not (op == _ROW_PROD and kind == INT))
        or (not column_rows and not _is_contiguous(a))
    ):
        return _ARG_MISSING
    if dtype is not None and _dtype_code(dtype) != FLOAT:
        return _ARG_MISSING
    n = a._dims[a._ndim - 1]
    if (
        n == 0
        or (n > 16 and op not in (4, 5, 6))
        or (op in (7, 8) and correction >= n)
        or (op == _ROW_PTP and n != 3)
    ):
        return _ARG_MISSING
    if op in (7, 8):
        if (
            not NVARRAY_IEEE_BINARY64
            or sizeof(double) != sizeof(uint64_t)
            or (c_isnan(correction) or c_isinf(correction))
        ):
            return _ARG_MISSING
        source = <double*>a._storage.data + a._offset
        for i in range(_array_size(a)):
            if _float_magnitude_bits(source[i]) > <uint64_t>0x54B249AD2594C37D:
                return _ARG_MISSING
    shape = a._shape[: a._ndim - 1] + ((1,) if keepdims else ())
    rows = _shape_size(shape)
    result_kind = BOOL if op in (_ROW_ALL, _ROW_ANY) else INT if op in (2, 3) else kind
    if out is not None:
        if op < _ROW_MIN:
            out = _normalize_out(out)
        if type(out) is not nvarray:
            return _ARG_MISSING
        output = out
        if (
            output._shape != shape
            or output._storage.kind != result_kind
            or (op >= _ROW_MIN and output._storage.readonly)
            or not _is_contiguous(output)
            or _strided_storage_overlaps_output(a, output, rows)
        ):
            return _ARG_MISSING
        output._require_writable()
        if (
            rows
            and n > 16
            and op in (4, 5)
            and (
                rows * n > 512
                or _contains_nan(<double*>a._storage.data + a._offset, rows * n)
            )
        ):
            # Stage before any warning. For small inputs the scan can save an allocation.
            result = _new_array(shape, result_kind, False)
        else:
            result = output
    else:
        result = _new_array(shape, result_kind, False)
    if not rows:
        return result
    if kind == INT:
        integer_source = <int64_t*>a._storage.data + a._offset
        indices = <int64_t*>result._storage.data + result._offset
        for i in range(rows):
            product = 1
            for j in range(n):
                product *= <uint64_t>integer_source[i * n + j]
            indices[i] = <int64_t>product
        return result
    source = <double*>a._storage.data + a._offset
    if column_rows:
        if op in (_ROW_ALL, _ROW_ANY):
            nvarray_short_column_truth(
                source, <unsigned char*>result._storage.data + result._offset,
                rows,
                n,
                a._steps[1],
                op == _ROW_ALL,
            )
            return result
        target = <double*>result._storage.data + result._offset
        if op <= 1:
            nvarray_short_column_sum(source, target, rows, n, a._steps[1], op == 1)
            # Retain the original scalar path's NaN operand selection.
            if _contains_float_nan(target, rows):
                return _ARG_MISSING
        elif (
            nvarray_axis0_extreme(
                source,
                target,
                n,
                rows,
                a._steps[1],
                1,
                1 if op == _ROW_MIN else 2,
            )
            != 1
        ):
            for i in range(rows):
                target[i] = _small_float_extreme(
                    source + i,
                    n,
                    a._steps[1],
                    1 if op == _ROW_MIN else 2,
                )
        return result
    if op in (_ROW_ALL, _ROW_ANY):
        truth = <unsigned char*>result._storage.data + result._offset
        if n == 3:
            if op == _ROW_ALL:
                for i in range(rows):
                    truth[i] = (
                        source[3 * i] != 0
                        and source[3 * i + 1] != 0
                        and source[3 * i + 2] != 0
                    )
            else:
                for i in range(rows):
                    truth[i] = (
                        source[3 * i] != 0
                        or source[3 * i + 1] != 0
                        or source[3 * i + 2] != 0
                    )
            return result
        for i in range(rows):
            found = op == _ROW_ALL
            for j in range(n):
                if (source[i * n + j] != 0) != found:
                    found = not found
                    break
            truth[i] = found
        return result
    target = <double*>result._storage.data + result._offset
    if n > 16 and op == 6:
        for i in range(rows):
            target[i] = nvarray_nansum_float(source + i * n, n)
        return result
    if NVARRAY_IEEE_BINARY64 and rows >= 8 and n >= 32 and op in (4, 5):
        status = -1
        if NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2:
            status = nvarray_nan_extreme_matrix(
                source, target, rows, n, n, 1, 0, op == 5
            )
        if status < 0 and not NVARRAY_ARM64_KERNELS:
            status = nvarray_nan_rows_portable(source, target, rows, n, n, 1, op == 5)
        if status >= 0:
            if status:
                warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
            return (
                _copy_output(result, output)
                if output is not None and output is not result
                else result
            )
    if op == _ROW_PTP:
        return result if nvarray_ptp_three_rows(source, target, rows) else _ARG_MISSING
    if op in (_ROW_MIN, _ROW_MAX):
        for i in range(rows):
            target[i] = _small_float_extreme(
                source + i * n, n, 1, 1 if op == _ROW_MIN else 2
            )
        return result
    if op == _ROW_PROD:
        for i in range(rows):
            total = 1.0
            for j in range(n):
                total *= source[i * n + j]
            target[i] = total
        return result
    indices = <int64_t*>result._storage.data + result._offset
    denominator = n - correction
    if n == 3 and op in (7, 8) and nvarray_can_reorder_float_elements():
        nvarray_three_float_variance(source, target, rows, denominator, op == 8)
        return (
            _copy_output(result, output)
            if output is not None and output is not result
            else result
        )
    if n == 3 and op in (2, 3):
        start = nvarray_arg_three_rows(source, indices, rows, op == 3)
    for i in range(start, rows):
        if op <= 1:
            total = _contiguous_sum_float(source + i * n, n)
            target[i] = total / n if op == 1 else total
        elif op in (2, 3):
            total, best = source[i * n], 0
            for j in range(1, n):
                x = source[i * n + j]
                if not c_isnan(total) and (
                    c_isnan(x) or (x > total if op == 3 else x < total)
                ):
                    total, best = x, j
            indices[i] = best
        elif op in (4, 5):
            total = -INFINITY if op == 5 else INFINITY
            found = _accumulate_nan_extreme(source + i * n, n, 1, op == 5, &total)
            if not found:
                total = NAN
            target[i] = total
            missing |= not found
        elif op == 6:
            total = 0
            for j in range(n):
                x = source[i * n + j]
                if not c_isnan(x):
                    total += x
            target[i] = total
        else:
            center = _contiguous_sum_float(source + i * n, n) / n
            for j in range(n):
                difference = source[i * n + j] - center
                squares[j] = difference * difference
            total = _contiguous_sum_float(squares, n) / denominator
            target[i] = c_sqrt(total) if op == 8 else total
    if missing:
        warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
    return (
        _copy_output(result, output)
        if output is not None and output is not result
        else result
    )


@cython.cdivision(True)
cdef void _sum_mean_strided(
    nvarray a,
    const _numeric_input *source,
    _numeric_input *target,
    const bint *reduced,
    Py_ssize_t size,
) noexcept:
    cdef _BroadcastRows rows
    cdef Py_ssize_t last = a._ndim - 1, stride = 1, axis, row, i
    cdef const _numeric_input *src
    cdef _numeric_input *dst
    rows.ndim = a._ndim
    rows.inner = a._dims[last]
    rows.rows = size // rows.inner
    rows.ai = 0
    rows.bi = 0
    rows.step_a = a._steps[last]
    rows.step_b = 0 if reduced[last] else 1
    if not reduced[last]:
        stride = rows.inner
    for axis in range(last - 1, -1, -1):
        rows.coordinates[axis] = 0
        rows.dims[axis] = a._dims[axis]
        rows.a_steps[axis] = a._steps[axis] if rows.dims[axis] > 1 else 0
        rows.b_steps[axis] = 0 if reduced[axis] else stride
        if not reduced[axis]:
            stride *= rows.dims[axis]
    for row in range(rows.rows):
        src = source + rows.ai
        dst = target + rows.bi
        for i in range(rows.inner):
            if _numeric_input is double:
                # Keep the scalar accumulator first when both operands are NaNs.
                (<volatile double*>dst)[i * rows.step_b] += src[i * rows.step_a]
            elif _numeric_input is int64_t:
                dst[i * rows.step_b] = <int64_t>(
                    <uint64_t>dst[i * rows.step_b] + <uint64_t>src[i * rows.step_a]
                )
            else:
                dst[i * rows.step_b] = (
                    dst[i * rows.step_b] != 0 or src[i * rows.step_a] != 0
                )
        if row + 1 < rows.rows:
            _broadcast_rows_next(&rows)


cdef extern from *:
    """
    static inline int64_t nvarray_empty_integer_mean() noexcept {
        // NumPy's empty integer mean uses the native invalid conversion
        // result. Express it directly instead of casting NaN to an integer.
    #if defined(__aarch64__) || defined(_M_ARM64)
        return 0;
    #else
        return INT64_MIN;
    #endif
    }
    """
    int64_t nvarray_empty_integer_mean() noexcept


cdef object _sum_mean_options(
    object value, object axis, bint keepdims, object dtype, object out, bint is_mean
):
    cdef nvarray a = _as_array(value), result, output = None
    cdef tuple axes = (
        tuple(range(a._ndim)) if axis is None else _axes_tuple(axis, a._ndim)
    )
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t result_ndim = 0
    cdef tuple shape
    cdef Py_ssize_t i, j, count, size, mean_count = 1, output_size
    cdef bint reduced[4]
    cdef int kind
    cdef int64_t invalid_integer = 0
    cdef double x
    cdef double *float_source
    cdef double *float_target
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef bint fuse_float_truth, sum_boolean_matrix
    if dtype is None:
        kind = FLOAT if is_mean or a._storage.kind == FLOAT else INT
    else:
        kind = _dtype_code(dtype)
    # Fuse the cast and OR reduction when the comparisons can run with a
    # new output, three contiguous columns, and floating-point traps masked.
    fuse_float_truth = (
        kind == BOOL
        and out is None
        and type(a) is nvarray
        and a._storage.kind == FLOAT
        and a._ndim == 3
        and a._dims[2] == 3
        and axes == (1,)
        and _is_contiguous(a)
        and nvarray_can_reorder_float_columns(True, 3, 1, 3)
    )
    sum_boolean_matrix = (
        not is_mean
        and kind == INT
        and type(a) is nvarray
        and a._storage.kind == BOOL
        and a._ndim == 2
        and axes in ((0,), (1,))
        and a._dims[0]
        and a._dims[1] >= 16
        and a._steps[1] in (-1, 1)
    )
    if a._storage.kind != kind and not fuse_float_truth and not sum_boolean_matrix:
        a = a.astype(_dtype_object(kind))
    for j in range(a._ndim):
        reduced[j] = j in axes
        if reduced[j]:
            if is_mean:
                mean_count *= a._dims[j]
        if not reduced[j] or keepdims:
            dims[result_ndim] = 1 if reduced[j] else a._dims[j]
            result_ndim += 1
    shape = _layout_tuple(dims, result_ndim)
    size = _array_size(a)
    if out is not None:
        output = _require_output(out, not shape)
        if output._shape != shape:
            raise ValueError("out must have the exact result shape")
        if output._storage.kind != kind:
            return _store_result(
                _sum_mean_options(value, axis, keepdims, dtype, None, is_mean),
                output,
                "unsafe",
                False,
            )
    if (
        output is not None
        and _is_contiguous(output)
        and not _strided_storage_overlaps_output(a, output, _shape_size(shape))
    ):
        result = output
        output_size = _shape_size(shape)
        if output_size and not sum_boolean_matrix:
            memset(
                <char*>result._storage.data + result._offset * _itemsize(kind),
                0,
                output_size * _itemsize(kind),
            )
    else:
        result = _new_array(shape if shape else (1,), kind, not sum_boolean_matrix)
    if sum_boolean_matrix:
        int_target = <int64_t*>result._storage.data + result._offset
        if axes == (1,):
            _sum_boolean_rows_into(a, int_target)
        else:
            nvarray_sum_boolean_columns(
                <unsigned char*>a._storage.data + a._offset,
                int_target,
                a._dims[0],
                a._dims[1],
                a._steps[0],
                a._steps[1],
            )
        return _copy_output(result, output) if output is not None else result
    if (
        size
        and not is_mean
        and kind == INT
        and a._ndim == 2
        and axes == (1,)
        and nvarray_axis1_integer_sum(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >result._storage.data + result._offset,
            a._dims[0],
            a._dims[1],
            a._steps[0],
            a._steps[1],
            False,
        )
    ):
        size = 0
    if size and axes == (a._ndim - 1,) and _is_contiguous(a) and kind in (FLOAT, INT):
        count = a._dims[a._ndim - 1]
        output_size = size // count
        if kind == FLOAT:
            float_source = <double*>a._storage.data + a._offset
            float_target = <double*>result._storage.data + result._offset
            for i in range(output_size):
                float_target[i] = _contiguous_sum_float(float_source + i * count, count)
        else:
            int_target = <int64_t*>result._storage.data + result._offset
            if a._storage.kind == INT:
                int_source = <int64_t*>a._storage.data + a._offset
                for i in range(output_size):
                    int_target[i] = _contiguous_sum_integer(
                        int_source + i * count, count
                    )
            else:
                bool_source = <unsigned char*>a._storage.data + a._offset
                for i in range(output_size):
                    int_target[i] = _contiguous_sum_integer(
                        bool_source + i * count, count
                    )
        size = 0
    if (
        size
        and not is_mean
        and kind == INT
        and a._ndim == 2
        and axes == (0,)
        and nvarray_axis0_int64_reduce(
            <int64_t*
            >a._storage.data + a._offset,
            <int64_t*
            >result._storage.data + result._offset,
            a._dims[0],
            a._dims[1],
            a._steps[0],
            a._steps[1],
            False,
        )
    ):
        size = 0
    if size and a._ndim == 3:
        _sum_mean_3d(a, result, reduced, kind)
        size = 0
    if size:
        if kind == FLOAT:
            _sum_mean_strided(
                a,
                <double*
                >a._storage.data + a._offset,
                <double*
                >result._storage.data + result._offset,
                reduced,
                size,
            )
        elif kind == INT:
            _sum_mean_strided(
                a,
                <int64_t*
                >a._storage.data + a._offset,
                <int64_t*
                >result._storage.data + result._offset,
                reduced,
                size,
            )
        else:
            _sum_mean_strided(
                a,
                <unsigned char*
                >a._storage.data + a._offset,
                <unsigned char*
                >result._storage.data + result._offset,
                reduced,
                size,
            )
    if is_mean:
        if not mean_count:
            if result.size and kind == INT:
                invalid_integer = nvarray_empty_integer_mean()
                warnings.warn(
                    "invalid value encountered in cast", RuntimeWarning, stacklevel=2
                )
            for i in range(result._offset, result._offset + result.size):
                if kind == FLOAT:
                    _write_double(result._storage, i, NAN)
                elif kind == INT:
                    _write_int(result._storage, i, invalid_integer)
                else:
                    _write_int(result._storage, i, 1)
            warnings.warn("Mean of empty slice.", RuntimeWarning, stacklevel=2)
        elif kind == FLOAT:
            float_target = <double*>result._storage.data + result._offset
            x = <double>mean_count
            with cython.cdivision(True):
                for i in range(result.size):
                    float_target[i] /= x
        elif kind == INT:
            int_target = <int64_t*>result._storage.data + result._offset
            for i in range(result.size):
                int_target[i] = <int64_t>(<double>int_target[i] / mean_count)
    if output is not None:
        return _copy_output(result, output)
    return result if shape else result._get(0)


cdef inline void _sum_boolean_rows_into(nvarray source, int64_t *target) noexcept:
    cdef Py_ssize_t row, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0]
    cdef unsigned char *values = <unsigned char*>source._storage.data + source._offset
    if source._steps[1] == -1:
        values -= columns - 1
    for row in range(rows):
        target[row] = _contiguous_sum_integer(values + row * row_step, columns)


cdef nvarray _sum_boolean_rows(nvarray source, bint keepdims):
    cdef Py_ssize_t rows = source._dims[0]
    cdef tuple shape = (rows,)
    cdef nvarray result
    if keepdims:
        shape = (rows, 1)
    result = _new_array(shape, INT, False)
    _sum_boolean_rows_into(source, <int64_t*>result._storage.data)
    return result


def sum(value, axis=None, keepdims=False, *, dtype=None, out=None):
    """Sum over axes, with optional dtype and output.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    cdef nvarray matrix
    if (
        not NVARRAY_COMMON_KERNELS
        and dtype is None
        and out is None
        and type(value) is nvarray
        and type(axis) is int
        and axis in (-1, 1)
        and type(keepdims) is bool
    ):
        matrix = value
        if (
            matrix._ndim == 2
            and matrix._storage.kind == BOOL
            and matrix._dims[0]
            and matrix._dims[1] >= 16
            and matrix._steps[1] in (-1, 1)
        ):
            return _sum_boolean_rows(matrix, keepdims)
    direct_rows = _short_row_reduce(value, axis, keepdims, dtype, out, 0)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        out = _normalize_out(out)

    if dtype is None and out is None and not isinstance(axis, tuple):
        return _reduce(value, axis, keepdims, 0)
    return _sum_mean_options(value, axis, keepdims, dtype, out, False)


cdef inline bint _has_nonempty_boolean_columns(
    object value, object axis, object keepdims
):
    # A single row retains the raw Boolean bytes in the extrema identity copy.
    return (
        not NVARRAY_COMMON_KERNELS
        and type(value) is nvarray
        and (<nvarray>value)._storage.kind == BOOL
        and (<nvarray>value)._ndim == 2
        and (<nvarray>value)._dims[0] > 1
        and type(axis) is int
        and axis in (-2, 0)
        and type(keepdims) is bool
    )


def amin(value, axis=None, keepdims=False, out=None):
    """Find minimum values along an axis.

    Find the minimum over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if out is None and _has_nonempty_boolean_columns(value, axis, keepdims):
        return _all_boolean_columns(<nvarray>value, keepdims)
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_MIN)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if out is not None:
        return _store_result(
            amin(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )

    return _reduce(value, axis, keepdims, 1)


def amax(value, axis=None, keepdims=False, out=None):
    """Find maximum values along an axis.

    Find the maximum over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if out is None and _has_nonempty_boolean_columns(value, axis, keepdims):
        return _any_boolean_columns(<nvarray>value, keepdims)
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_MAX)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if out is not None:
        return _store_result(
            amax(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )

    return _reduce(value, axis, keepdims, 2)


cdef nvarray _all_boolean_columns(nvarray source, bint keepdims):
    cdef Py_ssize_t column, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef tuple shape = (columns,)
    cdef nvarray result
    cdef unsigned char *values
    cdef unsigned char *target
    if keepdims:
        shape = (1, columns)
    result = _new_array(shape, BOOL, False)
    target = <unsigned char*>result._storage.data + result._offset
    if not rows:
        if columns:
            memset(target, 1, columns)
        return result
    values = <unsigned char*>source._storage.data + source._offset
    for column in range(columns):
        target[column] = _all_integer(values + column * column_step, rows, row_step)
    return result


cdef inline bint _is_boolean_row_truth(object value, object axis, object keepdims):
    return (
        not NVARRAY_COMMON_KERNELS
        and type(value) is nvarray
        and (<nvarray>value)._storage.kind == BOOL
        and (<nvarray>value)._ndim == 2
        and type(axis) is int
        and axis in (-1, 1)
        and type(keepdims) is bool
    )


cdef nvarray _reduce_boolean_rows(nvarray source, bint keepdims, bint require_all):
    cdef Py_ssize_t row, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef tuple shape = (rows,)
    cdef nvarray result
    cdef unsigned char *values
    cdef unsigned char *target
    if keepdims:
        shape = (rows, 1)
    result = _new_array(shape, BOOL, False)
    if not rows:
        return result
    target = <unsigned char*>result._storage.data
    if not columns:
        memset(target, require_all, rows)
        return result
    values = <unsigned char*>source._storage.data + source._offset
    if require_all:
        for row in range(rows):
            target[row] = _all_integer(values + row * row_step, columns, column_step)
    else:
        for row in range(rows):
            target[row] = _small_integer_extreme(
                values + row * row_step,
                columns,
                column_step,
                2,
            )
    return result


def all(value, axis=None, keepdims=False, out=None):
    """Test whether all elements are true.

    Test whether all elements are true over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(value) is nvarray
        and type(axis) is int
        and axis in (-2, 0)
        and type(keepdims) is bool
        and (<nvarray>value)._ndim == 2
        and (<nvarray>value)._storage.kind == BOOL
    ):
        return _all_boolean_columns(<nvarray>value, keepdims)
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_ALL)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if out is not None:
        return _store_result(
            all(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )
    if _is_boolean_row_truth(value, axis, keepdims):
        return _reduce_boolean_rows(<nvarray>value, keepdims, True)

    return _reduce(value, axis, keepdims, 3)


cdef nvarray _any_boolean_columns(nvarray source, bint keepdims):
    cdef Py_ssize_t column, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef tuple shape = (columns,)
    cdef nvarray result
    cdef unsigned char *values
    cdef unsigned char *target
    if keepdims:
        shape = (1, columns)
    result = _new_array(shape, BOOL, not rows)
    if rows and columns:
        values = <unsigned char*>source._storage.data + source._offset
        target = <unsigned char*>result._storage.data
        for column in range(columns):
            target[column] = _small_integer_extreme(
                values + column * column_step,
                rows,
                row_step,
                2,
            )
    return result


def any(value, axis=None, keepdims=False, out=None):
    """Test whether any element is true.

    Test whether any element is true over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if (
        not NVARRAY_COMMON_KERNELS
        and out is None
        and type(value) is nvarray
        and (<nvarray>value)._storage.kind == BOOL
        and (<nvarray>value)._ndim == 2
        and type(axis) is int
        and axis in (-2, 0)
        and type(keepdims) is bool
    ):
        return _any_boolean_columns(<nvarray>value, keepdims)
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_ANY)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if out is not None:
        return _store_result(
            any(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )
    if _is_boolean_row_truth(value, axis, keepdims):
        return _reduce_boolean_rows(<nvarray>value, keepdims, False)

    return _reduce(value, axis, keepdims, 4)


def prod(value, axis=None, keepdims=False, out=None, *, dtype=None):
    """Compute products along an axis.

    `dtype` selects float, int, or bool accumulation.
    Multiply elements over one axis or the entire array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if dtype is None:
        direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_PROD)
        if direct_rows is not _ARG_MISSING:
            return direct_rows
    if out is not None:
        return _store_result(
            prod(value, axis=axis, keepdims=keepdims, dtype=dtype), out, "unsafe", False
        )

    if dtype is None:
        return _reduce(value, axis, keepdims, 5)
    a = _as_array(value).astype(dtype)
    direct_rows = _short_row_reduce(a, axis, keepdims, None, None, _ROW_PROD)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    result = _reduce(a, axis, keepdims, 5)
    return asarray(result, dtype=dtype)


cdef extern from *:
    """
    static Py_ssize_t nvarray_arg_first_false(
        const unsigned char *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept {
        if (step == 1) {
            const auto *zero = static_cast<const unsigned char *>(std::memchr(data, 0, size));
            return zero ? zero - data : -1;
        }
        constexpr Py_ssize_t block = 64;
        for (Py_ssize_t i = 0; i < size; i += block) {
            const Py_ssize_t width = std::min(block, size - i);
            if (std::memchr(data - i - (width - 1), 0, width)) {
                for (Py_ssize_t j = i; j < i + width; ++j)
                    if (!data[-j]) return j;
            }
        }
        return -1;
    }
    """
    Py_ssize_t nvarray_arg_first_false(
        const unsigned char *data,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept


cdef inline _extreme_type _arg_extreme_value(_extreme_type x) noexcept:
    if _extreme_type is double or _extreme_type is int64_t:
        return x
    else:
        return x != 0


cdef inline void _arg_extreme_scan(
    const _extreme_type *data,
    Py_ssize_t start,
    Py_ssize_t size,
    Py_ssize_t step,
    Py_ssize_t base,
    bint find_max,
    _extreme_type *best_value,
    Py_ssize_t *best_index,
) noexcept:
    cdef Py_ssize_t k
    cdef _extreme_type candidate, current = best_value[0]
    cdef Py_ssize_t best = best_index[0]
    if _extreme_type is not double and _extreme_type is not int64_t:
        if current != find_max:
            if not find_max and size - start >= 16 and step in (-1, 1):
                k = nvarray_arg_first_false(data + start * step, size - start, step)
                if k >= 0:
                    best_value[0] = 0
                    best_index[0] = base + start + k
            else:
                for k in range(start, size):
                    if (data[k * step] != 0) == find_max:
                        best_value[0] = find_max
                        best_index[0] = base + k
                        break
        return
    else:
        for k in range(start, size):
            candidate = _arg_extreme_value(data[k * step])
            if _extreme_type is double:
                if not c_isnan(current) and (
                    c_isnan(candidate)
                    or (candidate > current if find_max else candidate < current)
                ):
                    current, best = candidate, base + k
            else:
                if candidate > current if find_max else candidate < current:
                    current, best = candidate, base + k
        best_value[0] = current
        best_index[0] = best


cdef inline bint _arg_extreme_adjacent(
    const _extreme_type *data,
    Py_ssize_t size,
    Py_ssize_t step,
    bint find_max,
    Py_ssize_t *result,
) noexcept:
    cdef const _extreme_type *forward
    cdef _extreme_type extreme
    cdef Py_ssize_t physical, k
    cdef int64_t grouped
    if size < 32 or step not in (-1, 1):
        return False
    forward = data if step == 1 else data - (size - 1)
    if _extreme_type is double:
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if (
            NVARRAY_COMPILER_NAN_EXTREMA
            and size >= 1024
            and nvarray_arg_rows(
                <const double*>forward,
                &grouped,
                1,
                size,
                find_max,
                step < 0,
            )
        ):
            result[0] = grouped
            return True
        if not nvarray_arg_extreme_neon(forward, size, find_max, &physical):
            return nvarray_arg_extreme_common(forward, size, find_max, step < 0, result)
        if step == 1:
            result[0] = physical
            return True
        extreme = forward[physical]
    elif _extreme_type is int64_t:
        extreme = _contiguous_extreme(<int64_t*>forward, size, 2 if find_max else 1)
    if _extreme_type is double or _extreme_type is int64_t:
        # Scan in logical order so the first tie wins for both stride signs.
        for k in range(size):
            if data[k * step] == extreme:
                result[0] = k
                return True
        return False
    else:
        return False


@cython.cdivision(True)
cdef Py_ssize_t _arg_extreme_layout(
    const _extreme_type *data,
    nvarray a,
    Py_ssize_t n,
    Py_ssize_t ax,
    int64_t *target,
    Py_ssize_t length,
    bint find_max,
) noexcept:
    cdef Py_ssize_t i, rows, width, step, best = 0, offset = a._offset
    cdef Py_ssize_t coordinates[4]
    cdef Py_ssize_t last = a._ndim - 1
    cdef _extreme_type current
    if ax >= 0:
        if (
            _extreme_type is double
            and NVARRAY_IEEE_BINARY64
            and sizeof(double) == sizeof(uint64_t)
            and a._ndim == 2
            and ax == 0
            and n >= 64
            and 1 < length <= 128
            and (a._steps[0] > 1 or a._steps[0] < -1)
            and nvarray_arg_columns(
                <const double*>data + offset,
                target,
                n,
                length,
                a._steps[0],
                a._steps[1],
                find_max,
            )
        ):
            return target[length - 1]
        if _extreme_type is double and (
            NVARRAY_COMPILER_NAN_EXTREMA or NVARRAY_ARM_NEON or NVARRAY_X64_SSE2
        ):
            if (
                ax == last
                and n >= 64
                and length >= 8
                and _is_contiguous(a)
                and nvarray_arg_rows(
                    <const double*>data + offset,
                    target,
                    length,
                    n,
                    find_max,
                    False,
                )
            ):
                return target[length - 1]
        step = a._steps[ax]
        for i in range(a._ndim):
            coordinates[i] = 0
        for i in range(length):
            best = 0
            if not _arg_extreme_adjacent(data + offset, n, step, find_max, &best):
                current = _arg_extreme_value(data[offset])
                _arg_extreme_scan(
                    data + offset, 1, n, step, 0, find_max, &current, &best
                )
            if target != NULL:
                target[i] = best
            if i + 1 < length:
                offset = nvarray_next_axis_slice(
                    a._dims, a._steps, coordinates, a._ndim, ax, offset
                )
        return best

    current = _arg_extreme_value(data[offset])
    if a._ndim == 1:
        width, step = n, a._steps[0]
    elif _is_contiguous(a):
        width, step = n, 1
    elif _is_reversed_contiguous_unary(a):
        width, step = n, -1
    else:
        while a._dims[last] == 1 and last:
            last -= 1
        width, step = a._dims[last], a._steps[last]
    if width == n and _arg_extreme_adjacent(data + offset, n, step, find_max, &best):
        if target != NULL:
            target[0] = best
        return best
    rows = n // width
    for i in range(last):
        coordinates[i] = 0
    for i in range(rows):
        _arg_extreme_scan(
            data + offset,
            1 if i == 0 else 0,
            width,
            step,
            i * width,
            find_max,
            &current,
            &best,
        )
        if _extreme_type is not double and _extreme_type is not int64_t:
            if current == find_max:
                break
        if i + 1 < rows:
            offset = _next_strided_row(a, offset, coordinates, last)
    if target != NULL:
        target[0] = best
    return best


cdef object _arg_extreme(object value, object axis, bint keepdims, bint find_max):
    cdef nvarray a = _as_array(value), result = None
    cdef Py_ssize_t ax = -1, n, length = 1, best
    cdef int64_t *target = NULL
    cdef tuple dimensions
    if axis is None:
        n = _array_size(a)
        dimensions = (1,) * a._ndim if keepdims else ()
    else:
        ax = _axis_index(axis, a._ndim)
        n = a._dims[ax]
        dimensions = a._shape[:ax] + ((1,) if keepdims else ()) + a._shape[ax + 1 :]
    if n == 0:
        raise ValueError("attempt to get an index of an empty sequence")
    if dimensions:
        result = _new_array(dimensions, INT, False)
        target = <int64_t*>result._storage.data
        length = _array_size(result)
    if a._storage.kind == FLOAT:
        best = _arg_extreme_layout(
            <double*>a._storage.data, a, n, ax, target, length, find_max
        )
    elif a._storage.kind == INT:
        best = _arg_extreme_layout(
            <int64_t*>a._storage.data, a, n, ax, target, length, find_max
        )
    else:
        best = _arg_extreme_layout(
            <unsigned char*>a._storage.data,
            a,
            n,
            ax,
            target,
            length,
            find_max,
        )
    if result is None:
        return int(best)
    return result


def argmin(value, axis=None, keepdims=False, out=None):
    """Find indices of minimum values.

    Return indices of minima over one axis or the flattened array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, 2)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        destination = _normalize_out(out)
        if (
            destination is not None
            and (<nvarray>_require_output(destination, False))._storage.kind == FLOAT
        ):
            raise TypeError("index outputs require an integer or Boolean dtype")
        return _store_result(
            argmin(value, axis=axis, keepdims=keepdims), destination, "unsafe", False
        )

    return _arg_extreme(value, axis, keepdims, False)


def argmax(value, axis=None, keepdims=False, out=None):
    """Find indices of maximum values.

    Return indices of maxima over one axis or the flattened array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, 3)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        destination = _normalize_out(out)
        if (
            destination is not None
            and (<nvarray>_require_output(destination, False))._storage.kind == FLOAT
        ):
            raise TypeError("index outputs require an integer or Boolean dtype")
        return _store_result(
            argmax(value, axis=axis, keepdims=keepdims), destination, "unsafe", False
        )

    return _arg_extreme(value, axis, keepdims, True)


def ptp(value, axis=None, keepdims=False, out=None):
    """Compute the range between minimum and maximum.

    Return the maximum minus the minimum over an axis or the whole array.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if NVARRAY_IEEE_BINARY64:
        direct_rows = _short_row_reduce(value, axis, keepdims, None, out, _ROW_PTP)
        if direct_rows is not _ARG_MISSING:
            return direct_rows
    if out is not None:
        return _store_result(
            ptp(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )

    cdef nvarray a
    cdef double high, low, difference
    cdef fexcept_t saved
    if axis is None and not keepdims and isinstance(value, nvarray):
        a = value
        if a._storage.kind == FLOAT:
            high = _reduce(a, None, False, 2)
            low = _reduce(a, None, False, 1)
            _begin_float_errors(&saved)
            difference = high - low
            _finish_float_errors(&saved, 1, False, False)
            return difference
    return subtract(amax(value, axis, keepdims), amin(value, axis, keepdims))


def nansum(value, axis=None, keepdims=False, out=None, *, dtype=None):
    """Sum elements while treating NaNs as zero.

    Sum over one axis or the whole array, treating NaNs as zero.
    `dtype` selects the accumulation type after NaNs are replaced.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, dtype, out, 6)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        return _store_result(
            nansum(value, axis=axis, keepdims=keepdims, dtype=dtype),
            out,
            "unsafe",
            False,
        )

    cdef nvarray a = _as_array(value)
    cdef nvarray cleaned
    cdef Py_ssize_t i, j, length, step, width, ax, offset, rows
    cdef Py_ssize_t positions[4]
    cdef double x
    cdef double *source
    cdef double *target
    if a._storage.kind != FLOAT:
        return sum(a, axis, keepdims, dtype=dtype)
    length = _array_size(a)
    if dtype is None and NVARRAY_IEEE_BINARY64:
        if axis is None and not keepdims:
            if not length:
                return 0.0
            source = <double*>a._storage.data + a._offset
            if _is_contiguous(a):
                if not _contains_nan(source, length):
                    return _contiguous_sum_float(source, length)
                return nvarray_nansum_float(source, length)
            if a._ndim == 1:
                return nvarray_nansum_float_strided(source, length, a._steps[0])
            if _is_reversed_contiguous_unary(a):
                return nvarray_nansum_float_strided(source, length, -1)
        elif type(axis) is int and axis in (-1, a._ndim - 1):
            ax = a._ndim - 1
            return _nan_reduce_axis(a, ax, keepdims, 6)
        elif (
            not NVARRAY_MSVC_X64
            and a._ndim == 2
            and type(axis) is int
            and axis in (-2, 0)
            and a._dims[1] >= 8
            and a._steps[1] in (-1, 1)
        ):
            # MSVC x64 is faster with the existing clean-then-sum column path.
            return _nan_reduce_axis(a, 0, keepdims, 6)
    cleaned = _new_array(a._shape, FLOAT, False)
    if length:
        source = <double*>a._storage.data
        target = <double*>cleaned._storage.data
        offset = a._offset
        if _is_contiguous(a):
            width, step = length, 1
        else:
            width = a._dims[a._ndim - 1]
            step = a._steps[a._ndim - 1]
        rows = length // width
        for i in range(a._ndim - 1):
            positions[i] = 0
        for i in range(rows):
            for j in range(width):
                x = source[offset + j * step]
                target[i * width + j] = 0.0 if c_isnan(x) else x
            if i + 1 < rows:
                offset = _next_strided_row(a, offset, positions, a._ndim - 1)
    return sum(cleaned, axis, keepdims, dtype=dtype)


cdef inline bint _accumulate_nan_extreme(
    const double *source,
    Py_ssize_t count,
    Py_ssize_t step,
    bint find_max,
    double *best,
) noexcept:
    cdef Py_ssize_t i
    cdef double x, current = best[0]
    cdef bint found = False
    if find_max:
        for i in range(count):
            x = source[i * step]
            if not c_isnan(x):
                found = True
                if x > current:
                    current = x
    else:
        for i in range(count):
            x = source[i * step]
            if not c_isnan(x):
                found = True
                if x < current:
                    current = x
    best[0] = current
    return found


@cython.cdivision(True)
cdef inline Py_ssize_t _reduction_axis_offset(
    nvarray a,
    Py_ssize_t axis,
    Py_ssize_t linear,
) noexcept:
    cdef Py_ssize_t i, offset = a._offset
    for i in range(a._ndim - 1, -1, -1):
        if i != axis:
            offset += (linear % a._dims[i]) * a._steps[i]
            linear //= a._dims[i]
    return offset


cdef object _nan_reduce_axis(nvarray a, Py_ssize_t axis, bint keepdims, int op):
    cdef Py_ssize_t n = a._dims[axis], i, rows, offset, step = a._steps[axis]
    cdef tuple shape = a._shape[:axis] + ((1,) if keepdims else ()) + a._shape[
        axis + 1 :
    ]
    cdef nvarray result
    cdef double *source = <double*>a._storage.data
    cdef double *target
    cdef double total = 0.0, identity = -INFINITY if op == 5 else INFINITY
    cdef bint missing = False
    cdef bint packed_rows = axis == a._ndim - 1 and _is_contiguous(a)
    cdef int status
    if not n and op != 6:
        raise ValueError("zero-size array has no identity for min/max")
    rows = _shape_size(shape) if shape else 1
    if shape:
        result = _new_array(shape, FLOAT, False)
        target = <double*>result._storage.data
    else:
        target = &total
    if (
        a._ndim == 2
        and rows >= 8
        and n > 0
        and (op != 6 or axis == 0)
        and a._steps[1 - axis] in (-1, 1)
    ):
        status = -1
        if (NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2) and op != 6:
            status = nvarray_nan_extreme_matrix(
                source + a._offset,
                target,
                n,
                rows,
                step,
                1,
                a._steps[1 - axis],
                op == 5,
            )
        if status < 0:
            status = nvarray_nan_columns(
                source + a._offset,
                target,
                n,
                rows,
                step,
                a._steps[1 - axis],
                op,
            )
        if status:
            warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
        return result
    if (
        NVARRAY_IEEE_BINARY64
        and op != 6
        and a._ndim == 2
        and n >= 32
        and rows >= 8
        and step in (-2, -1, 1, 2)
    ):
        status = -1
        if NVARRAY_ARM64_KERNELS or NVARRAY_X64_SSE2:
            status = nvarray_nan_extreme_matrix(
                source + a._offset,
                target,
                rows,
                n,
                a._steps[1 - axis],
                step,
                0,
                op == 5,
            )
        if status < 0 and not NVARRAY_ARM64_KERNELS:
            status = nvarray_nan_rows_portable(
                source + a._offset,
                target,
                rows,
                n,
                a._steps[1 - axis],
                step,
                op == 5,
            )
        if status >= 0:
            if status:
                warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
            return result
    for i in range(rows):
        if not n:
            target[i] = 0.0
            continue
        offset = (
            a._offset + i * n if packed_rows else _reduction_axis_offset(a, axis, i)
        )
        if op == 6:
            target[i] = nvarray_nansum_float_strided(source + offset, n, step)
        else:
            target[i] = identity
            if not _accumulate_nan_extreme(
                source + offset, n, step, op == 5, target + i
            ):
                target[i] = NAN
                missing = True
    if missing:
        warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
    return result if shape else total


cdef object _nan_extreme(object value, object axis, bint keepdims, bint find_max):
    cdef nvarray a = _as_array(value), result
    cdef Py_ssize_t length, n, row, offset, step
    cdef Py_ssize_t positions[4]
    cdef double best = -INFINITY if find_max else INFINITY
    cdef double *source = <double*>a._storage.data
    cdef bint found = False
    cdef int status
    if a._storage.kind != FLOAT:
        return _reduce(a, axis, keepdims, 2 if find_max else 1)
    if axis is not None:
        return _nan_reduce_axis(
            a, _axis_index(axis, a._ndim), keepdims, 5 if find_max else 4
        )
    length = _array_size(a)
    if length == 0:
        raise ValueError("zero-size array has no identity for min/max")
    if _is_contiguous(a):
        status = nvarray_nan_extreme_contiguous(
            source + a._offset, length, find_max, &best
        )
        if status < 0:
            found = _accumulate_nan_extreme(
                source + a._offset, length, 1, find_max, &best
            )
        else:
            found = status == 1
    else:
        n = a._dims[a._ndim - 1]
        step = a._steps[a._ndim - 1]
        offset = a._offset
        for row in range(a._ndim - 1):
            positions[row] = 0
        for row in range(length // n):
            found |= _accumulate_nan_extreme(source + offset, n, step, find_max, &best)
            if row + 1 < length // n:
                offset = _next_strided_row(a, offset, positions, a._ndim - 1)
    if not found:
        warnings.warn("All-NaN slice encountered", RuntimeWarning, stacklevel=2)
        best = NAN
    if keepdims:
        result = _new_array((1,) * a._ndim, FLOAT, False)
        (<double*>result._storage.data)[0] = best
        return result
    return best


def nanmin(value, axis=None, keepdims=False, out=None):
    """Find minimum values while ignoring NaNs.

    Return minima ignoring NaNs; all-NaN slices warn and return NaN.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, 4)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        return _store_result(
            nanmin(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )

    return _nan_extreme(value, axis, keepdims, False)


def nanmax(value, axis=None, keepdims=False, out=None):
    """Find maximum values while ignoring NaNs.

    Return maxima ignoring NaNs; all-NaN slices warn and return NaN.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, None, out, 5)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        return _store_result(
            nanmax(value, axis=axis, keepdims=keepdims), out, "unsafe", False
        )

    return _nan_extreme(value, axis, keepdims, True)


def mean(value, axis=None, keepdims=False, *, dtype=None, out=None):
    """Compute arithmetic means.

    Return arithmetic means; integer and Boolean inputs use float64.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer or tuple selects axes.
    """
    direct_rows = _short_row_reduce(value, axis, keepdims, dtype, out, 1)
    if direct_rows is not _ARG_MISSING:
        return direct_rows

    if out is not None:
        out = _normalize_out(out)

    cdef nvarray a = _as_array(value)
    cdef nvarray accelerated
    cdef tuple accelerated_shape
    cdef Py_ssize_t ax, count, i
    cdef object result
    if dtype is not None or out is not None or isinstance(axis, tuple):
        return _sum_mean_options(value, axis, keepdims, dtype, out, True)
    if axis is None:
        count = _array_size(a)
    else:
        ax = operator.index(axis)
        if ax < 0:
            ax += a._ndim
        if ax < 0 or ax >= a._ndim:
            raise ValueError("axis out of bounds")
        count = a._dims[ax]
        if (
            not NVARRAY_COMMON_KERNELS
            and ax == 1
            and a._ndim == 2
            and count
            and a._storage.kind == BOOL
            and type(value) is nvarray
            and type(axis) is int
        ):
            return sum(a, axis, keepdims) / count
        if (
            (NVARRAY_ARM64_LIBM or NVARRAY_DARWIN_ARM64 or NVARRAY_X64_SSE2)
            and ax == 0
            and a._ndim == 2
            and a._storage.kind == INT
            and count >= 8
            and a._dims[1] >= 8
            and a._steps[1] in (-1, 1)
        ):
            accelerated_shape = (a._dims[1],)
            if keepdims:
                accelerated_shape = (1,) + accelerated_shape
            accelerated = _new_array(accelerated_shape, FLOAT, False)
            if nvarray_axis0_int64_mean(
                <int64_t*
                >a._storage.data + a._offset,
                <double*
                >accelerated._storage.data,
                count,
                a._dims[1],
                a._steps[0],
                a._steps[1],
            ):
                return accelerated
        if (
            ax == 1
            and a._ndim == 2
            and a._storage.kind == INT
            and a._dims[0] >= 8
            and 32 <= count <= 128
            and a._steps[1] in (-1, 1)
        ):
            accelerated_shape = (a._dims[0],)
            if keepdims:
                accelerated_shape += (1,)
            accelerated = _new_array(accelerated_shape, FLOAT, False)
            if nvarray_axis1_int64_mean(
                <int64_t*
                >a._storage.data + a._offset,
                <double*
                >accelerated._storage.data,
                a._dims[0],
                count,
                a._steps[0],
                a._steps[1],
            ):
                return accelerated
    if not count and (axis is None or type(axis) is int) and type(keepdims) is bool:
        if axis is None:
            accelerated_shape = (1,) * a._ndim if keepdims else ()
        else:
            accelerated_shape = (
                a._shape[:ax] + ((1,) if keepdims else ()) + a._shape[ax + 1 :]
            )
        result = (
            _new_array(accelerated_shape, FLOAT, False) if accelerated_shape else None
        )
    else:
        if a._storage.kind != FLOAT:
            a = a.astype(float)
        result = _reduce(a, axis, keepdims, 0)
        if count:
            return result / count
    warnings.warn("Mean of empty slice.", RuntimeWarning, stacklevel=2)
    if isinstance(result, nvarray):
        # Fill the contiguous float64 result for every empty group.
        accelerated = result
        for i in range(_array_size(accelerated)):
            (<double*>accelerated._storage.data)[i] = NAN
        return result
    return float("nan")


cdef inline bint _bounded_integer_row_variance_layout(nvarray a) noexcept:
    cdef Py_ssize_t columns
    if a._ndim != 2 or a._storage.kind != INT:
        return False
    columns = a._dims[1]
    return (
        17 <= columns <= 128
        and (
            _is_contiguous(a)
            or (a._steps[1] in (-1, 1) and a._steps[0] in (-columns, columns))
        )
        and fegetround() == FE_TONEAREST
        and nvarray_can_reorder_float_columns(True, columns, 1, columns)
    )


cdef double _squared_deviation_sum(
    double *source, Py_ssize_t size, double center
) noexcept:
    cdef double squares[128]
    cdef double difference
    cdef Py_ssize_t i, middle
    if size > 128:
        # Split at the same positions as the sum of the squared deviations.
        middle = (size // 2) & ~7
        return _squared_deviation_sum(source, middle, center) + _squared_deviation_sum(
            source + middle, size - middle, center
        )
    for i in range(size):
        difference = source[i] - center
        squares[i] = difference * difference
    return _contiguous_sum_float(squares, size)


cdef bint _contiguous_float_variance(
    double *source, Py_ssize_t size, double *variation
) except -1:
    cdef Py_ssize_t i, start, stop
    cdef double center
    cdef uint64_t outside
    cdef uint64_t max_magnitude = 0x54B249AD2594C37D  # 1e100
    for start in range(0, size, 128):
        stop = start + min(size - start, 128)
        outside = 0
        for i in range(start, stop):
            outside |= _float_magnitude_bits(source[i]) > max_magnitude
        if outside:
            return False
    center = _contiguous_sum_float(source, size) / size
    variation[0] = _squared_deviation_sum(source, size, center) / size
    return True


def var(
    value,
    axis=None,
    ddof=_ARG_MISSING,
    keepdims=False,
    out=None,
    *,
    dtype=None,
    correction=_ARG_MISSING,
):
    """Compute variance.

    `dtype` selects the accumulator and result type.
    `correction` is a keyword synonym for `ddof` (default zero).
    Supplying both raises ValueError. Fractional corrections are allowed.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if out is not None:
        return _store_result(
            var(
                value,
                axis=axis,
                keepdims=keepdims,
                dtype=dtype,
                ddof=ddof,
                correction=correction,
            ),
            out,
            "unsafe",
            False,
        )

    cdef nvarray a
    cdef nvarray direct_variance = None
    cdef Py_ssize_t count, ax
    cdef double denominator, delta, variation
    cdef object center, differences, total
    if (
        NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
        and type(value) is nvarray
        and axis is None
        and keepdims is False
        and dtype is None
        and correction is _ARG_MISSING
        and (ddof is _ARG_MISSING or type(ddof) is int and ddof == 0)
    ):
        a = value
        if a._storage.kind == FLOAT and _is_contiguous(a):
            count = _array_size(a)
            if count and _contiguous_float_variance(
                <double*>a._storage.data + a._offset, count, &variation
            ):
                return variation
    a = _as_array(value)
    if correction is not _ARG_MISSING:
        if ddof is not _ARG_MISSING:
            raise ValueError("ddof and correction cannot both be supplied")
        ddof = correction
    delta = 0 if ddof is _ARG_MISSING else ddof
    if axis is None:
        count = _array_size(a)
    else:
        ax = _axis_index(axis, a._ndim)
        count = a._dims[ax]
    if dtype is not None:
        _dtype_code(dtype)
    if (
        dtype is None
        and type(value) is nvarray
        and type(axis) is int
        and axis in (-2, -1, 0, 1)
        and (ddof is _ARG_MISSING or type(ddof) is int and ddof == 0)
        and type(keepdims) is bool
        and _bounded_integer_row_variance_layout(a)
    ):
        if axis in (-1, 1):
            direct_variance = _bounded_integer_row_variance(a, keepdims, False)
        elif a._dims[0] >= 8:
            direct_variance = _bounded_integer_column_variance(a, keepdims, False)
        if direct_variance is not None:
            return direct_variance
    if dtype is None and a._storage.kind != FLOAT:
        a = a.astype(float)
    direct_rows = _short_row_reduce(a, axis, keepdims, dtype, None, 7, delta)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if delta >= count:
        warnings.warn("Degrees of freedom <= 0 for slice", RuntimeWarning, stacklevel=2)
    center = mean(a, axis=axis, keepdims=True, dtype=dtype)
    differences = subtract(a, center)
    total = sum(
        multiply(differences, differences), axis=axis, keepdims=keepdims, dtype=dtype
    )
    denominator = count - delta
    if denominator < 0:
        denominator = 0
    result = divide(total, denominator)
    return result if dtype is None else asarray(result, dtype=dtype)


cdef inline bint _bounded_integer_variance_values(
    nvarray source,
    uint64_t limit,
    bint check_ends=False,
) noexcept:
    cdef Py_ssize_t i, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef Py_ssize_t size = rows * columns
    cdef int64_t *physical_start = <int64_t*>source._storage.data + source._offset
    cdef Py_ssize_t tail_start = size - 16 if size >= 16 else 0
    cdef int packed_range
    if size:
        if row_step < 0:
            physical_start += (rows - 1) * row_step
        if column_step < 0:
            physical_start -= columns - 1
    if check_ends and size >= 32:
        for i in range(16):
            if (
                <uint64_t>physical_start[i] + limit > 2 * limit
                or <uint64_t>physical_start[tail_start + i] + limit > 2 * limit
            ):
                return False
    packed_range = nvarray_int64_in_range(
        physical_start, size, -<int64_t>limit, <int64_t>limit
    )
    if packed_range == 0:
        return False
    if packed_range < 0:
        for i in range(tail_start, size):
            if <uint64_t>physical_start[i] + limit > 2 * limit:
                return False
        for i in range(tail_start):
            if <uint64_t>physical_start[i] + limit > 2 * limit:
                return False
    return True


@cython.cdivision(True)
cdef nvarray _bounded_integer_row_variance(
    nvarray source, bint keepdims, bint square_root
):
    cdef Py_ssize_t i, j, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef int64_t *values = <int64_t*>source._storage.data + source._offset
    cdef int64_t *current
    cdef tuple shape
    cdef nvarray result
    cdef double *output
    cdef double work[128]
    cdef double center, variation
    cdef volatile double difference
    # Integer conversions and sums of up to 128 bounded values are exact.
    if not _bounded_integer_variance_values(source, <uint64_t>1 << 45):
        return None
    shape = (rows,)
    if keepdims:
        shape += (1,)
    result = _new_array(shape, FLOAT, False)
    output = <double*>result._storage.data
    for i in range(rows):
        current = values + i * row_step
        if column_step == 1:
            for j in range(columns):
                work[j] = <double>current[j]
        else:
            for j in range(columns):
                work[j] = <double>current[-j]
        center = _contiguous_sum_float(work, columns) / columns
        for j in range(columns):
            difference = work[j] - center
            work[j] = difference * difference
        variation = _contiguous_sum_float(work, columns) / columns
        output[i] = c_sqrt(variation) if square_root else variation
    return result


@cython.cdivision(True)
cdef nvarray _bounded_integer_column_variance(
    nvarray source,
    bint keepdims,
    bint square_root,
):
    cdef Py_ssize_t i, j, rows = source._dims[0], columns = source._dims[1]
    cdef Py_ssize_t row_step = source._steps[0], column_step = source._steps[1]
    cdef const int64_t *values = <const int64_t*>source._storage.data + source._offset
    cdef const int64_t *current
    cdef double centers[128]
    cdef double totals[128]
    cdef volatile double squares[128]
    cdef double difference, variation
    cdef tuple shape
    cdef nvarray result
    cdef double *output
    # The column fold keeps the original row order and needs only exact casts.
    if not _bounded_integer_variance_values(source, <uint64_t>1 << 53, True):
        return None
    if column_step == -1:
        values -= columns - 1
    memset(centers, 0, columns * sizeof(double))
    memset(totals, 0, columns * sizeof(double))
    for i in range(rows):
        current = values + i * row_step
        for j in range(columns):
            centers[j] += <double>current[j]
    for j in range(columns):
        centers[j] /= rows
    for i in range(rows):
        current = values + i * row_step
        for j in range(columns):
            difference = <double>current[j] - centers[j]
            squares[j] = difference * difference
        # Preserve the rounding of the squared deviations before the row fold.
        for j in range(columns):
            totals[j] += squares[j]
    shape = (columns,)
    if keepdims:
        shape = (1,) + shape
    result = _new_array(shape, FLOAT, False)
    output = <double*>result._storage.data
    for j in range(columns):
        variation = totals[j] / rows
        output[j if column_step == 1 else columns - j - 1] = (
            c_sqrt(variation) if square_root else variation
        )
    return result


@cython.cdivision(True)
def std(
    value,
    axis=None,
    ddof=_ARG_MISSING,
    keepdims=False,
    out=None,
    *,
    dtype=None,
    correction=_ARG_MISSING,
):
    """Compute standard deviation.

    `dtype` may be float; integral standard deviation is unsupported.
    `correction` is a keyword synonym for `ddof` (default zero).
    Supplying both raises ValueError. Fractional corrections are allowed.

    `out` reuses a writable destination. Its shape must match the result.
    Reduction outputs permit dtype conversion.

    `keepdims=True` retains reduced axes as dimensions of length one.
    `axis=None` reduces the entire array. An integer selects one axis.
    """
    if out is not None:
        return _store_result(
            std(
                value,
                axis=axis,
                keepdims=keepdims,
                dtype=dtype,
                ddof=ddof,
                correction=correction,
            ),
            out,
            "unsafe",
            False,
        )

    cdef nvarray a
    cdef nvarray direct_variance = None
    cdef Py_ssize_t n
    cdef double variation
    if dtype is not None and _dtype_code(dtype) != FLOAT:
        raise TypeError("standard deviation requires a floating dtype")
    if correction is not _ARG_MISSING:
        if ddof is not _ARG_MISSING:
            raise ValueError("ddof and correction cannot both be supplied")
        ddof = correction
    if ddof is _ARG_MISSING:
        ddof = 0
    if (
        dtype is None
        and type(value) is nvarray
        and type(ddof) is int
        and ddof == 0
        and type(axis) is int
        and axis in (-2, -1, 0, 1)
    ):
        a = value
        if _bounded_integer_row_variance_layout(a):
            if axis in (-1, 1) and (type(keepdims) is bool or _is_contiguous(a)):
                direct_variance = _bounded_integer_row_variance(a, keepdims, True)
            elif axis in (-2, 0) and type(keepdims) is bool and a._dims[0] >= 8:
                direct_variance = _bounded_integer_column_variance(a, keepdims, True)
            if direct_variance is not None:
                return direct_variance
    direct_rows = _short_row_reduce(value, axis, keepdims, dtype, None, 8, ddof)
    if direct_rows is not _ARG_MISSING:
        return direct_rows
    if (
        type(value) is nvarray
        and axis is None
        and type(ddof) is int
        and ddof == 0
        and keepdims is False
        and NVARRAY_IEEE_BINARY64
        and sizeof(double) == sizeof(uint64_t)
    ):
        a = value
        if a._ndim == 1 and a._steps[0] == 1 and a._storage.kind == FLOAT:
            n = a._dims[0]
            if n and _contiguous_float_variance(
                <double*>a._storage.data + a._offset, n, &variation
            ):
                return c_sqrt(variation)
    return sqrt(var(value, axis=axis, ddof=ddof, keepdims=keepdims, dtype=dtype))

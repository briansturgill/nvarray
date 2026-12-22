cdef extern from *:
    """
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2) && \
        (defined(__linux__) || defined(__APPLE__) || defined(_WIN32)) && \
        (__cplusplus >= 201703L || (defined(_MSVC_LANG) && _MSVC_LANG >= 201703L))
    #define NVARRAY_PARALLEL_ELEMENTWISE 1
    #include <cerrno>
    #include <chrono>
    #include <condition_variable>
    #include <mutex>
    #include <new>
    #include <thread>
    #if defined(_WIN32)
    #ifndef NOMINMAX
    #define NOMINMAX
    #endif
    #include <windows.h>
    #else
    #include <pthread.h>
    #include <unistd.h>
    #if defined(__linux__)
    #include <sched.h>
    #endif
    #endif
    #else
    #define NVARRAY_PARALLEL_ELEMENTWISE 0
    #endif

    enum nvarray_packed_operation {
        NVARRAY_PACKED_ADD, NVARRAY_PACKED_SUBTRACT, NVARRAY_PACKED_MULTIPLY, NVARRAY_PACKED_DIVIDE,
        NVARRAY_PACKED_INT_ADD, NVARRAY_PACKED_AND, NVARRAY_PACKED_OR, NVARRAY_PACKED_XOR,
        NVARRAY_PACKED_LESS, NVARRAY_PACKED_LESS_EQUAL, NVARRAY_PACKED_EQUAL,
        NVARRAY_PACKED_NOT_EQUAL, NVARRAY_PACKED_GREATER, NVARRAY_PACKED_GREATER_EQUAL,
        NVARRAY_PACKED_NEGATIVE, NVARRAY_PACKED_ABSOLUTE, NVARRAY_PACKED_INVERT,
        NVARRAY_PACKED_SQUARE, NVARRAY_PACKED_SQRT, NVARRAY_PACKED_FLOOR
    };

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    static void nvarray_int64_to_double_hardware(
        const int64_t *source, double *target, Py_ssize_t size
    ) noexcept {
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            const auto input = vld1q_s64_x4(source + i);
            float64x2x4_t converted;
            for (int j = 0; j < 4; ++j)
                converted.val[j] = vcvtq_f64_s64(input.val[j]);
            vst1q_f64_x4(target + i, converted);
        }
        for (; i < size; ++i)
            target[i] = static_cast<double>(source[i]);
    }
    #endif

    #if NVARRAY_PARALLEL_ELEMENTWISE
    namespace nvarray_parallel {

    using Kernel = bool (*)(const char *, const char *, char *, Py_ssize_t);

    #if NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2
    static bool contains_nan(const double *data, Py_ssize_t size) noexcept {
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, data + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return true;
        }
        return false;
    }
    #endif

    #if NVARRAY_MSVC_ARM64
    template<int Op>
    static inline float64x2_t arithmetic_pair(float64x2_t a, float64x2_t b) noexcept {
        if (Op == 0) return vaddq_f64(a, b);
        if (Op == 1) return vsubq_f64(a, b);
        if (Op == 2) return vmulq_f64(a, b);
        return vdivq_f64(a, b);
    }
    #endif

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Op>
    static bool kernel(const char *left, const char *right, char *out, Py_ssize_t size) noexcept {
        const auto *a = reinterpret_cast<const double *>(left);
        const auto *b = reinterpret_cast<const double *>(right);
        auto *target = reinterpret_cast<double *>(out);
        constexpr bool compare = Op >= NVARRAY_PACKED_LESS && Op <= NVARRAY_PACKED_GREATER_EQUAL;
        if (Op <= NVARRAY_PACKED_DIVIDE || Op == NVARRAY_PACKED_SQUARE) {
            constexpr int operation = Op == NVARRAY_PACKED_SQUARE ? NVARRAY_PACKED_MULTIPLY : Op;
            Py_ssize_t i = 0;
    #if NVARRAY_MSVC_ARM64
            const auto magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
            const auto infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
            auto nan = vdupq_n_u64(0);
    #endif
            for (; i + 8 <= size; i += 8) {
                const auto x = vld1q_f64_x4(a + i);
                const auto y = Op == NVARRAY_PACKED_SQUARE ? x : vld1q_f64_x4(b + i);
                float64x2x4_t result;
                for (int lane = 0; lane < 4; ++lane) {
    #if NVARRAY_MSVC_ARM64
                    result.val[lane] = arithmetic_pair<operation>(x.val[lane], y.val[lane]);
                    nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(
                        vreinterpretq_u64_f64(result.val[lane]), magnitude), infinity));
    #else
                    result.val[lane] = nvarray_ordered_arithmetic_pair<operation>(x.val[lane], y.val[lane]);
    #endif
                }
                vst1q_f64_x4(target + i, result);
            }
    #if NVARRAY_MSVC_ARM64
            const Py_ssize_t tail = i;
            for (; i < size; ++i) {
                const double x = a[i], y = Op == NVARRAY_PACKED_SQUARE ? x : b[i];
                if (operation == 0) target[i] = x + y;
                else if (operation == 1) target[i] = x - y;
                else if (operation == 2) target[i] = x * y;
                else target[i] = x / y;
            }
            // MSVC can commute floating operands. Retry any NaN result
            // in the original serial kernel to retain its NaN precedence.
            if ((vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) ||
                contains_nan(target + tail, size - tail)) return false;
    #else
            if (i < size)
                nvarray_ordered_arithmetic_packed<operation>(
                    a + i, Op == NVARRAY_PACKED_SQUARE ? a + i : b + i, target + i, size - i);
    #endif
        } else if (Op == NVARRAY_PACKED_INT_ADD) {
            const auto *x = reinterpret_cast<const uint64_t *>(left);
            const auto *y = reinterpret_cast<const uint64_t *>(right);
            auto *z = reinterpret_cast<uint64_t *>(out);
            Py_ssize_t i = nvarray_integer_add_neon(x, y, z, size);
            for (; i < size; ++i) z[i] = x[i] + y[i];
        } else if (Op >= NVARRAY_PACKED_AND && Op <= NVARRAY_PACKED_XOR) {
            constexpr int operation = Op == NVARRAY_PACKED_AND ? 6 : Op == NVARRAY_PACKED_OR ? 7 : 15;
            const auto *x = reinterpret_cast<const int64_t *>(left);
            const auto *y = reinterpret_cast<const int64_t *>(right);
            auto *z = reinterpret_cast<int64_t *>(out);
            Py_ssize_t i = nvarray_integer_bitwise(x, y, z, size, operation, false);
            for (; i < size; ++i) {
                if (Op == NVARRAY_PACKED_AND) z[i] = x[i] & y[i];
                else if (Op == NVARRAY_PACKED_OR) z[i] = x[i] | y[i];
                else z[i] = x[i] ^ y[i];
            }
        } else if (Op == NVARRAY_PACKED_INVERT) {
            const auto *x = reinterpret_cast<const int64_t *>(left);
            auto *z = reinterpret_cast<int64_t *>(out);
            Py_ssize_t i = 0;
            for (; i + 8 <= size; i += 8) {
                const auto data = vld1q_s64_x4(x + i);
                int64x2x4_t result;
                for (int lane = 0; lane < 4; ++lane)
                    result.val[lane] = vreinterpretq_s64_u32(vmvnq_u32(vreinterpretq_u32_s64(data.val[lane])));
                vst1q_s64_x4(z + i, result);
            }
            for (; i < size; ++i) z[i] = ~x[i];
        } else if (Op == NVARRAY_PACKED_NEGATIVE || Op == NVARRAY_PACKED_ABSOLUTE) {
            constexpr bool absolute = Op == NVARRAY_PACKED_ABSOLUTE;
            Py_ssize_t i = 0;
            const auto sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
            for (; i + 8 <= size; i += 8) {
                const auto data = vld1q_f64_x4(a + i);
                float64x2x4_t result;
                for (int lane = 0; lane < 4; ++lane) {
                    const auto bits = vreinterpretq_u64_f64(data.val[lane]);
                    result.val[lane] = vreinterpretq_f64_u64(
                        absolute ? vbicq_u64(bits, sign) : veorq_u64(bits, sign));
                }
                vst1q_f64_x4(target + i, result);
            }
            for (; i < size; ++i) target[i] = absolute ? std::fabs(a[i]) : -a[i];
        } else if (compare) {
            constexpr int operation = 8 + Op - NVARRAY_PACKED_LESS;
            auto *bytes = reinterpret_cast<unsigned char *>(out);
            Py_ssize_t i = nvarray_double_compare_loop_neon<operation>(a, b, bytes, size);
            for (; i < size; ++i) {
                if (Op == NVARRAY_PACKED_LESS) bytes[i] = a[i] < b[i];
                else if (Op == NVARRAY_PACKED_LESS_EQUAL) bytes[i] = a[i] <= b[i];
                else if (Op == NVARRAY_PACKED_EQUAL) bytes[i] = a[i] == b[i];
                else if (Op == NVARRAY_PACKED_NOT_EQUAL) bytes[i] = a[i] != b[i];
                else if (Op == NVARRAY_PACKED_GREATER) bytes[i] = a[i] > b[i];
                else bytes[i] = a[i] >= b[i];
            }
        } else {
            // Leave errno and exceptional inputs to the checked serial kernels.
            Py_ssize_t i = 0;
            for (; i + 8 <= size; i += 8) {
                const auto data = vld1q_f64_x4(a + i);
                float64x2x4_t result;
                for (int lane = 0; lane < 4; ++lane)
                    result.val[lane] = Op == NVARRAY_PACKED_SQRT
                        ? vsqrtq_f64(data.val[lane]) : vrndmq_f64(data.val[lane]);
                vst1q_f64_x4(target + i, result);
            }
            for (; i < size; ++i) {
                const double x = a[i];
                double result;
    #if NVARRAY_MSVC_ARM64
                result = Op == NVARRAY_PACKED_SQRT ? std::sqrt(x) : std::floor(x);
    #else
                if (Op == NVARRAY_PACKED_SQRT)
                    __asm__ volatile ("fsqrt %d0, %d1" : "=w"(result) : "w"(x));
                else
                    __asm__ volatile ("frintm %d0, %d1" : "=w"(result) : "w"(x));
    #endif
                target[i] = result;
            }
        }
        return true;
    }
    #elif NVARRAY_X64_SSE2
    template<int Op>
    static bool kernel(const char *left, const char *right, char *out, Py_ssize_t size) noexcept {
        const auto *a = reinterpret_cast<const double *>(left);
        const auto *b = reinterpret_cast<const double *>(right);
        auto *__restrict target = reinterpret_cast<double *>(out);
        constexpr bool compare = Op >= NVARRAY_PACKED_LESS && Op <= NVARRAY_PACKED_GREATER_EQUAL;
        if (Op == NVARRAY_PACKED_ADD || Op == NVARRAY_PACKED_MULTIPLY || Op == NVARRAY_PACKED_SQUARE) {
            const auto packed = size & ~Py_ssize_t(3);
            const auto *rhs = Op == NVARRAY_PACKED_SQUARE ? a : b;
            if (packed < 8) return false;
            if (Op == NVARRAY_PACKED_ADD) {
                if (!nvarray_add_contiguous_x64(a, rhs, target, packed)) return false;
            } else if (!nvarray_multiply_contiguous_x64(a, rhs, target, packed)) return false;
            for (Py_ssize_t i = packed; i < size; ++i)
                target[i] = Op == NVARRAY_PACKED_ADD ? a[i] + rhs[i] : a[i] * rhs[i];
            return !contains_nan(target + packed, size - packed);
        } else if (Op == NVARRAY_PACKED_SUBTRACT || Op == NVARRAY_PACKED_DIVIDE) {
            for (Py_ssize_t i = 0; i < size; ++i)
                target[i] = Op == NVARRAY_PACKED_SUBTRACT ? a[i] - b[i] : a[i] / b[i];
            return !contains_nan(target, size);
        } else if (Op == NVARRAY_PACKED_INT_ADD ||
                   (Op >= NVARRAY_PACKED_AND && Op <= NVARRAY_PACKED_XOR) || Op == NVARRAY_PACKED_INVERT) {
            const auto *x = reinterpret_cast<const uint64_t *>(left);
            const auto *y = reinterpret_cast<const uint64_t *>(right);
            auto *__restrict z = reinterpret_cast<uint64_t *>(out);
            for (Py_ssize_t i = 0; i < size; ++i) {
                if (Op == NVARRAY_PACKED_INT_ADD) z[i] = x[i] + y[i];
                else if (Op == NVARRAY_PACKED_AND) z[i] = x[i] & y[i];
                else if (Op == NVARRAY_PACKED_OR) z[i] = x[i] | y[i];
                else if (Op == NVARRAY_PACKED_XOR) z[i] = x[i] ^ y[i];
                else z[i] = ~x[i];
            }
        } else if (compare) {
            auto *bytes = reinterpret_cast<unsigned char *>(out);
            Py_ssize_t i = nvarray_double_compare(a, b, bytes, size, 8 + Op - NVARRAY_PACKED_LESS, true);
            for (; i < size; ++i) {
                if (Op == NVARRAY_PACKED_LESS) bytes[i] = a[i] < b[i];
                else if (Op == NVARRAY_PACKED_LESS_EQUAL) bytes[i] = a[i] <= b[i];
                else if (Op == NVARRAY_PACKED_EQUAL) bytes[i] = a[i] == b[i];
                else if (Op == NVARRAY_PACKED_NOT_EQUAL) bytes[i] = a[i] != b[i];
                else if (Op == NVARRAY_PACKED_GREATER) bytes[i] = a[i] > b[i];
                else bytes[i] = a[i] >= b[i];
            }
        } else if (Op == NVARRAY_PACKED_FLOOR || Op == NVARRAY_PACKED_SQRT) {
            // Keep the checked rounding mode and NaN fallback for every lane.
            // The destination is disjoint. The last full block can overlap
            // the prefix without rereading any computed values.
            constexpr Py_ssize_t block = Op == NVARRAY_PACKED_FLOOR ? 4 : 8;
            const auto process = [](const double *src, double *dst, Py_ssize_t n) {
                if (Op == NVARRAY_PACKED_FLOOR)
                    return nvarray_directed_round_neon(src, dst, n, 1, 6);
                return nvarray_sqrt_neon(src, dst, n, 1);
            };
            const Py_ssize_t done = process(a, target, size);
            if (done == size) return true;
            if (size < block || size - done >= block) return false;
            return process(a + (size - block), target + (size - block), block) == block;
        } else {
            for (Py_ssize_t i = 0; i < size; ++i) {
                if (Op == NVARRAY_PACKED_NEGATIVE) target[i] = -a[i];
                else if (Op == NVARRAY_PACKED_ABSOLUTE) target[i] = std::fabs(a[i]);
            }
        }
        return true;
    }
    #endif

    template<int Op, bool Reversed>
    static bool predicate_kernel(const char *left, const char *, char *out, Py_ssize_t size) noexcept {
        const auto *source = reinterpret_cast<const double *>(left);
        auto *target = reinterpret_cast<unsigned char *>(out);
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        Py_ssize_t i = nvarray_float_predicate_neon<Op, Reversed>(source, target, size);
    #else
        if (Reversed) source -= size - 1;
        Py_ssize_t i = nvarray_float_predicate(source, target, size, Op);
    #endif
        for (; i < size; ++i) {
            uint64_t bits;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            memcpy(&bits, source + (Reversed ? -i : i), sizeof(bits));
    #else
            memcpy(&bits, source + i, sizeof(bits));
    #endif
            const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
            if (Op == 0) target[i] = magnitude > infinity;
            else if (Op == 1) target[i] = magnitude == infinity;
            else if (Op == 2) target[i] = magnitude < infinity;
            else if (Op == 3) target[i] = bits >> 63;
            else if (Op == 4) target[i] = bits == UINT64_C(0xfff0000000000000);
            else target[i] = bits == infinity;
        }
    #if NVARRAY_X64_SSE2
        if (Reversed) std::reverse(target, target + size);
    #endif
        return true;
    }

    #if NVARRAY_X64_SSE2
    constexpr uint64_t exceptional_status = _MM_EXCEPT_INVALID | _MM_EXCEPT_DIV_ZERO | _MM_EXCEPT_OVERFLOW;
    #else
    constexpr uint64_t exceptional_status = 7;
    #endif

    static inline uint64_t float_control() noexcept {
    #if NVARRAY_X64_SSE2
        return _mm_getcsr() & ~UINT32_C(0x3f);
    #elif NVARRAY_MSVC_ARM64
        return static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
    #else
        uint64_t value;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(value) :: "memory");
        return value;
    #endif
    }

    static inline void set_float_control(uint64_t value) noexcept {
    #if NVARRAY_X64_SSE2
        _mm_setcsr(static_cast<unsigned>(value) | (_mm_getcsr() & 0x3f));
    #elif NVARRAY_MSVC_ARM64
        _WriteStatusReg(ARM64_FPCR, value);
    #else
        __asm__ volatile ("msr fpcr, %0" :: "r"(value) : "memory");
    #endif
    }

    static inline uint64_t float_status() noexcept {
    #if NVARRAY_X64_SSE2
        return _mm_getcsr() & 0x3f;
    #elif NVARRAY_MSVC_ARM64
        return static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        uint64_t value;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(value) :: "memory");
        return value;
    #endif
    }

    static inline void set_float_status(uint64_t value) noexcept {
    #if NVARRAY_X64_SSE2
        _mm_setcsr((_mm_getcsr() & ~UINT32_C(0x3f)) | static_cast<unsigned>(value));
    #elif NVARRAY_MSVC_ARM64
        _WriteStatusReg(ARM64_FPSR, value);
    #else
        __asm__ volatile ("msr fpsr, %0" :: "r"(value) : "memory");
    #endif
    }

    static inline void spin_hint() noexcept {
    #if NVARRAY_X64_SSE2
        _mm_pause();
    #elif NVARRAY_MSVC_ARM64
        __yield();
    #else
        __asm__ volatile ("yield");
    #endif
    }

    struct Affinity {
    #if defined(__linux__)
        cpu_set_t allowed;
    #elif defined(_WIN32)
        DWORD_PTR allowed;
    #else
        unsigned allowed;
    #endif

        bool read() noexcept {
    #if defined(__linux__)
            return sched_getaffinity(0, sizeof(allowed), &allowed) == 0 && CPU_COUNT(&allowed) >= 5;
    #elif defined(_WIN32)
            DWORD_PTR system;
            if (!GetProcessAffinityMask(GetCurrentProcess(), &allowed, &system)) return false;
            unsigned count = 0;
            for (auto bits = allowed; bits; bits &= bits - 1) ++count;
            return count >= 5;
    #else
            allowed = std::thread::hardware_concurrency();
            return allowed >= 5;
    #endif
        }

        bool matches(const Affinity &other) const noexcept {
    #if defined(__linux__)
            return CPU_EQUAL(&allowed, &other.allowed);
    #else
            return allowed == other.allowed;
    #endif
        }
    };

    static void cast_scattered_rows(const int64_t *source, const Py_ssize_t *offsets,
                                    double *target, Py_ssize_t rows, Py_ssize_t width) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            nvarray_int64_to_double_hardware(source + row * width, target + offsets[row], width);
    #else
            const auto *src = source + row * width;
            auto *dst = target + offsets[row];
            for (Py_ssize_t i = 0; i < width; ++i) dst[i] = static_cast<double>(src[i]);
    #endif
        }
    }

    static void sqrt_stepped_span(const int64_t *source, double *target, Py_ssize_t size,
                                  Py_ssize_t width, Py_ssize_t source_row,
                                  Py_ssize_t target_row, Py_ssize_t offset) noexcept {
        while (size) {
            const Py_ssize_t row = offset / width, column = offset % width;
            const Py_ssize_t count = std::min(size, width - column);
            const auto *src = source + row * source_row + 2 * column;
            auto *dst = target + row * target_row + 2 * column;
            Py_ssize_t i = nvarray_int64_sqrt_step_two(src, dst, count);
            for (; i < count; ++i)
                dst[2*i] = std::sqrt(static_cast<double>(src[2*i]));
            offset += count;
            size -= count;
        }
    }

    static void scalar_power_terms(const double *source, double *target,
                                   Py_ssize_t size, double exponent) noexcept {
        for (Py_ssize_t i = 0; i < size; ++i) target[i] = std::pow(std::fabs(source[i]), exponent);
    }
    static void scalar_power_norm_rows(const double *source, double *target,
                                      Py_ssize_t rows, Py_ssize_t width, double exponent) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            double total = 0.0, correction = 0.0;
            const auto accumulate = [&](double term) {
                const double next = total + term;
                correction += total >= term ? (total - next) + term : (term - next) + total;
                total = next;
            };
            Py_ssize_t i = 0;
            for (; i + 4 <= width; i += 4) {
                double terms[4];
                scalar_power_terms(source + i, terms, 4, exponent);
                for (double term : terms) accumulate(term);
            }
            for (; i < width; ++i) accumulate(std::pow(std::fabs(source[i]), exponent));
            if (correction) total += correction;
            target[row] = std::pow(total, 1.0 / exponent);
            source += width;
        }
    }

    struct Job {
        Kernel kernel;
        const char *left, *right;
        char *out;
        Py_ssize_t size, chunk;
        int width;
        bool floating;
        uint64_t control;
        int source_step = 1;
        Py_ssize_t row_width = 0;
        bool preserve_status = false;
        Py_ssize_t sqrt_width = 0, sqrt_source_row = 0, sqrt_target_row = 0;
        bool scalar_power = false;
        Py_ssize_t norm_width = 0;
        double power_exponent = 0.0;
    };

    struct alignas(64) Completion {
        std::atomic<unsigned> epoch{0};
        uint64_t flags = 0;
        bool success = true;
    };

    class Team {
    #if NVARRAY_MSVC_ARM64
        static constexpr unsigned workers = 3;
    #else
        static constexpr unsigned workers = 4;
    #endif
        // Spin briefly between consecutive calls, then sleep when idle.
        static constexpr int spins = 16384;
        alignas(64) std::atomic<unsigned> generation{0};
        alignas(64) std::atomic<unsigned> retired{0};
        alignas(64) Completion completed[workers];
        alignas(64) std::atomic<unsigned> sleeping{0};
        std::atomic<bool> closing{false};
        alignas(64) std::atomic_flag busy = ATOMIC_FLAG_INIT;
        std::atomic<unsigned> warmed{0};
        bool warming = false;
        std::mutex wait_mutex;
        std::condition_variable wake;
        std::thread threads[workers];
        Job job;
    #if defined(_WIN32) || defined(__APPLE__)
        // Desktop scheduling can preempt a spinning participant for far
        // longer than the kernel itself. Pause dispatch after such a call.
        std::chrono::steady_clock::time_point retry_after{};
    #endif

        bool run_chunk(unsigned part) noexcept {
            const auto offset = part * job.chunk;
            const auto count = part == workers ? job.size - offset : job.chunk;
            if (job.scalar_power) {
                const auto *source = reinterpret_cast<const double *>(job.left);
                auto *target = reinterpret_cast<double *>(job.out);
                if (job.norm_width)
                    scalar_power_norm_rows(source + offset * job.norm_width, target + offset,
                                           count, job.norm_width, job.power_exponent);
                else
                    scalar_power_terms(source + offset, target + offset, count, job.power_exponent);
            } else if (job.sqrt_width) {
                sqrt_stepped_span(
                    reinterpret_cast<const int64_t *>(job.left),
                    reinterpret_cast<double *>(job.out), count,
                    job.sqrt_width, job.sqrt_source_row, job.sqrt_target_row, offset);
            } else if (job.row_width) {
                cast_scattered_rows(
                    reinterpret_cast<const int64_t *>(job.left) + offset * job.row_width,
                    reinterpret_cast<const Py_ssize_t *>(job.right) + offset,
                    reinterpret_cast<double *>(job.out), count, job.row_width);
            } else {
                return job.kernel(job.left + offset * 8 * job.source_step,
                           job.right ? job.right + offset * 8 : nullptr,
                           job.out + offset * job.width, count);
            }
            return true;
        }

        void worker(unsigned i) noexcept {
            unsigned seen = 0;
            uint64_t control = float_control();
            while (true) {
                unsigned next = generation.load(std::memory_order_acquire);
                for (int j = 0; next == seen && j < spins; ++j) {
                    spin_hint();
                    next = generation.load(std::memory_order_acquire);
                }
                if (next == seen) {
                    std::unique_lock<std::mutex> guard(wait_mutex);
                    ++sleeping;
                    wake.wait(guard, [&] { return generation.load() != seen; });
                    next = generation.load(std::memory_order_acquire);
                    --sleeping;
                }
                if (closing.load(std::memory_order_relaxed)) return;
                if (!job.kernel && !job.row_width && !job.sqrt_width && !job.scalar_power) {
                    if (++warmed == workers) retired.store(next, std::memory_order_release);
                } else {
                    if (job.floating) {
                        if (control != job.control) {
                            control = job.control;
                            set_float_control(control);
                        }
                        set_float_status(0);
                    }
                    completed[i].success = run_chunk(i + 1);
                    if (job.floating) completed[i].flags = float_status();
                }
                completed[i].epoch.store(next, std::memory_order_release);
                // Start the idle timeout after the caller and all workers finish.
                while (retired.load(std::memory_order_acquire) != next
                       && generation.load(std::memory_order_acquire) == next)
                    spin_hint();
                seen = next;
            }
        }

    public:
        const Affinity affinity;

        explicit Team(const Affinity &allowed) : affinity(allowed) {}

        bool start() noexcept {
            try {
                for (unsigned i = 0; i < workers; ++i)
                    threads[i] = std::thread([this, i] { worker(i); });
                return true;
            } catch (...) {
                return false;
            }
        }

        ~Team() {
            closing.store(true, std::memory_order_relaxed);
            {
                std::lock_guard<std::mutex> guard(wait_mutex);
                ++generation;
            }
            wake.notify_all();
            for (auto &thread : threads)
                if (thread.joinable()) thread.join();
        }

        bool execute(const Job &assigned) noexcept {
            if (busy.test_and_set(std::memory_order_acquire)) return false;
    #if defined(_WIN32) || defined(__APPLE__)
            using Clock = std::chrono::steady_clock;
            if (retry_after != Clock::time_point{} && Clock::now() < retry_after) {
                busy.clear(std::memory_order_release);
                return false;
            }
    #endif
            if (warming) {
                for (auto &completion : completed) {
                    if (completion.epoch.load(std::memory_order_acquire) != generation.load()) {
                        busy.clear(std::memory_order_release);
                        return false;
                    }
                }
                warming = false;
            }
            if (sleeping.load()) {
                // A cold call runs serially while the workers wake for the next call.
                warming = true;
                warmed.store(0, std::memory_order_relaxed);
                job.kernel = nullptr;
                job.row_width = 0;
                job.sqrt_width = 0;
                job.scalar_power = false;
                ++generation;
                {
                    std::lock_guard<std::mutex> guard(wait_mutex);
                    wake.notify_all();
                }
                busy.clear(std::memory_order_release);
                return false;
            }
            job = assigned;
            job.chunk = (job.row_width || job.scalar_power) ? job.size / (workers + 1)
                                      : (job.size / (workers + 1)) & ~Py_ssize_t(63);
            uint64_t before = 0, raised = 0;
            if (job.floating) {
                before = float_status();
                set_float_status(0);
            }
    #if defined(_WIN32) || defined(__APPLE__)
            const auto started = Clock::now();
    #endif
            const unsigned current = ++generation;
            if (sleeping.load()) {
                std::lock_guard<std::mutex> guard(wait_mutex);
                wake.notify_all();
            }
            bool success = run_chunk(0);
            for (auto &completion : completed) {
                while (completion.epoch.load(std::memory_order_acquire) != current)
                    spin_hint();
                success &= completion.success;
                if (job.floating) raised |= completion.flags;
            }
            if (job.floating) {
                raised |= float_status();
                success &= !(raised & exceptional_status);
                set_float_status(success && !job.preserve_status ? before | raised : before);
            }
            retired.store(current, std::memory_order_release);
    #if defined(_WIN32) || defined(__APPLE__)
            const auto finished = Clock::now();
            const auto work_width = job.row_width ? job.row_width : (job.norm_width ? job.norm_width : 1);
            const auto limit = std::chrono::microseconds(50) +
                std::chrono::nanoseconds(job.size * work_width * 2);
            // Normal large packed calls take a few microseconds. Allow
            // extra time proportional to bigger jobs before cooling down.
            if (finished - started > limit)
                retry_after = finished + std::chrono::milliseconds(10);
            else
                retry_after = Clock::time_point{};
    #endif
            busy.clear(std::memory_order_release);
            return success;
        }
    };

    struct Cache {
        std::atomic<Team *> team{nullptr};
        std::atomic<unsigned> requests{0};

        ~Cache() {
    #if !defined(_WIN32)
            delete team.load(std::memory_order_relaxed);
    #endif
        }
    };

    static Cache cache;

    #if defined(_WIN32)
    static void shutdown_at_exit() noexcept {
        delete cache.team.exchange(nullptr, std::memory_order_relaxed);
    }
    #else
    static void clear_after_fork() noexcept {
        // The parent owns the inherited team and its threads.
        cache.team.store(nullptr, std::memory_order_relaxed);
        cache.requests.store(0, std::memory_order_relaxed);
    }
    #endif

    static bool execute(Job &job) noexcept {
        Team *team = cache.team.load(std::memory_order_acquire);
        if (!team && cache.requests.load(std::memory_order_relaxed) < 8
            && cache.requests.fetch_add(1, std::memory_order_relaxed) < 8)
            return false;
        const int saved_errno = errno;
    #if defined(_WIN32)
        static const bool cleanup_registered = Py_AtExit(shutdown_at_exit) == 0;
    #else
        static const bool cleanup_registered = pthread_atfork(nullptr, nullptr, clear_after_fork) == 0;
    #endif
        Affinity affinity;
        if (!cleanup_registered || !affinity.read()) {
            errno = saved_errno;
            return false;
        }
        if (!team) {
            Team *candidate = nullptr;
            try {
                candidate = new Team(affinity);
            } catch (...) {
                errno = saved_errno;
                return false;
            }
            if (!candidate->start()) {
                delete candidate;
                errno = saved_errno;
                return false;
            }
            if (cache.team.compare_exchange_strong(team, candidate)) team = candidate;
            else delete candidate;
        }
        const bool success = affinity.matches(team->affinity) && team->execute(job);
        errno = saved_errno;
        return success;
    }
    }
    #endif

    // Use the same checked packed SIMD work as a single serial span.
    // The caller must keep both inputs intact for an exceptional replay.
    static bool nvarray_serial_packed_commutative(const double *left,
            const double *right, double *target, Py_ssize_t size, int op) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE
        const auto *a = reinterpret_cast<const char*>(left);
        const auto *b = reinterpret_cast<const char*>(right);
        auto *out = reinterpret_cast<char*>(target);
        if (op == 0)
            return nvarray_parallel::kernel<NVARRAY_PACKED_ADD>(a, b, out, size);
        return nvarray_parallel::kernel<NVARRAY_PACKED_MULTIPLY>(a, b, out, size);
    #else
        return false;
    #endif
    }

    static bool nvarray_parallel_elementwise(const void *left, const void *right, void *out,
                                            Py_ssize_t size, int op) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE
        if (size < 32768) return false;
        using namespace nvarray_parallel;
        static const Kernel kernels[] = {
            kernel<NVARRAY_PACKED_ADD>, kernel<NVARRAY_PACKED_SUBTRACT>,
            kernel<NVARRAY_PACKED_MULTIPLY>, kernel<NVARRAY_PACKED_DIVIDE>,
            kernel<NVARRAY_PACKED_INT_ADD>, kernel<NVARRAY_PACKED_AND>,
            kernel<NVARRAY_PACKED_OR>, kernel<NVARRAY_PACKED_XOR>,
            kernel<NVARRAY_PACKED_LESS>, kernel<NVARRAY_PACKED_LESS_EQUAL>,
            kernel<NVARRAY_PACKED_EQUAL>, kernel<NVARRAY_PACKED_NOT_EQUAL>,
            kernel<NVARRAY_PACKED_GREATER>, kernel<NVARRAY_PACKED_GREATER_EQUAL>,
            kernel<NVARRAY_PACKED_NEGATIVE>, kernel<NVARRAY_PACKED_ABSOLUTE>,
            kernel<NVARRAY_PACKED_INVERT>, kernel<NVARRAY_PACKED_SQUARE>,
            kernel<NVARRAY_PACKED_SQRT>, kernel<NVARRAY_PACKED_FLOOR>
        };
        const bool comparison = op >= NVARRAY_PACKED_LESS && op <= NVARRAY_PACKED_GREATER_EQUAL;
        const bool floating = op < NVARRAY_PACKED_INT_ADD || comparison || op >= NVARRAY_PACKED_SQUARE;
        const bool sign = op == NVARRAY_PACKED_NEGATIVE || op == NVARRAY_PACKED_ABSOLUTE;
        uint64_t control = 0;
        if (floating || sign) {
            if (!nvarray_can_reorder_float_elements()) return false;
            if (floating) control = float_control();
        }
        Job job{kernels[op], static_cast<const char *>(left), static_cast<const char *>(right),
                static_cast<char *>(out), size, 0, comparison ? 1 : 8, floating, control};
        return execute(job);
    #else
        return false;
    #endif
    }
    static bool nvarray_parallel_predicate(const double *source, unsigned char *target,
                                          Py_ssize_t size, Py_ssize_t step, int op) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE
        if (size < 32768 || (step != 1 && step != -1)) return false;
        using namespace nvarray_parallel;
        static const Kernel forward[] = {
            predicate_kernel<0, false>, predicate_kernel<1, false>,
            predicate_kernel<2, false>, predicate_kernel<3, false>,
            predicate_kernel<4, false>, predicate_kernel<5, false>
        };
        static const Kernel reverse[] = {
            predicate_kernel<0, true>, predicate_kernel<1, true>,
            predicate_kernel<2, true>, predicate_kernel<3, true>,
            predicate_kernel<4, true>, predicate_kernel<5, true>
        };
        const bool floating = NVARRAY_X64_SSE2 && op != 3;
        if (floating && !nvarray_can_reorder_float_elements()) return false;
        Job job{step == 1 ? forward[op] : reverse[op], reinterpret_cast<const char *>(source),
                nullptr, reinterpret_cast<char *>(target), size, 0, 1, floating,
                floating ? float_control() : 0, static_cast<int>(step)};
        return execute(job);
    #else
        return false;
    #endif
    }
    static bool nvarray_parallel_scatter_cast(const int64_t *source, double *target,
                                              const Py_ssize_t *offsets, Py_ssize_t rows,
                                              Py_ssize_t width) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE
        if (rows < 8 || rows * width < 16384) return false;
        using namespace nvarray_parallel;
        const uint64_t control = float_control();
    #if NVARRAY_X64_SSE2
        if (!nvarray_can_reorder_float_elements() || (control & UINT64_C(0x6000))) return false;
    #else
        if (control & ((UINT64_C(3) << 22) | (UINT64_C(1) << 12))) return false;
    #endif
        Job job{nullptr, reinterpret_cast<const char *>(source),
                reinterpret_cast<const char *>(offsets), reinterpret_cast<char *>(target),
                rows, 0, 8, true, control, 1, width, true};
        return execute(job);
    #else
        return false;
    #endif
    }
    static bool nvarray_parallel_sqrt_step_two(
        const int64_t *source, double *target, Py_ssize_t size,
        Py_ssize_t width, Py_ssize_t source_row, Py_ssize_t target_row
    ) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE
        if (size < 16384 || !nvarray_can_reorder_float_elements()) return false;
        using namespace nvarray_parallel;
        const uint64_t control = float_control();
        Job job{nullptr, reinterpret_cast<const char *>(source), nullptr,
                reinterpret_cast<char *>(target), size, 0, 8, true, control,
                1, 0, false, width, source_row, target_row};
        return execute(job);
    #else
        return false;
    #endif
    }
    // Callers validate the complete finite input range before dispatch. Thus
    // worker-local libm calls cannot set errno or raise a domain/range error.
    static bool nvarray_parallel_power_norm(const double *source, double *target,
            Py_ssize_t size, Py_ssize_t width, double exponent) noexcept {
    #if NVARRAY_PARALLEL_ELEMENTWISE && !NVARRAY_X64_SSE2
        if ((width ? (size < 16 || size * width < 2048) : size < 512) ||
            !nvarray_can_reorder_float_elements()) return false;
        using namespace nvarray_parallel;
        const uint64_t control = float_control();
        Job job{nullptr, reinterpret_cast<const char *>(source), nullptr,
                reinterpret_cast<char *>(target), size, 0, 8, true, control};
        job.scalar_power = true;
        job.norm_width = width;
        job.power_exponent = exponent;
        return execute(job);
    #else
        return false;
    #endif
    }
    """
    int NVARRAY_PARALLEL_ELEMENTWISE
    enum:
        NVARRAY_PACKED_ADD
        NVARRAY_PACKED_SUBTRACT
        NVARRAY_PACKED_MULTIPLY
        NVARRAY_PACKED_DIVIDE
        NVARRAY_PACKED_INT_ADD
        NVARRAY_PACKED_AND
        NVARRAY_PACKED_OR
        NVARRAY_PACKED_XOR
        NVARRAY_PACKED_LESS
        NVARRAY_PACKED_LESS_EQUAL
        NVARRAY_PACKED_EQUAL
        NVARRAY_PACKED_NOT_EQUAL
        NVARRAY_PACKED_GREATER
        NVARRAY_PACKED_GREATER_EQUAL
        NVARRAY_PACKED_NEGATIVE
        NVARRAY_PACKED_ABSOLUTE
        NVARRAY_PACKED_INVERT
        NVARRAY_PACKED_SQUARE
        NVARRAY_PACKED_SQRT
        NVARRAY_PACKED_FLOOR
    bint nvarray_serial_packed_commutative(
        const double *, const double *, double *, Py_ssize_t, int
    ) noexcept
    bint nvarray_parallel_elementwise(
        const void *, const void *, void *, Py_ssize_t, int
    ) noexcept
    bint nvarray_parallel_predicate(
        const double *, unsigned char *, Py_ssize_t, Py_ssize_t, int
    ) noexcept
    bint nvarray_parallel_scatter_cast(
        const int64_t *, double *, const Py_ssize_t *, Py_ssize_t, Py_ssize_t
    ) noexcept
    bint nvarray_parallel_power_norm(
        const double *, double *, Py_ssize_t, Py_ssize_t, double
    ) noexcept
    bint nvarray_parallel_sqrt_step_two(
        const int64_t *, double *, Py_ssize_t, Py_ssize_t, Py_ssize_t, Py_ssize_t
    ) noexcept

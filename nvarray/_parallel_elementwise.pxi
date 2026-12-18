cdef extern from *:
    """
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && defined(__linux__) && __cplusplus >= 201703L && \
        (defined(__GNUC__) || defined(__clang__))
    #define NVARRAY_PARALLEL_ELEMENTWISE 1
    #include <cerrno>
    #include <condition_variable>
    #include <mutex>
    #include <new>
    #include <pthread.h>
    #include <sched.h>
    #include <thread>
    #include <unistd.h>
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

    #if NVARRAY_ARM_NEON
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

    using Kernel = void (*)(const char *, const char *, char *, Py_ssize_t);

    template<int Op>
    static void kernel(const char *left, const char *right, char *out, Py_ssize_t size) noexcept {
        const auto *a = reinterpret_cast<const double *>(left);
        const auto *b = reinterpret_cast<const double *>(right);
        auto *target = reinterpret_cast<double *>(out);
        constexpr bool compare = Op >= NVARRAY_PACKED_LESS && Op <= NVARRAY_PACKED_GREATER_EQUAL;
        if (Op <= NVARRAY_PACKED_DIVIDE || Op == NVARRAY_PACKED_SQUARE) {
            constexpr int operation = Op == NVARRAY_PACKED_SQUARE ? NVARRAY_PACKED_MULTIPLY : Op;
            Py_ssize_t i = 0;
            for (; i + 8 <= size; i += 8) {
                const auto x = vld1q_f64_x4(a + i);
                const auto y = Op == NVARRAY_PACKED_SQUARE ? x : vld1q_f64_x4(b + i);
                float64x2x4_t result;
                for (int lane = 0; lane < 4; ++lane)
                    result.val[lane] = nvarray_ordered_arithmetic_pair<operation>(x.val[lane], y.val[lane]);
                vst1q_f64_x4(target + i, result);
            }
            if (i < size)
                nvarray_ordered_arithmetic_packed<operation>(
                    a + i, Op == NVARRAY_PACKED_SQUARE ? a + i : b + i, target + i, size - i);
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
                if (Op == NVARRAY_PACKED_SQRT)
                    __asm__ volatile ("fsqrt %d0, %d1" : "=w"(result) : "w"(x));
                else
                    __asm__ volatile ("frintm %d0, %d1" : "=w"(result) : "w"(x));
                target[i] = result;
            }
        }
    }

    template<int Op, bool Reversed>
    static void predicate_kernel(const char *left, const char *, char *out, Py_ssize_t size) noexcept {
        const auto *source = reinterpret_cast<const double *>(left);
        auto *target = reinterpret_cast<unsigned char *>(out);
        Py_ssize_t i = nvarray_float_predicate_neon<Op, Reversed>(source, target, size);
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + (Reversed ? -i : i), sizeof(bits));
            const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
            if (Op == 0) target[i] = magnitude > infinity;
            else if (Op == 1) target[i] = magnitude == infinity;
            else if (Op == 2) target[i] = magnitude < infinity;
            else if (Op == 3) target[i] = bits >> 63;
            else if (Op == 4) target[i] = bits == UINT64_C(0xfff0000000000000);
            else target[i] = bits == infinity;
        }
    }

    static inline uint64_t float_status() noexcept {
        uint64_t value;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(value) :: "memory");
        return value;
    }

    static inline void set_float_status(uint64_t value) noexcept {
        __asm__ volatile ("msr fpsr, %0" :: "r"(value) : "memory");
    }

    static void cast_scattered_rows(const int64_t *source, const Py_ssize_t *offsets,
                                    double *target, Py_ssize_t rows, Py_ssize_t width) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row)
            nvarray_int64_to_double_hardware(source + row * width, target + offsets[row], width);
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
    };

    class Team {
        static constexpr unsigned workers = 4;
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

        void run_chunk(unsigned part) noexcept {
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
                job.kernel(job.left + offset * 8 * job.source_step,
                           job.right ? job.right + offset * 8 : nullptr,
                           job.out + offset * job.width, count);
            }
        }

        void worker(unsigned i) noexcept {
            unsigned seen = 0;
            uint64_t control;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
            while (true) {
                unsigned next = generation.load(std::memory_order_acquire);
                for (int j = 0; next == seen && j < spins; ++j) {
                    __asm__ volatile ("yield");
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
                            __asm__ volatile ("msr fpcr, %0" :: "r"(control) : "memory");
                        }
                        set_float_status(0);
                    }
                    run_chunk(i + 1);
                    if (job.floating) completed[i].flags = float_status();
                }
                completed[i].epoch.store(next, std::memory_order_release);
                // Start the idle timeout after the caller and all workers finish.
                while (retired.load(std::memory_order_acquire) != next
                       && generation.load(std::memory_order_acquire) == next)
                    __asm__ volatile ("yield");
                seen = next;
            }
        }

    public:
        const cpu_set_t affinity;

        explicit Team(const cpu_set_t &allowed) : affinity(allowed) {}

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
            const unsigned current = ++generation;
            if (sleeping.load()) {
                std::lock_guard<std::mutex> guard(wait_mutex);
                wake.notify_all();
            }
            run_chunk(0);
            for (auto &completion : completed) {
                while (completion.epoch.load(std::memory_order_acquire) != current)
                    __asm__ volatile ("yield");
                if (job.floating) raised |= completion.flags;
            }
            bool success = true;
            if (job.floating) {
                raised |= float_status();
                success = !(raised & (FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW));
                set_float_status(success && !job.preserve_status ? before | raised : before);
            }
            retired.store(current, std::memory_order_release);
            busy.clear(std::memory_order_release);
            return success;
        }
    };

    struct Cache {
        std::atomic<Team *> team{nullptr};
        std::atomic<unsigned> requests{0};

        ~Cache() { delete team.load(std::memory_order_relaxed); }
    };

    static Cache cache;

    static void clear_after_fork() noexcept {
        // The parent owns the inherited team and its threads.
        cache.team.store(nullptr, std::memory_order_relaxed);
        cache.requests.store(0, std::memory_order_relaxed);
    }

    static bool execute(Job &job) noexcept {
        Team *team = cache.team.load(std::memory_order_acquire);
        if (!team && cache.requests.load(std::memory_order_relaxed) < 8
            && cache.requests.fetch_add(1, std::memory_order_relaxed) < 8)
            return false;
        const int saved_errno = errno;
        static const bool fork_guard = pthread_atfork(nullptr, nullptr, clear_after_fork) == 0;
        cpu_set_t affinity;
        if (!fork_guard || sched_getaffinity(0, sizeof(affinity), &affinity) || CPU_COUNT(&affinity) < 5) {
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
        const bool success = CPU_EQUAL(&affinity, &team->affinity) && team->execute(job);
        errno = saved_errno;
        return success;
    }
    }
    #endif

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
            if (floating) __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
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
        Job job{step == 1 ? forward[op] : reverse[op], reinterpret_cast<const char *>(source),
                nullptr, reinterpret_cast<char *>(target), size, 0, 1, false, 0, static_cast<int>(step)};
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
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
        if (control & ((UINT64_C(3) << 22) | (UINT64_C(1) << 12))) return false;
        using namespace nvarray_parallel;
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
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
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
    #if NVARRAY_PARALLEL_ELEMENTWISE
        if ((width ? (size < 16 || size * width < 2048) : size < 512) ||
            !nvarray_can_reorder_float_elements()) return false;
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
        using namespace nvarray_parallel;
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
    bint nvarray_parallel_elementwise(const void *, const void *, void *, Py_ssize_t, int) noexcept
    bint nvarray_parallel_predicate(const double *, unsigned char *, Py_ssize_t, Py_ssize_t, int) noexcept
    bint nvarray_parallel_scatter_cast(const int64_t *, double *, const Py_ssize_t *,
                                      Py_ssize_t, Py_ssize_t) noexcept
    bint nvarray_parallel_power_norm(const double *, double *, Py_ssize_t, Py_ssize_t, double) noexcept
    bint nvarray_parallel_sqrt_step_two(const int64_t *, double *, Py_ssize_t,
                                       Py_ssize_t, Py_ssize_t, Py_ssize_t) noexcept

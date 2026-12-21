from libc.stdint cimport int64_t, uint16_t, uint64_t, uint32_t, uintptr_t, INT64_MIN
from libc.stdlib cimport calloc, free, malloc
from libc.string cimport memcpy, memmove, memset, strcmp
from libcpp.algorithm cimport sort as cpp_sort, unique as cpp_unique
from libc.math cimport (
    acos,
    asin as c_asin,
    asinh as c_asinh,
    atan as c_atan,
    atan2,
    ceil as c_ceil,
    cos as c_cos,
    exp as c_exp,
    expm1 as c_expm1,
    fabs as c_fabs,
    floor as c_floor,
    log as c_log,
    log10 as c_log10,
    log1p as c_log1p,
    log2 as c_log2,
    sinh as c_sinh,
    trunc as c_trunc,
    fmod,
    hypot as c_hypot,
    pow as c_pow,
    sin as c_sin,
    sqrt as c_sqrt,
    fmax as c_fmax,
    fmin as c_fmin,
    fma as c_fma,
    tan as c_tan,
    nearbyint,
    isnan as c_isnan,
    isfinite as c_isfinite,
    isinf as c_isinf,
    copysign as c_copysign,
    frexp,
    ldexp,
    INFINITY,
    NAN,
)
from cpython.bytes cimport (
    PyBytes_AS_STRING,
    PyBytes_FromStringAndSize,
    PyBytes_GET_SIZE,
)
from cpython.contextvars cimport PyContextVar_Get
from cpython.buffer cimport (
    Py_buffer,
    PyObject_GetBuffer,
    PyBuffer_Release,
    PyBuffer_IsContiguous,
    PyBUF_SIMPLE,
    PyBUF_FULL,
    PyBUF_FULL_RO,
    PyBUF_WRITABLE,
    PyBUF_FORMAT,
    PyBUF_ND,
    PyBUF_STRIDES,
    PyBUF_C_CONTIGUOUS,
    PyBUF_F_CONTIGUOUS,
    PyBUF_ANY_CONTIGUOUS,
)
from cpython.long cimport (
    PyLong_AsDouble,
    PyLong_AsLongLong,
    PyLong_AsLongLongAndOverflow,
    PyLong_AsUnsignedLongMask,
)
from cpython.float cimport PyFloat_AsDouble, PyFloat_AS_DOUBLE, PyFloat_CheckExact
from cpython.list cimport PyList_New
from cpython.iterobject cimport PySeqIter_New
from cpython.mem cimport PyMem_Malloc, PyMem_Free
from cpython.number cimport PyNumber_Index
from cpython.object cimport Py_TYPE
from cpython.pyport cimport PY_SSIZE_T_MAX
from cpython.ref cimport PyObject, Py_INCREF, Py_DECREF, Py_XDECREF
from cpython.slice cimport PySlice_GetIndicesEx
from cpython.tuple cimport PyTuple_GET_ITEM, PyTuple_New
from libcpp.vector cimport vector
cimport cython
from contextlib import contextmanager as _contextmanager
from contextvars import ContextVar as _ContextVar
from os import getenv as _getenv

_ARG_MISSING = object()


cdef extern from *:
    """
    #include <algorithm>
    #include <atomic>
    #include <random>
    #include <cstdint>
    #ifndef NVARRAY_COMMON_KERNELS
    #define NVARRAY_COMMON_KERNELS 0
    #endif
    static std::atomic<bool> nvarray_vector_math_default{false};
    static void nvarray_set_vector_math_default(bool enabled) noexcept {
        nvarray_vector_math_default.store(enabled, std::memory_order_relaxed);
    }
    static bool nvarray_get_vector_math_default() noexcept {
        return nvarray_vector_math_default.load(std::memory_order_relaxed);
    }
    #if !NVARRAY_COMMON_KERNELS
    static thread_local bool nvarray_operation_vector_math = false;
    struct nvarray_vector_math_scope {
        const bool previous = nvarray_operation_vector_math;
        void use(bool enabled) noexcept { nvarray_operation_vector_math = enabled; }
        ~nvarray_vector_math_scope() { nvarray_operation_vector_math = previous; }
    };
    static bool nvarray_vector_math_enabled() noexcept { return nvarray_operation_vector_math; }
    #else
    struct nvarray_vector_math_scope {
        void use(bool) noexcept {}
    };
    static bool nvarray_vector_math_enabled() noexcept { return false; }
    #endif
    #if !NVARRAY_COMMON_KERNELS && defined(__aarch64__) && defined(__ARM_NEON)
    #define NVARRAY_ARM_NEON 1
    #else
    #define NVARRAY_ARM_NEON 0
    #endif
    #if !NVARRAY_COMMON_KERNELS && defined(_MSC_VER) && defined(_M_ARM64)
    #define NVARRAY_MSVC_ARM64 1
    #else
    #define NVARRAY_MSVC_ARM64 0
    #endif
    #if !NVARRAY_COMMON_KERNELS && defined(_MSC_VER) && defined(_M_X64)
    #define NVARRAY_MSVC_X64 1
    #else
    #define NVARRAY_MSVC_X64 0
    #endif
    #if !NVARRAY_COMMON_KERNELS && defined(__aarch64__) && defined(_GLIBCXX_RELEASE) && _GLIBCXX_RELEASE == 13
    #define NVARRAY_GLIBCXX13_ARM_RANDOM 1
    #else
    #define NVARRAY_GLIBCXX13_ARM_RANDOM 0
    #endif
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_GLIBCXX13_ARM_RANDOM && NVARRAY_ARM_NEON)
    #include <arm_neon.h>
    #elif NVARRAY_MSVC_X64
    #include <emmintrin.h>
    #endif
    #if NVARRAY_GLIBCXX13_ARM_RANDOM || NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64 || (defined(__GNUC__) && !defined(__clang__) && \
        defined(__x86_64__) && defined(_GLIBCXX_RELEASE) && (_GLIBCXX_RELEASE == 11 || _GLIBCXX_RELEASE == 15)) || \
        (defined(_LIBCPP_VERSION) && _LIBCPP_VERSION == 220106)
    // MT19937 with a whole-block refill and optional STL-compatible bulk draws.
    class nvarray_random_engine {
        static constexpr unsigned state_size = 624;
        static constexpr unsigned middle = 397;
        static constexpr unsigned wrap = state_size - middle;
        uint32_t state[state_size], tempered[state_size], seed_state[state_size];
        uint32_t last_seed = 0;
        bool has_seed = false;
        unsigned index;

    #if NVARRAY_MSVC_ARM64 || (NVARRAY_GLIBCXX13_ARM_RANDOM && NVARRAY_ARM_NEON)
        static uint32x4_t twist(uint32x4_t a, uint32x4_t b, uint32x4_t c) {
            const uint32x4_t joined = vbslq_u32(vdupq_n_u32(0x80000000), a, b);
            const uint32x4_t odd = vsubq_u32(vdupq_n_u32(0), vandq_u32(joined, vdupq_n_u32(1)));
            return veorq_u32(veorq_u32(c, vshrq_n_u32(joined, 1)),
                            vandq_u32(odd, vdupq_n_u32(0x9908b0df)));
        }

    #elif NVARRAY_MSVC_X64
        static __m128i twist(__m128i a, __m128i b, __m128i c) {
            const __m128i top = _mm_set1_epi32(INT32_MIN);
            const __m128i joined = _mm_or_si128(_mm_and_si128(top, a), _mm_andnot_si128(top, b));
            const __m128i odd = _mm_sub_epi32(_mm_setzero_si128(), _mm_and_si128(joined, _mm_set1_epi32(1)));
            return _mm_xor_si128(_mm_xor_si128(c, _mm_srli_epi32(joined, 1)),
                _mm_and_si128(odd, _mm_set1_epi32(static_cast<int32_t>(UINT32_C(0x9908b0df)))));
        }
    #endif

        static uint32_t twist_one(uint32_t a, uint32_t b, uint32_t c) {
            const uint32_t joined = (a & 0x80000000u) | (b & 0x7fffffffu);
            return c ^ (joined >> 1) ^ ((0u - (joined & 1u)) & 0x9908b0dfu);
        }

    #if defined(_MSC_VER)
        __declspec(noinline)
    #else
        __attribute__((noinline))
    #endif
        void refill() {
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_GLIBCXX13_ARM_RANDOM && NVARRAY_ARM_NEON)
            unsigned i = 0;
            for (; i + 4 <= wrap; i += 4)
                vst1q_u32(state + i, twist(vld1q_u32(state + i), vld1q_u32(state + i + 1),
                                          vld1q_u32(state + i + middle)));
            for (; i < wrap; ++i)
                state[i] = twist_one(state[i], state[i + 1], state[i + middle]);
            // After wrap, the recurrence reads values already produced in this block.
            for (; i + 4 < state_size; i += 4)
                vst1q_u32(state + i, twist(vld1q_u32(state + i), vld1q_u32(state + i + 1),
                                          vld1q_u32(state + i - wrap)));
            for (; i < state_size - 1; ++i)
                state[i] = twist_one(state[i], state[i + 1], state[i - wrap]);
            state[state_size - 1] = twist_one(state[state_size - 1], state[0], state[middle - 1]);
            for (i = 0; i < state_size; i += 4) {
                uint32x4_t value = vld1q_u32(state + i);
                value = veorq_u32(value, vshrq_n_u32(value, 11));
                value = veorq_u32(value, vandq_u32(vshlq_n_u32(value, 7), vdupq_n_u32(0x9d2c5680)));
                value = veorq_u32(value, vandq_u32(vshlq_n_u32(value, 15), vdupq_n_u32(0xefc60000)));
                vst1q_u32(tempered + i, veorq_u32(value, vshrq_n_u32(value, 18)));
            }
    #elif NVARRAY_MSVC_X64
            unsigned i = 0;
            for (; i + 4 <= wrap; i += 4) {
                _mm_storeu_si128(reinterpret_cast<__m128i *>(state + i), twist(
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i)),
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i + 1)),
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i + middle))));
            }
            for (; i < wrap; ++i)
                state[i] = twist_one(state[i], state[i + 1], state[i + middle]);
            for (; i + 4 < state_size; i += 4) {
                _mm_storeu_si128(reinterpret_cast<__m128i *>(state + i), twist(
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i)),
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i + 1)),
                    _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i - wrap))));
            }
            state[state_size - 1] = twist_one(state[state_size - 1], state[0], state[middle - 1]);
            const __m128i first_mask = _mm_set1_epi32(static_cast<int32_t>(UINT32_C(0x9d2c5680)));
            const __m128i second_mask = _mm_set1_epi32(static_cast<int32_t>(UINT32_C(0xefc60000)));
            for (i = 0; i < state_size; i += 4) {
                __m128i value = _mm_loadu_si128(reinterpret_cast<const __m128i *>(state + i));
                value = _mm_xor_si128(value, _mm_srli_epi32(value, 11));
                value = _mm_xor_si128(value, _mm_and_si128(_mm_slli_epi32(value, 7), first_mask));
                value = _mm_xor_si128(value, _mm_and_si128(_mm_slli_epi32(value, 15), second_mask));
                _mm_storeu_si128(reinterpret_cast<__m128i *>(tempered + i),
                    _mm_xor_si128(value, _mm_srli_epi32(value, 18)));
            }
    #else
            for (unsigned i = 0; i < wrap; ++i)
                state[i] = twist_one(state[i], state[i + 1], state[i + middle]);
            for (unsigned i = wrap; i < state_size - 1; ++i)
                state[i] = twist_one(state[i], state[i + 1], state[i - wrap]);
            state[state_size - 1] = twist_one(state[state_size - 1], state[0], state[middle - 1]);
            for (unsigned i = 0; i < state_size; ++i) {
                uint32_t value = state[i];
                value ^= value >> 11;
                value ^= (value << 7) & 0x9d2c5680u;
                value ^= (value << 15) & 0xefc60000u;
                tempered[i] = value ^ (value >> 18);
            }
    #endif
            index = 0;
        }

    public:
    #if NVARRAY_MSVC_ARM64 || NVARRAY_GLIBCXX13_ARM_RANDOM
        using result_type = uint32_t;
    #else
        using result_type = std::mt19937::result_type;
    #endif
        static constexpr result_type min() { return 0; }
        static constexpr result_type max() { return UINT32_MAX; }

        nvarray_random_engine() { seed(5489u); }

        void seed(uint32_t value) {
            if (!has_seed || last_seed != value) {
                seed_state[0] = value;
                for (unsigned i = 1; i < state_size; ++i) {
                    const uint32_t previous = seed_state[i - 1];
                    seed_state[i] = 1812433253u * (previous ^ (previous >> 30)) + i;
                }
                last_seed = value;
                has_seed = true;
            }
            memcpy(state, seed_state, sizeof(state));
            index = state_size;
        }

    #if defined(_MSC_VER)
        __forceinline
    #endif
        result_type operator()() {
            if (index == state_size) refill();
            return tempered[index++];
        }

    #if NVARRAY_GLIBCXX13_ARM_RANDOM
        void fill_glibcxx_unit(double *out, Py_ssize_t count) {
            // libstdc++ 13's canonical double consumes two complete draws,
            // placing the earlier draw in the low word. A rounded uint64
            // conversion followed by exact binary scaling is the same sum.
            while (count) {
                if (index == state_size) refill();
                if (index == state_size - 1) {
                    *out++ = std::generate_canonical<double, 53>(*this);
                    --count;
                    continue;
                }
                const unsigned batch = static_cast<unsigned>(
                    (std::min)(count, static_cast<Py_ssize_t>((state_size - index) / 2)));
                unsigned j = 0;
    #if NVARRAY_ARM_NEON && defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
                const auto upper = vdupq_n_f64(0x1.fffffffffffffp-1);
                for (; j + 2 <= batch; j += 2) {
                    const auto draws = vreinterpretq_u64_u32(vld1q_u32(tempered + index + 2*j));
                    const auto unit = vmulq_n_f64(vcvtq_f64_u64(draws), 0x1p-64);
                    vst1q_f64(out + j, vminq_f64(unit, upper));
                }
    #endif
                for (; j < batch; ++j) {
                    const unsigned k = index + 2*j;
                    const uint64_t draws = (static_cast<uint64_t>(tempered[k+1]) << 32) | tempered[k];
                    const double unit = static_cast<double>(draws) * 0x1p-64;
                    out[j] = unit < 1.0 ? unit : 0x1.fffffffffffffp-1;
                }
                index += 2 * batch;
                out += batch;
                count -= batch;
            }
        }
    #endif

    #if _MSVC_STL_UPDATE == 202604L
        void fill_unit(double *out, Py_ssize_t count) {
            // This STL's generate_canonical<double, 53> keeps the high 53 bits
            // of two consecutive draws, with the earlier draw in the low word.
            while (count) {
                if (index == state_size) refill();
                if (index == state_size - 1) {
                    *out++ = std::generate_canonical<double, 53>(*this);
                    --count;
                    continue;
                }
                const unsigned batch = static_cast<unsigned>(
                    (std::min)(count, static_cast<Py_ssize_t>((state_size - index) / 2)));
                unsigned j = 0;
    #if NVARRAY_MSVC_ARM64
                for (; j + 2 <= batch; j += 2) {
                    const uint64x2_t draws = vreinterpretq_u64_u32(
                        vld1q_u32(tempered + index + 2*j));
                    vst1q_f64(out + j, vmulq_n_f64(vcvtq_f64_u64(vshrq_n_u64(draws, 11)), 0x1p-53));
                }
    #endif
                for (; j < batch; ++j) {
                    const unsigned k = index + 2*j;
                    const uint64_t draws = (static_cast<uint64_t>(tempered[k + 1]) << 32) | tempered[k];
                    out[j] = static_cast<double>(static_cast<int64_t>(draws >> 11)) * 0x1p-53;
                }
                index += 2 * batch;
                out += batch;
                count -= batch;
            }
        }

        template <typename T>
        void fill_bounded(T *out, Py_ssize_t count, int64_t low, uint32_t width) {
            // The STL uses the high word of draw * width after rejecting
            // products whose low word is below this threshold.
            const uint32_t threshold = (0u - width) % width;
            while (count) {
                if (index == state_size) refill();
                const uint32_t *next = tempered + index;
                const uint32_t *end = tempered + state_size;
                for (; next != end && count; ++next) {
                    const uint64_t product = static_cast<uint64_t>(*next) * width;
                    if (static_cast<uint32_t>(product) >= threshold) {
                        *out++ = static_cast<T>(low + static_cast<int64_t>(product >> 32));
                        --count;
                    }
                }
                index = static_cast<unsigned>(next - tempered);
            }
        }
    #endif
    };
    #else
    using nvarray_random_engine = std::mt19937;
    #endif

    #if !NVARRAY_COMMON_KERNELS && defined(__clang__) && defined(__aarch64__) && defined(_GLIBCXX_RELEASE) && _GLIBCXX_RELEASE == 13
    static inline double nvarray_random_unit(nvarray_random_engine& engine) {
        // libstdc++ 13's generate_canonical<double, 53> consumes two 32-bit draws.
        // Keep its draw order, rounding, and upper bound without computing logl.
        const double low_word = static_cast<double>(engine());
        const double high_word = static_cast<double>(engine());
        const double value = (low_word + high_word * 0x1p32) * 0x1p-64;
        return value < 1.0 ? value : 0x1.fffffffffffffp-1;
    }
    #endif

    static void nvarray_random_real(nvarray_random_engine& engine, double *out,
                                    Py_ssize_t count, double low, double high) {
    #if (NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64) && _MSVC_STL_UPDATE == 202604L
        if (count >= 32) {
            engine.fill_unit(out, count);
            if (low != 0.0 || std::signbit(low) || high != 1.0) {
                const double width = high - low;
                if (low <= high) {
                    for (Py_ssize_t i = 0; i < count; ++i) out[i] = out[i] * width + low;
                } else {
                    for (Py_ssize_t i = 0; i < count; ++i) out[i] = low + width * out[i];
                }
            }
            return;
        }
    #endif
    #if NVARRAY_GLIBCXX13_ARM_RANDOM
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
        if (count >= 32 && !(control & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15))) {
            engine.fill_glibcxx_unit(out, count);
            if (low != 0.0 || std::signbit(low) || high != 1.0) {
                const double width = high - low;
                if (low <= high) {
                    for (Py_ssize_t i = 0; i < count; ++i) out[i] = out[i] * width + low;
                } else {
                    for (Py_ssize_t i = 0; i < count; ++i) out[i] = low + width * out[i];
                }
            }
            return;
        }
    #endif
    #if !NVARRAY_COMMON_KERNELS && defined(__clang__) && defined(__aarch64__) && defined(_GLIBCXX_RELEASE) && _GLIBCXX_RELEASE == 13
        const double width = high - low;
        if (low <= high) {
            for (Py_ssize_t i = 0; i < count; ++i)
                out[i] = nvarray_random_unit(engine) * width + low;
        } else {
            for (Py_ssize_t i = 0; i < count; ++i)
                out[i] = low + width * nvarray_random_unit(engine);
        }
    #else
        if (low <= high) {
            std::uniform_real_distribution<double> distribution(low, high);
            for (Py_ssize_t i = 0; i < count; ++i) out[i] = distribution(engine);
        } else {
            std::uniform_real_distribution<double> distribution(0.0, 1.0);
            for (Py_ssize_t i = 0; i < count; ++i)
                out[i] = low + (high - low) * distribution(engine);
        }
    #endif
    }
    #if defined(_LIBCPP_VERSION) && _LIBCPP_VERSION == 220106
    // This libc++ takes the low bits of one MT19937 draw for a range of
    // at most 2^32 values, then rejects draws outside the range. Compute
    // the mask once for the entire output and consume the same draws.
    template <typename T>
    static void nvarray_random_libcpp_bounded(nvarray_random_engine& engine, T *out,
                                              Py_ssize_t count, int64_t low, uint64_t width) {
        uint32_t mask = static_cast<uint32_t>(width - 1);
        if (!mask) {
            std::fill_n(out, count, static_cast<T>(low));
            return;
        }
        mask |= mask >> 1;
        mask |= mask >> 2;
        mask |= mask >> 4;
        mask |= mask >> 8;
        mask |= mask >> 16;
        if (mask - (width - 1) <= (mask >> 4)) {
            // Rejection rarely occurs near the top of the masked range.
            for (Py_ssize_t i = 0; i < count; ++i) {
                uint32_t value;
                do {
                    value = static_cast<uint32_t>(engine()) & mask;
                } while (value >= width);
                out[i] = static_cast<T>(low + value);
            }
            return;
        }
        T *const end = out + count;
        while (out != end) {
            const uint32_t value = static_cast<uint32_t>(engine()) & mask;
            const bool accepted = value < width;
            // A rejected draw leaves this slot for the next draw. Mask
            // rejected values so low + value cannot overflow int64_t.
            *out = static_cast<T>(low + (value & (0u - static_cast<uint32_t>(accepted))));
            out += accepted;
        }
    }
    #endif
    static void nvarray_random_int(nvarray_random_engine& engine, int64_t *out,
                                   Py_ssize_t count, int64_t low, int64_t high) {
    #if (NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64) && _MSVC_STL_UPDATE == 202604L
        const uint64_t width = static_cast<uint64_t>(high) - static_cast<uint64_t>(low) + 1;
        if (count >= 32 && width && width <= UINT32_MAX) {
            engine.fill_bounded(out, count, low, static_cast<uint32_t>(width));
            return;
        }
    #elif defined(_LIBCPP_VERSION) && _LIBCPP_VERSION == 220106
        const uint64_t width = static_cast<uint64_t>(high) - static_cast<uint64_t>(low) + 1;
        if (count >= 32 && width && width <= (UINT64_C(1) << 32)) {
            nvarray_random_libcpp_bounded(engine, out, count, low, width);
            return;
        }
    #endif
        std::uniform_int_distribution<int64_t> distribution(low, high);
        for (Py_ssize_t i = 0; i < count; ++i) out[i] = distribution(engine);
    }
    static void nvarray_random_bool(nvarray_random_engine& engine, unsigned char *out,
                                    Py_ssize_t count, int64_t low, int64_t high) {
    #if (NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64) && _MSVC_STL_UPDATE == 202604L
        if (count >= 32) {
            engine.fill_bounded(out, count, low, static_cast<uint32_t>(high - low + 1));
            return;
        }
    #elif defined(_LIBCPP_VERSION) && _LIBCPP_VERSION == 220106
        if (count >= 32) {
            nvarray_random_libcpp_bounded(engine, out, count, low, high - low + 1);
            return;
        }
    #endif
        std::uniform_int_distribution<int64_t> distribution(low, high);
        for (Py_ssize_t i = 0; i < count; ++i)
            out[i] = static_cast<unsigned char>(distribution(engine));
    }
    """
    cppclass nvarray_random_engine:
        nvarray_random_engine() noexcept
        void seed(uint32_t value) noexcept
    void nvarray_random_real(
        nvarray_random_engine &engine,
        double *out,
        Py_ssize_t count,
        double low,
        double high,
    ) except +
    void nvarray_random_int(
        nvarray_random_engine &engine,
        int64_t *out,
        Py_ssize_t count,
        int64_t low,
        int64_t high,
    ) except +
    void nvarray_random_bool(
        nvarray_random_engine &engine,
        unsigned char *out,
        Py_ssize_t count,
        int64_t low,
        int64_t high,
    ) except +


cdef extern from *:
    """
    #include <algorithm>
    #include <cmath>
    #include <cstdint>
    #include <new>
    #include <vector>
    #include <fenv.h>
    template <int kind>
    static inline bool nvarray_sort_less(const void *source, Py_ssize_t stride,
                                         Py_ssize_t i, Py_ssize_t j) {
        if (kind == 0) {
            double a = static_cast<const double *>(source)[i * stride];
            double b = static_cast<const double *>(source)[j * stride];
            return !std::isnan(a) && (std::isnan(b) || a < b);
        }
        if (kind == 1) {
            const int64_t *p = static_cast<const int64_t *>(source);
            return p[i * stride] < p[j * stride];
        }
        const unsigned char *p = static_cast<const unsigned char *>(source);
        return (p[i * stride] != 0) < (p[j * stride] != 0);
    }
    static inline bool nvarray_sort_less(const void *source, Py_ssize_t stride,
                                         int kind, Py_ssize_t i, Py_ssize_t j) {
        if (kind == 0) return nvarray_sort_less<0>(source, stride, i, j);
        if (kind == 1) return nvarray_sort_less<1>(source, stride, i, j);
        return nvarray_sort_less<2>(source, stride, i, j);
    }
    static int nvarray_sort_direction(const void *source, Py_ssize_t stride,
                                      Py_ssize_t count, int kind) {
        bool ascending = true, strictly_descending = true;
        for (Py_ssize_t i = 1; i < count; ++i) {
            if (nvarray_sort_less(source, stride, kind, i, i - 1)) ascending = false;
            else strictly_descending = false;
            if (!ascending && !strictly_descending) break;
        }
        return ascending ? 1 : (strictly_descending ? -1 : 0);
    }
    static inline void nvarray_small_sort_indices(const void *source, Py_ssize_t stride,
                                     Py_ssize_t count, int kind, int64_t *out, bool descending) noexcept {
            for (Py_ssize_t i = 0; i < count; ++i) {
                Py_ssize_t j = i;
                while (j > 0 && (descending
                       ? nvarray_sort_less(source, stride, kind, out[j - 1], i)
                       : nvarray_sort_less(source, stride, kind, i, out[j - 1]))) {
                    out[j] = out[j - 1];
                    --j;
                }
                out[j] = i;
            }
    }
    template<bool descending>
    static void nvarray_sort_float_triplets_ordered(const double *source, void *target,
            Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t column_step,
            bool indices) noexcept {
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const double *values = source + row * row_step;
            const double keys[3] = {values[0], values[column_step], values[2 * column_step]};
            const auto before = [&keys](Py_ssize_t a, Py_ssize_t b) {
                return nvarray_sort_less<0>(keys, 1, descending ? b : a, descending ? a : b);
            };
            Py_ssize_t first = 0, second = 1, third = 2;
            if (before(second, first)) std::swap(first, second);
            if (before(third, second)) {
                std::swap(second, third);
                if (before(second, first)) std::swap(first, second);
            }
            if (indices) {
                int64_t *out = static_cast<int64_t *>(target) + row * 3;
                out[0] = first;
                out[1] = second;
                out[2] = third;
            } else {
                double *out = static_cast<double *>(target) + row * 3;
                out[0] = keys[first];
                out[1] = keys[second];
                out[2] = keys[third];
            }
        }
    }

    static void nvarray_sort_float_triplets(const double *source, void *target,
            Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t column_step,
            bool descending, bool indices) noexcept {
        if (descending)
            nvarray_sort_float_triplets_ordered<true>(source, target, rows, row_step,
                                                     column_step, indices);
        else
            nvarray_sort_float_triplets_ordered<false>(source, target, rows, row_step,
                                                      column_step, indices);
    }

    template <int kind, bool descending>
    static void nvarray_stable_sort_indices(const void *source, Py_ssize_t stride,
                                            Py_ssize_t count, int64_t *out) {
        for (Py_ssize_t i = 0; i < count; ++i) out[i] = i;
        auto less = [=](int64_t i, int64_t j) {
            if (descending) std::swap(i, j);
            return nvarray_sort_less<kind>(source, stride,
                                           static_cast<Py_ssize_t>(i),
                                           static_cast<Py_ssize_t>(j));
        };
        std::stable_sort(out, out + count, less);
    }
    template <int kind>
    static void nvarray_sort_indices_ordered(const void *source, Py_ssize_t stride,
                                              Py_ssize_t count, int64_t *out, bool descending) {
        if (descending) nvarray_stable_sort_indices<kind, true>(source, stride, count, out);
        else nvarray_stable_sort_indices<kind, false>(source, stride, count, out);
    }
    template <bool indices>
    static bool nvarray_bucket_sort_integer(const int64_t *source, Py_ssize_t stride,
                                            Py_ssize_t count, int64_t *out,
                                            Py_ssize_t output_stride, bool descending) {
        constexpr uint64_t capacity = 256;
        int64_t low = source[0], high = low;
        for (Py_ssize_t i = 1; i < count; ++i) {
            const int64_t value = source[i * stride];
            low = std::min(low, value);
            high = std::max(high, value);
            // Unsigned subtraction also covers the full signed int64 range.
            if (static_cast<uint64_t>(high) - static_cast<uint64_t>(low) >= capacity)
                return false;
        }
        const auto base = static_cast<uint64_t>(low);
        const auto width = static_cast<uint64_t>(high) - base + 1;
        Py_ssize_t offsets[capacity];
        std::fill_n(offsets, width, Py_ssize_t{0});
        unsigned char local_buckets[capacity];
        unsigned char *buckets = local_buckets;
        std::vector<unsigned char> heap_buckets;
        if (indices && count > static_cast<Py_ssize_t>(capacity)) {
            heap_buckets.resize(count);
            buckets = heap_buckets.data();
        }
        for (Py_ssize_t i = 0; i < count; ++i) {
            const auto bucket = static_cast<uint64_t>(source[i * stride]) - base;
            if (bucket >= width) return false;
            if (indices) buckets[i] = static_cast<unsigned char>(bucket);
            ++offsets[bucket];
        }
        Py_ssize_t position = 0;
        for (uint64_t i = 0; i < width; ++i) {
            const auto bucket = descending ? width - 1 - i : i;
            const Py_ssize_t occurrences = offsets[bucket];
            if (indices) {
                offsets[bucket] = position;
                position += occurrences;
            } else {
                const int64_t value = low + static_cast<int64_t>(bucket);
                for (Py_ssize_t j = 0; j < occurrences; ++j)
                    out[position++ * output_stride] = value;
            }
        }
        if (indices) {
            // Visit input indices in logical order to preserve ties.
            for (Py_ssize_t i = 0; i < count; ++i)
                out[offsets[buckets[i]]++] = i;
        }
        return true;
    }
    struct nvarray_sort_scratch {
        std::vector<int64_t> values;
        std::vector<int64_t> positions;
    };

    template <bool indices, bool floating = false>
    static bool nvarray_radix_sort(const void *source, Py_ssize_t stride,
            Py_ssize_t count, int64_t *out, Py_ssize_t output_stride, bool descending,
            nvarray_sort_scratch &scratch) noexcept {
        if (count < 256) return false;
        const auto length = static_cast<size_t>(count);
        if (length > scratch.values.max_size() / 2 ||
            (indices && length > scratch.positions.max_size() / 2)) return false;
        try {
            scratch.values.resize(length * 2);
            if (indices) scratch.positions.resize(length * 2);
        } catch (const std::bad_alloc &) {
            return false;
        }
        int64_t *from = scratch.values.data(), *to = from + count;
        int64_t *from_positions = indices ? scratch.positions.data() : nullptr;
        int64_t *to_positions = indices ? from_positions + count : nullptr;
        constexpr uint64_t sign_bit = uint64_t{1} << 63;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        const uint64_t mask = descending ? ~sign_bit : sign_bit;
        for (Py_ssize_t i = 0; i < count; ++i) {
            if (floating) {
                uint64_t bits;
                memcpy(&bits, static_cast<const double *>(source) + i * stride, sizeof(bits));
                const uint64_t magnitude = bits & ~sign_bit;
                // Leave NaN comparisons and subnormal handling to the float comparator.
                if (magnitude > exponent || (magnitude != 0 && magnitude < (UINT64_C(1) << 52)))
                    return false;
                // Both zero signs compare equal. Retain their original order through indices.
                if (magnitude == 0) bits = 0;
                else if (bits & sign_bit) bits ^= ~sign_bit;
                memcpy(from + i, &bits, sizeof(bits));
            } else {
                from[i] = static_cast<const int64_t *>(source)[i * stride];
            }
            if (indices) from_positions[i] = i;
        }
        for (unsigned shift = 0; shift < 64; shift += 8) {
            Py_ssize_t offsets[256] = {};
            const auto bucket = [mask, shift](int64_t value) {
                return ((static_cast<uint64_t>(value) ^ mask) >> shift) & 255;
            };
            for (Py_ssize_t i = 0; i < count; ++i) ++offsets[bucket(from[i])];
            Py_ssize_t prefix = 0;
            for (auto &offset : offsets) {
                const auto occurrences = offset;
                offset = prefix;
                prefix += occurrences;
            }
            // Scatter in input order so each byte pass preserves ties.
            for (Py_ssize_t i = 0; i < count; ++i) {
                const auto at = offsets[bucket(from[i])]++;
                to[at] = from[i];
                if (indices) to_positions[at] = from_positions[i];
            }
            std::swap(from, to);
            if (indices) std::swap(from_positions, to_positions);
        }
        const auto *ordered = indices ? from_positions : from;
        for (Py_ssize_t i = 0; i < count; ++i) out[i * output_stride] = ordered[i];
        return true;
    }

    static void nvarray_sort_integer_values(const int64_t *source, Py_ssize_t stride,
            Py_ssize_t count, int64_t *out, Py_ssize_t output_stride,
            int64_t *work, bool descending, nvarray_sort_scratch &scratch) noexcept {
        if (nvarray_bucket_sort_integer<false>(source, stride, count, out,
                                              output_stride, descending))
            return;
        if (nvarray_radix_sort<false>(source, stride, count, out,
                                             output_stride, descending, scratch))
            return;
        int64_t *values = output_stride == 1 ? out : work;
        for (Py_ssize_t i = 0; i < count; ++i) values[i] = source[i * stride];
        if (descending)
            std::sort(values, values + count, [](int64_t a, int64_t b) { return a > b; });
        else
            std::sort(values, values + count);
        if (output_stride != 1)
            for (Py_ssize_t i = 0; i < count; ++i) out[i * output_stride] = values[i];
    }
    static void nvarray_sort_boolean_values(const unsigned char *source, Py_ssize_t stride,
            Py_ssize_t count, unsigned char *out, Py_ssize_t output_stride,
            bool descending) noexcept {
        Py_ssize_t first = 0;
        for (Py_ssize_t i = 0; i < count; ++i)
            first += (source[i * stride] != 0) == descending;
        for (Py_ssize_t i = 0; i < first; ++i) out[i * output_stride] = descending;
        for (Py_ssize_t i = first; i < count; ++i) out[i * output_stride] = !descending;
    }
    static void nvarray_sort_indices(const void *source, Py_ssize_t stride,
            Py_ssize_t count, int kind, int64_t *out, bool descending,
            nvarray_sort_scratch &scratch, bool float_radix) {
        if (count <= 16) {
            nvarray_small_sort_indices(source, stride, count, kind, out, descending);
            return;
        }
        if (kind == 2) {
            const auto *values = static_cast<const unsigned char *>(source);
            Py_ssize_t front = 0, back = count;
            for (Py_ssize_t i = 0; i < count; ++i) {
                if ((values[i * stride] != 0) == descending) out[front++] = i;
                else out[--back] = i;
            }
            std::reverse(out + back, out + count);
            return;
        }
        int direction = nvarray_sort_direction(source, stride, count, kind);
        if (direction && !descending) {
            for (Py_ssize_t i = 0; i < count; ++i)
                out[i] = direction == 1 ? i : count - i - 1;
            return;
        }
        if (kind == 1) {
            const auto *values = static_cast<const int64_t *>(source);
            if (count >= 32 && nvarray_bucket_sort_integer<true>(
                    values, stride, count, out, 1, descending))
                return;
            if (nvarray_radix_sort<true>(
                    values, stride, count, out, 1, descending, scratch))
                return;
            nvarray_sort_indices_ordered<1>(source, stride, count, out, descending);
        } else {
            if (float_radix && nvarray_radix_sort<true, true>(
                    source, stride, count, out, 1, descending, scratch))
                return;
            nvarray_sort_indices_ordered<0>(source, stride, count, out, descending);
        }
    }
    // Compare independent columns together. Decorated integer ranks preserve
    // stable indices when their low four bits are distinct.
    #if (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64) && (__cplusplus >= 201703L || defined(_MSC_VER) && _MSVC_LANG >= 201703L)
    #define NVARRAY_SORT16_ARM 1
    #else
    #define NVARRAY_SORT16_ARM 0
    #endif
    #if !NVARRAY_COMMON_KERNELS && (defined(_M_X64) || defined(__x86_64__)) && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    #define NVARRAY_SORT16_X64 1
    #include <immintrin.h>
    static inline bool nvarray_avx2_supported() noexcept;
    #else
    #define NVARRAY_SORT16_X64 0
    #endif
    #if NVARRAY_SORT16_ARM
    #include <arm_neon.h>
    #endif
    #if NVARRAY_SORT16_ARM || NVARRAY_SORT16_X64
    #if NVARRAY_SORT16_X64 && !defined(_MSC_VER)
    #define NVARRAY_SORT16_TARGET __attribute__((target("avx2")))
    #else
    #define NVARRAY_SORT16_TARGET
    #endif
    #if defined(_MSC_VER)
    #define NVARRAY_SORT16_NOINLINE __declspec(noinline)
    #else
    #define NVARRAY_SORT16_NOINLINE __attribute__((noinline))
    #endif
    namespace nvarray_sort16 {
    #if NVARRAY_SORT16_ARM
        using Vec = int64x2_t;
        constexpr int lanes = 2;
        static inline Vec splat(int64_t x) noexcept { return vdupq_n_s64(x); }
        static inline Vec greater(Vec x, Vec y) noexcept { return vreinterpretq_s64_u64(vcgtq_s64(x, y)); }
        static inline Vec equal(Vec x, Vec y) noexcept { return vreinterpretq_s64_u64(vceqq_s64(x, y)); }
        static inline Vec bit_and(Vec x, Vec y) noexcept { return vandq_s64(x, y); }
        static inline Vec bit_or(Vec x, Vec y) noexcept { return vorrq_s64(x, y); }
        static inline Vec clear(Vec x, Vec y) noexcept { return vbicq_s64(x, y); }
        static inline Vec select(Vec mask, Vec x, Vec y) noexcept { return vbslq_s64(vreinterpretq_u64_s64(mask), x, y); }
        static inline bool any(Vec x) noexcept { return vgetq_lane_s64(x, 0) | vgetq_lane_s64(x, 1); }
        static inline Vec rank(Vec x) noexcept {
            return veorq_s64(x, vreinterpretq_s64_u64(vshrq_n_u64(vreinterpretq_u64_s64(vshrq_n_s64(x, 63)), 1)));
        }
        static inline Vec shift4(Vec x) noexcept { return vshlq_n_s64(x, 4); }
        template<int step, bool floating>
        static inline Vec load(const char *data, bool last) noexcept {
            Vec bits;
            if constexpr (step == 1) memcpy(&bits, data, sizeof(bits));
            else if (!last) {
                if constexpr (floating) bits = vreinterpretq_s64_f64(vld2q_f64(reinterpret_cast<const double *>(data)).val[0]);
                else bits = vld2q_s64(reinterpret_cast<const int64_t *>(data)).val[0];
            }
            else {
                int64_t pair[2];
                memcpy(pair, data, 8);
                memcpy(pair + 1, data + 16, 8);
                bits = vld1q_s64(pair);
            }
            return bits;
        }
    #else
        using Vec = __m256i;
        constexpr int lanes = 4;
        NVARRAY_SORT16_TARGET static inline Vec splat(int64_t x) noexcept { return _mm256_set1_epi64x(x); }
        NVARRAY_SORT16_TARGET static inline Vec greater(Vec x, Vec y) noexcept { return _mm256_cmpgt_epi64(x, y); }
        NVARRAY_SORT16_TARGET static inline Vec equal(Vec x, Vec y) noexcept { return _mm256_cmpeq_epi64(x, y); }
        NVARRAY_SORT16_TARGET static inline Vec bit_and(Vec x, Vec y) noexcept { return _mm256_and_si256(x, y); }
        NVARRAY_SORT16_TARGET static inline Vec bit_or(Vec x, Vec y) noexcept { return _mm256_or_si256(x, y); }
        NVARRAY_SORT16_TARGET static inline Vec clear(Vec x, Vec y) noexcept { return _mm256_andnot_si256(y, x); }
        NVARRAY_SORT16_TARGET static inline Vec select(Vec mask, Vec x, Vec y) noexcept { return _mm256_blendv_epi8(y, x, mask); }
        NVARRAY_SORT16_TARGET static inline bool any(Vec x) noexcept { return !_mm256_testz_si256(x, x); }
        NVARRAY_SORT16_TARGET static inline Vec rank(Vec x) noexcept {
            return _mm256_xor_si256(x, _mm256_srli_epi64(greater(_mm256_setzero_si256(), x), 1));
        }
        NVARRAY_SORT16_TARGET static inline Vec shift4(Vec x) noexcept { return _mm256_slli_epi64(x, 4); }
        template<int step, bool floating>
        NVARRAY_SORT16_TARGET static inline Vec load(const char *data, bool) noexcept {
            if constexpr (step == 1) return _mm256_loadu_si256(reinterpret_cast<const __m256i *>(data));
            int64_t values[4];
            for (int i = 0; i < 4; ++i) memcpy(values + i, data + i * 16, 8);
            return _mm256_set_epi64x(values[3], values[2], values[1], values[0]);
        }
    #endif
        template<int width, int distance, int at>
        NVARRAY_SORT16_TARGET static inline void pass(Vec *keys) noexcept {
            if constexpr (at < 16) {
                constexpr int other = at ^ distance;
                if constexpr (other > at) {
                    const auto x = keys[at], y = keys[other];
                    const auto gt = greater(x, y);
                    const auto low = select(gt, y, x), high = select(gt, x, y);
                    keys[at] = (at & width) ? high : low;
                    keys[other] = (at & width) ? low : high;
                }
                pass<width, distance, at + 1>(keys);
            }
        }
        template<int width, int distance>
        NVARRAY_SORT16_TARGET static inline void stage(Vec *keys) noexcept {
            pass<width, distance, 0>(keys);
            if constexpr (distance > 1) stage<width, distance / 2>(keys);
        }
        template<int width>
        NVARRAY_SORT16_TARGET static inline void network(Vec *keys) noexcept {
            stage<width, width / 2>(keys);
            if constexpr (width < 16) network<width * 2>(keys);
        }
        template<bool floating, bool indices, int column_step>
        NVARRAY_SORT16_TARGET NVARRAY_SORT16_NOINLINE static bool columns_loop(const char *source, char *target,
                Py_ssize_t columns, Py_ssize_t row_step) noexcept {
            const auto low_bits = splat(15);
            for (Py_ssize_t column = 0; column < columns; column += lanes) {
                Vec keys[16];
                auto invalid = splat(0), too_wide = splat(0);
                for (int row = 0; row < 16; ++row) {
                    const char *data = source + (row * row_step + column * column_step) * 8;
                    auto bits = load<column_step, floating>(data, column + lanes == columns);
                    if constexpr (floating) {
                        const auto magnitude = bit_and(bits, splat(INT64_MAX));
                        invalid = bit_or(invalid, bit_or(
                            greater(splat(INT64_C(0x0010000000000000)), magnitude),
                            greater(magnitude, splat(INT64_C(0x7ff0000000000000)))));
                        bits = rank(bits);
                    }
                    if constexpr (indices && !floating) {
                        too_wide = bit_or(too_wide, bit_or(
                            greater(bits, splat((INT64_C(1) << 59) - 1)),
                            greater(splat(-(INT64_C(1) << 59)), bits)));
                        keys[row] = bits;
                    } else {
                        keys[row] = indices ? bit_or(clear(bits, low_bits), splat(row)) : bits;
                    }
                }
                if (any(invalid)) return false;
                bool exact_keys = false;
                if constexpr (indices && !floating) {
                    exact_keys = !any(too_wide);
                    for (int row = 0; row < 16; ++row) {
                        const auto key = exact_keys ? shift4(keys[row]) : clear(keys[row], low_bits);
                        keys[row] = bit_or(key, splat(row));
                    }
                }
                network<2>(keys);
                if constexpr (indices) {
                    if (!exact_keys) {
                        auto collision = splat(0);
                        for (int row = 1; row < 16; ++row)
                            collision = bit_or(collision, equal(clear(keys[row - 1], low_bits), clear(keys[row], low_bits)));
                        if (any(collision)) return false;
                    }
                }
                for (int row = 0; row < 16; ++row) {
                    auto value = keys[row];
                    if constexpr (indices) value = bit_and(value, low_bits);
                    else if constexpr (floating) value = rank(value);
                    memcpy(target + (row * columns + column) * 8, &value, sizeof(value));
                }
            }
            return true;
        }
    }
    #undef NVARRAY_SORT16_TARGET
    #undef NVARRAY_SORT16_NOINLINE
    #endif
    static bool nvarray_sort16_columns(const void *source, void *target,
            Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
            int kind, bool indices) noexcept {
    #if NVARRAY_SORT16_ARM || NVARRAY_SORT16_X64
    #if NVARRAY_SORT16_X64
        if (!nvarray_avx2_supported()) return false;
    #endif
        if (columns < 8 || columns % nvarray_sort16::lanes || (column_step != 1 && column_step != 2)) return false;
        const auto *src = static_cast<const char *>(source);
        auto *dst = static_cast<char *>(target);
        if (kind == 0) {
            if (indices) return column_step == 1
                ? nvarray_sort16::columns_loop<true, true, 1>(src, dst, columns, row_step)
                : nvarray_sort16::columns_loop<true, true, 2>(src, dst, columns, row_step);
            return column_step == 1
                ? nvarray_sort16::columns_loop<true, false, 1>(src, dst, columns, row_step)
                : nvarray_sort16::columns_loop<true, false, 2>(src, dst, columns, row_step);
        }
        if (kind == 1) {
            if (indices) return column_step == 1
                ? nvarray_sort16::columns_loop<false, true, 1>(src, dst, columns, row_step)
                : nvarray_sort16::columns_loop<false, true, 2>(src, dst, columns, row_step);
            return column_step == 1
                ? nvarray_sort16::columns_loop<false, false, 1>(src, dst, columns, row_step)
                : nvarray_sort16::columns_loop<false, false, 2>(src, dst, columns, row_step);
        }
    #endif
        return false;
    }

    static inline int nvarray_sort_bit_length(uint64_t bits) noexcept {
    #if defined(__GNUC__) || defined(__clang__)
        return 64 - __builtin_clzll(bits);
    #else
        int length = 0;
        while (bits) { ++length; bits >>= 1; }
        return length;
    #endif
    }
    static void nvarray_sort_insertion(uint64_t *values, Py_ssize_t count) noexcept {
        for (Py_ssize_t i = 1; i < count; ++i) {
            const auto value = values[i];
            Py_ssize_t j = i;
            while (j && values[j - 1] > value) {
                values[j] = values[j - 1];
                --j;
            }
            values[j] = value;
        }
    }
    // Partition on the highest differing bits, then sort only within each bucket.
    // A uniform high prefix is skipped, including for tightly grouped float ranks.
    template<int radix_bits>
    static void nvarray_sort_msd(uint64_t *values, uint64_t *scratch,
                                 Py_ssize_t count) noexcept {
        if (count <= 16) {
            nvarray_sort_insertion(values, count);
            return;
        }
        auto low = values[0], high = low;
        for (Py_ssize_t i = 1; i < count; ++i) {
            low = (std::min)(low, values[i]);
            high = (std::max)(high, values[i]);
        }
        if (low == high) return;
        constexpr unsigned bins = 1u << radix_bits;
        const int shift = (std::max)(0, nvarray_sort_bit_length(low ^ high) - radix_bits);
        int offsets[bins] = {}, ends[bins];
        for (Py_ssize_t i = 0; i < count; ++i) ++offsets[(values[i] >> shift) & (bins - 1)];
        int prefix = 0;
        for (unsigned bucket = 0; bucket < bins; ++bucket) {
            const int occurrences = offsets[bucket];
            offsets[bucket] = prefix;
            prefix += occurrences;
            ends[bucket] = prefix;
        }
        for (Py_ssize_t i = 0; i < count; ++i)
            scratch[offsets[(values[i] >> shift) & (bins - 1)]++] = values[i];
        memcpy(values, scratch, count * sizeof(uint64_t));
        if (shift) {
            int start = 0;
            for (int end : ends) {
                if (end - start > 1)
                    nvarray_sort_msd<radix_bits>(values + start, scratch + start, end - start);
                start = end;
            }
        }
    }
    static double nvarray_sort_rank_value(uint64_t rank) noexcept {
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        rank ^= (rank & sign) ? sign : ~UINT64_C(0);
        double value;
        memcpy(&value, &rank, 8);
        return value;
    }
    static bool nvarray_sort_float_buckets(uint64_t *values, uint64_t *scratch,
            const char *source, Py_ssize_t count, Py_ssize_t step,
            uint64_t low_rank, uint64_t high_rank, bool descending) noexcept {
        constexpr int bins = 128;
        const double low = nvarray_sort_rank_value(low_rank);
        const double high = nvarray_sort_rank_value(high_rank);
        if (!std::isfinite(low) || !std::isfinite(high) || low == high) return false;
        // Bucket positions are estimates only. Save the environment so their
        // arithmetic cannot change the flags of an exact value sort.
        fenv_t environment;
        if (feholdexcept(&environment)) return false;
        const double span = high - low;
        const double scale = bins / span;
        bool usable = std::isfinite(span) && std::isfinite(scale) && scale > 0;
        unsigned char groups[256];
        int offsets[bins] = {}, ends[bins];
        if (usable) {
            for (Py_ssize_t i = 0; i < count; ++i) {
                double value;
                memcpy(&value, source + i * step * 8, 8);
                const double position = (value - low) * scale;
                if (!(position >= 0)) { usable = false; break; }
                int bucket = position >= bins ? bins - 1 : static_cast<int>(position);
                if (descending) bucket = bins - 1 - bucket;
                groups[i] = static_cast<unsigned char>(bucket);
                ++offsets[bucket];
            }
        }
        if (fesetenv(&environment) || !usable) return false;
        int prefix = 0;
        for (int bucket = 0; bucket < bins; ++bucket) {
            const int occurrences = offsets[bucket];
            offsets[bucket] = prefix;
            prefix += occurrences;
            ends[bucket] = prefix;
        }
        for (Py_ssize_t i = 0; i < count; ++i) scratch[offsets[groups[i]]++] = values[i];
        int start = 0;
        bool ordered = true;
        for (int end : ends) {
            if (end > start) {
                nvarray_sort_msd<6>(scratch + start, values + start, end - start);
                if (start && scratch[start - 1] > scratch[start]) ordered = false;
            }
            start = end;
        }
        memcpy(values, scratch, count * sizeof(uint64_t));
        return ordered;
    }
    template<bool floating, bool indices>
    static bool nvarray_sort_msd_column(const char *source, char *target,
            Py_ssize_t count, Py_ssize_t source_step, Py_ssize_t target_step,
            bool descending) noexcept {
        uint64_t values[256], scratch[256];
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        uint64_t low_rank = UINT64_MAX, high_rank = 0;
        for (Py_ssize_t i = 0; i < count; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i * source_step * 8, 8);
            if (floating) {
                const auto magnitude = bits & ~sign;
                if (magnitude < UINT64_C(0x0010000000000000) ||
                    magnitude > UINT64_C(0x7ff0000000000000)) return false;
                bits ^= (bits & sign) ? ~UINT64_C(0) : sign;
                low_rank = (std::min)(low_rank, bits);
                high_rank = (std::max)(high_rank, bits);
            } else bits ^= sign;
            if (descending) bits = ~bits;
            values[i] = indices ? (bits & ~UINT64_C(255)) | static_cast<uint64_t>(i) : bits;
        }
        if (!floating || !nvarray_sort_float_buckets(values, scratch, source, count,
                source_step, low_rank, high_rank, descending))
            nvarray_sort_msd<floating ? 6 : 8>(values, scratch, count);
        if (indices) {
            // If two distinct ranks differ only in their low byte, sort them
            // with the existing full-key stable algorithm instead.
            for (Py_ssize_t i = 1; i < count; ++i)
                if ((values[i] ^ values[i - 1]) < 256) return false;
        }
        for (Py_ssize_t i = 0; i < count; ++i) {
            auto bits = values[i];
            if (indices) bits &= 255;
            else {
                if (descending) bits = ~bits;
                if (floating) bits ^= (bits & sign) ? sign : ~UINT64_C(0);
                else bits ^= sign;
            }
            memcpy(target + i * target_step * 8, &bits, 8);
        }
        return true;
    }

    // Share the existing typed sorting kernels for independent matrix columns.
    static bool nvarray_sort_columns(const char *source, char *target,
            Py_ssize_t count, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
            Py_ssize_t first, Py_ssize_t last, int kind, bool indices, bool descending,
            bool float_radix) noexcept {
        if (count > 256 || count < 16 || kind == 2) return false;
        int64_t positions[256];
        nvarray_sort_scratch scratch;
        try {
            for (Py_ssize_t column = first; column < last; ++column) {
                const char *src = source + column * column_step * 8;
                auto *dst = reinterpret_cast<int64_t *>(target + column * 8);
                if (kind == 1 && !indices) {
                    if (count >= 128) {
                        if (nvarray_bucket_sort_integer<false>(reinterpret_cast<const int64_t *>(src),
                                row_step, count, dst, columns, descending)) continue;
                        if (nvarray_sort_msd_column<false, false>(src, target + column * 8,
                                count, row_step, columns, descending)) continue;
                    }
                    nvarray_sort_integer_values(reinterpret_cast<const int64_t *>(src), row_step,
                                               count, dst, columns, positions, descending, scratch);
                    continue;
                }
                if (!(kind == 1 && nvarray_bucket_sort_integer<true>(
                        reinterpret_cast<const int64_t *>(src), row_step, count,
                        positions, 1, descending))) {
                    if (count >= 128) {
                        if (kind == 1 && nvarray_sort_msd_column<false, true>(src,
                                target + column * 8, count, row_step, columns, descending)) continue;
                        if (kind == 0 && float_radix) {
                            const bool sorted = indices
                                ? nvarray_sort_msd_column<true, true>(src, target + column * 8,
                                    count, row_step, columns, descending)
                                : nvarray_sort_msd_column<true, false>(src, target + column * 8,
                                    count, row_step, columns, descending);
                            if (sorted) continue;
                        }
                    }
                    nvarray_sort_indices(src, row_step, count, kind, positions, descending,
                                         scratch, float_radix);
                }
                for (Py_ssize_t i = 0; i < count; ++i) {
                    if (indices) dst[i * columns] = positions[i];
                    else memcpy(target + (i * columns + column) * 8,
                                src + positions[i] * row_step * 8, 8);
                }
            }
        } catch (...) {
            // The caller can retry with the ordinary allocation/error path.
            return false;
        }
        return true;
    }

    template <int kind>
    static void nvarray_stable_sort_rows(const void *source, Py_ssize_t row_stride,
                                         Py_ssize_t col_stride, Py_ssize_t rows,
                                         Py_ssize_t cols, int64_t *out) {
        for (Py_ssize_t i = 0; i < rows; ++i) out[i] = i;
        auto less = [=](int64_t i, int64_t j) {
            const Py_ssize_t first = static_cast<Py_ssize_t>(i) * row_stride;
            const Py_ssize_t second = static_cast<Py_ssize_t>(j) * row_stride;
            for (Py_ssize_t k = 0; k < cols; ++k) {
                const Py_ssize_t column = k * col_stride;
                if (nvarray_sort_less<kind>(source, 1, first + column, second + column)) return true;
                if (nvarray_sort_less<kind>(source, 1, second + column, first + column)) return false;
            }
            return false;
        };
        std::stable_sort(out, out + rows, less);
    }
    static void nvarray_sort_rows(const void *source, Py_ssize_t row_stride,
                                  Py_ssize_t col_stride, Py_ssize_t rows,
                                  Py_ssize_t cols, int kind, int64_t *out) {
        if (kind == 0) nvarray_stable_sort_rows<0>(source, row_stride, col_stride, rows, cols, out);
        else if (kind == 1) nvarray_stable_sort_rows<1>(source, row_stride, col_stride, rows, cols, out);
        else nvarray_stable_sort_rows<2>(source, row_stride, col_stride, rows, cols, out);
    }
    """
    int nvarray_sort_direction(
        const void *source, Py_ssize_t stride, Py_ssize_t count, int kind
    ) noexcept
    void nvarray_small_sort_indices(
        const void *source,
        Py_ssize_t stride,
        Py_ssize_t count,
        int kind,
        int64_t *out,
        bint descending,
    ) noexcept
    void nvarray_sort_float_triplets(
        const double *source,
        void *target,
        Py_ssize_t rows,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        bint descending,
        bint indices,
    ) noexcept
    cppclass nvarray_sort_scratch:
        nvarray_sort_scratch() noexcept
    void nvarray_sort_indices(
        const void *source,
        Py_ssize_t stride,
        Py_ssize_t count,
        int kind,
        int64_t *out,
        bint descending,
        nvarray_sort_scratch &scratch,
        bint float_radix,
    ) except +
    void nvarray_sort_integer_values(
        const int64_t *source,
        Py_ssize_t stride,
        Py_ssize_t count,
        int64_t *out,
        Py_ssize_t output_stride,
        int64_t *work,
        bint descending,
        nvarray_sort_scratch &scratch,
    ) noexcept
    void nvarray_sort_boolean_values(
        const unsigned char *source,
        Py_ssize_t stride,
        Py_ssize_t count,
        unsigned char *out,
        Py_ssize_t output_stride,
        bint descending,
    ) noexcept
    bint nvarray_sort16_columns(
        const void *source,
        void *target,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int kind,
        bint indices,
    ) noexcept
    bint nvarray_sort_columns(
        const char *source,
        char *target,
        Py_ssize_t count,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        Py_ssize_t first,
        Py_ssize_t last,
        int kind,
        bint indices,
        bint descending,
        bint float_radix,
    ) noexcept
    void nvarray_sort_rows(
        const void *source,
        Py_ssize_t row_stride,
        Py_ssize_t col_stride,
        Py_ssize_t rows,
        Py_ssize_t cols,
        int kind,
        int64_t *out,
    ) except +


cdef extern from "math.h":
    bint isless(double, double) noexcept
    bint isgreater(double, double) noexcept


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON
    #include <arm_neon.h>
    #endif
    static int nvarray_int_minmax(const int64_t *data, Py_ssize_t n,
                                  int64_t *minimum, int64_t *maximum) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        int64x2_t lo[4], hi[4];
        Py_ssize_t i = 0;
        for (int j = 0; j < 4; ++j) lo[j] = hi[j] = vdupq_n_s64(data[0]);
        for (; i + 8 <= n; i += 8) {
            for (int j = 0; j < 4; ++j) {
                int64x2_t value = vld1q_s64(data + i + 2 * j);
                lo[j] = vbslq_s64(vcgtq_s64(lo[j], value), value, lo[j]);
                hi[j] = vbslq_s64(vcgtq_s64(value, hi[j]), value, hi[j]);
            }
        }
        int64_t low = data[0], high = data[0];
        for (int j = 0; j < 4; ++j) {
            int64_t a[2], b[2];
            vst1q_s64(a, lo[j]);
            vst1q_s64(b, hi[j]);
            for (int k = 0; k < 2; ++k) {
                if (a[k] < low) low = a[k];
                if (b[k] > high) high = b[k];
            }
        }
        for (; i < n; ++i) {
            if (data[i] < low) low = data[i];
            if (data[i] > high) high = data[i];
        }
        *minimum = low;
        *maximum = high;
        return 1;
    #else
        return 0;
    #endif
    }
    static Py_ssize_t nvarray_truncate_to_int_neon(const double *source, int64_t *target,
                                                    Py_ssize_t size) noexcept {
    #if NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__))
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
        if (control & UINT64_C(0x9f00)) return 0;
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const auto values = vld1q_f64(source + i + j);
                vst1q_s64(target + i + j, vcvtq_s64_f64(values));
            }
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_square_neon(const double *source, double *target,
                                           Py_ssize_t n) {
    #if NVARRAY_ARM_NEON
        Py_ssize_t i = 0;
        for (; i + 8 <= n; i += 8) {
            float64x2_t values[4];
            for (int j = 0; j < 4; ++j) {
                const auto value = vld1q_f64(source + i + 2*j);
                values[j] = vmulq_f64(value, value);
            }
            for (int j = 0; j < 4; ++j)
                vst1q_f64(target + i + 2*j, values[j]);
        }
        return i;
    #else
        return 0;
    #endif
    }
    #if NVARRAY_MSVC_ARM64
    #include <intrin.h>
    #include <arm64intr.h>
    #endif
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__)))
    #include <fenv.h>
    #endif
    template<bool Square>
    static int nvarray_product_float_status(const double *__restrict source,
                                            double *__restrict target,
                                            Py_ssize_t n, double factor) noexcept {
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__)))
    #if NVARRAY_MSVC_ARM64
        if (Square) return -1;
    #endif
        constexpr uint64_t invalid = UINT64_C(1);
        constexpr uint64_t divide_by_zero = UINT64_C(2);
        constexpr uint64_t overflow = UINT64_C(4);
        constexpr uint64_t mask = Square ? invalid | divide_by_zero | overflow : overflow;
        constexpr uint64_t trap_enables = UINT64_C(0x9f00);
        uint64_t control, before, after;
    #if NVARRAY_MSVC_ARM64
        control = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
        if (control & trap_enables) return -1;
        before = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
        if (before & mask) _WriteStatusReg(ARM64_FPSR, before & ~mask);
    #else
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
        if (control & trap_enables) return -1;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & mask)
            __asm__ volatile ("msr fpsr, %0" :: "r"(before & ~mask) : "memory");
    #endif
        // The destination is new or disjoint from the source.
        Py_ssize_t i = Square && n >= 64 ? nvarray_square_neon(source, target, n) : 0;
    #if NVARRAY_MSVC_ARM64
        const auto scale = vdupq_n_f64(factor);
        for (; i + 2 <= n; i += 2)
            vst1q_f64(target + i, vmulq_f64(vld1q_f64(source + i), scale));
    #endif
        for (; i < n; ++i) target[i] = source[i] * (Square ? source[i] : factor);
    #if NVARRAY_MSVC_ARM64
        after = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
    #endif
        if ((before | after) & mask) {
            // Restore warning flags and keep other sticky flags raised by the loop.
            const uint64_t restored = (after & ~mask) | (before & mask);
    #if NVARRAY_MSVC_ARM64
            _WriteStatusReg(ARM64_FPSR, restored);
    #else
            __asm__ volatile ("msr fpsr, %0" :: "r"(restored) : "memory");
    #endif
        }
        return ((after & mask & invalid) ? FE_INVALID : 0) |
               ((after & mask & divide_by_zero) ? FE_DIVBYZERO : 0) |
               ((after & mask & overflow) ? FE_OVERFLOW : 0);
    #else
        return -1;
    #endif
    }
    static int nvarray_square_float_status(const double *source, double *target,
                                            Py_ssize_t n) noexcept {
        return nvarray_product_float_status<true>(source, target, n, 0.0);
    }
    static int nvarray_scale_float_status(const double *source, double *target,
                                           Py_ssize_t n, double factor) noexcept {
        return nvarray_product_float_status<false>(source, target, n, factor);
    }
    """
    int nvarray_int_minmax(
        const int64_t *data, Py_ssize_t n, int64_t *minimum, int64_t *maximum
    ) noexcept
    Py_ssize_t nvarray_truncate_to_int_neon(
        const double *source, int64_t *target, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_square_neon(
        const double *source, double *target, Py_ssize_t n
    ) noexcept
    int nvarray_square_float_status(
        const double *source, double *target, Py_ssize_t n
    ) noexcept
    int nvarray_scale_float_status(
        const double *source, double *target, Py_ssize_t n, double factor
    ) noexcept


cdef extern from "Python.h":
    PyObject *_PyFloat_FromDouble "PyFloat_FromDouble"(double value) except NULL
    PyObject *_PyLong_FromLongLong "PyLong_FromLongLong"(long long value) except NULL
    PyObject *_PyBool_FromLong "PyBool_FromLong"(long value) except NULL
    PyObject *_PyIter_Next "PyIter_Next"(object iterator) except? NULL
    void _PyList_SET_ITEM "PyList_SET_ITEM"(
        PyObject *list, Py_ssize_t index, PyObject *item
    )
    void _PyTuple_SET_ITEM "PyTuple_SET_ITEM"(
        PyObject *tuple, Py_ssize_t index, PyObject *item
    )


cdef extern from *:
    """
    template<int kind, bool tuples, int length_hint = 0>
    static inline PyObject *nvarray_sequence_to_python_impl(
        const void *data, Py_ssize_t offset, Py_ssize_t runtime_length, Py_ssize_t step
    ) {
        const Py_ssize_t length = length_hint ? length_hint : runtime_length;
        PyObject *result = tuples ? PyTuple_New(length) : PyList_New(length);
        if (!result) return nullptr;
        for (Py_ssize_t i = 0; i < length; ++i) {
            const Py_ssize_t index = offset + i * step;
            PyObject *item;
            if (kind == 0) item = PyFloat_FromDouble(static_cast<const double *>(data)[index]);
            else if (kind == 1) item = PyLong_FromLongLong(static_cast<const int64_t *>(data)[index]);
            else item = PyBool_FromLong(static_cast<const unsigned char *>(data)[index] != 0);
            if (!item) {
                Py_DECREF(result);
                return nullptr;
            }
            if (tuples) PyTuple_SET_ITEM(result, i, item);
            else PyList_SET_ITEM(result, i, item);
        }
        return result;
    }

    template<int kind, bool tuples, int columns_hint = 0>
    static PyObject *nvarray_rows_to_python_impl(const void *data, Py_ssize_t offset,
                                                  Py_ssize_t rows, Py_ssize_t runtime_columns,
                                                  Py_ssize_t row_step, Py_ssize_t column_step) {
        PyObject *outer = PyList_New(rows);
        if (!outer) return nullptr;
        const Py_ssize_t stride = runtime_columns ? row_step : 0;
        for (Py_ssize_t i = 0; i < rows; ++i) {
            PyObject *row = nvarray_sequence_to_python_impl<kind, tuples, columns_hint>(
                data, offset + i * stride, runtime_columns, column_step);
            if (!row) {
                Py_DECREF(outer);
                return nullptr;
            }
            PyList_SET_ITEM(outer, i, row);
        }
        return outer;
    }

    static PyObject *nvarray_sequence_to_python(
        const void *data, Py_ssize_t offset, Py_ssize_t length, Py_ssize_t step, int kind, int tuples
    ) {
        if (kind == 0)
            return tuples ? nvarray_sequence_to_python_impl<0, true>(data, offset, length, step)
                          : nvarray_sequence_to_python_impl<0, false>(data, offset, length, step);
        if (kind == 1)
            return tuples ? nvarray_sequence_to_python_impl<1, true>(data, offset, length, step)
                          : nvarray_sequence_to_python_impl<1, false>(data, offset, length, step);
        return tuples ? nvarray_sequence_to_python_impl<2, true>(data, offset, length, step)
                      : nvarray_sequence_to_python_impl<2, false>(data, offset, length, step);
    }

    static PyObject *nvarray_rows_to_python(const void *data, Py_ssize_t offset,
                                             Py_ssize_t rows, Py_ssize_t columns,
                                             Py_ssize_t row_step, Py_ssize_t column_step,
                                             int kind, int tuples) {
        if (kind == 0) {
            if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<0, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<0, true>(data, offset, rows, columns, row_step, column_step);
            return columns == 3 ? nvarray_rows_to_python_impl<0, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<0, false>(data, offset, rows, columns, row_step, column_step);
        }
        if (kind == 1) {
            if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<1, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<1, true>(data, offset, rows, columns, row_step, column_step);
            return columns == 3 ? nvarray_rows_to_python_impl<1, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<1, false>(data, offset, rows, columns, row_step, column_step);
        }
        if (tuples) return columns == 3 ? nvarray_rows_to_python_impl<2, true, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<2, true>(data, offset, rows, columns, row_step, column_step);
        return columns == 3 ? nvarray_rows_to_python_impl<2, false, 3>(data, offset, rows, columns, row_step, column_step) : nvarray_rows_to_python_impl<2, false>(data, offset, rows, columns, row_step, column_step);
    }

    """
    object nvarray_sequence_to_python(
        const void *data,
        Py_ssize_t offset,
        Py_ssize_t length,
        Py_ssize_t step,
        int kind,
        int tuples,
    )
    object nvarray_rows_to_python(
        const void *data,
        Py_ssize_t offset,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int kind,
        int tuples,
    )


cdef extern from *:
    int NVARRAY_COMMON_KERNELS
    void nvarray_set_vector_math_default(bint enabled) noexcept
    bint nvarray_get_vector_math_default() noexcept
    bint nvarray_vector_math_enabled() noexcept
    cppclass nvarray_vector_math_scope:
        void use(bint enabled) noexcept


_common_kernels = bool(NVARRAY_COMMON_KERNELS)
nvarray_set_vector_math_default(_getenv("NVARRAY_VECTOR_MATH") == "1")
cdef object _vector_math_override = _ContextVar("nvarray_vector_math")


cdef inline bint _current_vector_math() except -1:
    cdef PyObject *override = NULL
    PyContextVar_Get(_vector_math_override, NULL, &override)
    if override == NULL:
        return nvarray_get_vector_math_default()
    cdef bint enabled = <object>override is True
    Py_XDECREF(override)
    return enabled


cdef inline void _snapshot_vector_math(nvarray_vector_math_scope &scope) except *:
    scope.use(not NVARRAY_COMMON_KERNELS and _current_vector_math())


def set_vector_math(enabled):
    """Set the process-wide vector math default.

    Pass a bool. The change takes effect for subsequent operations.
    A context set by `vector_math` overrides the default within that context.
    """
    if type(enabled) is not bool:
        raise TypeError("enabled must be a bool")
    nvarray_set_vector_math_default(enabled is True)


def get_vector_math():
    """Return the vector math setting for this context.

    The setting is used when the build and operation have an eligible kernel.
    """
    return _current_vector_math()


@_contextmanager
def _vector_math_context(enabled):
    token = _vector_math_override.set(enabled)
    try:
        yield
    finally:
        _vector_math_override.reset(token)


def vector_math(enabled):
    """Temporarily set vector math for this context.

    Pass a bool. Use the result as a context manager to override the
    process-wide default until the block exits.
    """
    if type(enabled) is not bool:
        raise TypeError("enabled must be a bool")
    return _vector_math_context(enabled)


cdef extern from *:
    """
    #include <float.h>
    #include <limits>
    #include <math.h>
    #if defined(__APPLE__) && defined(__MACH__)
    #include <TargetConditionals.h>
    #endif
    #if defined(__APPLE__) && defined(__MACH__) && TARGET_OS_OSX && \
        NVARRAY_ARM_NEON && \
        defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024 && __SIZEOF_DOUBLE__ == 8
    #define NVARRAY_DARWIN_ARM64 1
    #else
    #define NVARRAY_DARWIN_ARM64 0
    #endif
    #if defined(__STDC_IEC_559__) && defined(__FLOAT_WORD_ORDER__) && \
        defined(__BYTE_ORDER__) && __FLOAT_WORD_ORDER__ == __BYTE_ORDER__ && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
    #define NVARRAY_IEEE_BINARY64 1
    #elif defined(__clang__) && (defined(__linux__) || defined(__FreeBSD__) || \
        (defined(__APPLE__) && defined(__MACH__) && TARGET_OS_OSX && defined(__aarch64__))) && \
        (defined(__aarch64__) || defined(__x86_64__)) && defined(__BYTE_ORDER__) && \
        __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__ && __SIZEOF_DOUBLE__ == 8 && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
    // Clang can omit __FLOAT_WORD_ORDER__ on these little-endian targets.
    static_assert(std::numeric_limits<double>::is_iec559, "expected IEEE binary64");
    #define NVARRAY_IEEE_BINARY64 1
    #elif defined(_MSC_VER) && (defined(_M_X64) || defined(_M_ARM64)) && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
    /* MSVC does not define __STDC_IEC_559__ or the byte-order macros, but
       x64 and ARM64 Windows use little-endian IEEE binary64 throughout. */
    #define NVARRAY_IEEE_BINARY64 1
    #else
    #define NVARRAY_IEEE_BINARY64 0
    #endif
    #define NVARRAY_MSVC_SCALAR_LIBM (NVARRAY_MSVC_X64 || NVARRAY_MSVC_ARM64)
    #if !NVARRAY_COMMON_KERNELS && (defined(_M_X64) || defined(__x86_64__)) && NVARRAY_IEEE_BINARY64
    /* SSE2 is part of the x86-64 baseline on every toolchain. */
    #define NVARRAY_X64_SSE2 1
    #include <emmintrin.h>
    #include <fenv.h>
    #else
    #define NVARRAY_X64_SSE2 0
    #endif
    #if NVARRAY_X64_SSE2
    static inline __m128d nvarray_load_pair_sse2(const double *p, Py_ssize_t step) {
        if (step == 1) return _mm_loadu_pd(p);
        if (step == 0) return _mm_set1_pd(*p);
        return _mm_set_pd(p[step], p[0]);
    }
    #endif

    template<int Step, int Size>
    static inline uint64_t nvarray_or_binary64_block(const double *values) noexcept {
        static_assert(Size % 4 == 0, "block size must be a multiple of four");
        uint64_t combined[4] = {};
        for (int i = 0; i < Size; i += 4) {
            for (int lane = 0; lane < 4; ++lane) {
                uint64_t bits;
                memcpy(&bits, values + (i + lane) * Step, sizeof(bits));
                combined[lane] |= bits;
            }
        }
        return combined[0] | combined[1] | combined[2] | combined[3];
    }

    /* Writes 0/1 bytes for float predicates (0 isnan, 1 isinf, 2 isfinite,
       3 signbit, 4 isneginf, 5 isposinf) using quiet compares only. */
    #if NVARRAY_MSVC_ARM64
    #include <arm_neon.h>
    #endif
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<bool Reversed = false, bool Invert = false>
    static inline void nvarray_store_bool_masks(unsigned char *target, const uint64x2_t *masks) {
        const uint32x4_t low = vuzp1q_u32(
            vreinterpretq_u32_u64(masks[0]), vreinterpretq_u32_u64(masks[1]));
        const uint32x4_t high = vuzp1q_u32(
            vreinterpretq_u32_u64(masks[2]), vreinterpretq_u32_u64(masks[3]));
        const uint16x8_t halves = vuzp1q_u16(vreinterpretq_u16_u32(low), vreinterpretq_u16_u32(high));
        const uint8x8_t packed = vmovn_u16(halves);
        const uint8x8_t one = vdup_n_u8(1);
        const uint8x8_t bytes = Invert ? vbic_u8(one, packed) : vand_u8(packed, one);
        vst1_u8(target, Reversed ? vrev64_u8(bytes) : bytes);
    }
    template<bool Reversed = false, bool Invert = false>
    static inline void nvarray_store_bool_masks16(unsigned char *target, const uint64x2_t *masks) {
        uint32x4_t words[4];
        for (int j = 0; j < 4; ++j)
            words[j] = vuzp1q_u32(vreinterpretq_u32_u64(masks[2*j]),
                                 vreinterpretq_u32_u64(masks[2*j+1]));
        const auto lo = vuzp1q_u16(vreinterpretq_u16_u32(words[0]), vreinterpretq_u16_u32(words[1]));
        const auto hi = vuzp1q_u16(vreinterpretq_u16_u32(words[2]), vreinterpretq_u16_u32(words[3]));
        const auto packed = vuzp1q_u8(vreinterpretq_u8_u16(lo), vreinterpretq_u8_u16(hi));
        const auto one = vdupq_n_u8(1);
        auto bytes = Invert ? vbicq_u8(one, packed) : vandq_u8(packed, one);
        if (Reversed) {
            bytes = vrev64q_u8(bytes);
            bytes = vextq_u8(bytes, bytes, 8);
        }
        vst1q_u8(target, bytes);
    }
    #endif

    template<bool reversed>
    static Py_ssize_t nvarray_predicate_finite_prefix(const double *source, Py_ssize_t size) noexcept {
        constexpr int block = 128;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        if (size < block ||
            (nvarray_or_binary64_block<1, 4>(reversed ? source - 3 : source) & exponent) == exponent)
            return 0;
        Py_ssize_t i = 0;
        for (; i <= size - block; i += block) {
            const double *values = reversed ? source - i - block + 1 : source + i;
            if ((nvarray_or_binary64_block<1, block>(values) & exponent) == exponent) break;
        }
        return i;
    }

    static Py_ssize_t nvarray_reversed_finite_predicate(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept {
        if (op == 3) return 0;
        const Py_ssize_t prefix = nvarray_predicate_finite_prefix<true>(source, size);
        if (prefix) memset(target, op == 2, prefix);
        return prefix;
    }

    static Py_ssize_t nvarray_packed_finite_prefix(const double *source, Py_ssize_t size) noexcept {
        return nvarray_predicate_finite_prefix<false>(source, size);
    }

    #if NVARRAY_DARWIN_ARM64 || (NVARRAY_IEEE_BINARY64 && \
        (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64))
    #if NVARRAY_MSVC_ARM64 || (defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
    static inline uint8x16x4_t nvarray_load_predicate_words(const double *source) {
        uint8x16x4_t bytes;
        for (int j = 0; j < 4; ++j)
            bytes.val[j] = vreinterpretq_u8_f64(vld1q_f64(source + 2*j));
        return bytes;
    }

    static inline uint8x8_t nvarray_load_sign_bytes(const double *source, uint8x8_t positions) {
        return vqtbl4_u8(nvarray_load_predicate_words(source), positions);
    }

    static inline uint8x16_t nvarray_finite_byte_masks(const double *source, uint8x16_t positions) {
        const auto bytes = vqtbl4q_u8(nvarray_load_predicate_words(source), positions);
        const auto high = vreinterpretq_u16_u8(bytes);
        // Shifting drops the sign, leaving infinity and NaN at or above the bound.
        return vreinterpretq_u8_u16(vcltq_u16(vshlq_n_u16(high, 1), vdupq_n_u16(0xffe0)));
    }
    static bool nvarray_predicate_finite_block(const double *source) noexcept {
        constexpr uint8_t offsets[] = {6, 7, 14, 15, 22, 23, 30, 31, 38, 39, 46, 47, 54, 55, 62, 63};
        const auto positions = vld1q_u8(offsets);
        uint8x16_t masks[4] = {vdupq_n_u8(255), vdupq_n_u8(255),
                              vdupq_n_u8(255), vdupq_n_u8(255)};
        for (int i = 0; i < 128; i += 32)
            for (int j = 0; j < 4; ++j)
                masks[j] = vandq_u8(masks[j], nvarray_finite_byte_masks(source + i + 8*j, positions));
        const auto all = vandq_u8(vandq_u8(masks[0], masks[1]), vandq_u8(masks[2], masks[3]));
        return vminvq_u8(all) == 255;
    }
    #endif

    #if NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__))
    template<int Op, bool Reversed>
    static Py_ssize_t nvarray_quiet_predicate_compare(
        const double *source, unsigned char *target, Py_ssize_t size
    ) noexcept {
        if (size < 256) return 0;
        uint64_t control, status;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
        // A floating comparison can signal on NaN or a denormal. Use the
        // bitwise kernel if an exception can trap, otherwise restore FPSR.
        if (control & UINT64_C(0x9f00)) return 0;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(status) :: "memory");
        const auto infinity = vdupq_n_f64(INFINITY);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            const double *values = Reversed ? source - i - 15 : source + i;
            uint64x2_t masks[8];
            for (int j = 0; j < 8; ++j) {
                const auto x = vld1q_f64(values + 2*j);
                if (Op == 0) {
                    // The equality mask is inverted when packed.
                    __asm__ volatile ("fcmeq %0.2d, %1.2d, %1.2d"
                                      : "=w"(masks[j]) : "w"(x) : "memory");
                } else {
                    // Only either infinity has absolute magnitude at least infinity.
                    __asm__ volatile ("facge %0.2d, %1.2d, %2.2d"
                                      : "=w"(masks[j]) : "w"(x), "w"(infinity) : "memory");
                }
            }
            nvarray_store_bool_masks16<Reversed, Op == 0>(target + i, masks);
        }
        __asm__ volatile ("msr fpsr, %0" :: "r"(status) : "memory");
        return i;
    }
    #endif

    template<int op, bool reversed = false>
    static Py_ssize_t nvarray_float_predicate_neon(const double *source, unsigned char *target,
                                                     Py_ssize_t size) noexcept {
        const auto block_source = [source](Py_ssize_t pos, Py_ssize_t width) {
            return reversed ? source - pos - width + 1 : source + pos;
        };
        const auto store_16 = [target](Py_ssize_t pos, uint8x16_t bytes) {
            if (reversed) {
                bytes = vrev64q_u8(bytes);
                bytes = vextq_u8(bytes, bytes, 8);
            }
            vst1q_u8(target + pos, bytes);
        };
        Py_ssize_t i = 0;
        if (op != 3) {
            #if NVARRAY_MSVC_ARM64 || (defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
            if (128 <= size && size < 4096) {
                constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
                if ((nvarray_or_binary64_block<1, 4>(block_source(0, 4)) & exponent) != exponent)
                    for (; i <= size - 128; i += 128)
                        if (!nvarray_predicate_finite_block(block_source(i, 128))) break;
            } else
            #endif
                i = nvarray_predicate_finite_prefix<reversed>(source, size);
            if (i) memset(target, op == 2, i);
        }
    #if NVARRAY_MSVC_ARM64 || (defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
        if (op <= 2 && size - i >= 4096) {
            // Broad exponent ranges can defeat the inexpensive OR prefix.
            // Inspect high words only, then fill complete finite blocks.
            // After consecutive exceptional blocks, keep the direct loop.
            int consecutive = 0;
            for (; i <= size - 128; i += 128) {
                if (nvarray_predicate_finite_block(block_source(i, 128))) {
                    memset(target + i, op == 2, 128);
                    consecutive = 0;
                } else {
                    nvarray_float_predicate_neon<op, reversed>(
                        reversed ? source - i : source + i, target + i, 128);
                    if (++consecutive == 2) {
                        i += 128;
                        break;
                    }
                }
            }
        }
        if (op == 3 && size >= 128) {
            // The sign of each binary64 value is in its final byte.
            constexpr uint8_t offsets[] = {7, 15, 23, 31, 39, 47, 55, 63};
            const auto positions = vld1_u8(offsets);
            for (; i <= size - 16; i += 16) {
                const double *values = block_source(i, 16);
                const auto bytes = vcombine_u8(nvarray_load_sign_bytes(values, positions),
                                                nvarray_load_sign_bytes(values + 8, positions));
                store_16(i, vshrq_n_u8(bytes, 7));
            }
        }
        if (op == 2 && size - i >= 128) {
            constexpr uint8_t offsets[] = {6, 7, 14, 15, 22, 23, 30, 31, 38, 39, 46, 47, 54, 55, 62, 63};
            const auto positions = vld1q_u8(offsets);
            const auto one = vdupq_n_u8(1);
            for (; i <= size - 16; i += 16) {
                const double *values = block_source(i, 16);
                const auto lo = nvarray_finite_byte_masks(values, positions);
                const auto hi = nvarray_finite_byte_masks(values + 8, positions);
                store_16(i, vandq_u8(vuzp1q_u8(lo, hi), one));
            }
        }
    #endif
        if (op == 2 || op == 3) {
            // Finiteness and sign depend only on the high word of each double.
            const uint32x4_t exponent = vdupq_n_u32(0x7ff00000);
            for (; i <= size - 8; i += 8) {
                const double *values = block_source(i, 8);
                const uint32x4_t a = vreinterpretq_u32_f64(vld1q_f64(values));
                const uint32x4_t b = vreinterpretq_u32_f64(vld1q_f64(values + 2));
                const uint32x4_t c = vreinterpretq_u32_f64(vld1q_f64(values + 4));
                const uint32x4_t d = vreinterpretq_u32_f64(vld1q_f64(values + 6));
                const uint32x4_t lo = vuzp2q_u32(a, b);
                const uint32x4_t hi = vuzp2q_u32(c, d);
                const uint32x4_t first = op == 2 ? vcltq_u32(vandq_u32(lo, exponent), exponent)
                                                 : vshrq_n_u32(lo, 31);
                const uint32x4_t second = op == 2 ? vcltq_u32(vandq_u32(hi, exponent), exponent)
                                                  : vshrq_n_u32(hi, 31);
            #if NVARRAY_MSVC_ARM64 || (defined(__BYTE_ORDER__) && \
                __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__)
                const uint16x8_t halves = vuzp1q_u16(
                    vreinterpretq_u16_u32(first), vreinterpretq_u16_u32(second));
            #else
                const uint16x8_t halves = vcombine_u16(vmovn_u32(first), vmovn_u32(second));
            #endif
                const uint8x8_t bytes = op == 2 ? vand_u8(vmovn_u16(halves), vdup_n_u8(1))
                                               : vmovn_u16(halves);
                vst1_u8(target + i, reversed ? vrev64_u8(bytes) : bytes);
            }
            return i;
        }
    #if NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__))
        if (op == 0 || op == 1)
            i += nvarray_quiet_predicate_compare<op, reversed>(
                reversed ? source - i : source + i, target + i, size - i);
    #endif
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t signed_infinity = vdupq_n_u64(
            op == 4 ? UINT64_C(0xfff0000000000000) : UINT64_C(0x7ff0000000000000));
        if ((op == 0 || op == 1) && size >= 128) {
            const uint8x16_t one = vdupq_n_u8(1);
            for (; i <= size - 16; i += 16) {
                const double *values = block_source(i, 16);
                uint64x2_t masks[8];
                for (int j = 0; j < 8; ++j) {
                    const auto bits = vreinterpretq_u64_f64(vld1q_f64(values + 2*j));
                    masks[j] = op == 0
                        ? vcgtq_u64(vshlq_n_u64(bits, 1), vdupq_n_u64(UINT64_C(0xffe0000000000000)))
                        : vceqq_u64(vandq_u64(bits, magnitude), infinity);
                }
                uint32x4_t words[4];
                for (int j = 0; j < 4; ++j) {
                    words[j] = vuzp1q_u32(vreinterpretq_u32_u64(masks[2*j]),
                                           vreinterpretq_u32_u64(masks[2*j + 1]));
                }
                const auto low = vuzp1q_u16(vreinterpretq_u16_u32(words[0]),
                                            vreinterpretq_u16_u32(words[1]));
                const auto high = vuzp1q_u16(vreinterpretq_u16_u32(words[2]),
                                             vreinterpretq_u16_u32(words[3]));
                const auto bytes = vuzp1q_u8(vreinterpretq_u8_u16(low),
                                             vreinterpretq_u8_u16(high));
                store_16(i, vandq_u8(bytes, one));
            }
        }
        for (; i <= size - 8; i += 8) {
            const double *values = block_source(i, 8);
            uint64x2_t result[4];
            for (int j = 0; j < 4; ++j) {
                const uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(values + j * 2));
                const uint64x2_t mag = vandq_u64(bits, magnitude);
                if (op == 0) result[j] = vcgtq_u64(mag, infinity);
                else if (op == 1) result[j] = vceqq_u64(mag, infinity);
                else result[j] = vceqq_u64(bits, signed_infinity);
            }
            nvarray_store_bool_masks<reversed>(target + i, result);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_reversed_float_predicate(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept {
    #if NVARRAY_DARWIN_ARM64 || (NVARRAY_IEEE_BINARY64 && \
        (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64))
        switch (op) {
            case 0: return nvarray_float_predicate_neon<0, true>(source, target, size);
            case 1: return nvarray_float_predicate_neon<1, true>(source, target, size);
            case 2: return nvarray_float_predicate_neon<2, true>(source, target, size);
            case 3: return nvarray_float_predicate_neon<3, true>(source, target, size);
            case 4: return nvarray_float_predicate_neon<4, true>(source, target, size);
            default: return nvarray_float_predicate_neon<5, true>(source, target, size);
        }
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    static inline __m128i nvarray_pack_double_masks_sse2(const __m128 *masks) noexcept {
        // Each double's two 32-bit words contain the same mask.
        const __m128i lo = _mm_castps_si128(
            _mm_shuffle_ps(masks[0], masks[1], _MM_SHUFFLE(2, 0, 2, 0)));
        const __m128i hi = _mm_castps_si128(
            _mm_shuffle_ps(masks[2], masks[3], _MM_SHUFFLE(2, 0, 2, 0)));
        const __m128i packed = _mm_packs_epi32(lo, hi);
        return _mm_packs_epi16(packed, packed);
    }

    template<int block_size = 64>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #endif
    static Py_ssize_t nvarray_finite_normal_prefix(const double *source, Py_ssize_t size) {
        const __m128i exponent = _mm_set1_epi32(0x7ff00000);
        const __m128i zero = _mm_setzero_si128();
        Py_ssize_t i = 0;
        for (; i <= size - block_size; i += block_size) {
            __m128i all = exponent, any = zero;
            for (int j = 0; j < block_size; j += 8) {
                const __m128i a = _mm_castpd_si128(_mm_loadu_pd(source + i + j));
                const __m128i b = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 2));
                const __m128i c = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 4));
                const __m128i d = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 6));
                all = _mm_and_si128(all, _mm_and_si128(_mm_and_si128(a, b), _mm_and_si128(c, d)));
                any = _mm_or_si128(any, _mm_or_si128(_mm_or_si128(a, b), _mm_or_si128(c, d)));
            }
            // A common exponent bit excludes subnormals and zeros, and an
            // absent exponent bit excludes infinities and NaNs.
            const __m128i possible = _mm_or_si128(_mm_cmpeq_epi32(all, zero),
                _mm_cmpeq_epi32(_mm_and_si128(any, exponent), exponent));
            if (_mm_movemask_pd(_mm_castsi128_pd(possible))) break;
        }
        for (; i <= size - 8; i += 8) {
            const __m128 a = _mm_castpd_ps(_mm_loadu_pd(source + i));
            const __m128 b = _mm_castpd_ps(_mm_loadu_pd(source + i + 2));
            const __m128 c = _mm_castpd_ps(_mm_loadu_pd(source + i + 4));
            const __m128 d = _mm_castpd_ps(_mm_loadu_pd(source + i + 6));
            const __m128i ab = _mm_and_si128(exponent, _mm_castps_si128(_mm_shuffle_ps(a, b, _MM_SHUFFLE(3, 1, 3, 1))));
            const __m128i cd = _mm_and_si128(exponent, _mm_castps_si128(_mm_shuffle_ps(c, d, _MM_SHUFFLE(3, 1, 3, 1))));
            const __m128i exceptional = _mm_or_si128(
                _mm_or_si128(_mm_cmpeq_epi32(ab, zero), _mm_cmpeq_epi32(cd, zero)),
                _mm_or_si128(_mm_cmpeq_epi32(ab, exponent), _mm_cmpeq_epi32(cd, exponent)));
            if (_mm_movemask_epi8(exceptional)) break;
        }
        return i;
    }

    template<bool Finite>
    static Py_ssize_t nvarray_float_finite_inf_sse2(const double *source, unsigned char *target,
                                                   Py_ssize_t size) noexcept {
        const __m128d magnitude = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x7fffffffffffffff)));
        const __m128d infinity = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x7ff0000000000000)));
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        if (size >= 64) {
            // Normal inputs cannot raise the denormal or invalid flags.
            // Keep the floating comparisons from the first exceptional block.
            uint64_t bits;
            memcpy(&bits, source, sizeof(bits));
            const uint64_t exponent = (bits >> 52) & UINT64_C(0x7ff);
            if (exponent - 1 < UINT64_C(2046)) {
                i = nvarray_finite_normal_prefix(source, size);
                if (i) memset(target, Finite, static_cast<size_t>(i));
            }
        }
        for (; i <= size - 8; i += 8) {
            __m128 masks[4];
            for (int j = 0; j < 4; ++j) {
                const __m128d v = _mm_loadu_pd(source + i + 2*j);
                __m128d mask = _mm_cmpeq_pd(_mm_and_pd(v, magnitude), infinity);
                if (Finite) mask = _mm_or_pd(mask, _mm_cmpunord_pd(v, v));
                masks[j] = _mm_castpd_ps(mask);
            }
            const __m128i packed = nvarray_pack_double_masks_sse2(masks);
            const __m128i bytes = Finite ? _mm_andnot_si128(packed, one) : _mm_and_si128(packed, one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(target + i), bytes);
        }
        return i;
    }
    #endif


    static Py_ssize_t nvarray_reversed_isnan_zero_prefix(const double *source,
                                                          unsigned char *target,
                                                          Py_ssize_t size) noexcept {
    #if NVARRAY_X64_SSE2
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        constexpr int block = 64;
        Py_ssize_t i = 0;
        for (; i <= size - block; i += block) {
            const auto bits = nvarray_or_binary64_block<1, block>(source - i - block + 1);
            if ((bits & exponent) == exponent) break;
        }
        if (i) memset(target, 0, static_cast<size_t>(i));
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    static Py_ssize_t nvarray_signbit_avx2_prefix(const double *source, unsigned char *target,
                                                  Py_ssize_t size) noexcept;
    static Py_ssize_t nvarray_isnan_avx2_prefix(const double *source, unsigned char *target,
                                                Py_ssize_t size) noexcept;
    static Py_ssize_t nvarray_reversed_predicate_avx2_prefix(const double *source, unsigned char *target,
                                                            Py_ssize_t size, int op) noexcept;
    #endif

    static Py_ssize_t nvarray_nan_free_exponent_prefix(const double *source, Py_ssize_t size) noexcept;

    #if NVARRAY_COMMON_KERNELS && defined(_MSC_VER)
    __declspec(noinline)
    #endif
    static Py_ssize_t nvarray_float_predicate(const double *source, unsigned char *target,
                                              Py_ssize_t size, int op) {
    #if NVARRAY_DARWIN_ARM64 || (NVARRAY_IEEE_BINARY64 && \
        (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64))
        switch (op) {
            case 0: return nvarray_float_predicate_neon<0>(source, target, size);
            case 1: return nvarray_float_predicate_neon<1>(source, target, size);
            case 2: return nvarray_float_predicate_neon<2>(source, target, size);
            case 3: return nvarray_float_predicate_neon<3>(source, target, size);
            case 4: return nvarray_float_predicate_neon<4>(source, target, size);
            default: return nvarray_float_predicate_neon<5>(source, target, size);
        }
    #elif NVARRAY_X64_SSE2
        if (op == 1) return nvarray_float_finite_inf_sse2<false>(source, target, size);
        if (op == 2) return nvarray_float_finite_inf_sse2<true>(source, target, size);
        if (op == 0 && size >= 128 && size <= 4096 && size % 16 == 0) {
            const Py_ssize_t prefix = nvarray_isnan_avx2_prefix(source, target, size);
            if (prefix) return prefix;
        }
        if (op == 3 && size >= 128) {
            const Py_ssize_t prefix = nvarray_signbit_avx2_prefix(source, target, size);
            if (prefix) return prefix;
        }
        const __m128d magnitude = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x7fffffffffffffff)));
        const __m128d infinity = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x7ff0000000000000)));
        const __m128i select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                             0, 0, 0, 0, 0, 0, 0, 0);
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        if (op == 0 && size >= 128) {
            uint64_t bits;
            memcpy(&bits, source, sizeof(bits));
            const uint64_t exponent = (bits >> 52) & UINT64_C(0x7ff);
            if (exponent - 1 < UINT64_C(2046)) {
                i = nvarray_finite_normal_prefix<128>(source, size);
                if (i) memset(target, 0, static_cast<size_t>(i));
            }
        }
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 4; ++j) {
                __m128d v = _mm_loadu_pd(source + i + 2*j);
                int part;
                if (op == 3) {
                    part = _mm_movemask_pd(v);
                } else if (op == 0) {
                    part = _mm_movemask_pd(_mm_cmpunord_pd(v, v));
                } else {
                    int inf = _mm_movemask_pd(
                        _mm_cmpeq_pd(_mm_and_pd(v, magnitude), infinity));
                    if (op == 4)
                        part = inf & _mm_movemask_pd(v);
                    else
                        part = inf & ~_mm_movemask_pd(v) & 3;
                }
                mask |= part << (2*j);
            }
            __m128i spread = _mm_set1_epi8((char)mask);
            __m128i bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64((__m128i *)(target + i), bytes);
        }
        return i;
    #elif NVARRAY_IEEE_BINARY64
        if (op == 3) return 0;
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        if (size < block) return 0;
        uint64_t first;
        memcpy(&first, source, sizeof(first));
        if ((first & exponent) == exponent) return 0;
        Py_ssize_t start = 0;
        for (; size - start >= block; start += block) {
            // An incomplete exponent proves every lane is finite.
            if ((nvarray_or_binary64_block<1, block>(source + start) & exponent) == exponent) break;
        }
        // The OR proof can be ambiguous for ordinary values with varied
        // exponents. Infinity tests can still fill the prefix by checking
        // the exponent field of each lane, without packing comparison masks.
        if (op == 1 && size - start >= 4096)
            start += nvarray_nan_free_exponent_prefix(source + start, size - start);
        if (start) memset(target, op == 2, start);
        return start;
    #else
        return 0;
    #endif
    }
    static Py_ssize_t nvarray_nan_free_exponent_prefix(const double *source,
                                                       Py_ssize_t size) noexcept {
    #if NVARRAY_IEEE_BINARY64 && !defined(_MSC_VER)
        constexpr int block = 128;
        constexpr uint32_t exponent = 0x7ff00000;
        Py_ssize_t start = 0;
        for (; size - start >= block; start += block) {
            const double *values = source + start;
            unsigned exceptional = 0;
            for (int i = 0; i < block; ++i) {
                uint64_t bits;
                memcpy(&bits, values + i, sizeof(bits));
                exceptional |= (static_cast<uint32_t>(bits >> 32) & exponent) == exponent;
            }
            if (exceptional) break;
        }
        return start;
    #else
        return 0;
    #endif
    }

    template<bool Minimum, bool PreserveZero = true>
    static double nvarray_float_extreme_lanes(const double *source, Py_ssize_t size) noexcept {
        constexpr int lanes = 16;
        double extrema[lanes];
        memcpy(extrema, source, sizeof(extrema));
        Py_ssize_t i = lanes;
        for (; size - i >= lanes; i += lanes) {
            const double *values = source + i;
            for (int lane = 0; lane < lanes; ++lane)
                extrema[lane] = Minimum ? std::min(extrema[lane], values[lane])
                                         : std::max(extrema[lane], values[lane]);
        }
        double result = extrema[0];
        for (int lane = 1; lane < lanes; ++lane)
            result = Minimum ? std::min(result, extrema[lane]) : std::max(result, extrema[lane]);
        for (; i < size; ++i)
            result = Minimum ? std::min(result, source[i]) : std::max(result, source[i]);
        // Combining lanes can choose a later zero. Return the first sign.
        if (PreserveZero && result == 0.0) {
            for (i = 0; i < size; ++i)
                if (source[i] == 0.0) return source[i];
        }
        return result;
    }

    #if defined(_MSC_VER)
    __declspec(noinline)
    #elif defined(__GNUC__) || defined(__clang__)
    __attribute__((noinline))
    #endif
    static bool nvarray_contiguous_float_extreme(const double *source,
                                                 Py_ssize_t size, int op,
                                                 double *result) noexcept {
        const Py_ssize_t start = nvarray_nan_free_exponent_prefix(source, size);
        unsigned nan = 0;
        for (Py_ssize_t i = start; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            nan |= (bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000);
        }
        if (nan) return false;
        *result = op == 1 ? nvarray_float_extreme_lanes<true>(source, size)
                          : nvarray_float_extreme_lanes<false>(source, size);
        return true;
    }

    /* Writes 0/1 bytes for double comparisons (ops 8 <, 9 <=, 10 ==, 11 !=,
       12 >, 13 >=). CMPPD signaling behavior matches the scalar operators. */
    #if NVARRAY_X64_SSE2
    template <int op, bool Scalar = false>
    static Py_ssize_t nvarray_double_compare_loop_sse2(const double *left, const double *right,
                                                       unsigned char *out, Py_ssize_t size) {
        const __m128d scalar = Scalar ? _mm_set1_pd(*right) : _mm_setzero_pd();
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128 masks[4];
            for (int j = 0; j < 4; ++j) {
                __m128d a = _mm_loadu_pd(left + i + 2*j);
                __m128d b = Scalar ? scalar : _mm_loadu_pd(right + i + 2*j);
                __m128d m;
                if (op == 8) m = _mm_cmplt_pd(a, b);
                else if (op == 9) m = _mm_cmple_pd(a, b);
                else if (op == 10) m = _mm_cmpeq_pd(a, b);
                else if (op == 11) m = _mm_cmpneq_pd(a, b);
                else if (op == 12) m = _mm_cmpgt_pd(a, b);
                else m = _mm_cmpge_pd(a, b);
                masks[j] = _mm_castpd_ps(m);
            }
            const __m128i bytes = _mm_and_si128(nvarray_pack_double_masks_sse2(masks), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + i), bytes);
        }
        return i;
    }
    #endif

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template <int op, bool Reversed>
    static Py_ssize_t nvarray_int64_compare_loop(const int64_t *left, const int64_t *right,
                                                unsigned char *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            uint64x2_t masks[8];
            const Py_ssize_t offset = Reversed ? -i - 15 : i;
            for (int j = 0; j < 8; ++j) {
                const int64x2_t a = vld1q_s64(left + offset + 2*j);
                const int64x2_t b = vld1q_s64(right + offset + 2*j);
                if (op == 8) masks[j] = vcltq_s64(a, b);
                else if (op == 9) masks[j] = vcleq_s64(a, b);
                else if (op == 10) masks[j] = vceqq_s64(a, b);
                else if (op == 11) masks[j] = vceqq_s64(a, b);
                else if (op == 12) masks[j] = vcgtq_s64(a, b);
                else masks[j] = vcgeq_s64(a, b);
            }
            nvarray_store_bool_masks16<Reversed, op == 11>(out + i, masks);
        }
        for (; i <= size - 8; i += 8) {
            uint64x2_t masks[4];
            const Py_ssize_t offset = Reversed ? -i - 7 : i;
            for (int j = 0; j < 4; ++j) {
                const int64x2_t a = vld1q_s64(left + offset + 2*j);
                const int64x2_t b = vld1q_s64(right + offset + 2*j);
                if (op == 8) masks[j] = vcltq_s64(a, b);
                else if (op == 9) masks[j] = vcleq_s64(a, b);
                else if (op == 10) masks[j] = vceqq_s64(a, b);
                else if (op == 11) masks[j] = vceqq_s64(a, b);
                else if (op == 12) masks[j] = vcgtq_s64(a, b);
                else masks[j] = vcgeq_s64(a, b);
            }
            nvarray_store_bool_masks<Reversed, op == 11>(out + i, masks);
        }
        return i;
    }

    template<bool Reversed>
    static Py_ssize_t nvarray_int64_compare_neon(const int64_t *left, const int64_t *right,
                                                 unsigned char *out, Py_ssize_t size, int op) {
        switch (op) {
            case 8: return nvarray_int64_compare_loop<8, Reversed>(left, right, out, size);
            case 9: return nvarray_int64_compare_loop<9, Reversed>(left, right, out, size);
            case 10: return nvarray_int64_compare_loop<10, Reversed>(left, right, out, size);
            case 11: return nvarray_int64_compare_loop<11, Reversed>(left, right, out, size);
            case 12: return nvarray_int64_compare_loop<12, Reversed>(left, right, out, size);
            default: return nvarray_int64_compare_loop<13, Reversed>(left, right, out, size);
        }
    }
    #endif

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template <int op>
    static Py_ssize_t nvarray_double_compare_loop_neon(const double *left, const double *right,
                                                       unsigned char *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            uint64x2_t masks[8];
            for (int j = 0; j < 8; ++j) {
                const float64x2_t a = vld1q_f64(left + i + 2*j);
                const float64x2_t b = vld1q_f64(right + i + 2*j);
                if (op == 8) masks[j] = vcltq_f64(a, b);
                else if (op == 9) masks[j] = vcleq_f64(a, b);
                else if (op == 10) masks[j] = vceqq_f64(a, b);
                else if (op == 11) masks[j] = vceqq_f64(a, b);
                else if (op == 12) masks[j] = vcgtq_f64(a, b);
                else masks[j] = vcgeq_f64(a, b);
            }
            nvarray_store_bool_masks16<false, op == 11>(out + i, masks);
        }
        for (; i <= size - 8; i += 8) {
            uint64x2_t masks[4];
            for (int j = 0; j < 4; ++j) {
                const float64x2_t a = vld1q_f64(left + i + 2*j);
                const float64x2_t b = vld1q_f64(right + i + 2*j);
                if (op == 8) masks[j] = vcltq_f64(a, b);
                else if (op == 9) masks[j] = vcleq_f64(a, b);
                else if (op == 10) masks[j] = vceqq_f64(a, b);
                else if (op == 11) masks[j] = vceqq_f64(a, b);
                else if (op == 12) masks[j] = vcgtq_f64(a, b);
                else masks[j] = vcgeq_f64(a, b);
            }
            nvarray_store_bool_masks<false, op == 11>(out + i, masks);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_scalar_double_compare(
        const double *left, double right, unsigned char *out, Py_ssize_t size, int op) {
    #if NVARRAY_X64_SSE2
        if (size < 32 || (_mm_getcsr() & _MM_MASK_MASK) != _MM_MASK_MASK) return 0;
        switch (op) {
            case 8: return nvarray_double_compare_loop_sse2<8, true>(left, &right, out, size);
            case 9: return nvarray_double_compare_loop_sse2<9, true>(left, &right, out, size);
            case 10: return nvarray_double_compare_loop_sse2<10, true>(left, &right, out, size);
            case 11: return nvarray_double_compare_loop_sse2<11, true>(left, &right, out, size);
            case 12: return nvarray_double_compare_loop_sse2<12, true>(left, &right, out, size);
            default: return nvarray_double_compare_loop_sse2<13, true>(left, &right, out, size);
        }
    #else
        return 0;
    #endif
    }

    static int nvarray_can_defer_divide(void);

    static Py_ssize_t nvarray_double_compare(const double *left, const double *right,
                                             unsigned char *out, Py_ssize_t size, int op,
                                             bool column_major) {
    #if NVARRAY_X64_SSE2
        switch (op) {
            case 8: return nvarray_double_compare_loop_sse2<8>(left, right, out, size);
            case 9: return nvarray_double_compare_loop_sse2<9>(left, right, out, size);
            case 10: return nvarray_double_compare_loop_sse2<10>(left, right, out, size);
            case 11: return nvarray_double_compare_loop_sse2<11>(left, right, out, size);
            case 12: return nvarray_double_compare_loop_sse2<12>(left, right, out, size);
            default: return nvarray_double_compare_loop_sse2<13>(left, right, out, size);
        }
    #elif NVARRAY_MSVC_ARM64 || NVARRAY_ARM_NEON
        if (NVARRAY_ARM_NEON && ((!column_major && size < 128) || size < 16 || !nvarray_can_defer_divide()))
            return 0;
        switch (op) {
            case 8: return nvarray_double_compare_loop_neon<8>(left, right, out, size);
            case 9: return nvarray_double_compare_loop_neon<9>(left, right, out, size);
            case 10: return nvarray_double_compare_loop_neon<10>(left, right, out, size);
            case 11: return nvarray_double_compare_loop_neon<11>(left, right, out, size);
            case 12: return nvarray_double_compare_loop_neon<12>(left, right, out, size);
            default: return nvarray_double_compare_loop_neon<13>(left, right, out, size);
        }
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    template <int op, bool Reversed = false, bool Mirrored = false>
    static Py_ssize_t nvarray_bool_binary_sse2(const unsigned char *left, const unsigned char *right,
                                              unsigned char *out, Py_ssize_t size,
                                              unsigned char *mirror = nullptr) {
        const __m128i zero = _mm_setzero_si128();
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            const Py_ssize_t offset = Reversed ? -i - 15 : i;
            const __m128i a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(left + offset));
            const __m128i b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(right + offset));
            __m128i result;
            if (op == 0) {
                result = _mm_andnot_si128(_mm_cmpeq_epi8(_mm_or_si128(a, b), zero), one);
            } else if (op == 2) {
                result = _mm_andnot_si128(_mm_or_si128(_mm_cmpeq_epi8(a, zero), _mm_cmpeq_epi8(b, zero)), one);
            } else {
                result = _mm_andnot_si128(_mm_cmpeq_epi8(b, zero),
                                          _mm_and_si128(_mm_cmpeq_epi8(a, zero), one));
            }
            if (Reversed) {
                constexpr int reverse_words = _MM_SHUFFLE(0, 1, 2, 3);
                result = _mm_or_si128(_mm_slli_epi16(result, 8), _mm_srli_epi16(result, 8));
                result = _mm_shufflelo_epi16(result, reverse_words);
                result = _mm_shufflehi_epi16(result, reverse_words);
                result = _mm_shuffle_epi32(result, _MM_SHUFFLE(1, 0, 3, 2));
            }
            _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), result);
            if (Mirrored) _mm_storeu_si128(reinterpret_cast<__m128i *>(mirror + i), result);
        }
        return i;
    }
    #endif

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Op, bool Reversed = false, bool Mirrored = false>
    static Py_ssize_t nvarray_bool_binary_neon(const uint8_t *left, const uint8_t *right,
                                               uint8_t *out, Py_ssize_t size,
                                               uint8_t *mirror = nullptr) {
        const uint8x16_t zero = vdupq_n_u8(0);
        const uint8x16_t one = vdupq_n_u8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            const Py_ssize_t offset = Reversed ? -i - 15 : i;
            const uint8x16_t a = vld1q_u8(left + offset);
            const uint8x16_t b = vld1q_u8(right + offset);
            uint8x16_t mask;
            if (Op == 0) mask = vcgtq_u8(vorrq_u8(a, b), zero);
            else if (Op == 2) mask = vandq_u8(vcgtq_u8(a, zero), vcgtq_u8(b, zero));
            else mask = vandq_u8(vceqq_u8(a, zero), vcgtq_u8(b, zero));
            if (Reversed) {
                mask = vrev64q_u8(mask);
                mask = vextq_u8(mask, mask, 8);
            }
            const auto result = vandq_u8(mask, one);
            vst1q_u8(out + i, result);
            if (Mirrored) vst1q_u8(mirror + i, result);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_bool_binary(const unsigned char *left, const unsigned char *right,
                                         unsigned char *out, Py_ssize_t size, int op) {
    #if NVARRAY_X64_SSE2
        if (op == 0) return nvarray_bool_binary_sse2<0>(left, right, out, size);
        if (op == 2) return nvarray_bool_binary_sse2<2>(left, right, out, size);
        return nvarray_bool_binary_sse2<8>(left, right, out, size);
    #elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (op == 0) return nvarray_bool_binary_neon<0>(left, right, out, size);
        if (op == 2) return nvarray_bool_binary_neon<2>(left, right, out, size);
        return nvarray_bool_binary_neon<8>(left, right, out, size);
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_reversed_bool_arithmetic(const unsigned char *left,
                                                        const unsigned char *right,
                                                        unsigned char *out, Py_ssize_t size, int op) {
    #if NVARRAY_X64_SSE2
        if (op == 0) return nvarray_bool_binary_sse2<0, true>(left, right, out, size);
        return nvarray_bool_binary_sse2<2, true>(left, right, out, size);
    #elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (op == 0) return nvarray_bool_binary_neon<0, true>(left, right, out, size);
        return nvarray_bool_binary_neon<2, true>(left, right, out, size);
    #else
        return 0;
    #endif
    }

    static void nvarray_reversed_bool_less(const uint8_t *left, const uint8_t *right,
                                          uint8_t *out, Py_ssize_t size) {
    #if NVARRAY_X64_SSE2 || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    #if NVARRAY_X64_SSE2
        Py_ssize_t i = nvarray_bool_binary_sse2<8, true>(left, right, out, size);
    #else
        Py_ssize_t i = nvarray_bool_binary_neon<8, true>(left, right, out, size);
    #endif
        for (; i < size; ++i) out[i] = left[-i] == 0 && right[-i] != 0;
    #endif
    }

    template<int Op, bool Packed>
    static void nvarray_mirrored_bool_rows_loop(
        const unsigned char *source, unsigned char *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        const Py_ssize_t half = rows / 2;
        const Py_ssize_t step = Packed ? 1 : column_step;
        for (Py_ssize_t row = 0; row < half; ++row) {
            const Py_ssize_t opposite = rows - 1 - row;
            const auto *left = source + row * row_step;
            const auto *right = source + opposite * row_step;
            auto *out = target + row * columns;
            auto *mirror = target + opposite * columns;
            Py_ssize_t column = 0;
    #if NVARRAY_X64_SSE2
            if (Packed)
                column = nvarray_bool_binary_sse2<Op, false, true>(left, right, out, columns, mirror);
    #elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            if (Packed)
                column = nvarray_bool_binary_neon<Op, false, true>(left, right, out, columns, mirror);
    #endif
            for (; column < columns; ++column) {
                const Py_ssize_t offset = column * step;
                const unsigned char value = Op == 0 ? (left[offset] | right[offset]) != 0 :
                                                       left[offset] != 0 && right[offset] != 0;
                out[column] = value;
                mirror[column] = value;
            }
        }
        if (rows & 1) {
            const auto *middle = source + half * row_step;
            auto *out = target + half * columns;
            for (Py_ssize_t column = 0; column < columns; ++column)
                out[column] = middle[column * step] != 0;
        }
    }

    static void nvarray_mirrored_bool_rows(
        const unsigned char *source, unsigned char *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step,
        Py_ssize_t column_step, int op) noexcept {
        if (column_step == 1) {
            if (op == 0)
                nvarray_mirrored_bool_rows_loop<0, true>(source, target, rows, columns, row_step, column_step);
            else
                nvarray_mirrored_bool_rows_loop<2, true>(source, target, rows, columns, row_step, column_step);
        } else {
            if (op == 0)
                nvarray_mirrored_bool_rows_loop<0, false>(source, target, rows, columns, row_step, column_step);
            else
                nvarray_mirrored_bool_rows_loop<2, false>(source, target, rows, columns, row_step, column_step);
        }
    }

    template<typename Value>
    static void nvarray_where_mirrored_rows_loop(
        const unsigned char *source, const unsigned char *condition, unsigned char *__restrict target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        constexpr Py_ssize_t width = sizeof(Value);
        const Py_ssize_t half = rows / 2;
        for (Py_ssize_t row = 0; row < half; ++row) {
            const Py_ssize_t opposite = rows - 1 - row;
            const auto *left = source + row * row_step * width;
            const auto *right = source + opposite * row_step * width;
            const auto *first = condition + row * columns;
            const auto *second = condition + opposite * columns;
            auto *out = target + row * columns * width;
            auto *mirror = target + opposite * columns * width;
            for (Py_ssize_t column = 0; column < columns; ++column) {
                const Py_ssize_t offset = column * column_step * width;
                Value a, b;
                memcpy(&a, left + offset, width);
                memcpy(&b, right + offset, width);
                const Value value = first[column] ? a : b;
                const Value reversed = second[column] ? b : a;
                memcpy(out + column * width, &value, width);
                memcpy(mirror + column * width, &reversed, width);
            }
        }
        if (rows & 1) {
            const auto *middle = source + half * row_step * width;
            auto *out = target + half * columns * width;
            for (Py_ssize_t column = 0; column < columns; ++column)
                memcpy(out + column * width, middle + column * column_step * width, width);
        }
    }

    static void nvarray_where_mirrored_rows(
        const unsigned char *source, const unsigned char *condition, unsigned char *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
        bool wide) noexcept {
        if (wide)
            nvarray_where_mirrored_rows_loop<uint64_t>(source, condition, target, rows, columns, row_step, column_step);
        else
            nvarray_where_mirrored_rows_loop<unsigned char>(source, condition, target, rows, columns, row_step, column_step);
    }
    """
    int NVARRAY_IEEE_BINARY64
    int NVARRAY_DARWIN_ARM64
    int NVARRAY_MSVC_X64
    int NVARRAY_X64_SSE2
    int NVARRAY_ARM_NEON
    int NVARRAY_MSVC_ARM64
    int NVARRAY_MSVC_SCALAR_LIBM
    Py_ssize_t nvarray_float_predicate(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_reversed_float_predicate(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_reversed_finite_predicate(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_packed_finite_prefix(
        const double *source, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_reversed_predicate_avx2_prefix(
        const double *source, unsigned char *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_reversed_isnan_zero_prefix(
        const double *source, unsigned char *target, Py_ssize_t size
    ) noexcept
    bint nvarray_contiguous_float_extreme(
        const double *source, Py_ssize_t size, int op, double *result
    ) noexcept
    Py_ssize_t nvarray_scalar_double_compare(
        const double *left, double right, unsigned char *out, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_double_compare(
        const double *left,
        const double *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
        bint column_major,
    ) noexcept
    Py_ssize_t nvarray_int64_compare(
        const int64_t *left,
        const int64_t *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    Py_ssize_t nvarray_int64_compare_reversed(
        const int64_t *left,
        const int64_t *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    Py_ssize_t nvarray_bool_binary(
        const unsigned char *left,
        const unsigned char *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    Py_ssize_t nvarray_reversed_bool_arithmetic(
        const unsigned char *left,
        const unsigned char *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    void nvarray_mirrored_bool_rows(
        const unsigned char *source,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int op,
    ) noexcept
    void nvarray_where_mirrored_rows(
        const unsigned char *source,
        const unsigned char *condition,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        bint wide,
    ) noexcept
    void nvarray_reversed_bool_less(
        const unsigned char *left,
        const unsigned char *right,
        unsigned char *out,
        Py_ssize_t size,
    ) noexcept


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON
    #include <arm_neon.h>
    #endif
    #include <type_traits>
    #if NVARRAY_MSVC_ARM64
    #include <intrin.h>
    #include <arm64intr.h>
    #include "_windows_trig.h"
    #elif NVARRAY_MSVC_X64
    #include "_windows_trig.h"
    #include "_arm64_libm.h"
    #endif
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_IEEE_BINARY64 && defined(__linux__) && \
        NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__)))
    #define NVARRAY_ARM64_LIBM 1
    #else
    #define NVARRAY_ARM64_LIBM 0
    #endif
    #if NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64
    #define NVARRAY_ARM64_KERNELS 1
    #include "_arm64_libm.h"
    #if NVARRAY_DARWIN_ARM64
    #include "_windows_trig.h"
    #endif
    #else
    #define NVARRAY_ARM64_KERNELS 0
    #endif
    #if NVARRAY_ARM_NEON && defined(__GLIBC__)
    #if __GLIBC_PREREQ(2, 39)
    #include <dlfcn.h>
    #include <errno.h>
    #include <fenv.h>
    #include <gnu/libc-version.h>
    #define NVARRAY_AARCH64_GLIBC_239 1
    #endif
    #endif
    #ifndef NVARRAY_AARCH64_GLIBC_239
    #define NVARRAY_AARCH64_GLIBC_239 0
    #endif
    #if defined(__linux__) && defined(__GLIBC__) && NVARRAY_X64_SSE2 && \
        (defined(__GNUC__) || defined(__clang__))
    #if __GLIBC_PREREQ(2, 34)
    #include <dlfcn.h>
    #include <errno.h>
    #include <fenv.h>
    #include <immintrin.h>
    #include <gnu/libc-version.h>
    #define NVARRAY_X64_LIBMVEC 1
    #endif
    #endif
    #ifndef NVARRAY_X64_LIBMVEC
    #define NVARRAY_X64_LIBMVEC 0
    #endif
    #if NVARRAY_X64_LIBMVEC
    #include "_arm64_libm.h"
    #endif
    #if defined(__APPLE__) && defined(__MACH__)
    #if !NVARRAY_COMMON_KERNELS && TARGET_OS_OSX && (defined(__x86_64__) || defined(__aarch64__)) && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
    #include <dlfcn.h>
    #include <errno.h>
    #include <fenv.h>
    #if defined(__x86_64__)
    #include <emmintrin.h>
    #endif
    #define NVARRAY_MACOS_VFORCE 1
    #endif
    #endif
    #ifndef NVARRAY_MACOS_VFORCE
    #define NVARRAY_MACOS_VFORCE 0
    #endif
    #define NVARRAY_SYSTEM_VECTOR_MATH (NVARRAY_X64_LIBMVEC || NVARRAY_MACOS_VFORCE)

    #if NVARRAY_SYSTEM_VECTOR_MATH
    namespace nvarray_system_math {
        struct Operation {
            const char *symbol;
            double (*scalar)(double);
            int64_t upper;
        };
        constexpr int64_t two = INT64_C(0x4000000000000000);
        constexpr int64_t one = INT64_C(0x3ff0000000000000);
        constexpr int64_t interior = INT64_C(0x3fefae147ae147ae); // 0.99
        constexpr int64_t lower = INT64_C(0x3f50000000000000); // 2**-10
        constexpr int trig_start = 10;
    #if NVARRAY_MACOS_VFORCE
    #define NVARRAY_VM_UNARY(name) "vv" #name
    #define NVARRAY_VM_BINARY(name) "vv" #name
    #else
    #define NVARRAY_VM_UNARY(name) "_ZGVdN4v_" #name
    #define NVARRAY_VM_BINARY(name) "_ZGVdN4vv_" #name
    #endif
        static const Operation ops[] = {
            {NVARRAY_VM_UNARY(log), log, two}, {NVARRAY_VM_UNARY(log10), log10, two},
            {NVARRAY_VM_UNARY(log2), log2, two}, {NVARRAY_VM_UNARY(log1p), log1p, interior},
            {NVARRAY_VM_UNARY(exp), exp, two}, {NVARRAY_VM_UNARY(expm1), expm1, two},
            {NVARRAY_VM_UNARY(asin), asin, interior}, {NVARRAY_VM_UNARY(asinh), asinh, two},
            {NVARRAY_VM_UNARY(atan), atan, two}, {NVARRAY_VM_UNARY(sinh), sinh, two},
            {NVARRAY_VM_UNARY(sin), sin, two}, {NVARRAY_VM_UNARY(cos), cos, two},
            {NVARRAY_VM_UNARY(tan), tan, one}, {NVARRAY_VM_UNARY(acos), acos, interior},
            {NVARRAY_VM_BINARY(atan2), nullptr, two},
        };
    #undef NVARRAY_VM_UNARY
    #undef NVARRAY_VM_BINARY

        struct Symbols {
            void *entries[sizeof(ops) / sizeof(ops[0])] = {};
            Symbols() {
            #if NVARRAY_X64_LIBMVEC
                if (!__builtin_cpu_supports("avx2") || !__builtin_cpu_supports("fma")) return;
                const char *path = "libmvec.so.1";
            #else
                const char *path = "/System/Library/Frameworks/Accelerate.framework/Accelerate";
            #endif
                const int saved_errno = errno;
                // Keep the handle alive for the lifetime of the cached entry points.
                void *handle = dlopen(path, RTLD_LAZY | RTLD_LOCAL);
                if (handle) {
                    for (size_t i = 0; i < sizeof(ops) / sizeof(ops[0]); ++i)
                        entries[i] = dlsym(handle, ops[i].symbol);
                }
                errno = saved_errno;
            }
        };

    #if NVARRAY_X64_LIBMVEC
        using Unary = __m256d (*)(__m256d);
        using Binary = __m256d (*)(__m256d, __m256d);

        __attribute__((target("avx2,fma")))
        static inline __m256d load(const double *source, Py_ssize_t i, Py_ssize_t step) {
            if (step == 1) return _mm256_loadu_pd(source + i);
            return _mm256_permute4x64_pd(_mm256_loadu_pd(source - i - 3), _MM_SHUFFLE(0, 1, 2, 3));
        }

        __attribute__((target("avx2,fma")))
        static inline int screen(__m256d values, int index, int64_t upper) {
            const __m256i bits = _mm256_castpd_si256(values);
            const __m256i magnitude = _mm256_and_si256(bits, _mm256_set1_epi64x(INT64_MAX));
            const __m256i zeros = _mm256_cmpeq_epi64(magnitude, _mm256_setzero_si256());
            __m256i bad = _mm256_or_si256(
                _mm256_cmpgt_epi64(magnitude, _mm256_set1_epi64x(upper)),
                _mm256_andnot_si256(zeros, _mm256_cmpgt_epi64(_mm256_set1_epi64x(lower), magnitude)));
            if (index <= 2)
                bad = _mm256_or_si256(bad, _mm256_cmpgt_epi64(_mm256_set1_epi64x(lower), bits));
            if (_mm256_movemask_pd(_mm256_castsi256_pd(bad))) return -1;
            // Let scalar libm handle signed zero and exact logarithms.
            __m256i scalar = zeros;
            if (index == 2) {
                const __m256i fraction = _mm256_and_si256(bits, _mm256_set1_epi64x(INT64_C(0x000fffffffffffff)));
                scalar = _mm256_cmpeq_epi64(fraction, _mm256_setzero_si256());
            } else if (index <= 1) {
                scalar = _mm256_cmpeq_epi64(bits, _mm256_set1_epi64x(one));
            }
            return _mm256_movemask_pd(_mm256_castsi256_pd(scalar));
        }

        __attribute__((target("avx2,fma")))
        static inline __m256d substitute_scalar_lanes(__m256d values, int mask) {
            const __m256i lanes = _mm256_set_epi64x(
                -(int64_t)((mask >> 3) & 1), -(int64_t)((mask >> 2) & 1),
                -(int64_t)((mask >> 1) & 1), -(int64_t)(mask & 1));
            return _mm256_blendv_pd(values, _mm256_set1_pd(0.5), _mm256_castsi256_pd(lanes));
        }

        template<bool binary>
        __attribute__((target("avx2,fma")))
        static bool blocks(const double *left, const double *right, double *target,
                           Py_ssize_t size, Py_ssize_t step, int index, void *entry) {
            const Operation &op = ops[index];
            for (Py_ssize_t i = 0; i < size; i += 4) {
                const __m256d a = load(left, i, step);
                const int first = screen(a, index, op.upper);
                if (first < 0) return false;
                if (binary) {
                    const __m256d b = _mm256_loadu_pd(right + i);
                    const int second = screen(b, index, op.upper);
                    if (second < 0) return false;
                    const int mask = first | second;
                    if (mask != 15) {
                        const __m256d x = mask ? substitute_scalar_lanes(a, mask) : a;
                        const __m256d y = mask ? substitute_scalar_lanes(b, mask) : b;
                        _mm256_storeu_pd(target + i, reinterpret_cast<Binary>(entry)(x, y));
                    }
                    if (mask)
                        for (int j = 0; j < 4; ++j)
                            if (mask & (1 << j)) target[i + j] = atan2(left[i + j], right[i + j]);
                } else {
                    if (first != 15) {
                        const __m256d x = first ? substitute_scalar_lanes(a, first) : a;
                        _mm256_storeu_pd(target + i, reinterpret_cast<Unary>(entry)(x));
                    }
                    if (first)
                        for (int j = 0; j < 4; ++j)
                            if (first & (1 << j)) target[i + j] = op.scalar(left[(i + j) * step]);
                }
            }
            return true;
        }
        template<int Index>
        __attribute__((target("avx2,fma")))
        static bool short_contiguous(const double *source, double *target,
                                     Py_ssize_t size, void *entry) {
            const auto sign = _mm256_set1_epi64x(INT64_MIN);
            const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
            const auto minimum = _mm256_set1_epi64x(lower);
            const auto span = _mm256_set1_epi64x((two - lower) ^ INT64_MIN);
            const auto exact = _mm256_set1_epi64x(one);
            Py_ssize_t i = 0;
            for (; i < size; i += 4) {
                const auto input = _mm256_loadu_pd(source + i);
                const auto bits = _mm256_castpd_si256(input);
                const auto checked = Index == 4 ? _mm256_and_si256(bits, magnitude) : bits;
                const auto offset = _mm256_xor_si256(_mm256_sub_epi64(checked, minimum), sign);
                auto fallback = _mm256_cmpgt_epi64(offset, span);
                if (Index == 0)
                    fallback = _mm256_or_si256(fallback, _mm256_cmpeq_epi64(bits, exact));
                if (_mm256_movemask_pd(_mm256_castsi256_pd(fallback))) break;
                _mm256_storeu_pd(target + i, reinterpret_cast<Unary>(entry)(input));
            }
            return i == size || blocks<false>(source + i, nullptr, target + i, size - i, 1, Index, entry);
        }
    #endif

        static bool overlaps(const double *source, const double *target, Py_ssize_t size) {
            const uintptr_t a = reinterpret_cast<uintptr_t>(source);
            const uintptr_t b = reinterpret_cast<uintptr_t>(target);
            return (a < b ? b - a : a - b) < static_cast<size_t>(size) * sizeof(double);
        }

        static bool eligible_tail(const double *source, int index) {
            uint64_t bits;
            memcpy(&bits, source, sizeof(bits));
            const uint64_t magnitude = bits & INT64_MAX;
            return magnitude <= static_cast<uint64_t>(ops[index].upper) &&
                   (magnitude >= lower || (index > 2 && magnitude == 0)) &&
                   (index > 2 || !(bits >> 63));
        }

    #if NVARRAY_MACOS_VFORCE
        using AppleUnary = void (*)(double *, const double *, const int *);
        using AppleBinary = void (*)(double *, const double *, const double *, const int *);

        static bool scalar_lane(const double *source, int index) {
            uint64_t bits;
            memcpy(&bits, source, sizeof(bits));
            if (index == 2) return !(bits & UINT64_C(0x000fffffffffffff));
            if (index <= 1) return bits == static_cast<uint64_t>(one);
            return !(bits & INT64_MAX);
        }

    #if NVARRAY_DARWIN_ARM64
        using AppleScalarMask = uint64_t;
    #else
        using AppleScalarMask = bool;
    #endif

        template<int Step>
        static bool apple_stage_unary(const double *source, double *packed, AppleScalarMask *scalar,
                                      int count, int index, int *scalar_count) {
            const bool positive = index <= 2;
            const uint64_t range_mask = positive ? UINT64_MAX : INT64_MAX;
            const uint64_t exact_mask = index == 2 ? UINT64_C(0x000fffffffffffff) : range_mask;
            const uint64_t exact = index <= 1 ? one : 0;
            const uint64_t span = ops[index].upper - lower;
            unsigned bad = 0;
            int scalar_lanes = 0;
            int j = 0;
        #if NVARRAY_DARWIN_ARM64
            const uint64x2_t zero = vdupq_n_u64(0);
            const uint64x2_t substitute = vdupq_n_u64(UINT64_C(0x3fe0000000000000));
            const uint64x2_t zero_allowed = vdupq_n_u64(positive ? 0 : UINT64_MAX);
            uint64x2_t outside = zero;
            uint64x2_t used = zero;
            for (; j + 1 < count; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(
                    vld1q_f64(Step == 1 ? source + j : source - j - 1));
                if (Step == -1) bits = vextq_u64(bits, bits, 1);
                const uint64x2_t ranged = vandq_u64(bits, vdupq_n_u64(range_mask));
                const uint64x2_t safe_zero = vandq_u64(vceqq_u64(ranged, zero), zero_allowed);
                const uint64x2_t beyond = vcgtq_u64(vsubq_u64(ranged, vdupq_n_u64(lower)),
                                                    vdupq_n_u64(span));
                outside = vorrq_u64(outside, vbicq_u64(beyond, safe_zero));
                const uint64x2_t use_scalar = vceqq_u64(vandq_u64(bits, vdupq_n_u64(exact_mask)),
                                                         vdupq_n_u64(exact));
                vst1q_u64(scalar + j, use_scalar);
                used = vsubq_u64(used, use_scalar);
                vst1q_f64(packed + j, vreinterpretq_f64_u64(vbslq_u64(use_scalar, substitute, bits)));
            }
            bad = (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) != 0;
            scalar_lanes = static_cast<int>(vaddvq_u64(used));
        #endif
            for (; j < count; ++j) {
                uint64_t bits;
                memcpy(&bits, source + j * Step, sizeof(bits));
                const uint64_t ranged = bits & range_mask;
                bad |= (ranged - lower > span) & (positive | (ranged != 0));
                const bool use_scalar = (bits & exact_mask) == exact;
                scalar_lanes += use_scalar;
                scalar[j] = use_scalar;
                if (use_scalar) bits = UINT64_C(0x3fe0000000000000); // 0.5 for the vector call
                memcpy(packed + j, &bits, sizeof(bits));
            }
            *scalar_count = scalar_lanes;
            return bad == 0;
        }

    #if NVARRAY_DARWIN_ARM64
        constexpr int apple_sparse_scalar_limit = 2;

        // Return 0 for dense scalar staging, or -1 for an out-of-domain block.
        template<int Step, bool Positive = false>
        static int apple_sparse_unary(const double *source, double *packed, int count, int index,
                                      unsigned char *lanes, int *scalar_count) {
            const auto range_mask = vdupq_n_u64(Positive ? UINT64_MAX : INT64_MAX);
            const auto minimum = vdupq_n_u64(lower);
            const auto span = vdupq_n_u64(ops[index].upper - lower);
            const auto exact_mask =
                vdupq_n_u64(index == 2 ? UINT64_C(0x000fffffffffffff) : UINT64_MAX);
            const auto exact_value = vdupq_n_u64(index <= 1 ? one : 0);
            int found = 0;
            int j = 0;
            for (; j + 7 < count; j += 8) {
                auto outside = vdupq_n_u64(0);
                for (int k = 0; k < 8; k += 2) {
                    const auto input = vld1q_f64(Step == 1 ? source + j + k : source - j - k - 1);
                    const auto value = vandq_u64(vreinterpretq_u64_f64(input), range_mask);
                    if (Step == -1) vst1q_f64(packed + j + k, vextq_f64(input, input, 1));
                    outside = vorrq_u64(outside,
                        vcgtq_u64(vsubq_u64(value, minimum), span));
                    if (Positive)
                        outside = vorrq_u64(outside,
                            vceqq_u64(vandq_u64(value, exact_mask), exact_value));
                }
                if (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) {
                    for (int k = 0; k < 8; ++k) {
                        const double *lane = source + (j + k) * Step;
                        if (!eligible_tail(lane, index)) return -1;
                        if (!scalar_lane(lane, index)) continue;
                        if (found == apple_sparse_scalar_limit) return 0;
                        lanes[found++] = static_cast<unsigned char>(j + k);
                    }
                }
            }
            for (; j < count; ++j) {
                const double *lane = source + j * Step;
                if (!eligible_tail(lane, index)) return -1;
                if (Step == -1) memcpy(packed + j, lane, sizeof(double));
                if (scalar_lane(lane, index)) {
                    if (found == apple_sparse_scalar_limit) return 0;
                    lanes[found++] = static_cast<unsigned char>(j);
                }
            }
            *scalar_count = found;
            return 1;
        }

        static bool apple_ordinary_atan2(const double *left, const double *right, int count) {
            constexpr int index = trig_start + 4;
            const auto magnitude = vdupq_n_u64(INT64_MAX);
            const auto minimum = vdupq_n_u64(lower);
            const auto span = vdupq_n_u64(ops[index].upper - lower);
            auto outside = vdupq_n_u64(0);
            int j = 0;
            for (; j + 1 < count; j += 2) {
                const auto a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + j)), magnitude);
                const auto b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(right + j)), magnitude);
                outside = vorrq_u64(outside, vorrq_u64(vcgtq_u64(vsubq_u64(a, minimum), span),
                                                       vcgtq_u64(vsubq_u64(b, minimum), span)));
            }
            if (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) return false;
            if (j == count) return true;
            return eligible_tail(left + j, index) && !scalar_lane(left + j, index) &&
                   eligible_tail(right + j, index) && !scalar_lane(right + j, index);
        }
    #endif

        static bool apple_blocks(const double *left, const double *right, double *target,
                                 Py_ssize_t size, Py_ssize_t step, int index, void *entry,
                                 bool *used_vector) {
            constexpr int block = 128;
        #if defined(__aarch64__)
            const bool short_exp = index == 4 && size >= 24 && size <= block;
        #else
            const bool short_exp = false;
        #endif
            double a[block], b[block];
            AppleScalarMask scalar[block];
        #if NVARRAY_DARWIN_ARM64
            unsigned char sparse_lanes[apple_sparse_scalar_limit];
        #endif
            for (Py_ssize_t i = 0; i < size;) {
                const int count = short_exp && i == 0
                    ? 8 : static_cast<int>(std::min<Py_ssize_t>(block, size - i));
                int scalar_count = 0;
            #if NVARRAY_DARWIN_ARM64
                bool sparse = false;
            #endif
                if (!right) {
                #if NVARRAY_DARWIN_ARM64
                    if (count >= 64) {
                        int status;
                        if (index <= 2)
                            status = step == 1
                                ? apple_sparse_unary<1, true>(left + i, a, count, index, sparse_lanes, &scalar_count)
                                : apple_sparse_unary<-1, true>(left - i, a, count, index, sparse_lanes, &scalar_count);
                        else
                            status = step == 1
                                ? apple_sparse_unary<1>(left + i, a, count, index, sparse_lanes, &scalar_count)
                                : apple_sparse_unary<-1>(left - i, a, count, index, sparse_lanes, &scalar_count);
                        if (status < 0) return false;
                        sparse = status > 0;
                    }
                    if (sparse) {
                        if (scalar_count) {
                            if (step == 1) memcpy(a, left + i, count * sizeof(double));
                            for (int j = 0; j < scalar_count; ++j) a[sparse_lanes[j]] = 0.5;
                        }
                    } else
                #endif
                    {
                        const bool eligible = step == 1
                            ? apple_stage_unary<1>(left + i, a, scalar, count, index, &scalar_count)
                            : apple_stage_unary<-1>(left - i, a, scalar, count, index, &scalar_count);
                        if (!eligible) return false;
                    }
                } else {
                #if NVARRAY_DARWIN_ARM64
                    const bool needs_staging = step != 1 || index != trig_start + 4 ||
                        !apple_ordinary_atan2(left + i, right + i, count);
                #else
                    const bool needs_staging = true;
                #endif
                    if (needs_staging) {
                        for (int j = 0; j < count; ++j) {
                            const double *x = left + (i + j) * step;
                            const double *y = right + i + j;
                            if (!eligible_tail(x, index) || !eligible_tail(y, index)) return false;
                            scalar[j] = scalar_lane(x, index) || scalar_lane(y, index);
                            scalar_count += scalar[j];
                            a[j] = scalar[j] ? 0.5 : *x;
                            b[j] = scalar[j] ? 0.5 : *y;
                        }
                    }
                }
                if (scalar_count != count) {
                    const double *first = step == 1 && !scalar_count ? left + i : a;
                    if (right) {
                        const double *second = scalar_count ? b : right + i;
                        // vForce takes atan2's numerator before its denominator.
                        reinterpret_cast<AppleBinary>(entry)(target + i, first, second, &count);
                    } else {
                        reinterpret_cast<AppleUnary>(entry)(target + i, first, &count);
                        // exp can raise underflow on ordinary inputs. This
                        // sticky flag already requires replay of the full call.
                        if (index == 4 && i == 0 && (short_exp || size > block) &&
                            fetestexcept(FE_UNDERFLOW)) return false;
                    }
                    *used_vector = true;
                }
            #if NVARRAY_DARWIN_ARM64
                if (sparse) {
                    for (int j = 0; j < scalar_count; ++j) {
                        const int lane = sparse_lanes[j];
                        target[i + lane] = ops[index].scalar(left[(i + lane) * step]);
                    }
                } else
            #endif
                if (scalar_count)
                    for (int j = 0; j < count; ++j)
                        if (scalar[j])
                            target[i + j] = right ? atan2(left[i + j], right[i + j])
                                                  : ops[index].scalar(left[(i + j) * step]);
                i += count;
            }
            return true;
        }
    #endif

        static bool default_fp_mode() {
        #if defined(__x86_64__)
            const unsigned int csr = _mm_getcsr();
            unsigned short control;
            __asm__ volatile ("fnstcw %0" : "=m"(control));
            return (csr & (_MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040))) == _MM_MASK_MASK &&
                   (control & 0xc3f) == 0x3f;
        #else
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            return !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                             UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)));
        #endif
        }

        static bool run(const double *left, const double *right, double *target,
                        Py_ssize_t size, Py_ssize_t step, int index) {
            if (size < 16) return false;
            if (overlaps(step == 1 ? left : left - (size - 1), target, size) ||
                (right && overlaps(right, target, size))) return false;
            if (!default_fp_mode()) return false;
            static const Symbols symbols;
            void *entry = symbols.entries[index];
            if (!entry) return false;
        #if NVARRAY_X64_LIBMVEC
            const Py_ssize_t end = size & ~Py_ssize_t(3);
            for (Py_ssize_t i = end; i < size; ++i)
                if (!eligible_tail(left + i * step, index) ||
                    (right && !eligible_tail(right + i, index))) return false;
        #else
            const Py_ssize_t end = size;
        #endif
            const int saved_errno = errno;
        #if NVARRAY_DARWIN_ARM64
            uint64_t control, saved_status;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
            __asm__ volatile ("mrs %0, fpsr" : "=r"(saved_status) :: "memory");
            constexpr uint64_t exceptions = FE_ALL_EXCEPT;
            const uint64_t cleared = saved_status & ~exceptions;
            __asm__ volatile ("msr fpsr, %0" :: "r"(cleared) : "memory");

            bool used_vector = false;
            const bool done = apple_blocks(left, right, target, end, step, index, entry, &used_vector);
            uint64_t status, actual_control;
            __asm__ volatile ("mrs %0, fpsr" : "=r"(status) :: "memory");
            const uint64_t raised = status & exceptions;
            const bool accepted = done && (!used_vector || (raised & FE_INEXACT)) &&
                !(raised & ~uint64_t(FE_INEXACT)) && errno == saved_errno;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(actual_control) :: "memory");
            if (actual_control != control)
                __asm__ volatile ("msr fpcr, %0" :: "r"(control) : "memory");
            const uint64_t final_status = saved_status | (accepted ? raised : 0);
            __asm__ volatile ("msr fpsr, %0" :: "r"(final_status) : "memory");
            if (!accepted) errno = saved_errno;
            return accepted;
        #else
        #if NVARRAY_X64_LIBMVEC
            const Py_ssize_t short_limit = index <= 6 || index == 8 ? 96 : 64;
            if (!right && index <= 8 && size <= short_limit && end == size) {
                // Default controls and the absence of a scalar tail let this
                // call save and restore the native x87 and SSE status directly.
                fenv_t x87;
                const unsigned int csr = _mm_getcsr();
                __asm__ volatile ("fnstenv %0" : "=m"(x87) :: "memory");
                __asm__ volatile ("fnclex" ::: "memory");
                _mm_setcsr(csr & ~_MM_EXCEPT_MASK);
                bool done;
                if (step == 1 && size > 64 && index == 4)
                    done = short_contiguous<4>(left, target, end, entry);
                else if (step == 1 && size > 64 && index == 0)
                    done = short_contiguous<0>(left, target, end, entry);
                else
                    done = blocks<false>(left, nullptr, target, end, step, index, entry);
                unsigned short flags;
                __asm__ volatile ("fnstsw %0" : "=am"(flags) :: "memory");
                const unsigned int raised = _mm_getcsr() | flags;
                const bool accepted = done && errno == saved_errno &&
                    !(raised & (FE_ALL_EXCEPT & ~FE_INEXACT));
                __asm__ volatile ("fldenv %0" :: "m"(x87) : "memory");
                _mm_setcsr(csr | (accepted ? raised & FE_INEXACT : 0));
                if (!accepted) errno = saved_errno;
                return accepted;
            }
        #endif
            fenv_t saved;
            if (feholdexcept(&saved)) return false;
        #if NVARRAY_X64_LIBMVEC
            const bool done = right ? blocks<true>(left, right, target, end, step, index, entry)
                                    : blocks<false>(left, nullptr, target, end, step, index, entry);
        #else
            bool used_vector = false;
            const bool done = apple_blocks(left, right, target, end, step, index, entry, &used_vector) &&
                              (!used_vector || fetestexcept(FE_INEXACT));
        #endif
            if (!done || errno != saved_errno || fetestexcept(FE_ALL_EXCEPT & ~FE_INEXACT)) {
                // Inputs are disjoint, so the caller can replay the entire operation.
                fesetenv(&saved);
                errno = saved_errno;
                return false;
            }
            feupdateenv(&saved);
            for (Py_ssize_t i = end; i < size; ++i)
                target[i] = right ? atan2(left[i], right[i]) : ops[index].scalar(left[i * step]);
            return true;
        #endif
        }
    }
    #endif

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template<bool TrackBound>
    static int nvarray_norm_guard_loop(const double *source, Py_ssize_t size,
                                       bool allow_zero, double *upper) {
        double low_value = 1e-50, high_value = 1e50;
        uint64_t low_bits, high_bits, bits;
        memcpy(&low_bits, &low_value, sizeof(low_bits));
        memcpy(&high_bits, &high_value, sizeof(high_bits));
        uint64x2_t magnitude_mask = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        uint64x2_t low = vdupq_n_u64(low_bits);
        uint64x2_t span = vdupq_n_u64(high_bits - low_bits);
        uint64x2_t zero_ok = vdupq_n_u64(allow_zero ? UINT64_MAX : 0);
        uint64x2_t bad = vdupq_n_u64(0);
        uint32x2_t highest = vdup_n_u32(0);
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64x2_t value = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(source + i)),
                                         magnitude_mask);
            const uint64x2_t outside = vcgtq_u64(vsubq_u64(value, low), span);
            bad = vorrq_u64(bad, vbicq_u64(outside, vandq_u64(vceqzq_u64(value), zero_ok)));
            if (TrackBound) highest = vmax_u32(highest, vshrn_n_u64(value, 32));
        }
        if (vgetq_lane_u64(bad, 0) || vgetq_lane_u64(bad, 1)) return 0;
        uint64_t high_word = std::max(vget_lane_u32(highest, 0), vget_lane_u32(highest, 1));
        if (i < size) {
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits > high_bits || (bits < low_bits && (bits || !allow_zero))) return 0;
            if (TrackBound) high_word = std::max(high_word, bits >> 32);
        }
        if (TrackBound) {
            // When the validated array is all zero, keep the bound normal or zero.
            const uint64_t upper_bits = high_word ? (high_word << 32) | UINT64_C(0xffffffff) : 0;
            memcpy(upper, &upper_bits, sizeof(upper_bits));
        }
        return 1;
    }
    #endif

    static int nvarray_norm_guard_neon(const double *source, Py_ssize_t size,
                                       bool allow_zero = true) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        return nvarray_norm_guard_loop<false>(source, size, allow_zero, nullptr);
    #else
        return -1;
    #endif
    }

    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && \
        defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
    static int nvarray_norm_normal_bound(const double *source, Py_ssize_t size,
                                         double *upper) noexcept {
        // A strict high-word interval proves that every value is normal and
        // inside the existing norm domain. Use the full check at a boundary.
        if (size % 4) return 0;
        const auto magnitude = vdupq_n_u32(UINT32_C(0x7fffffff));
        auto highest = vdupq_n_u32(0), lowest = vdupq_n_u32(UINT32_MAX);
        for (Py_ssize_t i = 0; i < size; i += 4) {
            const auto a = vreinterpretq_u32_f64(vld1q_f64(source + i));
            const auto b = vreinterpretq_u32_f64(vld1q_f64(source + i + 2));
            const auto high = vandq_u32(vuzp2q_u32(a, b), magnitude);
            highest = vmaxq_u32(highest, high);
            lowest = vminq_u32(lowest, high);
        }
        const double low = 1e-50, high = 1e50;
        uint64_t low_bits, high_bits;
        memcpy(&low_bits, &low, 8); memcpy(&high_bits, &high, 8);
        const uint32_t high_word = vmaxvq_u32(highest);
        if (vminvq_u32(lowest) <= (low_bits >> 32) || high_word >= (high_bits >> 32)) return 0;
        const uint64_t upper_bits = (static_cast<uint64_t>(high_word) << 32) | UINT64_C(0xffffffff);
        memcpy(upper, &upper_bits, 8);
        return 1;
    }
    static int nvarray_norm_abs_sum_bound(const double *source, Py_ssize_t size,
                                          double *upper) {
        const uint32x4_t magnitude = vdupq_n_u32(UINT32_C(0x7fffffff));
        uint32x4_t highest = vdupq_n_u32(0), lowest = vdupq_n_u32(UINT32_MAX);
        uint32x4_t tiny = vdupq_n_u32(0);
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto a = vreinterpretq_u32_f64(vld1q_f64(source + i));
            const auto b = vreinterpretq_u32_f64(vld1q_f64(source + i + 2));
            const auto words = vandq_u32(vuzp2q_u32(a, b), magnitude);
            const auto zero_high = vceqzq_u32(words);
            // Ignore zero magnitudes in the lower bound, and still reject tiny nonzero values.
            highest = vmaxq_u32(highest, words);
            lowest = vminq_u32(lowest, vorrq_u32(words, zero_high));
            tiny = vorrq_u32(tiny, vandq_u32(vuzp1q_u32(a, b), zero_high));
        }
        if (vmaxvq_u32(tiny)) return 0;
        uint32_t high_word = vmaxvq_u32(highest);
        uint32_t low_word = vminvq_u32(lowest);
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (!bits) continue;
            const uint32_t word = static_cast<uint32_t>(bits >> 32);
            high_word = std::max(high_word, word);
            low_word = std::min(low_word, word);
        }
        const double low = 1e-50, high = 1e50;
        uint64_t low_bits, high_bits;
        memcpy(&low_bits, &low, sizeof(low_bits));
        memcpy(&high_bits, &high, sizeof(high_bits));
        if (low_word < (low_bits >> 32) || high_word > (high_bits >> 32)) return 0;
        // A matching high word needs the original full-width boundary check.
        if (low_word == (low_bits >> 32) || high_word == (high_bits >> 32))
            return nvarray_norm_guard_loop<true>(source, size, true, upper);
        const uint64_t upper_bits =
            high_word ? (uint64_t{high_word} << 32) | UINT64_C(0xffffffff) : 0;
        memcpy(upper, &upper_bits, sizeof(upper_bits));
        return 1;
    }
    #endif

    template<bool square>
    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((optimize("fp-contract=off")))
    #endif
    static double nvarray_norm_positive_sum(const double *source, Py_ssize_t size,
                                              double upper) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        double total = 0.0, correction = 0.0;
        if (upper == 0.0) return 0.0;
        if (square) {
            uint64_t bits;
            memcpy(&bits, &upper, 8);
            const int exponent = static_cast<int>((bits >> 52) & 2047) - 1023 + 1;
            bits = static_cast<uint64_t>(2 * exponent + 1023) << 52;
            memcpy(&upper, &bits, 8);
        }
        const auto term_at = [source](Py_ssize_t i) {
            return square ? source[i] * source[i] : std::fabs(source[i]);
        };
        const auto ordered = [&](double term) {
            const double next = total + term;
            correction += total >= term ? (total - next) + term : (term - next) + total;
            total = next;
        };
        Py_ssize_t i = 0;
        const Py_ssize_t prefix = (std::min)(size, Py_ssize_t{32});
        for (; i < prefix && total < upper; ++i) ordered(term_at(i));
        if (total >= upper) {
            // Both ordered accumulators retain their original addition order.
            for (; size - i >= 8; i += 8) {
                double terms[8], sums[9], errors[8];
                sums[0] = total;
                for (int j = 0; j < 8; ++j) terms[j] = term_at(i + j);
                for (int j = 0; j < 8; ++j) sums[j + 1] = sums[j] + terms[j];
                for (int j = 0; j < 8; ++j) errors[j] = (sums[j] - sums[j + 1]) + terms[j];
                for (int j = 0; j < 8; ++j) correction += errors[j];
                total = sums[8];
            }
        }
        for (; i < size; ++i) ordered(term_at(i));
        return total + correction;
    }

    static int nvarray_norm_abs_sum_neon(const double *source, Py_ssize_t size,
                                         double *answer, bool square = false) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        double upper;
    #if NVARRAY_ARM_NEON && \
        defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
        if (!nvarray_norm_normal_bound(source, size, &upper) &&
            !nvarray_norm_abs_sum_bound(source, size, &upper)) return 0;
    #else
        if (!nvarray_norm_guard_loop<true>(source, size, true, &upper)) return 0;
    #endif
        *answer = square ? nvarray_norm_positive_sum<true>(source, size, upper)
                         : nvarray_norm_positive_sum<false>(source, size, upper);
        return 1;
    #else
        return -1;
    #endif
    }

    #if NVARRAY_MSVC_ARM64
    static inline uint64x2_t nvarray_remainder_ineligible(float64x2_t left, float64x2_t right) {
        const uint64x2_t a = vreinterpretq_u64_f64(left);
        const uint64x2_t b = vreinterpretq_u64_f64(right);
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x0010000000000000));
        const uint64x2_t span = vdupq_n_u64(UINT64_C(0x7fdfffffffffffff));
        const uint64x2_t bad_a = vcgtq_u64(vsubq_u64(vandq_u64(a, magnitude), low), span);
        const uint64x2_t bad_b = vcgtq_u64(vsubq_u64(vandq_u64(b, magnitude), low), span);
        return vorrq_u64(vorrq_u64(bad_a, bad_b), vshrq_n_u64(veorq_u64(a, b), 63));
    }

    __declspec(noinline) static int nvarray_remainder_same_sign(const double *left, const double *right,
                                                                double *target, Py_ssize_t size) {
        if (!nvarray_arm64_libm::default_mode()) return 0;
        uint64x2_t bad = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const uint64x2_t a = nvarray_remainder_ineligible(vld1q_f64(left + i), vld1q_f64(right + i));
            const uint64x2_t b = nvarray_remainder_ineligible(vld1q_f64(left + i + 2), vld1q_f64(right + i + 2));
            bad = vorrq_u64(bad, vorrq_u64(a, b));
            if ((i & 63) == 60 && nvarray_arm64_libm::any(bad)) return 0;
        }
        for (; i < size; ++i)
            bad = vorrq_u64(bad, nvarray_remainder_ineligible(vld1q_dup_f64(left + i), vld1q_dup_f64(right + i)));
        if (nvarray_arm64_libm::any(bad)) return 0;
        // fmod already returns the divisor's sign when both operands have the same sign.
        for (i = 0; i < size; ++i) target[i] = std::fmod(left[i], right[i]);
        return 1;
    }
    #else
    static int nvarray_remainder_same_sign(const double *, const double *, double *, Py_ssize_t) {
        return 0;
    }
    #endif

    #if NVARRAY_ARM64_KERNELS
    struct nvarray_float_pair_order {
        uint64_t first, second;
        Py_ssize_t index;
    };

    static inline bool nvarray_float_order_key(const double *value, uint64_t &key) {
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        uint64_t bits;
        memcpy(&bits, value, sizeof(bits));
        const uint64_t magnitude = bits & (sign - 1);
        if (magnitude > infinity) {
            // Keep signaling NaNs on the original comparator.
            if (!(magnitude & UINT64_C(0x0008000000000000))) return false;
            key = UINT64_MAX;
        } else if (magnitude == 0) {
            key = sign;
        } else {
            if (magnitude < UINT64_C(0x0010000000000000)) return false;
            key = (bits & sign) ? ~bits : (bits ^ sign);
        }
        return true;
    }
    #endif

    static bool nvarray_sort_float_pairs(const double *source, Py_ssize_t row_stride,
                                         Py_ssize_t col_stride, Py_ssize_t rows, int64_t *out) {
    #if NVARRAY_ARM64_KERNELS
        if (!nvarray_arm64_libm::default_mode()) return false;
        std::vector<nvarray_float_pair_order> keys(rows);
        for (Py_ssize_t i = 0; i < rows; ++i) {
            const double *pair = source + i * row_stride;
            if (!nvarray_float_order_key(pair, keys[i].first) ||
                !nvarray_float_order_key(pair + col_stride, keys[i].second)) return false;
            keys[i].index = i;
        }
        // The input position breaks ties in the same order as stable sorting.
        std::sort(keys.begin(), keys.end(), [](const nvarray_float_pair_order &a,
                                               const nvarray_float_pair_order &b) {
            if (a.first != b.first) return a.first < b.first;
            if (a.second != b.second) return a.second < b.second;
            return a.index < b.index;
        });
        for (Py_ssize_t i = 0; i < rows; ++i) out[i] = keys[i].index;
        return true;
    #else
        return false;
    #endif
    }

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template <bool maximum>
    static inline float64x2_t nvarray_norm_extreme_pair(float64x2_t a, float64x2_t b) {
        return maximum ? vmaxq_f64(a, b) : vminq_f64(a, b);
    }

    template <bool maximum>
    static double nvarray_norm_extreme_ordinary(const double *source, Py_ssize_t size) {
        float64x2_t a = vabsq_f64(vld1q_f64(source));
        float64x2_t b = vabsq_f64(vld1q_f64(source + 2));
        float64x2_t c = vabsq_f64(vld1q_f64(source + 4));
        float64x2_t d = vabsq_f64(vld1q_f64(source + 6));
        Py_ssize_t i = 8;
        for (; i <= size - 8; i += 8) {
            a = nvarray_norm_extreme_pair<maximum>(a, vabsq_f64(vld1q_f64(source + i)));
            b = nvarray_norm_extreme_pair<maximum>(b, vabsq_f64(vld1q_f64(source + i + 2)));
            c = nvarray_norm_extreme_pair<maximum>(c, vabsq_f64(vld1q_f64(source + i + 4)));
            d = nvarray_norm_extreme_pair<maximum>(d, vabsq_f64(vld1q_f64(source + i + 6)));
        }
        a = nvarray_norm_extreme_pair<maximum>(nvarray_norm_extreme_pair<maximum>(a, b),
                                               nvarray_norm_extreme_pair<maximum>(c, d));
        for (; i <= size - 2; i += 2)
            a = nvarray_norm_extreme_pair<maximum>(a, vabsq_f64(vld1q_f64(source + i)));
        if (i < size)
            a = nvarray_norm_extreme_pair<maximum>(a, vabsq_f64(vld1q_dup_f64(source + i)));
        return vgetq_lane_f64(nvarray_norm_extreme_pair<maximum>(a, vextq_f64(a, a, 1)), 0);
    }
    #endif

    #if NVARRAY_IEEE_BINARY64
    template <bool maximum>
    static int nvarray_norm_extreme_bits(const double *source, Py_ssize_t size,
                                         double *answer) {
        const double low = 1e-50, high = 1e50;
        uint64_t low_bits, high_bits;
        memcpy(&low_bits, &low, sizeof(low_bits));
        memcpy(&high_bits, &high, sizeof(high_bits));
        uint64_t best = maximum ? 0 : high_bits;
        uint64_t outside = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            outside |= (bits != 0) & (bits - low_bits > high_bits - low_bits);
            best = maximum ? std::max(best, bits) : std::min(best, bits);
        }
        if (outside) return 0;
        memcpy(answer, &best, sizeof(best));
        return 1;
    }
    #endif

    static int nvarray_norm_extreme(const double *source, Py_ssize_t size,
                                    bool maximum, double *answer) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        if (!nvarray_norm_guard_neon(source, size)) return 0;
        *answer = maximum ? nvarray_norm_extreme_ordinary<true>(source, size)
                          : nvarray_norm_extreme_ordinary<false>(source, size);
        return 1;
    #elif NVARRAY_IEEE_BINARY64
        return maximum ? nvarray_norm_extreme_bits<true>(source, size, answer)
                       : nvarray_norm_extreme_bits<false>(source, size, answer);
    #else
        return -1;
    #endif
    }

    #if !NVARRAY_COMMON_KERNELS && defined(__clang__) && defined(__aarch64__) && NVARRAY_IEEE_BINARY64
    template <bool maximum>
    static int nvarray_nan_extreme_bits(const double *source, Py_ssize_t size,
                                        double *answer) {
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        constexpr uint64_t identity = maximum ? 0 : UINT64_MAX;
        uint64_t best = identity, exceptional = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t magnitude = bits & ~sign;
            // Leave subnormals and signaling NaNs to the original float loop.
            exceptional |= static_cast<uint64_t>(
                magnitude != 0 && magnitude < UINT64_C(0x0010000000000000)) |
                static_cast<uint64_t>(magnitude - (infinity + 1) < UINT64_C(0x0007ffffffffffff));
            if (magnitude == 0) bits = 0;
            const uint64_t key = bits ^ (sign | (uint64_t{0} - (bits >> 63)));
            const uint64_t candidate = magnitude <= infinity ? key : identity;
            best = maximum ? std::max(best, candidate) : std::min(best, candidate);
        }
        if (exceptional) return -1;
        if (best == identity) return 0;
        if (best == sign) {
            // The scalar comparison retains the sign of the first zero.
            for (Py_ssize_t i = 0; i < size; ++i) {
                uint64_t bits;
                memcpy(&bits, source + i, sizeof(bits));
                if ((bits & ~sign) == 0) {
                    memcpy(answer, &bits, sizeof(bits));
                    return 1;
                }
            }
        }
        const uint64_t result = best ^ (best >= sign ? sign : ~uint64_t{0});
        memcpy(answer, &result, sizeof(result));
        return 1;
    }
    #endif

    #if NVARRAY_ARM64_KERNELS && NVARRAY_IEEE_BINARY64
    template<bool maximum>
    static inline float64x2_t nvarray_neon_nan_extreme(float64x2_t a, float64x2_t b) noexcept {
        return maximum ? vmaxnmq_f64(a, b) : vminnmq_f64(a, b);
    }

    template<bool maximum, bool strided>
    #if NVARRAY_MSVC_ARM64
    // Keep the FP operations between the caller's FPSR reads.
    __declspec(noinline)
    #endif
    static bool nvarray_neon_nan_extreme_rows(const double *source, double *target,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step,
            Py_ssize_t column_step) noexcept {
        const auto nan = vdupq_n_f64(NAN);
        const Py_ssize_t step = strided ? column_step : 1;
        const auto load = [step](const double *p) {
            if (strided) return vld1q_lane_f64(p + step, vld1q_dup_f64(p), 1);
            return vld1q_f64(p);
        };
        bool missing = false;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const double *values = source + row * row_step;
            auto a = nan, b = nan, c = nan, d = nan;
            Py_ssize_t col = 0;
            for (; col <= columns - 8; col += 8) {
                a = nvarray_neon_nan_extreme<maximum>(a, load(values + col * step));
                b = nvarray_neon_nan_extreme<maximum>(b, load(values + (col + 2) * step));
                c = nvarray_neon_nan_extreme<maximum>(c, load(values + (col + 4) * step));
                d = nvarray_neon_nan_extreme<maximum>(d, load(values + (col + 6) * step));
            }
            a = nvarray_neon_nan_extreme<maximum>(
                nvarray_neon_nan_extreme<maximum>(a, b), nvarray_neon_nan_extreme<maximum>(c, d));
            for (; col <= columns - 2; col += 2)
                a = nvarray_neon_nan_extreme<maximum>(a, load(values + col * step));
            double best = vgetq_lane_f64(
                nvarray_neon_nan_extreme<maximum>(a, vextq_f64(a, a, 1)), 0);
            if (col < columns) {
                const double value = values[col * step];
                if (!std::isnan(value) &&
                        (std::isnan(best) || (maximum ? value > best : value < best)))
                    best = value;
            }
            if (best == 0) {
                // The ordered scalar reduction retains the first zero's sign.
                for (Py_ssize_t j = 0; j < columns; ++j)
                    if (values[j * step] == 0) {
                        best = values[j * step];
                        break;
                    }
            }
            if (std::isnan(best)) {
                missing = true;
                best = NAN;
            }
            target[row] = best;
        }
        return missing;
    }

    template<bool maximum>
    #if NVARRAY_MSVC_ARM64
    __declspec(noinline)
    #endif
    static bool nvarray_neon_nan_extreme_columns(
        const double *source, double *target, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t row_step
    ) noexcept {
        const auto nan = vdupq_n_f64(NAN);
        bool missing = false;
        Py_ssize_t col = 0;
        for (; columns - col >= 8; col += 8) {
            auto a = nan, b = nan, c = nan, d = nan;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double *values = source + row * row_step + col;
                a = nvarray_neon_nan_extreme<maximum>(a, vld1q_f64(values));
                b = nvarray_neon_nan_extreme<maximum>(b, vld1q_f64(values + 2));
                c = nvarray_neon_nan_extreme<maximum>(c, vld1q_f64(values + 4));
                d = nvarray_neon_nan_extreme<maximum>(d, vld1q_f64(values + 6));
            }
            vst1q_f64(target + col, a);
            vst1q_f64(target + col + 2, b);
            vst1q_f64(target + col + 4, c);
            vst1q_f64(target + col + 6, d);
        }
        for (Py_ssize_t i = 0; i < col; ++i) {
            if (target[i] == 0) {
                // Min/max-number can change the sign of a tied zero.
                for (Py_ssize_t row = 0; row < rows; ++row) {
                    const double value = source[row * row_step + i];
                    if (value == 0) {
                        target[i] = value;
                        break;
                    }
                }
            } else if (std::isnan(target[i])) {
                target[i] = NAN;
                missing = true;
            }
        }
        for (; col < columns; ++col) {
            double best = NAN;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double value = source[row * row_step + col];
                if (!std::isnan(value) &&
                    (std::isnan(best) || (maximum ? value > best : value < best)))
                    best = value;
            }
            target[col] = best;
            missing |= std::isnan(best);
        }
        return missing;
    }
    #endif

    #if NVARRAY_MSVC_ARM64
    static inline uint64_t nvarray_extreme_read_status();
    static inline void nvarray_extreme_restore_status(uint64_t status);
    #endif

    #if NVARRAY_X64_SSE2 && NVARRAY_IEEE_BINARY64
    #if NVARRAY_MSVC_X64
    // Screen in integer registers before the speculative floating-point loop.
    // Signaling NaNs and denormals retain the original scalar flag behavior.
    __declspec(noinline) static bool nvarray_x64_nan_columns_safe(const double *source,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step) noexcept {
        const auto abs_mask = _mm256_set1_epi64x(INT64_MAX);
        const auto infinity = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto quiet = _mm256_set1_epi64x(INT64_C(0x0008000000000000));
        const auto normal = _mm256_set1_epi64x(INT64_C(0x0010000000000000));
        const auto zero = _mm256_setzero_si256();
        for (Py_ssize_t i = 0; i < rows; ++i) {
            const double *row = source + i * row_step;
            auto bad = zero;
            Py_ssize_t j = 0;
            for (; j + 4 <= columns; j += 4) {
                const auto mag = _mm256_and_si256(_mm256_loadu_si256(reinterpret_cast<const __m256i *>(row + j)), abs_mask);
                const auto snan = _mm256_and_si256(_mm256_cmpgt_epi64(mag, infinity),
                    _mm256_cmpeq_epi64(_mm256_and_si256(mag, quiet), zero));
                const auto tiny = _mm256_andnot_si256(_mm256_cmpeq_epi64(mag, zero), _mm256_cmpgt_epi64(normal, mag));
                bad = _mm256_or_si256(bad, _mm256_or_si256(snan, tiny));
            }
            if (!_mm256_testz_si256(bad, bad)) return false;
            for (; j < columns; ++j) {
                uint64_t bits;
                memcpy(&bits, row + j, sizeof(bits));
                const uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
                if ((mag && mag < UINT64_C(0x0010000000000000)) ||
                    (mag > UINT64_C(0x7ff0000000000000) && !(mag & UINT64_C(0x0008000000000000)))) return false;
            }
        }
        return true;
    }
    #endif
    template<bool maximum>
    static inline __m128d nvarray_x64_nan_extreme(
        __m128d best, __m128d values, __m128d identity
    ) noexcept {
        const auto ordered = _mm_cmpord_pd(values, values);
        values = _mm_or_pd(_mm_and_pd(ordered, values), _mm_andnot_pd(ordered, identity));
        // SSE2 selects the second operand on a tie, including signed zeros.
        return maximum ? _mm_max_pd(values, best) : _mm_min_pd(values, best);
    }

    template<bool maximum>
    #if NVARRAY_MSVC_X64
    __declspec(noinline)
    #endif
    static bool nvarray_x64_nan_extreme_columns(
        const double *source, double *target, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t row_step
    ) noexcept {
        const double neutral = maximum ? -INFINITY : INFINITY;
        const auto identity = _mm_set1_pd(neutral);
        bool missing = false;
        Py_ssize_t col = 0;
        for (; columns - col >= 8; col += 8) {
            auto a = identity, b = identity, c = identity, d = identity;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double *values = source + row * row_step + col;
                a = nvarray_x64_nan_extreme<maximum>(a, _mm_loadu_pd(values), identity);
                b = nvarray_x64_nan_extreme<maximum>(b, _mm_loadu_pd(values + 2), identity);
                c = nvarray_x64_nan_extreme<maximum>(c, _mm_loadu_pd(values + 4), identity);
                d = nvarray_x64_nan_extreme<maximum>(d, _mm_loadu_pd(values + 6), identity);
            }
            _mm_storeu_pd(target + col, a);
            _mm_storeu_pd(target + col + 2, b);
            _mm_storeu_pd(target + col + 4, c);
            _mm_storeu_pd(target + col + 6, d);
        }
        for (; col < columns; ++col) {
            double best = neutral;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double value = source[row * row_step + col];
                if (!std::isnan(value) && (maximum ? value > best : value < best)) best = value;
            }
            target[col] = best;
        }
        for (col = 0; col < columns; ++col) {
            if (target[col] != neutral) continue;
            bool found = false;
            for (Py_ssize_t row = 0; row < rows && !found; ++row)
                found = !std::isnan(source[row * row_step + col]);
            if (!found) {
                target[col] = NAN;
                missing = true;
            }
        }
        return missing;
    }
    #endif

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    template<bool maximum, int step>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2"), noinline))
    #endif
    static int nvarray_nan_extreme_rows_avx2(const double *source, double *target,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step) noexcept {
        const double neutral = maximum ? -INFINITY : INFINITY;
        const auto identity = _mm256_set1_pd(neutral);
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto infinity = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto normal = _mm256_set1_epi64x(INT64_C(0x0010000000000000));
        const auto quiet = _mm256_set1_epi64x(INT64_C(0x0008000000000000));
        const auto zero = _mm256_setzero_si256();
        bool missing = false;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const double *values = source + row * row_step;
            __m256d best[4] = {identity, identity, identity, identity};
            auto seen = zero;
            for (Py_ssize_t i = 0; i < columns; i += 16) {
                auto bad = zero;
                for (int lane = 0; lane < 4; ++lane) {
                    const double *p = values + (i + lane * 4) * step;
                    __m256d x;
                    if constexpr (step == 1) x = _mm256_loadu_pd(p);
                    else if constexpr (step == -1) x = _mm256_loadu_pd(p - 3);
                    else x = _mm256_set_pd(p[6], p[4], p[2], p[0]);
                    const auto mag = _mm256_and_si256(_mm256_castpd_si256(x), magnitude);
                    const auto nan = _mm256_cmpgt_epi64(mag, infinity);
                    const auto snan = _mm256_and_si256(nan, _mm256_cmpeq_epi64(_mm256_and_si256(mag, quiet), zero));
                    const auto tiny = _mm256_andnot_si256(_mm256_cmpeq_epi64(mag, zero), _mm256_cmpgt_epi64(normal, mag));
                    bad = _mm256_or_si256(bad, _mm256_or_si256(snan, tiny));
                    const auto excluded = _mm256_or_si256(nan, tiny);
                    seen = _mm256_or_si256(seen, _mm256_xor_si256(excluded, _mm256_set1_epi64x(-1)));
                    // Mask even the exceptional lanes before any FP comparison.
                    x = _mm256_blendv_pd(x, identity, _mm256_castsi256_pd(excluded));
                    best[lane] = maximum ? _mm256_max_pd(x, best[lane]) : _mm256_min_pd(x, best[lane]);
                }
                if (!_mm256_testz_si256(bad, bad)) return -1;
            }
            if (_mm256_testz_si256(seen, seen)) {
                target[row] = NAN;
                missing = true;
                continue;
            }
            auto a = maximum ? _mm256_max_pd(best[0], best[1]) : _mm256_min_pd(best[0], best[1]);
            auto b = maximum ? _mm256_max_pd(best[2], best[3]) : _mm256_min_pd(best[2], best[3]);
            a = maximum ? _mm256_max_pd(a, b) : _mm256_min_pd(a, b);
            auto pair = maximum ? _mm_max_pd(_mm256_castpd256_pd128(a), _mm256_extractf128_pd(a, 1))
                                : _mm_min_pd(_mm256_castpd256_pd128(a), _mm256_extractf128_pd(a, 1));
            const auto other = _mm_unpackhi_pd(pair, pair);
            double result = _mm_cvtsd_f64(maximum ? _mm_max_sd(pair, other) : _mm_min_sd(pair, other));
            // Signed-zero ties retain the first value in logical row order.
            if (result == 0.0) {
                for (Py_ssize_t i = 0; i < columns; ++i) {
                    uint64_t bits;
                    memcpy(&bits, values + i * step, sizeof(bits));
                    if (!(bits & UINT64_C(0x7fffffffffffffff))) {
                        memcpy(&result, &bits, sizeof(result));
                        break;
                    }
                }
            }
            target[row] = result;
        }
        return missing;
    }
    template<bool maximum>
    static int nvarray_x64_nan_rows_layout(const double *source, double *target,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t step) noexcept {
        if (step == 1) return nvarray_nan_extreme_rows_avx2<maximum, 1>(source, target, rows, columns, row_step);
        if (step == -1) return nvarray_nan_extreme_rows_avx2<maximum, -1>(source, target, rows, columns, row_step);
        if (step == 2) return nvarray_nan_extreme_rows_avx2<maximum, 2>(source, target, rows, columns, row_step);
        return -1;
    }
    #endif

    static int nvarray_nan_extreme_matrix(
        const double *source, double *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t column_step, Py_ssize_t output_step, bool maximum
    ) noexcept {
    #if NVARRAY_ARM64_KERNELS && NVARRAY_IEEE_BINARY64
        const bool across_rows = output_step == 0;
        if ((across_rows ? rows < 8 || columns < 32 : rows < 32 || columns < 8) ||
                !nvarray_arm64_libm::default_mode()) return -1;
    #if NVARRAY_MSVC_ARM64
        constexpr uint64_t invalid = UINT64_C(1);
        const uint64_t before = nvarray_extreme_read_status();
        if (before & invalid) return -1;
    #else
        if (fetestexcept(FE_INVALID)) return -1;
    #endif
        bool missing;
        if (across_rows && column_step == 1) {
            missing = maximum
                ? nvarray_neon_nan_extreme_rows<true, false>(source, target, rows, columns,
                                                            row_step, 1)
                : nvarray_neon_nan_extreme_rows<false, false>(source, target, rows, columns,
                                                             row_step, 1);
        } else if (across_rows) {
            missing = maximum
                ? nvarray_neon_nan_extreme_rows<true, true>(source, target, rows, columns,
                                                           row_step, column_step)
                : nvarray_neon_nan_extreme_rows<false, true>(source, target, rows, columns,
                                                            row_step, column_step);
        } else {
            if (output_step < 0) source -= columns - 1;
            missing = maximum
                ? nvarray_neon_nan_extreme_columns<true>(source, target, rows, columns, row_step)
                : nvarray_neon_nan_extreme_columns<false>(source, target, rows, columns, row_step);
            if (output_step < 0) std::reverse(target, target + columns);
        }
        // A signaling NaN invalidates the speculative extrema.
    #if NVARRAY_MSVC_ARM64
        const uint64_t after = nvarray_extreme_read_status();
        if (after & invalid) {
            nvarray_extreme_restore_status(after & ~invalid);
            return -1;
        }
    #else
        if (fetestexcept(FE_INVALID)) {
            feclearexcept(FE_INVALID);
            return -1;
        }
    #endif
        return missing;
    #elif NVARRAY_X64_SSE2 && NVARRAY_IEEE_BINARY64
        const unsigned before = _mm_getcsr();
        if ((before & (_MM_MASK_MASK | UINT32_C(0x8041))) != _MM_MASK_MASK) return -1;
        if (output_step == 0) {
    #if defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__)
            if (rows < 8 || columns < 32 || columns % 16 || !nvarray_avx2_supported()) return -1;
            return maximum ? nvarray_x64_nan_rows_layout<true>(source, target, rows, columns, row_step, column_step)
                           : nvarray_x64_nan_rows_layout<false>(source, target, rows, columns, row_step, column_step);
    #else
            return -1;
    #endif
        }
        if (rows < 32 || columns < 8) return -1;
        if (output_step < 0) source -= columns - 1;
    #if NVARRAY_MSVC_X64
        if (!nvarray_avx2_supported() || !nvarray_x64_nan_columns_safe(source, rows, columns, row_step)) return -1;
    #endif
        const bool missing = maximum
            ? nvarray_x64_nan_extreme_columns<true>(source, target, rows, columns, row_step)
            : nvarray_x64_nan_extreme_columns<false>(source, target, rows, columns, row_step);
        const unsigned after = _mm_getcsr();
        if (after & _MM_EXCEPT_INVALID) {
            _mm_setcsr(after & ~_MM_EXCEPT_INVALID);
            return -1;
        }
        if (output_step < 0) std::reverse(target, target + columns);
        return missing;
    #else
        return -1;
    #endif
    }

    static int nvarray_nan_extreme_contiguous(const double *source, Py_ssize_t size,
                                               bool maximum, double *answer) {
    #if !NVARRAY_COMMON_KERNELS && defined(__clang__) && defined(__aarch64__) && NVARRAY_IEEE_BINARY64
        if (size >= 128)
            return maximum ? nvarray_nan_extreme_bits<true>(source, size, answer)
                           : nvarray_nan_extreme_bits<false>(source, size, answer);
    #endif
        return -1;
    }

    #if defined(__x86_64__) && defined(__GLIBC__) && defined(__GNUC__) && !defined(__clang__)
    // GCC can inline floor with different NaN and inexact behavior from glibc.
    // Use the library entry points for every layout and for vector tails.
    extern "C" double nvarray_libm_floor(double) noexcept __asm__("floor");
    extern "C" double nvarray_libm_ceil(double) noexcept __asm__("ceil");
    extern "C" double nvarray_libm_trunc(double) noexcept __asm__("trunc");
    extern "C" double nvarray_libm_nearbyint(double) noexcept __asm__("nearbyint");
    #else
    #define nvarray_libm_floor floor
    #define nvarray_libm_ceil ceil
    #define nvarray_libm_trunc trunc
    #define nvarray_libm_nearbyint nearbyint
    #endif

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || \
        (defined(__GLIBC__) && (defined(__GNUC__) || defined(__clang__))))
    #define NVARRAY_X64_SSE41_ROUND 1
    #include <smmintrin.h>
    #if defined(_MSC_VER)
    #include <intrin.h>
    #endif
    static bool nvarray_sse41_round_supported() {
    #if defined(_MSC_VER)
        static const bool available = [] {
            int info[4];
            __cpuid(info, 1);
            return (info[2] & (1 << 19)) != 0;
        }();
        return available;
    #else
        return __builtin_cpu_supports("sse4.1") &&
               (_mm_getcsr() & (_MM_MASK_MASK | UINT32_C(0x8040))) == _MM_MASK_MASK;
    #endif
    }

    /* Rounds NaN-free chunks; stops at the first chunk containing a NaN so
       the scalar fallback preserves libm's exception-flag behavior. */
    template <int rounding>
    #if defined(__GNUC__) || defined(__clang__)
    __attribute__((target("sse4.1")))
    #endif
    static Py_ssize_t nvarray_round_loop_sse41(const double *source, double *target,
                                               Py_ssize_t size, Py_ssize_t step) {
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            __m128d a, b;
            if (step == 1) {
                a = _mm_loadu_pd(source + i);
                b = _mm_loadu_pd(source + i + 2);
            } else {
                a = _mm_loadu_pd(source - i - 1);
                b = _mm_loadu_pd(source - i - 3);
                a = _mm_shuffle_pd(a, a, 1);
                b = _mm_shuffle_pd(b, b, 1);
            }
            if (_mm_movemask_pd(_mm_or_pd(_mm_cmpunord_pd(a, a),
                                          _mm_cmpunord_pd(b, b))))
                break;
            _mm_storeu_pd(target + i, _mm_round_pd(a, rounding | _MM_FROUND_NO_EXC));
            _mm_storeu_pd(target + i + 2, _mm_round_pd(b, rounding | _MM_FROUND_NO_EXC));
        }
        return i;
    }
    #if defined(_MSC_VER) && !defined(__clang__)
    // Keep directed-rounding loops independent of the callers' layout.
    template<int rounding>
    __declspec(noinline) static Py_ssize_t nvarray_directed_round_sse41_msvc(
        const double *source, double *target, Py_ssize_t size, Py_ssize_t step
    ) {
        return nvarray_round_loop_sse41<rounding>(source, target, size, step);
    }
    #endif
    #else
    #define NVARRAY_X64_SSE41_ROUND 0
    #endif

    // These library paths perform directed rounding without raising inexact
    // for normal inputs. GCC and Clang on AArch64 already do this in hardware.
    #if NVARRAY_IEEE_BINARY64 && ((defined(__GLIBC__) && defined(__x86_64__)) || \
        defined(_MSC_VER))
    #include <fenv.h>
    #define NVARRAY_COMMON_ROUND_BITS 1
    template<int Step, bool Nearest = false>
    static Py_ssize_t nvarray_round_common(const double *source, double *target,
                                          Py_ssize_t size) noexcept {
        constexpr int block = 64;
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        constexpr unsigned bias = 1023;
        Py_ssize_t i = 0;
        for (; size - i >= block; i += block) {
            const double *values = source + i * Step;
            uint64_t first, last;
            memcpy(&first, values, sizeof(first));
            memcpy(&last, values + (block - 1) * Step, sizeof(last));
            unsigned low = static_cast<unsigned>((first & exponent) >> 52);
            unsigned high = static_cast<unsigned>((last & exponent) >> 52);
            if (low != high && (low >= bias || high >= bias)) break;

            uint64_t any = 0, all = exponent;
            for (int j = 0; j < block; ++j) {
                uint64_t bits;
                memcpy(&bits, values + j * Step, sizeof(bits));
                any |= bits;
                all &= bits;
            }
            low = static_cast<unsigned>((all & exponent) >> 52);
            high = static_cast<unsigned>((any & exponent) >> 52);
            // Leave subnormals, infinities and NaNs to the scalar library.
            if (low == 0 || high == 2047) break;
            if (Nearest && high >= bias) break;
            if (high < bias && (!Nearest || high < bias - 1) && !(any & sign)) {
                memset(target + i, 0, block * sizeof(double));
                continue;
            }
            uint64_t mask = sign;
            if (high >= bias) {
                if (low != high) break;
                if (high >= bias + 52) mask = UINT64_MAX;
                else mask = UINT64_MAX << (bias + 52 - high);
            }
            for (int j = 0; j < block; ++j) {
                uint64_t bits;
                memcpy(&bits, values + j * Step, sizeof(bits));
                if (Nearest) {
                    constexpr uint64_t half = UINT64_C(0x3fe0000000000000);
                    constexpr uint64_t one = UINT64_C(0x3ff0000000000000);
                    // The exact half-way value ties with zero.
                    bits = (bits & sign) | ((bits & ~sign) > half ? one : 0);
                } else {
                    bits &= mask;
                }
                memcpy(target + i + j, &bits, sizeof(bits));
            }
        }
        return i;
    }
    #else
    #define NVARRAY_COMMON_ROUND_BITS 0
    #endif

    static Py_ssize_t nvarray_trunc_neon(const double *source, double *target,
                                         Py_ssize_t size) {
    #if NVARRAY_MSVC_ARM64
        const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
        if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                    UINT64_C(3) << 24 | UINT64_C(3))) return 0;
    #endif
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            vst1q_f64(target + i, vrndq_f64(vld1q_f64(source + i)));
            vst1q_f64(target + i + 2, vrndq_f64(vld1q_f64(source + i + 2)));
            vst1q_f64(target + i + 4, vrndq_f64(vld1q_f64(source + i + 4)));
            vst1q_f64(target + i + 6, vrndq_f64(vld1q_f64(source + i + 6)));
        }
        for (; i <= size - 4; i += 4) {
            vst1q_f64(target + i, vrndq_f64(vld1q_f64(source + i)));
            vst1q_f64(target + i + 2, vrndq_f64(vld1q_f64(source + i + 2)));
        }
        return i;
    #elif NVARRAY_X64_SSE41_ROUND
        if (!nvarray_sse41_round_supported()) return 0;
        return nvarray_round_loop_sse41<_MM_FROUND_TO_ZERO>(source, target, size, 1);
    #elif NVARRAY_COMMON_ROUND_BITS
        return nvarray_round_common<1>(source, target, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE41_ROUND && !defined(_MSC_VER)
    #include <immintrin.h>
    __attribute__((target("avx2")))
    static bool nvarray_trunc_positive_fractions(const double *source, double *target,
                                                 Py_ssize_t size) noexcept {
        const auto low = _mm256_set1_epi32(INT32_C(0x00100000));
        const auto high = _mm256_set1_epi32(INT32_C(0x3fefffff));
        const auto tail = _mm256_castpd_si256(_mm256_loadu_pd(source + size - 4));
        const auto outside_tail = _mm256_or_si256(_mm256_cmpgt_epi32(low, tail),
                                                  _mm256_cmpgt_epi32(tail, high));
        // Only the high 32-bit word of each binary64 lane contains the exponent.
        constexpr int upper_words = 0xaa;
        if (_mm256_movemask_ps(_mm256_castsi256_ps(outside_tail)) & upper_words) return false;
        for (Py_ssize_t i = 0; i < size; i += 16) {
            auto outside = _mm256_setzero_si256();
            for (int j = 0; j < 16; j += 4) {
                const auto words = _mm256_castpd_si256(_mm256_loadu_pd(source + i + j));
                outside = _mm256_or_si256(outside, _mm256_or_si256(
                    _mm256_cmpgt_epi32(low, words), _mm256_cmpgt_epi32(words, high)));
            }
            if (_mm256_movemask_ps(_mm256_castsi256_ps(outside)) & upper_words) return false;
        }
        memset(target, 0, size * sizeof(double));
        return true;
    }
    #endif

    static bool nvarray_trunc_quiet_prefix(const double *source, double *target,
                                         Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_KERNELS
        if (size < 16 || size % 4 || source == target ||
            !nvarray_arm64_libm::default_mode()) return false;
        constexpr uint64_t invalid = 1;
        uint64_t before, after;
    #if NVARRAY_MSVC_ARM64
        before = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
    #endif
        if (before & invalid) return false;
        nvarray_trunc_neon(source, target, size);
    #if NVARRAY_MSVC_ARM64
        after = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
    #endif
        if (!(after & invalid)) return true;
        // The original call emits the invalid warning for a signaling NaN.
        // Restore the state and let it rewrite the disjoint destination.
    #if NVARRAY_MSVC_ARM64
        _WriteStatusReg(ARM64_FPSR, before);
    #else
        __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
    #endif
    #elif NVARRAY_X64_SSE41_ROUND && !defined(_MSC_VER)
        if (128 <= size && size % 16 == 0 && source != target &&
            __builtin_cpu_supports("avx2"))
            return nvarray_trunc_positive_fractions(source, target, size);
    #endif
        return false;
    }

    #if NVARRAY_COMMON_ROUND_BITS
    constexpr int nvarray_directed_round_block = 64;

    template<int Step, bool Floor>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #endif
    static Py_ssize_t nvarray_directed_round_subunit(const double *source,
                                                      double *target, Py_ssize_t size) noexcept {
        constexpr int block_size = nvarray_directed_round_block;
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        constexpr uint64_t one = UINT64_C(0x3ff0000000000000);
        Py_ssize_t i = 0;
        for (; i <= size - block_size; i += block_size) {
            const double *block = source + i * Step;
            uint64_t first;
            memcpy(&first, block, sizeof(first));
            if ((first & ~sign) >= one || !(first & exponent)) break;

            uint64_t combined_or[4] = {};
            uint64_t combined_and[4] = {UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX};
            for (int j = 0; j < block_size; j += 4) {
                for (int lane = 0; lane < 4; ++lane) {
                    uint64_t bits;
                    memcpy(&bits, block + (j + lane) * Step, sizeof(bits));
                    combined_or[lane] |= bits;
                    combined_and[lane] &= bits;
                }
            }
            const uint64_t any = combined_or[0] | combined_or[1] | combined_or[2] | combined_or[3];
            const uint64_t all = combined_and[0] & combined_and[1] &
                                 combined_and[2] & combined_and[3];
            if ((any & exponent) >= one || !(all & exponent)) {
                // An inconclusive combined exponent can still describe
                // ordinary fractions from different exponent ranges.
                unsigned special = 0;
                for (int j = 0; j < block_size; ++j) {
                    uint64_t bits;
                    memcpy(&bits, block + j * Step, sizeof(bits));
                    const uint64_t e = bits & exponent;
                    special |= e == 0 || e >= one;
                }
                if (special) break;
            }
            if (!(any & sign)) {
                if (Floor) memset(target + i, 0, block_size * sizeof(double));
                else std::fill_n(target + i, block_size, 1.0);
            } else if (all & sign) {
                std::fill_n(target + i, block_size, Floor ? -1.0 : -0.0);
            } else {
                for (int j = 0; j < block_size; ++j) {
                    uint64_t bits;
                    memcpy(&bits, block + j * Step, sizeof(bits));
                    const uint64_t direction = (bits >> 63) ^ !Floor;
                    const uint64_t result = (bits & sign) | ((uint64_t{0} - direction) & one);
                    memcpy(target + i + j, &result, sizeof(result));
                }
            }
        }
        return i;
    }
    #endif

    #if NVARRAY_COMMON_ROUND_BITS
    static inline bool nvarray_directed_round_starts_subunit(const double *source) noexcept {
        uint64_t first;
        memcpy(&first, source, sizeof(first));
        const uint64_t exponent = first & UINT64_C(0x7ff0000000000000);
        return exponent != 0 && exponent < UINT64_C(0x3ff0000000000000);
    }
    #endif

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template<int Op, int Step>
    static inline float64x2_t nvarray_directed_round_pair(const double *source, Py_ssize_t i) {
        float64x2_t values;
        if (Step == 1) {
            values = vld1q_f64(source + i);
        } else {
            values = vld1q_f64(source - i - 1);
            values = vextq_f64(values, values, 1);
        }
        if (Op == 6) return vrndmq_f64(values);
        if (Op == 7) return vrndpq_f64(values);
        return vrndq_f64(values);
    }

    template<int Op, int Step>
    static Py_ssize_t nvarray_directed_round_loop(const double *source, double *target,
                                                 Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const auto a = nvarray_directed_round_pair<Op, Step>(source, i);
            const auto b = nvarray_directed_round_pair<Op, Step>(source, i + 2);
            const auto c = nvarray_directed_round_pair<Op, Step>(source, i + 4);
            const auto d = nvarray_directed_round_pair<Op, Step>(source, i + 6);
            vst1q_f64(target + i, a);
            vst1q_f64(target + i + 2, b);
            vst1q_f64(target + i + 4, c);
            vst1q_f64(target + i + 6, d);
        }
        if (size - i >= 4) {
            const auto a = nvarray_directed_round_pair<Op, Step>(source, i);
            const auto b = nvarray_directed_round_pair<Op, Step>(source, i + 2);
            vst1q_f64(target + i, a);
            vst1q_f64(target + i + 2, b);
            i += 4;
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_directed_round_neon(const double *source, double *target,
                                                  Py_ssize_t size, Py_ssize_t step,
                                                  int op) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_MSVC_ARM64 || \
        (NVARRAY_ARM_NEON && \
         (defined(__GNUC__) || defined(__clang__))))
        uint64_t fpcr;
    #if NVARRAY_MSVC_ARM64
        fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
    #else
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
    #endif
        if ((step != 1 && step != -1) ||
            (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                     UINT64_C(3) << 24 | UINT64_C(3)))) return 0;
        if (step == 1) {
            if (op == 6) return nvarray_directed_round_loop<6, 1>(source, target, size);
            if (op == 7) return nvarray_directed_round_loop<7, 1>(source, target, size);
            return nvarray_directed_round_loop<10, 1>(source, target, size);
        }
        if (op == 6) return nvarray_directed_round_loop<6, -1>(source, target, size);
        if (op == 7) return nvarray_directed_round_loop<7, -1>(source, target, size);
        return nvarray_directed_round_loop<10, -1>(source, target, size);
    #elif NVARRAY_X64_SSE41_ROUND
        if ((step != 1 && step != -1) || !nvarray_sse41_round_supported()) return 0;
    #if defined(_MSC_VER) && !defined(__clang__)
        if (op == 6)
            return nvarray_directed_round_sse41_msvc<_MM_FROUND_TO_NEG_INF>(source, target, size, step);
        if (op == 7)
            return nvarray_directed_round_sse41_msvc<_MM_FROUND_TO_POS_INF>(source, target, size, step);
    #else
        if (op == 6)
            return nvarray_round_loop_sse41<_MM_FROUND_TO_NEG_INF>(source, target, size, step);
        if (op == 7)
            return nvarray_round_loop_sse41<_MM_FROUND_TO_POS_INF>(source, target, size, step);
    #endif
        return nvarray_round_loop_sse41<_MM_FROUND_TO_ZERO>(source, target, size, step);
    #elif NVARRAY_COMMON_ROUND_BITS
        if (op == 10 && step == -1) return nvarray_round_common<-1>(source, target, size);
        if (size < nvarray_directed_round_block || !nvarray_directed_round_starts_subunit(source))
            return 0;
        if (step == 1) {
            if (op == 6) return nvarray_directed_round_subunit<1, true>(source, target, size);
            if (op == 7) return nvarray_directed_round_subunit<1, false>(source, target, size);
        } else if (step == -1) {
            if (op == 6) return nvarray_directed_round_subunit<-1, true>(source, target, size);
            if (op == 7) return nvarray_directed_round_subunit<-1, false>(source, target, size);
        }
        return 0;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__))
    template<bool CheckedShort = false>
    static int nvarray_vector_trig_zeros(
        const double *source, double *target, Py_ssize_t size,
        __typeof__(&_ZGVnN2v_tan) fn, double (*scalar_fn)(double), uint64_t high_bits);
    #endif

    static int nvarray_cached_scalar_libm(const double *source, double *target,
                                          Py_ssize_t size, Py_ssize_t step, int op);
    #if NVARRAY_MSVC_X64
    static int nvarray_repeated_scalar_trig(const double *source, double *target,
                                             Py_ssize_t size, Py_ssize_t step, int op);
    template<bool Power>
    static int nvarray_ucrt_periodic_binary(const double *left, const double *right,
                                            double *target, Py_ssize_t size);
    #endif

    #if !NVARRAY_COMMON_KERNELS
    static Py_ssize_t nvarray_candidate_period(const void *values, Py_ssize_t size,
                                               Py_ssize_t limit, Py_ssize_t suffix = 2);
    #endif

    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
    static void nvarray_repeat_double_period(double *target, Py_ssize_t size,
                                             Py_ssize_t period) noexcept;

    static bool nvarray_libm_log_range(const double *source, Py_ssize_t size) noexcept {
        constexpr uint64_t low = UINT64_C(0x3f50000000000000);
        constexpr uint64_t high = UINT64_C(0x4090000000000000);
        const uint64x2_t lower = vdupq_n_u64(low);
        const uint64x2_t span = vdupq_n_u64(high - low);
        uint64x2_t outside = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const auto bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                outside = vorrq_u64(outside, vcgtq_u64(vsubq_u64(bits, lower), span));
            }
            if ((i & 63) == 56 && nvarray_arm64_libm::any(outside)) return false;
        }
        if (nvarray_arm64_libm::any(outside)) return false;
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if (bits - low > high - low) return false;
        }
        return true;
    }

    static int nvarray_libm_asin_range(const double *source, Py_ssize_t size) noexcept {
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t high = UINT64_C(0x3fefae147ae147ae);
        const auto mask = vdupq_n_u64(magnitude);
        const auto upper = vdupq_n_u64(high);
        const auto zero = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            auto above = zero, zeros = zero;
            for (int j = 0; j < 8; j += 2) {
                const auto values = vandq_u64(mask, vreinterpretq_u64_f64(vld1q_f64(source + i + j)));
                above = vorrq_u64(above, vcgtq_u64(values, upper));
                zeros = vorrq_u64(zeros, vceqq_u64(values, zero));
            }
            if (nvarray_arm64_libm::any(above)) return -1;
            if (nvarray_arm64_libm::any(zeros)) return 0;
        }
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t value = bits & magnitude;
            if (value > high) return -1;
            if (!value) return 0;
        }
        return 1;
    }

    template<bool PositiveNormal>
    static bool nvarray_libm_nonzero_range(const double *source, Py_ssize_t size) noexcept {
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        constexpr uint64_t high = UINT64_C(0x4090000000000000);
        constexpr uint64_t upper_mask = PositiveNormal ? UINT64_MAX : magnitude;
        constexpr uint64_t shared_mask = PositiveNormal ? exponent : magnitude;
        constexpr uint64_t low = PositiveNormal ? UINT64_C(0x0010000000000000) : 1;
        constexpr Py_ssize_t block = 128;
        uint64_t first, last;
        memcpy(&first, source, sizeof(first));
        memcpy(&last, source + size - 1, sizeof(last));
        if ((first & upper_mask) - low > high - low ||
            (last & upper_mask) - low > high - low) return false;
        Py_ssize_t i = 0;
        for (; size - i >= block; i += block) {
            uint64x2_t any0 = vdupq_n_u64(0), any1 = any0;
            uint64x2_t all0 = vdupq_n_u64(shared_mask), all1 = all0;
            for (int j = 0; j < block; j += 4) {
                const uint64x2_t a = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                const uint64x2_t b = vreinterpretq_u64_f64(vld1q_f64(source + i + j + 2));
                any0 = vorrq_u64(any0, a);
                any1 = vorrq_u64(any1, b);
                all0 = vandq_u64(all0, a);
                all1 = vandq_u64(all1, b);
            }
            const uint64x2_t any = vorrq_u64(any0, any1);
            const uint64x2_t all = vandq_u64(all0, all1);
            if (((vgetq_lane_u64(any, 0) | vgetq_lane_u64(any, 1)) & upper_mask) > high ||
                !vgetq_lane_u64(all, 0) || !vgetq_lane_u64(all, 1)) return false;
        }
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & upper_mask) - low > high - low) return false;
        }
        return true;
    }
    #endif

    static Py_ssize_t nvarray_vector_libm(const double *source, double *target,
                                          Py_ssize_t size, int op, bool quiet_small = false) {
        if (!nvarray_vector_math_enabled()) return 0;
    #if NVARRAY_SYSTEM_VECTOR_MATH
    #if NVARRAY_DARWIN_ARM64
        if (!nvarray_system_math::overlaps(source, target, size) &&
            (nvarray_arm64_libm::unary<false>(source, target, size, op) ||
             ((op == 6 || op == 8) && nvarray_windows_trig::apply<false>(source, target, size, op == 6 ? 6 : 7)))) return size;
    #endif
        return op >= 0 && op < nvarray_system_math::trig_start &&
               nvarray_system_math::run(source, nullptr, target, size, 1, op) ? size : 0;
    #elif NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64
    #if NVARRAY_MSVC_X64
        if (!nvarray_arm64_libm::default_mode()) return 0;
        if (size >= 512 && nvarray_candidate_period(source, size, size < 2048 ? 64 : 256) &&
            nvarray_cached_scalar_libm(source, target, size, 1, op)) return size;
    #endif
        return (nvarray_arm64_libm::unary<false>(source, target, size, op) ||
                ((op == 6 || op == 8) &&
                 nvarray_windows_trig::apply<false>(source, target, size, op == 6 ? 6 : 7))) ? size : 0;
    #elif NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
        typedef __typeof__(&_ZGVnN2v_tan) vector_fn;
        static vector_fn functions[10] = {};
        static int initialized = 0;
        static const char *names[] = {
            "_ZGVnN2v_log", "_ZGVnN2v_log10", "_ZGVnN2v_log2",
            "_ZGVnN2v_log1p", "_ZGVnN2v_exp", "_ZGVnN2v_expm1",
            "_ZGVnN2v_asin", "_ZGVnN2v_log1p", "_ZGVnN2v_atan",
            "_ZGVnN2v_expm1"
        };
        if (size < 16 || op < 0 || op > 9) return 0;
        const bool exponential = op == 4 || op == 5;
        const bool short_exponential = quiet_small && exponential;
        if (short_exponential) {
            if (size > 96 || size % 2 || !nvarray_arm64_libm::default_mode()) return 0;
        } else if (fegetround() != FE_TONEAREST) return 0;
        if (!initialized) {
            int saved_errno = errno;
            void *handle = dlopen("libmvec.so.1", RTLD_LAZY | RTLD_LOCAL);
            if (handle) {
                for (int j = 0; j < 10; ++j)
                    if (names[j]) functions[j] = reinterpret_cast<vector_fn>(dlsym(handle, names[j]));
            }
            initialized = 1;
            errno = saved_errno;
        }
        if (!functions[op]) return 0;
        const bool repeated_asin = op == 6 && source != target;
        if ((exponential || op == 8 || repeated_asin) && size >= 1024
            && nvarray_arm64_libm::default_mode()) {
            const Py_ssize_t period = nvarray_candidate_period(source, size, 256, exponential ? 32 : 2);
            bool replay = period && !memcmp(source, source + period, (size - period) * sizeof(double));
            if (replay && exponential) {
                constexpr uint64_t low = UINT64_C(0x3f50000000000000);
                constexpr uint64_t high = UINT64_C(0x4040000000000000);
                constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
                for (Py_ssize_t i = 0; i < period; ++i) {
                    uint64_t bits;
                    memcpy(&bits, source + i, sizeof(bits));
                    bits &= magnitude;
                    if (bits && bits - low > high - low) {
                        replay = false;
                        break;
                    }
                }
            }
            if (replay) {
                // An even multiple preserves vector pairs and the scalar
                // evaluation of pairs containing a signed zero.
                Py_ssize_t block = period * (1 + (period & 1));
                if (block < 16) block *= (16 + block - 1) / block;
                if (!nvarray_vector_libm(source, target, block, op)) return 0;
                const Py_ssize_t vector_size = size - (size & 1);
                nvarray_repeat_double_period(target, vector_size, block);
                return vector_size;
            }
        }
        if (quiet_small && op == 6) {
            // Preserve scalar evaluation for both values in a pair with a zero.
            if (size % 2) return 0;
            constexpr uint64_t high = UINT64_C(0x3fefae147ae147ae);
            const auto last = nvarray_arm64_libm::magnitude(vld1q_f64(source + size - 2));
            if (nvarray_arm64_libm::any(vcgtq_u64(last, vdupq_n_u64(high)))) return 0;
            return nvarray_vector_trig_zeros(
                source, target, size, functions[op], static_cast<double (*)(double)>(asin),
                high) ? size : 0;
        }
        if (short_exponential) {
            constexpr uint64_t low = UINT64_C(0x3f50000000000000);
            constexpr uint64_t high = UINT64_C(0x4040000000000000);
            const auto zero = vdupq_n_u64(0);
            const auto smallest = vdupq_n_u64(low);
            const auto span = vdupq_n_u64(high - low);
            const auto invalid = [=](uint64x2_t values, uint64x2_t zeros) {
                return vbicq_u64(vcgtq_u64(vsubq_u64(values, smallest), span), zeros);
            };
            const auto first = nvarray_arm64_libm::magnitude(vld1q_f64(source));
            const auto last = nvarray_arm64_libm::magnitude(vld1q_f64(source + size - 2));
            if (nvarray_arm64_libm::any(vorrq_u64(invalid(first, vceqq_u64(first, zero)),
                                                  invalid(last, vceqq_u64(last, zero))))) return 0;
            uint64_t scalar_pairs = 0;
            auto outside = zero;
            for (Py_ssize_t i = 0; i < size; i += 2) {
                const auto values = nvarray_arm64_libm::magnitude(vld1q_f64(source + i));
                const auto zeros = vceqq_u64(values, zero);
                outside = vorrq_u64(outside, invalid(values, zeros));
                scalar_pairs |= uint64_t(nvarray_arm64_libm::any(zeros)) << (i / 2);
            }
            if (nvarray_arm64_libm::any(outside)) return 0;
            const vector_fn kernel = functions[op];
            const auto scalar = op == 4 ? static_cast<double (*)(double)>(exp)
                                        : static_cast<double (*)(double)>(expm1);
            for (Py_ssize_t i = 0; i < size;) {
                if (size - i >= 8 && !(scalar_pairs & 15)) {
                    vst1q_f64(target + i, kernel(vld1q_f64(source + i)));
                    vst1q_f64(target + i + 2, kernel(vld1q_f64(source + i + 2)));
                    vst1q_f64(target + i + 4, kernel(vld1q_f64(source + i + 4)));
                    vst1q_f64(target + i + 6, kernel(vld1q_f64(source + i + 6)));
                    i += 8;
                    scalar_pairs >>= 4;
                } else {
                    if (scalar_pairs & 1) {
                        target[i] = scalar(source[i]);
                        target[i + 1] = scalar(source[i + 1]);
                    } else {
                        vst1q_f64(target + i, kernel(vld1q_f64(source + i)));
                    }
                    i += 2;
                    scalar_pairs >>= 1;
                }
            }
            return size;
        }
        if (quiet_small && op == 3) {
            // This bounded domain keeps the original scalar-pair choice
            // and raises no exceptions that require a Python warning.
            constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
            constexpr uint64_t low = UINT64_C(0x3ef0000000000000);
            constexpr uint64_t high = UINT64_C(0x3fec000000000000);
            constexpr uint64_t negative_half = UINT64_C(0xbfe0000000000000);
            if (size > 96 || size % 2 || !nvarray_arm64_libm::default_mode()) return 0;
            const auto zero = vdupq_n_u64(0);
            const auto mask = vdupq_n_u64(magnitude);
            const auto smallest = vdupq_n_u64(low);
            const auto span = vdupq_n_u64(high - low);
            const auto split = vdupq_n_u64(negative_half);
            const auto invalid = [=](uint64x2_t values, uint64x2_t zeros) {
                return vbicq_u64(vcgtq_u64(vsubq_u64(values, smallest), span), zeros);
            };
            const auto last = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(source + size - 2)), mask);
            if (nvarray_arm64_libm::any(invalid(last, vceqq_u64(last, zero)))) return 0;
            uint64_t scalar_pairs = 0;
            auto outside = zero;
            for (Py_ssize_t i = 0; i < size; i += 2) {
                const auto bits = vreinterpretq_u64_f64(vld1q_f64(source + i));
                const auto values = vandq_u64(bits, mask);
                const auto zeros = vceqq_u64(values, zero);
                outside = vorrq_u64(outside, invalid(values, zeros));
                const auto scalar = vorrq_u64(zeros, vcgtq_u64(bits, split));
                scalar_pairs |= uint64_t(nvarray_arm64_libm::any(scalar)) << (i / 2);
            }
            if (nvarray_arm64_libm::any(outside)) return 0;
            const vector_fn kernel = functions[op];
            for (Py_ssize_t i = 0; i < size; i += 2, scalar_pairs >>= 1) {
                if (scalar_pairs & 1) {
                    target[i] = log1p(source[i]);
                    target[i + 1] = log1p(source[i + 1]);
                } else {
                    vst1q_f64(target + i, kernel(vld1q_f64(source + i)));
                }
            }
            return size;
        }
        bool vector_screened = false;
        bool scalar_special_pairs = false;
    #if defined(__GNUC__) || defined(__clang__)
        if (op <= 2 && nvarray_arm64_libm::default_mode()) {
            if (!nvarray_libm_log_range(source, size)) return 0;
            vector_screened = true;
        }
        if (op == 3 && size >= 128 && nvarray_arm64_libm::default_mode())
            vector_screened = nvarray_libm_nonzero_range<true>(source, size);
        if ((op == 3 || op == 4 || op == 5) && !vector_screened) {
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            if (!(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                          UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)))) {
                const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
                const uint64x2_t normal = vdupq_n_u64(UINT64_C(0x0010000000000000));
                const uint64x2_t zero = vdupq_n_u64(0);
                const uint64x2_t positive_high = vdupq_n_u64(
                    op == 3 ? UINT64_C(0x4090000000000000) : UINT64_C(0x4040000000000000));
                const uint64x2_t negative_high = vdupq_n_u64(
                    op == 3 ? UINT64_C(0x3fefffffffffffff) : UINT64_C(0x4040000000000000));
                const uint64x2_t negative_vector_high = vdupq_n_u64(UINT64_C(0x3fe0000000000000));
                uint64x2_t special = zero;
                Py_ssize_t i = 0;
                bool fallback = false;
                for (; i <= size - 8; i += 8) {
                    uint64x2_t bad = zero, subnormal = zero;
                    for (int j = 0; j < 8; j += 2) {
                        uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                        uint64x2_t abs_bits = vandq_u64(bits, magnitude);
                        uint64x2_t sign = vreinterpretq_u64_s64(
                            vshrq_n_s64(vreinterpretq_s64_u64(bits), 63));
                        uint64x2_t high = vbslq_u64(sign, negative_high, positive_high);
                        uint64x2_t is_zero = vceqq_u64(abs_bits, zero);
                        special = vorrq_u64(special, is_zero);
                        if (op == 3)
                            special = vorrq_u64(special, vandq_u64(
                                sign, vcgtq_u64(abs_bits, negative_vector_high)));
                        bad = vorrq_u64(bad, vcgtq_u64(abs_bits, high));
                        subnormal = vorrq_u64(subnormal, vandq_u64(
                            vcltq_u64(abs_bits, normal), vcgtq_u64(abs_bits, zero)));
                    }
                    if (vgetq_lane_u64(subnormal, 0) | vgetq_lane_u64(subnormal, 1)) {
                        fallback = true;
                        break;
                    }
                    if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
                }
                for (; !fallback && i < size; ++i) {
                    uint64_t bits;
                    memcpy(&bits, source + i, sizeof(bits));
                    uint64_t abs_bits = bits & UINT64_C(0x7fffffffffffffff);
                    uint64_t high = op == 3
                        ? (bits >> 63 ? UINT64_C(0x3fefffffffffffff) : UINT64_C(0x4090000000000000))
                        : UINT64_C(0x4040000000000000);
                    if (abs_bits && abs_bits < UINT64_C(0x0010000000000000)) {
                        fallback = true;
                        break;
                    }
                    if (abs_bits > high) return 0;
                    if (!abs_bits || (op == 3 && bits >> 63 &&
                            abs_bits > UINT64_C(0x3fe0000000000000)))
                        scalar_special_pairs = true;
                }
                scalar_special_pairs |= (vgetq_lane_u64(special, 0) |
                                         vgetq_lane_u64(special, 1)) != 0;
                vector_screened = !fallback;
                if (vector_screened && op == 3 && scalar_special_pairs && size >= 2048 &&
                        nvarray_cached_scalar_libm(source, target, size, 1, op))
                    return size;
            }
        }
        if (op == 7 || op == 9) {
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            if (!(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                          UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)))) {
                const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
                const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f1a36e2eb1c432d));
                const uint64x2_t high = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
                const uint64x2_t zero = vdupq_n_u64(0);
                uint64x2_t zeros = zero;
                Py_ssize_t i = 0;
                for (; i <= size - 8; i += 8) {
                    uint64x2_t bad = zero;
                    for (int j = 0; j < 8; j += 2) {
                        uint64x2_t bits = vandq_u64(
                            vreinterpretq_u64_f64(vld1q_f64(source + i + j)), magnitude);
                        zeros = vorrq_u64(zeros, vceqq_u64(bits, zero));
                        bad = vorrq_u64(bad, vorrq_u64(
                            vandq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, zero)),
                            vcgtq_u64(bits, high)));
                    }
                    if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
                }
                for (; i < size; ++i) {
                    uint64_t bits;
                    memcpy(&bits, source + i, sizeof(bits));
                    bits &= UINT64_C(0x7fffffffffffffff);
                    if ((bits && bits < UINT64_C(0x3f1a36e2eb1c432d)) ||
                        bits > UINT64_C(0x3ff0000000000000)) return 0;
                    if (!bits) scalar_special_pairs = true;
                }
                scalar_special_pairs |= (vgetq_lane_u64(zeros, 0) | vgetq_lane_u64(zeros, 1)) != 0;
                if (op == 7 && scalar_special_pairs && size >= 2048 &&
                        nvarray_cached_scalar_libm(source, target, size, 1, op))
                    return size;
                vector_screened = true;
            }
        }
        if (op == 6 && size >= 128 && nvarray_arm64_libm::default_mode()) {
            const int range = nvarray_libm_asin_range(source, size);
            if (range < 0) return 0;
            vector_screened = range > 0;
        }
        if (op == 8 && size >= 128 && nvarray_arm64_libm::default_mode())
            vector_screened = nvarray_libm_nonzero_range<false>(source, size);
        if (op == 8 && !vector_screened) {
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            if (!(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                          UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3)))) {
                const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
                const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f50000000000000));
                const uint64x2_t high = vdupq_n_u64(UINT64_C(0x4090000000000000));
                const uint64x2_t zero = vdupq_n_u64(0);
                uint64x2_t zeros = zero, small = zero;
                Py_ssize_t i = 0;
                for (; i <= size - 8; i += 8) {
                    uint64x2_t bad = zero;
                    for (int j = 0; j < 8; j += 2) {
                        uint64x2_t bits = vandq_u64(
                            vreinterpretq_u64_f64(vld1q_f64(source + i + j)), magnitude);
                        zeros = vorrq_u64(zeros, vceqq_u64(bits, zero));
                        small = vorrq_u64(small, vandq_u64(vcltq_u64(bits, low),
                                                            vcgtq_u64(bits, zero)));
                        bad = vorrq_u64(bad, vcgtq_u64(bits, high));
                    }
                    if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
                }
                bool has_zero = (vgetq_lane_u64(zeros, 0) | vgetq_lane_u64(zeros, 1)) != 0;
                bool has_small = (vgetq_lane_u64(small, 0) | vgetq_lane_u64(small, 1)) != 0;
                for (; i < size; ++i) {
                    uint64_t bits;
                    memcpy(&bits, source + i, sizeof(bits));
                    bits &= UINT64_C(0x7fffffffffffffff);
                    if (bits > UINT64_C(0x4090000000000000)) return 0;
                    has_zero |= bits == 0;
                    has_small |= bits && bits < UINT64_C(0x3f50000000000000);
                }
                if ((has_zero || quiet_small) && has_small) return 0;
                scalar_special_pairs = has_zero;
                vector_screened = true;
            }
        }
    #endif
        // The caller can omit warning-state management only for the bounded path.
        if (quiet_small && !vector_screened) return 0;
        for (Py_ssize_t i = 0; !vector_screened && i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            if (!magnitude) {
            #if defined(__GNUC__) || defined(__clang__)
                if ((op == 6 || op == 8) &&
                    nvarray_vector_trig_zeros(
                        source, target, size, functions[op],
                        op == 6 ? static_cast<double (*)(double)>(asin)
                                : static_cast<double (*)(double)>(atan),
                        op == 6 ? UINT64_C(0x3fefae147ae147ae) : UINT64_C(0x4090000000000000)))
                    return size;
            #endif
                return 0;
            }
            if (magnitude >= UINT64_C(0x7ff0000000000000)) return 0;
            double x = source[i];
            if (op <= 2) {
                if (x < 0.0009765625 || x > 1024.0) return 0;
            } else if (op == 3) {
                if (x < -0.5 || x > 1024.0) return 0;
            } else if (op == 4 || op == 5) {
                if (x < -32.0 || x > 32.0) return 0;
            } else if (op == 6) {
                if (x < -0.99 || x > 0.99) return 0;
            } else if (op == 7 || op == 9) {
                if (fabs(x) < 0.0001 || fabs(x) > 1.0) return 0;
            } else if (x < -1024.0 || x > 1024.0) {
                return 0;
            }
        }
        Py_ssize_t i = 0;
        if ((op <= 3 || op == 8 || (op == 6 && vector_screened)) && !scalar_special_pairs) {
            const vector_fn unrolled = functions[op];
            for (; i <= size - 8; i += 8) {
                vst1q_f64(target + i, unrolled(vld1q_f64(source + i)));
                vst1q_f64(target + i + 2, unrolled(vld1q_f64(source + i + 2)));
                vst1q_f64(target + i + 4, unrolled(vld1q_f64(source + i + 4)));
                vst1q_f64(target + i + 6, unrolled(vld1q_f64(source + i + 6)));
            }
            for (; i <= size - 2; i += 2)
                vst1q_f64(target + i, unrolled(vld1q_f64(source + i)));
            return i;
        }
        for (; i <= size - 2; i += 2) {
            float64x2_t input = vld1q_f64(source + i);
            if (scalar_special_pairs) {
                uint64_t a, b;
                memcpy(&a, source + i, sizeof(a));
                memcpy(&b, source + i + 1, sizeof(b));
                if (!(a & UINT64_C(0x7fffffffffffffff)) ||
                    !(b & UINT64_C(0x7fffffffffffffff)) ||
                    (op == 3 && (a > UINT64_C(0xbfe0000000000000) ||
                                 b > UINT64_C(0xbfe0000000000000)))) {
                    if (op == 7) {
                        target[i] = asinh(source[i]);
                        target[i + 1] = asinh(source[i + 1]);
                    } else if (op == 9) {
                        target[i] = sinh(source[i]);
                        target[i + 1] = sinh(source[i + 1]);
                    } else if (op == 3) {
                        target[i] = log1p(source[i]);
                        target[i + 1] = log1p(source[i + 1]);
                    } else if (op == 4) {
                        target[i] = exp(source[i]);
                        target[i + 1] = exp(source[i + 1]);
                    } else if (op == 8) {
                        target[i] = atan(source[i]);
                        target[i + 1] = atan(source[i + 1]);
                    } else {
                        target[i] = expm1(source[i]);
                        target[i + 1] = expm1(source[i + 1]);
                    }
                    continue;
                }
            }
            float64x2_t result;
            if (op == 7 || op == 9) {
                float64x2_t x = vabsq_f64(input);
                float64x2_t one = vdupq_n_f64(1.0);
                if (op == 7) {
                    float64x2_t square = vmulq_f64(x, x);
                    float64x2_t root = vsqrtq_f64(vaddq_f64(one, square));
                    result = functions[op](vaddq_f64(x, vdivq_f64(square, vaddq_f64(one, root))));
                } else {
                    float64x2_t t = functions[op](x);
                    result = vmulq_n_f64(vaddq_f64(t, vdivq_f64(t, vaddq_f64(one, t))), 0.5);
                }
                uint64x2_t sign = vandq_u64(vreinterpretq_u64_f64(input),
                                             vdupq_n_u64(UINT64_C(0x8000000000000000)));
                result = vreinterpretq_f64_u64(vorrq_u64(vreinterpretq_u64_f64(result), sign));
            } else {
                result = functions[op](input);
            }
            vst1q_f64(target + i, result);
        }
        return i;
    #else
        return 0;
    #endif
    }

    static bool nvarray_glibc_libm_small(const double *source, double *target,
                                        Py_ssize_t size, int op) {
    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
        return nvarray_vector_libm(source, target, size, op, true) != 0;
    #else
        return false;
    #endif
    }

    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__))
    template<bool CheckedShort>
    static int nvarray_vector_trig_zeros(
            const double *source, double *target, Py_ssize_t size,
            __typeof__(&_ZGVnN2v_tan) fn, double (*scalar_fn)(double), uint64_t high_bits) {
        if (!CheckedShort) {
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                        UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3))) return 0;
        }
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f50000000000000));
        const uint64x2_t high = vdupq_n_u64(high_bits);
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t bad = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64x2_t bits = vandq_u64(
                vreinterpretq_u64_f64(vld1q_f64(source + i)), magnitude);
            uint64x2_t too_small = vandq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, zero));
            bad = vorrq_u64(bad, vorrq_u64(too_small, vcgtq_u64(bits, high)));
            if (!CheckedShort && (i & 127) == 126 &&
                (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1))) return 0;
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
        if (i < size) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if ((bits && bits < UINT64_C(0x3f50000000000000)) || bits > high_bits)
                return 0;
        }
        for (i = 0; i <= size - 2; i += 2) {
            uint64_t a, b;
            memcpy(&a, source + i, sizeof(a));
            memcpy(&b, source + i + 1, sizeof(b));
            if (!(a & UINT64_C(0x7fffffffffffffff)) ||
                !(b & UINT64_C(0x7fffffffffffffff))) {
                target[i] = scalar_fn(source[i]);
                target[i + 1] = scalar_fn(source[i + 1]);
            } else {
                vst1q_f64(target + i, fn(vld1q_f64(source + i)));
            }
        }
        if (i < size)
            target[i] = scalar_fn(source[i]);
        return 1;
    }
    #endif

    static int nvarray_vector_trig(const double *left, const double *right,
                                   double *target, Py_ssize_t size, int op) {
    #if !NVARRAY_MSVC_X64
        if (!nvarray_vector_math_enabled()) return 0;
    #endif
    #if NVARRAY_SYSTEM_VECTOR_MATH
    #if NVARRAY_DARWIN_ARM64
        // vForce is faster for ordinary tangent inputs. The shared kernel
        // also handles inputs outside the system provider's screened range.
        if (op == 3 && nvarray_system_math::run(left, nullptr, target, size, 1,
                                               nvarray_system_math::trig_start + op - 1)) return 1;
        if (!nvarray_system_math::overlaps(left, target, size) &&
            (!right || !nvarray_system_math::overlaps(right, target, size))) {
            if (op == 5) {
                if (nvarray_windows_trig::apply_atan2(left, right, target, size)) return 1;
            } else if (nvarray_windows_trig::apply<false>(left, target, size, op)) return 1;
        }
        if (op == 3) return 0;
    #endif
        return op >= 1 && op <= 5 && (op != 5 || right) &&
               nvarray_system_math::run(left, right, target, size, 1, nvarray_system_math::trig_start + op - 1);
    #elif NVARRAY_MSVC_ARM64
        if (op == 5) return nvarray_windows_trig::apply_atan2(left, right, target, size);
        return nvarray_windows_trig::apply<false>(left, target, size, op) ||
               (op >= 1 && op <= 4 && nvarray_cached_scalar_libm(left, target, size, 1, op + 9));
    #elif NVARRAY_MSVC_X64
        if (op == 5) {
            if (right && size >= 512 && nvarray_ucrt_periodic_binary<false>(left, right, target, size)) return 1;
            return nvarray_vector_math_enabled() && nvarray_windows_trig::default_mode() &&
                   nvarray_windows_trig::apply_atan2(left, right, target, size);
        }
        if (nvarray_repeated_scalar_trig(left, target, size, 1, op)) return 1;
        return nvarray_vector_math_enabled() && nvarray_windows_trig::default_mode() &&
               nvarray_windows_trig::apply<false>(left, target, size, op);
    #elif NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__))
        typedef __typeof__(&_ZGVnN2v_tan) unary_fn;
        typedef __typeof__(&_ZGVnN2vv_atan2) binary_fn;
        static unary_fn unary[3] = {};
        static binary_fn binary = NULL;
        static int initialized = 0;
        uint64_t fpcr;
        if (size < 16) return 0;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                    UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3))) return 0;
        if (!initialized) {
            int saved_errno = errno;
            void *handle = dlopen("libmvec.so.1", RTLD_LAZY | RTLD_LOCAL);
            if (handle) {
                unary[0] = reinterpret_cast<unary_fn>(dlsym(handle, "_ZGVnN2v_sin"));
                unary[1] = reinterpret_cast<unary_fn>(dlsym(handle, "_ZGVnN2v_cos"));
                unary[2] = reinterpret_cast<unary_fn>(dlsym(handle, "_ZGVnN2v_acos"));
                binary = reinterpret_cast<binary_fn>(dlsym(handle, "_ZGVnN2vv_atan2"));
            }
            initialized = 1;
            errno = saved_errno;
        }
        int index = op == 1 ? 0 : op == 2 ? 1 : 2;
        if (op == 5 ? !binary : !unary[index]) return 0;
        double (*scalar_fn)(double) = op == 1 ? static_cast<double (*)(double)>(sin)
                                    : op == 2 ? static_cast<double (*)(double)>(cos)
                                              : static_cast<double (*)(double)>(acos);
        if ((op == 1 || op == 2) && size >= 1024 && left != target) {
            // Reversed inputs already check for a period before copying.
            const Py_ssize_t period = nvarray_candidate_period(left, size, 256, 32);
            if (period && !memcmp(left, left + period, (size - period) * sizeof(double))) {
                Py_ssize_t block = period * (1 + (period & 1));
                if (block < 16) block *= (16 + block - 1) / block;
                if (nvarray_vector_trig(left, nullptr, target, block, op)) {
                    const Py_ssize_t vector_size = size - (size & 1);
                    nvarray_repeat_double_period(target, vector_size, block);
                    if (vector_size < size) target[vector_size] = scalar_fn(left[vector_size]);
                    return 1;
                }
            }
        }
        const uint64_t high_bits = op == 4 ? UINT64_C(0x3fefae147ae147ae)
                                           : UINT64_C(0x4000000000000000);
        if ((op == 1 || op == 2) && size >= 64 && size <= 96 &&
            nvarray_arm64_libm::default_mode())
            return nvarray_vector_trig_zeros<true>(
                left, target, size, unary[index], scalar_fn, high_bits);
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f50000000000000));
        const uint64x2_t high = vdupq_n_u64(high_bits);
        uint64x2_t bad = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vandq_u64(
                    vreinterpretq_u64_f64(vld1q_f64(left + i + j)), magnitude);
                bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, high)));
                if (op == 5) {
                    bits = vandq_u64(
                        vreinterpretq_u64_f64(vld1q_f64(right + i + j)), magnitude);
                    bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, high)));
                }
            }
            if ((i & 127) == 120 &&
                (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)))
                return op == 5 ? 0 : nvarray_vector_trig_zeros(
                    left, target, size, unary[index], scalar_fn, high_bits);
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1))
            return op == 5 ? 0 : nvarray_vector_trig_zeros(
                left, target, size, unary[index], scalar_fn, high_bits);
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, left + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits < UINT64_C(0x3f50000000000000) || bits > high_bits)
                return op == 5 ? 0 : nvarray_vector_trig_zeros(
                    left, target, size, unary[index], scalar_fn, high_bits);
            if (op == 5) {
                memcpy(&bits, right + i, sizeof(bits));
                bits &= UINT64_C(0x7fffffffffffffff);
                if (bits < UINT64_C(0x3f50000000000000) || bits > high_bits) return 0;
            }
        }
        if (op == 5) {
            for (i = 0; i <= size - 2; i += 2)
                vst1q_f64(target + i, binary(vld1q_f64(left + i), vld1q_f64(right + i)));
            if (i < size) target[i] = atan2(left[i], right[i]);
        } else {
            for (i = 0; i <= size - 2; i += 2)
                vst1q_f64(target + i, unary[index](vld1q_f64(left + i)));
            if (i < size)
                target[i] = op == 1 ? sin(left[i]) : op == 2 ? cos(left[i]) : acos(left[i]);
        }
        return 1;
    #else
        return 0;
    #endif
    }

    static int nvarray_vector_atan2_scalar(const double *source, double value, double *target,
                                           Py_ssize_t size, bool scalar_y) {
    #if NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64
        if (!nvarray_vector_math_enabled()) return 0;
        if (NVARRAY_MSVC_X64 && !nvarray_windows_trig::default_mode()) return 0;
        if (scalar_y) return nvarray_windows_trig::apply_atan2<true, false>(&value, source, target, size);
        return nvarray_windows_trig::apply_atan2<false, true>(source, &value, target, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_LIBMVEC || NVARRAY_AARCH64_GLIBC_239
    static bool nvarray_glibc_hypot_provider() {
    #if NVARRAY_AARCH64_GLIBC_239
        constexpr const char *version = "2.39";
        constexpr double separate = 0x1.0c8f21378c49bp+0;
        constexpr double close = 0x1.df9b3ab882d29p-1;
    #else
        constexpr const char *version = "2.35";
        constexpr double separate = 0x1.0c8f21378c49cp+0;
        constexpr double close = 0x1.df9b3ab882d2ap-1;
    #endif
        if (strcmp(gnu_get_libc_version(), version) != 0) return false;
        const int saved_errno = errno;
        void *libm = dlopen("libm.so.6", RTLD_LAZY | RTLD_LOCAL);
        void *entry = libm ? dlvsym(libm, "hypot", "GLIBC_2.35") : nullptr;
        bool matches = entry && entry == reinterpret_cast<void *>(
            static_cast<double (*)(double, double)>(hypot));
        fenv_t environment;
        if (matches && fegetenv(&environment) == 0) {
            // Confirm which glibc implementation is active in both ranges.
            // Keep the compiler from replacing the provider call with a
            // folded result from its own builtin implementation.
            double (*volatile provider)(double, double) =
                reinterpret_cast<double (*)(double, double)>(entry);
            matches = provider(0x1.e6f02d4adb387p-1, 0x1.c55fedea73b74p-2) == separate
                && provider(0x1.6324d37257c43p-1, 0x1.4253e075ae8f7p-1) == close;
            if (fesetenv(&environment) != 0) matches = false;
        } else {
            matches = false;
        }
        if (libm) dlclose(libm);
        errno = saved_errno;
        return matches;
    }

    #endif

    #if NVARRAY_MSVC_ARM64 || NVARRAY_DARWIN_ARM64 || NVARRAY_AARCH64_GLIBC_239
    static inline uint64x2_t nvarray_hypot_outside(float64x2_t values, uint64x2_t lower,
                                                  uint64x2_t limit) {
        const uint64x2_t magnitude = vshlq_n_u64(vreinterpretq_u64_f64(values), 1);
        return vcgtq_u64(vsubq_u64(magnitude, lower), limit);
    }

    static inline float64x2_t nvarray_hypot_pair(float64x2_t left, float64x2_t right) {
    #if NVARRAY_DARWIN_ARM64
        // libSystem rounds the larger square before fusing the smaller square.
        const auto a = vabsq_f64(left);
        const auto b = vabsq_f64(right);
        const auto larger = vmaxq_f64(a, b);
        const auto smaller = vminq_f64(a, b);
        return vsqrtq_f64(vfmaq_f64(vmulq_f64(larger, larger), smaller, smaller));
    #elif NVARRAY_AARCH64_GLIBC_239
        const auto a = vabsq_f64(left);
        const auto b = vabsq_f64(right);
        const auto larger = vmaxq_f64(a, b);
        const auto smaller = vminq_f64(a, b);
        const auto twice_smaller = vaddq_f64(smaller, smaller);
        const auto close = vcgeq_f64(twice_smaller, larger);
        // For similar magnitudes square the difference. Otherwise square
        // the smaller value directly and avoid evaluating an unused difference.
        const auto difference = vsubq_f64(vbslq_f64(close, larger, smaller), smaller);
        const auto squared = vbslq_f64(close, difference, smaller);
        const auto factor = vbslq_f64(close, twice_smaller, larger);
        return vsqrtq_f64(vfmaq_f64(vmulq_f64(squared, squared), larger, factor));
    #else
        // UCRT rounds the left square before fusing the right square.
        return vsqrtq_f64(vfmaq_f64(vmulq_f64(left, left), right, right));
    #endif
    }

    template<bool ScalarRight>
    static Py_ssize_t nvarray_arm64_hypot_loop(const double *left, const double *right,
                                                double *target, Py_ssize_t size) {
    #if NVARRAY_DARWIN_ARM64 || NVARRAY_AARCH64_GLIBC_239
        // Bound both squares and stay below either provider's exponent cutoff.
        constexpr uint64_t minimum = UINT64_C(1010) << 53;
        constexpr uint64_t span = (UINT64_C(27) << 53) - 1;
    #else
        // Exponents -27 through 27 need no scaling and differ by at most 54.
        constexpr uint64_t minimum = UINT64_C(996) << 53;
        constexpr uint64_t span = (UINT64_C(55) << 53) - 1;
    #endif
        const uint64x2_t lower = vdupq_n_u64(minimum);
        const uint64x2_t limit = vdupq_n_u64(span);
        float64x2_t scalar = vdupq_n_f64(0.0);
        if (ScalarRight) {
            uint64_t bits;
            memcpy(&bits, right, sizeof(bits));
            if ((bits << 1) - minimum > span) return 0;
            scalar = vdupq_n_f64(*right);
        }
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const float64x2_t a0 = vld1q_f64(left + i);
            const float64x2_t a1 = vld1q_f64(left + i + 2);
            const float64x2_t a2 = vld1q_f64(left + i + 4);
            const float64x2_t a3 = vld1q_f64(left + i + 6);
            const float64x2_t b0 = ScalarRight ? scalar : vld1q_f64(right + i);
            const float64x2_t b1 = ScalarRight ? scalar : vld1q_f64(right + i + 2);
            const float64x2_t b2 = ScalarRight ? scalar : vld1q_f64(right + i + 4);
            const float64x2_t b3 = ScalarRight ? scalar : vld1q_f64(right + i + 6);
            uint64x2_t outside = vorrq_u64(
                vorrq_u64(nvarray_hypot_outside(a0, lower, limit), nvarray_hypot_outside(a1, lower, limit)),
                vorrq_u64(nvarray_hypot_outside(a2, lower, limit), nvarray_hypot_outside(a3, lower, limit)));
            if (!ScalarRight) outside = vorrq_u64(outside, vorrq_u64(
                vorrq_u64(nvarray_hypot_outside(b0, lower, limit), nvarray_hypot_outside(b1, lower, limit)),
                vorrq_u64(nvarray_hypot_outside(b2, lower, limit), nvarray_hypot_outside(b3, lower, limit))));
            if (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) break;
            vst1q_f64(target + i, nvarray_hypot_pair(a0, b0));
            vst1q_f64(target + i + 2, nvarray_hypot_pair(a1, b1));
            vst1q_f64(target + i + 4, nvarray_hypot_pair(a2, b2));
            vst1q_f64(target + i + 6, nvarray_hypot_pair(a3, b3));
        }
        return i;
    }
    #endif

    #if NVARRAY_MSVC_X64
    static inline bool nvarray_default_mxcsr(void);

    template<bool ScalarRight>
    static Py_ssize_t nvarray_windows_hypot_x64(const double *left, const double *right,
                                                 double *target, Py_ssize_t size) {
        constexpr int minimum_exponent = 996 << 20;
        constexpr int maximum_exponent = 1050 << 20;
        const auto exponent = _mm_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto minimum = _mm_set1_epi32(minimum_exponent);
        const auto maximum = _mm_set1_epi32(maximum_exponent);
        const auto outside = [exponent, minimum, maximum](__m128d values) {
            const auto field = _mm_and_si128(_mm_castpd_si128(values), exponent);
            return _mm_or_si128(_mm_cmpgt_epi32(minimum, field), _mm_cmpgt_epi32(field, maximum));
        };
        const auto scalar = ScalarRight ? _mm_set1_pd(*right) : _mm_setzero_pd();
        if (ScalarRight && _mm_movemask_pd(_mm_castsi128_pd(outside(scalar)))) return 0;

        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            __m128d a[4], b[4];
            auto invalid = _mm_setzero_si128();
            for (int j = 0; j < 4; ++j) {
                a[j] = _mm_loadu_pd(left + i + 2*j);
                b[j] = ScalarRight ? scalar : _mm_loadu_pd(right + i + 2*j);
                invalid = _mm_or_si128(invalid, outside(a[j]));
                if (!ScalarRight) invalid = _mm_or_si128(invalid, outside(b[j]));
            }
            if (_mm_movemask_pd(_mm_castsi128_pd(invalid))) break;
            for (int j = 0; j < 4; ++j) {
                // UCRT on x64 rounds both squares before adding them.
                const auto squares = _mm_add_pd(_mm_mul_pd(a[j], a[j]), _mm_mul_pd(b[j], b[j]));
                _mm_storeu_pd(target + i + 2*j, _mm_sqrt_pd(squares));
            }
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_LIBMVEC && NVARRAY_IEEE_BINARY64
    template<bool ScalarRight>
    __attribute__((target("avx2,no-fma")))
    static Py_ssize_t nvarray_glibc_hypot_x64(const double *left, const double *right,
                                             double *target, Py_ssize_t size) {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        constexpr int64_t minimum = INT64_C(997) << 52;
        constexpr int64_t maximum = (INT64_C(1050) << 52) - 1;
        const auto lower = _mm256_set1_epi64x(minimum);
        const auto upper = _mm256_set1_epi64x(maximum);
        const auto scalar = ScalarRight ? _mm256_set1_pd(*right) : _mm256_setzero_pd();
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto a = _mm256_and_si256(magnitude, _mm256_castpd_si256(_mm256_loadu_pd(left + i)));
            const auto b = _mm256_and_si256(magnitude, _mm256_castpd_si256(
                ScalarRight ? scalar : _mm256_loadu_pd(right + i)));
            const auto below = _mm256_or_si256(_mm256_cmpgt_epi64(lower, a), _mm256_cmpgt_epi64(lower, b));
            const auto above = _mm256_or_si256(_mm256_cmpgt_epi64(a, upper), _mm256_cmpgt_epi64(b, upper));
            if (_mm256_movemask_pd(_mm256_castsi256_pd(_mm256_or_si256(below, above)))) break;
            const auto x = _mm256_castsi256_pd(a);
            const auto y = _mm256_castsi256_pd(b);
            const auto larger = _mm256_max_pd(x, y);
            const auto smaller = _mm256_min_pd(x, y);
            const auto sum = _mm256_add_pd(_mm256_mul_pd(larger, larger), _mm256_mul_pd(smaller, smaller));
            const auto estimate = _mm256_sqrt_pd(sum);
            const auto twice_smaller = _mm256_add_pd(smaller, smaller);
            const int close = _mm256_movemask_pd(_mm256_cmp_pd(estimate, twice_smaller, _CMP_LE_OQ));
            if (close != 0 && close != 15) {
                for (int lane = 0; lane < 4; ++lane)
                    target[i + lane] = hypot(left[i + lane], right[ScalarRight ? 0 : i + lane]);
                continue;
            }

            // Correct the squared-distance roundoff using the same two
            // bounded cases as the selected non-FMA libm provider.
            const auto delta = _mm256_sub_pd(estimate, close ? smaller : larger);
            const auto twice_delta = _mm256_add_pd(delta, delta);
            __m256d first, second;
            if (close) {
                const auto gap = _mm256_sub_pd(larger, smaller);
                first = _mm256_mul_pd(larger, _mm256_sub_pd(twice_delta, larger));
                second = _mm256_mul_pd(delta, _mm256_sub_pd(delta, _mm256_add_pd(gap, gap)));
            } else {
                first = _mm256_mul_pd(twice_delta, _mm256_sub_pd(larger, twice_smaller));
                const auto four_delta = _mm256_add_pd(twice_delta, twice_delta);
                second = _mm256_add_pd(_mm256_mul_pd(delta, delta),
                    _mm256_mul_pd(smaller, _mm256_sub_pd(four_delta, smaller)));
            }
            const auto correction = _mm256_div_pd(_mm256_add_pd(first, second),
                                                  _mm256_add_pd(estimate, estimate));
            _mm256_storeu_pd(target + i, _mm256_sub_pd(estimate, correction));
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_native_hypot(const double *left, const double *right,
                                           double *target, Py_ssize_t size,
                                           bool scalar_right) {
    #if NVARRAY_MSVC_ARM64 || NVARRAY_DARWIN_ARM64
        if (size >= 16 && nvarray_arm64_libm::default_mode()) {
            return scalar_right
                ? nvarray_arm64_hypot_loop<true>(left, right, target, size)
                : nvarray_arm64_hypot_loop<false>(left, right, target, size);
        }
    #elif NVARRAY_AARCH64_GLIBC_239
        if (size >= 64 && nvarray_arm64_libm::default_mode()) {
            static const bool provider = nvarray_glibc_hypot_provider();
            if (provider) {
                return scalar_right
                    ? nvarray_arm64_hypot_loop<true>(left, right, target, size)
                    : nvarray_arm64_hypot_loop<false>(left, right, target, size);
            }
        }
    #elif NVARRAY_MSVC_X64
        if (size >= 16 && nvarray_default_mxcsr()) {
            return scalar_right
                ? nvarray_windows_hypot_x64<true>(left, right, target, size)
                : nvarray_windows_hypot_x64<false>(left, right, target, size);
        }
    #elif NVARRAY_X64_LIBMVEC && NVARRAY_IEEE_BINARY64
        if (size >= 64 && __builtin_cpu_supports("avx2")
            && nvarray_system_math::default_fp_mode()) {
            static const bool provider = nvarray_glibc_hypot_provider();
            if (provider) {
                return scalar_right
                    ? nvarray_glibc_hypot_x64<true>(left, right, target, size)
                    : nvarray_glibc_hypot_x64<false>(left, right, target, size);
            }
        }
    #endif
        return 0;
    }

    static int nvarray_vector_tan(const double *source, double *target, Py_ssize_t size) {
    #if NVARRAY_SYSTEM_VECTOR_MATH || NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64
        return nvarray_vector_trig(source, nullptr, target, size, 3);
    #elif NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
        if (!nvarray_vector_math_enabled()) return 0;
        typedef __typeof__(&_ZGVnN2v_tan) vector_tan_fn;
        static vector_tan_fn vector_tan = NULL;
        static int initialized = 0;
        if (size < 16 || fegetround() != FE_TONEAREST) return 0;
        if (!initialized) {
            int saved_errno = errno;
            void *handle = dlopen("libmvec.so.1", RTLD_LAZY | RTLD_LOCAL);
            if (handle) {
                vector_tan = reinterpret_cast<vector_tan_fn>(dlsym(handle, "_ZGVnN2v_tan"));
                if (!vector_tan) dlclose(handle);
            }
            initialized = 1;
            errno = saved_errno;
        }
        if (!vector_tan) return 0;
        if (size >= 64 && size <= 96 && nvarray_arm64_libm::default_mode())
            return nvarray_vector_trig_zeros<true>(
                source, target, size, vector_tan, tan, UINT64_C(0x3ff0000000000000));
        if (size >= 1024 && nvarray_arm64_libm::default_mode()) {
            const Py_ssize_t period = nvarray_candidate_period(source, size, 256, 32);
            if (period && !memcmp(source, source + period, (size - period) * sizeof(double))) {
                // The vector pairs and any scalar zero pairs must repeat together.
                Py_ssize_t block = period * (1 + (period & 1));
                if (block < 16) block *= (16 + block - 1) / block;
                if (nvarray_vector_tan(source, target, block)) {
                    const Py_ssize_t vector_size = size - (size & 1);
                    nvarray_repeat_double_period(target, vector_size, block);
                    if (vector_size < size) target[vector_size] = tan(source[vector_size]);
                    return 1;
                }
            }
        }
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f50000000000000));
        const uint64x2_t high = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
        uint64x2_t bad = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vandq_u64(
                    vreinterpretq_u64_f64(vld1q_f64(source + i + j)), magnitude);
                bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, high)));
            }
            if ((i & 127) == 120 &&
                (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1))) {
            #if defined(__GNUC__) || defined(__clang__)
                return nvarray_vector_trig_zeros(
                    source, target, size, vector_tan, tan, UINT64_C(0x3ff0000000000000));
            #else
                return 0;
            #endif
            }
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) {
        #if defined(__GNUC__) || defined(__clang__)
            return nvarray_vector_trig_zeros(
                source, target, size, vector_tan, tan, UINT64_C(0x3ff0000000000000));
        #else
            return 0;
        #endif
        }
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits < UINT64_C(0x3f50000000000000) ||
                    bits > UINT64_C(0x3ff0000000000000)) {
            #if defined(__GNUC__) || defined(__clang__)
                return nvarray_vector_trig_zeros(
                    source, target, size, vector_tan, tan, UINT64_C(0x3ff0000000000000));
            #else
                return 0;
            #endif
            }
        }
        for (i = 0; i <= size - 2; i += 2)
            vst1q_f64(target + i, vector_tan(vld1q_f64(source + i)));
        if (i < size) target[i] = tan(source[i]);
        return 1;
    #else
        return 0;
    #endif
    }

    #if !NVARRAY_SYSTEM_VECTOR_MATH && !NVARRAY_MSVC_ARM64
    static int nvarray_copy_reversed_for_vector(const double *source, double *target,
                                                 Py_ssize_t size) {
    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__))
        uint64_t fpcr;
        if (size < 16) return 0;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                    UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3))) return 0;
        for (Py_ssize_t i = 0; i < size; ++i)
            target[i] = source[-i];
        return 1;
    #else
        return 0;
    #endif
    }
    #endif

    static int nvarray_reversed_vector_trig(const double *source, double *target,
                                            Py_ssize_t size, int op) {
    #if !NVARRAY_MSVC_X64
        if (!nvarray_vector_math_enabled()) return 0;
    #endif
    #if NVARRAY_SYSTEM_VECTOR_MATH
    #if NVARRAY_DARWIN_ARM64
        if (op == 3 && nvarray_system_math::run(source, nullptr, target, size, -1,
                                               nvarray_system_math::trig_start + op - 1)) return 1;
        if (!nvarray_system_math::overlaps(source - size + 1, target, size) &&
            nvarray_windows_trig::apply<true>(source, target, size, op)) return 1;
        if (op == 3) return 0;
    #endif
        return op >= 1 && op <= 4 &&
               nvarray_system_math::run(source, nullptr, target, size, -1, nvarray_system_math::trig_start + op - 1);
    #elif NVARRAY_MSVC_ARM64
        return nvarray_windows_trig::apply<true>(source, target, size, op) ||
               (op >= 1 && op <= 4 && nvarray_cached_scalar_libm(source, target, size, -1, op + 9));
    #elif NVARRAY_MSVC_X64
        if (nvarray_repeated_scalar_trig(source, target, size, -1, op)) return 1;
        return nvarray_vector_math_enabled() && nvarray_windows_trig::default_mode() &&
               nvarray_windows_trig::apply<true>(source, target, size, op);
    #else
    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
        if ((op == 1 || op == 2) && size >= 1024 && !(size & 1) &&
            nvarray_arm64_libm::default_mode()) {
            const double *first = source - (size - 1);
            const Py_ssize_t period = nvarray_candidate_period(first, size, 256);
            if (period && !memcmp(first, first + period, (size - period) * sizeof(double))) {
                // Keep the same neighbors and vector lanes as the full reversed pass.
                Py_ssize_t block = period * (1 + (period & 1));
                if (block < 16) block *= (16 + block - 1) / block;
                for (Py_ssize_t i = 0; i < block; ++i) target[i] = source[-i];
                if (!nvarray_vector_trig(target, nullptr, target, block, op)) return 0;
                nvarray_repeat_double_period(target, size, block);
                return 1;
            }
        }
    #endif
        if (!nvarray_copy_reversed_for_vector(source, target, size)) return 0;
        return op == 3 ? nvarray_vector_tan(target, target, size)
                       : nvarray_vector_trig(target, NULL, target, size, op);
    #endif
    }

    #if !NVARRAY_COMMON_KERNELS
    static Py_ssize_t nvarray_candidate_period(const void *values, Py_ssize_t size,
                                                Py_ssize_t limit, Py_ssize_t suffix) {
        const char *bytes = static_cast<const char *>(values);
        constexpr Py_ssize_t width = sizeof(uint64_t);
    #if NVARRAY_MSVC_X64
        const auto prefix = _mm_loadu_si128(reinterpret_cast<const __m128i *>(bytes));
    #endif
        for (Py_ssize_t period = 1; period <= limit; ++period) {
        #if NVARRAY_MSVC_X64
            const auto pair = _mm_loadu_si128(reinterpret_cast<const __m128i *>(bytes + period * width));
            if (_mm_movemask_epi8(_mm_cmpeq_epi32(prefix, pair)) != 0xffff) continue;
        #else
            if (memcmp(bytes, bytes + period * width, 2 * width)) continue;
        #endif
            return memcmp(bytes + (size - suffix) * width, bytes + (size - period - suffix) * width,
                          suffix * width) == 0 ? period : 0;
        }
        return 0;
    }
    #endif

    static Py_ssize_t nvarray_int64_pair_period(const int64_t *left, const int64_t *right,
                                               Py_ssize_t size, Py_ssize_t suffix = 2) noexcept {
    #if NVARRAY_ARM64_KERNELS || NVARRAY_X64_LIBMVEC
        const Py_ssize_t a = nvarray_candidate_period(left, size, 16, suffix);
        if (!a) return 0;
        const Py_ssize_t b = nvarray_candidate_period(right, size, 16, suffix);
        if (!b || memcmp(left, left + a, (size - a) * sizeof(*left)) ||
            memcmp(right, right + b, (size - b) * sizeof(*right))) return 0;
        Py_ssize_t period = a;
        while (period % b) period += a;
        return period;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_periodic_bounded_pair(const double *left, const double *right,
                                                     Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_KERNELS || NVARRAY_MSVC_X64 || NVARRAY_X64_LIBMVEC
    #if NVARRAY_MSVC_X64
        if (size < 512 || !nvarray_default_mxcsr()) return 0;
    #elif NVARRAY_X64_LIBMVEC
        if (size < 512 || !nvarray_system_math::default_fp_mode()) return 0;
    #else
        if (size < 512 || !nvarray_arm64_libm::default_mode()) return 0;
    #endif
        const Py_ssize_t left_period = nvarray_candidate_period(left, size, 64);
        if (!left_period) return 0;
        const Py_ssize_t right_period = nvarray_candidate_period(right, size, 64);
        if (!right_period) return 0;
        Py_ssize_t period = left_period;
        while (period <= size / 2 && period % right_period) period += left_period;
        if (period > size / 2) return 0;
        const auto matches = [](const double *input, Py_ssize_t period, Py_ssize_t count) {
            const double *repeated = input + period;
            const Py_ssize_t length = count - period;
            Py_ssize_t i = 0;
        #if NVARRAY_ARM64_KERNELS
            for (; i <= length - 16; i += 16) {
                uint64x2_t mismatch = vdupq_n_u64(0);
                for (int lane = 0; lane < 16; lane += 2) {
                    const auto a = vreinterpretq_u64_f64(vld1q_f64(input + i + lane));
                    const auto b = vreinterpretq_u64_f64(vld1q_f64(repeated + i + lane));
                    mismatch = vorrq_u64(mismatch, veorq_u64(a, b));
                }
                if (nvarray_arm64_libm::any(mismatch)) return false;
            }
        #endif
            return !memcmp(input + i, repeated + i, (length - i) * sizeof(double));
        };
        if (!matches(left, left_period, size) || !matches(right, right_period, size)) return 0;

        // Keep both magnitudes between 2^-8 and 2^8. Hypot and divmod
        // stay finite and can only repeat an already raised inexact flag.
        const auto bounded = [](const double *input, Py_ssize_t count) {
            constexpr uint64_t low = UINT64_C(0x3f70000000000000);
            constexpr uint64_t high = UINT64_C(0x4070000000000000);
            for (Py_ssize_t i = 0; i < count; ++i) {
                uint64_t bits;
                memcpy(&bits, input + i, sizeof(bits));
                if ((bits & UINT64_C(0x7fffffffffffffff)) - low > high - low) return false;
            }
            return true;
        };
        return bounded(left, left_period) && bounded(right, right_period) ? period : 0;
    #else
        return 0;
    #endif
    }

    static void nvarray_repeat_double_period(double *target, Py_ssize_t size,
                                              Py_ssize_t period) noexcept {
        for (Py_ssize_t i = period; i < size; i += period)
            memcpy(target + i, target, std::min(period, size - i) * sizeof(double));
    }


    #if NVARRAY_DARWIN_ARM64 || NVARRAY_X64_LIBMVEC
    static int nvarray_periodic_pow(const double *left, const double *right,
                                    double *target, Py_ssize_t size) {
        const Py_ssize_t lp = nvarray_candidate_period(left, size, 64);
        if (!lp) return 0;
        const Py_ssize_t rp = nvarray_candidate_period(right, size, 64);
        if (!rp) return 0;
        Py_ssize_t period = lp;
        while (period <= size / 2 && period % rp) period += lp;
        if (period > size / 2 ||
            memcmp(left, left + lp, (size - lp) * sizeof(double)) ||
            memcmp(right, right + rp, (size - rp) * sizeof(double))) return 0;
    #if NVARRAY_X64_LIBMVEC
        if (!nvarray_system_math::default_fp_mode()) return 0;
    #else
        if (!nvarray_arm64_libm::default_mode()) return 0;
    #endif
        if (nvarray_system_math::overlaps(left, target, size) ||
            nvarray_system_math::overlaps(right, target, size)) return 0;

        // Positive bases between 2^-8 and 2^8 and bounded exponents
        // keep pow finite and normal. Repeated evaluations can only
        // raise an inexact flag already raised by the first evaluation.
        constexpr uint64_t base_min = UINT64_C(0x3f70000000000000);
        constexpr uint64_t base_max = UINT64_C(0x4070000000000000);
        constexpr uint64_t exponent_min = UINT64_C(0x2ff0000000000000);
        constexpr uint64_t exponent_max = UINT64_C(0x4020000000000000);
        for (Py_ssize_t i = 0; i < lp; ++i) {
            uint64_t bits;
            memcpy(&bits, left + i, sizeof(bits));
            if (bits - base_min > base_max - base_min) return 0;
        }
        for (Py_ssize_t i = 0; i < rp; ++i) {
            uint64_t bits;
            memcpy(&bits, right + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits && bits - exponent_min > exponent_max - exponent_min) return 0;
        }
    #if NVARRAY_X64_LIBMVEC
        for (Py_ssize_t i = 0; i < period; ++i)
            target[i] = std::pow(left[i], right[i]);
    #else
        const bool inexact = fetestexcept(FE_INEXACT) != 0;
        for (Py_ssize_t column = 0; column < rp; ++column) {
            const double exponent = right[column];
            // The Apple library can set inexact for a unit exponent.
            if (inexact && exponent == 1.0) {
                for (Py_ssize_t i = column; i < period; i += rp) target[i] = left[i];
            } else {
                for (Py_ssize_t i = column; i < period; i += rp)
                    target[i] = std::pow(left[i], exponent);
            }
        }
    #endif
        nvarray_repeat_double_period(target, size, period);
        return 1;
    }
    #endif

    #if NVARRAY_MSVC_X64
    template<bool Power>
    static int nvarray_ucrt_periodic_binary(const double *left, const double *right,
                                            double *target, Py_ssize_t size) {
        const Py_ssize_t period = nvarray_periodic_bounded_pair(left, right, size);
        if (!period) return 0;
        const auto partially_overlaps = [target, size](const double *input) {
            const uintptr_t a = reinterpret_cast<uintptr_t>(input);
            const uintptr_t b = reinterpret_cast<uintptr_t>(target);
            const uintptr_t distance = a < b ? b - a : a - b;
            return distance && distance < static_cast<size_t>(size) * sizeof(double);
        };
        if (partially_overlaps(left) || partially_overlaps(right)) return 0;
        if (Power) {
            for (Py_ssize_t i = 0; i < period; ++i) {
                if (left[i] < 0.0 || std::fabs(right[i]) > 8.0) return 0;
            }
        }
        for (Py_ssize_t i = 0; i < period; ++i)
            target[i] = Power ? std::pow(left[i], right[i]) : std::atan2(left[i], right[i]);
        nvarray_repeat_double_period(target, size, period);
        return 1;
    }
    #endif

    static bool nvarray_small_float_arithmetic_domain(const double *left, const double *right,
                                                       Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_KERNELS && NVARRAY_IEEE_BINARY64
        if (!nvarray_arm64_libm::default_mode()) return false;
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t low = UINT64_C(0x20b0000000000000);
        constexpr uint64_t high = UINT64_C(0x5f30000000000000);
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t a, b;
            memcpy(&a, left + i, sizeof(a));
            memcpy(&b, right + i, sizeof(b));
            a &= magnitude;
            b &= magnitude;
            // Nonzero inputs between 2^-500 and 2^500 cannot overflow
            // addition, subtraction, or multiplication.
            if ((a && a - low > high - low) || (b && b - low > high - low)) return false;
        }
        return true;
    #else
        return false;
    #endif
    }

    static bool nvarray_small_float_floor_domain(const double *left, const double *right,
                                                  Py_ssize_t size) noexcept {
    #if NVARRAY_X64_LIBMVEC || NVARRAY_ARM64_KERNELS
    #if NVARRAY_ARM64_KERNELS
        if (!nvarray_arm64_libm::default_mode()) return false;
    #else
        if (!nvarray_system_math::default_fp_mode()) return false;
    #endif
        constexpr uint64_t low = UINT64_C(0x3f70000000000000);
        constexpr uint64_t high = UINT64_C(0x4070000000000000);
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t a, b;
            memcpy(&a, left + i, sizeof(a));
            memcpy(&b, right + i, sizeof(b));
            a &= INT64_MAX;
            b &= INT64_MAX;
            if ((a && a - low > high - low) || b - low > high - low) return false;
        }
        return true;
    #else
        return false;
    #endif
    }

    static bool nvarray_small_float_power_domain(const double *left, const double *right,
                                                  Py_ssize_t size) noexcept {
    #if (NVARRAY_ARM64_KERNELS || NVARRAY_X64_LIBMVEC) && NVARRAY_IEEE_BINARY64
    #if NVARRAY_X64_LIBMVEC
        if (!nvarray_system_math::default_fp_mode()) return false;
    #else
        if (!nvarray_arm64_libm::default_mode()) return false;
    #endif
        constexpr uint64_t low = UINT64_C(0x3f70000000000000);
        constexpr uint64_t base_high = UINT64_C(0x4070000000000000);
        constexpr uint64_t exponent_high = UINT64_C(0x4020000000000000);
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t base, exponent;
            memcpy(&base, left + i, sizeof(base));
            memcpy(&exponent, right + i, sizeof(exponent));
            exponent &= UINT64_C(0x7fffffffffffffff);
            // Bases in [2^-8, 2^8] and bounded exponents yield finite normal results.
            if (base - low > base_high - low ||
                (exponent && exponent - low > exponent_high - low)) return false;
        }
        return true;
    #else
        return false;
    #endif
    }

    static int nvarray_vector_power_float(const double *left, const double *right, double *target,
                                          Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step) {
    #if !NVARRAY_MSVC_X64
        if (!nvarray_vector_math_enabled()) return 0;
    #endif
    #if NVARRAY_ARM64_LIBM
        Py_ssize_t verified_period = 0;
        if (size >= 512 && left_step == 1 && right_step == 1 && left != target && right != target) {
            const Py_ssize_t base_period = nvarray_candidate_period(left, size, 64);
            if (base_period && !memcmp(left, left + base_period, (size - base_period) * sizeof(double))) {
                const auto lo = reinterpret_cast<uintptr_t>(left), out = reinterpret_cast<uintptr_t>(target);
                const auto hi = reinterpret_cast<uintptr_t>(right);
                const auto bytes = size * sizeof(double);
                if ((lo < out ? out - lo : lo - out) >= bytes &&
                    (hi < out ? out - hi : hi - out) >= bytes)
                    verified_period = base_period;
            }
        }
        return nvarray_arm64_libm::power(left, right, target, size, left_step, right_step, verified_period);
    #elif NVARRAY_DARWIN_ARM64 || NVARRAY_X64_LIBMVEC
        if (size >= 512 && left_step == 1 && right_step == 1 &&
            nvarray_periodic_pow(left, right, target, size)) return 1;
        if ((left_step != 1 || !nvarray_system_math::overlaps(left, target, size)) &&
            (right_step != 1 || !nvarray_system_math::overlaps(right, target, size)) &&
            nvarray_system_math::default_fp_mode() && nvarray_arm64_libm::default_mode())
            return nvarray_arm64_libm::power(left, right, target, size, left_step, right_step);
        return 0;
    #elif NVARRAY_MSVC_X64
        if (size >= 512 && left_step == 1 && right_step == 1 &&
            nvarray_ucrt_periodic_binary<true>(left, right, target, size)) return 1;
        return nvarray_vector_math_enabled() && nvarray_arm64_libm::default_mode() &&
               nvarray_arm64_libm::power(left, right, target, size, left_step, right_step);
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_reversed_vector_libm(const double *source, double *target,
                                                    Py_ssize_t size, int op) {
        if (!nvarray_vector_math_enabled()) return 0;
    #if NVARRAY_SYSTEM_VECTOR_MATH
    #if NVARRAY_DARWIN_ARM64
        if (!nvarray_system_math::overlaps(source - size + 1, target, size) &&
            (nvarray_arm64_libm::unary<true>(source, target, size, op) ||
             ((op == 6 || op == 8) && nvarray_windows_trig::apply<true>(source, target, size, op == 6 ? 6 : 7)))) return size;
    #endif
        return op >= 0 && op < nvarray_system_math::trig_start &&
               nvarray_system_math::run(source, nullptr, target, size, -1, op) ? size : 0;
    #elif NVARRAY_MSVC_ARM64 || NVARRAY_MSVC_X64
    #if NVARRAY_MSVC_X64
        if (!nvarray_arm64_libm::default_mode()) return 0;
        if (size >= 512 && nvarray_candidate_period(source - size + 1, size, size < 2048 ? 64 : 256) &&
            nvarray_cached_scalar_libm(source, target, size, -1, op)) return size;
    #endif
        return (nvarray_arm64_libm::unary<true>(source, target, size, op) ||
                ((op == 6 || op == 8) &&
                 nvarray_windows_trig::apply<true>(source, target, size, op == 6 ? 6 : 7))) ? size : 0;
    #else
        if (!nvarray_copy_reversed_for_vector(source, target, size)) return 0;
        return nvarray_vector_libm(target, target, size, op);
    #endif
    }

    static inline size_t nvarray_libm_cache_index(uint64_t bits) {
        uint64_t hash = bits ^ (bits >> 33);
        hash *= UINT64_C(0xff51afd7ed558ccd);
        return (hash ^ (hash >> 33)) & 511;
    }

    static Py_ssize_t nvarray_unique_float_inverse(const double *source, Py_ssize_t step,
                                                   Py_ssize_t size, double *values,
                                                   int64_t *inverse) {
    #if NVARRAY_IEEE_BINARY64
        static constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t min_normal = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        constexpr int limit = 64;
        unsigned char slots[2 * limit] = {};
        uint64_t keys[limit], representatives[limit];
        int order[limit], rank[limit];
        int count = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i * step, sizeof(bits));
            const uint64_t magnitude = bits & (sign - 1);
            if (magnitude > infinity || (magnitude != 0 && magnitude < min_normal)) return 0;
            const uint64_t key = magnitude == 0 ? 0 : bits;
            size_t slot = nvarray_libm_cache_index(key) & (2 * limit - 1);
            while (slots[slot] && keys[slots[slot] - 1] != key)
                slot = (slot + 1) & (2 * limit - 1);
            if (!slots[slot]) {
                if (count == limit) return 0;
                keys[count] = key;
                representatives[count] = bits;
                order[count] = count;
                slots[slot] = ++count;
            }
            inverse[i] = slots[slot] - 1;
        }
        std::sort(order, order + count, [&keys](int left, int right) {
            const uint64_t a = keys[left], b = keys[right];
            return ((a & sign) ? ~a : a ^ sign) < ((b & sign) ? ~b : b ^ sign);
        });
        for (int i = 0; i < count; ++i) {
            rank[order[i]] = i;
            memcpy(values + i, representatives + order[i], sizeof(double));
        }
        for (Py_ssize_t i = 0; i < size; ++i) inverse[i] = rank[inverse[i]];
        return count;
    #else
        return 0;
    #endif
    }

    static inline bool nvarray_default_mxcsr(void) {
    #if NVARRAY_MSVC_X64
        return (_mm_getcsr() & (_MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040))) == _MM_MASK_MASK;
    #else
        return false;
    #endif
    }

    #if NVARRAY_MSVC_X64
    __declspec(noinline)
    static int nvarray_repeated_scalar_trig(const double *source, double *target,
                                             Py_ssize_t size, Py_ssize_t step, int op) {
        if (size < 512 || op < 1 || op > 4 || !nvarray_default_mxcsr()) return 0;
        // Check the full input before reusing any result from its period.
        const double *first = step == 1 ? source : source - (size - 1);
        const Py_ssize_t period = nvarray_candidate_period(first, size, size < 2048 ? 64 : 256);
        if (!period ||
            memcmp(first, first + period, static_cast<size_t>(size - period) * sizeof(double)))
            return 0;

        // With traps masked and no domain or range errors, repeating the
        // same native calls would only set flags that are already sticky.
        for (Py_ssize_t i = 0; i < period; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i * step, sizeof(bits));
            const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            if ((magnitude && magnitude < UINT64_C(0x3f1a36e2eb1c432d)) ||
                magnitude > UINT64_C(0x3ff0000000000000)) return 0;
        }
        double (*evaluate)(double) = op == 1 ? static_cast<double (*)(double)>(sin)
                                   : op == 2 ? static_cast<double (*)(double)>(cos)
                                   : op == 3 ? static_cast<double (*)(double)>(tan)
                                             : static_cast<double (*)(double)>(acos);
        for (Py_ssize_t i = 0; i < period; ++i)
            target[i] = evaluate(source[i * step]);
        for (Py_ssize_t copied = period; copied < size;) {
            const Py_ssize_t count = std::min(copied, size - copied);
            memcpy(target + copied, target, static_cast<size_t>(count) * sizeof(double));
            copied += count;
        }
        return 1;
    }
    #endif

    static int nvarray_cached_scalar_libm(const double *source, double *target,
                                          Py_ssize_t size, Py_ssize_t step, int op) {
    #if NVARRAY_X64_LIBMVEC && NVARRAY_IEEE_BINARY64
        if (size < 1024 || step != -1 || op < 0 || op > 2 || !nvarray_system_math::default_fp_mode())
            return 0;
        const double *first = source - (size - 1);
        const Py_ssize_t period = nvarray_candidate_period(first, size, 256);
        if (!period || memcmp(first, first + period, (size - period) * sizeof(double))) return 0;
        constexpr uint64_t minimum = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        for (Py_ssize_t i = 0; i < period; ++i) {
            uint64_t bits;
            memcpy(&bits, source - i, sizeof(bits));
            if (bits - minimum >= infinity - minimum) return 0;
        }
        // Positive normal inputs have no domain or range errors. Their repeated
        // native calls can only set flags that are already sticky in this mode.
        double (*evaluate)(double) = op == 0 ? static_cast<double (*)(double)>(log)
                                   : op == 1 ? static_cast<double (*)(double)>(log10)
                                             : static_cast<double (*)(double)>(log2);
        for (Py_ssize_t i = 0; i < period; ++i)
            target[i] = evaluate(source[-i]);
        nvarray_repeat_double_period(target, size, period);
        return 1;
    #elif NVARRAY_MSVC_SCALAR_LIBM || NVARRAY_DARWIN_ARM64 || (NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__)))
        // Apple uses scalar libm for reversed logarithms and for exp
        // when the guarded vector calculation has declined.
        if (NVARRAY_DARWIN_ARM64) {
            if (step != -1 && (step != 1 || op != 4)) return 0;
            if (op > 2 && op != 4) return 0;
        }
        const bool short_period = size < 2048 &&
            (NVARRAY_MSVC_X64 || (NVARRAY_DARWIN_ARM64 && op == 4));
        const Py_ssize_t sample = NVARRAY_MSVC_ARM64 && size < 2048 ? 64 : 192;
        if (size < (NVARRAY_MSVC_ARM64 || short_period ? 512 : 2048)) return 0;
    #if NVARRAY_MSVC_X64
        // Sticky flags from a repeated call are redundant in default MXCSR mode.
        if (!nvarray_default_mxcsr()) return 0;
    #else
        uint64_t fpcr;
    #if NVARRAY_MSVC_ARM64
        fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
    #else
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
    #endif
        if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                    UINT64_C(3) << 22 | UINT64_C(3) << 24 | UINT64_C(3))) return 0;
    #endif

        Py_ssize_t period = size;
    #if NVARRAY_DARWIN_ARM64 || NVARRAY_MSVC_X64
        const double *first = step == 1 ? source : source - (size - 1);
        const Py_ssize_t candidate = nvarray_candidate_period(first, size, short_period ? 64 : 256);
        if (candidate && !memcmp(first, first + candidate,
                                 (size - candidate) * sizeof(double))) period = candidate;
        if (short_period && period == size) return 0;
    #endif
        uint64_t keys[512];
        double values[512];
        if (period == size) {
            memset(keys, 0xff, sizeof(keys));
            unsigned int repeats = 0;
            for (Py_ssize_t i = 0; i < sample; ++i) {
                uint64_t bits;
                memcpy(&bits, source + i * step, sizeof(bits));
                size_t index = nvarray_libm_cache_index(bits);
                repeats += keys[index] == bits;
                keys[index] = bits;
            }
            if (repeats < 12) return 0;
            repeats = 0;
            for (Py_ssize_t i = size - sample; i < size; ++i) {
                uint64_t bits;
                memcpy(&bits, source + i * step, sizeof(bits));
                size_t index = nvarray_libm_cache_index(bits);
                repeats += keys[index] == bits;
                keys[index] = bits;
            }
            if (repeats < 12) return 0;
        }
        /* In this range scalar libm has no domain/range errors; with traps off,
           repeated evaluations can only set flags already set by the first. */
        for (Py_ssize_t i = 0; i < period; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i * step, sizeof(bits));
            uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            if ((magnitude && magnitude < UINT64_C(0x3f1a36e2eb1c432d)) ||
                magnitude > UINT64_C(0x3ff0000000000000) ||
                (op <= 2 && (!magnitude || (bits >> 63))) ||
                (op == 3 && bits == UINT64_C(0xbff0000000000000))) return 0;
        }
        double (*fn)(double) = op == 0 ? static_cast<double (*)(double)>(log)
                             : op == 1 ? static_cast<double (*)(double)>(log10)
                             : op == 2 ? static_cast<double (*)(double)>(log2)
                             : op == 3 ? static_cast<double (*)(double)>(log1p)
                             : op == 4 ? static_cast<double (*)(double)>(exp)
                             : op == 5 ? static_cast<double (*)(double)>(expm1)
                             : op == 6 ? static_cast<double (*)(double)>(asin)
                             : op == 7 ? static_cast<double (*)(double)>(asinh)
                             : op == 8 ? static_cast<double (*)(double)>(atan)
                             : op == 9 ? static_cast<double (*)(double)>(sinh)
                             : op == 10 ? static_cast<double (*)(double)>(sin)
                             : op == 11 ? static_cast<double (*)(double)>(cos)
                             : op == 12 ? static_cast<double (*)(double)>(tan)
                                        : static_cast<double (*)(double)>(acos);
        if (period < size) {
            for (Py_ssize_t i = 0; i < period; ++i) target[i] = fn(source[i * step]);
            for (Py_ssize_t i = period; i < size; i += period)
                memcpy(target + i, target, std::min(period, size - i) * sizeof(double));
            return 1;
        }
        memset(keys, 0xff, sizeof(keys));
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i * step, sizeof(bits));
            size_t index = nvarray_libm_cache_index(bits);
            if (keys[index] != bits) {
                keys[index] = bits;
                values[index] = fn(source[i * step]);
            }
            target[i] = values[index];
        }
        return 1;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2 && defined(__GLIBC__) && (defined(__GNUC__) || defined(__clang__))
    #define NVARRAY_GLIBC_X64_POW 1
    #else
    #define NVARRAY_GLIBC_X64_POW 0
    #endif

    #if NVARRAY_MSVC_SCALAR_LIBM || NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64 || NVARRAY_GLIBC_X64_POW
    template <typename T>
    static inline uint64_t nvarray_pow_base_key(const T *base) {
        uint64_t bits;
        memcpy(&bits, base, sizeof(bits));
        return bits;
    }

    static inline bool nvarray_pow_cacheable(double base, double exponent) {
        uint64_t bits;
        memcpy(&bits, &base, sizeof(bits));
        bits &= UINT64_C(0x7fffffffffffffff);
        // With integer exponents in [-32, 32], the nonzero range below
        // keeps every result normal and finite.
        return bits == 0 ? exponent >= 0 :
               bits >= UINT64_C(0x3ef0000000000000) && bits <= UINT64_C(0x40f0000000000000);
    }

    template <typename Base, typename Exponent>
    static int nvarray_cached_binary_rows(const Base *base, const Exponent *exponents,
                                      double *target, Py_ssize_t rows, Py_ssize_t cols,
                                      Py_ssize_t base_row, Py_ssize_t base_col, Py_ssize_t exponent_col,
                                      Py_ssize_t target_row, Py_ssize_t target_col,
                                      double (*operation)(double, double)) {
        // This sentinel is outside the cacheable base range for both dtypes.
        const uint64_t empty = UINT64_C(0x7ff8000000000000);
        double exponent[4], values[256];
        uint64_t keys[256];
        for (Py_ssize_t j = 0; j < cols; ++j) {
            uint64_t bits;
            memcpy(&bits, exponents + j * exponent_col, sizeof(bits));
            if (std::is_same<Exponent, double>::value) {
                const uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
                if (mag > UINT64_C(0x4040000000000000)) return 0;
                if (mag != 0) {
                    if (mag < UINT64_C(0x3ff0000000000000)) return 0;
                    const int fractional_bits = 1075 - static_cast<int>(mag >> 52);
                    if (mag & ((UINT64_C(1) << fractional_bits) - 1)) return 0;
                }
            } else if (exponents[j * exponent_col] < -32 || exponents[j * exponent_col] > 32) {
                return 0;
            }
            exponent[j] = static_cast<double>(exponents[j * exponent_col]);
        }
        std::fill(keys, keys + 64 * cols, empty);
        Py_ssize_t hits = 0;
        for (Py_ssize_t i = 0; i < 32; ++i) {
            for (Py_ssize_t j = 0; j < cols; ++j) {
                uint64_t bits = nvarray_pow_base_key(base + i * base_row + j * base_col);
                size_t slot = 64 * j + (nvarray_libm_cache_index(bits) & 63);
                hits += bits != empty && keys[slot] == bits;
                keys[slot] = bits;
            }
        }
        if (hits < 8 * cols) return 0;
        std::fill(keys, keys + 64 * cols, empty);
        for (Py_ssize_t i = 0; i < rows; ++i) {
            for (Py_ssize_t j = 0; j < cols; ++j) {
                const Base *input = base + i * base_row + j * base_col;
                const uint64_t bits = nvarray_pow_base_key(input);
                const size_t slot = 64 * j + (nvarray_libm_cache_index(bits) & 63);
                double result;
                if (bits != empty && bits == keys[slot]) {
                    result = values[slot];
                } else {
                    const double x = static_cast<double>(*input);
                    result = operation ? operation(x, exponent[j]) : pow(x, exponent[j]);
                    // Evaluate exceptional pairs at every occurrence in row order.
                    if (nvarray_pow_cacheable(x, exponent[j]) && bits != empty &&
                        (!operation || exponent[j] != 0.0)) {
                        keys[slot] = bits;
                        values[slot] = result;
                    }
                }
                target[i * target_row + j * target_col] = result;
            }
        }
        return 1;
    }
    #endif

    static int nvarray_cached_mixed_binary(const void *base, const void *exponents, double *target,
                                      Py_ssize_t rows, Py_ssize_t cols,
                                      Py_ssize_t base_row, Py_ssize_t base_col, Py_ssize_t exponent_col,
                                      Py_ssize_t target_row, Py_ssize_t target_col, int float_base,
                                      double (*operation)(double, double)) {
    #if NVARRAY_MSVC_SCALAR_LIBM || NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64 || NVARRAY_GLIBC_X64_POW
        if (rows < 128 || cols < 2 || cols > 4) return 0;
    #if NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64
        if (!nvarray_arm64_libm::default_mode() || (!NVARRAY_MSVC_SCALAR_LIBM && operation)) return 0;
    #elif NVARRAY_GLIBC_X64_POW
        constexpr unsigned int controls = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
        unsigned short x87;
        __asm__ volatile ("fnstcw %0" : "=m"(x87));
        if (operation || (_mm_getcsr() & controls) != _MM_MASK_MASK || (x87 & 0xc3f) != 0x3f)
            return 0;
    #else
        if (!nvarray_default_mxcsr()) return 0;
    #endif
        if (float_base)
            return nvarray_cached_binary_rows(static_cast<const double *>(base),
                static_cast<const int64_t *>(exponents), target, rows, cols,
                base_row, base_col, exponent_col, target_row, target_col, operation);
        return nvarray_cached_binary_rows(static_cast<const int64_t *>(base),
            static_cast<const double *>(exponents), target, rows, cols,
            base_row, base_col, exponent_col, target_row, target_col, operation);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    #define NVARRAY_X64_VARIABLE_SHIFT 1
    #include <immintrin.h>

    static inline bool nvarray_avx2_supported() noexcept {
    #if defined(_MSC_VER)
        static const bool supported = [] {
            int features[4];
            __cpuid(features, 0);
            if (features[0] < 7) return false;
            __cpuid(features, 1);
            constexpr int osxsave_and_avx = (1 << 27) | (1 << 28);
            if ((features[2] & osxsave_and_avx) != osxsave_and_avx || (_xgetbv(0) & 6) != 6)
                return false;
            __cpuidex(features, 7, 0);
            return (features[1] & (1 << 5)) != 0;
        }();
        return supported;
    #else
        return __builtin_cpu_supports("avx2");
    #endif
    }

    template<int Op>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_int64_compare_avx2(const int64_t *left, const int64_t *right,
                                                  unsigned char *out, Py_ssize_t size) {
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            __m256 match[4];
            for (int j = 0; j < 4; ++j) {
                const auto a = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(left + i + 4*j));
                const auto b = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(right + i + 4*j));
                if (Op == 10 || Op == 11)
                    match[j] = _mm256_castsi256_ps(_mm256_cmpeq_epi64(a, b));
                else if (Op == 8 || Op == 13)
                    match[j] = _mm256_castsi256_ps(_mm256_cmpgt_epi64(b, a));
                else
                    match[j] = _mm256_castsi256_ps(_mm256_cmpgt_epi64(a, b));
            }
            const auto first = _mm256_castps_si256(_mm256_shuffle_ps(match[0], match[1], _MM_SHUFFLE(2, 0, 2, 0)));
            const auto second = _mm256_castps_si256(_mm256_shuffle_ps(match[2], match[3], _MM_SHUFFLE(2, 0, 2, 0)));
            const auto words = _mm256_packs_epi32(
                _mm256_permute4x64_epi64(first, _MM_SHUFFLE(3, 1, 2, 0)),
                _mm256_permute4x64_epi64(second, _MM_SHUFFLE(3, 1, 2, 0)));
            const auto bytes = _mm256_packs_epi16(words, words);
            auto packed = _mm_and_si128(_mm_unpacklo_epi32(
                _mm256_castsi256_si128(bytes), _mm256_extracti128_si256(bytes, 1)), one);
            if (Op == 9 || Op == 11 || Op == 13) packed = _mm_xor_si128(packed, one);
            _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), packed);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }

    template<bool Maximum, bool PreferBound>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_scalar_extreme_avx2(const double *source, double scalar,
                                                  double *target, Py_ssize_t count) {
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        const auto bound = _mm256_set1_pd(scalar);
        Py_ssize_t i = 0;
        for (; count - i >= block; i += block) {
            auto a = _mm256_setzero_pd(), b = a;
            for (Py_ssize_t j = 0; j < block; j += 8) {
                a = _mm256_or_pd(a, _mm256_loadu_pd(source + i + j));
                b = _mm256_or_pd(b, _mm256_loadu_pd(source + i + j + 4));
            }
            const auto words = _mm256_castpd_si256(_mm256_or_pd(a, b));
            auto merged = _mm_or_si128(_mm256_castsi256_si128(words), _mm256_extracti128_si256(words, 1));
            merged = _mm_or_si128(merged, _mm_srli_si128(merged, 8));
            // An incomplete combined exponent proves every lane is finite.
            if ((static_cast<uint64_t>(_mm_cvtsi128_si64(merged)) & exponent) == exponent) break;
            for (Py_ssize_t j = 0; j < block; j += 4) {
                const auto values = _mm256_loadu_pd(source + i + j);
                const auto left = PreferBound ? values : bound;
                const auto right = PreferBound ? bound : values;
                _mm256_storeu_pd(target + i + j, Maximum ? _mm256_max_pd(left, right)
                                                        : _mm256_min_pd(left, right));
            }
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }

    template<bool Minimum>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static void nvarray_axis0_int_extreme_avx2(const int64_t *source, int64_t *target,
                                               Py_ssize_t rows, Py_ssize_t columns,
                                               Py_ssize_t row_step) noexcept {
        Py_ssize_t column = 0;
        for (; column <= columns - 16; column += 16) {
            __m256i accumulators[4];
            for (int lane = 0; lane < 4; ++lane)
                accumulators[lane] = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(source + column + 4 * lane));
            for (Py_ssize_t row = 1; row < rows; ++row) {
                const int64_t *p = source + row * row_step + column;
                for (int lane = 0; lane < 4; ++lane) {
                    const auto value = _mm256_loadu_si256(
                        reinterpret_cast<const __m256i *>(p + 4 * lane));
                    const auto previous = accumulators[lane];
                    const auto select = Minimum ? _mm256_cmpgt_epi64(previous, value)
                                                : _mm256_cmpgt_epi64(value, previous);
                    accumulators[lane] = _mm256_blendv_epi8(previous, value, select);
                }
            }
            for (int lane = 0; lane < 4; ++lane)
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + column + 4 * lane),
                                    accumulators[lane]);
        }
        for (; column < columns; ++column) {
            int64_t extreme = source[column];
            for (Py_ssize_t row = 1; row < rows; ++row) {
                const int64_t value = source[row * row_step + column];
                if (Minimum ? value < extreme : value > extreme) extreme = value;
            }
            target[column] = extreme;
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
    }

    template<int Step, bool Reflected, bool Right>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_variable_shift_avx2(const int64_t *values, const int64_t *counts,
                                                   int64_t *out, Py_ssize_t size, int64_t scalar) {
        const __m256i repeated = _mm256_set1_epi64x(scalar);
        const __m256i zero = _mm256_setzero_si256();
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const __m256i x = Reflected ? repeated
                : _mm256_loadu_si256(reinterpret_cast<const __m256i *>(values + i));
            __m256i shifts = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(
                Step == 1 ? counts + i : counts - i - 3));
            if (Step == -1) shifts = _mm256_permute4x64_epi64(shifts, _MM_SHUFFLE(0, 1, 2, 3));
            __m256i result;
            if (Right) {
                const __m256i sign = _mm256_cmpgt_epi64(zero, x);
                // Counts outside [0, 63] shift away every bit. Restore the sign.
                result = _mm256_xor_si256(
                    _mm256_srlv_epi64(_mm256_xor_si256(x, sign), shifts), sign);
            } else {
                result = _mm256_sllv_epi64(x, shifts);
            }
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(out + i), result);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #else
    #define NVARRAY_X64_VARIABLE_SHIFT 0
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_signbit_avx2(const double *source, unsigned char *target,
                                           Py_ssize_t size) noexcept {
        const auto select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                          0, 0, 0, 0, 0, 0, 0, 0);
        const auto one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const int low = _mm256_movemask_pd(_mm256_loadu_pd(source + i));
            const int high = _mm256_movemask_pd(_mm256_loadu_pd(source + i + 4));
            const auto spread = _mm_set1_epi8(static_cast<char>(low | (high << 4)));
            const auto bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(target + i), bytes);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    #if NVARRAY_X64_SSE2
    static Py_ssize_t nvarray_signbit_avx2_prefix(const double *source, unsigned char *target,
                                                  Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (nvarray_avx2_supported()) return nvarray_signbit_avx2(source, target, size);
    #endif
        return 0;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<bool reversed = false, bool finite = false>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_isnan_avx2(const double *source, unsigned char *target,
                                         Py_ssize_t size) noexcept {
        // The two halves carry alternating pairs of lane masks.
        const auto shuffle = _mm256_setr_epi8(
            0, 2, -1, -1, 4, 6, -1, -1, 8, 10, -1, -1, 12, 14, -1, -1,
            -1, -1, 0, 2, -1, -1, 4, 6, -1, -1, 8, 10, -1, -1, 12, 14);
        const auto one = _mm_set1_epi8(1);
        for (Py_ssize_t i = 0; i < size; i += 16) {
            __m256i mask[4];
            for (int lane = 0; lane < 4; ++lane) {
                const auto x = _mm256_loadu_pd(reversed ? source - i - 15 + 4 * lane : source + i + 4 * lane);
                // Match the SSE2 unordered comparison, including signaling NaNs.
                auto exceptional = _mm256_cmp_pd(x, x, _CMP_UNORD_Q);
                if (finite) {
                    const auto magnitude = _mm256_castsi256_pd(_mm256_set1_epi64x(INT64_MAX));
                    const auto infinity = _mm256_set1_pd(INFINITY);
                    exceptional = _mm256_or_pd(exceptional,
                        _mm256_cmp_pd(_mm256_and_pd(x, magnitude), infinity, _CMP_EQ_OQ));
                    exceptional = _mm256_xor_pd(exceptional, _mm256_castsi256_pd(_mm256_set1_epi64x(-1)));
                }
                mask[lane] = _mm256_castpd_si256(exceptional);
            }
            const auto first = _mm256_packs_epi32(mask[0], mask[1]);
            const auto second = _mm256_packs_epi32(mask[2], mask[3]);
            const auto packed = _mm256_shuffle_epi8(_mm256_packs_epi16(first, second), shuffle);
            auto bytes = _mm_or_si128(_mm256_castsi256_si128(packed),
                                      _mm256_extracti128_si256(packed, 1));
            if (reversed) bytes = _mm_shuffle_epi8(bytes, _mm_setr_epi8(15, 14, 13, 12, 11, 10, 9, 8,
                                                                      7, 6, 5, 4, 3, 2, 1, 0));
            _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i), _mm_and_si128(bytes, one));
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return size;
    }
    #endif

    #if NVARRAY_X64_SSE2
    static Py_ssize_t nvarray_isnan_avx2_prefix(const double *source, unsigned char *target,
                                                Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (nvarray_avx2_supported()) return nvarray_isnan_avx2<>(source, target, size);
    #endif
        return 0;
    }
    static Py_ssize_t nvarray_reversed_predicate_avx2_prefix(const double *source, unsigned char *target,
                                                             Py_ssize_t size, int op) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && nvarray_avx2_supported()) {
            const Py_ssize_t count = size & ~Py_ssize_t(15);
            if (op == 0) return nvarray_isnan_avx2<true, false>(source, target, count);
            if (op == 2) return nvarray_isnan_avx2<true, true>(source, target, count);
        }
    #endif
        return 0;
    }
    #else
    static Py_ssize_t nvarray_reversed_predicate_avx2_prefix(const double *, unsigned char *, Py_ssize_t, int) noexcept { return 0; }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    template<bool Reverse>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_cast_int64_avx2(
        const double *source, int64_t *target, Py_ssize_t count) noexcept {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        // Packed truncation produces signed int32 values before sign extension.
        const auto limit = _mm256_set1_epi64x(INT64_C(0x41dfffffffffffff));
        Py_ssize_t i = 0;
        for (; count - i >= 4; i += 4) {
            auto values = _mm256_loadu_pd(Reverse ? source - i - 3 : source + i);
            const auto absolute = _mm256_and_si256(_mm256_castpd_si256(values), magnitude);
            if (_mm256_movemask_pd(_mm256_castsi256_pd(_mm256_cmpgt_epi64(absolute, limit))))
                break;
            if (Reverse) values = _mm256_permute4x64_pd(values, _MM_SHUFFLE(0, 1, 2, 3));
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i),
                _mm256_cvtepi32_epi64(_mm256_cvttpd_epi32(values)));
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_int64_product_avx2(
            const uint64_t *left, const uint64_t *right, uint64_t *target,
            Py_ssize_t size) noexcept {
        const auto upper = _mm256_set1_epi64x(INT64_C(-4294967296));
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const auto a = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(left + i));
            const auto b = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(right + i));
            auto result = _mm256_mul_epu32(a, b);
            if (!_mm256_testz_si256(_mm256_or_si256(a, b), upper)) {
                // Only the two cross terms contribute to the low 64 bits.
                const auto ah = _mm256_srli_epi64(a, 32);
                const auto bh = _mm256_srli_epi64(b, 32);
                const auto cross = _mm256_add_epi64(
                    _mm256_mul_epu32(a, bh), _mm256_mul_epu32(ah, b));
                result = _mm256_add_epi64(result, _mm256_slli_epi64(cross, 32));
            }
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i), result);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_int64_product_prefix(
            const uint64_t *left, const uint64_t *right, uint64_t *target,
            Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 64 && nvarray_avx2_supported())
            return nvarray_int64_product_avx2(left, right, target, size);
    #endif
        return 0;
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_int64_in_range_avx2(
        const int64_t *values, Py_ssize_t size, int64_t lower, int64_t upper) noexcept {
        const auto low = _mm256_set1_epi64x(lower);
        const auto high = _mm256_set1_epi64x(upper);
        auto outside = _mm256_setzero_si256();
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto lanes = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(values + i));
            const auto below = _mm256_cmpgt_epi64(low, lanes);
            const auto above = _mm256_cmpgt_epi64(lanes, high);
            outside = _mm256_or_si256(outside, _mm256_or_si256(below, above));
        }
        const bool eligible = !_mm256_movemask_epi8(outside);
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        if (!eligible) return false;
        for (; i < size; ++i)
            if (values[i] < lower || values[i] > upper) return false;
        return true;
    }
    #endif

    static int nvarray_int64_in_range(
        const int64_t *values, Py_ssize_t size, int64_t lower, int64_t upper) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && nvarray_avx2_supported())
            return nvarray_int64_in_range_avx2(values, size, lower, upper);
    #endif
        return -1;
    }

    static Py_ssize_t nvarray_cast_int64_prefix(
        const double *source, int64_t *target, Py_ssize_t count, Py_ssize_t step) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        constexpr unsigned int controls = _MM_MASK_MASK | UINT32_C(0x8040);
        if (count < 64 || (_mm_getcsr() & controls) != _MM_MASK_MASK ||
            !nvarray_avx2_supported()) return 0;
        if (step == 1) return nvarray_cast_int64_avx2<false>(source, target, count);
        if (step == -1) return nvarray_cast_int64_avx2<true>(source, target, count);
    #endif
        return 0;
    }

    static Py_ssize_t nvarray_int64_compare(const int64_t *left, const int64_t *right,
                                            unsigned char *out, Py_ssize_t size, int op) {
    #if NVARRAY_MSVC_ARM64
        return nvarray_int64_compare_neon<false>(left, right, out, size, op);
    #elif NVARRAY_ARM_NEON
        if (size >= 128) return nvarray_int64_compare_neon<false>(left, right, out, size, op);
        return 0;
    #elif NVARRAY_X64_SSE2
    #if defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__)
        if (size >= 64 && nvarray_avx2_supported()) {
            switch (op) {
                case 8: return nvarray_int64_compare_avx2<8>(left, right, out, size);
                case 9: return nvarray_int64_compare_avx2<9>(left, right, out, size);
                case 10: return nvarray_int64_compare_avx2<10>(left, right, out, size);
                case 11: return nvarray_int64_compare_avx2<11>(left, right, out, size);
                case 12: return nvarray_int64_compare_avx2<12>(left, right, out, size);
                default: return nvarray_int64_compare_avx2<13>(left, right, out, size);
            }
        }
    #endif
        if (op != 10 && op != 11) return 0;
        const __m128i one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128 masks[4];
            for (int j = 0; j < 4; ++j) {
                const auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(left + i + 2*j));
                const auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(right + i + 2*j));
                const auto halves = _mm_cmpeq_epi32(a, b);
                const auto mask = _mm_and_si128(halves, _mm_shuffle_epi32(halves, _MM_SHUFFLE(2, 3, 0, 1)));
                masks[j] = _mm_castsi128_ps(mask);
            }
            auto bytes = _mm_and_si128(nvarray_pack_double_masks_sse2(masks), one);
            if (op == 11) bytes = _mm_xor_si128(bytes, one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + i), bytes);
        }
        return i;
    #else
        return 0;
    #endif
    }


    static Py_ssize_t nvarray_int64_compare_reversed(
        const int64_t *left, const int64_t *right, unsigned char *out,
        Py_ssize_t size, int op) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        return nvarray_int64_compare_neon<true>(left, right, out, size, op);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<bool Left>
    static inline int64x2_t nvarray_array_shift_pair(int64x2_t values, int64x2_t counts,
                                                      uint64x2_t limit, int64x2_t negative_limit) {
        const auto valid = vcltq_u64(vreinterpretq_u64_s64(counts), limit);
        if (Left)
            return vandq_s64(vshlq_s64(values, counts), vreinterpretq_s64_u64(valid));
        const auto negative_counts = vnegq_s64(counts);
        return vshlq_s64(values, vbslq_s64(valid, negative_counts, negative_limit));
    }

    template<bool Left>
    static Py_ssize_t nvarray_array_shift_arm64(const int64_t *left, const int64_t *right,
                                               int64_t *out, Py_ssize_t size) {
        const uint64x2_t limit = vdupq_n_u64(64);
        const int64x2_t negative_limit = vdupq_n_s64(-63);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const auto a0 = vld1q_s64(left + i);
            const auto a1 = vld1q_s64(left + i + 2);
            const auto a2 = vld1q_s64(left + i + 4);
            const auto a3 = vld1q_s64(left + i + 6);
            const auto b0 = vld1q_s64(right + i);
            const auto b1 = vld1q_s64(right + i + 2);
            const auto b2 = vld1q_s64(right + i + 4);
            const auto b3 = vld1q_s64(right + i + 6);
            const auto r0 = nvarray_array_shift_pair<Left>(a0, b0, limit, negative_limit);
            const auto r1 = nvarray_array_shift_pair<Left>(a1, b1, limit, negative_limit);
            const auto r2 = nvarray_array_shift_pair<Left>(a2, b2, limit, negative_limit);
            const auto r3 = nvarray_array_shift_pair<Left>(a3, b3, limit, negative_limit);
            vst1q_s64(out + i, r0);
            vst1q_s64(out + i + 2, r1);
            vst1q_s64(out + i + 4, r2);
            vst1q_s64(out + i + 6, r3);
        }
        for (; size - i >= 2; i += 2) {
            const auto values = vld1q_s64(left + i);
            const auto counts = vld1q_s64(right + i);
            const auto result = nvarray_array_shift_pair<Left>(values, counts, limit, negative_limit);
            vst1q_s64(out + i, result);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_shift_neon(const int64_t *left, const int64_t *right,
                                         int64_t *out, Py_ssize_t size, int op) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        return op == 16 ? nvarray_array_shift_arm64<true>(left, right, out, size)
                        : nvarray_array_shift_arm64<false>(left, right, out, size);
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (size < 32 || !nvarray_avx2_supported()) return 0;
        return op == 16 ? nvarray_variable_shift_avx2<1, false, false>(left, right, out, size, 0)
                        : nvarray_variable_shift_avx2<1, false, true>(left, right, out, size, 0);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template <int Step>
    static inline int64x2_t nvarray_load_shift_counts(const int64_t *counts, Py_ssize_t index) {
        if (Step == 1) return vld1q_s64(counts + index);
        const auto pair = vld1q_s64(counts - index - 1);
        return vextq_s64(pair, pair, 1);
    }

    template <bool ShiftLeft>
    static inline int64x2_t nvarray_reflected_shift_pair(int64x2_t values, int64x2_t counts,
                                                        int64x2_t invalid, uint64x2_t limit) {
        const uint64x2_t valid = vcltq_u64(vreinterpretq_u64_s64(counts), limit);
        const auto shifted = vshlq_s64(values, ShiftLeft ? counts : vnegq_s64(counts));
        return vbslq_s64(valid, shifted, invalid);
    }

    template <int Step, bool ShiftLeft>
    static Py_ssize_t nvarray_reflected_shift_loop(const int64_t *counts, int64_t *out,
                                                   Py_ssize_t size, int64_t scalar) {
        const uint64x2_t limit = vdupq_n_u64(64);
        const int64x2_t values = vdupq_n_s64(scalar);
        const int64x2_t invalid = vdupq_n_s64(ShiftLeft || scalar >= 0 ? 0 : -1);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const auto s0 = nvarray_load_shift_counts<Step>(counts, i);
            const auto s1 = nvarray_load_shift_counts<Step>(counts, i + 2);
            const auto s2 = nvarray_load_shift_counts<Step>(counts, i + 4);
            const auto s3 = nvarray_load_shift_counts<Step>(counts, i + 6);
            vst1q_s64(out + i, nvarray_reflected_shift_pair<ShiftLeft>(values, s0, invalid, limit));
            vst1q_s64(out + i + 2, nvarray_reflected_shift_pair<ShiftLeft>(values, s1, invalid, limit));
            vst1q_s64(out + i + 4, nvarray_reflected_shift_pair<ShiftLeft>(values, s2, invalid, limit));
            vst1q_s64(out + i + 6, nvarray_reflected_shift_pair<ShiftLeft>(values, s3, invalid, limit));
        }
        for (; size - i >= 2; i += 2) {
            const auto shifts = nvarray_load_shift_counts<Step>(counts, i);
            vst1q_s64(out + i, nvarray_reflected_shift_pair<ShiftLeft>(values, shifts, invalid, limit));
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_reflected_shift_neon(const int64_t *counts, int64_t *out,
                                                    Py_ssize_t size, Py_ssize_t step,
                                                    int64_t scalar, int op) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (step == 1)
            return op == 16 ? nvarray_reflected_shift_loop<1, true>(counts, out, size, scalar)
                            : nvarray_reflected_shift_loop<1, false>(counts, out, size, scalar);
        if (step == -1)
            return op == 16 ? nvarray_reflected_shift_loop<-1, true>(counts, out, size, scalar)
                            : nvarray_reflected_shift_loop<-1, false>(counts, out, size, scalar);
        return 0;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (size < 32 || !nvarray_avx2_supported()) return 0;
        if (step == 1)
            return op == 16
                ? nvarray_variable_shift_avx2<1, true, false>(nullptr, counts, out, size, scalar)
                : nvarray_variable_shift_avx2<1, true, true>(nullptr, counts, out, size, scalar);
        if (step == -1)
            return op == 16
                ? nvarray_variable_shift_avx2<-1, true, false>(nullptr, counts, out, size, scalar)
                : nvarray_variable_shift_avx2<-1, true, true>(nullptr, counts, out, size, scalar);
        return 0;
    #else
        return 0;
    #endif
    }

    static int nvarray_dot_neon(const double *left, const double *right,
                               Py_ssize_t size, double *out) {
    #if NVARRAY_ARM_NEON
        float64x2_t a = vdupq_n_f64(0), b = a, c = a, d = a;
        float64x2_t e = a, f = a, g = a, h = a;
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            a = vfmaq_f64(a, vld1q_f64(left + i), vld1q_f64(right + i));
            b = vfmaq_f64(b, vld1q_f64(left + i + 2), vld1q_f64(right + i + 2));
            c = vfmaq_f64(c, vld1q_f64(left + i + 4), vld1q_f64(right + i + 4));
            d = vfmaq_f64(d, vld1q_f64(left + i + 6), vld1q_f64(right + i + 6));
            e = vfmaq_f64(e, vld1q_f64(left + i + 8), vld1q_f64(right + i + 8));
            f = vfmaq_f64(f, vld1q_f64(left + i + 10), vld1q_f64(right + i + 10));
            g = vfmaq_f64(g, vld1q_f64(left + i + 12), vld1q_f64(right + i + 12));
            h = vfmaq_f64(h, vld1q_f64(left + i + 14), vld1q_f64(right + i + 14));
        }
        a = vaddq_f64(vaddq_f64(vaddq_f64(a, b), vaddq_f64(c, d)),
                      vaddq_f64(vaddq_f64(e, f), vaddq_f64(g, h)));
        double result = vgetq_lane_f64(a, 0) + vgetq_lane_f64(a, 1);
        for (; i < size; i++) result += left[i] * right[i];
        *out = result;
        return 1;
    #else
        return 0;
    #endif
    }

    static void nvarray_abs_step2_double(const double *source, double *target,
                                        Py_ssize_t size) {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON
        for (; i <= size - 8; i += 8) {
            const double *s = source + i * 2;
            float64x2_t a = vld1q_lane_f64(s + 2, vld1q_dup_f64(s), 1);
            float64x2_t b = vld1q_lane_f64(s + 6, vld1q_dup_f64(s + 4), 1);
            float64x2_t c = vld1q_lane_f64(s + 10, vld1q_dup_f64(s + 8), 1);
            float64x2_t d = vld1q_lane_f64(s + 14, vld1q_dup_f64(s + 12), 1);
            vst1q_f64(target + i, vabsq_f64(a));
            vst1q_f64(target + i + 2, vabsq_f64(b));
            vst1q_f64(target + i + 4, vabsq_f64(c));
            vst1q_f64(target + i + 6, vabsq_f64(d));
        }
    #endif
        for (; i < size; i++) target[i] = fabs(source[i * 2]);
    }

    #if NVARRAY_MSVC_ARM64
    static inline bool nvarray_arm64_extreme_fpcr_supported() {
        const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
        return !(fpcr & (UINT64_C(3) << 24 | UINT64_C(0x1f) << 8 |
                         UINT64_C(1) << 15 | UINT64_C(3)));
    }
    #endif

    static inline bool nvarray_ordered_search_fp_supported() {
    #if NVARRAY_MSVC_ARM64
        return nvarray_arm64_extreme_fpcr_supported();
    #else
        return nvarray_default_mxcsr();
    #endif
    }

    #if NVARRAY_IEEE_BINARY64
    static inline int nvarray_bounded_float_bucket(const double *source, bool merge_signed_zero = false,
                                                  bool bucket_quiet_nan = false) {
        uint64_t bits;
        memcpy(&bits, source, sizeof(bits));
        if (!bits || (merge_signed_zero && bits == UINT64_C(0x8000000000000000))) return 127;
        const int exponent = static_cast<int>((bits >> 52) & 0x7ff) - 1023;
        if (bucket_quiet_nan && exponent == 1024 && (bits & UINT64_C(0x0008000000000000))) return 255;
        if (exponent < 0 || exponent > 6) return -1;
        const int shift = 52 - exponent;
        const uint64_t mantissa = (bits & UINT64_C(0x000fffffffffffff)) |
                                  UINT64_C(0x0010000000000000);
        if (mantissa & ((UINT64_C(1) << shift) - 1)) return -1;
        const int value = static_cast<int>(mantissa >> shift);
        return bits >> 63 ? 127 - value : 127 + value;
    }

    static bool nvarray_count_float_buckets(const double *source, Py_ssize_t count,
                                            Py_ssize_t *counts, unsigned char *buckets = nullptr) {
        for (Py_ssize_t i = 0; i < count; ++i) {
            const int bucket = nvarray_bounded_float_bucket(source + i);
            if (bucket < 0) return false;
            ++counts[bucket];
            if (buckets) buckets[i] = static_cast<unsigned char>(bucket);
        }
        return true;
    }
    #endif

    static bool nvarray_sort_float_values(const double *source, double *target,
                                          Py_ssize_t count) {
    #if NVARRAY_IEEE_BINARY64
        // Equal values have identical representations in this bounded domain.
        Py_ssize_t counts[255] = {};
        if (!nvarray_count_float_buckets(source, count, counts)) return false;
        for (int value = -127; value <= 127; ++value) {
            const Py_ssize_t occurrences = counts[value + 127];
            std::fill_n(target, occurrences, static_cast<double>(value));
            target += occurrences;
        }
        return true;
    #else
        return false;
    #endif
    }

    static bool nvarray_argsort_float_values(const double *source, int64_t *target,
                                             Py_ssize_t count, bool descending) {
    #if NVARRAY_IEEE_BINARY64
        if (nvarray_bounded_float_bucket(source) < 0 ||
            nvarray_bounded_float_bucket(source + count - 1) < 0) return false;
        Py_ssize_t offsets[255] = {};
        std::vector<unsigned char> buckets(count);
        if (!nvarray_count_float_buckets(source, count, offsets, buckets.data())) return false;
        Py_ssize_t prefix = 0;
        for (int i = 0; i < 255; ++i) {
            const int bucket = descending ? 254 - i : i;
            const Py_ssize_t occurrences = offsets[bucket];
            offsets[bucket] = prefix;
            prefix += occurrences;
        }
        for (Py_ssize_t i = 0; i < count; ++i)
            target[offsets[buckets[i]]++] = i;
        return true;
    #else
        return false;
    #endif
    }

    #if !NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && (NVARRAY_DARWIN_ARM64 || \
        NVARRAY_MSVC_ARM64 || (defined(__linux__) && defined(__aarch64__)))
    #define NVARRAY_ARM64_PAIR_BUCKETS 1
    #else
    #define NVARRAY_ARM64_PAIR_BUCKETS 0
    #endif
    #if NVARRAY_ARM64_PAIR_BUCKETS
    static inline int nvarray_pair_bucket(const double *source) {
        return nvarray_bounded_float_bucket(source, true, true);
    }

    static inline int nvarray_pair_bucket(const int64_t *source) {
        const int64_t value = *source;
        return value >= -127 && value <= 127 ? static_cast<int>(value) + 127 : -1;
    }

    template <typename T>
    static bool nvarray_bucket_sort_pairs_impl(const T *source, Py_ssize_t row_stride,
                                               Py_ssize_t col_stride, Py_ssize_t rows, int64_t *out) {
        Py_ssize_t first_offsets[256] = {}, second_offsets[256] = {};
        std::vector<uint16_t> buckets(rows);
        for (Py_ssize_t i = 0; i < rows; ++i) {
            const T *pair = source + i * row_stride;
            const int first = nvarray_pair_bucket(pair);
            const int second = nvarray_pair_bucket(pair + col_stride);
            if (first < 0 || second < 0) return false;
            ++first_offsets[first];
            ++second_offsets[second];
            buckets[i] = static_cast<uint16_t>((first << 8) | second);
        }
        Py_ssize_t first_prefix = 0, second_prefix = 0;
        for (int bucket = 0; bucket < 256; ++bucket) {
            const Py_ssize_t first_count = first_offsets[bucket];
            const Py_ssize_t second_count = second_offsets[bucket];
            first_offsets[bucket] = first_prefix;
            second_offsets[bucket] = second_prefix;
            first_prefix += first_count;
            second_prefix += second_count;
        }
        // Stable passes from the second column to the first preserve input ties.
        std::vector<int64_t> by_second(rows);
        for (Py_ssize_t i = 0; i < rows; ++i)
            by_second[second_offsets[buckets[i] & 0xff]++] = i;
        for (const int64_t index : by_second)
            out[first_offsets[buckets[index] >> 8]++] = index;
        return true;
    }
    #endif

    static bool nvarray_bucket_sort_pairs(const void *source, Py_ssize_t row_stride,
                                          Py_ssize_t col_stride, Py_ssize_t rows, int kind,
                                          bool has_nan, int64_t *out) {
    #if NVARRAY_ARM64_PAIR_BUCKETS
        if (kind == 0) {
    #if NVARRAY_ARM64_KERNELS
            if (has_nan && !nvarray_arm64_libm::default_mode()) return false;
    #else
            if (has_nan) return false;
    #endif
            return nvarray_bucket_sort_pairs_impl(static_cast<const double *>(source),
                                                  row_stride, col_stride, rows, out);
        }
        if (kind == 1)
            return nvarray_bucket_sort_pairs_impl(static_cast<const int64_t *>(source),
                                                  row_stride, col_stride, rows, out);
    #endif
        return false;
    }
    #undef NVARRAY_ARM64_PAIR_BUCKETS

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template <bool speculative>
    static inline float64x2_t nvarray_extreme_load(const double *source, uint64x2_t *nan) {
        if (speculative) return vld1q_f64(source);
        uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source));
        uint64x2_t mask = vcgtq_u64(vandq_u64(bits, vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                                    vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        *nan = vorrq_u64(*nan, mask);
        /* Avoid comparing signaling NaNs before falling back to the general reduction. */
        return vreinterpretq_f64_u64(vbicq_u64(bits, mask));
    }

    template <bool speculative, bool preserve_zero>
    static int nvarray_extreme_loop(const double *source, Py_ssize_t size,
                                    int op, double *result) {
        uint64x2_t nan = vdupq_n_u64(0);
        float64x2_t a = nvarray_extreme_load<speculative>(source, &nan);
        float64x2_t b = nvarray_extreme_load<speculative>(source + 2, &nan);
        float64x2_t c = nvarray_extreme_load<speculative>(source + 4, &nan);
        float64x2_t d = nvarray_extreme_load<speculative>(source + 6, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = vminq_f64(a, nvarray_extreme_load<speculative>(source + i, &nan));
                b = vminq_f64(b, nvarray_extreme_load<speculative>(source + i + 2, &nan));
                c = vminq_f64(c, nvarray_extreme_load<speculative>(source + i + 4, &nan));
                d = vminq_f64(d, nvarray_extreme_load<speculative>(source + i + 6, &nan));
            }
            a = vminq_f64(vminq_f64(a, b), vminq_f64(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = vmaxq_f64(a, nvarray_extreme_load<speculative>(source + i, &nan));
                b = vmaxq_f64(b, nvarray_extreme_load<speculative>(source + i + 2, &nan));
                c = vmaxq_f64(c, nvarray_extreme_load<speculative>(source + i + 4, &nan));
                d = vmaxq_f64(d, nvarray_extreme_load<speculative>(source + i + 6, &nan));
            }
            a = vmaxq_f64(vmaxq_f64(a, b), vmaxq_f64(c, d));
        }
        if (speculative) {
            nan = vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(a),
                                       vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                             vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        }
        if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) return 2;
        double x = vgetq_lane_f64(a, 0), y = vgetq_lane_f64(a, 1);
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = source[i];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (preserve_zero && x == 0.0) {
            /* Equal zeros retain the sign of the first occurrence. */
            for (i = 0; i < size; i++) {
                if (source[i] == 0.0) {
                    x = source[i];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    }
    #endif

    #if NVARRAY_X64_SSE2
    static inline __m128d nvarray_extreme_load_sse2(const double *source, __m128d *nan) {
        __m128d value = _mm_loadu_pd(source);
        __m128d mask = _mm_cmpunord_pd(value, value);
        *nan = _mm_or_pd(*nan, mask);
        /* Clear NaN lanes so min/max never operates on (signaling) NaNs. */
        return _mm_andnot_pd(mask, value);
    }

    static inline __m128d nvarray_extreme_strided_load_sse2(const double *source,
                                                            Py_ssize_t step, __m128d *nan) {
        __m128d value = step == 1 ? _mm_loadu_pd(source)
                                  : _mm_set_pd(source[step], source[0]);
        __m128d mask = _mm_cmpunord_pd(value, value);
        *nan = _mm_or_pd(*nan, mask);
        return _mm_andnot_pd(mask, value);
    }

    /* Mirrors nvarray_extreme_loop<false, true>: returns 1 with the extreme,
       or 2 when a NaN was seen so the caller takes the general path. */
    static int nvarray_extreme_loop_sse2(const double *source, Py_ssize_t size,
                                         int op, double *result) {
        __m128d nan = _mm_setzero_pd();
        __m128d a = nvarray_extreme_load_sse2(source, &nan);
        __m128d b = nvarray_extreme_load_sse2(source + 2, &nan);
        __m128d c = nvarray_extreme_load_sse2(source + 4, &nan);
        __m128d d = nvarray_extreme_load_sse2(source + 6, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = _mm_min_pd(a, nvarray_extreme_load_sse2(source + i, &nan));
                b = _mm_min_pd(b, nvarray_extreme_load_sse2(source + i + 2, &nan));
                c = _mm_min_pd(c, nvarray_extreme_load_sse2(source + i + 4, &nan));
                d = _mm_min_pd(d, nvarray_extreme_load_sse2(source + i + 6, &nan));
            }
            a = _mm_min_pd(_mm_min_pd(a, b), _mm_min_pd(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = _mm_max_pd(a, nvarray_extreme_load_sse2(source + i, &nan));
                b = _mm_max_pd(b, nvarray_extreme_load_sse2(source + i + 2, &nan));
                c = _mm_max_pd(c, nvarray_extreme_load_sse2(source + i + 4, &nan));
                d = _mm_max_pd(d, nvarray_extreme_load_sse2(source + i + 6, &nan));
            }
            a = _mm_max_pd(_mm_max_pd(a, b), _mm_max_pd(c, d));
        }
        if (_mm_movemask_pd(nan)) return 2;
        double x = _mm_cvtsd_f64(a);
        double y = _mm_cvtsd_f64(_mm_unpackhi_pd(a, a));
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = source[i];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (x == 0.0) {
            /* Equal zeros retain the sign of the first occurrence. */
            for (i = 0; i < size; i++) {
                if (source[i] == 0.0) {
                    x = source[i];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    }

    /* Row-streaming axis-0 extreme for contiguous columns: accumulates
       column-wise min/max across rows. Returns 2 on any NaN so the caller
       recomputes with its NaN-aware per-column path. */
    static int nvarray_axis0_extreme_sse2(const double *source, double *target,
                                          Py_ssize_t rows, Py_ssize_t columns,
                                          Py_ssize_t row_step, int op) {
        __m128d nan = _mm_setzero_pd();
        Py_ssize_t full = columns & ~(Py_ssize_t)1;
        for (Py_ssize_t column = 0; column < full; column += 2) {
            __m128d value = _mm_loadu_pd(source + column);
            __m128d mask = _mm_cmpunord_pd(value, value);
            nan = _mm_or_pd(nan, mask);
            _mm_storeu_pd(target + column, _mm_andnot_pd(mask, value));
        }
        for (Py_ssize_t row = 1; row < rows; ++row) {
            const double *p = source + row * row_step;
            for (Py_ssize_t column = 0; column < full; column += 2) {
                __m128d value = _mm_loadu_pd(p + column);
                __m128d mask = _mm_cmpunord_pd(value, value);
                nan = _mm_or_pd(nan, mask);
                value = _mm_andnot_pd(mask, value);
                __m128d acc = _mm_loadu_pd(target + column);
                _mm_storeu_pd(target + column,
                              op == 1 ? _mm_min_pd(acc, value) : _mm_max_pd(acc, value));
            }
        }
        if (_mm_movemask_pd(nan)) return 2;
        if (full < columns) {
            double x = 0.0;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const double *p = source + row * row_step + full;
                uint64_t bits;
                memcpy(&bits, p, sizeof(bits));
                if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000))
                    return 2;
                double y = *p;
                if (row == 0 || (op == 1 ? y < x : y > x)) x = y;
            }
            target[full] = x;
        }
        for (Py_ssize_t column = 0; column < columns; ++column) {
            if (target[column] == 0.0) {
                /* Equal zeros retain the sign of the first occurrence. */
                for (Py_ssize_t row = 0; row < rows; ++row) {
                    double y = source[row * row_step + column];
                    if (y == 0.0) {
                        target[column] = y;
                        break;
                    }
                }
            }
        }
        return 1;
    }
    #endif

    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_extreme_has_special_avx2(const double *source, Py_ssize_t size) noexcept {
        const auto zero = _mm256_setzero_si256();
        const auto normal = _mm256_set1_epi64x(INT64_C(0x0010000000000000));
        const auto infinity = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto mask = _mm256_set1_epi64x(INT64_MAX);
        auto bad = zero;
        Py_ssize_t i = 0;
        for (; i + 4 <= size; i += 4) {
            const auto value = _mm256_and_si256(_mm256_loadu_si256(reinterpret_cast<const __m256i *>(source + i)), mask);
            bad = _mm256_or_si256(bad, _mm256_or_si256(_mm256_cmpgt_epi64(value, infinity),
                _mm256_andnot_si256(_mm256_cmpeq_epi64(value, zero), _mm256_cmpgt_epi64(normal, value))));
        }
        if (!_mm256_testz_si256(bad, bad)) return true;
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
            if (mag && (mag < UINT64_C(0x0010000000000000) || mag > UINT64_C(0x7ff0000000000000))) return true;
        }
        return false;
    }
    #endif

    static bool nvarray_extreme_has_special(const double *source, Py_ssize_t size) {
    #if NVARRAY_X64_SSE2 && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
        if (size >= 32 && nvarray_avx2_supported()) return nvarray_extreme_has_special_avx2(source, size);
    #endif
        constexpr uint64_t normal = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        unsigned special = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
            // Unsigned wrap includes subnormals below the normal range. Zeros are safe.
            special |= (magnitude - normal > infinity - normal) & (magnitude != 0);
        }
        return special != 0;
    }

    template <bool Minimum>
    static int nvarray_axis0_extreme_common(const double *source, double *target,
                                            Py_ssize_t rows, Py_ssize_t columns,
                                            Py_ssize_t row_step, Py_ssize_t column_step) {
        if (column_step == -1) source -= columns - 1;
        if (nvarray_extreme_has_special(source, columns)) return 2;
        memcpy(target, source, columns * sizeof(double));
        for (Py_ssize_t row = 1; row < rows; ++row) {
            const double *p = source + row * row_step;
            if (nvarray_extreme_has_special(p, columns)) return 2;
            for (Py_ssize_t i = 0; i < columns; ++i) {
                const double value = p[i];
                if (Minimum ? value < target[i] : value > target[i]) target[i] = value;
            }
        }
        if (column_step == -1) std::reverse(target, target + columns);
        return 1;
    }

    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64)
    template<bool Minimum>
    static int nvarray_axis0_extreme_arm64(const double *source, double *target,
                                           Py_ssize_t rows, Py_ssize_t columns,
                                           Py_ssize_t row_step, Py_ssize_t column_step) {
        if (column_step == -1) source -= columns - 1;
        uint64_t saved_flags;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(saved_flags) :: "memory");
        memcpy(target, source, columns * sizeof(double));

        for (Py_ssize_t row = 1; row < rows; ++row) {
            const double *p = source + row * row_step;
            Py_ssize_t i = 0;
            for (; columns - i >= 2; i += 2) {
                const auto previous = vld1q_f64(target + i);
                const auto value = vld1q_f64(p + i);
                const auto extreme = Minimum ? vminq_f64(previous, value)
                                             : vmaxq_f64(previous, value);
                vst1q_f64(target + i, extreme);
            }
            if (i < columns) {
                // For odd widths, the last pair shares one already processed column.
                const auto previous = vld1q_f64(target + i - 1);
                const auto value = vld1q_f64(p + i - 1);
                const auto extreme = Minimum ? vminq_f64(previous, value)
                                             : vmaxq_f64(previous, value);
                vst1q_f64(target + i - 1, extreme);
            }
        }

        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        for (Py_ssize_t i = 0; i < columns; ++i) {
            uint64_t bits;
            memcpy(&bits, target + i, sizeof(bits));
            if ((bits & magnitude) > infinity) {
                __asm__ volatile ("msr fpsr, %0" :: "r"(saved_flags) : "memory");
                return 2;
            }
            if ((bits & magnitude) == 0) {
                // Minimum and maximum retain the first zero's sign.
                for (Py_ssize_t row = 0; row < rows; ++row) {
                    double value = source[row * row_step + i];
                    if (value == 0.0) {
                        target[i] = value;
                        break;
                    }
                }
            }
        }
        if (column_step == -1) std::reverse(target, target + columns);
        return 1;
    }
    #endif

    // GCC on ARM64 can generate a slower inner loop when it inlines this
    // helper into the reduction dispatcher.
    #if defined(__aarch64__) && defined(__GNUC__) && !defined(__clang__)
    __attribute__((noinline))
    #endif
    static int nvarray_axis0_extreme(const double *source, double *target,
                                     Py_ssize_t rows, Py_ssize_t columns,
                                     Py_ssize_t row_step, Py_ssize_t column_step, int op) {
    #if NVARRAY_X64_SSE2
        if (column_step == 1)
            return nvarray_axis0_extreme_sse2(source, target, rows, columns, row_step, op);
        const unsigned saved = _mm_getcsr();
        if ((saved & (_MM_MASK_MASK | UINT32_C(0x8040))) != _MM_MASK_MASK) return 0;
        const int status = nvarray_axis0_extreme_sse2(source - (columns - 1), target,
                                                       rows, columns, row_step, op);
        if (status == 1) std::reverse(target, target + columns);
        else _mm_setcsr(saved);
        return status;
    #elif NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
        if (column_step == -1) source -= columns - 1;
        uint64x2_t nan = vdupq_n_u64(0);
        for (Py_ssize_t column = 0; column < columns; column += 2) {
            // An odd last column shares a load with its preceding column.
            const Py_ssize_t pair = column + 1 < columns ? column : column - 1;
            const double *p = source + pair;
            float64x2_t acc = nvarray_extreme_load<false>(p, &nan);
            if (op == 1) {
                for (Py_ssize_t row = 1; row < rows; ++row) {
                    p += row_step;
                    float64x2_t value = nvarray_extreme_load<false>(p, &nan);
                    acc = vbslq_f64(vcltq_f64(value, acc), value, acc);
                }
            } else {
                for (Py_ssize_t row = 1; row < rows; ++row) {
                    p += row_step;
                    float64x2_t value = nvarray_extreme_load<false>(p, &nan);
                    acc = vbslq_f64(vcgtq_f64(value, acc), value, acc);
                }
            }
            if (column_step == 1)
                vst1q_f64(target + pair, acc);
            else
                vst1q_f64(target + columns - pair - 2, vextq_f64(acc, acc, 1));
        }
        return (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) ? 2 : 1;
    #else
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM64_LIBM || NVARRAY_DARWIN_ARM64)
        if (rows >= 8 && columns >= 16 && nvarray_arm64_libm::default_mode())
            return op == 1
                ? nvarray_axis0_extreme_arm64<true>(source, target, rows, columns, row_step, column_step)
                : nvarray_axis0_extreme_arm64<false>(source, target, rows, columns, row_step, column_step);
    #endif
        return op == 1
            ? nvarray_axis0_extreme_common<true>(source, target, rows, columns, row_step, column_step)
            : nvarray_axis0_extreme_common<false>(source, target, rows, columns, row_step, column_step);
    #endif
    }

    template<bool Minimum>
    static void nvarray_axis0_int_extreme_blocked(const int64_t *source, int64_t *target,
                                                  Py_ssize_t rows, Py_ssize_t columns,
                                                  Py_ssize_t row_step) noexcept {
        // Independent columns let the compiler vectorize signed comparisons.
        constexpr Py_ssize_t width = 16;
        Py_ssize_t column = 0;
        for (; columns - column >= width; column += width) {
            int64_t extrema[width];
            memcpy(extrema, source + column, sizeof(extrema));
            for (Py_ssize_t row = 1; row < rows; ++row) {
                const int64_t *values = source + column + row * row_step;
                for (Py_ssize_t lane = 0; lane < width; ++lane) {
                    const int64_t value = values[lane];
                    const int64_t prior = extrema[lane];
                    extrema[lane] = Minimum ? std::min(prior, value) : std::max(prior, value);
                }
            }
            memcpy(target + column, extrema, sizeof(extrema));
        }
        for (; column < columns; ++column) {
            int64_t extreme = source[column];
            for (Py_ssize_t row = 1; row < rows; ++row) {
                const int64_t value = source[column + row * row_step];
                extreme = Minimum ? std::min(extreme, value) : std::max(extreme, value);
            }
            target[column] = extreme;
        }
    }

    static void nvarray_axis0_int_extreme(const int64_t *source, int64_t *target,
                                          Py_ssize_t rows, Py_ssize_t columns,
                                          Py_ssize_t row_step, Py_ssize_t column_step,
                                          int op) noexcept {
        if (column_step == -1) source -= columns - 1;
        if (op == 1) {
    #if NVARRAY_X64_VARIABLE_SHIFT
            if (nvarray_avx2_supported())
                nvarray_axis0_int_extreme_avx2<true>(source, target, rows, columns, row_step);
            else
    #endif
                nvarray_axis0_int_extreme_blocked<true>(source, target, rows, columns, row_step);
        } else {
    #if NVARRAY_X64_VARIABLE_SHIFT
            if (nvarray_avx2_supported())
                nvarray_axis0_int_extreme_avx2<false>(source, target, rows, columns, row_step);
            else
    #endif
                nvarray_axis0_int_extreme_blocked<false>(source, target, rows, columns, row_step);
        }
        if (column_step == -1) std::reverse(target, target + columns);
    }

    static int nvarray_extreme_neon(const double *source, Py_ssize_t size,
                                   int op, double *result) {
    #if NVARRAY_MSVC_ARM64
        if (size < 8 || !nvarray_arm64_extreme_fpcr_supported()) return 0;
        const uint64_t fpsr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
        int status = nvarray_extreme_loop<true, true>(source, size, op, result);
        if (status == 2) _WriteStatusReg(ARM64_FPSR, fpsr);
        return status;
    #elif NVARRAY_ARM_NEON
        if (size < 8) return 0;
    #if NVARRAY_IEEE_BINARY64 && (defined(__GNUC__) || defined(__clang__))
        uint64_t fpcr, fpsr;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        if (!(fpcr & (UINT64_C(1) << 24 | UINT64_C(3) |
                      UINT64_C(0x1f) << 8 | UINT64_C(1) << 15))) {
            __asm__ volatile ("mrs %0, fpsr" : "=r"(fpsr) :: "memory");
            int status = nvarray_extreme_loop<true, true>(source, size, op, result);
            if (status == 2)
                __asm__ volatile ("msr fpsr, %0" :: "r"(fpsr) : "memory");
            return status;
        }
    #endif
        return nvarray_extreme_loop<false, true>(source, size, op, result);
    #elif NVARRAY_X64_SSE2
        if (size < 8) return 0;
        return nvarray_extreme_loop_sse2(source, size, op, result);
    #else
        return 0;
    #endif
    }

    template<bool Maximum>
    static inline uint64_t nvarray_arg_extreme_key(const double *value, uint64_t &special) noexcept {
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t normal = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        uint64_t bits;
        memcpy(&bits, value, sizeof(bits));
        const uint64_t magnitude = bits & ~sign;
        // The scalar comparisons retain the platform's NaN and subnormal behavior.
        special |= (magnitude - normal > infinity - normal) & (magnitude != 0);
        const uint64_t key = bits ^ (sign | (uint64_t{0} - (bits >> 63)));
        return Maximum ? key : ~key;
    }

    template<bool Maximum>
    static bool nvarray_arg_extreme_ranked(
        const double *source, Py_ssize_t size, bool reversed, Py_ssize_t *index
    ) noexcept {
        constexpr int lanes = 8;
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        uint64_t best[lanes] = {}, special = 0;
        Py_ssize_t i = 0;
        for (; size - i >= lanes; i += lanes)
            for (int lane = 0; lane < lanes; ++lane)
                best[lane] = std::max(best[lane], nvarray_arg_extreme_key<Maximum>(
                    source + i + lane, special));
        uint64_t key = *std::max_element(best, best + lanes);
        for (; i < size; ++i)
            key = std::max(key, nvarray_arg_extreme_key<Maximum>(source + i, special));
        if (special) return false;

        if (!Maximum) key = ~key;
        const uint64_t bits = key ^ (key >= sign ? sign : UINT64_MAX);
        double extreme;
        memcpy(&extreme, &bits, sizeof(extreme));
        // Floating equality treats both zero signs as ties.
        const double *start = reversed ? source + size - 1 : source;
        const Py_ssize_t step = reversed ? -1 : 1;
        for (i = 0; size - i >= 16; i += 16) {
            unsigned any_match = 0;
            for (int j = 0; j < 16; ++j) any_match |= start[(i + j) * step] == extreme;
            if (any_match) break;
        }
        for (; i < size; ++i) {
            if (start[i * step] == extreme) {
                *index = i;
                return true;
            }
        }
        return false;
    }

    static bool nvarray_arg_extreme_common(
        const double *source, Py_ssize_t size, bool maximum, bool reversed, Py_ssize_t *index
    ) noexcept {
        return maximum ? nvarray_arg_extreme_ranked<true>(source, size, reversed, index)
                       : nvarray_arg_extreme_ranked<false>(source, size, reversed, index);
    }

    static int nvarray_arg_extreme_neon(const double *source, Py_ssize_t size,
                                       int find_max, Py_ssize_t *index) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_MSVC_ARM64 || \
        (NVARRAY_ARM_NEON && \
         (defined(__GNUC__) || defined(__clang__))))
        double extreme;
    #if NVARRAY_MSVC_ARM64
        if (nvarray_extreme_neon(source, size, find_max ? 2 : 1, &extreme) != 1) return 0;
    #else
        uint64_t fpcr, fpsr;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        if (fpcr & (UINT64_C(1) << 24 | UINT64_C(3) |
                    UINT64_C(0x1f) << 8 | UINT64_C(1) << 15)) return 0;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(fpsr) :: "memory");
        if (nvarray_extreme_loop<true, false>(source, size, find_max ? 2 : 1, &extreme) != 1) {
            __asm__ volatile ("msr fpsr, %0" :: "r"(fpsr) : "memory");
            return 0;
        }
    #endif
        float64x2_t target = vdupq_n_f64(extreme);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint64x2_t matches = vorrq_u64(
                vorrq_u64(vceqq_f64(vld1q_f64(source + i), target),
                           vceqq_f64(vld1q_f64(source + i + 2), target)),
                vorrq_u64(vceqq_f64(vld1q_f64(source + i + 4), target),
                           vceqq_f64(vld1q_f64(source + i + 6), target)));
            if (vgetq_lane_u64(matches, 0) | vgetq_lane_u64(matches, 1)) {
                for (Py_ssize_t j = 0; j < 8; j++) {
                    if (source[i + j] == extreme) {
                        *index = i + j;
                        return 1;
                    }
                }
            }
        }
        for (; i < size; i++) {
            if (source[i] == extreme) {
                *index = i;
                return 1;
            }
        }
    #elif NVARRAY_X64_SSE2
        double extreme;
        if (size < 8 || nvarray_extreme_loop_sse2(source, size, find_max ? 2 : 1, &extreme) != 1)
            return 0;
        __m128d target = _mm_set1_pd(extreme);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128d matches = _mm_or_pd(
                _mm_or_pd(_mm_cmpeq_pd(_mm_loadu_pd(source + i), target),
                          _mm_cmpeq_pd(_mm_loadu_pd(source + i + 2), target)),
                _mm_or_pd(_mm_cmpeq_pd(_mm_loadu_pd(source + i + 4), target),
                          _mm_cmpeq_pd(_mm_loadu_pd(source + i + 6), target)));
            if (_mm_movemask_pd(matches)) {
                for (Py_ssize_t j = 0; j < 8; j++) {
                    if (source[i + j] == extreme) {
                        *index = i + j;
                        return 1;
                    }
                }
            }
        }
        for (; i < size; i++) {
            if (source[i] == extreme) {
                *index = i;
                return 1;
            }
        }
    #endif
        return 0;
    }

    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
    #define NVARRAY_HAVE_NEON_COPY_NAN 1
    #else
    #define NVARRAY_HAVE_NEON_COPY_NAN 0
    #endif
    static int nvarray_copy_check_nan(const double *source, double *target,
                                      Py_ssize_t size) {
        Py_ssize_t i = 0;
        uint64_t found = 0;
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t nan[4] = {vdupq_n_u64(0), vdupq_n_u64(0),
                             vdupq_n_u64(0), vdupq_n_u64(0)};
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 4; j++) {
                float64x2_t value = vld1q_f64(source + i + 2*j);
                nan[j] = vorrq_u64(nan[j], vcgtq_u64(
                    vandq_u64(vreinterpretq_u64_f64(value), magnitude), infinity));
                vst1q_f64(target + i + 2*j, value);
            }
        }
        uint64x2_t any_nan = vorrq_u64(vorrq_u64(nan[0], nan[1]),
                                       vorrq_u64(nan[2], nan[3]));
        found = vgetq_lane_u64(any_nan, 0) | vgetq_lane_u64(any_nan, 1);
    #endif
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            memcpy(target + i, &bits, sizeof(bits));
            found |= (bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000);
        }
        return found != 0;
    }

    #if NVARRAY_ARM_NEON
    template <int op>
    static int64_t nvarray_strided_int_extreme_neon(const int64_t *data, Py_ssize_t size,
                                                    Py_ssize_t step) {
        int64x2_t accum[4] = {vdupq_n_s64(data[0]), vdupq_n_s64(data[0]),
                              vdupq_n_s64(data[0]), vdupq_n_s64(data[0])};
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 4; j++) {
                const int64_t *p = data + (i + 2*j) * step;
                int64x2_t x = step == 1 ? vld1q_s64(p)
                    : vld1q_lane_s64(p + step, vld1q_dup_s64(p), 1);
                uint64x2_t take = op == 1 ? vcltq_s64(x, accum[j]) : vcgtq_s64(x, accum[j]);
                accum[j] = vbslq_s64(take, x, accum[j]);
            }
        }
        int64_t result = data[0];
        for (int j = 0; j < 4; j++) {
            int64_t a = vgetq_lane_s64(accum[j], 0);
            int64_t b = vgetq_lane_s64(accum[j], 1);
            if (op == 1 ? a < result : a > result) result = a;
            if (op == 1 ? b < result : b > result) result = b;
        }
        for (; i < size; i++) {
            int64_t x = data[i * step];
            if (op == 1 ? x < result : x > result) result = x;
        }
        return result;
    }
    #endif

    template <bool Maximum>
    static void nvarray_integer_extreme_pair(const int64_t *left, const int64_t *right,
                                             int64_t *out, Py_ssize_t size) {
        constexpr Py_ssize_t width = 8;
        Py_ssize_t i = 0;
        for (; i <= size - width; i += width) {
            for (Py_ssize_t j = 0; j < width; ++j) {
                const int64_t a = left[i + j], b = right[i + j];
                out[i + j] = (Maximum ? a > b : a < b) ? a : b;
            }
        }
        for (; i < size; ++i) {
            const int64_t a = left[i], b = right[i];
            out[i] = (Maximum ? a > b : a < b) ? a : b;
        }
    }

    static void nvarray_contiguous_int_extreme(const int64_t *left, const int64_t *right,
                                               int64_t *out, Py_ssize_t size, int op) {
        if (op == 0) nvarray_integer_extreme_pair<true>(left, right, out, size);
        else nvarray_integer_extreme_pair<false>(left, right, out, size);
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<bool Maximum, bool Reverse = false>
    static void nvarray_disjoint_int_extreme_neon(const int64_t *left, const int64_t *right,
                                                  int64_t *__restrict out, Py_ssize_t size) {
        constexpr Py_ssize_t width = 16;
        Py_ssize_t i = 0;
        for (; size - i >= width; i += width) {
            for (Py_ssize_t j = 0; j < width; j += 2) {
                const auto a = vld1q_s64(left + i + j);
                const auto b = vld1q_s64(right + i + j);
                const auto choose_left = Maximum ? vcgtq_s64(a, b) : vcltq_s64(a, b);
                const auto values = vbslq_s64(choose_left, a, b);
                if (Reverse)
                    vst1q_s64(out + size - i - j - 2, vextq_s64(values, values, 1));
                else
                    vst1q_s64(out + i + j, values);
            }
        }
        if (Reverse) {
            nvarray_integer_extreme_pair<Maximum>(left + i, right + i, out, size - i);
            std::reverse(out, out + size - i);
        } else {
            nvarray_integer_extreme_pair<Maximum>(left + i, right + i, out + i, size - i);
        }
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<bool Maximum>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static void nvarray_disjoint_int_extreme_avx2(const int64_t *left, const int64_t *right,
                                                 int64_t *__restrict out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            for (int lane = 0; lane < 16; lane += 4) {
                const auto a = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(left + i + lane));
                const auto b = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(right + i + lane));
                const auto choose_left = Maximum ? _mm256_cmpgt_epi64(a, b)
                                                 : _mm256_cmpgt_epi64(b, a);
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(out + i + lane),
                                    _mm256_blendv_epi8(b, a, choose_left));
            }
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        for (; i < size; ++i) {
            const auto a = left[i], b = right[i];
            out[i] = (Maximum ? a > b : a < b) ? a : b;
        }
    }
    #endif

    static bool nvarray_disjoint_int_extreme_x64(
        const int64_t *left, const int64_t *right, int64_t *__restrict out,
        Py_ssize_t size, int op) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (left != right && nvarray_avx2_supported()) {
            if (op == 0) nvarray_disjoint_int_extreme_avx2<true>(left, right, out, size);
            else nvarray_disjoint_int_extreme_avx2<false>(left, right, out, size);
            return true;
        }
    #endif
        return false;
    }

    static void nvarray_disjoint_int_extreme(const int64_t *left, const int64_t *right,
                                             int64_t *__restrict out, Py_ssize_t size, int op) {
        if (left == right) {
            memcpy(out, left, size * sizeof(int64_t));
            return;
        }
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (size >= 16) {
            if (op == 0) nvarray_disjoint_int_extreme_neon<true>(left, right, out, size);
            else nvarray_disjoint_int_extreme_neon<false>(left, right, out, size);
            return;
        }
    #endif
        nvarray_contiguous_int_extreme(left, right, out, size, op);
    }

    static void nvarray_disjoint_int_extreme_reversed(const int64_t *left, const int64_t *right,
                                                      int64_t *__restrict out,
                                                      Py_ssize_t size, int op) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (size >= 16) {
            if (op == 0) nvarray_disjoint_int_extreme_neon<true, true>(left, right, out, size);
            else nvarray_disjoint_int_extreme_neon<false, true>(left, right, out, size);
            return;
        }
    #endif
        if (left == right) {
            std::reverse_copy(left, left + size, out);
            return;
        }
        nvarray_disjoint_int_extreme(left, right, out, size, op);
        std::reverse(out, out + size);
    }

    template<bool Maximum>
    static void nvarray_opposite_int_extreme_pair(const int64_t *forward, const int64_t *backward,
                                                  int64_t *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        constexpr Py_ssize_t width = 16;
        for (; size - i >= width; i += width) {
            for (Py_ssize_t j = 0; j < width; j += 2) {
                const auto a = vld1q_s64(forward + i + j);
                const auto adjacent = vld1q_s64(backward + size - i - j - 2);
                const auto b = vextq_s64(adjacent, adjacent, 1);
                const auto choose_forward = Maximum ? vcgtq_s64(a, b) : vcltq_s64(a, b);
                vst1q_s64(out + i + j, vbslq_s64(choose_forward, a, b));
            }
        }
    #endif
        for (; i < size; ++i) {
            const int64_t a = forward[i], b = backward[size - i - 1];
            out[i] = (Maximum ? a > b : a < b) ? a : b;
        }
    }

    static void nvarray_opposite_int_extreme(const int64_t *forward, const int64_t *backward,
                                             int64_t *out, Py_ssize_t size, int op) {
        if (op == 0) nvarray_opposite_int_extreme_pair<true>(forward, backward, out, size);
        else nvarray_opposite_int_extreme_pair<false>(forward, backward, out, size);
    }

    static int64_t nvarray_strided_int_extreme(const int64_t *data, Py_ssize_t size,
                                               Py_ssize_t step, int op) {
    #if NVARRAY_ARM_NEON
        return op == 1 ? nvarray_strided_int_extreme_neon<1>(data, size, step)
                       : nvarray_strided_int_extreme_neon<2>(data, size, step);
    #else
        int64_t a = data[0], b = a, c = a, d = a;
        Py_ssize_t i = 0;
        if (op == 1) {
            for (; i <= size - 4; i += 4) {
                int64_t w = data[i * step], x = data[(i + 1) * step];
                int64_t y = data[(i + 2) * step], z = data[(i + 3) * step];
                if (w < a) a = w;
                if (x < b) b = x;
                if (y < c) c = y;
                if (z < d) d = z;
            }
            if (b < a) a = b;
            if (c < a) a = c;
            if (d < a) a = d;
            for (; i < size; i++) if (data[i * step] < a) a = data[i * step];
        } else {
            for (; i <= size - 4; i += 4) {
                int64_t w = data[i * step], x = data[(i + 1) * step];
                int64_t y = data[(i + 2) * step], z = data[(i + 3) * step];
                if (w > a) a = w;
                if (x > b) b = x;
                if (y > c) c = y;
                if (z > d) d = z;
            }
            if (b > a) a = b;
            if (c > a) a = c;
            if (d > a) a = d;
            for (; i < size; i++) if (data[i * step] > a) a = data[i * step];
        }
        return a;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_logical_and_avx2(const double *left, const double *right,
                                              unsigned char *out, Py_ssize_t size,
                                              int *signaling) noexcept {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto quiet = _mm256_set1_epi64x(INT64_C(0x0008000000000000));
        const auto zero = _mm256_setzero_si256();
        const auto select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                          0, 0, 0, 0, 0, 0, 0, 0);
        const auto one = _mm_set1_epi8(1);
        auto invalid = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 8; j += 4) {
                const auto a = _mm256_loadu_pd(left + i + j);
                const auto b = _mm256_loadu_pd(right + i + j);
                const auto ai = _mm256_castpd_si256(a);
                const auto bi = _mm256_castpd_si256(b);
                const auto az = _mm256_cmpeq_epi64(_mm256_and_si256(ai, magnitude), zero);
                const auto bz = _mm256_cmpeq_epi64(_mm256_and_si256(bi, magnitude), zero);
                const auto an = _mm256_castpd_si256(_mm256_cmp_pd(a, a, _CMP_UNORD_Q));
                const auto bn = _mm256_castpd_si256(_mm256_cmp_pd(b, b, _CMP_UNORD_Q));
                const auto aq = _mm256_cmpeq_epi64(_mm256_and_si256(ai, quiet), zero);
                const auto bq = _mm256_cmpeq_epi64(_mm256_and_si256(bi, quiet), zero);
                invalid = _mm256_or_si256(invalid, _mm256_or_si256(
                    _mm256_and_si256(an, aq), _mm256_andnot_si256(az, _mm256_and_si256(bn, bq))));
                mask |= (~_mm256_movemask_pd(_mm256_castsi256_pd(_mm256_or_si256(az, bz))) & 15) << j;
            }
            const auto spread = _mm_set1_epi8(static_cast<char>(mask));
            const auto bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + i), bytes);
        }
        *signaling = _mm256_movemask_epi8(invalid) != 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static int nvarray_can_defer_contiguous_divide(void);

    static Py_ssize_t nvarray_logical_and_neon(const double *left, const double *right,
                                               unsigned char *out, Py_ssize_t size,
                                               int *signaling) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        if (size >= 16 && nvarray_can_defer_contiguous_divide()) {
            Py_ssize_t i = 0;
            for (; i <= size - 8; i += 8) {
                uint64x2_t masks[4];
                for (int j = 0; j < 4; ++j) {
                    const auto left_zero = vceqzq_f64(vld1q_f64(left + i + j * 2));
                    // Mask the right operand in lanes where AND short-circuits.
                    const auto active = vbicq_u64(
                        vreinterpretq_u64_f64(vld1q_f64(right + i + j * 2)), left_zero);
                    masks[j] = vbicq_u64(vdupq_n_u64(UINT64_MAX),
                        vceqzq_f64(vreinterpretq_f64_u64(active)));
                }
                nvarray_store_bool_masks(out + i, masks);
            }
            // Quiet compares recorded signaling NaNs in the sticky flag.
            *signaling = 0;
            return i;
        }
    #endif
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        // Unsigned subtraction detects the contiguous signaling-NaN bit range.
        const uint64x2_t snan_base = vdupq_n_u64(UINT64_C(0x7ff0000000000001));
        const uint64x2_t snan_count = vdupq_n_u64(UINT64_C(0x0007ffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        Py_ssize_t i = 0;
        if (left == right) {
            for (; i <= size - 8; i += 8) {
                uint32x2_t values[4];
                for (int j = 0; j < 4; j++) {
                    uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                    invalid = vorrq_u64(invalid, vcltq_u64(vsubq_u64(a, snan_base), snan_count));
                    values[j] = vmovn_u64(vcgtq_u64(a, zero));
                }
                uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
                uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
                vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
            }
            *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
            return i;
        }
        // A combined magnitude no greater than infinity excludes signaling NaNs.
        // False positives fall back to the full per-element check.
        for (; i <= size - 8; i += 8) {
            uint32x2_t values[4];
            uint64x2_t combined = zero;
            for (int j = 0; j < 4; j++) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                uint64x2_t b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j)), magnitude);
                uint64x2_t at = vcgtq_u64(a, zero);
                uint64x2_t bt = vcgtq_u64(b, zero);
                combined = vorrq_u64(combined, vorrq_u64(a, b));
                values[j] = vmovn_u64(vandq_u64(at, bt));
            }
            if (vgetq_lane_u64(combined, 0) > UINT64_C(0x7ff0000000000000) ||
                    vgetq_lane_u64(combined, 1) > UINT64_C(0x7ff0000000000000))
                break;
            uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
            uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
            vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
        }
        for (; i <= size - 8; i += 8) {
            uint32x2_t values[4];
            for (int j = 0; j < 4; j++) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                uint64x2_t b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j)), magnitude);
                uint64x2_t at = vcgtq_u64(a, zero);
                uint64x2_t bt = vcgtq_u64(b, zero);
                uint64x2_t as = vcltq_u64(vsubq_u64(a, snan_base), snan_count);
                uint64x2_t bs = vcltq_u64(vsubq_u64(b, snan_base), snan_count);
                invalid = vorrq_u64(invalid, vorrq_u64(as, vandq_u64(at, bs)));
                values[j] = vmovn_u64(vandq_u64(at, bt));
            }
            uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
            uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
            vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
        return i;
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK && nvarray_avx2_supported())
            return nvarray_logical_and_avx2(left, right, out, size, signaling);
    #endif
        const __m128i magnitude = _mm_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const __m128i quiet = _mm_set1_epi64x(INT64_C(0x0008000000000000));
        const __m128i select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                             0, 0, 0, 0, 0, 0, 0, 0);
        const __m128i one = _mm_set1_epi8(1);
        const __m128i izero = _mm_setzero_si128();
        __m128i invalid = izero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 4; ++j) {
                __m128d av = _mm_loadu_pd(left + i + 2*j);
                __m128d bv = _mm_loadu_pd(right + i + 2*j);
                __m128i snan_a = _mm_castpd_si128(_mm_cmpunord_pd(av, av));
                __m128i snan_b = _mm_castpd_si128(_mm_cmpunord_pd(bv, bv));
                __m128i qa = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(av), quiet), izero);
                __m128i qb = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(bv), quiet), izero);
                snan_a = _mm_and_si128(snan_a, _mm_shuffle_epi32(qa, _MM_SHUFFLE(3, 3, 1, 1)));
                snan_b = _mm_and_si128(snan_b, _mm_shuffle_epi32(qb, _MM_SHUFFLE(3, 3, 1, 1)));
                __m128i za = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(av), magnitude), izero);
                za = _mm_and_si128(za, _mm_shuffle_epi32(za, _MM_SHUFFLE(2, 3, 0, 1)));
                __m128i zb = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(bv), magnitude), izero);
                zb = _mm_and_si128(zb, _mm_shuffle_epi32(zb, _MM_SHUFFLE(2, 3, 0, 1)));
                /* Right-side signaling NaNs count only when the left is true. */
                invalid = _mm_or_si128(invalid, _mm_or_si128(
                    snan_a, _mm_andnot_si128(za, snan_b)));
                mask |= (~_mm_movemask_pd(_mm_castsi128_pd(
                    _mm_or_si128(za, zb))) & 3) << (2*j);
            }
            __m128i spread = _mm_set1_epi8((char)mask);
            __m128i bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64((__m128i *)(out + i), bytes);
        }
        *signaling = _mm_movemask_epi8(invalid) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64)
    template <bool pair>
    static Py_ssize_t nvarray_logical_xor_quiet(const double *left, const double *right,
                                                unsigned char *out, Py_ssize_t size, int scalar) {
        const uint64x2_t bound_zero = vdupq_n_u64(scalar ? 0 : UINT64_MAX);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint64x2_t masks[4];
            for (int j = 0; j < 4; ++j) {
                const uint64x2_t a = vceqzq_f64(vld1q_f64(left + i + 2*j));
                const uint64x2_t b = pair ? vceqzq_f64(vld1q_f64(right + i + 2*j)) : bound_zero;
                masks[j] = veorq_u64(a, b);
            }
            nvarray_store_bool_masks(out + i, masks);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_logical_xor_scalar_neon(const double *source, unsigned char *out,
                                                       Py_ssize_t size, int scalar) {
    #if NVARRAY_MSVC_ARM64
        if (size >= 16 && nvarray_arm64_extreme_fpcr_supported())
            return nvarray_logical_xor_quiet<false>(source, nullptr, out, size, scalar);
    #endif
        return 0;
    }

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    template<bool Deferred, bool Reverse = false>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_logical_xor_avx2(
            const double *left, const double *right, unsigned char *out, Py_ssize_t size,
            int *signaling) noexcept {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto quiet = _mm256_set1_epi64x(INT64_C(0x0008000000000000));
        const auto infinity = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto quiet_nan = _mm256_set1_epi64x(INT64_C(0x7ff8000000000000));
        const auto zero = _mm256_setzero_si256();
        const auto select = Reverse
            ? _mm_setr_epi8((char)128, 64, 32, 16, 8, 4, 2, 1, 0, 0, 0, 0, 0, 0, 0, 0)
            : _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128, 0, 0, 0, 0, 0, 0, 0, 0);
        const auto one = _mm_set1_epi8(1);
        auto invalid = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 8; j += 4) {
                const auto x = _mm256_loadu_pd(left + i + j);
                const auto y = _mm256_loadu_pd(right + i + j);
                const auto a = _mm256_castpd_si256(x);
                const auto b = _mm256_castpd_si256(y);
                const auto a_abs = _mm256_and_si256(a, magnitude);
                const auto b_abs = _mm256_and_si256(b, magnitude);
                if (Deferred) {
                    const auto a_signaling = _mm256_and_si256(
                        _mm256_cmpgt_epi64(a_abs, infinity), _mm256_cmpgt_epi64(quiet_nan, a_abs));
                    const auto b_signaling = _mm256_and_si256(
                        _mm256_cmpgt_epi64(b_abs, infinity), _mm256_cmpgt_epi64(quiet_nan, b_abs));
                    invalid = _mm256_or_si256(invalid, _mm256_or_si256(a_signaling, b_signaling));
                } else {
                    const auto a_nan = _mm256_castpd_si256(_mm256_cmp_pd(x, x, _CMP_UNORD_Q));
                    const auto b_nan = _mm256_castpd_si256(_mm256_cmp_pd(y, y, _CMP_UNORD_Q));
                    const auto a_quiet_clear = _mm256_cmpeq_epi64(_mm256_and_si256(a, quiet), zero);
                    const auto b_quiet_clear = _mm256_cmpeq_epi64(_mm256_and_si256(b, quiet), zero);
                    invalid = _mm256_or_si256(invalid, _mm256_or_si256(
                        _mm256_and_si256(a_nan, a_quiet_clear), _mm256_and_si256(b_nan, b_quiet_clear)));
                }
                const auto a_zero = _mm256_cmpeq_epi64(a_abs, zero);
                const auto b_zero = _mm256_cmpeq_epi64(b_abs, zero);
                mask |= _mm256_movemask_pd(_mm256_castsi256_pd(_mm256_xor_si256(a_zero, b_zero))) << j;
            }
            const auto spread = _mm_set1_epi8(static_cast<char>(mask));
            const auto bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + (Reverse ? size - i - 8 : i)), bytes);
        }
        *signaling = _mm256_movemask_epi8(invalid) != 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_logical_xor_reversed(
            const double *left, const double *right, unsigned char *out, Py_ssize_t size,
            int *signaling) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (size >= 128 && nvarray_avx2_supported())
            return nvarray_logical_xor_avx2<true, true>(left, right, out, size, signaling);
    #endif
        return 0;
    }

    static Py_ssize_t nvarray_logical_xor_neon(const double *left, const double *right,
                                               unsigned char *out, Py_ssize_t size,
                                               int *signaling, bool deferred) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && !NVARRAY_MSVC_ARM64 && \
        (defined(__GNUC__) || defined(__clang__))
        if (size >= 16) {
            constexpr uint64_t nondefault_mode = UINT64_C(0x9f00) | UINT64_C(0xf) << 22 | UINT64_C(3);
            uint64_t fpcr;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
            if (!(fpcr & nondefault_mode)) {
                // NEON compares record signaling NaNs in the sticky invalid flag.
                *signaling = 0;
                return nvarray_logical_xor_quiet<true>(left, right, out, size, 0);
            }
        }
    #endif
        if (deferred) {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
            if (size >= 128 && nvarray_avx2_supported())
                return nvarray_logical_xor_avx2<true>(left, right, out, size, signaling);
    #endif
            return 0;
        }
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    #if NVARRAY_MSVC_ARM64
        if (size >= 16 && nvarray_arm64_extreme_fpcr_supported()) {
            *signaling = 0;
            return nvarray_logical_xor_quiet<true>(left, right, out, size, 0);
        }
    #endif
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t snan_base = vdupq_n_u64(UINT64_C(0x7ff0000000000001));
        const uint64x2_t snan_count = vdupq_n_u64(UINT64_C(0x0007ffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint32x2_t values[4];
            for (int j = 0; j < 4; ++j) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                uint64x2_t b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j)), magnitude);
                invalid = vorrq_u64(invalid, vorrq_u64(
                    vcltq_u64(vsubq_u64(a, snan_base), snan_count),
                    vcltq_u64(vsubq_u64(b, snan_base), snan_count)));
                values[j] = vmovn_u64(veorq_u64(vcgtq_u64(a, zero), vcgtq_u64(b, zero)));
            }
            uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
            uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
            vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
        return i;
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        constexpr unsigned controls = _MM_MASK_MASK | UINT32_C(0x8040);
        if (size >= 128 && (_mm_getcsr() & controls) == _MM_MASK_MASK &&
            nvarray_avx2_supported())
            return nvarray_logical_xor_avx2<false>(left, right, out, size, signaling);
    #endif
        const __m128i magnitude = _mm_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const __m128i quiet = _mm_set1_epi64x(INT64_C(0x0008000000000000));
        const __m128i select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                             0, 0, 0, 0, 0, 0, 0, 0);
        const __m128i one = _mm_set1_epi8(1);
        const __m128i izero = _mm_setzero_si128();
        __m128i invalid = izero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 4; ++j) {
                __m128d av = _mm_loadu_pd(left + i + 2*j);
                __m128d bv = _mm_loadu_pd(right + i + 2*j);
                __m128i nan_a = _mm_castpd_si128(_mm_cmpunord_pd(av, av));
                __m128i nan_b = _mm_castpd_si128(_mm_cmpunord_pd(bv, bv));
                __m128i qa = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(av), quiet), izero);
                __m128i qb = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(bv), quiet), izero);
                qa = _mm_shuffle_epi32(qa, _MM_SHUFFLE(3, 3, 1, 1));
                qb = _mm_shuffle_epi32(qb, _MM_SHUFFLE(3, 3, 1, 1));
                invalid = _mm_or_si128(invalid, _mm_or_si128(
                    _mm_and_si128(nan_a, qa), _mm_and_si128(nan_b, qb)));
                /* Truth is a nonzero magnitude, computed with integer ops. */
                __m128i za = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(av), magnitude), izero);
                za = _mm_and_si128(za, _mm_shuffle_epi32(za, _MM_SHUFFLE(2, 3, 0, 1)));
                __m128i zb = _mm_cmpeq_epi32(
                    _mm_and_si128(_mm_castpd_si128(bv), magnitude), izero);
                zb = _mm_and_si128(zb, _mm_shuffle_epi32(zb, _MM_SHUFFLE(2, 3, 0, 1)));
                mask |= _mm_movemask_pd(_mm_castsi128_pd(
                    _mm_xor_si128(za, zb))) << (2*j);
            }
            __m128i spread = _mm_set1_epi8((char)mask);
            __m128i bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64((__m128i *)(out + i), bytes);
        }
        *signaling = _mm_movemask_epi8(invalid) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    template<bool And>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_logical_float_avx2(
        const double *left, const double *right, unsigned char *out, Py_ssize_t size) noexcept {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto zero = _mm256_setzero_si256();
        const auto select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                          0, 0, 0, 0, 0, 0, 0, 0);
        const auto one = _mm_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 8; j += 4) {
                const auto a = _mm256_castpd_si256(_mm256_loadu_pd(left + i + j));
                const auto b = _mm256_castpd_si256(_mm256_loadu_pd(right + i + j));
                __m256i false_lanes;
                if (And) {
                    const auto za = _mm256_cmpeq_epi64(_mm256_and_si256(a, magnitude), zero);
                    const auto zb = _mm256_cmpeq_epi64(_mm256_and_si256(b, magnitude), zero);
                    false_lanes = _mm256_or_si256(za, zb);
                } else {
                    false_lanes = _mm256_cmpeq_epi64(
                        _mm256_and_si256(_mm256_or_si256(a, b), magnitude), zero);
                }
                mask |= (~_mm256_movemask_pd(_mm256_castsi256_pd(false_lanes)) & 15) << j;
            }
            const auto spread = _mm_set1_epi8(static_cast<char>(mask));
            const auto bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + i), bytes);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    /* Classify float AND/OR with magnitude bits, without floating-point comparisons. */
    static Py_ssize_t nvarray_logical_float_pair(const double *left, const double *right,
                                                 unsigned char *out, Py_ssize_t size,
                                                 int op) {
    #if NVARRAY_MSVC_ARM64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint64x2_t masks[4];
            for (int j = 0; j < 4; ++j) {
                const uint64x2_t a = vandq_u64(
                    vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                const uint64x2_t b = vandq_u64(
                    vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j)), magnitude);
                masks[j] = op == 0 ? vandq_u64(vcgtq_u64(a, zero), vcgtq_u64(b, zero))
                                   : vcgtq_u64(vorrq_u64(a, b), zero);
            }
            nvarray_store_bool_masks(out + i, masks);
        }
        return i;
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (size >= 128 && nvarray_avx2_supported())
            return op == 0 ? nvarray_logical_float_avx2<true>(left, right, out, size)
                           : nvarray_logical_float_avx2<false>(left, right, out, size);
    #endif
        const __m128i magnitude = _mm_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const __m128i select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                             0, 0, 0, 0, 0, 0, 0, 0);
        const __m128i one = _mm_set1_epi8(1);
        const __m128i izero = _mm_setzero_si128();
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 4; ++j) {
                __m128i za = _mm_cmpeq_epi32(_mm_and_si128(
                    _mm_castpd_si128(_mm_loadu_pd(left + i + 2*j)), magnitude), izero);
                za = _mm_and_si128(za, _mm_shuffle_epi32(za, _MM_SHUFFLE(2, 3, 0, 1)));
                __m128i zb = _mm_cmpeq_epi32(_mm_and_si128(
                    _mm_castpd_si128(_mm_loadu_pd(right + i + 2*j)), magnitude), izero);
                zb = _mm_and_si128(zb, _mm_shuffle_epi32(zb, _MM_SHUFFLE(2, 3, 0, 1)));
                /* za/zb mark zero lanes; AND of truths is NOR of zero masks. */
                __m128i truth = op == 0 ? _mm_or_si128(za, zb)
                                        : _mm_and_si128(za, zb);
                mask |= (~_mm_movemask_pd(_mm_castsi128_pd(truth)) & 3) << (2*j);
            }
            __m128i spread = _mm_set1_epi8((char)mask);
            __m128i bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64((__m128i *)(out + i), bytes);
        }
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_logical_not_avx2(
            const double *source, unsigned char *out, Py_ssize_t size,
            int *signaling) noexcept {
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto infinity = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto quiet_nan = _mm256_set1_epi64x(INT64_C(0x7ff8000000000000));
        const auto zero = _mm256_setzero_si256();
        const auto select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                          1, 2, 4, 8, 16, 32, 64, (char)128);
        const auto shuffle = _mm_set_epi64x(INT64_C(0x0101010101010101), 0);
        const auto one = _mm_set1_epi8(1);
        auto invalid = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            int mask = 0;
            for (int lane = 0; lane < 16; lane += 4) {
                const auto bits = _mm256_castpd_si256(_mm256_loadu_pd(source + i + lane));
                const auto mag = _mm256_and_si256(bits, magnitude);
                const auto zeros = _mm256_cmpeq_epi64(mag, zero);
                mask |= _mm256_movemask_pd(_mm256_castsi256_pd(zeros)) << lane;
                const auto above_infinity = _mm256_cmpgt_epi64(mag, infinity);
                const auto below_quiet_nan = _mm256_cmpgt_epi64(quiet_nan, mag);
                invalid = _mm256_or_si256(invalid, _mm256_and_si256(above_infinity, below_quiet_nan));
            }
            const auto spread = _mm_shuffle_epi8(_mm_cvtsi32_si128(mask), shuffle);
            const auto bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), bytes);
        }
        *signaling = _mm256_movemask_epi8(invalid) != 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_logical_not_neon(const double *source, unsigned char *out,
                                               Py_ssize_t size, int *signaling) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t snan_base = vdupq_n_u64(UINT64_C(0x7ff0000000000001));
        const uint64x2_t snan_count = vdupq_n_u64(UINT64_C(0x0007ffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        Py_ssize_t i = 0;
        constexpr Py_ssize_t block_size = 64;
        const uint64x2_t exponent = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        for (; i <= size - block_size; i += block_size) {
            uint64x2_t all = exponent, any = zero;
            for (Py_ssize_t j = 0; j < block_size; j += 8) {
                const auto a = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                const auto b = vreinterpretq_u64_f64(vld1q_f64(source + i + j + 2));
                const auto c = vreinterpretq_u64_f64(vld1q_f64(source + i + j + 4));
                const auto d = vreinterpretq_u64_f64(vld1q_f64(source + i + j + 6));
                all = vandq_u64(all, vandq_u64(vandq_u64(a, b), vandq_u64(c, d)));
                any = vorrq_u64(any, vorrq_u64(vorrq_u64(a, b), vorrq_u64(c, d)));
            }
            // A shared exponent bit excludes zeros. An absent exponent bit excludes NaNs.
            const auto possible = vorrq_u64(vceqq_u64(all, zero),
                vceqq_u64(vandq_u64(any, exponent), exponent));
            if (vgetq_lane_u64(possible, 0) | vgetq_lane_u64(possible, 1)) break;
        }
        if (i) memset(out, 0, i);
        if (size - i >= 128 && nvarray_can_defer_contiguous_divide()) {
            // A quiet zero comparison recognizes signed zeros, preserves
            // subnormal truth, and sets sticky invalid for signaling NaNs.
            const float64x2_t zero_float = vdupq_n_f64(0.0);
            for (; i <= size - 8; i += 8) {
                uint64x2_t masks[4];
                for (int j = 0; j < 4; ++j)
                    masks[j] = vceqq_f64(vld1q_f64(source + i + 2*j), zero_float);
                nvarray_store_bool_masks(out + i, masks);
            }
            *signaling = 0;
            return i;
        }
        for (; i <= size - 8; i += 8) {
            uint32x2_t values[4];
            for (int j = 0; j < 4; ++j) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(source + i + 2*j)), magnitude);
                invalid = vorrq_u64(invalid, vcltq_u64(vsubq_u64(a, snan_base), snan_count));
                values[j] = vmovn_u64(vceqq_u64(a, zero));
            }
            uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
            uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
            vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
        return i;
    #elif NVARRAY_X64_SSE2
        const __m128i magnitude = _mm_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const __m128i exponent = _mm_set1_epi64x(INT64_C(0x7ff0000000000000));
        const __m128i exponent_and_quiet = _mm_set1_epi64x(INT64_C(0x7ff8000000000000));
        const __m128i zero = _mm_setzero_si128();
        const __m128i select = _mm_setr_epi8(1, 2, 4, 8, 16, 32, 64, (char)128,
                                             0, 0, 0, 0, 0, 0, 0, 0);
        const __m128i one = _mm_set1_epi8(1);
        __m128i invalid = zero;
        Py_ssize_t i = 0;
        constexpr int block_size = 64;
        for (; i <= size - block_size; i += block_size) {
            __m128i all = exponent, any = zero;
            for (int j = 0; j < block_size; j += 8) {
                const __m128i a = _mm_castpd_si128(_mm_loadu_pd(source + i + j));
                const __m128i b = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 2));
                const __m128i c = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 4));
                const __m128i d = _mm_castpd_si128(_mm_loadu_pd(source + i + j + 6));
                all = _mm_and_si128(all, _mm_and_si128(_mm_and_si128(a, b), _mm_and_si128(c, d)));
                any = _mm_or_si128(any, _mm_or_si128(_mm_or_si128(a, b), _mm_or_si128(c, d)));
            }
            // A shared exponent bit excludes zeros and an absent exponent
            // bit excludes NaNs. Inspect only the high words of the lanes.
            const __m128i possible = _mm_or_si128(_mm_cmpeq_epi32(all, zero),
                _mm_cmpeq_epi32(_mm_and_si128(any, exponent), exponent));
            if (_mm_movemask_pd(_mm_castsi128_pd(possible))) break;
        }
        if (i) memset(out, 0, i);
        int packed_signaling = 0;
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (size - i >= 128 && nvarray_avx2_supported())
            i += nvarray_logical_not_avx2(source + i, out + i, size - i, &packed_signaling);
    #endif
        for (; i <= size - 8; i += 8) {
            int mask = 0;
            for (int j = 0; j < 4; ++j) {
                const __m128i bits = _mm_castpd_si128(_mm_loadu_pd(source + i + 2*j));
                const __m128i mag = _mm_and_si128(bits, magnitude);
                const __m128i z = _mm_cmpeq_epi32(mag, zero);
                const __m128i zero_pair = _mm_and_si128(
                    z, _mm_shuffle_epi32(z, _MM_SHUFFLE(2, 3, 0, 1)));
                mask |= _mm_movemask_pd(_mm_castsi128_pd(zero_pair)) << (2*j);

                // All exponent bits set, quiet bit clear, and nonzero payload.
                // Keep the caller's deferred invalid handling even with traps enabled.
                const __m128i possible = _mm_cmpeq_epi32(
                    _mm_and_si128(mag, exponent_and_quiet), exponent);
                const __m128i no_payload = _mm_cmpeq_epi32(_mm_andnot_si128(exponent, mag), zero);
                const __m128i no_payload_pair = _mm_and_si128(
                    no_payload, _mm_shuffle_epi32(no_payload, _MM_SHUFFLE(2, 3, 0, 1)));
                invalid = _mm_or_si128(invalid, _mm_andnot_si128(no_payload_pair, possible));
            }
            const __m128i spread = _mm_set1_epi8(static_cast<char>(mask));
            const __m128i bytes = _mm_and_si128(
                _mm_cmpeq_epi8(_mm_and_si128(spread, select), select), one);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(out + i), bytes);
        }
        *signaling = packed_signaling || _mm_movemask_pd(_mm_castsi128_pd(invalid)) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<int Width, bool Normalize = false>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_reverse_copy_avx2(
        const char *source, char *target, Py_ssize_t size) noexcept {
        constexpr int count = 32 / Width;
        const auto reverse_bytes = _mm256_setr_epi8(
            15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0,
            15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0);
        const auto zeros = _mm256_setzero_si256();
        const auto ones = _mm256_set1_epi8(1);
        Py_ssize_t i = 0;
        for (; size - i >= count; i += count) {
            auto values = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(
                source - (i + count - 1) * Width));
            if (Width == 8) {
                values = _mm256_permute4x64_epi64(values, _MM_SHUFFLE(0, 1, 2, 3));
            } else {
                values = _mm256_shuffle_epi8(values, reverse_bytes);
                values = _mm256_permute2x128_si256(values, values, 1);
            }
            if (Normalize) values = _mm256_andnot_si256(_mm256_cmpeq_epi8(values, zeros), ones);
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i * Width), values);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_reverse_copy_prefix(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t width) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT || NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (size < 128) return 0;
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (!nvarray_avx2_supported()) return 0;
    #else
        if (width != 8) return 0;
    #endif
        const uintptr_t first = reinterpret_cast<uintptr_t>(source - (size - 1) * width);
        const uintptr_t output = reinterpret_cast<uintptr_t>(target);
        const uintptr_t distance = first > output ? first - output : output - first;
        if (distance < static_cast<uintptr_t>(size) * width) return 0;
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (width == 8) return nvarray_reverse_copy_avx2<8>(source, target, size);
        return nvarray_reverse_copy_avx2<1>(source, target, size);
    #else
        const auto *input_bytes = reinterpret_cast<const unsigned char *>(source);
        auto *output_bytes = reinterpret_cast<unsigned char *>(target);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            const auto *block = input_bytes - (i + 7) * 8;
            auto *out = output_bytes + i * 8;
            const auto first_pair = vld1q_u8(block);
            const auto second_pair = vld1q_u8(block + 16);
            const auto third_pair = vld1q_u8(block + 32);
            const auto fourth_pair = vld1q_u8(block + 48);
            vst1q_u8(out, vextq_u8(fourth_pair, fourth_pair, 8));
            vst1q_u8(out + 16, vextq_u8(third_pair, third_pair, 8));
            vst1q_u8(out + 32, vextq_u8(second_pair, second_pair, 8));
            vst1q_u8(out + 48, vextq_u8(first_pair, first_pair, 8));
        }
        return i;
    #endif
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_normalize_bool_prefix(const unsigned char *source,
                                                  unsigned char *target,
                                                  Py_ssize_t size, Py_ssize_t step) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        const uint8x16_t zero = vdupq_n_u8(0);
        const uint8x16_t one = vdupq_n_u8(1);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            uint8x16_t values;
            if (step == 1) {
                values = vld1q_u8(source + i);
            } else {
                values = vld1q_u8(source - i - 15);
                values = vrev64q_u8(values);
                values = vextq_u8(values, values, 8);
            }
            vst1q_u8(target + i, vandq_u8(vcgtq_u8(values, zero), one));
        }
        return i;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (step == -1 && size >= 128 && nvarray_avx2_supported()) {
            return nvarray_reverse_copy_avx2<1, true>(
                reinterpret_cast<const char *>(source), reinterpret_cast<char *>(target), size);
        }
        return 0;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_where_bool_x64(
            const unsigned char *left, const unsigned char *right,
            const unsigned char *condition, unsigned char *out, Py_ssize_t size,
            Py_ssize_t step) noexcept {
        const auto zero = _mm_setzero_si128();
        const auto reverse = _mm_setr_epi8(15, 14, 13, 12, 11, 10, 9, 8,
                                           7, 6, 5, 4, 3, 2, 1, 0);
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            const auto select_right = _mm_cmpeq_epi8(
                _mm_loadu_si128(reinterpret_cast<const __m128i *>(condition + i)), zero);
            const Py_ssize_t offset = step == 1 ? i : -i - 15;
            auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(left + offset));
            auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(right + offset));
            if (step == -1) {
                a = _mm_shuffle_epi8(a, reverse);
                b = _mm_shuffle_epi8(b, reverse);
            }
            _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), _mm_blendv_epi8(a, b, select_right));
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_where_bool_prefix(const unsigned char *left,
                                              const unsigned char *right,
                                              const unsigned char *condition,
                                              unsigned char *out, Py_ssize_t size,
                                              Py_ssize_t step) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (size < 16) {
            if (size < 8) return 0;
            const auto select = [&](Py_ssize_t i) {
                const auto mask = vcgt_u8(vld1_u8(condition + i), vdup_n_u8(0));
                const Py_ssize_t offset = step == 1 ? i : -i - 7;
                auto a = vld1_u8(left + offset);
                auto b = vld1_u8(right + offset);
                if (step == -1) {
                    a = vrev64_u8(a);
                    b = vrev64_u8(b);
                }
                vst1_u8(out + i, vbsl_u8(mask, a, b));
            };
            select(0);
            // Both stores stay inside the short run and agree in the overlap.
            if (size > 8) select(size - 8);
            return size;
        }
        const uint8x16_t zero = vdupq_n_u8(0);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            uint8x16_t mask = vcgtq_u8(vld1q_u8(condition + i), zero);
            uint8x16_t a, b;
            if (step == 1) {
                a = vld1q_u8(left + i);
                b = vld1q_u8(right + i);
            } else {
                a = vrev64q_u8(vld1q_u8(left - i - 15));
                b = vrev64q_u8(vld1q_u8(right - i - 15));
                a = vextq_u8(a, a, 8);
                b = vextq_u8(b, b, 8);
            }
            vst1q_u8(out + i, vbslq_u8(mask, a, b));
        }
        return i;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 16 && nvarray_avx2_supported())
            return nvarray_where_bool_x64(left, right, condition, out, size, step);
        return 0;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_integer_add_neon(const uint64_t *left, const uint64_t *right,
                                                uint64_t *target, Py_ssize_t size) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2)
                vst1q_u64(target + i + j, vaddq_u64(vld1q_u64(left + i + j),
                                                     vld1q_u64(right + i + j)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template <int op>
    static inline int64x2_t nvarray_integer_bitwise_pair(int64x2_t a, int64x2_t b) {
        if (op == 6) return vandq_s64(a, b);
        if (op == 7) return vorrq_s64(a, b);
        return veorq_s64(a, b);
    }

    template <int Step>
    static inline int64x2_t nvarray_load_bitwise_pair(const int64_t *values, Py_ssize_t index) {
        if (Step == 1) return vld1q_s64(values + index);
        const int64x2_t pair = vld1q_s64(values - index - 1);
        return vextq_s64(pair, pair, 1);
    }

    template <int op, bool scalar_right, int LeftStep = 1>
    #if NVARRAY_MSVC_ARM64
    __declspec(noinline)
    #endif
    static Py_ssize_t nvarray_integer_bitwise_loop(const int64_t *left, const int64_t *right,
                                                   int64_t *target, Py_ssize_t size) {
        const int64x2_t scalar = scalar_right ? vld1q_dup_s64(right) : vdupq_n_s64(0);
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON
        if (LeftStep == 1) {
            for (; i <= size - 8; i += 8) {
                const auto a = vld1q_s64_x4(left + i);
                int64x2x4_t result;
                if (scalar_right) {
                    for (int lane = 0; lane < 4; ++lane)
                        result.val[lane] = nvarray_integer_bitwise_pair<op>(a.val[lane], scalar);
                } else {
                    const auto b = vld1q_s64_x4(right + i);
                    for (int lane = 0; lane < 4; ++lane)
                        result.val[lane] = nvarray_integer_bitwise_pair<op>(a.val[lane], b.val[lane]);
                }
                vst1q_s64_x4(target + i, result);
            }
            return i;
        }
    #endif
        for (; i <= size - 8; i += 8) {
            vst1q_s64(target + i, nvarray_integer_bitwise_pair<op>(
                nvarray_load_bitwise_pair<LeftStep>(left, i), scalar_right ? scalar : vld1q_s64(right + i)));
            vst1q_s64(target + i + 2, nvarray_integer_bitwise_pair<op>(
                nvarray_load_bitwise_pair<LeftStep>(left, i + 2), scalar_right ? scalar : vld1q_s64(right + i + 2)));
            vst1q_s64(target + i + 4, nvarray_integer_bitwise_pair<op>(
                nvarray_load_bitwise_pair<LeftStep>(left, i + 4), scalar_right ? scalar : vld1q_s64(right + i + 4)));
            vst1q_s64(target + i + 6, nvarray_integer_bitwise_pair<op>(
                nvarray_load_bitwise_pair<LeftStep>(left, i + 6), scalar_right ? scalar : vld1q_s64(right + i + 6)));
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_SSE2
    template<int Op>
    static Py_ssize_t nvarray_reversed_int_bitwise_sse2(
        const int64_t *source, int64_t *target, Py_ssize_t size, int64_t scalar) {
        const __m128i bound = _mm_set1_epi64x(scalar);
        Py_ssize_t i = 0;
        for (; size - i >= 2; i += 2) {
            const __m128i pair = _mm_loadu_si128(reinterpret_cast<const __m128i *>(source - i - 1));
            const __m128i values = _mm_shuffle_epi32(pair, _MM_SHUFFLE(1, 0, 3, 2));
            const __m128i output = Op == 6 ? _mm_and_si128(values, bound)
                                  : Op == 7 ? _mm_or_si128(values, bound)
                                            : _mm_xor_si128(values, bound);
            _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i), output);
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<int Op, bool ScalarRight, int Step = 1>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_integer_bitwise_avx2(
        const int64_t *left, const int64_t *right, int64_t *target, Py_ssize_t size) noexcept {
        const auto scalar = ScalarRight ? _mm256_set1_epi64x(*right) : _mm256_setzero_si256();
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto *first = Step == 1 ? left + i : left - i - 3;
            auto values = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(first));
            if (Step == -1) values = _mm256_permute4x64_epi64(values, _MM_SHUFFLE(0, 1, 2, 3));
            const auto bound = ScalarRight ? scalar
                : _mm256_loadu_si256(reinterpret_cast<const __m256i *>(right + i));
            const auto bits = Op == 6 ? _mm256_and_si256(values, bound)
                            : Op == 7 ? _mm256_or_si256(values, bound)
                                      : _mm256_xor_si256(values, bound);
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i), bits);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_reversed_int_bitwise(
        const int64_t *source, int64_t *target, Py_ssize_t size, int64_t scalar, int op) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (op == 6) return nvarray_integer_bitwise_loop<6, true, -1>(source, &scalar, target, size);
        if (op == 7) return nvarray_integer_bitwise_loop<7, true, -1>(source, &scalar, target, size);
        return nvarray_integer_bitwise_loop<15, true, -1>(source, &scalar, target, size);
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && nvarray_avx2_supported()) {
            if (op == 6) return nvarray_integer_bitwise_avx2<6, true, -1>(source, &scalar, target, size);
            if (op == 7) return nvarray_integer_bitwise_avx2<7, true, -1>(source, &scalar, target, size);
            return nvarray_integer_bitwise_avx2<15, true, -1>(source, &scalar, target, size);
        }
    #endif
        if (op == 6) return nvarray_reversed_int_bitwise_sse2<6>(source, target, size, scalar);
        if (op == 7) return nvarray_reversed_int_bitwise_sse2<7>(source, target, size, scalar);
        return nvarray_reversed_int_bitwise_sse2<15>(source, target, size, scalar);
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_integer_bitwise(const int64_t *left, const int64_t *right,
                                             int64_t *target, Py_ssize_t size,
                                             int op, bool scalar_right) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (scalar_right) {
            if (op == 6) return nvarray_integer_bitwise_loop<6, true>(left, right, target, size);
            if (op == 7) return nvarray_integer_bitwise_loop<7, true>(left, right, target, size);
            return nvarray_integer_bitwise_loop<8, true>(left, right, target, size);
        }
        if (op == 6) return nvarray_integer_bitwise_loop<6, false>(left, right, target, size);
        if (op == 7) return nvarray_integer_bitwise_loop<7, false>(left, right, target, size);
        return nvarray_integer_bitwise_loop<8, false>(left, right, target, size);
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (size < 128 || !nvarray_avx2_supported()) return 0;
        if (scalar_right) {
            if (op == 6) return nvarray_integer_bitwise_avx2<6, true>(left, right, target, size);
            if (op == 7) return nvarray_integer_bitwise_avx2<7, true>(left, right, target, size);
            return nvarray_integer_bitwise_avx2<15, true>(left, right, target, size);
        }
        if (op == 6) return nvarray_integer_bitwise_avx2<6, false>(left, right, target, size);
        if (op == 7) return nvarray_integer_bitwise_avx2<7, false>(left, right, target, size);
        return nvarray_integer_bitwise_avx2<15, false>(left, right, target, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_IEEE_BINARY64 && defined(__clang__)
    #if __has_builtin(__builtin_elementwise_sqrt)
    #define NVARRAY_COMPILER_SQRT __builtin_elementwise_sqrt
    #endif
    #elif NVARRAY_IEEE_BINARY64 && defined(__GNUC__)
    // This builtin is called only after rejecting inputs that can set errno.
    extern "C" double __builtin_sqrt(double) __attribute__((const));
    #define NVARRAY_COMPILER_SQRT __builtin_sqrt
    #endif

    #if defined(NVARRAY_COMPILER_SQRT)
    template <int step>
    #if !defined(__clang__)
    __attribute__((optimize("no-math-errno")))
    #endif
    static Py_ssize_t nvarray_sqrt_compiler_vectorized(const double *source, double *target,
                                                       Py_ssize_t size) {
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        Py_ssize_t i = 0;
        bool try_combined = true;
        for (; i <= size - block; i += block) {
            const double *values = source + i * step;
            // If exponents combine into a false positive, use exact checks
            // from that block onward.
            if (try_combined) try_combined = nvarray_or_binary64_block<step, block>(values) <= infinity;
            if (!try_combined) {
                unsigned exceptional = 0;
                for (Py_ssize_t j = 0; j < block; ++j) {
                    uint64_t bits;
                    memcpy(&bits, values + j * step, sizeof(bits));
                    exceptional |= bits > infinity;
                }
                if (exceptional) break;
            }
            for (Py_ssize_t j = 0; j < block; ++j)
                target[i + j] = NVARRAY_COMPILER_SQRT(values[j * step]);
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_int64_sqrt_step_two(
        const int64_t *src, double *out, Py_ssize_t size
    ) noexcept {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        const auto load = [](const int64_t *p) {
            return vld1q_lane_s64(p + 2, vld1q_dup_s64(p), 1);
        };
        const auto store = [](double *p, int64x2_t input) {
            const auto roots = vsqrtq_f64(vcvtq_f64_s64(input));
            vst1q_lane_f64(p, roots, 0);
            vst1q_lane_f64(p + 2, roots, 1);
        };
        for (; size - i >= 8; i += 8) {
            const int64_t *values = src + i * 2;
            const auto a = load(values), b = load(values + 4);
            const auto c = load(values + 8), d = load(values + 12);
            const auto sign = vorrq_s64(vorrq_s64(a, b), vorrq_s64(c, d));
            if ((vgetq_lane_s64(sign, 0) | vgetq_lane_s64(sign, 1)) < 0) break;
            double *target = out + i * 2;
            store(target, a);
            store(target + 4, b);
            store(target + 8, c);
            store(target + 12, d);
        }
    #endif
        return i;
    }

    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
    template <int step>
    static Py_ssize_t nvarray_sqrt_deferred_checks(const double *source, double *target,
                                                  Py_ssize_t size) noexcept {
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        constexpr Py_ssize_t chunk = 1024;
        const Py_ssize_t packed = size - size % 16;
        Py_ssize_t i = 0;
        for (; packed - i >= 128;) {
            const Py_ssize_t end = i + std::min(chunk, packed - i);
            uint64_t first;
            memcpy(&first, source + i * step, sizeof(first));
            if (first > infinity) break;

            uint64_t flags;
            __asm__ volatile ("mrs %0, fpsr" : "=r"(flags) :: "memory");
            constexpr uint64_t invalid = 1;
            if (flags & invalid) break;
            for (Py_ssize_t j = i; j < end; j += 8)
                for (int lane = 0; lane < 8; lane += 2) {
                    const Py_ssize_t index = j + lane;
                    float64x2_t values = vld1q_f64(source + index * step + (step == -1 ? -1 : 0));
                    if (step == -1) values = vextq_f64(values, values, 1);
                    vst1q_f64(target + index, vsqrtq_f64(values));
                }
            uint64_t after;
            __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
            if (after & invalid) {
                // glibc and FSQRT agree on quiet NaNs in the default mode.
                // Replay a negative input or signaling NaN for libc's handling.
                __asm__ volatile ("msr fpsr, %0" :: "r"(flags) : "memory");
                break;
            }
            i = end;
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_sqrt_neon(const double *source, double *target,
                                       Py_ssize_t size, Py_ssize_t step) {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
        // Let MSVC vectorize the regular loop while retaining the CRT sqrt semantics.
        if (step == 1) {
            for (Py_ssize_t i = 0; i < size; ++i) target[i] = std::sqrt(source[i]);
            return size;
        }
        if (step == -1) {
            Py_ssize_t i = 0;
            for (; i <= size - 8; i += 8) {
                for (int j = 0; j < 8; j += 2) {
                    const float64x2_t values = vld1q_f64(source - i - j - 1);
                    vst1q_f64(target + i + j, vsqrtq_f64(vextq_f64(values, values, 1)));
                }
            }
            for (; i < size; ++i) target[i] = std::sqrt(source[-i]);
            return size;
        }
        return 0;
    #elif defined(_MSC_VER) && NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64
        if (step != 1) return 0;
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        Py_ssize_t start = 0;
        for (; start <= size - block; start += block) {
            // The compiler's packed square root does not set errno for a
            // negative operand. Leave that block and the remainder to the CRT.
            if (nvarray_or_binary64_block<1, block>(source + start) & sign) break;
            for (Py_ssize_t j = start; j < start + block; ++j)
                target[j] = std::sqrt(source[j]);
        }
        return start;
    #elif NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t zero = vdupq_n_u64(0);
        Py_ssize_t i = 0;
    #if NVARRAY_AARCH64_GLIBC_239
        if (step == 1 && size >= 128 && source != target && nvarray_arm64_libm::default_mode())
            i = nvarray_sqrt_deferred_checks<1>(source, target, size);
        if (step == -1 && size >= 128) {
            // An exceptional batch can be replayed only if its input survives.
            const auto source_start = reinterpret_cast<uintptr_t>(source - (size - 1));
            const auto source_end = reinterpret_cast<uintptr_t>(source + 1);
            const auto target_start = reinterpret_cast<uintptr_t>(target);
            const auto target_end = reinterpret_cast<uintptr_t>(target + size);
            if ((target_start >= source_end || target_end <= source_start) &&
                    nvarray_arm64_libm::default_mode())
                i = nvarray_sqrt_deferred_checks<-1>(source, target, size);
        }
    #endif
        for (; i <= size - 16; i += 16) {
            float64x2_t values[8];
            uint64x2_t bad = zero;
            for (int j = 0; j < 8; j++) {
                if (step == 1) {
                    values[j] = vld1q_f64(source + i + 2*j);
                } else {
                    values[j] = vld1q_f64(source - i - 2*j - 1);
                    values[j] = vextq_f64(values[j], values[j], 1);
                }
                bad = vorrq_u64(bad, vreinterpretq_u64_f64(values[j]));
            }
            /* OR can produce false positives, so verify before falling back to libc. */
            if (vgetq_lane_u64(bad, 0) > UINT64_C(0x7ff0000000000000) ||
                    vgetq_lane_u64(bad, 1) > UINT64_C(0x7ff0000000000000)) {
                for (int j = 0; j < 8; j++) {
                    uint64x2_t bits = vreinterpretq_u64_f64(values[j]);
                    if (vgetq_lane_u64(bits, 0) > UINT64_C(0x7ff0000000000000) ||
                            vgetq_lane_u64(bits, 1) > UINT64_C(0x7ff0000000000000)) return i;
                }
            }
            for (int j = 0; j < 8; j++)
                vst1q_f64(target + i + 2*j, vsqrtq_f64(values[j]));
        }
        return i;
    #elif NVARRAY_X64_SSE2
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128d values[4];
            __m128d nan = _mm_setzero_pd();
            for (int j = 0; j < 4; j++) {
                if (step == 1) {
                    values[j] = _mm_loadu_pd(source + i + 2*j);
                } else {
                    values[j] = _mm_loadu_pd(source - i - 2*j - 1);
                    values[j] = _mm_shuffle_pd(values[j], values[j], 1);
                }
                nan = _mm_or_pd(nan, _mm_cmpunord_pd(values[j], values[j]));
            }
            /* NaN payloads fall back to libc for identical propagation. */
            if (_mm_movemask_pd(nan)) return i;
            for (int j = 0; j < 4; j++)
                _mm_storeu_pd(target + i + 2*j, _mm_sqrt_pd(values[j]));
        }
        return i;
    #elif defined(NVARRAY_COMPILER_SQRT)
        return step == 1 ? nvarray_sqrt_compiler_vectorized<1>(source, target, size)
                         : nvarray_sqrt_compiler_vectorized<-1>(source, target, size);
    #else
        return 0;
    #endif
    }
    #undef NVARRAY_COMPILER_SQRT

    #if NVARRAY_X64_SSE41_ROUND && NVARRAY_X64_VARIABLE_SHIFT
    template<int Step>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_rint_avx2(const double *source, double *target,
                                       Py_ssize_t size) noexcept {
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const auto values = _mm256_loadu_pd(Step == 1 ? source + i : source - i - 3);
            if (_mm256_movemask_pd(_mm256_cmp_pd(values, values, _CMP_UNORD_Q))) break;
            auto result = _mm256_round_pd(values, _MM_FROUND_CUR_DIRECTION | _MM_FROUND_NO_EXC);
            if (Step == -1) result = _mm256_permute4x64_pd(result, _MM_SHUFFLE(0, 1, 2, 3));
            _mm256_storeu_pd(target + i, result);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_decimal_round_range_avx2(const double *source, Py_ssize_t size) noexcept {
        constexpr uint64_t low = UINT64_C(823) << 52;
        constexpr uint64_t high = UINT64_C(1223) << 52;
        const auto min_value = _mm256_set1_epi64x(low);
        const auto max_value = _mm256_set1_epi64x(high);
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto zero = _mm256_setzero_si256();
        auto outside = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto bits = _mm256_and_si256(
                _mm256_castpd_si256(_mm256_loadu_pd(source + i)), magnitude);
            const auto small = _mm256_andnot_si256(
                _mm256_cmpeq_epi64(bits, zero), _mm256_cmpgt_epi64(min_value, bits));
            outside = _mm256_or_si256(outside,
                _mm256_or_si256(small, _mm256_cmpgt_epi64(bits, max_value)));
        }
        const bool within = _mm256_movemask_epi8(outside) == 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        if (!within) return false;
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits > high || (bits && bits < low)) return false;
        }
        return true;
    }

    template<bool Positive>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static void nvarray_decimal_round_avx2(
        const double *source, double *target, Py_ssize_t size, double scale) noexcept {
        const auto factor = _mm256_set1_pd(scale);
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto input = _mm256_loadu_pd(source + i);
            const auto scaled = Positive ? _mm256_mul_pd(input, factor) : _mm256_div_pd(input, factor);
            const auto rounded = _mm256_round_pd(scaled, _MM_FROUND_TO_NEAREST_INT | _MM_FROUND_NO_EXC);
            _mm256_storeu_pd(target + i,
                Positive ? _mm256_div_pd(rounded, factor) : _mm256_mul_pd(rounded, factor));
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        for (; i < size; ++i)
            target[i] = Positive ? nearbyint(source[i] * scale) / scale
                                 : nearbyint(source[i] / scale) * scale;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static int nvarray_norm_abs_sum_avx2(
        const double *source, Py_ssize_t size, double *answer) noexcept {
        constexpr uint64_t lower = UINT64_C(0x358dee7a4ad4b81f);
        constexpr uint64_t upper = UINT64_C(0x4a511b0ec57e649a);
        const auto minimum = _mm256_set1_epi64x(lower);
        const auto maximum = _mm256_set1_epi64x(upper);
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto zero = _mm256_setzero_si256();
        auto highest = zero;
        auto outside = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            const auto bits = _mm256_and_si256(
                _mm256_castpd_si256(_mm256_loadu_pd(source + i)), magnitude);
            const auto small = _mm256_andnot_si256(
                _mm256_cmpeq_epi64(bits, zero), _mm256_cmpgt_epi64(minimum, bits));
            outside = _mm256_or_si256(outside,
                _mm256_or_si256(small, _mm256_cmpgt_epi64(bits, maximum)));
            highest = _mm256_blendv_epi8(highest, bits, _mm256_cmpgt_epi64(bits, highest));
        }
        alignas(32) uint64_t maxima[4];
        _mm256_store_si256(reinterpret_cast<__m256i *>(maxima), highest);
        const bool within = _mm256_movemask_epi8(outside) == 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        if (!within) return 0;
        uint64_t bound = std::max(std::max(maxima[0], maxima[1]), std::max(maxima[2], maxima[3]));
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits > upper || (bits && bits < lower)) return 0;
            bound = std::max(bound, bits);
        }
        double largest;
        memcpy(&largest, &bound, sizeof(largest));
        *answer = nvarray_norm_positive_sum<false>(source, size, largest);
        return 1;
    }
    #endif

    static int nvarray_norm_abs_sum_x64(
        const double *source, Py_ssize_t size, double *answer) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (nvarray_avx2_supported()) return nvarray_norm_abs_sum_avx2(source, size, answer);
    #endif
        return -1;
    }

    #if NVARRAY_ARM64_KERNELS
    static bool nvarray_decimal_round_range_neon(const double *source, Py_ssize_t size) noexcept {
        constexpr uint64_t low = UINT64_C(823) << 52;
        constexpr uint64_t high = UINT64_C(1223) << 52;
        const auto minimum = vdupq_n_u64(low);
        const auto span = vdupq_n_u64(high - low);
        const auto zero = vdupq_n_u64(0);
        auto outside = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 2; i += 2) {
            const auto bits = nvarray_arm64_libm::magnitude(vld1q_f64(source + i));
            outside = vorrq_u64(outside, vbicq_u64(
                vcgtq_u64(vsubq_u64(bits, minimum), span), vceqq_u64(bits, zero)));
        }
        if (nvarray_arm64_libm::any(outside)) return false;
        if (i < size) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits && bits - low > high - low) return false;
        }
        return true;
    }

    template<bool Positive>
    static void nvarray_decimal_round_neon(
        const double *source, double *target, Py_ssize_t size, double scale
    ) noexcept {
        const auto factor = vdupq_n_f64(scale);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const auto values = vld1q_f64(source + i + j);
                const auto scaled = Positive ? vmulq_f64(values, factor) : vdivq_f64(values, factor);
                const auto rounded = vrndnq_f64(scaled);
                vst1q_f64(target + i + j,
                    Positive ? vdivq_f64(rounded, factor) : vmulq_f64(rounded, factor));
            }
        }
        for (; i < size; ++i)
            target[i] = Positive ? nearbyint(source[i] * scale) / scale
                                 : nearbyint(source[i] / scale) * scale;
    }
    #endif

    static bool nvarray_decimal_round_supported(
        const double *source, Py_ssize_t size, double scale) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        constexpr unsigned controls = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
        // This range keeps both scale operations within the finite normal range.
        if (size >= 128 && scale >= 1.0 && scale <= 0x1p300 &&
            (_mm_getcsr() & controls) == _MM_MASK_MASK && nvarray_avx2_supported())
            return nvarray_decimal_round_range_avx2(source, size);
    #elif NVARRAY_ARM64_KERNELS
        if (size >= 128 && scale >= 1.0 && scale <= 0x1p300 && nvarray_arm64_libm::default_mode())
            return nvarray_decimal_round_range_neon(source, size);
    #endif
        return false;
    }

    static void nvarray_decimal_round(const double *source, double *target,
                                      Py_ssize_t size, double scale, bool positive) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (positive) nvarray_decimal_round_avx2<true>(source, target, size, scale);
        else nvarray_decimal_round_avx2<false>(source, target, size, scale);
    #elif NVARRAY_ARM64_KERNELS
        if (positive) nvarray_decimal_round_neon<true>(source, target, size, scale);
        else nvarray_decimal_round_neon<false>(source, target, size, scale);
    #endif
    }

    static Py_ssize_t nvarray_round_neon(const double *source, double *target,
                                        Py_ssize_t size, int step) {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #endif
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__))
        if (size >= 128) {
            uint64_t control;
            __asm__ volatile ("mrs %0, fpcr" : "=r"(control) :: "memory");
            // Where exceptions can trap, retain the original order of stores.
            if (!(control & UINT64_C(0x9f00))) {
                for (; i <= size - 16; i += 16) {
                    const auto a = vld1q_f64(source + i);
                    const auto b = vld1q_f64(source + i + 2);
                    const auto c = vld1q_f64(source + i + 4);
                    const auto d = vld1q_f64(source + i + 6);
                    const auto e = vld1q_f64(source + i + 8);
                    const auto f = vld1q_f64(source + i + 10);
                    const auto g = vld1q_f64(source + i + 12);
                    const auto h = vld1q_f64(source + i + 14);
                    vst1q_f64(target + i, vrndiq_f64(a));
                    vst1q_f64(target + i + 2, vrndiq_f64(b));
                    vst1q_f64(target + i + 4, vrndiq_f64(c));
                    vst1q_f64(target + i + 6, vrndiq_f64(d));
                    vst1q_f64(target + i + 8, vrndiq_f64(e));
                    vst1q_f64(target + i + 10, vrndiq_f64(f));
                    vst1q_f64(target + i + 12, vrndiq_f64(g));
                    vst1q_f64(target + i + 14, vrndiq_f64(h));
                }
            }
        }
    #endif
        for (; i <= size - 8; i += 8) {
            vst1q_f64(target + i, vrndiq_f64(vld1q_f64(source + i)));
            vst1q_f64(target + i + 2, vrndiq_f64(vld1q_f64(source + i + 2)));
            vst1q_f64(target + i + 4, vrndiq_f64(vld1q_f64(source + i + 4)));
            vst1q_f64(target + i + 6, vrndiq_f64(vld1q_f64(source + i + 6)));
        }
        return i;
    #elif NVARRAY_X64_SSE41_ROUND
        if (!nvarray_sse41_round_supported()) return 0;
    #if NVARRAY_MSVC_X64
        if (step == -1) {
            const unsigned saved = _mm_getcsr();
            if ((saved & (_MM_MASK_MASK | UINT32_C(0x8040))) != _MM_MASK_MASK) return 0;
            Py_ssize_t done;
    #if NVARRAY_X64_VARIABLE_SHIFT
            if (size >= 128 && nvarray_avx2_supported())
                done = nvarray_rint_avx2<-1>(source, target, size);
            else
    #endif
                done = nvarray_round_loop_sse41<_MM_FROUND_CUR_DIRECTION>(source, target, size, -1);
            // The screening comparison can set denormal operand status.
            // The UCRT scalar routine retains the incoming denormal flag.
            constexpr unsigned denormal = _MM_EXCEPT_DENORM;
            const unsigned after = _mm_getcsr();
            if ((after ^ saved) & denormal)
                _mm_setcsr((after & ~denormal) | (saved & denormal));
            return done;
        }
    #endif
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK && nvarray_avx2_supported())
            return nvarray_rint_avx2<1>(source, target, size);
    #endif
        return nvarray_round_loop_sse41<_MM_FROUND_CUR_DIRECTION>(source, target, size, 1);
    #elif NVARRAY_COMMON_ROUND_BITS
        if (size >= 64 && fegetround() == FE_TONEAREST)
            return nvarray_round_common<1, true>(source, target, size);
        return 0;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_divide_neon(const double *left, const double *right,
                                         double *out, Py_ssize_t size) {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #endif
    #if NVARRAY_ARM_NEON
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            const auto a = vld1q_f64_x4(left + i), b = vld1q_f64_x4(right + i);
            float64x2x4_t result;
            for (int lane = 0; lane < 4; ++lane)
                result.val[lane] = vdivq_f64(a.val[lane], b.val[lane]);
            vst1q_f64_x4(out + i, result);
        }
        return i;
    #elif NVARRAY_MSVC_ARM64
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            vst1q_f64(out + i, vdivq_f64(vld1q_f64(left + i), vld1q_f64(right + i)));
            vst1q_f64(out + i + 2, vdivq_f64(vld1q_f64(left + i + 2), vld1q_f64(right + i + 2)));
            vst1q_f64(out + i + 4, vdivq_f64(vld1q_f64(left + i + 4), vld1q_f64(right + i + 4)));
            vst1q_f64(out + i + 6, vdivq_f64(vld1q_f64(left + i + 6), vld1q_f64(right + i + 6)));
        }
        return i;
    #elif NVARRAY_X64_SSE2
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            _mm_storeu_pd(out + i, _mm_div_pd(_mm_loadu_pd(left + i), _mm_loadu_pd(right + i)));
            _mm_storeu_pd(out + i + 2, _mm_div_pd(_mm_loadu_pd(left + i + 2), _mm_loadu_pd(right + i + 2)));
            _mm_storeu_pd(out + i + 4, _mm_div_pd(_mm_loadu_pd(left + i + 4), _mm_loadu_pd(right + i + 4)));
            _mm_storeu_pd(out + i + 6, _mm_div_pd(_mm_loadu_pd(left + i + 6), _mm_loadu_pd(right + i + 6)));
        }
        return i;
    #elif NVARRAY_COMMON_KERNELS && defined(__GNUC__) && !defined(__clang__)
        // Fixed-size runs give the compiler independent quotients to schedule.
        constexpr int block = 8;
        Py_ssize_t i = 0;
        for (; size - i >= block; i += block) {
            for (int lane = 0; lane < block; ++lane)
                out[i + lane] = left[i + lane] / right[i + lane];
        }
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_MSVC_ARM64
    template <bool quotient, bool remainder>
    static inline void nvarray_int_divmod_store(int64_t x, int64_t y,
                                                int64_t *q, int64_t *r, Py_ssize_t i) {
        const int64_t div = x / y;
        const int64_t rem = x - div * y;
        const int64_t adjust = ((x ^ y) < 0) & (rem != 0);
        if (quotient) q[i] = div - adjust;
        if (remainder) r[i] = rem + (y & -adjust);
    }

    static inline uint64x2_t nvarray_int_divmod_exceptions(int64x2_t a, int64x2_t b) {
        const uint64x2_t zero = vceqq_s64(b, vdupq_n_s64(0));
        const uint64x2_t negative_one = vceqq_s64(b, vdupq_n_s64(-1));
        return vorrq_u64(zero, vandq_u64(negative_one, vceqq_s64(a, vdupq_n_s64(INT64_MIN))));
    }

    template <bool quotient, bool remainder, bool reflected>
    static Py_ssize_t nvarray_int_divmod_loop(const int64_t *left, const int64_t *right,
                                              int64_t *q, int64_t *r, Py_ssize_t size,
                                              Py_ssize_t right_step) {
        Py_ssize_t i = 0;
        if (!reflected) {
            for (; i <= size - 4; i += 4) {
                const uint64x2_t invalid = vorrq_u64(
                    nvarray_int_divmod_exceptions(vld1q_s64(left + i), vld1q_s64(right + i)),
                    nvarray_int_divmod_exceptions(vld1q_s64(left + i + 2), vld1q_s64(right + i + 2)));
                if (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) break;
                for (int j = 0; j < 4; ++j)
                    nvarray_int_divmod_store<quotient, remainder>(left[i + j], right[i + j], q, r, i + j);
            }
        }
        for (; i < size; ++i) {
            const int64_t x = left[reflected ? 0 : i];
            const int64_t y = right[reflected ? i * right_step : i];
            if (y == 0 || (x == INT64_MIN && y == -1)) break;
            nvarray_int_divmod_store<quotient, remainder>(x, y, q, r, i);
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_SSE2
    template<bool quotient, bool remainder>
    static Py_ssize_t nvarray_uint32_divmod(const int64_t *left, const int64_t *right,
                                             int64_t *q, int64_t *r, Py_ssize_t size) noexcept {
        Py_ssize_t i = 0;
        for (; i < size; ++i) {
            const uint64_t a = static_cast<uint64_t>(left[i]);
            const uint64_t b = static_cast<uint64_t>(right[i]);
            if ((a | b) > UINT32_MAX || b == 0) break;
            const uint32_t x = static_cast<uint32_t>(a);
            const uint32_t y = static_cast<uint32_t>(b);
            if (quotient) q[i] = x / y;
            if (remainder) r[i] = x % y;
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_int_divmod(const int64_t *left, const int64_t *right,
                                         int64_t *q, int64_t *r, Py_ssize_t size,
                                         Py_ssize_t left_step, Py_ssize_t right_step) {
    #if NVARRAY_MSVC_ARM64
        if (size < 32) return 0;
        if (left_step == 1 && right_step == 1) {
            if (q && r) return nvarray_int_divmod_loop<true, true, false>(left, right, q, r, size, 1);
            if (q) return nvarray_int_divmod_loop<true, false, false>(left, right, q, r, size, 1);
            return nvarray_int_divmod_loop<false, true, false>(left, right, q, r, size, 1);
        }
        if (left_step == 0 && (right_step == 1 || right_step == -1)) {
            if (q && r) return nvarray_int_divmod_loop<true, true, true>(left, right, q, r, size, right_step);
            if (q) return nvarray_int_divmod_loop<true, false, true>(left, right, q, r, size, right_step);
            return nvarray_int_divmod_loop<false, true, true>(left, right, q, r, size, right_step);
        }
    #elif NVARRAY_X64_SSE2
        if (size >= 32 && q && left_step == 1 && right_step == 1) {
            if (r) return nvarray_uint32_divmod<true, true>(left, right, q, r, size);
            return nvarray_uint32_divmod<true, false>(left, right, q, r, size);
        }
    #endif
        return 0;
    }

    static bool nvarray_reflected_divide_small(int64_t numerator, const int64_t *divisors,
                                              int64_t *out, int64_t *remainder_out,
                                              Py_ssize_t rows, Py_ssize_t columns,
                                              Py_ssize_t row_step, Py_ssize_t col_step) noexcept {
        if (numerator == INT64_MIN || (col_step != 1 && col_step != -1)) return false;
    #if !NVARRAY_COMMON_KERNELS
        const Py_ssize_t size = rows * columns;
        if (size >= 512 && (rows == 1 || row_step == columns * col_step)) {
            constexpr Py_ssize_t limit = 16;
            const auto *begin = col_step == 1 ? divisors : divisors - (size - 1);
            const Py_ssize_t period = nvarray_candidate_period(begin, size, limit);
            constexpr Py_ssize_t suffix = 32;
            // Reject a changed tail before checking the whole compact input.
            if (period &&
                !memcmp(begin + size - suffix, begin + size - suffix - period, suffix * sizeof(*begin)) &&
                !memcmp(begin, begin + period, (size - period) * sizeof(*begin))) {
                // Finish reading the pattern before writing an aliased output.
                int64_t quotient_pattern[limit], remainder_pattern[limit];
                if (!nvarray_reflected_divide_small(numerator, divisors, quotient_pattern,
                        remainder_out ? remainder_pattern : nullptr, 1, period, 0, col_step)) return false;
                memcpy(out, quotient_pattern, period * sizeof(*out));
                if (remainder_out) memcpy(remainder_out, remainder_pattern, period * sizeof(*out));
                for (Py_ssize_t filled = period; filled < size;) {
                    const Py_ssize_t count = std::min(filled, size - filled);
                    memcpy(out + filled, out, count * sizeof(*out));
                    if (remainder_out) memcpy(remainder_out + filled, remainder_out, count * sizeof(*out));
                    filled += count;
                }
                return true;
            }
        }
    #endif
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const int64_t *source = divisors + row * row_step;
            const int64_t *begin = col_step == 1 ? source : source - (columns - 1);
            Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            const int64x2_t eight = vdupq_n_s64(8);
            uint64x2_t outside = vdupq_n_u64(0);
            for (; i <= columns - 2; i += 2) {
                const int64x2_t d = vld1q_s64(begin + i);
                const uint64x2_t biased = vreinterpretq_u64_s64(vaddq_s64(d, eight));
                outside = vorrq_u64(outside, vorrq_u64(vceqzq_s64(d),
                                                     vcgtq_u64(biased, vdupq_n_u64(16))));
            }
            if (vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) return false;
    #endif
            unsigned invalid = 0;
            for (; i < columns; ++i) {
                const uint64_t d = static_cast<uint64_t>(begin[i]);
                invalid |= (d == 0) | (d + 8 > 16);
            }
            if (invalid) return false;
        }
        int64_t quotients[32] = {};
        int64_t remainders[32] = {};
        for (int divisor = 1; divisor <= 8; ++divisor) {
            const int64_t quotient = numerator / divisor;
            const int64_t residual = numerator % divisor;
            const bool adjust_positive = residual < 0;
            const bool adjust_negative = residual > 0;
            quotients[8 + divisor] = quotient - adjust_positive;
            quotients[8 - divisor] = -quotient - adjust_negative;
            if (remainder_out) {
                remainders[8 + divisor] = residual + (adjust_positive ? divisor : 0);
                remainders[8 - divisor] = residual - (adjust_negative ? divisor : 0);
            }
        }
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const int64_t *source = divisors + row * row_step;
            int64_t *target = out + row * columns;
            int64_t *remainder = remainder_out ? remainder_out + row * columns : nullptr;
            for (Py_ssize_t i = 0; i < columns; ++i) {
                const uint64_t slot = (static_cast<uint64_t>(source[i * col_step]) + 8) & 31;
                target[i] = quotients[slot];
                if (remainder) remainder[i] = remainders[slot];
            }
        }
        return true;
    }

    static Py_ssize_t nvarray_small_integer_power(const int64_t *base, const int64_t *exponent,
                                                   int64_t *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const uint64_t bits = static_cast<uint64_t>(exponent[i] | exponent[i + 1] |
                                                         exponent[i + 2] | exponent[i + 3]);
            if (bits > 3) break;
            for (int j = 0; j < 4; ++j) {
                const uint64_t x = static_cast<uint64_t>(base[i + j]);
                const int64_t y = exponent[i + j];
                const uint64_t first = y & 1 ? x : 1;
                const uint64_t second = y & 2 ? x * x : 1;
                out[i + j] = static_cast<int64_t>(first * second);
            }
        }
        return i;
    }

    static int nvarray_can_defer_divide(void) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && \
        (defined(__GNUC__) || defined(__clang__))
        uint64_t fpcr;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        return !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                         UINT64_C(3) << 24 | UINT64_C(3)));
    #else
        return 0;
    #endif
    }

    static int nvarray_can_defer_contiguous_divide(void) {
    #if NVARRAY_MSVC_ARM64
        return nvarray_arm64_extreme_fpcr_supported();
    #else
        return nvarray_can_defer_divide();
    #endif
    }

    static bool nvarray_int64_true_divide_neon(const int64_t *left, const int64_t *right,
                                                double *target, Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_KERNELS
        if (!nvarray_can_defer_contiguous_divide()) return false;
        // The caller collects and restores the invalid and divide-by-zero flags.
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (Py_ssize_t lane = 0; lane < 8; lane += 2) {
                const auto x = vcvtq_f64_s64(vld1q_s64(left + i + lane));
                const auto y = vcvtq_f64_s64(vld1q_s64(right + i + lane));
                vst1q_f64(target + i + lane, vdivq_f64(x, y));
            }
        }
        for (; i < size; ++i)
            target[i] = static_cast<double>(left[i]) / static_cast<double>(right[i]);
        return true;
    #else
        return false;
    #endif
    }

    static bool nvarray_can_divide_without_warning() {
    #if NVARRAY_X64_SSE2
        return (_mm_getcsr() & (_MM_MASK_MASK | UINT32_C(0x8040))) == _MM_MASK_MASK &&
               !fetestexcept(FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW);
    #elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        return nvarray_can_defer_contiguous_divide();
    #else
        return false;
    #endif
    }

    static int nvarray_divide_deferred_neon(const double *left, const double *right,
                                            double *out, Py_ssize_t size,
                                            uint64_t rejected_flags = 3);

    #if NVARRAY_X64_SSE2 && defined(_MSC_VER)
    __declspec(noinline)
    #elif NVARRAY_X64_SSE2 && (defined(__GNUC__) || defined(__clang__))
    __attribute__((noinline))
    #endif
    static int nvarray_divide_without_warning(const double *left, const double *right,
                                               double *out, Py_ssize_t size) {
    #if NVARRAY_X64_SSE2
        constexpr unsigned exceptions = _MM_EXCEPT_INVALID | _MM_EXCEPT_DIV_ZERO | _MM_EXCEPT_OVERFLOW;
        const unsigned mxcsr = _mm_getcsr();
        Py_ssize_t i = nvarray_divide_neon(left, right, out, size);
        for (; i < size; ++i)
            out[i] = left[i] / right[i];
        const unsigned after = _mm_getcsr();
        if (after & exceptions) {
            _mm_setcsr(mxcsr);
            return 0;
        }
        return 1;
    #elif NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        // Without the C runtime status wrapper, also replay overflow.
        return nvarray_divide_deferred_neon(left, right, out, size, 7);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__aarch64__) && \
        (defined(__GNUC__) || defined(__clang__))
    static bool nvarray_common_binary64_mode() noexcept {
        constexpr uint64_t unsupported_mode = UINT64_C(0x1f) << 8 | UINT64_C(1) << 15 |
                                               UINT64_C(3) << 24 | UINT64_C(3);
        uint64_t control;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(control));
        return (control & unsupported_mode) == 0;
    }
    #endif

    #if NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__aarch64__) && \
        defined(__GNUC__) && !defined(__clang__)
    #define NVARRAY_ORDERED_COMMON_TAIL 1
    #else
    #define NVARRAY_ORDERED_COMMON_TAIL 0
    #endif

    static inline double nvarray_ordered_common_tail(double left, double right, int op) noexcept {
    #if NVARRAY_ORDERED_COMMON_TAIL
        double result;
        // GCC's packed prefix prefers the right NaN. Its scalar tail
        // has historically preferred the left when both are NaNs.
        if (op == 0)
            __asm__ volatile ("fadd %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        else
            __asm__ volatile ("fmul %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        return result;
    #else
        return op == 0 ? left + right : left * right;
    #endif
    }

    static bool nvarray_common_packed_divide(
        const double *left, const double *right, double *__restrict out, Py_ssize_t size
    ) noexcept {
    #if NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__aarch64__) && \
        (defined(__GNUC__) || defined(__clang__))
        // The result is fresh storage. Retry through the checked dispatcher
        // if the divides produce an exception that can require a warning.
        constexpr uint64_t rejected = 7;
        uint64_t before, after;
        if (!nvarray_common_binary64_mode()) return false;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & rejected) return false;
        for (Py_ssize_t i = 0; i < size; ++i) out[i] = left[i] / right[i];
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
        if (after & rejected) {
            __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
            return false;
        }
        return true;
    #else
        return false;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_add_contiguous_avx2(const double *left, const double *right,
                                             double *out, Py_ssize_t size) noexcept {
        constexpr unsigned exceptions = _MM_EXCEPT_INVALID | _MM_EXCEPT_OVERFLOW;
        const unsigned before = _mm_getcsr();
        auto unordered = _mm256_setzero_pd();
        for (Py_ssize_t i = 0; i < size; i += 4) {
            const auto values = _mm256_add_pd(_mm256_loadu_pd(left + i),
                                               _mm256_loadu_pd(right + i));
            unordered = _mm256_or_pd(unordered, _mm256_cmp_pd(values, values, _CMP_UNORD_Q));
            _mm256_storeu_pd(out + i, values);
        }
        const bool has_nan = _mm256_movemask_pd(unordered) != 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        if (has_nan || (_mm_getcsr() & exceptions)) {
            // Reapply the original operation to preserve NaN payloads and warnings.
            _mm_setcsr(before);
            return false;
        }
        return true;
    }
    #endif

    static bool nvarray_add_contiguous_edges(const double *left, const double *right,
                                              Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        const auto mask = _mm_set1_epi64x(exponent);
        const auto finite = [&](const double *data) {
            const auto first = _mm_and_si128(_mm_castpd_si128(_mm_loadu_pd(data)), mask);
            const auto last = _mm_and_si128(_mm_castpd_si128(_mm_loadu_pd(data + size - 2)), mask);
            const auto special = _mm_or_si128(_mm_cmpeq_epi32(first, mask), _mm_cmpeq_epi32(last, mask));
            // Each exponent occupies the upper 32 bits of its 64-bit lane.
            return (_mm_movemask_ps(_mm_castsi128_ps(special)) & 0xa) == 0;
        };
        return finite(left) && finite(right);
    #else
        return false;
    #endif
    }

    static bool nvarray_add_contiguous_x64(const double *left, const double *right,
                                            double *out, Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (nvarray_avx2_supported() && nvarray_can_divide_without_warning())
            return nvarray_add_contiguous_avx2(left, right, out, size);
    #endif
        return false;
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<bool Square>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_multiply_contiguous_avx2(const double *left, const double *right,
                                                  double *out, Py_ssize_t size) noexcept {
        const auto exponent = _mm256_set1_epi64x(INT64_C(0x7ff0000000000000));
        auto special = _mm256_setzero_si256();
        for (Py_ssize_t offset : {Py_ssize_t{0}, Py_ssize_t{4}, size - 8, size - 4}) {
            const auto a = _mm256_castpd_si256(_mm256_loadu_pd(left + offset));
            const auto b = Square ? a : _mm256_castpd_si256(_mm256_loadu_pd(right + offset));
            const auto x = _mm256_cmpeq_epi64(_mm256_and_si256(a, exponent), exponent);
            const auto y = _mm256_cmpeq_epi64(_mm256_and_si256(b, exponent), exponent);
            special = _mm256_or_si256(special, _mm256_or_si256(x, y));
        }
        if (_mm256_movemask_epi8(special)) {
        #if defined(_MSC_VER)
            _mm256_zeroupper();
        #endif
            return false;
        }

        constexpr unsigned exceptions = _MM_EXCEPT_INVALID | _MM_EXCEPT_OVERFLOW;
        const unsigned before = _mm_getcsr();
        auto unordered = _mm256_setzero_pd();
        for (Py_ssize_t i = 0; i < size; i += 4) {
            const auto a = _mm256_loadu_pd(left + i);
            const auto value = _mm256_mul_pd(a, Square ? a : _mm256_loadu_pd(right + i));
            if (!Square)
                unordered = _mm256_or_pd(unordered, _mm256_cmp_pd(value, value, _CMP_UNORD_Q));
            _mm256_storeu_pd(out + i, value);
        }
        const bool has_nan = !Square && _mm256_movemask_pd(unordered) != 0;
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        if (has_nan || (_mm_getcsr() & exceptions)) {
            _mm_setcsr(before);
            return false;
        }
        return true;
    }
    #endif

    static bool nvarray_multiply_contiguous_x64(const double *left, const double *right,
                                                double *out, Py_ssize_t size) noexcept {
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (nvarray_avx2_supported() && nvarray_can_divide_without_warning())
            return left == right ? nvarray_multiply_contiguous_avx2<true>(left, right, out, size)
                                 : nvarray_multiply_contiguous_avx2<false>(left, right, out, size);
    #endif
        return false;
    }

    #if defined(__GLIBC__)
    #include <fenv.h>
    #endif
    static bool nvarray_can_reorder_float_elements() noexcept {
    #if NVARRAY_X64_SSE2
        return (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK;
    #elif NVARRAY_MSVC_ARM64
        return nvarray_arm64_extreme_fpcr_supported();
    #elif NVARRAY_ARM_NEON
        return nvarray_can_defer_divide();
    #elif defined(__GLIBC__)
        return fegetexcept() == 0;
    #else
        return false;
    #endif
    }

    static bool nvarray_norm_exact_abs_sum(const double *source, Py_ssize_t size,
                                           double *answer) noexcept {
    #if NVARRAY_IEEE_BINARY64 && defined(__SIZEOF_INT128__)
        // Restrict exact accumulation to bounded ordinary values and a size
        // for which eight independent unsigned sums cannot overflow.
        if (size < 128 || size > 2048 || size % 8 ||
                fegetround() != FE_TONEAREST || !nvarray_can_reorder_float_elements()) return false;
        int low = 2047, high = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, 8);
            const int exponent = static_cast<int>((bits >> 52) & 2047);
            low = (std::min)(low, exponent);
            high = (std::max)(high, exponent);
        }
        const int spread = high - low;
        // These exponents are a strict subset of the original norm domain.
        if (low < 858 || high > 1188 || spread > 10) return false;
        const int lane_bits = nvarray_sort_bit_length(static_cast<uint64_t>(size / 8 - 1));
        if (53 + spread + lane_bits > 64) return false;

        // All terms are exact integer multiples of the same binary quantum.
        // The Neumaier/Fast2Sum residuals are exact multiples of that quantum
        // as well. With at most 2048 terms and this exponent spread, the sum
        // of their absolute rounding errors fits in 53 significant bits, so
        // the original compensated result is the correctly rounded exact sum.
        uint64_t lanes[8] = {}, all_bits = 0, later_bits = 0;
        const Py_ssize_t half = (size / 2 + 7) & ~Py_ssize_t{7};
        for (Py_ssize_t i = 0; i < size; i += 8) {
            uint64_t group = 0;
            for (int lane = 0; lane < 8; ++lane) {
                uint64_t bits;
                memcpy(&bits, source + i + lane, 8);
                const int exponent = static_cast<int>((bits >> 52) & 2047);
                const uint64_t significand = (bits & UINT64_C(0x000fffffffffffff)) |
                                              UINT64_C(0x0010000000000000);
                const uint64_t term = significand << (exponent - low);
                lanes[lane] += term;
                group |= term;
            }
            all_bits |= group;
            if (i >= half) later_bits |= group;
        }
        using Wide = __uint128_t;
        Wide sum = 0;
        for (auto lane : lanes) sum += lane;
        const uint64_t upper = static_cast<uint64_t>(sum >> 64);
        const int length = upper ? 64 + nvarray_sort_bit_length(upper)
                                 : nvarray_sort_bit_length(static_cast<uint64_t>(sum));
        const int shift = length - 53;
        uint64_t significand = static_cast<uint64_t>(sum >> shift);
        const Wide remainder = sum & ((Wide{1} << shift) - 1);
        const Wide halfway = Wide{1} << (shift - 1);
        if (remainder > halfway || (remainder == halfway && (significand & 1))) ++significand;
        int exponent = low + length - 53;
        if (significand == (UINT64_C(1) << 53)) {
            significand >>= 1;
            ++exponent;
        }
        const int half_exponent = nvarray_sort_bit_length(static_cast<uint64_t>(size / 2)) - 1;
        const int largest_ulp = spread + nvarray_sort_bit_length(static_cast<uint64_t>(size - 1)) + 2;
        // At least half the terms have already raised the partial sum to
        // size/2 times the smallest power of two. A later term with a bit
        // below that sum's ulp proves an inexact addition. If even the final
        // exact sum is representable and neither an inexact nor an all-exact
        // sequence can be proven, use the ordinary compensated loop.
        const bool inexact = remainder != 0 ||
            (later_bits & ((UINT64_C(1) << half_exponent) - 1)) != 0;
        if (!inexact && (all_bits & ((UINT64_C(1) << largest_ulp) - 1))) return false;
        if (inexact) feraiseexcept(FE_INEXACT);
        const uint64_t bits = (static_cast<uint64_t>(exponent) << 52) |
                              (significand & UINT64_C(0x000fffffffffffff));
        memcpy(answer, &bits, 8);
        return true;
    #else
        return false;
    #endif
    }

    static int nvarray_can_reorder_float_columns(int simple_operation, Py_ssize_t row_step,
                                                  Py_ssize_t column_step, Py_ssize_t columns) {
    #if NVARRAY_X64_SSE2 || NVARRAY_MSVC_ARM64
        // Keep row order for libm calls, potentially overlapping output rows,
        // and floating-point modes in which an exception can trap.
        if (!simple_operation || column_step <= 0 || row_step / column_step < columns)
            return 0;
        return nvarray_can_reorder_float_elements();
    #else
        return nvarray_can_defer_divide();
    #endif
    }

    static int nvarray_divide_deferred_neon(const double *left, const double *right,
                                            double *out, Py_ssize_t size,
                                            uint64_t rejected_flags) {
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_ARM_NEON && \
        NVARRAY_IEEE_BINARY64 && (defined(__GNUC__) || defined(__clang__)))
        uint64_t fpsr, result_flags;
    #if NVARRAY_MSVC_ARM64
        fpsr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(fpsr) :: "memory");
    #endif
        if (fpsr & rejected_flags) return 0;
        Py_ssize_t i = nvarray_divide_neon(left, right, out, size);
        for (; i < size; ++i)
            out[i] = left[i] / right[i];
    #if NVARRAY_MSVC_ARM64
        result_flags = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(result_flags) :: "memory");
    #endif
        if (result_flags & rejected_flags) {
    #if NVARRAY_MSVC_ARM64
            _WriteStatusReg(ARM64_FPSR, fpsr);
    #else
            __asm__ volatile ("msr fpsr, %0" :: "r"(fpsr) : "memory");
    #endif
            return 0;
        }
        return 1;
    #else
        return 0;
    #endif
    }

    static bool nvarray_subtract_quiet_neon(const double *left, const double *right,
                                           double *target, Py_ssize_t size) noexcept {
    #if NVARRAY_ARM64_LIBM && NVARRAY_ARM_NEON
        if (size < 16 || !nvarray_arm64_libm::default_mode()) return false;
        constexpr uint64_t exceptional = FE_INVALID | FE_OVERFLOW;
        uint64_t before, after;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & exceptional) return false;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int lane = 0; lane < 8; lane += 2)
                vst1q_f64(target + i + lane,
                    vsubq_f64(vld1q_f64(left + i + lane), vld1q_f64(right + i + lane)));
        }
        for (; i < size; ++i) target[i] = left[i] - right[i];
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
        if (!(after & exceptional)) return true;
        // The caller can recalculate a fresh result with normal warning handling.
        __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
    #endif
        return false;
    }

    #if NVARRAY_ARM64_LIBM && NVARRAY_ARM_NEON && defined(__GNUC__) && !defined(__clang__)
    #define NVARRAY_GCC_ARM64_ADD 1
    __attribute__((noinline))
    #else
    #define NVARRAY_GCC_ARM64_ADD 0
    #endif
    static bool nvarray_add_quiet_neon(const double *left, const double *right,
                                           double *target, Py_ssize_t size) noexcept {
    #if NVARRAY_GCC_ARM64_ADD
        if (size % 8 != 0 || !nvarray_arm64_libm::default_mode()) return false;
        constexpr uint64_t exceptional = FE_INVALID | FE_OVERFLOW;
        uint64_t before, after;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & exceptional) return false;
        Py_ssize_t i = 0;
        for (; i < size; i += 8) {
            for (int lane = 0; lane < 8; lane += 2) {
                const auto a = vld1q_f64(left + i + lane);
                const auto b = vld1q_f64(right + i + lane);
                float64x2_t sum;
                // Preserve the operand order of the existing packed GCC addition.
                __asm__("fadd %0.2d, %1.2d, %2.2d" : "=w"(sum) : "w"(b), "w"(a));
                vst1q_f64(target + i + lane, sum);
            }
        }
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
        if (!(after & exceptional)) return true;
        // The caller can recalculate a fresh result with normal warning handling.
        __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
    #endif
        return false;
    }

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    static inline float64x2_t nvarray_load_strided_pair(const double *data, Py_ssize_t step) {
        if (step == 1) return vld1q_f64(data);
        if (step == 0) return vdupq_n_f64(*data);
        return vld1q_lane_f64(data + step, vld1q_dup_f64(data), 1);
    }
    #endif
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
    static inline float64x2_t nvarray_extreme_strided_load(const double *source,
                                                           Py_ssize_t step, uint64x2_t *nan) {
        uint64x2_t bits = vreinterpretq_u64_f64(nvarray_load_strided_pair(source, step));
        uint64x2_t mask = vcgtq_u64(vandq_u64(bits, vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                                    vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        *nan = vorrq_u64(*nan, mask);
        return vreinterpretq_f64_u64(vbicq_u64(bits, mask));
    }

    static inline double nvarray_ordered_arithmetic(double left, double right, int op) {
        double result;
        /* Preserve operand order when both values are NaNs. */
        if (op == 0)
            __asm__ volatile ("fadd %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        else if (op == 1)
            __asm__ volatile ("fsub %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        else if (op == 2)
            __asm__ volatile ("fmul %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        else
            __asm__ volatile ("fdiv %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        return result;
    }

    template <int Operation>
    static inline float64x2_t nvarray_ordered_arithmetic_pair(float64x2_t left, float64x2_t right) {
        float64x2_t result;
        // Match scalar NaN operand precedence in each lane.
        if (Operation == 0)
            __asm__("fadd %0.2d, %1.2d, %2.2d" : "=w"(result) : "w"(left), "w"(right));
        else if (Operation == 1)
            __asm__("fsub %0.2d, %1.2d, %2.2d" : "=w"(result) : "w"(left), "w"(right));
        else if (Operation == 2)
            __asm__("fmul %0.2d, %1.2d, %2.2d" : "=w"(result) : "w"(left), "w"(right));
        else
            __asm__("fdiv %0.2d, %1.2d, %2.2d" : "=w"(result) : "w"(left), "w"(right));
        return result;
    }

    template <int Operation, int LeftStep = 1, int RightStep = 1>
    static inline void nvarray_ordered_arithmetic_packed(
            const double *left, const double *right, double *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        const auto left_scalar = LeftStep ? vdupq_n_f64(0) : vdupq_n_f64(left[0]);
        const auto right_scalar = RightStep ? vdupq_n_f64(0) : vdupq_n_f64(right[0]);
        if (LeftStep != RightStep) {
            for (; i <= size - 8; i += 8) {
                const auto inputs = vld1q_f64_x4((LeftStep ? left : right) + i);
                float64x2x4_t results;
                for (int lane = 0; lane < 4; ++lane) {
                    const auto a = LeftStep ? inputs.val[lane] : left_scalar;
                    const auto b = RightStep ? inputs.val[lane] : right_scalar;
                    results.val[lane] = nvarray_ordered_arithmetic_pair<Operation>(a, b);
                }
                vst1q_f64_x4(out + i, results);
            }
        }
        if (LeftStep == 1 && RightStep == 1) {
            for (; i <= size - 8; i += 8) {
                float64x2_t values[4];
                for (int lane = 0; lane < 4; ++lane)
                    values[lane] = nvarray_ordered_arithmetic_pair<Operation>(
                        vld1q_f64(left + i + 2*lane), vld1q_f64(right + i + 2*lane));
                for (int lane = 0; lane < 4; ++lane)
                    vst1q_f64(out + i + 2*lane, values[lane]);
            }
        }
        for (; i <= size - 2; i += 2) {
            const auto a = LeftStep ? vld1q_f64(left + i) : left_scalar;
            const auto b = RightStep ? vld1q_f64(right + i) : right_scalar;
            const auto result = nvarray_ordered_arithmetic_pair<Operation>(a, b);
            vst1q_f64(out + i, result);
        }
        if (i < size)
            out[i] = nvarray_ordered_arithmetic(left[i * LeftStep], right[i * RightStep], Operation);
    }

    template <int LeftStep, int RightStep>
    static inline void nvarray_packed_arithmetic(
            const double *left, const double *right, double *out, Py_ssize_t size, int op) {
        switch (op) {
            case 0: nvarray_ordered_arithmetic_packed<0, LeftStep, RightStep>(left, right, out, size); break;
            case 1: nvarray_ordered_arithmetic_packed<1, LeftStep, RightStep>(left, right, out, size); break;
            case 2: nvarray_ordered_arithmetic_packed<2, LeftStep, RightStep>(left, right, out, size); break;
            case 3: nvarray_ordered_arithmetic_packed<3, LeftStep, RightStep>(left, right, out, size); break;
        }
    }

    template <bool Strided>
    static inline float64x2_t nvarray_load_division_pair(
            const double *data, Py_ssize_t index, Py_ssize_t step, float64x2_t scalar) {
        if (Strided) return nvarray_load_strided_pair(data + index * step, step);
        return step ? vld1q_f64(data + index) : scalar;
    }

    template <bool Strided>
    static Py_ssize_t nvarray_divide_with_zeros_neon_impl(
            const double *left, const double *right, double *out, Py_ssize_t size,
            Py_ssize_t left_step, Py_ssize_t right_step) {
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        const float64x2_t nan = vdupq_n_f64(NAN);
        const float64x2_t left_scalar = left_step ? vdupq_n_f64(0) : vdupq_n_f64(*left);
        const float64x2_t right_scalar = right_step ? vdupq_n_f64(0) : vdupq_n_f64(*right);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint64x2_t bzero[4];
            float64x2_t divisors[4];
            uint64x2_t any = zero;
            for (int j = 0; j < 4; j++) {
                divisors[j] = nvarray_load_division_pair<Strided>(
                    right, i + 2*j, right_step, right_scalar);
                uint64x2_t bits = vreinterpretq_u64_f64(divisors[j]);
                bzero[j] = vceqq_u64(vandq_u64(bits, magnitude), zero);
                any = vorrq_u64(any, bzero[j]);
            }
            if (!(vgetq_lane_u64(any, 0) | vgetq_lane_u64(any, 1))) {
                for (int j = 0; j < 8; j += 2)
                    vst1q_f64(out + i + j, vdivq_f64(
                        nvarray_load_division_pair<Strided>(left, i + j, left_step, left_scalar),
                        divisors[j / 2]));
                continue;
            }
            for (int j = 0; j < 8; j += 2) {
                float64x2_t a = nvarray_load_division_pair<Strided>(left, i + j, left_step, left_scalar);
                float64x2_t b = divisors[j / 2];
                uint64x2_t abits = vandq_u64(vreinterpretq_u64_f64(a), magnitude);
                float64x2_t quotient = vdivq_f64(a, b);
                /* The scalar zero-divisor path retains NaN bits, even for signaling NaNs. */
                quotient = vbslq_f64(vandq_u64(bzero[j / 2], vceqq_u64(abits, zero)), nan, quotient);
                quotient = vbslq_f64(vandq_u64(bzero[j / 2], vcgtq_u64(abits, infinity)), a, quotient);
                vst1q_f64(out + i + j, quotient);
            }
        }
        return i;
    }
    #endif

    static int nvarray_strided_float_extreme(const double *data, Py_ssize_t size,
                                              Py_ssize_t step, int op, double *result) {
    #if NVARRAY_MSVC_ARM64
        if (size < 8 || (step != 1 && step != -1) ||
            !nvarray_arm64_extreme_fpcr_supported()) return 0;
        if (step == 1) return nvarray_extreme_loop<false, true>(data, size, op, result);
        int status = nvarray_extreme_loop<false, false>(data - (size - 1), size, op, result);
        if (status == 1 && *result == 0.0) {
            for (Py_ssize_t i = 0; i < size; ++i) {
                if (data[-i] == 0.0) {
                    *result = data[-i];
                    break;
                }
            }
        }
        return status;
    #elif NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        if (size < 8) return 0;
        uint64x2_t nan = vdupq_n_u64(0);
        float64x2_t a = nvarray_extreme_strided_load(data, step, &nan);
        float64x2_t b = nvarray_extreme_strided_load(data + 2 * step, step, &nan);
        float64x2_t c = nvarray_extreme_strided_load(data + 4 * step, step, &nan);
        float64x2_t d = nvarray_extreme_strided_load(data + 6 * step, step, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = vminq_f64(a, nvarray_extreme_strided_load(data + i * step, step, &nan));
                b = vminq_f64(b, nvarray_extreme_strided_load(data + (i + 2) * step, step, &nan));
                c = vminq_f64(c, nvarray_extreme_strided_load(data + (i + 4) * step, step, &nan));
                d = vminq_f64(d, nvarray_extreme_strided_load(data + (i + 6) * step, step, &nan));
            }
            a = vminq_f64(vminq_f64(a, b), vminq_f64(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = vmaxq_f64(a, nvarray_extreme_strided_load(data + i * step, step, &nan));
                b = vmaxq_f64(b, nvarray_extreme_strided_load(data + (i + 2) * step, step, &nan));
                c = vmaxq_f64(c, nvarray_extreme_strided_load(data + (i + 4) * step, step, &nan));
                d = vmaxq_f64(d, nvarray_extreme_strided_load(data + (i + 6) * step, step, &nan));
            }
            a = vmaxq_f64(vmaxq_f64(a, b), vmaxq_f64(c, d));
        }
        if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) return 2;
        double x = vgetq_lane_f64(a, 0), y = vgetq_lane_f64(a, 1);
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, data + i * step, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = data[i * step];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (x == 0.0) {
            for (i = 0; i < size; i++) {
                if (data[i * step] == 0.0) {
                    x = data[i * step];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    #elif NVARRAY_X64_SSE2
        if (size < 8) return 0;
        __m128d nan = _mm_setzero_pd();
        __m128d a = nvarray_extreme_strided_load_sse2(data, step, &nan);
        __m128d b = nvarray_extreme_strided_load_sse2(data + 2 * step, step, &nan);
        __m128d c = nvarray_extreme_strided_load_sse2(data + 4 * step, step, &nan);
        __m128d d = nvarray_extreme_strided_load_sse2(data + 6 * step, step, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = _mm_min_pd(a, nvarray_extreme_strided_load_sse2(data + i * step, step, &nan));
                b = _mm_min_pd(b, nvarray_extreme_strided_load_sse2(data + (i + 2) * step, step, &nan));
                c = _mm_min_pd(c, nvarray_extreme_strided_load_sse2(data + (i + 4) * step, step, &nan));
                d = _mm_min_pd(d, nvarray_extreme_strided_load_sse2(data + (i + 6) * step, step, &nan));
            }
            a = _mm_min_pd(_mm_min_pd(a, b), _mm_min_pd(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = _mm_max_pd(a, nvarray_extreme_strided_load_sse2(data + i * step, step, &nan));
                b = _mm_max_pd(b, nvarray_extreme_strided_load_sse2(data + (i + 2) * step, step, &nan));
                c = _mm_max_pd(c, nvarray_extreme_strided_load_sse2(data + (i + 4) * step, step, &nan));
                d = _mm_max_pd(d, nvarray_extreme_strided_load_sse2(data + (i + 6) * step, step, &nan));
            }
            a = _mm_max_pd(_mm_max_pd(a, b), _mm_max_pd(c, d));
        }
        if (_mm_movemask_pd(nan)) return 2;
        double x = _mm_cvtsd_f64(a);
        double y = _mm_cvtsd_f64(_mm_unpackhi_pd(a, a));
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, data + i * step, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = data[i * step];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (x == 0.0) {
            for (i = 0; i < size; i++) {
                if (data[i * step] == 0.0) {
                    x = data[i * step];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_divide_with_zeros_neon(const double *left, const double *right,
                                                     double *out, Py_ssize_t size,
                                                     Py_ssize_t left_step, Py_ssize_t right_step) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        if ((left_step == 0 || left_step == 1) && (right_step == 0 || right_step == 1))
            return nvarray_divide_with_zeros_neon_impl<false>(
                left, right, out, size, left_step, right_step);
        return nvarray_divide_with_zeros_neon_impl<true>(
            left, right, out, size, left_step, right_step);
    #else
        return 0;
    #endif
    }

    static int nvarray_positive_normal(const double *source, Py_ssize_t size) {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x0010000000000000));
        const uint64x2_t high = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t bad = vdupq_n_u64(0);
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgeq_u64(bits, high)));
            }
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
    #endif
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if (bits < UINT64_C(0x0010000000000000) ||
                    bits >= UINT64_C(0x7ff0000000000000)) return 0;
        }
        return 1;
    }

    static int nvarray_copy_self_extreme(const double *source, double *target, Py_ssize_t size) {
        Py_ssize_t i = 0;
        uint64_t signaling = 0;
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                uint64x2_t nan = vcgtq_u64(vandq_u64(bits, magnitude), infinity);
                invalid = vorrq_u64(invalid, vandq_u64(nan, vceqq_u64(vandq_u64(bits, quiet), zero)));
                vst1q_f64(target + i + j, vreinterpretq_f64_u64(bits));
            }
        }
        signaling = vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1);
    #endif
        for (; i < size; i++) {
            uint64_t bits, mag;
            memcpy(&bits, source + i, sizeof(bits));
            memcpy(target + i, &bits, sizeof(bits));
            mag = bits & UINT64_C(0x7fffffffffffffff);
            signaling |= mag > UINT64_C(0x7ff0000000000000)
                && !(bits & UINT64_C(0x0008000000000000));
        }
        return signaling != 0;
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_zero_product_prefix_avx2(const double *source,
                                                       Py_ssize_t size,
                                                       uint64_t &signs) noexcept {
        constexpr Py_ssize_t block = 64;
        const auto magnitude = _mm256_set1_epi64x(INT64_MAX);
        const auto minimum = _mm256_set1_epi64x(INT64_C(0x0010000000000000));
        const auto maximum = _mm256_set1_epi64x(INT64_C(0x7fefffffffffffff));
        const auto zero = _mm256_setzero_si256();
        Py_ssize_t start = 1;
        for (; size - start >= block; start += block) {
            auto outside = zero;
            auto block_signs = zero;
            for (Py_ssize_t j = 0; j < block; j += 4) {
                const auto bits = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(source + start + j));
                const auto absolute = _mm256_and_si256(bits, magnitude);
                const auto subnormal = _mm256_andnot_si256(_mm256_cmpeq_epi64(absolute, zero),
                                                          _mm256_cmpgt_epi64(minimum, absolute));
                outside = _mm256_or_si256(outside,
                    _mm256_or_si256(subnormal, _mm256_cmpgt_epi64(absolute, maximum)));
                block_signs = _mm256_xor_si256(block_signs, bits);
            }
            if (!_mm256_testz_si256(outside, outside)) break;
            const unsigned mask = _mm256_movemask_pd(_mm256_castsi256_pd(block_signs));
            const unsigned halves = mask ^ (mask >> 2);
            signs ^= static_cast<uint64_t>((halves ^ (halves >> 1)) & 1) << 63;
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return start;
    }
    #endif

    static Py_ssize_t nvarray_leading_zero_product_prefix(const double *source, Py_ssize_t size,
                                                            double *result) noexcept {
    #if NVARRAY_IEEE_BINARY64
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t minimum = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        uint64_t signs, bits;
        memcpy(&signs, source, sizeof(signs));
        if (signs & ~sign) return 0;

        // Multiplying zero by a finite normal or zero only changes its sign.
        Py_ssize_t start = 1;
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 129 && nvarray_avx2_supported())
            start = nvarray_zero_product_prefix_avx2(source, size, signs);
    #endif
        while (start < size) {
            const Py_ssize_t end = start + std::min<Py_ssize_t>(64, size - start);
            uint64_t outside = 0, block_signs = 0;
            for (Py_ssize_t i = start; i < end; ++i) {
                memcpy(&bits, source + i, sizeof(bits));
                const uint64_t magnitude = bits & ~sign;
                outside |= (magnitude != 0) & (magnitude - minimum >= infinity - minimum);
                block_signs ^= bits;
            }
            if (outside) break;
            signs ^= block_signs;
            start = end;
        }
        signs &= sign;
        memcpy(result, &signs, sizeof(signs));
        return start;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    template<bool Product>
    static void nvarray_axis0_float_rows(const double *source, double *__restrict target,
                                        Py_ssize_t rows, Py_ssize_t columns,
                                        Py_ssize_t row_step) noexcept {
        std::fill_n(target, columns, Product ? 1.0 : 0.0);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const double *values = source + row * row_step;
            for (Py_ssize_t column = 0; column < columns; ++column)
                target[column] = Product ? target[column] * values[column]
                                         : target[column] + values[column];
        }
    }
    #endif

    #if !NVARRAY_COMMON_KERNELS
    template<bool Product, int ColumnStep>
    static void nvarray_axis0_int64_reduce_loop(const uint64_t *source, uint64_t *__restrict target,
                                                Py_ssize_t rows, Py_ssize_t columns,
                                                Py_ssize_t row_step) noexcept {
        Py_ssize_t column = 0;
        for (; columns - column >= 4; column += 4) {
            uint64_t a = Product, b = Product, c = Product, d = Product;
            const uint64_t *first = source + column * ColumnStep;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const uint64_t *values = first + row * row_step;
                a = Product ? a * values[0] : a + values[0];
                b = Product ? b * values[ColumnStep] : b + values[ColumnStep];
                c = Product ? c * values[2 * ColumnStep] : c + values[2 * ColumnStep];
                d = Product ? d * values[3 * ColumnStep] : d + values[3 * ColumnStep];
            }
            target[column] = a;
            target[column + 1] = b;
            target[column + 2] = c;
            target[column + 3] = d;
        }
        for (; column < columns; ++column) {
            const uint64_t *first = source + column * ColumnStep;
            uint64_t aggregate = Product;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const uint64_t value = first[row * row_step];
                aggregate = Product ? aggregate * value : aggregate + value;
            }
            target[column] = aggregate;
        }
    }
    #endif

    #if !NVARRAY_COMMON_KERNELS
    template<bool Adjacent>
    static void nvarray_axis0_int64_sum_rows(
        const uint64_t *source, uint64_t *__restrict target, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        std::fill_n(target, columns, uint64_t{0});
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const uint64_t *values = source + row * row_step;
            for (Py_ssize_t column = 0; column < columns; ++column)
                target[column] += values[Adjacent ? column : column * column_step];
        }
    }
    #endif

    static void nvarray_sum_boolean_columns(const unsigned char *source, int64_t *target,
                                             Py_ssize_t rows, Py_ssize_t columns,
                                             Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        constexpr Py_ssize_t tile = 64;
        constexpr Py_ssize_t batch = 255;
        if (column_step == -1) source -= columns - 1;
        for (Py_ssize_t start = 0; start < columns;) {
            const Py_ssize_t width = std::min(tile, columns - start);
            auto *output = target + start;
            std::fill_n(output, width, int64_t{0});
            for (Py_ssize_t row = 0; row < rows;) {
                const Py_ssize_t count = std::min(batch, rows - row);
                unsigned char partial[tile] = {};
                for (Py_ssize_t i = 0; i < count; ++i) {
                    const auto *values = source + (row + i) * row_step + start;
                    for (Py_ssize_t col = 0; col < width; ++col)
                        partial[col] += values[col] != 0;
                }
                for (Py_ssize_t col = 0; col < width; ++col)
                    output[col] += partial[col];
                row += count;
            }
            start += width;
        }
        if (column_step == -1) std::reverse(target, target + columns);
    }

    static bool nvarray_axis0_int64_reduce(const int64_t *source, int64_t *target,
                                            Py_ssize_t rows, Py_ssize_t columns,
                                            Py_ssize_t row_step, Py_ssize_t column_step, bool product) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        const auto *values = reinterpret_cast<const uint64_t *>(source);
        auto *out = reinterpret_cast<uint64_t *>(target);
        const bool adjacent = column_step == 1 || column_step == -1;
        if (!product && (!adjacent || (rows >= 32 && columns >= 128))) {
            if (column_step == 1) {
                nvarray_axis0_int64_sum_rows<true>(values, out, rows, columns, row_step, 1);
            } else if (column_step == -1) {
                // Accumulate ascending physical columns and reverse the result once.
                nvarray_axis0_int64_sum_rows<true>(values - (columns - 1), out,
                                                  rows, columns, row_step, 1);
                std::reverse(out, out + columns);
            } else {
                nvarray_axis0_int64_sum_rows<false>(values, out, rows, columns,
                                                   row_step, column_step);
            }
            return true;
        }
        if (column_step == 1) {
            if (product) nvarray_axis0_int64_reduce_loop<true, 1>(values, out, rows, columns, row_step);
            else nvarray_axis0_int64_reduce_loop<false, 1>(values, out, rows, columns, row_step);
            return true;
        }
        if (column_step == -1) {
            if (product) nvarray_axis0_int64_reduce_loop<true, -1>(values, out, rows, columns, row_step);
            else nvarray_axis0_int64_reduce_loop<false, -1>(values, out, rows, columns, row_step);
            return true;
        }
    #endif
        return false;
    }

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template<bool Product, bool Wide>
    static Py_ssize_t nvarray_axis0_float_blocks(const double *source, double *target,
                                                  Py_ssize_t rows, Py_ssize_t columns,
                                                  Py_ssize_t row_step, Py_ssize_t column_step) {
        const auto identity = vdupq_n_f64(Product ? 1.0 : 0.0);
        const auto fold = [](float64x2_t previous, float64x2_t values) {
            return Product ? vmulq_f64(previous, values) : vaddq_f64(previous, values);
        };
        const auto store = [=](Py_ssize_t column, float64x2_t values) {
            if (column_step == 1) vst1q_f64(target + column, values);
            else vst1q_f64(target + columns - column - 2, vextq_f64(values, values, 1));
        };
        constexpr Py_ssize_t width = Wide ? 16 : 8;
        Py_ssize_t column = 0;
        for (; columns - column >= width; column += width) {
            auto first = identity, second = identity, third = identity, fourth = identity;
            auto fifth = identity, sixth = identity, seventh = identity, eighth = identity;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                // Visit the neighboring columns of a row before advancing.
                const double *values = source + row * row_step + column;
                first = fold(first, vld1q_f64(values));
                second = fold(second, vld1q_f64(values + 2));
                third = fold(third, vld1q_f64(values + 4));
                fourth = fold(fourth, vld1q_f64(values + 6));
                if (Wide) {
                    fifth = fold(fifth, vld1q_f64(values + 8));
                    sixth = fold(sixth, vld1q_f64(values + 10));
                    seventh = fold(seventh, vld1q_f64(values + 12));
                    eighth = fold(eighth, vld1q_f64(values + 14));
                }
            }
            store(column, first);
            store(column + 2, second);
            store(column + 4, third);
            store(column + 6, fourth);
            if (Wide) {
                store(column + 8, fifth);
                store(column + 10, sixth);
                store(column + 12, seventh);
                store(column + 14, eighth);
            }
        }
        return column;
    }
    #endif

    static int nvarray_axis0_reduce(const double *source, double *target,
                                   Py_ssize_t rows, Py_ssize_t columns,
                                   Py_ssize_t row_step, Py_ssize_t column_step, int multiply) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #else
        uint64_t fpcr;
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
        if (fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15)) return 0;
    #endif
        // Fold adjacent physical columns, then store in logical column order.
        if (column_step == -1) source -= columns - 1;
        Py_ssize_t column = 0;
        if (rows >= 32 && columns >= 128) {
            column = multiply
                ? nvarray_axis0_float_blocks<true, true>(source, target, rows, columns, row_step, column_step)
                : nvarray_axis0_float_blocks<false, true>(source, target, rows, columns, row_step, column_step);
        } else if (rows >= 32 && columns >= 32) {
            column = multiply
                ? nvarray_axis0_float_blocks<true, false>(source, target, rows, columns, row_step, column_step)
                : nvarray_axis0_float_blocks<false, false>(source, target, rows, columns, row_step, column_step);
        }
        for (; column + 1 < columns; column += 2) {
            float64x2_t acc = vdupq_n_f64(multiply ? 1.0 : 0.0);
            if (multiply) {
                for (Py_ssize_t row = 0; row < rows; ++row)
                    acc = vmulq_f64(acc, vld1q_f64(source + row * row_step + column));
            } else {
                for (Py_ssize_t row = 0; row < rows; ++row)
                    acc = vaddq_f64(acc, vld1q_f64(source + row * row_step + column));
            }
            if (column_step == 1) vst1q_f64(target + column, acc);
            else vst1q_f64(target + columns - column - 2, vextq_f64(acc, acc, 1));
        }
        if (column < columns) {
            double acc = multiply ? 1.0 : 0.0;
            if (multiply) {
                for (Py_ssize_t row = 0; row < rows; ++row)
                    acc *= source[row * row_step + column];
            } else {
                for (Py_ssize_t row = 0; row < rows; ++row)
                    acc += source[row * row_step + column];
            }
            target[column_step == 1 ? column : 0] = acc;
        }
        return 1;
    #elif NVARRAY_X64_SSE2
        if (rows < 4 || columns < 8 ||
            (_mm_getcsr() & _MM_MASK_MASK) != _MM_MASK_MASK) return 0;
        if (column_step == -1) source -= columns - 1;
        if (multiply)
            nvarray_axis0_float_rows<true>(source, target, rows, columns, row_step);
        else
            nvarray_axis0_float_rows<false>(source, target, rows, columns, row_step);
        // Let the scalar fold select NaN payloads when a column produced a
        // NaN. The output is independent and floating-point traps are masked.
        for (Py_ssize_t col = 0; col < columns; ++col) {
            uint64_t bits;
            memcpy(&bits, target + col, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 0;
        }
        if (column_step == -1) std::reverse(target, target + columns);
        return 1;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2 || NVARRAY_ARM64_KERNELS
    template<int Step, bool Product>
    static void nvarray_axis1_float_rows(const double *source, double *target,
                                        Py_ssize_t rows, Py_ssize_t columns,
                                        Py_ssize_t row_step, Py_ssize_t column_step = Step) noexcept {
        constexpr double identity = Product ? 1.0 : 0.0;
        const Py_ssize_t step = Step ? Step : column_step;
        Py_ssize_t i = 0;
        for (; i <= rows - 4; i += 4) {
            const double *a = source + i * row_step;
            const double *b = a + row_step;
            const double *c = b + row_step;
            const double *d = c + row_step;
            // Interleave independent rows without changing any row's fold.
            double first = identity, second = identity, third = identity, fourth = identity;
            for (Py_ssize_t j = 0; j < columns; ++j) {
                first = Product ? first * a[j * step] : first + a[j * step];
                second = Product ? second * b[j * step] : second + b[j * step];
                third = Product ? third * c[j * step] : third + c[j * step];
                fourth = Product ? fourth * d[j * step] : fourth + d[j * step];
            }
            target[i] = first;
            target[i + 1] = second;
            target[i + 2] = third;
            target[i + 3] = fourth;
        }
        for (; i < rows; ++i) {
            const double *values = source + i * row_step;
            double result = identity;
            for (Py_ssize_t j = 0; j < columns; ++j)
                result = Product ? result * values[j * step] : result + values[j * step];
            target[i] = result;
        }
    }
    #endif

    static int nvarray_axis1_float_reduce(const double *source, double *target,
                                          Py_ssize_t rows, Py_ssize_t columns,
                                          Py_ssize_t row_step, Py_ssize_t column_step,
                                          bool product) noexcept {
    #if NVARRAY_X64_SSE2 || NVARRAY_ARM64_KERNELS
        if (rows < 4 || columns < 8) return 0;
        if (product && column_step != 1 && column_step != -1) return 0;
        // Forward contiguous sums use a different summation tree.
        if (!product && column_step == 1) return 0;
    #if NVARRAY_X64_SSE2
        if ((_mm_getcsr() & _MM_MASK_MASK) != _MM_MASK_MASK) return 0;
    #elif NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #else
        if (!nvarray_arm64_libm::default_mode()) return 0;
    #endif
        if (product) {
            if (column_step == 1)
                nvarray_axis1_float_rows<1, true>(source, target, rows, columns, row_step);
            else
                nvarray_axis1_float_rows<-1, true>(source, target, rows, columns, row_step);
        } else if (column_step == -1) {
            nvarray_axis1_float_rows<-1, false>(source, target, rows, columns, row_step);
        } else {
            nvarray_axis1_float_rows<0, false>(source, target, rows, columns, row_step, column_step);
        }
        return 1;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    Py_NO_INLINE static __m128d nvarray_wide_axis0_mean_totals(const int64_t *source,
                                                               Py_ssize_t rows,
                                                               Py_ssize_t row_step) noexcept {
        auto totals = _mm_setzero_pd();
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *values = source + row * row_step;
            totals = _mm_add_pd(totals, _mm_set_pd(
                static_cast<double>(values[1]), static_cast<double>(values[0])));
        }
        return totals;
    }
    #endif

    static int nvarray_axis0_int64_mean(const int64_t *source, double *target,
                                       Py_ssize_t rows, Py_ssize_t columns,
                                       Py_ssize_t row_step, Py_ssize_t column_step) {
    #if NVARRAY_ARM64_KERNELS
    #if NVARRAY_MSVC_ARM64
        const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
        if (!nvarray_arm64_extreme_fpcr_supported() ||
            (fpcr & (UINT64_C(3) << 22))) return 0;
    #else
        if (!nvarray_arm64_libm::default_mode()) return 0;
    #endif
        if (column_step == -1) source -= columns - 1;
        const double count = static_cast<double>(rows);
        Py_ssize_t column = 0;
        for (; column + 1 < columns; column += 2) {
            float64x2_t sum = vdupq_n_f64(0.0);
            for (Py_ssize_t row = 0; row < rows; ++row)
                sum = vaddq_f64(sum, vcvtq_f64_s64(vld1q_s64(source + row * row_step + column)));
            const float64x2_t mean = vdivq_f64(sum, vdupq_n_f64(count));
            if (column_step == 1) vst1q_f64(target + column, mean);
            else vst1q_f64(target + columns - column - 2, vextq_f64(mean, mean, 1));
        }
        if (column < columns) {
            double sum = 0.0;
            for (Py_ssize_t row = 0; row < rows; ++row)
                sum += static_cast<double>(source[row * row_step + column]);
            target[column_step == 1 ? column : 0] = sum / count;
        }
        return 1;
    #elif NVARRAY_X64_SSE2
        if (rows > (INT64_C(1) << 21) ||
            (_mm_getcsr() & (_MM_MASK_MASK | _MM_ROUND_MASK)) != _MM_MASK_MASK) return 0;
        if (column_step == -1) source -= columns - 1;
        const double count = static_cast<double>(rows);
        const auto denominator = _mm_set1_pd(count);
        const auto zero = _mm_setzero_si128();
        const auto bias = _mm_set1_epi64x(INT64_C(0x80000000));
        Py_ssize_t column = 0;
        for (; column + 1 < columns; column += 2) {
            auto sum = zero, bounds = zero;
            for (Py_ssize_t row = 0; row < rows; ++row) {
                const auto *values = source + row * row_step + column;
                const auto pair = _mm_loadu_si128(reinterpret_cast<const __m128i *>(values));
                bounds = _mm_or_si128(bounds, _mm_add_epi64(pair, bias));
                sum = _mm_add_epi64(sum, pair);
            }
            // Signed 32-bit inputs with this row bound give exact float
            // conversion and exact summation, including all partial sums.
            __m128d totals;
            if (_mm_movemask_epi8(_mm_cmpeq_epi32(_mm_srli_epi64(bounds, 32), zero)) == 0xffff) {
                totals = _mm_set_pd(
                    static_cast<double>(_mm_cvtsi128_si64(_mm_srli_si128(sum, 8))),
                    static_cast<double>(_mm_cvtsi128_si64(sum)));
            } else {
                // Convert wide values and add each column in its original order.
                totals = nvarray_wide_axis0_mean_totals(source + column, rows, row_step);
            }
            const auto mean = _mm_div_pd(totals, denominator);
            if (column_step == 1) _mm_storeu_pd(target + column, mean);
            else _mm_storeu_pd(target + columns - column - 2, _mm_shuffle_pd(mean, mean, 1));
        }
        if (column < columns) {
            int64_t narrow = 0;
            Py_ssize_t row = 0;
            for (; row < rows; ++row) {
                const int64_t value = source[row * row_step + column];
                if (value < INT32_MIN || value > INT32_MAX) break;
                narrow += value;
            }
            double sum = static_cast<double>(narrow);
            for (; row < rows; ++row)
                sum += static_cast<double>(source[row * row_step + column]);
            target[column_step == 1 ? column : 0] = sum / count;
        }
        return 1;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_SSE2
    Py_NO_INLINE static double nvarray_axis1_wide_integer_sum(const int64_t *values,
                                                               Py_ssize_t columns,
                                                               Py_ssize_t step) noexcept {
        // Match the eight accumulators of the contiguous float sum.
        double partial[8] = {};
        Py_ssize_t i = 0;
        for (; columns - i >= 8; i += 8)
            for (int j = 0; j < 8; ++j)
                partial[j] += static_cast<double>(values[(i + j) * step]);
        double sum = ((partial[0] + partial[1]) + (partial[2] + partial[3])) +
                     ((partial[4] + partial[5]) + (partial[6] + partial[7]));
        for (; i < columns; ++i) sum += static_cast<double>(values[i * step]);
        return sum;
    }
    #endif

    static int nvarray_axis1_int64_mean(const int64_t *source, double *target,
                                       Py_ssize_t rows, Py_ssize_t columns,
                                       Py_ssize_t row_step, Py_ssize_t column_step) {
    #if NVARRAY_MSVC_ARM64
        const uint64_t fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
        if (!nvarray_arm64_extreme_fpcr_supported() || (fpcr & (UINT64_C(3) << 22))) return 0;
        const double count = static_cast<double>(columns);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const int64_t *values = source + row * row_step;
            float64x2_t sums[4] = {vdupq_n_f64(0.0), vdupq_n_f64(0.0),
                                   vdupq_n_f64(0.0), vdupq_n_f64(0.0)};
            Py_ssize_t column = 0;
            for (; column <= columns - 8; column += 8) {
                for (int j = 0; j < 4; ++j) {
                    const Py_ssize_t offset = column + 2*j;
                    int64x2_t pair = column_step == 1 ? vld1q_s64(values + offset)
                        : vld1q_s64(values - offset - 1);
                    if (column_step == -1) pair = vextq_s64(pair, pair, 1);
                    sums[j] = vaddq_f64(sums[j], vcvtq_f64_s64(pair));
                }
            }
            // Match _contiguous_sum_float's eight accumulators and their tree.
            const float64x2_t halves = vpaddq_f64(vpaddq_f64(sums[0], sums[1]),
                                                   vpaddq_f64(sums[2], sums[3]));
            double sum = vgetq_lane_f64(halves, 0) + vgetq_lane_f64(halves, 1);
            for (; column < columns; ++column)
                sum += static_cast<double>(values[column * column_step]);
            target[row] = sum / count;
        }
        return 1;
    #elif NVARRAY_X64_SSE2
        if ((_mm_getcsr() & (_MM_MASK_MASK | _MM_ROUND_MASK)) != _MM_MASK_MASK) return 0;
        const double count = static_cast<double>(columns);
        const auto zero = _mm_setzero_si128();
        const auto bias = _mm_set1_epi64x(INT64_C(0x80000000));
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const int64_t *logical = source + row * row_step;
            const int64_t *first = column_step == 1 ? logical : logical - (columns - 1);
            auto sum = zero, bounds = zero;
            Py_ssize_t i = 0;
            for (; columns - i >= 2; i += 2) {
                const auto pair = _mm_loadu_si128(reinterpret_cast<const __m128i *>(first + i));
                sum = _mm_add_epi64(sum, pair);
                bounds = _mm_or_si128(bounds, _mm_add_epi64(pair, bias));
            }
            const int64_t tail = i < columns ? first[i] : 0;
            // With at most 128 signed 32-bit inputs, every partial sum is exact.
            if (_mm_movemask_epi8(_mm_cmpeq_epi32(_mm_srli_epi64(bounds, 32), zero)) == 0xffff &&
                tail >= INT32_MIN && tail <= INT32_MAX) {
                const int64_t total = _mm_cvtsi128_si64(sum) +
                    _mm_cvtsi128_si64(_mm_srli_si128(sum, 8)) + tail;
                target[row] = static_cast<double>(total) / count;
            } else {
                target[row] = nvarray_axis1_wide_integer_sum(logical, columns, column_step) / count;
            }
        }
        return 1;
    #else
        if (fegetround() != FE_TONEAREST || !nvarray_can_reorder_float_elements()) return 0;
        // Convert and add in the same eight-lane order as the existing
        // packed float reduction. Keep the layout selection outside the loop.
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *values = source + row * row_step;
            double partial[8] = {};
            Py_ssize_t i = 0;
            if (column_step == 1) {
                for (; i + 8 <= columns; i += 8)
                    for (int j = 0; j < 8; ++j) partial[j] += static_cast<double>(values[i+j]);
            } else {
                for (; i + 8 <= columns; i += 8)
                    for (int j = 0; j < 8; ++j) partial[j] += static_cast<double>(values[-i-j]);
            }
            double sum = ((partial[0] + partial[1]) + (partial[2] + partial[3])) +
                         ((partial[4] + partial[5]) + (partial[6] + partial[7]));
            for (; i < columns; ++i) sum += static_cast<double>(values[i * column_step]);
            target[row] = sum / static_cast<double>(columns);
        }
        return 1;
    #endif
    }

    static bool nvarray_axis1_int64_product(
        const int64_t *source, int64_t *target, Py_ssize_t rows, Py_ssize_t columns,
        Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        if (column_step != 1 && column_step != -1) return false;
        const auto *first = reinterpret_cast<const uint64_t *>(source);
        if (column_step == -1) first -= columns - 1;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *values = first + row * row_step;
            uint64_t a = 1, b = 1, c = 1, d = 1;
            Py_ssize_t column = 0;
            for (; columns - column >= 4; column += 4) {
                a *= values[column];
                b *= values[column + 1];
                c *= values[column + 2];
                d *= values[column + 3];
            }
            uint64_t product = (a * b) * (c * d);
            for (; column < columns; ++column) product *= values[column];
            memcpy(target + row, &product, sizeof(product));
        }
        return true;
    #else
        return false;
    #endif
    }

    static int nvarray_axis1_integer_sum(const void *source, int64_t *target,
                                         Py_ssize_t rows, Py_ssize_t columns,
                                         Py_ssize_t row_step, Py_ssize_t column_step,
                                         int is_bool) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (column_step != 1 && column_step != -1) return 0;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            uint64_t total = 0;
            Py_ssize_t column = 0;
            if (is_bool) {
                const unsigned char *values = (const unsigned char *)source + row * row_step;
                const uint8x16_t zero = vdupq_n_u8(0), one = vdupq_n_u8(1);
                for (; column <= columns - 16; column += 16) {
                    const unsigned char *block = column_step == 1
                        ? values + column : values - column - 15;
                    uint8x16_t truth = vandq_u8(vcgtq_u8(vld1q_u8(block), zero), one);
                    total += vaddlvq_u8(truth);
                }
                for (; column < columns; ++column)
                    total += values[column * column_step] != 0;
            } else {
                const int64_t *values = (const int64_t *)source + row * row_step;
                uint64x2_t acc = vdupq_n_u64(0);
                for (; column <= columns - 4; column += 4) {
                    const int64_t *block = column_step == 1
                        ? values + column : values - column - 3;
                    acc = vaddq_u64(acc, vreinterpretq_u64_s64(vld1q_s64(block)));
                    acc = vaddq_u64(acc, vreinterpretq_u64_s64(vld1q_s64(block + 2)));
                }
                total = vaddvq_u64(acc);
                for (; column < columns; ++column)
                    total += (uint64_t)values[column * column_step];
            }
            memcpy(target + row, &total, sizeof(total));
        }
        return 1;
    #elif !NVARRAY_COMMON_KERNELS
        if (is_bool || columns < 16 || (column_step != 1 && column_step != -1))
            return 0;
        const auto *first = static_cast<const uint64_t *>(source);
        if (column_step == -1) first -= columns - 1;
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *values = first + row * row_step;
            uint64_t total = 0;
            for (Py_ssize_t column = 0; column < columns; ++column)
                total += values[column];
            memcpy(target + row, &total, sizeof(total));
        }
        return 1;
    #else
        return 0;
    #endif
    }

    static void nvarray_row_norm(const double *source, double *target,
                                 Py_ssize_t rows, Py_ssize_t cols) {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        /* Barriers keep the compiler from fusing the rounded squares into FMAs. */
        if (cols == 2) {
            for (; i <= rows - 2; i += 2) {
                float64x2x2_t v = vld2q_f64(source + 2 * i);
                float64x2_t sq0 = vmulq_f64(v.val[0], v.val[0]);
                float64x2_t sq1 = vmulq_f64(v.val[1], v.val[1]);
                __asm__("" : "+w"(sq0), "+w"(sq1));
                vst1q_f64(target + i, vsqrtq_f64(vaddq_f64(sq0, sq1)));
            }
        } else if (cols == 3) {
            for (; i <= rows - 2; i += 2) {
                float64x2x3_t v = vld3q_f64(source + 3 * i);
                float64x2_t sq0 = vmulq_f64(v.val[0], v.val[0]);
                float64x2_t sq1 = vmulq_f64(v.val[1], v.val[1]);
                float64x2_t sq2 = vmulq_f64(v.val[2], v.val[2]);
                __asm__("" : "+w"(sq0), "+w"(sq1), "+w"(sq2));
                float64x2_t sum = vaddq_f64(vaddq_f64(sq0, sq1), sq2);
                vst1q_f64(target + i, vsqrtq_f64(sum));
            }
        }
    #endif
        for (; i < rows; i++) {
            double total = 0.0;
            for (Py_ssize_t j = 0; j < cols; j++) {
                double x = source[i * cols + j];
                volatile double square = x * x;
                total += square;
            }
            target[i] = sqrt(total);
        }
    }

    static Py_ssize_t nvarray_clip_scalar_neon(const double *source, double *target,                                               Py_ssize_t size, double low, double high) {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #endif
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        const float64x2_t lower = vdupq_n_f64(low);
        const float64x2_t upper = vdupq_n_f64(high);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                float64x2_t values = vld1q_f64(source + i + j);
                values = vmaxq_f64(values, lower);
                values = vminq_f64(values, upper);
                vst1q_f64(target + i + j, values);
            }
        }
        return i;
    #elif NVARRAY_X64_SSE2
        /* Zero-valued bounds need fmax/fmin signed-zero tie handling. */
        if (low == 0.0 || high == 0.0) return 0;
        const __m128d lower = _mm_set1_pd(low);
        const __m128d upper = _mm_set1_pd(high);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                __m128d values = _mm_loadu_pd(source + i + j);
                values = _mm_max_pd(values, lower);
                values = _mm_min_pd(values, upper);
                _mm_storeu_pd(target + i + j, values);
            }
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_contains_nan_neon(const double *data, Py_ssize_t size) {
    #if NVARRAY_DARWIN_ARM64 || (NVARRAY_IEEE_BINARY64 && \
        (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64))
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t found = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(data + i + j));
                found = vorrq_u64(found, vcgtq_u64(vandq_u64(bits, magnitude), infinity));
            }
        }
        return (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) ? -1 : i;
    #elif NVARRAY_X64_SSE2
        __m128d found = _mm_setzero_pd();
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                __m128d values = _mm_loadu_pd(data + i + j);
                found = _mm_or_pd(found, _mm_cmpunord_pd(values, values));
            }
        }
        return _mm_movemask_pd(found) ? -1 : i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_contains_nan_strided_neon(const double *data, Py_ssize_t size,
                                                        Py_ssize_t step) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t found = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const double *p = data + (i + j) * step;
                float64x2_t values = nvarray_load_strided_pair(p, step);
                found = vorrq_u64(found, vcgtq_u64(
                    vandq_u64(vreinterpretq_u64_f64(values), magnitude), infinity));
            }
        }
        return (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) ? -1 : i;
    #elif NVARRAY_X64_SSE2
        __m128d found = _mm_setzero_pd();
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                __m128d values = nvarray_load_pair_sse2(data + (i + j) * step, step);
                found = _mm_or_pd(found, _mm_cmpunord_pd(values, values));
            }
        }
        return _mm_movemask_pd(found) ? -1 : i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_nonzero_strided_neon(const double *data, Py_ssize_t size,
                                                   Py_ssize_t step) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t found = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const double *p = data + (i + j) * step;
                float64x2_t values = vld1q_lane_f64(p + step, vld1q_dup_f64(p), 1);
                found = vorrq_u64(found, vceqq_u64(
                    vandq_u64(vreinterpretq_u64_f64(values), magnitude), zero));
            }
        }
        if (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) return -1;
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM64_KERNELS
    template<int Step>
    static inline float64x2_t nvarray_mirrored_add_load(const double *source, Py_ssize_t index) {
        if (Step == 1) return vld1q_f64(source + index);
        const auto pair = vld1q_f64(source - index - 1);
        return vextq_f64(pair, pair, 1);
    }

    static inline uint64x2_t nvarray_mirrored_add_ambiguous(float64x2_t left, float64x2_t right,
                                                          uint64x2_t exponent) {
        const auto shared = vandq_u64(vreinterpretq_u64_f64(left), vreinterpretq_u64_f64(right));
        return vceqq_u64(vandq_u64(shared, exponent), exponent);
    }

    static inline uint64x2_t nvarray_mirrored_add_paired_nan(float64x2_t left, float64x2_t right,
                                                           uint64x2_t magnitude, uint64x2_t infinity) {
        const auto a = vandq_u64(vreinterpretq_u64_f64(left), magnitude);
        const auto b = vandq_u64(vreinterpretq_u64_f64(right), magnitude);
        return vandq_u64(vcgtq_u64(a, infinity), vcgtq_u64(b, infinity));
    }

    template<int Step>
    static bool nvarray_mirrored_add_row_impl(const double *left, const double *right,
                                              double *out, double *mirror, Py_ssize_t size) {
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        const auto exponent = vdupq_n_u64(infinity);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            const auto a0 = nvarray_mirrored_add_load<Step>(left, i);
            const auto a1 = nvarray_mirrored_add_load<Step>(left, i + 2);
            const auto a2 = nvarray_mirrored_add_load<Step>(left, i + 4);
            const auto a3 = nvarray_mirrored_add_load<Step>(left, i + 6);
            const auto b0 = nvarray_mirrored_add_load<Step>(right, i);
            const auto b1 = nvarray_mirrored_add_load<Step>(right, i + 2);
            const auto b2 = nvarray_mirrored_add_load<Step>(right, i + 4);
            const auto b3 = nvarray_mirrored_add_load<Step>(right, i + 6);
            const auto ambiguous = vorrq_u64(
                vorrq_u64(nvarray_mirrored_add_ambiguous(a0, b0, exponent),
                         nvarray_mirrored_add_ambiguous(a1, b1, exponent)),
                vorrq_u64(nvarray_mirrored_add_ambiguous(a2, b2, exponent),
                         nvarray_mirrored_add_ambiguous(a3, b3, exponent)));
            if (nvarray_arm64_libm::any(ambiguous)) {
                const auto absolute = vdupq_n_u64(magnitude);
                const auto paired = vorrq_u64(
                    vorrq_u64(nvarray_mirrored_add_paired_nan(a0, b0, absolute, exponent),
                             nvarray_mirrored_add_paired_nan(a1, b1, absolute, exponent)),
                    vorrq_u64(nvarray_mirrored_add_paired_nan(a2, b2, absolute, exponent),
                             nvarray_mirrored_add_paired_nan(a3, b3, absolute, exponent)));
                if (nvarray_arm64_libm::any(paired)) return false;
            }
            const auto s0 = vaddq_f64(a0, b0);
            const auto s1 = vaddq_f64(a1, b1);
            const auto s2 = vaddq_f64(a2, b2);
            const auto s3 = vaddq_f64(a3, b3);
            vst1q_f64(out + i, s0);
            vst1q_f64(out + i + 2, s1);
            vst1q_f64(out + i + 4, s2);
            vst1q_f64(out + i + 6, s3);
            vst1q_f64(mirror + i, s0);
            vst1q_f64(mirror + i + 2, s1);
            vst1q_f64(mirror + i + 4, s2);
            vst1q_f64(mirror + i + 6, s3);
        }
        for (; i < size; ++i) {
            const double x = left[i * Step], y = right[i * Step];
            uint64_t a, b;
            memcpy(&a, &x, sizeof(a));
            memcpy(&b, &y, sizeof(b));
            if ((a & magnitude) > infinity && (b & magnitude) > infinity) return false;
            const double sum = x + y;
            out[i] = sum;
            mirror[i] = sum;
        }
        return true;
    }
    #endif

    #if NVARRAY_X64_SSE2
    template<int Step>
    static bool nvarray_mirrored_add_row_sse2(
        const double *left, const double *right, double *out, double *mirror,
        Py_ssize_t size) noexcept {
        constexpr uint64_t exponent_bits = UINT64_C(0x7ff0000000000000);
        const auto exponent = _mm_set1_epi64x(exponent_bits);
        Py_ssize_t i = 0;
        for (; size - i >= 2; i += 2) {
            const auto a = nvarray_load_pair_sse2(left + i * Step, Step);
            const auto b = nvarray_load_pair_sse2(right + i * Step, Step);
            const auto common = _mm_and_si128(_mm_castpd_si128(a), _mm_castpd_si128(b));
            const auto both_nonfinite = _mm_cmpeq_epi32(_mm_and_si128(common, exponent), exponent);
            if (_mm_movemask_pd(_mm_castsi128_pd(both_nonfinite))) return false;
            const auto sum = _mm_add_pd(a, b);
            _mm_storeu_pd(out + i, sum);
            _mm_storeu_pd(mirror + i, sum);
        }
        if (i < size) {
            uint64_t a, b;
            memcpy(&a, left + i * Step, sizeof(a));
            memcpy(&b, right + i * Step, sizeof(b));
            if ((a & b & exponent_bits) == exponent_bits) return false;
            const double sum = left[i * Step] + right[i * Step];
            out[i] = sum;
            mirror[i] = sum;
        }
        return true;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<int Step>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_mirrored_add_row_avx2(
        const double *left, const double *right, double *out, double *mirror,
        Py_ssize_t size) noexcept {
        const auto exponent = _mm256_set1_epi64x(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        for (; size - i >= 4; i += 4) {
            constexpr int displacement = Step == -1 ? -3 : 0;
            auto a = _mm256_loadu_pd(left + i * Step + displacement);
            auto b = _mm256_loadu_pd(right + i * Step + displacement);
            if (Step == -1) {
                a = _mm256_permute4x64_pd(a, _MM_SHUFFLE(0, 1, 2, 3));
                b = _mm256_permute4x64_pd(b, _MM_SHUFFLE(0, 1, 2, 3));
            }
            const auto common = _mm256_and_si256(_mm256_castpd_si256(a), _mm256_castpd_si256(b));
            const auto both_nonfinite = _mm256_cmpeq_epi64(
                _mm256_and_si256(common, exponent), exponent);
            if (_mm256_movemask_pd(_mm256_castsi256_pd(both_nonfinite))) {
    #if defined(_MSC_VER)
                _mm256_zeroupper();
    #endif
                return false;
            }
            const auto sum = _mm256_add_pd(a, b);
            _mm256_storeu_pd(out + i, sum);
            _mm256_storeu_pd(mirror + i, sum);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i == size || nvarray_mirrored_add_row_sse2<Step>(
            left + i * Step, right + i * Step, out + i, mirror + i, size - i);
    }
    #endif

    static bool nvarray_can_mirror_float_add() noexcept {
    #if NVARRAY_ARM64_KERNELS
        return nvarray_can_defer_contiguous_divide();
    #elif NVARRAY_X64_SSE2
        const unsigned controls = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
        return (_mm_getcsr() & controls) == _MM_MASK_MASK;
    #else
        return false;
    #endif
    }

    static bool nvarray_mirrored_add_row(const double *left, const double *right,
                                         double *out, double *mirror, Py_ssize_t size,
                                         Py_ssize_t step) {
    #if NVARRAY_ARM64_KERNELS
        return step == 1 ? nvarray_mirrored_add_row_impl<1>(left, right, out, mirror, size)
                         : nvarray_mirrored_add_row_impl<-1>(left, right, out, mirror, size);
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 16 && nvarray_avx2_supported()) {
            return step == 1 ? nvarray_mirrored_add_row_avx2<1>(left, right, out, mirror, size)
                             : nvarray_mirrored_add_row_avx2<-1>(left, right, out, mirror, size);
        }
    #endif
        return step == 1 ? nvarray_mirrored_add_row_sse2<1>(left, right, out, mirror, size)
                         : nvarray_mirrored_add_row_sse2<-1>(left, right, out, mirror, size);
    #else
        return false;
    #endif
    }

    #if !NVARRAY_COMMON_KERNELS
    template<int Step>
    static void nvarray_mirrored_int64_add_loop(const uint64_t *source, uint64_t *__restrict target,
                                               Py_ssize_t rows, Py_ssize_t columns,
                                               Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        const Py_ssize_t step = Step == 0 ? column_step : Step;
        const Py_ssize_t half = rows / 2;
        for (Py_ssize_t row = 0; row < half; ++row) {
            const Py_ssize_t opposite = rows - 1 - row;
            const uint64_t *a = source + row * row_step;
            const uint64_t *b = source + opposite * row_step;
            uint64_t *out = target + row * columns;
            uint64_t *mirror = target + opposite * columns;
            Py_ssize_t column = 0;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
            if (Step) {
                constexpr Py_ssize_t width = 16;
                for (; columns - column >= width; column += width) {
                    for (Py_ssize_t j = 0; j < width; j += 2) {
                        const Py_ssize_t index = column + j;
                        const Py_ssize_t physical = Step == 1 ? index : -index - 1;
                        auto sum = vaddq_u64(vld1q_u64(a + physical), vld1q_u64(b + physical));
                        if (Step == -1) sum = vextq_u64(sum, sum, 1);
                        vst1q_u64(out + index, sum);
                        vst1q_u64(mirror + index, sum);
                    }
                }
            }
    #endif
            for (; column < columns; ++column) {
                const uint64_t sum = a[column * step] + b[column * step];
                out[column] = sum;
                mirror[column] = sum;
            }
        }
        if (rows != 2 * half) {
            const uint64_t *middle = source + half * row_step;
            uint64_t *out = target + half * columns;
            for (Py_ssize_t column = 0; column < columns; ++column)
                out[column] = middle[column * step] * 2;
        }
    }
    #endif

    static void nvarray_int64_add(const uint64_t *left, const uint64_t *right,
                                  uint64_t *__restrict target, Py_ssize_t size) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        const Py_ssize_t start = size <= 4096
            ? nvarray_integer_add_neon(left, right, target, size) : 0;
        for (Py_ssize_t i = start; i < size; ++i)
            target[i] = left[i] + right[i];
    #endif
    }

    static void nvarray_mirrored_int64_add(const uint64_t *source, uint64_t *target,
                                          Py_ssize_t rows, Py_ssize_t columns,
                                          Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
    #if !NVARRAY_COMMON_KERNELS
        if (column_step == 1)
            nvarray_mirrored_int64_add_loop<1>(source, target, rows, columns, row_step, column_step);
        else if (column_step == -1)
            nvarray_mirrored_int64_add_loop<-1>(source, target, rows, columns, row_step, column_step);
        else
            nvarray_mirrored_int64_add_loop<0>(source, target, rows, columns, row_step, column_step);
    #endif
    }

    #if defined(_MSC_VER)
    __declspec(noinline)
    #elif defined(__GNUC__) || defined(__clang__)
    __attribute__((noinline))
    #endif
    static void nvarray_mirrored_int64_ordered_rows(
            const int64_t *source, unsigned char *target, Py_ssize_t rows,
            Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
            bool greater) noexcept {
        for (Py_ssize_t row = 0; row < rows / 2; ++row) {
            const Py_ssize_t opposite = rows - row - 1;
            const auto left = source + row * row_step;
            const auto right = source + opposite * row_step;
            auto less_output = target + (greater ? opposite : row) * columns;
            auto greater_output = target + (greater ? row : opposite) * columns;
            for (Py_ssize_t column = 0; column < columns; ++column) {
                const auto offset = column * column_step;
                const auto first = left[offset], second = right[offset];
                less_output[column] = first < second;
                greater_output[column] = first > second;
            }
        }
        if (rows & 1) memset(target + (rows / 2) * columns, 0, columns);
    }

    static int nvarray_packed_arithmetic_flags(
            const double *left, const double *right, double *out,
            Py_ssize_t size, int op, int left_step, int right_step) noexcept {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64 && (defined(__GNUC__) || defined(__clang__))
        // The caller has checked that floating-point traps are masked.
        if (FE_INVALID != 1 || FE_DIVBYZERO != 2 || FE_OVERFLOW != 4) return -1;
        constexpr uint64_t mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW;
        uint64_t before, after;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & mask)
            __asm__ volatile ("msr fpsr, %0" :: "r"(before & ~mask) : "memory");
        if (!left_step)
            nvarray_packed_arithmetic<0, 1>(left, right, out, size, op);
        else if (!right_step)
            nvarray_packed_arithmetic<1, 0>(left, right, out, size, op);
        else
            nvarray_packed_arithmetic<1, 1>(left, right, out, size, op);
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
        if ((before ^ after) & mask)
            __asm__ volatile ("msr fpsr, %0" :: "r"((after & ~mask) | (before & mask)) : "memory");
        return static_cast<int>(after & mask);
    #else
        return -1;
    #endif
    }

    static Py_ssize_t nvarray_arithmetic_strided_neon(
            const double *left, const double *right, double *out, Py_ssize_t size,
            Py_ssize_t left_step, Py_ssize_t right_step, Py_ssize_t out_step, int op,
            bool packed) {
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
        if (packed) {
            nvarray_packed_arithmetic<1, 1>(left, right, out, size, op);
            return size;
        }
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            float64x2_t a[4], b[4];
            uint64x2_t both_nan = vdupq_n_u64(0);
            for (int j = 0; j < 4; j++) {
                a[j] = nvarray_load_strided_pair(left + (i + 2*j) * left_step, left_step);
                b[j] = nvarray_load_strided_pair(right + (i + 2*j) * right_step, right_step);
                uint64x2_t anan = vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(a[j]), magnitude), infinity);
                uint64x2_t bnan = vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(b[j]), magnitude), infinity);
                both_nan = vorrq_u64(both_nan, vandq_u64(anan, bnan));
            }
            if (vgetq_lane_u64(both_nan, 0) | vgetq_lane_u64(both_nan, 1)) {
                for (int j = 0; j < 8; j++) {
                    double x = left[(i + j) * left_step];
                    double y = right[(i + j) * right_step];
                    out[(i + j) * out_step] = nvarray_ordered_arithmetic(x, y, op);
                }
            } else {
                for (int j = 0; j < 4; j++) {
                    float64x2_t value = op == 0 ? vaddq_f64(a[j], b[j]) : vmulq_f64(a[j], b[j]);
                    double *target = out + (i + 2*j) * out_step;
                    if (out_step == 1) {
                        vst1q_f64(target, value);
                    } else {
                        vst1q_lane_f64(target, value, 0);
                        vst1q_lane_f64(target + out_step, value, 1);
                    }
                }
            }
        }
        for (; i < size; i++) {
            double x = left[i * left_step];
            double y = right[i * right_step];
            out[i * out_step] = nvarray_ordered_arithmetic(x, y, op);
        }
        return size;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_nonzero_divisor_prefix(const double *data, Py_ssize_t size) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t a = zero, b = zero, c = zero, d = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            a = vorrq_u64(a, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i)), magnitude), zero));
            b = vorrq_u64(b, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 2)), magnitude), zero));
            c = vorrq_u64(c, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 4)), magnitude), zero));
            d = vorrq_u64(d, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 6)), magnitude), zero));
        }
        a = vorrq_u64(vorrq_u64(a, b), vorrq_u64(c, d));
        return (vgetq_lane_u64(a, 0) | vgetq_lane_u64(a, 1)) ? -1 : i;
    #elif NVARRAY_IEEE_BINARY64 && !NVARRAY_X64_SSE2
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        if (size < block * 4) return 0;
        Py_ssize_t start = 0;
        bool previous_ambiguous = false;
        for (; size - start >= block; start += block) {
            uint64_t shared[4] = {UINT64_MAX, UINT64_MAX, UINT64_MAX, UINT64_MAX};
            for (Py_ssize_t i = start; i < start + block; i += 4) {
                for (int lane = 0; lane < 4; ++lane) {
                    uint64_t bits;
                    memcpy(&bits, data + i + lane, sizeof(bits));
                    shared[lane] &= bits;
                }
            }
            // A magnitude bit set in every lane proves that none is zero.
            const bool ambiguous = ((shared[0] & shared[1] & shared[2] & shared[3])
                                    & magnitude) == 0;
            if (ambiguous) {
                if (previous_ambiguous) break;
                unsigned zero = 0;
                for (Py_ssize_t i = start; i < start + block; ++i) {
                    uint64_t bits;
                    memcpy(&bits, data + i, sizeof(bits));
                    zero |= (bits & magnitude) == 0;
                }
                if (zero) return -1;
            }
            previous_ambiguous = ambiguous;
        }
        return start;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Step>
    static inline uint8x16_t nvarray_load_where_pair(const unsigned char *values,
                                                     Py_ssize_t index) {
        if (Step == 1) return vld1q_u8(values + index * 8);
        const uint8x16_t pair = vld1q_u8(values - (index + 1) * 8);
        return vextq_u8(pair, pair, 8);
    }

    template<int LeftStep, int RightStep>
    static Py_ssize_t nvarray_where_adjacent_64(const void *left, const void *right,
                                               const unsigned char *condition, void *out,
                                               Py_ssize_t size) {
        const auto *a = static_cast<const unsigned char *>(left);
        const auto *b = static_cast<const unsigned char *>(right);
        auto *target = static_cast<unsigned char *>(out);
        uint64_t scalar = 0;
        if (RightStep == 0) memcpy(&scalar, b, sizeof(scalar));
        const uint8x16_t scalar_pair = vreinterpretq_u8_u64(vdupq_n_u64(scalar));
        Py_ssize_t i = 0;
        const uint64x2_t zero = vdupq_n_u64(0);
        for (; i <= size - 8; i += 8) {
            uint16x8_t c16 = vmovl_u8(vld1_u8(condition + i));
            uint32x4_t low = vmovl_u16(vget_low_u16(c16));
            uint32x4_t high = vmovl_u16(vget_high_u16(c16));
            uint64x2_t masks[4] = {
                vcgtq_u64(vmovl_u32(vget_low_u32(low)), zero),
                vcgtq_u64(vmovl_u32(vget_high_u32(low)), zero),
                vcgtq_u64(vmovl_u32(vget_low_u32(high)), zero),
                vcgtq_u64(vmovl_u32(vget_high_u32(high)), zero)
            };
            for (int j = 0; j < 4; j++) {
                const Py_ssize_t offset = i + 2*j;
                const uint8x16_t x = nvarray_load_where_pair<LeftStep>(a, offset);
                const uint8x16_t y = RightStep == 0 ? scalar_pair
                                                    : nvarray_load_where_pair<RightStep>(b, offset);
                vst1q_u8(target + offset * 8, vbslq_u8(vreinterpretq_u8_u64(masks[j]), x, y));
            }
        }
        return i;
    }
    #endif

    static void nvarray_concatenate_reversed_3_2(
            const void *left, const void *right, void *out, Py_ssize_t rows,
            Py_ssize_t left_step, Py_ssize_t right_step) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        const auto *a = static_cast<const unsigned char *>(left);
        const auto *b = static_cast<const unsigned char *>(right);
        auto *target = static_cast<unsigned char *>(out);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *left_row = a + row * left_step * 8;
            const auto *right_row = b + row * right_step * 8;
            const uint8x16_t left_pair = vld1q_u8(left_row - 8);
            const uint8x16_t right_pair = vld1q_u8(right_row - 8);
            vst1q_u8(target, vextq_u8(left_pair, left_pair, 8));
            memcpy(target + 16, left_row - 16, 8);
            vst1q_u8(target + 24, vextq_u8(right_pair, right_pair, 8));
            target += 40;
        }
    #endif
    }

    static Py_ssize_t nvarray_where_float_neon(const double *left, const double *right,
                                               const unsigned char *condition, double *out,
                                               Py_ssize_t size, Py_ssize_t right_step) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        return right_step ? nvarray_where_adjacent_64<1, 1>(left, right, condition, out, size)
                          : nvarray_where_adjacent_64<1, 0>(left, right, condition, out, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int ColumnStep>
    static inline void nvarray_where_table_pair(const uint8_t *left, const uint8_t *right,
                                               uint8_t *out, Py_ssize_t index, uint8x16_t masks,
                                               uint8x16_t indices) noexcept {
        const Py_ssize_t offset = (ColumnStep == 1 ? index : -index - 1) * 8;
        const uint8x16_t selected = vqtbl1q_u8(masks, indices);
        const uint8x16_t values = vbslq_u8(selected, vld1q_u8(left + offset), vld1q_u8(right + offset));
        vst1q_u8(out + index * 8, ColumnStep == 1 ? values : vextq_u8(values, values, 8));
    }

    template<int ColumnStep>
    static void nvarray_where_packed_rows(
            const void *left, const void *right, const uint8_t *condition, void *output,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row_step,
            Py_ssize_t right_row_step, Py_ssize_t condition_row_step) noexcept {
        // Match the physical lane order before reversing the selected pair.
        const int low = ColumnStep == 1 ? 0 : 1;
        const int high = ColumnStep == 1 ? 1 : 0;
        const uint8x8_t zero = vdup_n_u8(0);
        const uint8x16_t i0 = vcombine_u8(vdup_n_u8(low), vdup_n_u8(high));
        const uint8x16_t i1 = vcombine_u8(vdup_n_u8(low + 2), vdup_n_u8(high + 2));
        const uint8x16_t i2 = vcombine_u8(vdup_n_u8(low + 4), vdup_n_u8(high + 4));
        const uint8x16_t i3 = vcombine_u8(vdup_n_u8(low + 6), vdup_n_u8(high + 6));
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *a = static_cast<const uint8_t *>(left) + row * left_row_step * 8;
            const auto *b = static_cast<const uint8_t *>(right) + row * right_row_step * 8;
            const auto *mask = condition + row * condition_row_step;
            auto *out = static_cast<uint8_t *>(output) + row * columns * 8;
            Py_ssize_t j = 0;
            for (; columns - j >= 8; j += 8) {
                const uint8x8_t truth = vcgt_u8(vld1_u8(mask + j), zero);
                const uint8x16_t masks = vcombine_u8(truth, zero);
                nvarray_where_table_pair<ColumnStep>(a, b, out, j, masks, i0);
                nvarray_where_table_pair<ColumnStep>(a, b, out, j + 2, masks, i1);
                nvarray_where_table_pair<ColumnStep>(a, b, out, j + 4, masks, i2);
                nvarray_where_table_pair<ColumnStep>(a, b, out, j + 6, masks, i3);
            }
            for (; j < columns; ++j)
                memcpy(out + j * 8, (mask[j] ? a : b) + j * ColumnStep * 8, 8);
        }
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    template<int ColumnStep>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static void nvarray_where_packed_rows_x64(
            const void *left, const void *right, const uint8_t *condition, void *output,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row_step,
            Py_ssize_t right_row_step, Py_ssize_t condition_row_step) noexcept {
        const auto zero = _mm256_setzero_si256();
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const auto *a = static_cast<const uint8_t *>(left) + row * left_row_step * 8;
            const auto *b = static_cast<const uint8_t *>(right) + row * right_row_step * 8;
            const auto *mask = condition + row * condition_row_step;
            auto *out = static_cast<uint8_t *>(output) + row * columns * 8;
            Py_ssize_t j = 0;
            for (; columns - j >= 4; j += 4) {
                int packed;
                memcpy(&packed, mask + j, sizeof(packed));
                const auto select_right = _mm256_cmpeq_epi64(
                    _mm256_cvtepu8_epi64(_mm_cvtsi32_si128(packed)), zero);
                const Py_ssize_t offset = ColumnStep == 1 ? j : -j - 3;
                auto first = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(a + offset * 8));
                auto second = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(b + offset * 8));
                if (ColumnStep == -1) {
                    first = _mm256_permute4x64_epi64(first, _MM_SHUFFLE(0, 1, 2, 3));
                    second = _mm256_permute4x64_epi64(second, _MM_SHUFFLE(0, 1, 2, 3));
                }
                const auto selected = _mm256_blendv_pd(
                    _mm256_castsi256_pd(first), _mm256_castsi256_pd(second),
                    _mm256_castsi256_pd(select_right));
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(out + j * 8),
                                    _mm256_castpd_si256(selected));
            }
            for (; j < columns; ++j)
                memcpy(out + j * 8, (mask[j] ? a : b) + j * ColumnStep * 8, 8);
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
    }
    #endif

    static bool nvarray_where_packed_rows_64(
            const void *left, const void *right, const uint8_t *condition, void *output,
            Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t left_row_step,
            Py_ssize_t right_row_step, Py_ssize_t condition_row_step,
            Py_ssize_t column_step) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (column_step == 1) {
            nvarray_where_packed_rows<1>(left, right, condition, output, rows, columns,
                                        left_row_step, right_row_step, condition_row_step);
        } else {
            nvarray_where_packed_rows<-1>(left, right, condition, output, rows, columns,
                                         left_row_step, right_row_step, condition_row_step);
        }
        return true;
    #elif NVARRAY_X64_VARIABLE_SHIFT
        if (!nvarray_avx2_supported()) return false;
        if (column_step == 1) {
            nvarray_where_packed_rows_x64<1>(left, right, condition, output, rows, columns,
                                            left_row_step, right_row_step, condition_row_step);
        } else {
            nvarray_where_packed_rows_x64<-1>(left, right, condition, output, rows, columns,
                                             left_row_step, right_row_step, condition_row_step);
        }
        return true;
    #else
        return false;
    #endif
    }

    static Py_ssize_t nvarray_skip_zero_mask_prefix_x64(
        const unsigned char *mask, Py_ssize_t size) noexcept {
    #if NVARRAY_X64_SSE2
        const auto zero = _mm_setzero_si128();
        Py_ssize_t i = 0;
        for (; size - i >= 64; i += 64) {
            const auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i));
            const auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i + 16));
            const auto c = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i + 32));
            const auto d = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i + 48));
            const auto combined = _mm_or_si128(_mm_or_si128(a, b), _mm_or_si128(c, d));
            if (_mm_movemask_epi8(_mm_cmpeq_epi8(combined, zero)) != 0xffff) return i;
        }
        for (; size - i >= 16; i += 16) {
            const auto values = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i));
            if (_mm_movemask_epi8(_mm_cmpeq_epi8(values, zero)) != 0xffff) return i;
        }
        for (Py_ssize_t j = i; j < size; ++j)
            if (mask[j]) return i;
        return size;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_pack_bool_mask_x64(
        const unsigned char *mask, Py_ssize_t size, uint16_t *packed) noexcept {
    #if NVARRAY_X64_SSE2
        const auto zero = _mm_setzero_si128();
        const auto one = _mm_set1_epi8(1);
        auto counts = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            const auto bytes = _mm_loadu_si128(reinterpret_cast<const __m128i *>(mask + i));
            const auto empty = _mm_cmpeq_epi8(bytes, zero);
            *packed++ = static_cast<uint16_t>(~_mm_movemask_epi8(empty));
            counts = _mm_add_epi64(counts, _mm_sad_epu8(_mm_andnot_si128(empty, one), zero));
        }
        Py_ssize_t count = _mm_cvtsi128_si64(counts) + _mm_cvtsi128_si64(_mm_srli_si128(counts, 8));
        if (i < size) {
            uint16_t bits = 0;
            for (unsigned lane = 0; i < size; ++i, ++lane) {
                const bool selected = mask[i] != 0;
                bits |= static_cast<uint16_t>(selected) << lane;
                count += selected;
            }
            *packed = bits;
        }
        return count;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_pack_bool_mask_rows_x64(
        const unsigned char *mask, Py_ssize_t rows, Py_ssize_t columns, uint16_t *packed) noexcept {
        if (columns % 16 == 0) return nvarray_pack_bool_mask_x64(mask, rows * columns, packed);
        const Py_ssize_t groups = columns / 16 + 1;
        Py_ssize_t count = 0;
        for (Py_ssize_t row = 0; row < rows; ++row)
            count += nvarray_pack_bool_mask_x64(mask + row * columns, columns, packed + row * groups);
        return count;
    }

    #if NVARRAY_X64_SSE2
    template<int Width, int Step>
    static char *nvarray_gather_mask_bits(
        const char *source, const uint16_t *packed, char *target,
        Py_ssize_t size, Py_ssize_t runtime_step) noexcept {
        const Py_ssize_t step = Step ? Step : runtime_step;
        const Py_ssize_t groups = size / 16 + (size % 16 != 0);
        for (Py_ssize_t group = 0; group < groups; ++group) {
            const Py_ssize_t first = group * 16;
            unsigned bits = packed[group];
            while (bits) {
    #if defined(_MSC_VER)
                unsigned long lane;
                _BitScanForward(&lane, bits);
    #else
                const unsigned lane = __builtin_ctz(bits);
    #endif
                memcpy(target, source + (first + lane) * step * Width, Width);
                target += Width;
                bits &= bits - 1;
            }
        }
        return target;
    }

    template<int Width>
    static void nvarray_gather_strided_mask_bits(
        const char *source, const uint16_t *packed, char *target,
        Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step) noexcept {
        const Py_ssize_t groups = columns / 16 + (columns % 16 != 0);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            target = nvarray_gather_mask_bits<Width, 0>(
                source + row * row_step * Width, packed + row * groups, target, columns, column_step);
        }
    }
    #endif

    static void nvarray_gather_flat_bool_mask_x64(
        const char *source, const uint16_t *packed, char *target,
        Py_ssize_t size, Py_ssize_t width, int step) noexcept {
    #if NVARRAY_X64_SSE2
        if (width == 1) {
            if (step == 1) nvarray_gather_mask_bits<1, 1>(source, packed, target, size, 1);
            else nvarray_gather_mask_bits<1, -1>(source, packed, target, size, -1);
        } else {
            if (step == 1) nvarray_gather_mask_bits<8, 1>(source, packed, target, size, 1);
            else nvarray_gather_mask_bits<8, -1>(source, packed, target, size, -1);
        }
    #endif
    }

    static void nvarray_gather_strided_bool_mask_x64(
        const char *source, const uint16_t *packed, char *target, Py_ssize_t rows,
        Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step, Py_ssize_t width) noexcept {
    #if NVARRAY_X64_SSE2
        if (width == 1)
            nvarray_gather_strided_mask_bits<1>(source, packed, target, rows, columns, row_step, column_step);
        else
            nvarray_gather_strided_mask_bits<8>(source, packed, target, rows, columns, row_step, column_step);
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Width, int Step>
    static void nvarray_scatter_mask_neon(const uint64_t *packed, const char *values,
                                          char *target, Py_ssize_t groups) {
        for (Py_ssize_t group = 0; group < groups; ++group) {
            uint64_t selected = packed[group];
            while (selected) {
            #if NVARRAY_MSVC_ARM64
                unsigned long bit;
                _BitScanForward64(&bit, selected);
            #else
                const unsigned bit = __builtin_ctzll(selected);
            #endif
                const Py_ssize_t index = 8 * group + (bit >> 3);
                memcpy(target + index * (Step * Width), values, Width);
                values += Width;
                selected &= selected - 1;
            }
        }
    }
    template <int width>
    static void nvarray_gather_mask_rows(const char *source, const unsigned char *mask,
                                         char *target, Py_ssize_t rows, Py_ssize_t columns,
                                         Py_ssize_t row_step, Py_ssize_t column_step) {
        const uint8x8_t zero = vdup_n_u8(0);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const char *values = source + row * row_step * width;
            const unsigned char *selected = mask + row * columns;
            Py_ssize_t column = 0;
            for (; column <= columns - 8; column += 8) {
                const uint8x8_t truth = vcgt_u8(vld1_u8(selected + column), zero);
                uint64_t bits = vget_lane_u64(vreinterpret_u64_u8(truth), 0) &
                    UINT64_C(0x0101010101010101);
                while (bits) {
    #if NVARRAY_MSVC_ARM64
                    unsigned long bit;
                    _BitScanForward64(&bit, bits);
    #else
                    const unsigned bit = __builtin_ctzll(bits);
    #endif
                    memcpy(target, values + (column + (bit >> 3)) * column_step * width, width);
                    target += width;
                    bits &= bits - 1;
                }
            }
            for (; column < columns; ++column) {
                if (selected[column]) {
                    memcpy(target, values + column * column_step * width, width);
                    target += width;
                }
            }
        }
    }

    static void nvarray_gather_bool_mask(const void *source, const unsigned char *mask,
                                         void *target, Py_ssize_t rows, Py_ssize_t columns,
                                         Py_ssize_t row_step, Py_ssize_t column_step, int is_bool) {
        const char *values = static_cast<const char *>(source);
        char *out = static_cast<char *>(target);
        if (is_bool) nvarray_gather_mask_rows<1>(values, mask, out, rows, columns, row_step, column_step);
        else nvarray_gather_mask_rows<8>(values, mask, out, rows, columns, row_step, column_step);
    }
    #else
    static void nvarray_gather_bool_mask(const void *, const unsigned char *, void *,
                                         Py_ssize_t, Py_ssize_t, Py_ssize_t, Py_ssize_t, int) {}
    #endif

    static inline Py_ssize_t nvarray_pack_short_bool_mask_neon(
        const unsigned char *mask, Py_ssize_t size, uint64_t *packed,
        bool require_little_endian) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    #if !NVARRAY_MSVC_ARM64 && (!defined(__BYTE_ORDER__) || \
                               __BYTE_ORDER__ != __ORDER_LITTLE_ENDIAN__)
        if (require_little_endian) return -1;
    #endif
        const uint8x16_t one = vdupq_n_u8(1);
        uint8x16_t counts = vdupq_n_u8(0);
        for (Py_ssize_t i = 0; i < size; i += 16) {
            const auto selected = vandq_u8(vcgtq_u8(vld1q_u8(mask + i), vdupq_n_u8(0)), one);
            counts = vaddq_u8(counts, selected);
            vst1q_u64(packed + i / 8, vreinterpretq_u64_u8(selected));
        }
        return vaddvq_u8(counts);
    #else
        return -1;
    #endif
    }

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Width>
    static void nvarray_gather_reversed_mask_neon(const uint64_t *packed, const char *source,
                                         char *target, Py_ssize_t groups) {
        for (Py_ssize_t group = 0; group < groups; ++group) {
            uint64_t selected = packed[group];
            while (selected) {
    #if NVARRAY_MSVC_ARM64
                unsigned long bit;
                _BitScanForward64(&bit, selected);
    #else
                const unsigned bit = __builtin_ctzll(selected);
    #endif
                const Py_ssize_t index = 8 * group + (bit >> 3);
                memcpy(target, source - index * Width, Width);
                target += Width;
                selected &= selected - 1;
            }
        }
    }
    #endif

    static void nvarray_gather_short_reversed_mask_neon(
        const uint64_t *packed, const char *source, char *target,
        Py_ssize_t groups, Py_ssize_t width) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (width == 1) nvarray_gather_reversed_mask_neon<1>(packed, source, target, groups);
        else nvarray_gather_reversed_mask_neon<8>(packed, source, target, groups);
    #endif
    }

    static bool nvarray_scatter_mask_short_native(
        const unsigned char *mask, Py_ssize_t size, const char *values,
        Py_ssize_t count, char *target, Py_ssize_t width, Py_ssize_t step) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        uint64_t packed[16];
        if (nvarray_pack_short_bool_mask_neon(mask, size, packed, false) != count) return false;
        if (width == 1) {
            if (step == 1) nvarray_scatter_mask_neon<1, 1>(packed, values, target, size / 8);
            else nvarray_scatter_mask_neon<1, -1>(packed, values, target, size / 8);
        } else {
            if (step == 1) nvarray_scatter_mask_neon<8, 1>(packed, values, target, size / 8);
            else nvarray_scatter_mask_neon<8, -1>(packed, values, target, size / 8);
        }
        return true;
    #else
        return false;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT && !defined(_MSC_VER)
    __attribute__((target("avx2")))
    static Py_ssize_t nvarray_count_nonzero_float_avx2(const double *data, Py_ssize_t size) {
        const auto zero = _mm256_setzero_pd();
        __m256i counts[4] = {_mm256_setzero_si256(), _mm256_setzero_si256(),
                             _mm256_setzero_si256(), _mm256_setzero_si256()};
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            for (int lane = 0; lane < 4; ++lane) {
                const auto values = _mm256_loadu_pd(data + i + 4*lane);
                const auto equal = _mm256_cmp_pd(values, zero, _CMP_EQ_OQ);
                counts[lane] = _mm256_sub_epi64(counts[lane], _mm256_castpd_si256(equal));
            }
        }
        const auto totals = _mm256_add_epi64(_mm256_add_epi64(counts[0], counts[1]),
                                             _mm256_add_epi64(counts[2], counts[3]));
        const auto halves = _mm_add_epi64(_mm256_castsi256_si128(totals),
                                           _mm256_extracti128_si256(totals, 1));
        const auto zeros = _mm_add_epi64(halves, _mm_srli_si128(halves, 8));
        Py_ssize_t count = i - _mm_cvtsi128_si64(zeros);
        for (; i < size; ++i) count += data[i] != 0.0;
        return count;
    }
    #endif

    static Py_ssize_t nvarray_count_nonzero_float(const double *data, Py_ssize_t size) {
    #if NVARRAY_X64_VARIABLE_SHIFT && !defined(_MSC_VER)
        if (size >= 64 && nvarray_avx2_supported())
            return nvarray_count_nonzero_float_avx2(data, size);
    #endif
    #if NVARRAY_ARM64_KERNELS
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return -1;
    #else
        if (!nvarray_arm64_libm::default_mode()) return -1;
    #endif
        const float64x2_t zero = vdupq_n_f64(0.0);
        uint64x2_t counts[4] = {vdupq_n_u64(0), vdupq_n_u64(0),
                                vdupq_n_u64(0), vdupq_n_u64(0)};
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 4; ++j)
                counts[j] = vsubq_u64(counts[j], vceqq_f64(vld1q_f64(data + i + 2*j), zero));
        }
        const uint64x2_t sums = vaddq_u64(vaddq_u64(counts[0], counts[1]),
                                         vaddq_u64(counts[2], counts[3]));
        Py_ssize_t count = i - static_cast<Py_ssize_t>(vgetq_lane_u64(sums, 0) + vgetq_lane_u64(sums, 1));
        for (; i < size; ++i) count += data[i] != 0.0;
        return count;
    #else
        Py_ssize_t count = 0;
        for (Py_ssize_t i = 0; i < size; ++i)
            count += data[i] != 0.0;
        return count;
    #endif
    }

    static Py_ssize_t nvarray_where_strided_64(const void *left, const void *right,
                                               const unsigned char *condition, void *out,
                                               Py_ssize_t size, Py_ssize_t left_step,
                                               Py_ssize_t right_step, Py_ssize_t condition_step) {
    #if NVARRAY_ARM_NEON
    #if defined(__clang__) && defined(__APPLE__)
        if (condition_step == 1 && left_step == right_step && size >= 8) {
            if (left_step == 1)
                return nvarray_where_adjacent_64<1, 1>(left, right, condition, out, size);
            if (left_step == -1)
                return nvarray_where_adjacent_64<-1, -1>(left, right, condition, out, size);
        }
    #endif
    #if defined(__clang__) && (defined(__linux__) || defined(__APPLE__))
        // Adjacent values in either direction are faster in Clang's typed loop
        // than in the generic gather.
        if (condition_step == 1 && left_step == right_step &&
            (left_step == 1 || left_step == -1)) return 0;
    #endif
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        unsigned char *dst = (unsigned char *)out;
    #if defined(__clang__) && defined(__APPLE__)
        if (left_step == right_step && condition_step == 1) {
            // Select the source before loading one element at the shared stride.
            for (Py_ssize_t i = 0; i < size; ++i) {
                const unsigned char *source = condition[i] ? a : b;
                memcpy(dst + i * 8, source + i * left_step * 8, 8);
            }
            return size;
        }
    #endif
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1;
            memcpy(&a0, a + i * left_step * 8, 8);
            memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            memcpy(&b0, b + i * right_step * 8, 8);
            memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            uint64x2_t mask = vdupq_n_u64((uint64_t)-(condition[i * condition_step] != 0));
            mask = vsetq_lane_u64((uint64_t)-(condition[(i + 1) * condition_step] != 0), mask, 1);
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(mask, av, bv)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_mixed_64(const void *left, const void *right,
                                             const void *condition, void *out,
                                             Py_ssize_t size, Py_ssize_t left_step,
                                             Py_ssize_t right_step, Py_ssize_t condition_step,
                                             int left_bool, int right_bool, int float_output,
                                             int left_float, int bool_condition, int float_condition) {
    #if NVARRAY_ARM_NEON
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        const unsigned char *c = (const unsigned char *)condition;
        unsigned char *dst = (unsigned char *)out;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1, c0, c1;
            if (left_bool) {
                a0 = a[i * left_step] != 0;
                a1 = a[(i + 1) * left_step] != 0;
            } else {
                memcpy(&a0, a + i * left_step * 8, 8);
                memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            }
            if (right_bool) {
                b0 = b[i * right_step] != 0;
                b1 = b[(i + 1) * right_step] != 0;
            } else {
                memcpy(&b0, b + i * right_step * 8, 8);
                memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            }
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            uint64x2_t mask;
            if (bool_condition) {
                mask = vdupq_n_u64((uint64_t)-(c[i * condition_step] != 0));
                mask = vsetq_lane_u64((uint64_t)-(c[(i + 1) * condition_step] != 0), mask, 1);
            } else {
                memcpy(&c0, c + i * condition_step * 8, 8);
                memcpy(&c1, c + (i + 1) * condition_step * 8, 8);
                uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
                float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                                                       : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
                uint64x2_t zero = vceqq_f64(compared, vdupq_n_f64(0));
                mask = veorq_u64(zero, vdupq_n_u64(UINT64_MAX));
            }
            if (float_output) {
                if (left_float)
                    bv = vreinterpretq_u64_f64(vcvtq_f64_s64(
                        vreinterpretq_s64_u64(vbicq_u64(bv, mask))));
                else
                    av = vreinterpretq_u64_f64(vcvtq_f64_s64(
                        vreinterpretq_s64_u64(vandq_u64(av, mask))));
            }
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(mask, av, bv)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_numeric_condition_64(const void *left, const void *right,
                                                          const void *condition, void *out,
                                                          Py_ssize_t size, Py_ssize_t left_step,
                                                          Py_ssize_t right_step, Py_ssize_t condition_step,
                                                          int float_condition) {
    #if NVARRAY_ARM_NEON
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        const unsigned char *c = (const unsigned char *)condition;
        unsigned char *dst = (unsigned char *)out;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1, c0, c1;
            memcpy(&a0, a + i * left_step * 8, 8);
            memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            memcpy(&b0, b + i * right_step * 8, 8);
            memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            memcpy(&c0, c + i * condition_step * 8, 8);
            memcpy(&c1, c + (i + 1) * condition_step * 8, 8);
            uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
            float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                                                   : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
            uint64x2_t zero = vceqq_f64(compared, vdupq_n_f64(0));
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(zero, bv, av)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static void nvarray_where_numeric_condition_bool(
            const unsigned char *left, const unsigned char *right, const void *condition,
            unsigned char *out, Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step,
            Py_ssize_t condition_step, int float_condition) {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON
        const unsigned char *c = (const unsigned char *)condition;
        for (; i <= size - 8; i += 8) {
            uint32x2_t pairs[4];
            for (int j = 0; j < 4; j++) {
                uint64_t c0, c1;
                memcpy(&c0, c + (i + 2*j) * condition_step * 8, 8);
                memcpy(&c1, c + (i + 2*j + 1) * condition_step * 8, 8);
                uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
                float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                    : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
                pairs[j] = vmovn_u64(vceqq_f64(compared, vdupq_n_f64(0)));
            }
            uint16x8_t halves = vcombine_u16(
                vmovn_u32(vcombine_u32(pairs[0], pairs[1])),
                vmovn_u32(vcombine_u32(pairs[2], pairs[3])));
            uint8x8_t zero = vmovn_u16(halves);
            unsigned char a[8], b[8];
            for (int j = 0; j < 8; j++) {
                a[j] = left[(i + j) * left_step];
                b[j] = right[(i + j) * right_step];
            }
            uint8x8_t selected = vbsl_u8(zero, vld1_u8(b), vld1_u8(a));
            vst1_u8(out + i, vand_u8(vcgt_u8(selected, vdup_n_u8(0)), vdup_n_u8(1)));
        }
    #endif
        if (float_condition) {
            const double *c = (const double *)condition;
            for (; i < size; i++) {
                volatile double value = c[i * condition_step];
                out[i] = (value != 0 ? left[i * left_step] : right[i * right_step]) != 0;
            }
        } else {
            const int64_t *c = (const int64_t *)condition;
            for (; i < size; i++) {
                volatile double value = (double)c[i * condition_step];
                out[i] = (value != 0 ? left[i * left_step] : right[i * right_step]) != 0;
            }
        }
    }

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template <int op>
    static inline uint64x2_t nvarray_extreme_vector_bits(uint64x2_t a, uint64x2_t b,
                                                        double *out) {
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        const uint64x2_t nan_a = vcgtq_u64(vandq_u64(a, magnitude), infinity);
        const uint64x2_t nan_b = vcgtq_u64(vandq_u64(b, magnitude), infinity);
        const uint64x2_t unordered = vorrq_u64(nan_a, nan_b);
        // Only examine the right operand's signaling bit if the left is ordered.
        const uint64x2_t signals = vorrq_u64(
            vandq_u64(nan_a, vceqq_u64(vandq_u64(a, quiet), zero)),
            vandq_u64(vbicq_u64(nan_b, nan_a), vceqq_u64(vandq_u64(b, quiet), zero)));
        float64x2_t x = vreinterpretq_f64_u64(vbicq_u64(a, unordered));
        float64x2_t y = vreinterpretq_f64_u64(vbicq_u64(b, unordered));
        uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
        vst1q_f64(out, vreinterpretq_f64_u64(vbslq_u64(vorrq_u64(nan_a, select), a, b)));
        return signals;
    }

    template <int op>
    static inline uint64x2_t nvarray_pair_extreme_vector(const double *left, const double *right,
                                                        double *out) {
        return nvarray_extreme_vector_bits<op>(
            vreinterpretq_u64_f64(vld1q_f64(left)),
            vreinterpretq_u64_f64(vld1q_f64(right)), out);
    }

    #if NVARRAY_MSVC_ARM64
    template <int op>
    static inline void nvarray_extreme_ordered_left(float64x2_t a, float64x2_t b,
                                                    double *out) {
        const uint64x2_t select = op == 0 ? vcgtq_f64(a, b) : vcltq_f64(a, b);
        vst1q_f64(out, vbslq_f64(select, a, b));
    }

    template <int op>
    static inline void nvarray_extreme_quiet(float64x2_t a, float64x2_t b, double *out) {
        // Self-equality recognizes NaNs and raises invalid for signaling NaNs.
        const uint64x2_t ordered = vceqq_f64(a, a);
        const float64x2_t x = vreinterpretq_f64_u64(vandq_u64(vreinterpretq_u64_f64(a), ordered));
        const float64x2_t y = vreinterpretq_f64_u64(vandq_u64(vreinterpretq_u64_f64(b), ordered));
        const uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
        vst1q_f64(out, vbslq_f64(vornq_u64(select, ordered), a, b));
    }

    #endif

    #if NVARRAY_MSVC_ARM64 || NVARRAY_AARCH64_GLIBC_239
    static inline uint64_t nvarray_extreme_read_status() {
    #if NVARRAY_MSVC_ARM64
        return static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        uint64_t status;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(status) :: "memory");
        return status;
    #endif
    }

    static inline void nvarray_extreme_restore_status(uint64_t status) {
    #if NVARRAY_MSVC_ARM64
        _WriteStatusReg(ARM64_FPSR, status);
    #else
        __asm__ volatile ("msr fpsr, %0" :: "r"(status) : "memory");
    #endif
    }

    template <int op>
    static inline uint64x2_t nvarray_extreme_value_bits(
            const double *left, const double *right, double *out) {
        const auto a = vld1q_f64(left);
        const auto b = vld1q_f64(right);
        const auto value = op == 0 ? vmaxq_f64(a, b) : vminq_f64(a, b);
        vst1q_f64(out, value);
        return vreinterpretq_u64_f64(value);
    }

    template <int op>
    static Py_ssize_t nvarray_extreme_value_prefix(
            const double *left, const double *right, double *out, Py_ssize_t size) {
        const auto output = reinterpret_cast<uintptr_t>(out);
        const auto bytes = size * sizeof(double);
        const auto disjoint = [=](const double *source) {
            const auto input = reinterpret_cast<uintptr_t>(source);
            return (input < output ? output - input : input - output) >= bytes;
        };
        if (!disjoint(left) || !disjoint(right)) return 0;

        constexpr uint64_t magnitude = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t low = UINT64_C(0x3fa0000000000000);
        constexpr uint64_t high = UINT64_C(0x4020000000000000);
        uint64_t first, second;
        memcpy(&first, left, sizeof(first));
        memcpy(&second, right, sizeof(second));
        if ((first & magnitude) - low > high - low ||
            (second & magnitude) - low > high - low) return 0;

        constexpr uint64_t invalid = 1;
        uint64_t previous = nvarray_extreme_read_status();
        if (previous & invalid) return 0;
        const auto all = vdupq_n_u64(UINT64_MAX);
        const auto mask = vdupq_n_u64(magnitude);
        const Py_ssize_t end = size - size % 8;
        Py_ssize_t start = 0;
        const Py_ssize_t block = NVARRAY_AARCH64_GLIBC_239 && size >= 1024 ? 512
            : NVARRAY_AARCH64_GLIBC_239 ? 256 : 128;
        for (; start < end;) {
            const Py_ssize_t stop = std::min(start + block, end);
            auto a = all, b = all, c = all, d = all;
            for (Py_ssize_t i = start; i < stop; i += 8) {
                a = vandq_u64(a, nvarray_extreme_value_bits<op>(left + i, right + i, out + i));
                b = vandq_u64(b, nvarray_extreme_value_bits<op>(left + i + 2, right + i + 2, out + i + 2));
                c = vandq_u64(c, nvarray_extreme_value_bits<op>(left + i + 4, right + i + 4, out + i + 4));
                d = vandq_u64(d, nvarray_extreme_value_bits<op>(left + i + 6, right + i + 6, out + i + 6));
            }
            const auto bits = vandq_u64(vandq_u64(vandq_u64(a, b), vandq_u64(c, d)), mask);
            const uint64_t status = nvarray_extreme_read_status();
            // Replay blocks whose zeros or signaling NaNs may need different bits.
            if ((status & invalid) || !vgetq_lane_u64(bits, 0) || !vgetq_lane_u64(bits, 1)) {
                nvarray_extreme_restore_status(previous);
                break;
            }
            start = stop;
            previous = status;
        }
        return start;
    }
    #endif

    template <int op>
    static Py_ssize_t nvarray_scalar_extreme_loop(const double *left, const double *right,
                                                  double *out, Py_ssize_t size,
                                                  Py_ssize_t left_step, Py_ssize_t right_step,
                                                  int *signaling) {
        uint64x2_t signals = vdupq_n_u64(0);
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        if (left_step == 0) {
            uint64_t bits;
            memcpy(&bits, left, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) {
                uint64x2_t value = vdupq_n_u64(bits);
                for (; i <= size - 8; i += 8) {
                    vst1q_f64(out + i, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 2, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 4, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 6, vreinterpretq_f64_u64(value));
                }
                *signaling = (bits & UINT64_C(0x0008000000000000)) == 0;
                return i;
            }
        }
        for (; i <= size - 8; i += 8) {
            uint64x2_t a[4], b[4], nan = vdupq_n_u64(0);
            for (int j = 0; j < 4; j++) {
                a[j] = vreinterpretq_u64_f64(
                    nvarray_load_strided_pair(left + (i + 2*j) * left_step, left_step));
                b[j] = vreinterpretq_u64_f64(
                    nvarray_load_strided_pair(right + (i + 2*j) * right_step, right_step));
                if (left_step != 0)
                    nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(a[j], magnitude), infinity));
            }
            if (!(vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1))) {
                for (int j = 0; j < 4; j++) {
                    float64x2_t x = vreinterpretq_f64_u64(a[j]), y = vreinterpretq_f64_u64(b[j]);
                    uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
                    vst1q_f64(out + i + 2*j, vreinterpretq_f64_u64(vbslq_u64(select, a[j], b[j])));
                }
            } else {
                for (int j = 0; j < 4; j++)
                    signals = vorrq_u64(signals,
                        nvarray_extreme_vector_bits<op>(a[j], b[j], out + i + 2*j));
            }
        }
        *signaling = (vgetq_lane_u64(signals, 0) | vgetq_lane_u64(signals, 1)) != 0;
        return i;
    }

    template <int op>
    static Py_ssize_t nvarray_pair_extreme_loop(const double *left, const double *right,
                                               double *out, Py_ssize_t size, int *signaling) {
        uint64x2_t signals = vdupq_n_u64(0);
        Py_ssize_t i = 0;
    #if NVARRAY_MSVC_ARM64
        if (size >= 16 && nvarray_arm64_extreme_fpcr_supported()) {
            if (512 <= size && size <= 2048)
                i = nvarray_extreme_value_prefix<op>(left, right, out, size);
            if (size >= 128) {
                // Ordered left operands can use the strict comparison directly.
                const auto magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
                const auto infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
                for (; i <= size - 8; i += 8) {
                    const auto a0 = vld1q_f64(left + i);
                    const auto a1 = vld1q_f64(left + i + 2);
                    const auto a2 = vld1q_f64(left + i + 4);
                    const auto a3 = vld1q_f64(left + i + 6);
                    const auto first = vorrq_u64(
                        vreinterpretq_u64_f64(a0), vreinterpretq_u64_f64(a1));
                    const auto second = vorrq_u64(
                        vreinterpretq_u64_f64(a2), vreinterpretq_u64_f64(a3));
                    const auto bits = vandq_u64(vorrq_u64(first, second), magnitude);
                    if (nvarray_arm64_libm::any(vcgtq_u64(bits, infinity))) break;
                    nvarray_extreme_ordered_left<op>(a0, vld1q_f64(right + i), out + i);
                    nvarray_extreme_ordered_left<op>(a1, vld1q_f64(right + i + 2), out + i + 2);
                    nvarray_extreme_ordered_left<op>(a2, vld1q_f64(right + i + 4), out + i + 4);
                    nvarray_extreme_ordered_left<op>(a3, vld1q_f64(right + i + 6), out + i + 6);
                }
            }
            for (; i <= size - 8; i += 8) {
                nvarray_extreme_quiet<op>(vld1q_f64(left + i), vld1q_f64(right + i), out + i);
                nvarray_extreme_quiet<op>(vld1q_f64(left + i + 2), vld1q_f64(right + i + 2), out + i + 2);
                nvarray_extreme_quiet<op>(vld1q_f64(left + i + 4), vld1q_f64(right + i + 4), out + i + 4);
                nvarray_extreme_quiet<op>(vld1q_f64(left + i + 6), vld1q_f64(right + i + 6), out + i + 6);
            }
        }
        uint64x2_t signals1 = signals, signals2 = signals, signals3 = signals;
        for (; i <= size - 8; i += 8) {
            signals = vorrq_u64(signals,
                nvarray_pair_extreme_vector<op>(left + i, right + i, out + i));
            signals1 = vorrq_u64(signals1,
                nvarray_pair_extreme_vector<op>(left + i + 2, right + i + 2, out + i + 2));
            signals2 = vorrq_u64(signals2,
                nvarray_pair_extreme_vector<op>(left + i + 4, right + i + 4, out + i + 4));
            signals3 = vorrq_u64(signals3,
                nvarray_pair_extreme_vector<op>(left + i + 6, right + i + 6, out + i + 6));
        }
        signals = vorrq_u64(vorrq_u64(signals, signals1), vorrq_u64(signals2, signals3));
    #else
    #if NVARRAY_AARCH64_GLIBC_239
        if (512 <= size && size <= 2048 && nvarray_arm64_libm::default_mode())
            i = nvarray_extreme_value_prefix<op>(left, right, out, size);
    #endif
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        for (; i <= size - 8; i += 8) {
            uint64x2_t a[4], b[4];
            uint64x2_t combined = vdupq_n_u64(0);
            for (int j = 0; j < 4; ++j) {
                a[j] = vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j));
                b[j] = vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j));
                combined = vorrq_u64(combined, vorrq_u64(a[j], b[j]));
            }
            uint64x2_t nan = vcgtq_u64(vandq_u64(combined, magnitude), infinity);
            if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) {
                nan = vdupq_n_u64(0);
                for (int j = 0; j < 4; ++j) {
                    nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(a[j], magnitude), infinity));
                    nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(b[j], magnitude), infinity));
                }
            }
            if (!(vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1))) {
                for (int j = 0; j < 4; ++j) {
                    float64x2_t x = vreinterpretq_f64_u64(a[j]), y = vreinterpretq_f64_u64(b[j]);
                    uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
                    vst1q_f64(out + i + 2*j, vreinterpretq_f64_u64(vbslq_u64(select, a[j], b[j])));
                }
            } else {
                for (int j = 0; j < 4; ++j)
                    signals = vorrq_u64(signals, nvarray_extreme_vector_bits<op>(
                        a[j], b[j], out + i + 2*j));
            }
        }
    #endif
        for (; i <= size - 2; i += 2) {
            signals = vorrq_u64(signals, nvarray_pair_extreme_vector<op>(left + i, right + i, out + i));
        }
        *signaling = (vgetq_lane_u64(signals, 0) | vgetq_lane_u64(signals, 1)) != 0;
        return i;
    }
    #endif

    #if NVARRAY_X64_SSE2
    /* Mirrors nvarray_extreme_vector_bits: left NaN wins with its payload,
       otherwise a right NaN propagates through the ordered compare. */
    template <int op>
    static inline __m128d nvarray_extreme_select_sse2(__m128d a, __m128d b,
                                                      __m128i *signals) {
        __m128d nan = _mm_cmpunord_pd(a, a);
        __m128i quiet = _mm_and_si128(_mm_castpd_si128(a),
                                      _mm_set1_epi64x(INT64_C(0x0008000000000000)));
        __m128i quiet_zero = _mm_cmpeq_epi32(quiet, _mm_setzero_si128());
        quiet_zero = _mm_shuffle_epi32(quiet_zero, _MM_SHUFFLE(3, 3, 1, 1));
        *signals = _mm_or_si128(*signals,
                                _mm_and_si128(_mm_castpd_si128(nan), quiet_zero));
        __m128d x = _mm_andnot_pd(nan, a);
        __m128d y = _mm_andnot_pd(nan, b);
        __m128d select = op == 0 ? _mm_cmpgt_pd(x, y) : _mm_cmplt_pd(x, y);
        select = _mm_or_pd(select, nan);
        return _mm_or_pd(_mm_and_pd(select, a), _mm_andnot_pd(select, b));
    }

    template <int op>
    static Py_ssize_t nvarray_pair_extreme_loop_sse2(const double *left, const double *right,
                                                     double *out, Py_ssize_t size,
                                                     int *signaling) {
        __m128i signals = _mm_setzero_si128();
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128d a[4], b[4];
            __m128d nan = _mm_setzero_pd();
            for (int j = 0; j < 4; ++j) {
                a[j] = _mm_loadu_pd(left + i + 2*j);
                b[j] = _mm_loadu_pd(right + i + 2*j);
                nan = _mm_or_pd(nan, _mm_cmpunord_pd(a[j], a[j]));
            }
            if (!_mm_movemask_pd(nan)) {
                for (int j = 0; j < 4; ++j) {
                    __m128d select = op == 0 ? _mm_cmpgt_pd(a[j], b[j])
                                             : _mm_cmplt_pd(a[j], b[j]);
                    _mm_storeu_pd(out + i + 2*j, _mm_or_pd(
                        _mm_and_pd(select, a[j]), _mm_andnot_pd(select, b[j])));
                }
            } else {
                for (int j = 0; j < 4; ++j)
                    _mm_storeu_pd(out + i + 2*j,
                                  nvarray_extreme_select_sse2<op>(a[j], b[j], &signals));
            }
        }
        for (; i <= size - 2; i += 2)
            _mm_storeu_pd(out + i, nvarray_extreme_select_sse2<op>(
                _mm_loadu_pd(left + i), _mm_loadu_pd(right + i), &signals));
        *signaling = _mm_movemask_epi8(signals) != 0;
        return i;
    }

    template <bool find_max, bool prefer_bound>
    static Py_ssize_t nvarray_special_scalar_sse2(const double *source, double scalar,
                                                 double *target, Py_ssize_t count) noexcept;

    template <int op>
    static Py_ssize_t nvarray_scalar_extreme_loop_sse2(const double *left, const double *right,
                                                       double *out, Py_ssize_t size,
                                                       Py_ssize_t left_step, Py_ssize_t right_step,
                                                       int *signaling) {
        __m128i signals = _mm_setzero_si128();
        Py_ssize_t i = 0;
        if (left_step == 0) {
            uint64_t bits;
            memcpy(&bits, left, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) {
                __m128d value = _mm_set1_pd(*left);
                for (; i <= size - 8; i += 8)
                    for (int j = 0; j < 4; ++j)
                        _mm_storeu_pd(out + i + 2*j, value);
                *signaling = (bits & UINT64_C(0x0008000000000000)) == 0;
                return i;
            }
        }
        const bool linear_scalar = (left_step == 0 && right_step == 1) ||
                                   (left_step == 1 && right_step == 0);
        const uint32_t mxcsr_mask = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
        if (linear_scalar && (_mm_getcsr() & mxcsr_mask) == _MM_MASK_MASK) {
            const double *bound = left_step == 0 ? left : right;
            uint64_t bits;
            memcpy(&bits, bound, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) <= UINT64_C(0x7ff0000000000000)) {
                // The second operand wins ties, including signed zeros.
                i = left_step == 0
                    ? nvarray_special_scalar_sse2<op == 0, false>(right, *bound, out, size)
                    : nvarray_special_scalar_sse2<op == 0, true>(left, *bound, out, size);
            }
        }
        for (; i <= size - 8; i += 8) {
            __m128d a[4], b[4];
            __m128d nan = _mm_setzero_pd();
            for (int j = 0; j < 4; ++j) {
                a[j] = nvarray_load_pair_sse2(left + (i + 2*j) * left_step, left_step);
                b[j] = nvarray_load_pair_sse2(right + (i + 2*j) * right_step, right_step);
                if (left_step != 0)
                    nan = _mm_or_pd(nan, _mm_cmpunord_pd(a[j], a[j]));
            }
            if (!_mm_movemask_pd(nan)) {
                for (int j = 0; j < 4; ++j) {
                    __m128d select = op == 0 ? _mm_cmpgt_pd(a[j], b[j])
                                             : _mm_cmplt_pd(a[j], b[j]);
                    _mm_storeu_pd(out + i + 2*j, _mm_or_pd(
                        _mm_and_pd(select, a[j]), _mm_andnot_pd(select, b[j])));
                }
            } else {
                for (int j = 0; j < 4; ++j)
                    _mm_storeu_pd(out + i + 2*j,
                                  nvarray_extreme_select_sse2<op>(a[j], b[j], &signals));
            }
        }
        *signaling = _mm_movemask_epi8(signals) != 0;
        return i;
    }

    /* Mirrors _binary_special_float for fmax/fmin: NaNs lose to the other
       operand without raising, and both-zero lanes resolve by sign. All
       compares run on NaN-cleared lanes, so no exception is raised. */
    template <int op>
    static inline __m128d nvarray_fextreme_vector_sse2(__m128d a, __m128d b) {
        const __m128d zero = _mm_setzero_pd();
        __m128d nan_a = _mm_cmpunord_pd(a, a);
        __m128d nan_b = _mm_cmpunord_pd(b, b);
        __m128d nan = _mm_or_pd(nan_a, nan_b);
        __m128d x = _mm_andnot_pd(nan, a);
        __m128d y = _mm_andnot_pd(nan, b);
        __m128d select = op == 0 ? _mm_cmpgt_pd(x, y) : _mm_cmplt_pd(x, y);
        __m128d base = _mm_or_pd(_mm_and_pd(select, x), _mm_andnot_pd(select, y));
        __m128d zero_pair = _mm_and_pd(_mm_cmpeq_pd(x, zero), _mm_cmpeq_pd(y, zero));
        __m128d patched = op == 0 ? _mm_and_pd(x, y) : _mm_or_pd(x, y);
        base = _mm_or_pd(_mm_and_pd(zero_pair, patched),
                         _mm_andnot_pd(zero_pair, base));
        base = _mm_or_pd(_mm_and_pd(nan_b, a), _mm_andnot_pd(nan_b, base));
        return _mm_or_pd(_mm_and_pd(nan_a, b), _mm_andnot_pd(nan_a, base));
    }

    template <int op>
    static Py_ssize_t nvarray_fextreme_pair_sse2(const double *left, const double *right,
                                                 double *out, Py_ssize_t size) {
        const __m128d zero = _mm_setzero_pd();
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            __m128d a[4], b[4];
            __m128d bad = zero;
            for (int j = 0; j < 4; ++j) {
                a[j] = _mm_loadu_pd(left + i + 2*j);
                b[j] = _mm_loadu_pd(right + i + 2*j);
                /* NaN in either lane, or a both-zero lane needing sign logic. */
                bad = _mm_or_pd(bad, _mm_or_pd(
                    _mm_cmpunord_pd(a[j], b[j]),
                    _mm_cmpeq_pd(_mm_or_pd(a[j], b[j]), zero)));
            }
            if (!_mm_movemask_pd(bad)) {
                for (int j = 0; j < 4; ++j)
                    _mm_storeu_pd(out + i + 2*j,
                                  op == 0 ? _mm_max_pd(a[j], b[j])
                                          : _mm_min_pd(a[j], b[j]));
            } else {
                for (int j = 0; j < 4; ++j)
                    _mm_storeu_pd(out + i + 2*j,
                                  nvarray_fextreme_vector_sse2<op>(a[j], b[j]));
            }
        }
        for (; i <= size - 2; i += 2)
            _mm_storeu_pd(out + i, nvarray_fextreme_vector_sse2<op>(
                _mm_loadu_pd(left + i), _mm_loadu_pd(right + i)));
        return i;
    }
    #endif

    #if NVARRAY_MSVC_ARM64
    template <int left_step, int right_step>
    static Py_ssize_t nvarray_copysign_loop(const double *left, const double *right,
                                           double *out, Py_ssize_t size) {
        const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
        const float64x2_t left_scalar = left_step ? vdupq_n_f64(0) : vld1q_dup_f64(left);
        const float64x2_t right_scalar = right_step ? vdupq_n_f64(0) : vld1q_dup_f64(right);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const float64x2_t a = left_step ? vld1q_f64(left + i + j) : left_scalar;
                const float64x2_t b = right_step ? vld1q_f64(right + i + j) : right_scalar;
                vst1q_f64(out + i + j, vbslq_f64(sign, b, a));
            }
        }
        return i;
    }
    #elif NVARRAY_X64_SSE2 && NVARRAY_IEEE_BINARY64
    template <int left_step, int right_step>
    static Py_ssize_t nvarray_copysign_loop(const double *left, const double *right,
                                           double *out, Py_ssize_t size) noexcept {
        const __m128d sign = _mm_castsi128_pd(_mm_set1_epi64x(INT64_MIN));
        const __m128d left_scalar = left_step ? _mm_setzero_pd() : _mm_load1_pd(left);
        const __m128d right_scalar = right_step ? _mm_setzero_pd() : _mm_load1_pd(right);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const __m128d a = left_step ? _mm_loadu_pd(left + i + j) : left_scalar;
                const __m128d b = right_step ? _mm_loadu_pd(right + i + j) : right_scalar;
                _mm_storeu_pd(out + i + j, _mm_or_pd(_mm_andnot_pd(sign, a), _mm_and_pd(sign, b)));
            }
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_copysign_prefix(const double *left, const double *right,
                                           double *out, Py_ssize_t size,
                                           int left_step, int right_step) noexcept {
    #if NVARRAY_MSVC_ARM64 || (NVARRAY_X64_SSE2 && NVARRAY_IEEE_BINARY64)
        if (!left_step) return nvarray_copysign_loop<0, 1>(left, right, out, size);
        if (!right_step) return nvarray_copysign_loop<1, 0>(left, right, out, size);
        return nvarray_copysign_loop<1, 1>(left, right, out, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_IEEE_BINARY64 && !NVARRAY_ARM_NEON && !NVARRAY_X64_SSE2 && !defined(_MSC_VER)
    template <bool Maximum>
    static Py_ssize_t nvarray_fextreme_pair_common_loop(
            const double *left, const double *right, double *out, Py_ssize_t size) noexcept {
        constexpr Py_ssize_t block = 128;
        constexpr uint32_t exponent = 0x7ff00000;
        Py_ssize_t start = 0;
        bool previous_ambiguous = false;
        bool try_block_proof = size >= 32 * block;
        for (; size - start >= block; start += block) {
            bool ambiguous = true;
            if (try_block_proof) {
                uint32_t combined_or = 0, combined_and = UINT32_MAX;
                for (Py_ssize_t i = start; i < start + 2; ++i) {
                    uint64_t a, b;
                    memcpy(&a, left + i, sizeof(a));
                    memcpy(&b, right + i, sizeof(b));
                    const auto merged = static_cast<uint32_t>((a | b) >> 32);
                    combined_or |= merged;
                    combined_and &= merged;
                }
                // Skip the block proof if the first two pairs already make it
                // inconclusive.
                if ((combined_or & exponent) != exponent && (combined_and & exponent) != 0) {
                    for (Py_ssize_t i = start + 2; i < start + block; ++i) {
                        uint64_t a, b;
                        memcpy(&a, left + i, sizeof(a));
                        memcpy(&b, right + i, sizeof(b));
                        const auto merged = static_cast<uint32_t>((a | b) >> 32);
                        combined_or |= merged;
                        combined_and &= merged;
                    }
                    // An absent exponent bit excludes NaNs and infinities. A
                    // shared exponent bit excludes a zero-exponent tie in any pair.
                    ambiguous = (combined_or & exponent) == exponent ||
                                (combined_and & exponent) == 0;
                }
                if (ambiguous && previous_ambiguous) try_block_proof = false;
                previous_ambiguous = ambiguous;
            }
            if (ambiguous) {
                unsigned special = 0;
                for (Py_ssize_t i = start; i < start + block; ++i) {
                    uint64_t a, b;
                    memcpy(&a, left + i, sizeof(a));
                    memcpy(&b, right + i, sizeof(b));
                    const uint32_t ae = static_cast<uint32_t>(a >> 32) & exponent;
                    const uint32_t be = static_cast<uint32_t>(b >> 32) & exponent;
                    // When both exponents are zero, a sign-aware tie is possible.
                    special |= (ae == exponent) | (be == exponent) | ((ae | be) == 0);
                }
                if (special) break;
            }
            for (Py_ssize_t i = start; i < start + block; ++i) {
                const double a = left[i], b = right[i];
                out[i] = (Maximum ? a > b : a < b) ? a : b;
            }
        }
        return start;
    }
    #endif

    static Py_ssize_t nvarray_fextreme_pair_common_prefix(
            const double *left, const double *right, double *out,
            Py_ssize_t size, int op) noexcept {
    #if NVARRAY_IEEE_BINARY64 && !NVARRAY_ARM_NEON && !NVARRAY_X64_SSE2 && !defined(_MSC_VER)
        return op == 0 ? nvarray_fextreme_pair_common_loop<true>(left, right, out, size)
                       : nvarray_fextreme_pair_common_loop<false>(left, right, out, size);
    #else
        return 0;
    #endif
    }

    #if NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__aarch64__) && \
        defined(__GNUC__) && !defined(__clang__)
    template<bool maximum>
    static bool nvarray_common_fextreme_loop(
        const double *left, const double *right, double *__restrict out, Py_ssize_t size
    ) noexcept {
        unsigned unordered = 0;
        for (Py_ssize_t i = 0; i < size; ++i) {
            const double a = left[i], b = right[i];
            unordered |= std::isnan(a) | std::isnan(b);
            out[i] = maximum ? std::fmax(a, b) : std::fmin(a, b);
        }
        return unordered == 0;
    }
    #endif

    static Py_ssize_t nvarray_common_fextreme(
        const double *left, const double *right, double *out, Py_ssize_t size, bool maximum
    ) noexcept {
    #if NVARRAY_COMMON_KERNELS && NVARRAY_IEEE_BINARY64 && defined(__aarch64__) && \
        defined(__GNUC__) && !defined(__clang__)
        if (!nvarray_common_binary64_mode()) return 0;
        constexpr uint64_t invalid = 1;
        constexpr Py_ssize_t block = 128;
        uint64_t before;
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
        if (before & invalid) return 0;
        Py_ssize_t i = 0;
        while (i < size) {
            const Py_ssize_t width = std::min(block, size - i);
            const bool usable = maximum
                ? nvarray_common_fextreme_loop<true>(left + i, right + i, out + i, width)
                : nvarray_common_fextreme_loop<false>(left + i, right + i, out + i, width);
            if (!usable) {
                // Resume at the start of this block to retain NaN payloads and flags.
                __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
                break;
            }
            i += width;
        }
        return i;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
    template<int op>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_fextreme_pair_avx2(const double *left, const double *right,
                                                 double *out, Py_ssize_t size) noexcept {
        const auto zero = _mm256_setzero_pd();
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            __m256d a[4], b[4];
            auto bad = zero;
            for (int j = 0; j < 4; ++j) {
                a[j] = _mm256_loadu_pd(left + i + 4*j);
                b[j] = _mm256_loadu_pd(right + i + 4*j);
                const auto both_zero = _mm256_cmp_pd(_mm256_or_pd(a[j], b[j]), zero, _CMP_EQ_OQ);
                const auto nan = _mm256_cmp_pd(a[j], b[j], _CMP_UNORD_Q);
                bad = _mm256_or_pd(bad, _mm256_or_pd(both_zero, nan));
            }
            if (_mm256_movemask_pd(bad)) break;
            for (int j = 0; j < 4; ++j) {
                const auto selected = op == 0 ? _mm256_max_pd(a[j], b[j]) : _mm256_min_pd(a[j], b[j]);
                _mm256_storeu_pd(out + i + 4*j, selected);
            }
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_MSVC_ARM64 || \
        (NVARRAY_ARM_NEON && (defined(__GNUC__) || defined(__clang__))))
    template<bool Maximum>
    static Py_ssize_t nvarray_fextreme_numeric_prefix(
            const double *left, const double *right, double *out, Py_ssize_t size) noexcept {
        const auto magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const auto infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const auto select = [left, right](Py_ssize_t i) {
            const auto a = vld1q_f64(left + i);
            const auto b = vld1q_f64(right + i);
            return Maximum ? vmaxnmq_f64(a, b) : vminnmq_f64(a, b);
        };
        auto first = vdupq_n_f64(0), second = first, third = first, fourth = first;
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const auto a = select(i);
            const auto b = select(i + 2);
            const auto c = select(i + 4);
            const auto d = select(i + 6);
            first = vmaxq_f64(first, a);
            second = vmaxq_f64(second, b);
            third = vmaxq_f64(third, c);
            fourth = vmaxq_f64(fourth, d);
            vst1q_f64(out + i, a);
            vst1q_f64(out + i + 2, b);
            vst1q_f64(out + i + 4, c);
            vst1q_f64(out + i + 6, d);
        }
        const auto combined = vmaxq_f64(vmaxq_f64(first, second), vmaxq_f64(third, fourth));
        const auto bits = vandq_u64(vreinterpretq_u64_f64(combined), magnitude);
        const auto any_nan = vcgtq_u64(bits, infinity);
        return (vgetq_lane_u64(any_nan, 0) | vgetq_lane_u64(any_nan, 1)) ? 0 : i;
    }
    #endif

    static Py_ssize_t nvarray_fextreme_pair_neon(const double *left, const double *right,
                                                 double *out, Py_ssize_t size, int op,
                                                 bool can_replay) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_MSVC_ARM64 || \
        (NVARRAY_ARM_NEON && \
         (defined(__GNUC__) || defined(__clang__))))
        uint64_t fpcr;
    #if NVARRAY_MSVC_ARM64
        fpcr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPCR));
    #else
        __asm__ volatile ("mrs %0, fpcr" : "=r"(fpcr));
    #endif
        // Alternate handling and flush-to-zero can change subnormal or zero results.
        if (fpcr & (UINT64_C(1) << 24 | UINT64_C(3))) return -1;
        const uint64x2_t exponent = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        Py_ssize_t i = 0;
        if (can_replay && size >= 32 && !(fpcr & (UINT64_C(0x1f) << 8 | UINT64_C(1) << 15))) {
            uint64_t fpsr;
    #if NVARRAY_MSVC_ARM64
            fpsr = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
            __asm__ volatile ("mrs %0, fpsr" : "=r"(fpsr) :: "memory");
    #endif
            i = op == 0 ? nvarray_fextreme_numeric_prefix<true>(left, right, out, size)
                        : nvarray_fextreme_numeric_prefix<false>(left, right, out, size);
            if (i) return i;
            // Retry with existing NaN semantics and the original exception flags.
    #if NVARRAY_MSVC_ARM64
            _WriteStatusReg(ARM64_FPSR, fpsr);
    #else
            __asm__ volatile ("msr fpsr, %0" :: "r"(fpsr) : "memory");
    #endif
            i = 0;
        }
        for (; i <= size - 8; i += 8) {
            float64x2_t a[4], b[4];
            uint64x2_t special = vdupq_n_u64(0);
            for (int j = 0; j < 4; ++j) {
                a[j] = vld1q_f64(left + i + 2*j);
                b[j] = vld1q_f64(right + i + 2*j);
                uint64x2_t ae = vandq_u64(vreinterpretq_u64_f64(a[j]), exponent);
                uint64x2_t be = vandq_u64(vreinterpretq_u64_f64(b[j]), exponent);
                special = vorrq_u64(special, vorrq_u64(vceqq_u64(ae, exponent),
                                                        vceqq_u64(be, exponent)));
            }
            if (vgetq_lane_u64(special, 0) | vgetq_lane_u64(special, 1)) {
                uint64x2_t an[4], bn[4], signals = vdupq_n_u64(0);
                for (int j = 0; j < 4; ++j) {
                    uint64x2_t x = vreinterpretq_u64_f64(a[j]);
                    uint64x2_t y = vreinterpretq_u64_f64(b[j]);
                    an[j] = vcgtq_u64(vandq_u64(x, magnitude), exponent);
                    bn[j] = vcgtq_u64(vandq_u64(y, magnitude), exponent);
                    signals = vorrq_u64(signals, vorrq_u64(
                        vandq_u64(an[j], vceqq_u64(vandq_u64(x, quiet), vdupq_n_u64(0))),
                        vandq_u64(bn[j], vceqq_u64(vandq_u64(y, quiet), vdupq_n_u64(0)))));
                }
                if (vgetq_lane_u64(signals, 0) | vgetq_lane_u64(signals, 1)) break;
                for (int j = 0; j < 4; ++j) {
                    uint64x2_t x = vreinterpretq_u64_f64(a[j]);
                    uint64x2_t y = vreinterpretq_u64_f64(b[j]);
                    uint64x2_t nan = vorrq_u64(an[j], bn[j]);
                    float64x2_t ax = vreinterpretq_f64_u64(vbicq_u64(x, nan));
                    float64x2_t by = vreinterpretq_f64_u64(vbicq_u64(y, nan));
                    float64x2_t extreme = op == 0 ? vmaxq_f64(ax, by) : vminq_f64(ax, by);
                    uint64x2_t value = vbslq_u64(
                        an[j], y, vbslq_u64(bn[j], x, vreinterpretq_u64_f64(extreme)));
                    vst1q_f64(out + i + 2*j, vreinterpretq_f64_u64(value));
                }
            } else {
                for (int j = 0; j < 4; ++j)
                    vst1q_f64(out + i + 2*j,
                              op == 0 ? vmaxq_f64(a[j], b[j]) : vminq_f64(a[j], b[j]));
            }
        }
        return i;
    #elif NVARRAY_X64_SSE2
        /* Flush-to-zero or denormals-are-zero alters both-zero sign handling. */
        const unsigned control = _mm_getcsr();
        if (control & 0x8040) return -1;
        Py_ssize_t start = 0;
    #if NVARRAY_X64_VARIABLE_SHIFT && NVARRAY_IEEE_BINARY64
        if (size >= 128 && (control & _MM_MASK_MASK) == _MM_MASK_MASK && nvarray_avx2_supported())
            start = op == 0 ? nvarray_fextreme_pair_avx2<0>(left, right, out, size)
                            : nvarray_fextreme_pair_avx2<1>(left, right, out, size);
    #endif
        return start + (op == 0 ? nvarray_fextreme_pair_sse2<0>(left + start, right + start,
                                                                  out + start, size - start)
                                : nvarray_fextreme_pair_sse2<1>(left + start, right + start,
                                                                  out + start, size - start));
    #else
        return -1;
    #endif
    }

    #if NVARRAY_IEEE_BINARY64 && NVARRAY_X64_VARIABLE_SHIFT
    template<int Op>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_pair_extreme_avx2(const double *left, const double *right,
                                               double *out, Py_ssize_t size) {
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            __m256d a[4], b[4];
            auto nan = _mm256_setzero_pd();
            for (int j = 0; j < 4; ++j) {
                a[j] = _mm256_loadu_pd(left + i + 4*j);
                b[j] = _mm256_loadu_pd(right + i + 4*j);
                // The instruction already selects the right operand on a tie or right NaN.
                nan = _mm256_or_pd(nan, _mm256_cmp_pd(a[j], a[j], _CMP_UNORD_Q));
            }
            if (_mm256_movemask_pd(nan)) break;
            for (int j = 0; j < 4; ++j) {
                const auto value = Op == 0 ? _mm256_max_pd(a[j], b[j]) : _mm256_min_pd(a[j], b[j]);
                _mm256_storeu_pd(out + i + 4*j, value);
            }
        }
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return i;
    }
    #endif

    static Py_ssize_t nvarray_pair_extreme_neon(const double *left, const double *right,
                                                double *out, Py_ssize_t size,
                                                int op, int *signaling) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        return op == 0 ? nvarray_pair_extreme_loop<0>(left, right, out, size, signaling)
                       : nvarray_pair_extreme_loop<1>(left, right, out, size, signaling);
    #elif NVARRAY_X64_SSE2
        Py_ssize_t start = 0;
    #if NVARRAY_IEEE_BINARY64 && NVARRAY_X64_VARIABLE_SHIFT
        const uint32_t mxcsr_mask = _MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040);
        if (size >= 128 && (_mm_getcsr() & mxcsr_mask) == _MM_MASK_MASK && nvarray_avx2_supported())
            start = op == 0 ? nvarray_pair_extreme_avx2<0>(left, right, out, size)
                            : nvarray_pair_extreme_avx2<1>(left, right, out, size);
    #endif
        if (start == size) {
            *signaling = 0;
            return size;
        }
        return start + (op == 0 ? nvarray_pair_extreme_loop_sse2<0>(left + start, right + start,
                              out + start, size - start, signaling)
                                : nvarray_pair_extreme_loop_sse2<1>(left + start, right + start,
                              out + start, size - start, signaling));
    #else
        *signaling = 0;
        return 0;
    #endif
    }

    #if NVARRAY_MSVC_ARM64
    template <int op, bool scalar_left>
    static Py_ssize_t nvarray_scalar_extreme_contiguous(const double *left, const double *right,
                                                        double *out, Py_ssize_t size,
                                                        int *signaling) {
        const uint64x2_t scalar = vreinterpretq_u64_f64(vld1q_dup_f64(scalar_left ? left : right));
        const double *source = scalar_left ? right : left;
        if (size >= 16 && nvarray_arm64_extreme_fpcr_supported()) {
            const float64x2_t bound = vreinterpretq_f64_u64(scalar);
            Py_ssize_t i = 0;
            for (; i <= size - 8; i += 8) {
                for (int j = 0; j < 4; ++j) {
                    const float64x2_t values = vld1q_f64(source + i + 2*j);
                    nvarray_extreme_quiet<op>(scalar_left ? bound : values,
                                              scalar_left ? values : bound, out + i + 2*j);
                }
            }
            *signaling = 0;
            return i;
        }
        uint64x2_t signals[4] = {vdupq_n_u64(0), vdupq_n_u64(0),
                                 vdupq_n_u64(0), vdupq_n_u64(0)};
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 4; ++j) {
                const uint64x2_t values = vreinterpretq_u64_f64(vld1q_f64(source + i + 2*j));
                const uint64x2_t status = nvarray_extreme_vector_bits<op>(
                    scalar_left ? scalar : values, scalar_left ? values : scalar, out + i + 2*j);
                signals[j] = vorrq_u64(signals[j], status);
            }
        }
        const uint64x2_t status = vorrq_u64(vorrq_u64(signals[0], signals[1]),
                                           vorrq_u64(signals[2], signals[3]));
        *signaling = (vgetq_lane_u64(status, 0) | vgetq_lane_u64(status, 1)) != 0;
        return i;
    }
    #endif

    #if NVARRAY_ARM64_KERNELS
    template<int op>
    static Py_ssize_t nvarray_scalar_extreme_screened(const double *left, const double *right,
                                                     double *out, Py_ssize_t size,
                                                     bool scalar_left, int *signaling) {
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        const double *source = scalar_left ? right : left;
        const double *bound = scalar_left ? left : right;
        uint64_t bits;
        memcpy(&bits, bound, sizeof(bits));
        const uint64_t field = bits & exponent;
        if (size < block || !field || field == exponent || !nvarray_arm64_libm::default_mode()) return 0;
        const Py_ssize_t end = size - size % block;
        const auto constant = vld1q_dup_f64(bound);
        bool previous_ambiguous = false;
        int signals = 0;
        for (Py_ssize_t i = 0; i < end; i += block) {
            const double *values = source + i;
            // An incomplete combined exponent proves the block has no NaNs.
            #if defined(__BYTE_ORDER__) && __BYTE_ORDER__ == __ORDER_LITTLE_ENDIAN__
            const bool ambiguous = !nvarray_predicate_finite_block(values);
            #else
            const bool ambiguous = (nvarray_or_binary64_block<1, block>(values) & exponent) == exponent;
            #endif
            if (ambiguous) {
                if (i == 0) return 0;
                int current_signals;
                const Py_ssize_t checked = nvarray_scalar_extreme_loop<op>(
                    scalar_left ? bound : values, scalar_left ? values : bound, out + i,
                    previous_ambiguous ? size - i : block, !scalar_left, scalar_left, &current_signals);
                signals |= current_signals;
                if (previous_ambiguous) {
                    *signaling = signals;
                    return i + checked;
                }
            } else {
                for (Py_ssize_t j = 0; j < block; j += 8) {
                    for (int k = 0; k < 8; k += 2) {
                        const auto x = vld1q_f64(values + j + k);
                        // The nonzero normal bound cannot tie with a signed zero.
                        vst1q_f64(out + i + j + k, op == 0 ? vmaxq_f64(x, constant)
                                                          : vminq_f64(x, constant));
                    }
                }
            }
            previous_ambiguous = ambiguous;
        }
        *signaling = signals;
        return end;
    }
    #endif

    static Py_ssize_t nvarray_scalar_extreme_neon(const double *left, const double *right,
                                                   double *out, Py_ssize_t size,
                                                   Py_ssize_t left_step, Py_ssize_t right_step,
                                                   int op, int *signaling) {
    #if NVARRAY_ARM64_KERNELS
        if ((left_step == 1 && right_step == 0) || (left_step == 0 && right_step == 1)) {
            const Py_ssize_t end = op == 0
                ? nvarray_scalar_extreme_screened<0>(left, right, out, size, left_step == 0, signaling)
                : nvarray_scalar_extreme_screened<1>(left, right, out, size, left_step == 0, signaling);
            if (end) return end;
        }
    #endif
    #if NVARRAY_MSVC_ARM64
        if (left_step == 0 && right_step == 1)
            return op == 0 ?
                nvarray_scalar_extreme_contiguous<0, true>(left, right, out, size, signaling) :
                nvarray_scalar_extreme_contiguous<1, true>(left, right, out, size, signaling);
        if (left_step == 1 && right_step == 0)
            return op == 0 ?
                nvarray_scalar_extreme_contiguous<0, false>(left, right, out, size, signaling) :
                nvarray_scalar_extreme_contiguous<1, false>(left, right, out, size, signaling);
    #endif
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        return op == 0 ? nvarray_scalar_extreme_loop<0>(
            left, right, out, size, left_step, right_step, signaling)
                       : nvarray_scalar_extreme_loop<1>(
            left, right, out, size, left_step, right_step, signaling);
    #elif NVARRAY_X64_SSE2
        return op == 0 ? nvarray_scalar_extreme_loop_sse2<0>(
            left, right, out, size, left_step, right_step, signaling)
                       : nvarray_scalar_extreme_loop_sse2<1>(
            left, right, out, size, left_step, right_step, signaling);
    #else
        *signaling = 0;
        return 0;
    #endif
    }

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_sign_avx2(const double *source, double *target,
                                       Py_ssize_t size, int *signaling) {
        const auto magnitude = _mm256_castsi256_pd(_mm256_set1_epi64x(INT64_MAX));
        const auto sign = _mm256_set1_pd(-0.0);
        const auto one = _mm256_set1_pd(1.0);
        const auto zero = _mm256_setzero_pd();
        const auto quiet = _mm256_set1_epi64x(INT64_C(0x0008000000000000));
        auto invalid = _mm256_setzero_si256();
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const auto bits = _mm256_loadu_pd(source + i);
            const auto nan = _mm256_cmp_pd(bits, bits, _CMP_UNORD_Q);
            const auto nonzero = _mm256_cmp_pd(_mm256_and_pd(bits, magnitude), zero, _CMP_NEQ_UQ);
            const auto value = _mm256_and_pd(nonzero, _mm256_or_pd(one, _mm256_and_pd(bits, sign)));
            const auto quiet_zero = _mm256_cmpeq_epi64(
                _mm256_and_si256(_mm256_castpd_si256(bits), quiet), _mm256_setzero_si256());
            invalid = _mm256_or_si256(invalid, _mm256_and_si256(_mm256_castpd_si256(nan), quiet_zero));
            _mm256_storeu_pd(target + i, _mm256_blendv_pd(value, bits, nan));
        }
        *signaling = _mm256_movemask_epi8(invalid) != 0;
        return i;
    }
    #endif

    #if NVARRAY_DARWIN_ARM64
    // Keep the packed loop away from instruction page boundaries.
    __attribute__((noinline, aligned(256)))
    #endif
    static Py_ssize_t nvarray_sign_neon(const double *source, double *target,
                                       Py_ssize_t size, int *signaling) {
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
        const uint64x2_t one = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
    #if !NVARRAY_DARWIN_ARM64
        const uint64x2_t zero = vdupq_n_u64(0);
    #endif
        Py_ssize_t i = 0;
        if (size >= 512 && source != target) {
            uint64_t first, last;
            memcpy(&first, source, sizeof(first));
            memcpy(&last, source + size - 1, sizeof(last));
    #if NVARRAY_DARWIN_ARM64
            constexpr uint64_t shifted_infinity = UINT64_C(0xffe0000000000000);
            const auto limit = vdupq_n_u64(shifted_infinity);
            const bool ordinary = (first << 1) <= shifted_infinity && (last << 1) <= shifted_infinity;
    #else
            constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
            const bool ordinary = ((first | last) & exponent) != exponent;
    #endif
            if (ordinary) {
                constexpr Py_ssize_t block = 128;
                for (; size - i >= block; i += block) {
    #if NVARRAY_DARWIN_ARM64
                    auto largest_words = vdupq_n_u32(0);
    #else
                    auto any = zero;
    #endif
                    for (Py_ssize_t j = 0; j < block; j += 2) {
                        const auto bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                        const auto shifted = vshlq_n_u64(bits, 1);
                        const auto zeros = vceqzq_u64(shifted);
                        const auto value = vbicq_u64(vorrq_u64(one, vandq_u64(bits, sign)), zeros);
                        vst1q_f64(target + i + j, vreinterpretq_f64_u64(value));
    #if NVARRAY_DARWIN_ARM64
                        largest_words = vmaxq_u32(largest_words, vreinterpretq_u32_u64(shifted));
    #else
                        any = vorrq_u64(any, bits);
    #endif
                    }
    #if NVARRAY_DARWIN_ARM64
                    // The separate words give a magnitude upper bound for both lanes.
                    // Recheck the block if that bound could contain a NaN.
                    if (nvarray_arm64_libm::any(vcgtq_u64(vreinterpretq_u64_u32(largest_words), limit))) break;
    #else
                    const uint64_t highest = vgetq_lane_u64(any, 0) | vgetq_lane_u64(any, 1);
                    if ((highest & exponent) == exponent) break;
    #endif
                }
            }
        }
    #if NVARRAY_DARWIN_ARM64
        *signaling = 0;
    #else
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        uint64x2_t invalid = zero;
        for (; i <= size - 2; i += 2) {
            uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i));
            uint64x2_t mag = vandq_u64(bits, magnitude);
            uint64x2_t nan = vcgtq_u64(mag, infinity);
            uint64x2_t value = vandq_u64(vcgtq_u64(mag, zero),
                                        vorrq_u64(one, vandq_u64(bits, sign)));
            invalid = vorrq_u64(invalid, vandq_u64(nan, vceqq_u64(vandq_u64(bits, quiet), zero)));
            vst1q_f64(target + i, vreinterpretq_f64_u64(vbslq_u64(nan, bits, value)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
    #endif
        return i;
    #elif NVARRAY_X64_SSE2
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (size >= 128 && size % 4 == 0 && nvarray_avx2_supported() &&
            (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK)
            return nvarray_sign_avx2(source, target, size, signaling);
    #endif
        const __m128d magnitude = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x7fffffffffffffff)));
        const __m128d sign = _mm_castsi128_pd(_mm_set1_epi64x((int64_t)UINT64_C(0x8000000000000000)));
        const __m128d one = _mm_castsi128_pd(_mm_set1_epi64x(INT64_C(0x3ff0000000000000)));
        const __m128i quiet = _mm_set1_epi64x(INT64_C(0x0008000000000000));
        const __m128d zero = _mm_setzero_pd();
        __m128i invalid = _mm_setzero_si128();
        Py_ssize_t i = 0;
        if (size >= 128 && source != target &&
            (_mm_getcsr() & _MM_MASK_MASK) == _MM_MASK_MASK) {
            constexpr int block = 128;
            const auto exponent = _mm_set1_epi64x(INT64_C(0x7ff0000000000000));
            const auto zero_bits = _mm_setzero_si128();
            for (; i <= size - block; i += block) {
                auto all = exponent, any = zero_bits;
                for (int j = 0; j < block; j += 2) {
                    const auto value = _mm_loadu_pd(source + i + j);
                    const auto bits = _mm_castpd_si128(value);
                    _mm_storeu_pd(target + i + j, _mm_or_pd(one, _mm_and_pd(value, sign)));
                    all = _mm_and_si128(all, bits);
                    any = _mm_or_si128(any, bits);
                }
                // Revisit the current block if it can contain a nonnormal value.
                const auto possible = _mm_or_si128(_mm_cmpeq_epi32(all, zero_bits),
                    _mm_cmpeq_epi32(_mm_and_si128(any, exponent), exponent));
                if (_mm_movemask_pd(_mm_castsi128_pd(possible))) break;
            }
        }
        for (; i <= size - 2; i += 2) {
            __m128d v = _mm_loadu_pd(source + i);
            __m128d nan = _mm_cmpunord_pd(v, v);
            __m128d abs_v = _mm_and_pd(v, magnitude);
            /* NaN lanes compare unordered-true here but are overridden below. */
            __m128d nonzero = _mm_cmpneq_pd(abs_v, zero);
            __m128d value = _mm_and_pd(nonzero, _mm_or_pd(one, _mm_and_pd(v, sign)));
            __m128i quiet_zero = _mm_cmpeq_epi32(
                _mm_and_si128(_mm_castpd_si128(v), quiet), _mm_setzero_si128());
            quiet_zero = _mm_shuffle_epi32(quiet_zero, _MM_SHUFFLE(3, 3, 1, 1));
            invalid = _mm_or_si128(invalid,
                                   _mm_and_si128(_mm_castpd_si128(nan), quiet_zero));
            _mm_storeu_pd(target + i, _mm_or_pd(_mm_and_pd(nan, v),
                                                _mm_andnot_pd(nan, value)));
        }
        *signaling = _mm_movemask_epi8(invalid) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((noinline, optimize("fp-contract=off")))
    #elif defined(__clang__)
    __attribute__((noinline))
    #endif
    static void nvarray_cross_float(const double *a, const double *b,
                                   double *out, Py_ssize_t vectors) {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON
        for (; i <= vectors - 2; i += 2) {
            float64x2x3_t x = vld3q_f64(a + 3*i);
            float64x2x3_t y = vld3q_f64(b + 3*i);
            float64x2x3_t z;
            z.val[0] = vsubq_f64(vmulq_f64(x.val[1], y.val[2]), vmulq_f64(x.val[2], y.val[1]));
            z.val[1] = vsubq_f64(vmulq_f64(x.val[2], y.val[0]), vmulq_f64(x.val[0], y.val[2]));
            z.val[2] = vsubq_f64(vmulq_f64(x.val[0], y.val[1]), vmulq_f64(x.val[1], y.val[0]));
            vst3q_f64(out + 3*i, z);
        }
    #endif
        for (; i < vectors; i++) {
            const double *x = a + 3*i, *y = b + 3*i;
            volatile double first = x[1] * y[2], second = x[2] * y[1];
            out[3*i] = first - second;
            first = x[2] * y[0]; second = x[0] * y[2];
            out[3*i + 1] = first - second;
            first = x[0] * y[1]; second = x[1] * y[0];
            out[3*i + 2] = first - second;
        }
    }
    """
    void nvarray_abs_step2_double(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    int NVARRAY_AARCH64_GLIBC_239
    int NVARRAY_ARM64_LIBM
    int NVARRAY_ARM64_KERNELS
    int nvarray_norm_guard_neon(
        const double *source, Py_ssize_t size, bint allow_zero
    ) noexcept
    int nvarray_norm_abs_sum_x64(
        const double *source, Py_ssize_t size, double *answer
    ) noexcept
    int nvarray_norm_abs_sum_neon(
        const double *source, Py_ssize_t size, double *answer, bint square
    ) noexcept
    int nvarray_remainder_same_sign(
        const double *left, const double *right, double *target, Py_ssize_t size
    ) noexcept
    bint nvarray_sort_float_pairs(
        const double *source,
        Py_ssize_t row_stride,
        Py_ssize_t col_stride,
        Py_ssize_t rows,
        int64_t *out,
    ) except +
    Py_ssize_t nvarray_unique_float_inverse(
        const double *source,
        Py_ssize_t step,
        Py_ssize_t size,
        double *values,
        int64_t *inverse,
    ) noexcept
    int nvarray_norm_extreme(
        const double *source, Py_ssize_t size, bint maximum, double *answer
    ) noexcept
    int nvarray_nan_extreme_matrix(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        Py_ssize_t output_step,
        bint maximum,
    ) noexcept
    int nvarray_nan_extreme_contiguous(
        const double *source, Py_ssize_t size, bint maximum, double *answer
    ) noexcept
    Py_ssize_t nvarray_int64_product_prefix(
        const uint64_t *left, const uint64_t *right, uint64_t *target, Py_ssize_t size
    ) noexcept
    int nvarray_int64_in_range(
        const int64_t *values,
        Py_ssize_t size,
        int64_t lower,
        int64_t upper,
    ) noexcept
    Py_ssize_t nvarray_cast_int64_prefix(
        const double *source, int64_t *target, Py_ssize_t count, Py_ssize_t step
    ) noexcept
    double nvarray_libm_floor(double value) noexcept
    double nvarray_libm_ceil(double value) noexcept
    double nvarray_libm_trunc(double value) noexcept
    double nvarray_libm_nearbyint(double value) noexcept
    Py_ssize_t nvarray_trunc_neon(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    bint nvarray_trunc_quiet_prefix(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_directed_round_neon(
        const double *source, double *target, Py_ssize_t size, Py_ssize_t step, int op
    ) noexcept
    int NVARRAY_X64_LIBMVEC
    bint nvarray_glibc_libm_small(
        const double *source, double *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_vector_libm(
        const double *source, double *target, Py_ssize_t size, int op
    ) noexcept
    int nvarray_vector_trig(
        const double *left, const double *right, double *target, Py_ssize_t size, int op
    ) noexcept
    int nvarray_vector_atan2_scalar(
        const double *source,
        double value,
        double *target,
        Py_ssize_t size,
        bint scalar_y,
    ) noexcept
    Py_ssize_t nvarray_native_hypot(
        const double *left,
        const double *right,
        double *target,
        Py_ssize_t size,
        bint scalar_right,
    ) noexcept
    int nvarray_vector_tan(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    int nvarray_reversed_vector_trig(
        const double *source, double *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_reversed_vector_libm(
        const double *source, double *target, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_periodic_bounded_pair(
        const double *left, const double *right, Py_ssize_t size
    ) noexcept
    void nvarray_repeat_double_period(
        double *target, Py_ssize_t size, Py_ssize_t period
    ) noexcept
    bint nvarray_small_float_arithmetic_domain(
        const double *left,
        const double *right,
        Py_ssize_t size,
    ) noexcept
    bint nvarray_small_float_floor_domain(
        const double *left, const double *right, Py_ssize_t size
    ) noexcept
    bint nvarray_small_float_power_domain(
        const double *left,
        const double *right,
        Py_ssize_t size,
    ) noexcept
    int nvarray_vector_power_float(
        const double *left,
        const double *right,
        double *target,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept
    int nvarray_cached_scalar_libm(
        const double *source, double *target, Py_ssize_t size, Py_ssize_t step, int op
    ) noexcept
    bint nvarray_ordered_search_fp_supported() noexcept
    bint nvarray_sort_float_values(
        const double *source, double *target, Py_ssize_t count
    ) noexcept
    bint nvarray_argsort_float_values(
        const double *source, int64_t *target, Py_ssize_t count, bint descending
    ) except +
    bint nvarray_bucket_sort_pairs(
        const void *source,
        Py_ssize_t row_stride,
        Py_ssize_t col_stride,
        Py_ssize_t rows,
        int kind,
        bint has_nan,
        int64_t *out,
    ) except +
    int NVARRAY_GLIBC_X64_POW
    int nvarray_cached_mixed_binary(
        const void *base,
        const void *exponents,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t cols,
        Py_ssize_t base_row,
        Py_ssize_t base_col,
        Py_ssize_t exponent_col,
        Py_ssize_t target_row,
        Py_ssize_t target_col,
        bint float_base,
        double (*operation)(double, double) noexcept,
    ) noexcept
    Py_ssize_t nvarray_shift_neon(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_reflected_shift_neon(
        const int64_t *counts,
        int64_t *out,
        Py_ssize_t size,
        Py_ssize_t step,
        int64_t scalar,
        int op,
    ) noexcept
    int nvarray_dot_neon(
        const double *left, const double *right, Py_ssize_t size, double *out
    ) noexcept
    int nvarray_extreme_neon(
        const double *source, Py_ssize_t size, int op, double *result
    ) noexcept
    bint nvarray_extreme_has_special(const double *source, Py_ssize_t size) noexcept
    int nvarray_axis0_extreme(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int op,
    ) noexcept
    void nvarray_axis0_int_extreme(
        const int64_t *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int op,
    ) noexcept
    int nvarray_arg_extreme_neon(
        const double *source, Py_ssize_t size, int find_max, Py_ssize_t *index
    ) noexcept
    bint nvarray_arg_extreme_common(
        const double *source,
        Py_ssize_t size,
        bint maximum,
        bint reversed,
        Py_ssize_t *index,
    ) noexcept
    int NVARRAY_HAVE_NEON_COPY_NAN
    int nvarray_copy_check_nan(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    void nvarray_contiguous_int_extreme(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept
    bint nvarray_disjoint_int_extreme_x64(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept
    void nvarray_disjoint_int_extreme(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept
    void nvarray_disjoint_int_extreme_reversed(
        const int64_t *left, const int64_t *right, int64_t *out, Py_ssize_t size, int op
    ) noexcept
    void nvarray_opposite_int_extreme(
        const int64_t *forward,
        const int64_t *backward,
        int64_t *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    int64_t nvarray_strided_int_extreme(
        const int64_t *data, Py_ssize_t size, Py_ssize_t step, int op
    ) noexcept
    int nvarray_strided_float_extreme(
        const double *data, Py_ssize_t size, Py_ssize_t step, int op, double *result
    ) noexcept
    Py_ssize_t nvarray_logical_and_neon(
        const double *left,
        const double *right,
        unsigned char *out,
        Py_ssize_t size,
        int *signaling,
    ) noexcept
    Py_ssize_t nvarray_logical_xor_reversed(
        const double *left,
        const double *right,
        unsigned char *out,
        Py_ssize_t size,
        int *signaling,
    ) noexcept
    Py_ssize_t nvarray_logical_xor_neon(
        const double *left,
        const double *right,
        unsigned char *out,
        Py_ssize_t size,
        int *signaling,
        bint deferred,
    ) noexcept
    Py_ssize_t nvarray_logical_xor_scalar_neon(
        const double *source, unsigned char *out, Py_ssize_t size, int scalar
    ) noexcept
    Py_ssize_t nvarray_logical_float_pair(
        const double *left,
        const double *right,
        unsigned char *out,
        Py_ssize_t size,
        int op,
    ) noexcept
    Py_ssize_t nvarray_logical_not_neon(
        const double *source, unsigned char *out, Py_ssize_t size, int *signaling
    ) noexcept
    Py_ssize_t nvarray_reverse_copy_prefix(
        const char *source, char *target, Py_ssize_t size, Py_ssize_t width
    ) noexcept
    Py_ssize_t nvarray_normalize_bool_prefix(
        const unsigned char *source,
        unsigned char *target,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    Py_ssize_t nvarray_where_bool_prefix(
        const unsigned char *left,
        const unsigned char *right,
        const unsigned char *condition,
        unsigned char *out,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    Py_ssize_t nvarray_reversed_int_bitwise(
        const int64_t *source, int64_t *target, Py_ssize_t size, int64_t scalar, int op
    ) noexcept
    Py_ssize_t nvarray_integer_bitwise(
        const int64_t *left,
        const int64_t *right,
        int64_t *target,
        Py_ssize_t size,
        int op,
        bint scalar_right,
    ) noexcept
    Py_ssize_t nvarray_sqrt_neon(
        const double *source, double *target, Py_ssize_t size, Py_ssize_t step
    ) noexcept
    Py_ssize_t nvarray_int64_sqrt_step_two(
        const int64_t *src,
        double *out,
        Py_ssize_t size,
    ) noexcept
    Py_ssize_t nvarray_integer_add_neon(
        const uint64_t *left, const uint64_t *right, uint64_t *target, Py_ssize_t size
    ) noexcept
    bint nvarray_decimal_round_supported(
        const double *source, Py_ssize_t size, double scale
    ) noexcept
    void nvarray_decimal_round(
        const double *source,
        double *target,
        Py_ssize_t size,
        double scale,
        bint positive,
    ) noexcept
    Py_ssize_t nvarray_round_neon(
        const double *source, double *target, Py_ssize_t size, int step
    ) noexcept
    Py_ssize_t nvarray_divide_neon(
        const double *left, const double *right, double *out, Py_ssize_t size
    ) noexcept
    int nvarray_can_defer_divide() noexcept
    bint nvarray_reflected_divide_small(
        int64_t numerator,
        const int64_t *divisors,
        int64_t *out,
        int64_t *remainder_out,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t col_step,
    ) noexcept
    Py_ssize_t nvarray_int_divmod(
        const int64_t *left,
        const int64_t *right,
        int64_t *q,
        int64_t *r,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept
    Py_ssize_t nvarray_small_integer_power(
        const int64_t *base, const int64_t *exponent, int64_t *out, Py_ssize_t size
    ) noexcept
    int nvarray_can_defer_contiguous_divide() noexcept
    bint nvarray_int64_true_divide_neon(
        const int64_t *left, const int64_t *right, double *target, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_int64_pair_period(
        const int64_t *left, const int64_t *right, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_int64_pair_period_with_suffix "nvarray_int64_pair_period"(
        const int64_t *left, const int64_t *right, Py_ssize_t size, Py_ssize_t suffix
    ) noexcept
    bint nvarray_add_contiguous_edges(
        const double *left, const double *right, Py_ssize_t size
    ) noexcept
    bint nvarray_add_contiguous_x64(
        const double *left, const double *right, double *out, Py_ssize_t size
    ) noexcept
    bint nvarray_multiply_contiguous_x64(
        const double *left, const double *right, double *out, Py_ssize_t size
    ) noexcept
    bint nvarray_can_divide_without_warning() noexcept
    int nvarray_divide_without_warning(
        const double *left, const double *right, double *out, Py_ssize_t size
    ) noexcept
    int NVARRAY_ORDERED_COMMON_TAIL
    double nvarray_ordered_common_tail(double left, double right, int op) noexcept
    bint nvarray_common_packed_divide(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
    ) noexcept
    bint nvarray_norm_exact_abs_sum(const double *, Py_ssize_t, double *) noexcept
    bint nvarray_can_reorder_float_elements() noexcept
    int nvarray_can_reorder_float_columns(
        bint simple_operation,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        Py_ssize_t columns,
    ) noexcept
    int nvarray_divide_deferred_neon(
        const double *left, const double *right, double *out, Py_ssize_t size
    ) noexcept
    bint nvarray_subtract_quiet_neon(
        const double *left, const double *right, double *target, Py_ssize_t size
    ) noexcept
    int NVARRAY_GCC_ARM64_ADD
    bint nvarray_add_quiet_neon(
        const double *left, const double *right, double *target, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_divide_with_zeros_neon(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept
    int nvarray_positive_normal(const double *source, Py_ssize_t size) noexcept
    int nvarray_copy_self_extreme(
        const double *source, double *target, Py_ssize_t size
    ) noexcept
    Py_ssize_t nvarray_contains_nan_neon(const double *data, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_clip_scalar_neon(
        const double *source, double *target, Py_ssize_t size, double low, double high
    ) noexcept
    int nvarray_axis1_float_reduce(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        bint product,
    ) noexcept
    void nvarray_sum_boolean_columns(
        const unsigned char *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    bint nvarray_axis0_int64_reduce(
        const int64_t *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        bint product,
    ) noexcept
    Py_ssize_t nvarray_leading_zero_product_prefix(
        const double *source, Py_ssize_t size, double *result
    ) noexcept
    int nvarray_axis0_reduce(
        const double *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int multiply,
    ) noexcept
    int nvarray_axis0_int64_mean(
        const int64_t *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    int nvarray_axis1_int64_mean(
        const int64_t *source,
        double *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    bint nvarray_axis1_int64_product(
        const int64_t *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    int nvarray_axis1_integer_sum(
        const void *source,
        int64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int is_bool,
    ) noexcept
    void nvarray_row_norm(
        const double *source, double *target, Py_ssize_t rows, Py_ssize_t cols
    ) noexcept
    Py_ssize_t nvarray_contains_nan_strided_neon(
        const double *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept
    Py_ssize_t nvarray_nonzero_strided_neon(
        const double *data, Py_ssize_t size, Py_ssize_t step
    ) noexcept
    bint nvarray_can_mirror_float_add() noexcept
    bint nvarray_mirrored_add_row(
        const double *left,
        const double *right,
        double *out,
        double *mirror,
        Py_ssize_t size,
        Py_ssize_t step,
    ) noexcept
    void nvarray_mirrored_int64_add(
        const uint64_t *source,
        uint64_t *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
    ) noexcept
    void nvarray_int64_add(
        const uint64_t *left,
        const uint64_t *right,
        uint64_t *target,
        Py_ssize_t size,
    ) noexcept
    void nvarray_mirrored_int64_ordered_rows(
        const int64_t *source,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        bint greater,
    ) noexcept
    int nvarray_packed_arithmetic_flags(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        int op,
        int left_step,
        int right_step,
    ) noexcept
    Py_ssize_t nvarray_arithmetic_strided_neon(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t out_step,
        int op,
        bint packed,
    ) noexcept
    Py_ssize_t nvarray_nonzero_divisor_prefix(
        const double *data, Py_ssize_t size
    ) noexcept
    void nvarray_concatenate_reversed_3_2(
        const void *left,
        const void *right,
        void *out,
        Py_ssize_t rows,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept
    Py_ssize_t nvarray_where_float_neon(
        const double *left,
        const double *right,
        const unsigned char *condition,
        double *out,
        Py_ssize_t size,
        Py_ssize_t right_step,
    ) noexcept
    bint nvarray_where_packed_rows_64(
        const void *left,
        const void *right,
        const unsigned char *condition,
        void *out,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t left_row_step,
        Py_ssize_t right_row_step,
        Py_ssize_t condition_row_step,
        Py_ssize_t column_step,
    ) noexcept
    Py_ssize_t nvarray_count_nonzero_float(const double *data, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_skip_zero_mask_prefix_x64(
        const unsigned char *mask,
        Py_ssize_t size,
    ) noexcept
    Py_ssize_t nvarray_pack_bool_mask_x64(
        const unsigned char *mask,
        Py_ssize_t size,
        uint16_t *packed,
    ) noexcept
    Py_ssize_t nvarray_pack_bool_mask_rows_x64(
        const unsigned char *mask,
        Py_ssize_t rows,
        Py_ssize_t columns,
        uint16_t *packed,
    ) noexcept
    void nvarray_gather_strided_bool_mask_x64(
        const char *source,
        const uint16_t *packed,
        char *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        Py_ssize_t width,
    ) noexcept
    Py_ssize_t nvarray_pack_short_bool_mask_neon(
        const unsigned char *mask,
        Py_ssize_t size,
        uint64_t *packed,
        bint require_little_endian,
    ) noexcept
    void nvarray_gather_short_reversed_mask_neon(
        const uint64_t *packed,
        const char *source,
        char *target,
        Py_ssize_t groups,
        Py_ssize_t width,
    ) noexcept
    bint nvarray_scatter_mask_short_native(
        const unsigned char *mask,
        Py_ssize_t size,
        const char *values,
        Py_ssize_t count,
        char *target,
        Py_ssize_t width,
        Py_ssize_t step,
    ) noexcept
    void nvarray_gather_flat_bool_mask_x64(
        const char *source,
        const uint16_t *packed,
        char *target,
        Py_ssize_t size,
        Py_ssize_t width,
        int step,
    ) noexcept
    void nvarray_gather_bool_mask(
        const void *source,
        const unsigned char *mask,
        void *target,
        Py_ssize_t rows,
        Py_ssize_t columns,
        Py_ssize_t row_step,
        Py_ssize_t column_step,
        int is_bool,
    ) noexcept
    Py_ssize_t nvarray_where_strided_64(
        const void *left,
        const void *right,
        const unsigned char *condition,
        void *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t condition_step,
    ) noexcept
    Py_ssize_t nvarray_where_mixed_64(
        const void *left,
        const void *right,
        const void *condition,
        void *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t condition_step,
        int left_bool,
        int right_bool,
        int float_output,
        int left_float,
        int bool_condition,
        int float_condition,
    ) noexcept
    Py_ssize_t nvarray_where_numeric_condition_64(
        const void *left,
        const void *right,
        const void *condition,
        void *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t condition_step,
        int float_condition,
    ) noexcept
    void nvarray_where_numeric_condition_bool(
        const unsigned char *left,
        const unsigned char *right,
        const void *condition,
        unsigned char *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t condition_step,
        int float_condition,
    ) noexcept
    Py_ssize_t nvarray_pair_extreme_neon(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        int op,
        int *signaling,
    ) noexcept
    Py_ssize_t nvarray_copysign_prefix(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        int left_step,
        int right_step,
    ) noexcept
    Py_ssize_t nvarray_fextreme_pair_common_prefix(
        const double *left, const double *right, double *out, Py_ssize_t size, int op
    ) noexcept
    Py_ssize_t nvarray_common_fextreme(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        bint maximum,
    ) noexcept
    Py_ssize_t nvarray_fextreme_pair_neon(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        int op,
        bint can_replay,
    ) noexcept
    Py_ssize_t nvarray_scalar_extreme_neon(
        const double *left,
        const double *right,
        double *out,
        Py_ssize_t size,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        int op,
        int *signaling,
    ) noexcept
    Py_ssize_t nvarray_sign_neon(
        const double *source, double *target, Py_ssize_t size, int *signaling
    ) noexcept
    void nvarray_cross_float(
        const double *a, const double *b, double *out, Py_ssize_t vectors
    ) noexcept


cdef extern from "fenv.h":
    ctypedef int fexcept_t
    int FE_INVALID
    int FE_DIVBYZERO
    int FE_OVERFLOW
    int FE_UNDERFLOW
    int FE_INEXACT
    int FE_TONEAREST
    int fegetround()
    int fegetexceptflag(fexcept_t *flagp, int excepts)
    int feclearexcept(int excepts)
    int fetestexcept(int excepts)
    int fesetexceptflag(const fexcept_t *flagp, int excepts)
    int feraiseexcept(int excepts)


import operator
import sys
import math
import builtins
import numbers

float64 = float
int64 = int
intp = int
bool = builtins.bool
inf = float("inf")
nan = float("nan")
newaxis = None
import warnings
import itertools
import random as _python_random


cdef enum:
    FLOAT = 0
    INT = 1
    BOOL = 2


ctypedef fused _numeric_input:
    double
    int64_t
    unsigned char


cdef inline _numeric_input _numeric_value(_numeric_input value) noexcept:
    if _numeric_input is double or _numeric_input is int64_t:
        return value
    else:
        return value != 0


cdef int _dtype_code(object dtype) except -1:
    if dtype is None or dtype is float:
        return FLOAT
    if dtype is int:
        return INT
    if dtype is bool:
        return BOOL
    if dtype == "float64" or dtype == "float":
        return FLOAT
    if dtype == "int64" or dtype == "int":
        return INT
    if dtype == "bool":
        return BOOL
    raise TypeError(f"unsupported dtype: {dtype!r}")


cdef object _dtype_object(int dtype):
    if dtype == FLOAT:
        return float
    if dtype == INT:
        return int
    return bool


cdef Py_ssize_t _itemsize(int dtype) noexcept:
    return 1 if dtype == BOOL else 8


cdef void _copy_strided_bytes(
    char *source, char *target, Py_ssize_t size, Py_ssize_t step, Py_ssize_t width
) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        memcpy(target, source, size * width)
    elif width == 8:
        if step == 2:
            for i in range(size):
                memcpy(target + i * 8, source + i * 16, 8)
        elif step == -1:
            for i in range(size):
                memcpy(target + i * 8, source - i * 8, 8)
        else:
            for i in range(size):
                memcpy(target + i * 8, source + i * step * 8, 8)
    elif step == 2:
        for i in range(size):
            target[i] = source[i * 2]
    elif step == -1:
        for i in range(size):
            target[i] = source[-i]
    else:
        for i in range(size):
            target[i] = source[i * step]


cdef inline void _copy_reversed_bytes(
    char *source,
    char *target,
    Py_ssize_t size,
    Py_ssize_t width,
) noexcept:
    cdef Py_ssize_t copied = nvarray_reverse_copy_prefix(source, target, size, width)
    if copied < size:
        _copy_strided_bytes(
            source - copied * width,
            target + copied * width,
            size - copied,
            -1,
            width,
        )


cdef tuple _shape_tuple(object dimensions):
    cdef Py_ssize_t shape[4]
    cdef Py_ssize_t count = 0
    cdef tuple native
    cdef object value
    cdef Py_ssize_t dim, axis
    if type(dimensions) is tuple:
        native = <tuple>dimensions
        for axis in range(len(native)):
            value = native[axis]
            if type(value) is not int:
                break
            dim = value
            if dim < 0:
                raise ValueError("negative dimensions are not allowed")
        else:
            if len(native) > 4 or not native:
                raise ValueError("arrays must have one to four dimensions")
            return native
    for value in dimensions:
        dim = operator.index(value)
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        if count < 4:
            shape[count] = dim
        count += 1
    if count > 4 or not count:
        raise ValueError("arrays must have one to four dimensions")
    return _layout_tuple(shape, count)


cdef Py_ssize_t _shape_size(tuple shape) except -1:
    cdef Py_ssize_t size = 1
    cdef Py_ssize_t dim
    for dim in shape:
        if dim and size > PY_SSIZE_T_MAX // dim:
            raise OverflowError("array is too large")
        size *= dim
    return size


cdef tuple _contiguous_strides(tuple shape):
    cdef tuple strides = PyTuple_New(len(shape))
    cdef Py_ssize_t stride = 1
    cdef Py_ssize_t i
    for i in range(len(shape) - 1, -1, -1):
        _PyTuple_SET_ITEM(<PyObject*>strides, i, _PyLong_FromLongLong(stride))
        stride *= shape[i]
    return strides


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON && NVARRAY_IEEE_BINARY64
    #include <arm_neon.h>
    #endif
    #if NVARRAY_X64_SSE2
    template <bool find_max, bool prefer_bound>
    static Py_ssize_t nvarray_special_scalar_sse2(const double *source, double scalar,
                                                 double *target, Py_ssize_t count) noexcept {
        const __m128i magnitude = _mm_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const __m128i infinity = _mm_set1_epi64x(INT64_C(0x7ff0000000000000));
        const __m128d bound = _mm_set1_pd(scalar);
        Py_ssize_t i = 0;
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (count >= 128 && nvarray_avx2_supported())
            i = nvarray_scalar_extreme_avx2<find_max, prefer_bound>(source, scalar, target, count);
    #endif
        for (; count - i >= 8; i += 8) {
            __m128d values[4];
            __m128i nan_signs = _mm_setzero_si128();
            for (int j = 0; j < 4; ++j) {
                values[j] = _mm_loadu_pd(source + i + 2 * j);
                const __m128i bits = _mm_and_si128(_mm_castpd_si128(values[j]), magnitude);
                // Infinity minus the magnitude bits is negative exactly for NaNs.
                nan_signs = _mm_or_si128(nan_signs, _mm_sub_epi64(infinity, bits));
            }
            if (_mm_movemask_pd(_mm_castsi128_pd(nan_signs))) break;
            for (int j = 0; j < 4; ++j) {
                const __m128d a = prefer_bound ? values[j] : bound;
                const __m128d b = prefer_bound ? bound : values[j];
                _mm_storeu_pd(target + i + 2 * j, find_max ? _mm_max_pd(a, b) : _mm_min_pd(a, b));
            }
        }
        return i;
    }
    #endif

    #if NVARRAY_IEEE_BINARY64 && !NVARRAY_ARM_NEON && !NVARRAY_MSVC_ARM64 && !NVARRAY_X64_SSE2
    template <bool Maximum, bool Zero, bool PreferBound = true>
    static Py_ssize_t nvarray_special_scalar_common(const double *source, double bound,
                                                    double *target, Py_ssize_t count) noexcept {
        constexpr Py_ssize_t block = 128;
        constexpr uint64_t sign = UINT64_C(0x8000000000000000);
        constexpr uint64_t normal = UINT64_C(0x0010000000000000);
        constexpr uint64_t infinity = UINT64_C(0x7ff0000000000000);
        uint64_t bound_bits;
        memcpy(&bound_bits, &bound, sizeof(bound_bits));
        Py_ssize_t start = 0;
        for (; count - start >= block; start += block) {
            unsigned special = 0;
            for (Py_ssize_t i = start; i < start + block; ++i) {
                uint64_t bits;
                memcpy(&bits, source + i, sizeof(bits));
                if (Zero) {
                    const uint64_t magnitude = bits & (sign - 1);
                    special |= (magnitude - normal >= infinity - normal) & (magnitude != 0);
                } else {
                    const uint32_t exponent = static_cast<uint32_t>(bits >> 32) & 0x7ff00000;
                    special |= exponent == 0x7ff00000;
                }
            }
            if (special) break;
            for (Py_ssize_t i = start; i < start + block; ++i) {
                if (Zero) {
                    // Some compilers lower a zero comparison to min/max
                    // with different ties. Select the original bits instead.
                    uint64_t bits;
                    memcpy(&bits, source + i, sizeof(bits));
                    // Include both signed zeros in whichever operand wins ties.
                    bool take_source;
                    if (Maximum)
                        take_source = PreferBound ? bits - 1 < sign - 1 : bits <= sign;
                    else
                        take_source = PreferBound ? bits > sign : bits - 1 >= sign - 1;
                    const uint64_t result = take_source ? bits : bound_bits;
                    memcpy(target + i, &result, sizeof(result));
                } else {
                    const double a = PreferBound ? source[i] : bound;
                    const double b = PreferBound ? bound : source[i];
                    target[i] = (Maximum ? a > b : a < b) ? a : b;
                }
            }
        }
        return start;
    }

    template <bool Maximum>
    static Py_ssize_t nvarray_scalar_extreme_common_dispatch(
            const double *source, double bound, double *target, Py_ssize_t count,
            bool zero, bool prefer_bound) noexcept {
        if (zero)
            return prefer_bound
                ? nvarray_special_scalar_common<Maximum, true>(source, bound, target, count)
                : nvarray_special_scalar_common<Maximum, true, false>(source, bound, target, count);
        return prefer_bound
            ? nvarray_special_scalar_common<Maximum, false>(source, bound, target, count)
            : nvarray_special_scalar_common<Maximum, false, false>(source, bound, target, count);
    }

    static Py_ssize_t nvarray_scalar_extreme_common_prefix(
            const double *source, double bound, double *target, Py_ssize_t count,
            int op, bool prefer_bound, bool signed_zero_ties) noexcept {
        uint64_t bits;
        memcpy(&bits, &bound, sizeof(bits));
        const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
        const bool zero = magnitude == 0;
        if (!zero && (magnitude < UINT64_C(0x0010000000000000) ||
                      magnitude >= UINT64_C(0x7ff0000000000000)))
            return 0;
        if (zero && signed_zero_ties)
            prefer_bound = (bits >> 63) == static_cast<uint64_t>(op);
        return op == 0
            ? nvarray_scalar_extreme_common_dispatch<true>(source, bound, target, count, zero, prefer_bound)
            : nvarray_scalar_extreme_common_dispatch<false>(source, bound, target, count, zero, prefer_bound);
    }
    #endif

    static Py_ssize_t nvarray_quiet_scalar_common_prefix(
            const double *source, double bound, double *target, Py_ssize_t count,
            int op, bool prefer_bound) noexcept {
    #if NVARRAY_IEEE_BINARY64 && !NVARRAY_ARM_NEON && !NVARRAY_MSVC_ARM64 && !NVARRAY_X64_SSE2
        return nvarray_scalar_extreme_common_prefix(source, bound, target, count, op, prefer_bound, false);
    #else
        return -1;
    #endif
    }

    static Py_ssize_t nvarray_special_scalar_prefix(const double *source, double scalar,
                                                     double *target, Py_ssize_t count, int op) noexcept {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #endif
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
        uint64_t scalar_bits;
        memcpy(&scalar_bits, &scalar, sizeof(scalar_bits));
        scalar_bits &= UINT64_C(0x7fffffffffffffff);
        if (scalar_bits >= UINT64_C(0x7ff0000000000000)) return 0;
        const uint64x2_t mask = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const float64x2_t bound = vdupq_n_f64(scalar);
        Py_ssize_t i = 0;
        for (; count - i >= 8; i += 8) {
            float64x2_t a = vld1q_f64(source + i), b = vld1q_f64(source + i + 2);
            float64x2_t c = vld1q_f64(source + i + 4), d = vld1q_f64(source + i + 6);
            uint64x2_t invalid = vorrq_u64(
                vorrq_u64(vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(a), mask), infinity),
                          vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(b), mask), infinity)),
                vorrq_u64(vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(c), mask), infinity),
                          vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(d), mask), infinity)));
            if (vgetq_lane_u64(invalid, 0) || vgetq_lane_u64(invalid, 1)) return i;
            if (op == 0) {
                vst1q_f64(target + i, vmaxnmq_f64(a, bound));
                vst1q_f64(target + i + 2, vmaxnmq_f64(b, bound));
                vst1q_f64(target + i + 4, vmaxnmq_f64(c, bound));
                vst1q_f64(target + i + 6, vmaxnmq_f64(d, bound));
            } else {
                vst1q_f64(target + i, vminnmq_f64(a, bound));
                vst1q_f64(target + i + 2, vminnmq_f64(b, bound));
                vst1q_f64(target + i + 4, vminnmq_f64(c, bound));
                vst1q_f64(target + i + 6, vminnmq_f64(d, bound));
            }
        }
        return i;
    #elif NVARRAY_X64_SSE2
        uint64_t bits;
        memcpy(&bits, &scalar, sizeof(bits));
        if ((bits & UINT64_C(0x7fffffffffffffff)) >= UINT64_C(0x7ff0000000000000))
            return 0;
        if ((_mm_getcsr() & (_MM_MASK_MASK | UINT32_C(0x8040))) != _MM_MASK_MASK)
            return 0;
        // SSE2 selects its second operand on ties. Favor a zero bound only
        // when it has the sign that wins a mixed-sign zero tie.
        if (op == 0) {
            return bits == 0
                ? nvarray_special_scalar_sse2<true, true>(source, scalar, target, count)
                : nvarray_special_scalar_sse2<true, false>(source, scalar, target, count);
        }
        return bits == UINT64_C(0x8000000000000000)
            ? nvarray_special_scalar_sse2<false, true>(source, scalar, target, count)
            : nvarray_special_scalar_sse2<false, false>(source, scalar, target, count);
    #elif NVARRAY_IEEE_BINARY64
        return nvarray_scalar_extreme_common_prefix(source, scalar, target, count, op, true, true);
    #else
        return 0;
    #endif
    }
    """
    Py_ssize_t nvarray_quiet_scalar_common_prefix(
        const double *source,
        double bound,
        double *target,
        Py_ssize_t count,
        int op,
        bint prefer_bound,
    ) noexcept
    Py_ssize_t nvarray_special_scalar_prefix(
        const double *source, double scalar, double *target, Py_ssize_t count, int op
    ) noexcept


cdef extern from *:
    """
    static char *nvarray_repr_integer(char *out, int64_t value) noexcept {
        static const char pairs[] =
            "0001020304050607080910111213141516171819"
            "2021222324252627282930313233343536373839"
            "4041424344454647484950515253545556575859"
            "6061626364656667686970717273747576777879"
            "8081828384858687888990919293949596979899";
        char digits[20];
        char *end = digits + sizeof(digits), *cursor = end;
        uint64_t magnitude = value < 0 ? uint64_t(0) - uint64_t(value) : uint64_t(value);
        while (magnitude >= 100) {
            const uint64_t quotient = magnitude / 100;
            const unsigned remainder = unsigned(magnitude - quotient * 100);
            cursor -= 2;
            memcpy(cursor, pairs + remainder * 2, 2);
            magnitude = quotient;
        }
        if (magnitude < 10) *--cursor = char('0' + magnitude);
        else { cursor -= 2; memcpy(cursor, pairs + magnitude * 2, 2); }
        if (value < 0) *out++ = '-';
        const size_t length = size_t(end - cursor);
        memcpy(out, cursor, length);
        return out + length;
    }

    static PyObject *nvarray_repr_int_vector(const int64_t *source,
                                               Py_ssize_t size, Py_ssize_t step) {
        if (size > (PY_SSIZE_T_MAX - 32) / 22) {
            PyErr_SetString(PyExc_OverflowError, "array is too large to represent");
            return NULL;
        }
        char *buffer = static_cast<char *>(PyMem_Malloc(size_t(size * 22 + 32)));
        if (!buffer) return PyErr_NoMemory();
        static const char prefix[] = "nvarray([";
        static const char suffix[] = "], dtype=int)";
        char *cursor = buffer;
        memcpy(cursor, prefix, sizeof(prefix) - 1);
        cursor += sizeof(prefix) - 1;
        for (Py_ssize_t i = 0; i < size; ++i) {
            if (i) { *cursor++ = ','; *cursor++ = ' '; }
            cursor = nvarray_repr_integer(cursor, source[i * step]);
        }
        memcpy(cursor, suffix, sizeof(suffix) - 1);
        cursor += sizeof(suffix) - 1;
        PyObject *result = PyUnicode_FromStringAndSize(buffer, cursor - buffer);
        PyMem_Free(buffer);
        return result;
    }
    """
    object nvarray_repr_int_vector(
        const int64_t *source, Py_ssize_t size, Py_ssize_t step
    )


from cpython.memoryview cimport PyMemoryView_GET_BUFFER


cdef extern from *:
    """
    #if defined(__has_builtin)
    #if __has_builtin(__builtin_shufflevector) && !defined(_MSC_VER)
    #define NVARRAY_TRANSPOSE_WORD_SHUFFLE 1
    #endif
    #endif

    static inline void nvarray_transpose_two_by_two_words(
            const char *src, char *dst, Py_ssize_t source_stride,
            Py_ssize_t target_stride) noexcept {
    #ifdef NVARRAY_TRANSPOSE_WORD_SHUFFLE
        using WordPair = uint64_t __attribute__((vector_size(16)));
        WordPair first, second;
        memcpy(&first, src, sizeof(first));
        memcpy(&second, src + source_stride, sizeof(second));
        const WordPair upper = __builtin_shufflevector(first, second, 0, 2);
        const WordPair lower = __builtin_shufflevector(first, second, 1, 3);
        memcpy(dst, &upper, sizeof(upper));
        memcpy(dst + target_stride, &lower, sizeof(lower));
    #else
        uint64_t first[2], second[2];
        memcpy(first, src, sizeof(first));
        memcpy(second, src + source_stride, sizeof(second));
        const uint64_t upper[2] = {first[0], second[0]};
        const uint64_t lower[2] = {first[1], second[1]};
        memcpy(dst, upper, sizeof(upper));
        memcpy(dst + target_stride, lower, sizeof(lower));
    #endif
    }
    #undef NVARRAY_TRANSPOSE_WORD_SHUFFLE

    static void nvarray_copy_fortran_words(const char *source, char *target,
                                           const Py_ssize_t *shape, int ndim) noexcept {
        const Py_ssize_t rows = shape[0], cols = shape[ndim - 1];
        const Py_ssize_t middle0 = ndim >= 3 ? shape[1] : 1;
        const Py_ssize_t middle1 = ndim == 4 ? shape[2] : 1;
        const Py_ssize_t source_stride = rows * middle0 * middle1 * 8;
        const Py_ssize_t target_stride = cols * middle0 * middle1 * 8;
        for (Py_ssize_t a = 0; a < middle0; ++a) {
            for (Py_ssize_t b = 0; b < middle1; ++b) {
                const char *src = source + (a + b * middle0) * rows * 8;
                char *dst = target + (a * middle1 + b) * cols * 8;
                Py_ssize_t row = 0;
                for (; row < rows - 1; row += 2) {
                    Py_ssize_t col = 0;
                    for (; col < cols - 1; col += 2) {
                        nvarray_transpose_two_by_two_words(
                            src + col * source_stride + row * 8,
                            dst + row * target_stride + col * 8,
                            source_stride, target_stride);
                    }
                    if (col < cols) {
                        memcpy(dst + row * target_stride + col * 8,
                               src + col * source_stride + row * 8, 8);
                        memcpy(dst + (row + 1) * target_stride + col * 8,
                               src + col * source_stride + (row + 1) * 8, 8);
                    }
                }
                if (row < rows) {
                    for (Py_ssize_t col = 0; col < cols; ++col)
                        memcpy(dst + row * target_stride + col * 8,
                               src + col * source_stride + row * 8, 8);
                }
            }
        }
    }

    #if NVARRAY_X64_SSE2
    struct nvarray_three_columns_sse2 {
        __m128d values[3];
    };

    static inline nvarray_three_columns_sse2 nvarray_unpack_three_columns_sse2(
        __m128d a, __m128d b, __m128d c) noexcept {
        return {{_mm_shuffle_pd(a, b, 2), _mm_shuffle_pd(a, c, 1), _mm_shuffle_pd(b, c, 2)}};
    }

    static inline void nvarray_fortran_store_three_pairs_sse2(
        const uint64_t *input, uint64_t *target, Py_ssize_t rows) noexcept {
        const auto a = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input));
        const auto b = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input + 2));
        const auto c = _mm_loadu_si128(reinterpret_cast<const __m128i *>(input + 4));
        const auto columns = nvarray_unpack_three_columns_sse2(
            _mm_castsi128_pd(a), _mm_castsi128_pd(b), _mm_castsi128_pd(c));
        _mm_storeu_si128(reinterpret_cast<__m128i *>(target),
            _mm_castpd_si128(columns.values[0]));
        _mm_storeu_si128(reinterpret_cast<__m128i *>(target + rows),
            _mm_castpd_si128(columns.values[1]));
        _mm_storeu_si128(reinterpret_cast<__m128i *>(target + 2 * rows),
            _mm_castpd_si128(columns.values[2]));
    }
    #endif

    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<bool LeftReverse, bool RightReverse>
    static void nvarray_stack_last_three(const uint64_t *left, const uint64_t *right,
                                         uint64_t *target, Py_ssize_t rows) {
        constexpr int left_step = LeftReverse ? -3 : 3;
        constexpr int right_step = RightReverse ? -3 : 3;
        if (!LeftReverse && !RightReverse) {
            Py_ssize_t i = 0;
            for (; i + 1 < 3 * rows; i += 2) {
                const uint64x2x2_t pair = {{vld1q_u64(left + i), vld1q_u64(right + i)}};
                vst2q_u64(target + 2 * i, pair);
            }
            if (i < 3 * rows) {
                memcpy(target + 2 * i, left + i, 8);
                memcpy(target + 2 * i + 1, right + i, 8);
            }
            return;
        }

        Py_ssize_t row = 0;
        for (; row + 1 < rows; row += 2) {
            const uint64_t *ap = left + row * left_step + (LeftReverse ? -3 : 0);
            const uint64_t *bp = right + row * right_step + (RightReverse ? -3 : 0);
            const auto a0 = vld1q_u64(ap), a1 = vld1q_u64(ap + 2), a2 = vld1q_u64(ap + 4);
            const auto b0 = vld1q_u64(bp), b1 = vld1q_u64(bp + 2), b2 = vld1q_u64(bp + 4);
            // Rotate the three-lane rows within each reversed six-lane pair.
            const uint64x2x2_t first = {{LeftReverse ? vextq_u64(a1, a2, 1) : a0,
                                         RightReverse ? vextq_u64(b1, b2, 1) : b0}};
            const uint64x2x2_t middle = {{LeftReverse ? vextq_u64(a2, a0, 1) : a1,
                                          RightReverse ? vextq_u64(b2, b0, 1) : b1}};
            const uint64x2x2_t last = {{LeftReverse ? vextq_u64(a0, a1, 1) : a2,
                                        RightReverse ? vextq_u64(b0, b1, 1) : b2}};
            vst2q_u64(target + 6 * row, first);
            vst2q_u64(target + 6 * row + 4, middle);
            vst2q_u64(target + 6 * row + 8, last);
        }
        if (row < rows) {
            for (int col = 0; col < 3; ++col) {
                memcpy(target + 6 * row + 2 * col, left + left_step * row + col, 8);
                memcpy(target + 6 * row + 2 * col + 1, right + right_step * row + col, 8);
            }
        }
    }
    #endif

    static void nvarray_stack_last_three_native(const uint64_t *left, const uint64_t *right,
                                                uint64_t *target, Py_ssize_t rows,
                                                Py_ssize_t left_step, Py_ssize_t right_step) {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (left_step == 3 && right_step == 3)
            nvarray_stack_last_three<false, false>(left, right, target, rows);
        else if (left_step == -3 && right_step == 3)
            nvarray_stack_last_three<true, false>(left, right, target, rows);
        else if (left_step == 3)
            nvarray_stack_last_three<false, true>(left, right, target, rows);
        else
            nvarray_stack_last_three<true, true>(left, right, target, rows);
    #else
        for (Py_ssize_t row = 0; row < rows; ++row) {
            const uint64_t *a = left + left_step * row;
            const uint64_t *b = right + right_step * row;
            uint64_t *destination = target + 6 * row;
            for (int column = 0; column < 3; ++column) {
                memcpy(destination + 2 * column, a + column, sizeof(uint64_t));
                memcpy(destination + 2 * column + 1, b + column, sizeof(uint64_t));
            }
        }
    #endif
    }

    static void nvarray_fortran_three_columns(const uint64_t *source, uint64_t *target,
                                                 Py_ssize_t rows) noexcept {
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        for (; i <= rows - 2; i += 2) {
            const uint64x2x3_t values = vld3q_u64(source + i * 3);
            vst1q_u64(target + i, values.val[0]);
            vst1q_u64(target + rows + i, values.val[1]);
            vst1q_u64(target + rows * 2 + i, values.val[2]);
        }
    #elif NVARRAY_X64_SSE2
        if (rows >= 64) {
            for (; rows - i >= 8; i += 8) {
                const uint64_t *input = source + 3 * i;
                uint64_t *output = target + i;
                nvarray_fortran_store_three_pairs_sse2(input, output, rows);
                nvarray_fortran_store_three_pairs_sse2(input + 6, output + 2, rows);
                nvarray_fortran_store_three_pairs_sse2(input + 12, output + 4, rows);
                nvarray_fortran_store_three_pairs_sse2(input + 18, output + 6, rows);
            }
            for (; rows - i >= 2; i += 2)
                nvarray_fortran_store_three_pairs_sse2(source + 3 * i, target + i, rows);
        }
    #endif
        for (; i < rows; ++i) {
            memcpy(target + i, source + i * 3, 8);
            memcpy(target + rows + i, source + i * 3 + 1, 8);
            memcpy(target + rows * 2 + i, source + i * 3 + 2, 8);
        }
    }
    """
    void nvarray_copy_fortran_words(
        const char *source, char *target, const Py_ssize_t *shape, int ndim
    ) noexcept
    void nvarray_stack_last_three_native(
        const uint64_t *left,
        const uint64_t *right,
        uint64_t *target,
        Py_ssize_t rows,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
    ) noexcept
    void nvarray_fortran_three_columns(
        const uint64_t *source, uint64_t *target, Py_ssize_t rows
    ) noexcept


cdef extern from *:
    """
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64)
    template<bool find_max>
    static Py_ssize_t nvarray_arg_three_impl(const double *source, int64_t *target,
                                               Py_ssize_t rows) noexcept {
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        for (; i <= rows - 2; i += 2) {
            const float64x2x3_t values = vld3q_f64(source + i * 3);
            uint64x2_t nan = vdupq_n_u64(0);
            for (int j = 0; j < 3; ++j)
                nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(values.val[j]), magnitude), infinity));
            if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) return i;
            float64x2_t best = values.val[0];
            uint64x2_t indices = vdupq_n_u64(0);
            for (int j = 1; j < 3; ++j) {
                const uint64x2_t choose = find_max ? vcgtq_f64(values.val[j], best) : vcltq_f64(values.val[j], best);
                best = vbslq_f64(choose, values.val[j], best);
                indices = vbslq_u64(choose, vdupq_n_u64(j), indices);
            }
            vst1q_s64(target + i, vreinterpretq_s64_u64(indices));
        }
        return i;
    }
    #elif NVARRAY_X64_SSE2
    template<bool find_max>
    static Py_ssize_t nvarray_arg_three_impl(const double *source, int64_t *target,
                                              Py_ssize_t rows) noexcept {
        const auto exponent = _mm_set1_epi64x(INT64_C(0x7ff0000000000000));
        const auto one = _mm_set1_epi64x(1);
        const auto two = _mm_set1_epi64x(2);
        const auto nonfinite = [exponent](__m128d value) {
            return _mm_cmpeq_epi32(_mm_and_si128(_mm_castpd_si128(value), exponent), exponent);
        };
        Py_ssize_t i = 0;
        for (; i <= rows - 2; i += 2) {
            const auto *input = source + 3 * i;
            const auto a = _mm_loadu_pd(input);
            const auto b = _mm_loadu_pd(input + 2);
            const auto c = _mm_loadu_pd(input + 4);
            // Check both rows before comparing, leaving NaN selection to the scalar loop.
            const auto possible = _mm_or_si128(nonfinite(a), _mm_or_si128(nonfinite(b), nonfinite(c)));
            if (_mm_movemask_pd(_mm_castsi128_pd(possible))) break;
            const auto columns = nvarray_unpack_three_columns_sse2(a, b, c);
            const auto first = columns.values[0];
            const auto second = columns.values[1];
            const auto third = columns.values[2];
            const auto choose_second = find_max ? _mm_cmpgt_pd(second, first)
                                                 : _mm_cmplt_pd(second, first);
            const auto best = _mm_or_pd(_mm_and_pd(choose_second, second),
                                         _mm_andnot_pd(choose_second, first));
            const auto choose_third = _mm_castpd_si128(find_max ? _mm_cmpgt_pd(third, best)
                                                                 : _mm_cmplt_pd(third, best));
            const auto indices = _mm_or_si128(_mm_and_si128(choose_third, two),
                _mm_andnot_si128(choose_third, _mm_and_si128(_mm_castpd_si128(choose_second), one)));
            _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i), indices);
        }
        return i;
    }
    #endif
    static Py_ssize_t nvarray_arg_three_rows(const double *source, int64_t *target,
                                               Py_ssize_t rows, int find_max) noexcept {
    #if NVARRAY_MSVC_ARM64
        if (!nvarray_arm64_extreme_fpcr_supported()) return 0;
    #elif NVARRAY_X64_SSE2
        if (rows < 16 || (_mm_getcsr() & (_MM_MASK_MASK | UINT32_C(0x8040))) != _MM_MASK_MASK)
            return 0;
    #endif
    #if NVARRAY_IEEE_BINARY64 && (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64 || NVARRAY_X64_SSE2)
        return find_max ? nvarray_arg_three_impl<true>(source, target, rows)
                        : nvarray_arg_three_impl<false>(source, target, rows);
    #else
        return 0;
    #endif
    }
    """
    Py_ssize_t nvarray_arg_three_rows(
        const double *source, int64_t *target, Py_ssize_t rows, int find_max
    ) noexcept


cdef extern from *:
    """
    #if NVARRAY_X64_LIBMVEC
    __attribute__((target("avx2")))
    static Py_ssize_t nvarray_divmod_binary_scale_avx2(const double *source, double divisor,
                                                     double *quotient, double *remainder,
                                                     Py_ssize_t size) noexcept {
        constexpr int64_t low_word = INT64_C(0x37f0000000000000);  // 2^-128
        constexpr int64_t high_word = INT64_C(0x41f0000000000000); // 2^32
        const auto low = _mm256_set1_epi64x(low_word), high = _mm256_set1_epi64x(high_word);
        const auto absolute = _mm256_set1_epi64x(INT64_MAX);
        const auto zero = _mm256_setzero_si256();
        const Py_ssize_t end = size & ~Py_ssize_t(3);
        auto outside = zero;
        for (Py_ssize_t i = 0; i < end; i += 4) {
            const auto value = _mm256_castpd_si256(_mm256_loadu_pd(source + i));
            const auto magnitude = _mm256_and_si256(value, absolute);
            const auto below = _mm256_andnot_si256(_mm256_cmpeq_epi64(magnitude, zero),
                                                  _mm256_cmpgt_epi64(low, magnitude));
            outside = _mm256_or_si256(outside,
                _mm256_or_si256(below, _mm256_cmpgt_epi64(magnitude, high)));
        }
        if (_mm256_movemask_epi8(outside)) return 0;

        // Both scales are powers of two. The bounds keep nonzero scales
        // normal and quotients below 2^53, so their integer adjustment is exact.
        const auto scale = _mm256_set1_pd(1.0 / divisor);
        const auto divisor_vector = _mm256_set1_pd(divisor);
        const auto signed_zero = _mm256_set1_pd(std::copysign(0.0, divisor));
        for (Py_ssize_t i = 0; i < end; i += 4) {
            const auto value = _mm256_loadu_pd(source + i);
            const auto whole = _mm256_round_pd(_mm256_mul_pd(value, scale),
                                                _MM_FROUND_TO_NEG_INF | _MM_FROUND_NO_EXC);
            _mm256_storeu_pd(quotient + i, whole);
            if (remainder) {
                const auto rest = _mm256_sub_pd(value, _mm256_mul_pd(whole, divisor_vector));
                const auto is_zero = _mm256_cmp_pd(rest, _mm256_setzero_pd(), _CMP_EQ_OQ);
                _mm256_storeu_pd(remainder + i, _mm256_blendv_pd(rest, signed_zero, is_zero));
            }
        }
        return end;
    }
    #endif

    static Py_ssize_t nvarray_divmod_binary_scale(const double *source, double divisor,
                                                double *quotient, double *remainder,
                                                Py_ssize_t size) noexcept {
    #if NVARRAY_X64_LIBMVEC
        if (size < 24 || !nvarray_avx2_supported() || !nvarray_system_math::default_fp_mode()) return 0;
        uint64_t bits;
        memcpy(&bits, &divisor, sizeof(bits));
        bits &= UINT64_C(0x7fffffffffffffff);
        if ((bits & UINT64_C(0x000fffffffffffff)) ||
            bits < UINT64_C(0x3ef0000000000000) || bits > UINT64_C(0x40f0000000000000)) return 0;
        return nvarray_divmod_binary_scale_avx2(source, divisor, quotient, remainder, size);
    #elif NVARRAY_ARM64_KERNELS || (NVARRAY_MSVC_X64 && NVARRAY_X64_SSE41_ROUND)
    #if NVARRAY_ARM64_KERNELS
        if (size < 32 || !nvarray_arm64_libm::default_mode()) return 0;
    #else
        if (size < 32 || !nvarray_sse41_round_supported() || !nvarray_default_mxcsr()) return 0;
    #endif
        uint64_t divisor_bits;
        memcpy(&divisor_bits, &divisor, sizeof(divisor_bits));
        const uint64_t mag = divisor_bits & UINT64_C(0x7fffffffffffffff);
        if ((mag & UINT64_C(0x000fffffffffffff)) ||
            mag < UINT64_C(0x2ff0000000000000) || mag > UINT64_C(0x4ff0000000000000)) return 0;

        // Keep scaling by the divisor and its reciprocal within the exact, normal range.
        constexpr uint64_t low = UINT64_C(0x1ff0000000000000);
        constexpr uint64_t high = UINT64_C(0x5ff0000000000000);
        const Py_ssize_t end = size & ~static_cast<Py_ssize_t>(1);
    #if NVARRAY_ARM64_KERNELS
        const uint64x2_t minimum = vdupq_n_u64(low);
        const uint64x2_t span = vdupq_n_u64(high - low);
        uint64x2_t outside = vdupq_n_u64(0);
        for (Py_ssize_t i = 0; i < end; i += 2) {
            const auto magnitude = nvarray_arm64_libm::magnitude(vld1q_f64(source + i));
            const auto bad = vcgtq_u64(vsubq_u64(magnitude, minimum), span);
            outside = vorrq_u64(outside, vbicq_u64(bad, vceqzq_u64(magnitude)));
        }
        if (nvarray_arm64_libm::any(outside)) return 0;

    #if NVARRAY_MSVC_ARM64
        // UCRT fmod can set inexact even if the binary remainder is exact.
        // Once that sticky flag is set, the bounded vector loop preserves it.
        if (!fetestexcept(FE_INEXACT)) {
            volatile double probe;
            for (int i = 0; i < 8; ++i) probe = std::fmod(source[i], divisor);
            if (!fetestexcept(FE_INEXACT)) return 0;
        }
    #endif

        const auto scale = vdupq_n_f64(1.0 / divisor);
        const auto divisor_pair = vdupq_n_f64(divisor);
        const auto signed_zero = vdupq_n_f64(std::copysign(0.0, divisor));
    #if NVARRAY_DARWIN_ARM64
        const auto one = vdupq_n_f64(1.0);
    #endif
        for (Py_ssize_t i = 0; i < end; i += 2) {
            const auto value = vld1q_f64(source + i);
            const auto whole = vrndmq_f64(vmulq_f64(value, scale));
    #if NVARRAY_DARWIN_ARM64
            // Apple Clang evaluates the scalar rounding increment before the
            // selection. Match its inexact flag for large integer quotients.
            float64x2_t incremented;
            __asm__ volatile ("fadd %0.2d, %1.2d, %2.2d"
                : "=w"(incremented) : "w"(whole), "w"(one));
    #endif
            vst1q_f64(quotient + i, whole);
            if (remainder) {
                const auto rest = vfmsq_f64(value, whole, divisor_pair);
                vst1q_f64(remainder + i, vbslq_f64(vceqzq_f64(rest), signed_zero, rest));
            }
        }
    #else
        unsigned outside = 0;
        for (Py_ssize_t i = 0; i < end; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t abs_bits = bits & UINT64_C(0x7fffffffffffffff);
            outside |= (abs_bits != 0) & (abs_bits - low > high - low);
        }
        if (outside) return 0;
        // The UCRT remainder can set inexact. Confirm it is already sticky
        // or let the scalar path preserve the library's behavior.
        if (!fetestexcept(FE_INEXACT)) {
            volatile double probe;
            for (int i = 0; i < 8; ++i) probe = std::fmod(source[i], divisor);
            if (!fetestexcept(FE_INEXACT)) return 0;
        }
        const __m128d scale = _mm_set1_pd(1.0 / divisor);
        const __m128d divisor_pair = _mm_set1_pd(divisor);
        const __m128d zero = _mm_setzero_pd();
        const __m128d signed_zero = _mm_set1_pd(std::copysign(0.0, divisor));
        for (Py_ssize_t i = 0; i < end; i += 2) {
            const __m128d value = _mm_loadu_pd(source + i);
            const __m128d whole = _mm_round_pd(_mm_mul_pd(value, scale),
                _MM_FROUND_TO_NEG_INF | _MM_FROUND_NO_EXC);
            _mm_storeu_pd(quotient + i, whole);
            if (remainder) {
                const __m128d rest = _mm_sub_pd(value, _mm_mul_pd(whole, divisor_pair));
                const __m128d is_zero = _mm_cmpeq_pd(rest, zero);
                _mm_storeu_pd(remainder + i,
                    _mm_or_pd(_mm_and_pd(is_zero, signed_zero), _mm_andnot_pd(is_zero, rest)));
            }
        }
    #endif
        return end;
    #else
        return 0;
    #endif
    }

    #if NVARRAY_MSVC_ARM64 || NVARRAY_DARWIN_ARM64 || NVARRAY_AARCH64_GLIBC_239
    template<bool scalar_right, bool bounded = false, bool compute_quotient = true>
    static Py_ssize_t nvarray_divmod_same_sign_impl(const double *left, const double *right,
                                                    double *quotient, double *remainder,
                                                    Py_ssize_t size) noexcept {
        constexpr uint64_t low = UINT64_C(0x2ff0000000000000);
        constexpr uint64_t high = UINT64_C(0x4ff0000000000000);
        const auto minimum = vdupq_n_u64(low);
        const auto span = vdupq_n_u64(high - low);
        double divisor = 0.0;
        if (bounded && scalar_right) {
            uint64_t magnitude;
            memcpy(&magnitude, right, sizeof(magnitude));
            magnitude &= UINT64_C(0x7fffffffffffffff);
            if (magnitude < low || magnitude > high) return 0;
            memcpy(&divisor, &magnitude, sizeof(divisor));
        }
        const auto divisor_pair = vdupq_n_f64(divisor);
        const auto twice = vdupq_n_f64(2.0 * divisor);
        const auto limit = vreinterpretq_u64_f64(vdupq_n_f64(4.0 * divisor));
        const Py_ssize_t end = size & ~static_cast<Py_ssize_t>(1);
        const auto screen = [&](float64x2_t x, float64x2_t y) {
            const auto a = nvarray_arm64_libm::magnitude(x);
            const auto b = nvarray_arm64_libm::magnitude(y);
            const auto bad_x = vbicq_u64(vcgtq_u64(vsubq_u64(a, minimum), span), vceqzq_u64(a));
            const auto bad_y = vcgtq_u64(vsubq_u64(b, minimum), span);
            const auto signs = veorq_u64(vreinterpretq_u64_f64(x), vreinterpretq_u64_f64(y));
            auto invalid = vorrq_u64(vorrq_u64(bad_x, bad_y), vshrq_n_u64(signs, 63));
            if (bounded) {
                // Adding three to a normal exponent multiplies its magnitude by eight.
                const auto bound = scalar_right ? limit :
                    vaddq_u64(b, vdupq_n_u64(UINT64_C(0x0030000000000000)));
                invalid = vorrq_u64(invalid, vcgeq_u64(a, bound));
            }
            return invalid;
        };
        Py_ssize_t prefix_end = end;
        uint64x2_t outside = vdupq_n_u64(0);
        if (bounded && (!scalar_right || NVARRAY_AARCH64_GLIBC_239)) {
            prefix_end = end - std::min<Py_ssize_t>(end, 64);
            for (Py_ssize_t i = prefix_end; i < end; i += 2) {
                const auto y = scalar_right ? vld1q_dup_f64(right) : vld1q_f64(right + i);
                outside = vorrq_u64(outside, screen(vld1q_f64(left + i), y));
            }
            if (nvarray_arm64_libm::any(outside)) return 0;
        }
        for (Py_ssize_t i = 0; i < prefix_end; i += 2) {
            const auto x = vld1q_f64(left + i);
            const auto y = scalar_right ? vld1q_dup_f64(right) : vld1q_f64(right + i);
            outside = vorrq_u64(outside, screen(x, y));
            if ((i & 63) == 62 && nvarray_arm64_libm::any(outside)) return 0;
        }
        if (nvarray_arm64_libm::any(outside)) return 0;

        const auto zero = vdupq_n_f64(0.0);
        const auto one = vdupq_n_f64(1.0);
        const auto half = vdupq_n_f64(0.5);
        const auto sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
        const bool inexact = compute_quotient && bounded && !scalar_right && fetestexcept(FE_INEXACT);
        for (Py_ssize_t i = 0; i < end; i += 2) {
            const auto x = vld1q_f64(left + i);
            const auto y = scalar_right ? vld1q_dup_f64(right) : vld1q_f64(right + i);
            float64x2_t rest;
            if (bounded) {
                // Each selected subtraction is within a factor of two.
                auto magnitude = vabsq_f64(x);
                const auto divisor_abs = scalar_right ? divisor_pair : vabsq_f64(y);
                const auto double_divisor = scalar_right ? twice : vaddq_f64(divisor_abs, divisor_abs);
                if (!scalar_right) {
                    const auto quadruple = vaddq_f64(double_divisor, double_divisor);
                    magnitude = vsubq_f64(magnitude,
                        vbslq_f64(vcgeq_f64(magnitude, quadruple), quadruple, zero));
                }
                const auto even = vsubq_f64(magnitude,
                    vbslq_f64(vcgeq_f64(magnitude, double_divisor), double_divisor, zero));
                const auto unsigned_rest = vsubq_f64(even,
                    vbslq_f64(vcgeq_f64(even, divisor_abs), divisor_abs, zero));
                rest = vreinterpretq_f64_u64(vorrq_u64(vreinterpretq_u64_f64(unsigned_rest),
                    vandq_u64(vreinterpretq_u64_f64(y), sign)));
            } else {
                const double first = std::fmod(vgetq_lane_f64(x, 0), vgetq_lane_f64(y, 0));
                const double second = std::fmod(vgetq_lane_f64(x, 1), vgetq_lane_f64(y, 1));
                rest = vsetq_lane_f64(second, vdupq_n_f64(first), 1);
            }
            if (!compute_quotient) {
                vst1q_f64(remainder + i, rest);
                continue;
            }
            const auto div = vdivq_f64(vsubq_f64(x, rest), y);
            float64x2_t whole;
            if (bounded && !scalar_right) {
                // The exact quotient is in [0, 7]. The two rounded operations
                // above leave it less than half a unit from that integer.
                whole = vrndnq_f64(div);
            } else {
                const auto rounded = vrndmq_f64(div);
                const auto increment = vcgtq_f64(vsubq_f64(div, rounded), half);
                whole = vaddq_f64(rounded, vbslq_f64(increment, one, zero));
            }
            const auto zero_div = vceqzq_f64(div);
            if (inexact) {
                // Same-sign operands yield positive zero. In this range x/y
                // can only raise an inexact flag, which is already sticky.
                whole = vbslq_f64(zero_div, zero, whole);
            } else if (nvarray_arm64_libm::any(zero_div)) {
                // The scalar zero-quotient branch performs x/y even when only its sign is used.
                const auto divided = vdivq_f64(vbslq_f64(zero_div, x, zero), y);
                const auto signed_zero = vreinterpretq_f64_u64(vandq_u64(vreinterpretq_u64_f64(divided), sign));
                whole = vbslq_f64(zero_div, signed_zero, whole);
            }
            vst1q_f64(quotient + i, whole);
            if (remainder) vst1q_f64(remainder + i, rest);
        }
        return end;
    }
    #endif

    #if NVARRAY_X64_LIBMVEC
    __attribute__((target("avx2")))
    static Py_ssize_t nvarray_bounded_array_remainder_avx2(
        const double *left, const double *right, double *target, Py_ssize_t size
    ) noexcept {
        const auto sign = _mm256_set1_epi64x(INT64_MIN);
        const auto zero = _mm256_setzero_si256();
        const auto below = _mm256_set1_epi64x(INT64_C(0x2fefffffffffffff));
        const auto above = _mm256_set1_epi64x(INT64_C(0x4ff0000000000000));
        const auto triple_exponent = _mm256_set1_epi64x(INT64_C(0x0030000000000000));
        const Py_ssize_t end = size & ~static_cast<Py_ssize_t>(3);
        const auto screen = [&](__m256i x, __m256i y) __attribute__((target("avx2"))) {
            const auto a = _mm256_andnot_si256(sign, x);
            const auto b = _mm256_andnot_si256(sign, y);
            const auto low_a = _mm256_andnot_si256(_mm256_cmpeq_epi64(a, zero),
                _mm256_cmpgt_epi64(below, a));
            const auto low_b = _mm256_cmpgt_epi64(below, b);
            const auto high_b = _mm256_cmpgt_epi64(b, above);
            const auto bounded = _mm256_cmpgt_epi64(_mm256_add_epi64(b, triple_exponent), a);
            return _mm256_or_si256(_mm256_xor_si256(x, y),
                _mm256_or_si256(_mm256_or_si256(low_a, low_b),
                    _mm256_or_si256(high_b, _mm256_xor_si256(bounded, _mm256_set1_epi64x(-1)))));
        };
        // Check the final block first so late exceptional lanes still take the scalar path.
        const Py_ssize_t last = end - 64;
        auto outside = zero;
        for (Py_ssize_t i = last; i < end; i += 4)
            outside = _mm256_or_si256(outside, screen(
                _mm256_castpd_si256(_mm256_loadu_pd(left + i)),
                _mm256_castpd_si256(_mm256_loadu_pd(right + i))));
        if (_mm256_movemask_pd(_mm256_castsi256_pd(outside))) return 0;
        for (Py_ssize_t i = 0; i < last; i += 4) {
            outside = _mm256_or_si256(outside, screen(
                _mm256_castpd_si256(_mm256_loadu_pd(left + i)),
                _mm256_castpd_si256(_mm256_loadu_pd(right + i))));
            if ((i & 63) == 60 && _mm256_movemask_pd(_mm256_castsi256_pd(outside))) return 0;
        }
        if (_mm256_movemask_pd(_mm256_castsi256_pd(outside))) return 0;

        for (Py_ssize_t i = 0; i < end; i += 4) {
            auto value = _mm256_andnot_pd(_mm256_castsi256_pd(sign), _mm256_loadu_pd(left + i));
            const auto rhs = _mm256_loadu_pd(right + i);
            const auto divisor = _mm256_andnot_pd(_mm256_castsi256_pd(sign), rhs);
            const auto twice = _mm256_add_pd(divisor, divisor);
            const auto quadruple = _mm256_add_pd(twice, twice);
            // The range proof makes every selected subtraction exact.
            value = _mm256_sub_pd(value,
                _mm256_and_pd(_mm256_cmp_pd(value, quadruple, _CMP_GE_OQ), quadruple));
            value = _mm256_sub_pd(value,
                _mm256_and_pd(_mm256_cmp_pd(value, twice, _CMP_GE_OQ), twice));
            value = _mm256_sub_pd(value,
                _mm256_and_pd(_mm256_cmp_pd(value, divisor, _CMP_GE_OQ), divisor));
            _mm256_storeu_pd(target + i, _mm256_or_pd(value, _mm256_and_pd(rhs, _mm256_castsi256_pd(sign))));
        }
        return end;
    }
    #endif

    static Py_ssize_t nvarray_bounded_array_remainder(const double *left, const double *right,
                                                          double *target, Py_ssize_t size) noexcept {
    #if NVARRAY_DARWIN_ARM64 || NVARRAY_AARCH64_GLIBC_239
        if (size >= 64 && nvarray_arm64_libm::default_mode())
            return nvarray_divmod_same_sign_impl<false, true, false>(left, right, nullptr, target, size);
    #elif NVARRAY_X64_LIBMVEC
        constexpr unsigned control = _MM_MASK_MASK | _MM_ROUND_MASK | 0x8040;
        if (size >= 64 && (_mm_getcsr() & control) == _MM_MASK_MASK && nvarray_avx2_supported())
            return nvarray_bounded_array_remainder_avx2(left, right, target, size);
    #endif
        return 0;
    }

    #if NVARRAY_MSVC_X64 && NVARRAY_X64_SSE2
    template<bool WithRemainder>
    __declspec(noinline)
    static Py_ssize_t nvarray_divmod_small_quotient(const double *source, double divisor,
                                                   double *quotient, double *remainder,
                                                   Py_ssize_t size) noexcept {
        if (size < 64 || !nvarray_default_mxcsr()) return 0;
        constexpr uint64_t minimum = UINT64_C(0x2ff0000000000000);
        constexpr uint64_t maximum = UINT64_C(0x4ff0000000000000);
        uint64_t divisor_bits;
        memcpy(&divisor_bits, &divisor, sizeof(divisor_bits));
        const uint64_t sign = divisor_bits & UINT64_C(0x8000000000000000);
        const uint64_t magnitude = divisor_bits ^ sign;
        if (magnitude < minimum || magnitude > maximum) return 0;
        // Multiplication by four advances the binary64 exponent by two.
        const uint64_t limit = magnitude + UINT64_C(0x0020000000000000);
        const Py_ssize_t end = size & ~static_cast<Py_ssize_t>(1);
        uint64_t first;
        memcpy(&first, source, sizeof(first));
        first ^= sign;
        if (first >= limit || (first && first < minimum)) return 0;
        unsigned outside = 0;
        for (Py_ssize_t i = 0; i < end; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t absolute = bits ^ sign;
            outside |= (absolute >= limit) | ((absolute != 0) & (absolute < minimum));
            if ((i & 63) == 63 && outside) return 0;
        }
        if (outside) return 0;

        // UCRT fmod and the scalar quotient can set inexact. The SIMD loop
        // can omit these operations once the same exception is sticky.
        if (!fetestexcept(FE_INEXACT)) {
            for (int i = 0; i < 8; ++i) {
                const double x = source[i];
                const double rest = std::fmod(x, divisor);
                const double div = (x - rest) / divisor;
                volatile double probe = div == 0.0 ? x / divisor : div;
                (void)probe;
                if (fetestexcept(FE_INEXACT)) break;
            }
            if (!fetestexcept(FE_INEXACT)) return 0;
        }

        double positive;
        memcpy(&positive, &magnitude, sizeof(positive));
        const auto divisor_pair = _mm_set1_pd(positive);
        const auto one = _mm_set1_pd(1.0);
        const auto two = _mm_set1_pd(2.0);
        const auto twice = _mm_set1_pd(2.0 * positive);
        const auto sign_mask = _mm_set1_pd(-0.0);
        const auto remainder_sign = _mm_set1_pd(std::copysign(0.0, divisor));
        for (Py_ssize_t i = 0; i < end; i += 2) {
            // Under the range check, both conditional subtractions are exact.
            const auto x = _mm_andnot_pd(sign_mask, _mm_loadu_pd(source + i));
            const auto upper = _mm_cmpge_pd(x, twice);
            const auto half = _mm_sub_pd(x, _mm_and_pd(upper, twice));
            const auto lower = _mm_cmpge_pd(half, divisor_pair);
            _mm_storeu_pd(quotient + i,
                _mm_add_pd(_mm_and_pd(upper, two), _mm_and_pd(lower, one)));
            if (WithRemainder) {
                const auto rest = _mm_sub_pd(half, _mm_and_pd(lower, divisor_pair));
                _mm_storeu_pd(remainder + i, _mm_or_pd(rest, remainder_sign));
            }
        }
        return end;
    }
    #endif

    static Py_ssize_t nvarray_divmod_same_sign(const double *left, const double *right,
                                               double *quotient, double *remainder,
                                               Py_ssize_t size, bool scalar_right) noexcept {
    #if NVARRAY_MSVC_ARM64
        if (size < 64 || !nvarray_arm64_libm::default_mode()) return 0;
        return scalar_right ? nvarray_divmod_same_sign_impl<true>(left, right, quotient, remainder, size)
                            : nvarray_divmod_same_sign_impl<false>(left, right, quotient, remainder, size);
    #elif NVARRAY_DARWIN_ARM64
        const Py_ssize_t minimum_size = scalar_right && remainder ? 16 : 64;
        if (size < minimum_size || !nvarray_arm64_libm::default_mode()) return 0;
        return scalar_right
            ? nvarray_divmod_same_sign_impl<true, true>(left, right, quotient, remainder, size)
            : nvarray_divmod_same_sign_impl<false, true>(left, right, quotient, remainder, size);
    #elif NVARRAY_AARCH64_GLIBC_239
        if (!scalar_right || size < 24 || !nvarray_arm64_libm::default_mode()) return 0;
        return nvarray_divmod_same_sign_impl<true, true>(left, right, quotient, remainder, size);
    #elif NVARRAY_MSVC_X64 && NVARRAY_X64_SSE2
        if (!scalar_right) return 0;
        if (remainder)
            return nvarray_divmod_small_quotient<true>(left, *right, quotient, remainder, size);
        return nvarray_divmod_small_quotient<false>(left, *right, quotient, nullptr, size);
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_float_division(const double *left, const double *right,
                                             double *quotient, double *remainder,
                                             Py_ssize_t size, bool scalar_right) noexcept {
        const Py_ssize_t done = scalar_right ? nvarray_divmod_binary_scale(left, *right, quotient, remainder, size) : 0;
        if (done) return done;
        return nvarray_divmod_same_sign(left, right, quotient, remainder, size, scalar_right);
    }

    static bool nvarray_vecdot_three_bounded(const double *left, const double *right,
                                             Py_ssize_t rows) noexcept {
    #if NVARRAY_ARM64_KERNELS
        constexpr uint64_t limit = UINT64_C(0x54b249ad2594c37d);
        const auto maximum = vdupq_n_u64(limit);
        const Py_ssize_t size = 3 * rows;
        Py_ssize_t i = 0;
        auto bad = vdupq_n_u64(0);
        for (; i <= size - 2; i += 2) {
            const auto a = nvarray_arm64_libm::magnitude(vld1q_f64(left + i));
            const auto b = nvarray_arm64_libm::magnitude(vld1q_f64(right + i));
            bad = vorrq_u64(bad, vorrq_u64(vcgtq_u64(a, maximum), vcgtq_u64(b, maximum)));
            if ((i & 63) == 62 && nvarray_arm64_libm::any(bad)) return false;
        }
        if (nvarray_arm64_libm::any(bad)) return false;
        if (i < size) {
            uint64_t a, b;
            memcpy(&a, left + i, sizeof(a));
            memcpy(&b, right + i, sizeof(b));
            if ((a & INT64_MAX) > limit || (b & INT64_MAX) > limit) return false;
        }
        return true;
    #elif NVARRAY_X64_SSE2
        static constexpr uint64_t limit = UINT64_C(0x54b249ad2594c37d);
        constexpr int block = 64;
        const auto bounded = [left, right](Py_ssize_t start, Py_ssize_t end) {
            for (Py_ssize_t i = start; i < end; ++i) {
                uint64_t a, b;
                memcpy(&a, left + i, sizeof(a));
                memcpy(&b, right + i, sizeof(b));
                if ((a & INT64_MAX) > limit || (b & INT64_MAX) > limit) return false;
            }
            return true;
        };
        const Py_ssize_t size = 3 * rows;
        Py_ssize_t i = 0;
        for (; i <= size - block; i += block) {
            auto bits = nvarray_or_binary64_block<1, block>(left + i);
            if (left != right) bits |= nvarray_or_binary64_block<1, block>(right + i);
            if ((bits & INT64_MAX) > limit && !bounded(i, i + block)) return false;
        }
        return bounded(i, size);
    #else
        return false;
    #endif
    }

    #if NVARRAY_X64_LIBMVEC || NVARRAY_MSVC_X64
    template<int Step>
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2,no-fma")))
    #endif
    static double nvarray_vecdot_product_tree_avx2(const double *left, const double *right,
                                                  Py_ssize_t size) noexcept {
        if (size > 128) {
            const Py_ssize_t middle = (size / 2) & ~Py_ssize_t(7);
            return nvarray_vecdot_product_tree_avx2<Step>(left, right, middle) +
                   nvarray_vecdot_product_tree_avx2<Step>(left + middle * Step,
                                                           right + middle * Step,
                                                           size - middle);
        }
        auto first = _mm256_setzero_pd(), second = first;
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const Py_ssize_t offset = Step == 1 ? i : -i - 3;
            auto low = _mm256_mul_pd(_mm256_loadu_pd(left + offset),
                                     _mm256_loadu_pd(right + offset));
            auto high = _mm256_mul_pd(_mm256_loadu_pd(left + offset + 4 * Step),
                                      _mm256_loadu_pd(right + offset + 4 * Step));
            if (Step == -1) {
                constexpr int reverse = _MM_SHUFFLE(0, 1, 2, 3);
                low = _mm256_permute4x64_pd(low, reverse);
                high = _mm256_permute4x64_pd(high, reverse);
            }
            first = _mm256_add_pd(first, low);
            second = _mm256_add_pd(second, high);
        }
        alignas(32) double lane[8];
        _mm256_store_pd(lane, first);
        _mm256_store_pd(lane + 4, second);
        double total = ((lane[0] + lane[1]) + (lane[2] + lane[3])) +
                       ((lane[4] + lane[5]) + (lane[6] + lane[7]));
        for (; i < size; ++i) total += left[i * Step] * right[i * Step];
    #if defined(_MSC_VER)
        _mm256_zeroupper();
    #endif
        return total;
    }

    template<int Step>
    static bool nvarray_vecdot_product_tree_x64(const double *left, const double *right,
                                               Py_ssize_t size, double *result) noexcept {
        if (size < 128 || !nvarray_avx2_supported()) return false;
    #if NVARRAY_MSVC_X64
        if (!nvarray_default_mxcsr()) return false;
    #else
        if (!nvarray_system_math::default_fp_mode()) return false;
    #endif
        const unsigned int csr = _mm_getcsr();
        const unsigned int exceptions = _MM_EXCEPT_INVALID | _MM_EXCEPT_OVERFLOW;
        if (csr & exceptions) return false;
        const double total = nvarray_vecdot_product_tree_avx2<Step>(left, right, size);
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        uint64_t bits;
        memcpy(&bits, &total, sizeof(bits));
        if ((bits & exponent) == exponent || (_mm_getcsr() & exceptions)) {
            _mm_setcsr(csr);
            return false;
        }
        *result = total;
        return true;
    }
    #endif

    #if NVARRAY_ARM64_KERNELS
    template<bool Square>
    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((optimize("fp-contract=off")))
    #endif
    static double nvarray_vecdot_product_tree_neon(const double *left, const double *right,
                                                 Py_ssize_t size) noexcept {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        if (size > 128) {
            const Py_ssize_t middle = (size / 2) & ~Py_ssize_t(7);
            return nvarray_vecdot_product_tree_neon<Square>(left, right, middle) +
                   nvarray_vecdot_product_tree_neon<Square>(left + middle, right + middle, size - middle);
        }
        // Match the leaf and merge order of the contiguous sum of rounded products.
        const auto zero = vdupq_n_f64(0.0);
        auto first = zero, second = zero, third = zero, fourth = zero;
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const auto a = vld1q_f64(left + i);
            const auto b = vld1q_f64(left + i + 2);
            const auto c = vld1q_f64(left + i + 4);
            const auto d = vld1q_f64(left + i + 6);
            first = vaddq_f64(first, vmulq_f64(a, Square ? a : vld1q_f64(right + i)));
            second = vaddq_f64(second, vmulq_f64(b, Square ? b : vld1q_f64(right + i + 2)));
            third = vaddq_f64(third, vmulq_f64(c, Square ? c : vld1q_f64(right + i + 4)));
            fourth = vaddq_f64(fourth, vmulq_f64(d, Square ? d : vld1q_f64(right + i + 6)));
        }
        double total = (vaddvq_f64(first) + vaddvq_f64(second)) +
                       (vaddvq_f64(third) + vaddvq_f64(fourth));
        for (; i < size; ++i) total += left[i] * (Square ? left[i] : right[i]);
        return total;
    }
    #endif

    static bool nvarray_vecdot_product_tree(const double *left, const double *right,
                                           Py_ssize_t size, double *result) noexcept {
    #if NVARRAY_X64_LIBMVEC || NVARRAY_MSVC_X64
        return nvarray_vecdot_product_tree_x64<1>(left, right, size, result);
    #elif NVARRAY_ARM64_KERNELS
        if (size < 128 || !nvarray_arm64_libm::default_mode()) return false;
        constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
        // Check for NaNs and infinities at both ends before calculating the tree.
        const auto finite_ends = [size, limit = vdupq_n_u64(exponent)](const double *values) {
            auto outside = vdupq_n_u64(0);
            for (int i = 0; i < 8; i += 2) {
                const auto head = nvarray_arm64_libm::magnitude(vld1q_f64(values + i));
                const auto tail = nvarray_arm64_libm::magnitude(vld1q_f64(values + size - 8 + i));
                outside = vorrq_u64(outside, vorrq_u64(vcgeq_u64(head, limit), vcgeq_u64(tail, limit)));
            }
            return !nvarray_arm64_libm::any(outside);
        };
        if (!finite_ends(left) || (left != right && !finite_ends(right))) return false;
        constexpr uint64_t exceptional = UINT64_C(1) | UINT64_C(4); // FPSR invalid and overflow.
        uint64_t before, after;
    #if NVARRAY_MSVC_ARM64
        before = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(before) :: "memory");
    #endif
        if (before & exceptional) return false;
        const double total = left == right
            ? nvarray_vecdot_product_tree_neon<true>(left, right, size)
            : nvarray_vecdot_product_tree_neon<false>(left, right, size);
        uint64_t bits;
        memcpy(&bits, &total, sizeof(bits));
    #if NVARRAY_MSVC_ARM64
        after = static_cast<uint64_t>(_ReadStatusReg(ARM64_FPSR));
    #else
        __asm__ volatile ("mrs %0, fpsr" : "=r"(after) :: "memory");
    #endif
        if ((bits & exponent) == exponent || (after & exceptional)) {
    #if NVARRAY_MSVC_ARM64
            _WriteStatusReg(ARM64_FPSR, before);
    #else
            __asm__ volatile ("msr fpsr, %0" :: "r"(before) : "memory");
    #endif
            return false;
        }
        *result = total;
        return true;
    #else
        return false;
    #endif
    }

    static bool nvarray_vecdot_product_tree_reversed(const double *left, const double *right,
                                                    Py_ssize_t size, double *result) noexcept {
    #if NVARRAY_MSVC_X64
        return nvarray_vecdot_product_tree_x64<-1>(left, right, size, result);
    #else
        return false;
    #endif
    }

    #if NVARRAY_X64_LIBMVEC || NVARRAY_ARM64_KERNELS
    #if NVARRAY_X64_LIBMVEC
    __attribute__((target("avx2")))
    #endif
    static bool nvarray_float_magnitude_bounded(const double *source, Py_ssize_t size,
                                                 double limit) noexcept {
        int64_t limit_bits;
        memcpy(&limit_bits, &limit, sizeof(limit_bits));
        Py_ssize_t i = 0;
    #if NVARRAY_X64_LIBMVEC
        const auto signless = _mm256_set1_epi64x(INT64_C(0x7fffffffffffffff));
        const auto bound = _mm256_set1_epi64x(limit_bits);
        for (; i <= size - 16; i += 16) {
            auto outside = _mm256_setzero_si256();
            for (int j = 0; j < 4; ++j) {
                const auto bits = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(source + i + 4*j));
                const auto magnitude = _mm256_and_si256(bits, signless);
                outside = _mm256_or_si256(outside, _mm256_cmpgt_epi64(magnitude, bound));
            }
            if (_mm256_movemask_epi8(outside)) return false;
        }
    #else
        const auto bound = vdupq_n_u64(static_cast<uint64_t>(limit_bits));
        if (size >= 8) {
            auto outside = vdupq_n_u64(0);
            for (Py_ssize_t j = size - 8; j < size; j += 2) {
                const auto magnitude = nvarray_arm64_libm::magnitude(vld1q_f64(source + j));
                outside = vorrq_u64(outside, vcgtq_u64(magnitude, bound));
            }
            if (nvarray_arm64_libm::any(outside)) return false;
        }
        for (; i <= size - 8; i += 8) {
            auto outside = vdupq_n_u64(0);
            for (int j = 0; j < 8; j += 2) {
                const auto magnitude = nvarray_arm64_libm::magnitude(vld1q_f64(source + i + j));
                outside = vorrq_u64(outside, vcgtq_u64(magnitude, bound));
            }
            if (nvarray_arm64_libm::any(outside)) return false;
        }
    #endif
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > static_cast<uint64_t>(limit_bits))
                return false;
        }
        return true;
    }
    #endif

    #if NVARRAY_X64_LIBMVEC
    __attribute__((target("avx2")))
    static void nvarray_add_truncate_avx2(const double *source, double scalar,
                                           int64_t *target, Py_ssize_t size) noexcept {
        const auto offset = _mm256_set1_pd(scalar);
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const auto values = _mm256_add_pd(_mm256_loadu_pd(source + i), offset);
            const auto integers = _mm256_cvtepi32_epi64(_mm256_cvttpd_epi32(values));
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i), integers);
        }
        for (; i < size; ++i) target[i] = static_cast<int64_t>(source[i] + scalar);
    }
    #endif

    #if NVARRAY_ARM64_KERNELS
    static void nvarray_add_truncate_neon(const double *source, double scalar,
                                           int64_t *target, Py_ssize_t size) noexcept {
        const auto offset = vdupq_n_f64(scalar);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const auto values = vaddq_f64(vld1q_f64(source + i + j), offset);
                vst1q_s64(target + i + j, vcvtq_s64_f64(values));
            }
        }
        for (; i < size; ++i) target[i] = static_cast<int64_t>(source[i] + scalar);
    }
    #endif

    static bool nvarray_unsafe_add_truncate(const double *source, double scalar,
                                             int64_t *target, Py_ssize_t size) noexcept {
    #if NVARRAY_X64_LIBMVEC
        // With both operands below 2^30, every sum fits a signed 32-bit lane.
        constexpr double bound = 1073741823.0;
        if (size >= 64 && std::fabs(scalar) <= bound && nvarray_avx2_supported() &&
            nvarray_system_math::default_fp_mode() && nvarray_float_magnitude_bounded(source, size, bound)) {
            nvarray_add_truncate_avx2(source, scalar, target, size);
            return true;
        }
    #elif NVARRAY_ARM64_KERNELS
        constexpr double bound = 1e15;
        if (size >= 64 && std::fabs(scalar) <= bound && nvarray_arm64_libm::default_mode() &&
            nvarray_float_magnitude_bounded(source, size, bound)) {
            nvarray_add_truncate_neon(source, scalar, target, size);
            return true;
        }
    #endif
        return false;
    }

    static bool nvarray_norm_squared_tree(const double *source, Py_ssize_t size,
                                           double *result) noexcept {
    #if NVARRAY_X64_LIBMVEC
        if (size >= 128 && nvarray_avx2_supported() && nvarray_system_math::default_fp_mode() &&
            nvarray_float_magnitude_bounded(source, size, 1e150))
            return nvarray_vecdot_product_tree(source, source, size, result);
    #elif NVARRAY_ARM64_KERNELS
        if (size >= 128 && nvarray_arm64_libm::default_mode() &&
            nvarray_float_magnitude_bounded(source, size, 1e150))
            return nvarray_vecdot_product_tree(source, source, size, result);
    #endif
        return false;
    }

    #if (NVARRAY_ARM64_KERNELS || NVARRAY_X64_SSE2) && defined(__GNUC__) && !defined(__clang__)
    __attribute__((optimize("fp-contract=off")))
    #endif
    static Py_ssize_t nvarray_vecdot_three_rows(const double *left, const double *right,
                                               double *target, Py_ssize_t rows) noexcept {
    #if NVARRAY_ARM64_KERNELS
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        if (!nvarray_arm64_libm::default_mode()) return 0;
        const auto zero = vdupq_n_f64(0.0);
        Py_ssize_t i = 0;
        for (; i <= rows - 2; i += 2) {
            const auto a = vld3q_f64(left + 3 * i);
            const auto b = vld3q_f64(right + 3 * i);
            auto total = zero;
            for (int k = 0; k < 3; ++k)
                total = vaddq_f64(total, vmulq_f64(a.val[k], b.val[k]));
            vst1q_f64(target + i, total);
        }
        return i;
    #elif NVARRAY_X64_SSE2
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        if ((_mm_getcsr() & (_MM_MASK_MASK | _MM_ROUND_MASK | UINT32_C(0x8040))) != _MM_MASK_MASK)
            return 0;
        Py_ssize_t i = 0;
        for (; i <= rows - 2; i += 2) {
            const auto *a = left + 3 * i;
            const auto *b = right + 3 * i;
            const auto x = nvarray_unpack_three_columns_sse2(
                _mm_loadu_pd(a), _mm_loadu_pd(a + 2), _mm_loadu_pd(a + 4));
            const auto y = left == right ? x : nvarray_unpack_three_columns_sse2(
                _mm_loadu_pd(b), _mm_loadu_pd(b + 2), _mm_loadu_pd(b + 4));
            auto total = _mm_setzero_pd();
            for (int k = 0; k < 3; ++k)
                total = _mm_add_pd(total, _mm_mul_pd(x.values[k], y.values[k]));
            _mm_storeu_pd(target + i, total);
        }
        return i;
    #else
        return 0;
    #endif
    }

    static bool nvarray_ptp_three_rows(const double *source, double *target,
                                       Py_ssize_t rows) noexcept {
    #if NVARRAY_ARM64_KERNELS
        if (!nvarray_arm64_libm::default_mode()) return false;
        // Bounded finite inputs cannot produce an invalid or overflowing subtraction.
        // Verify the entire source before writing a reusable output.
        constexpr uint64_t limit = UINT64_C(0x7fdfffffffffffff);
        const uint64x2_t maximum = vdupq_n_u64(limit);
        uint64x2_t outside = vdupq_n_u64(0);
        const Py_ssize_t size = rows * 3;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            const auto magnitude = nvarray_arm64_libm::magnitude(vld1q_f64(source + i));
            outside = vorrq_u64(outside, vcgtq_u64(magnitude, maximum));
        }
        if (nvarray_arm64_libm::any(outside)) return false;
        if (i < size) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > limit) return false;
        }
        for (i = 0; i <= rows - 2; i += 2) {
            const auto values = vld3q_f64(source + i * 3);
            const auto low = vminq_f64(vminq_f64(values.val[0], values.val[1]), values.val[2]);
            const auto high = vmaxq_f64(vmaxq_f64(values.val[0], values.val[1]), values.val[2]);
            vst1q_f64(target + i, vsubq_f64(high, low));
        }
        if (i < rows) {
            const double *row = source + i * 3;
            target[i] = std::max(std::max(row[0], row[1]), row[2]) -
                        std::min(std::min(row[0], row[1]), row[2]);
        }
        return true;
    #elif NVARRAY_IEEE_BINARY64
        if (fegetround() != FE_TONEAREST) return false;
    #if defined(__GLIBC__)
        if (fegetexcept() & FE_INEXACT) return false;
    #endif
        constexpr uint64_t signless = UINT64_C(0x7fffffffffffffff);
        constexpr uint64_t largest = UINT64_C(0x7fdfffffffffffff);
        // Keep tiny differences and exceptional inputs on the regular path.
        constexpr uint64_t smallest = UINT64_C(0x0360000000000000); // 2^-969
        unsigned outside = 0;
        for (Py_ssize_t i = 0; i < rows * 3; ++i) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            const uint64_t magnitude = bits & signless;
            outside |= magnitude > largest || (magnitude && magnitude < smallest);
        }
        if (outside) return false;
        for (Py_ssize_t i = 0; i < rows; ++i) {
            const double *row = source + i * 3;
            const double high = std::max(std::max(row[0], row[1]), row[2]);
            const double low = std::min(std::min(row[0], row[1]), row[2]);
            target[i] = high - low;
        }
        return true;
    #else
        return false;
    #endif
    }

    #if NVARRAY_ARM64_KERNELS
    template<bool float_rows, bool reversed>
    static void nvarray_mixed_ge_three_impl(const double *floats, const int64_t *integers,
                                            unsigned char *target, Py_ssize_t rows,
                                            Py_ssize_t bound_step, Py_ssize_t out_row,
                                            Py_ssize_t out_col) noexcept {
        constexpr int row_step = reversed ? -3 : 3;
        constexpr int first_lane = reversed ? 1 : 0;
        float64x2_t bounds[3];
        for (int j = 0; j < 3; ++j)
            bounds[j] = vdupq_n_f64(float_rows ? static_cast<double>(integers[j * bound_step])
                                               : floats[j * bound_step]);
        Py_ssize_t i = 0;
        for (; i <= rows - 2; i += 2) {
            const Py_ssize_t offset = i * row_step - (reversed ? 5 : 0);
            float64x2_t values[3];
            if (float_rows) {
                const auto lanes = vld3q_f64(floats + offset);
                for (int j = 0; j < 3; ++j) values[j] = lanes.val[reversed ? 2 - j : j];
            } else {
                const auto lanes = vld3q_s64(integers + offset);
                for (int j = 0; j < 3; ++j)
                    values[j] = vcvtq_f64_s64(lanes.val[reversed ? 2 - j : j]);
            }
            for (int j = 0; j < 3; ++j) {
                const auto mask = float_rows ? vcgeq_f64(values[j], bounds[j])
                                              : vcgeq_f64(bounds[j], values[j]);
                target[i * out_row + j * out_col] = vgetq_lane_u64(mask, first_lane) & 1;
                target[(i + 1) * out_row + j * out_col] = vgetq_lane_u64(mask, 1 - first_lane) & 1;
            }
        }
        if (i < rows) {
            for (int j = 0; j < 3; ++j) {
                const Py_ssize_t offset = i * row_step + (reversed ? -j : j);
                const double bound = vgetq_lane_f64(bounds[j], 0);
                target[i * out_row + j * out_col] = float_rows ? floats[offset] >= bound
                    : bound >= static_cast<double>(integers[offset]);
            }
        }
    }
    #endif

    template <int op, typename Left, typename Right>
    static void nvarray_mixed_three_row_loop(const Left *left, const Right *right, void *output,
                                             Py_ssize_t rows, Py_ssize_t left_step,
                                             Py_ssize_t right_step, Py_ssize_t out_row,
                                             Py_ssize_t out_col) noexcept {
        using Output = typename std::conditional<(op <= 3), double, unsigned char>::type;
        auto *target = static_cast<Output *>(output);
        for (Py_ssize_t row = 0; row < rows; ++row) {
            for (int column = 0; column < 3; ++column) {
                const double a = static_cast<double>(left[(row * 3 + column) * left_step]);
                const double b = static_cast<double>(right[column * right_step]);
                auto &value = target[row * out_row + column * out_col];
                if (op == 0) value = a + b;
                else if (op == 1) value = a - b;
                else if (op == 2) value = a * b;
                else if (op == 3) value = a / b;
                else if (op == 8) value = a < b;
                else if (op == 9) value = a <= b;
                else if (op == 10) value = a == b;
                else if (op == 11) value = a != b;
                else if (op == 12) value = a > b;
                else value = a >= b;
            }
        }
    }

    template <typename Left, typename Right>
    static void nvarray_mixed_three_rows(const Left *left, const Right *right, void *output,
                                        Py_ssize_t rows, Py_ssize_t left_step,
                                        Py_ssize_t right_step, Py_ssize_t out_row,
                                        Py_ssize_t out_col, int op) noexcept {
    #define NVARRAY_MIXED_ROW_CASE(operation) case operation: \
        nvarray_mixed_three_row_loop<operation>(left, right, output, rows, left_step, right_step, out_row, out_col); \
        break
        switch (op) {
            NVARRAY_MIXED_ROW_CASE(0);
            NVARRAY_MIXED_ROW_CASE(1);
            NVARRAY_MIXED_ROW_CASE(2);
            NVARRAY_MIXED_ROW_CASE(3);
            NVARRAY_MIXED_ROW_CASE(8);
            NVARRAY_MIXED_ROW_CASE(9);
            NVARRAY_MIXED_ROW_CASE(10);
            NVARRAY_MIXED_ROW_CASE(11);
            NVARRAY_MIXED_ROW_CASE(12);
            NVARRAY_MIXED_ROW_CASE(13);
        }
    #undef NVARRAY_MIXED_ROW_CASE
    }

    static bool nvarray_mixed_ge_three_rows(const double *floats, const int64_t *integers,
                                            unsigned char *target, Py_ssize_t rows,
                                            Py_ssize_t bound_step, Py_ssize_t out_row,
                                            Py_ssize_t out_col, bool float_rows, bool reversed) noexcept {
    #if NVARRAY_ARM64_KERNELS
        if (!nvarray_arm64_libm::default_mode()) return false;
        const Py_ssize_t size = float_rows ? rows * 3 : 3;
        const Py_ssize_t step = float_rows ? 1 : bound_step;
        const double *data = float_rows && reversed ? floats - (size - 1) : floats;
        Py_ssize_t i = float_rows ? nvarray_contains_nan_neon(data, size) : 0;
        if (i < 0) return false;
        for (; i < size; ++i) {
            uint64_t bits;
            memcpy(&bits, data + i * step, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return false;
        }
        if (float_rows) {
            if (reversed) nvarray_mixed_ge_three_impl<true, true>(floats, integers, target, rows, bound_step, out_row, out_col);
            else nvarray_mixed_ge_three_impl<true, false>(floats, integers, target, rows, bound_step, out_row, out_col);
        } else {
            if (reversed) nvarray_mixed_ge_three_impl<false, true>(floats, integers, target, rows, bound_step, out_row, out_col);
            else nvarray_mixed_ge_three_impl<false, false>(floats, integers, target, rows, bound_step, out_row, out_col);
        }
        return true;
    #else
        return false;
    #endif
    }
    """
    Py_ssize_t nvarray_float_division(
        const double *left,
        const double *right,
        double *quotient,
        double *remainder,
        Py_ssize_t size,
        bint scalar_right,
    ) noexcept
    Py_ssize_t nvarray_bounded_array_remainder(
        const double *left, const double *right, double *target, Py_ssize_t size
    ) noexcept
    bint nvarray_vecdot_three_bounded(
        const double *left, const double *right, Py_ssize_t rows
    ) noexcept
    bint nvarray_vecdot_product_tree(
        const double *left, const double *right, Py_ssize_t size, double *result
    ) noexcept
    bint nvarray_vecdot_product_tree_reversed(
        const double *left, const double *right, Py_ssize_t size, double *result
    ) noexcept
    bint nvarray_unsafe_add_truncate(
        const double *source,
        double scalar,
        int64_t *target,
        Py_ssize_t size,
    ) noexcept
    bint nvarray_norm_squared_tree(
        const double *source,
        Py_ssize_t size,
        double *result,
    ) noexcept
    Py_ssize_t nvarray_vecdot_three_rows(
        const double *left, const double *right, double *target, Py_ssize_t rows
    ) noexcept
    bint nvarray_ptp_three_rows(
        const double *source, double *target, Py_ssize_t rows
    ) noexcept
    bint nvarray_mixed_ge_three_rows(
        const double *floats,
        const int64_t *integers,
        unsigned char *target,
        Py_ssize_t rows,
        Py_ssize_t bound_step,
        Py_ssize_t out_row,
        Py_ssize_t out_col,
        bint float_rows,
        bint reversed,
    ) noexcept
    void nvarray_mixed_three_rows(
        const double *left,
        const int64_t *right,
        void *output,
        Py_ssize_t rows,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t out_row,
        Py_ssize_t out_col,
        int op,
    ) noexcept
    void nvarray_mixed_three_rows(
        const int64_t *left,
        const double *right,
        void *output,
        Py_ssize_t rows,
        Py_ssize_t left_step,
        Py_ssize_t right_step,
        Py_ssize_t out_row,
        Py_ssize_t out_col,
        int op,
    ) noexcept


cdef extern from *:
    """
    static Py_ssize_t nvarray_forward_scalar_shift(const int64_t *source, int64_t *target,
                                                      Py_ssize_t size, int64_t count, int op) noexcept {
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (op == 16 && (count < 0 || count >= 64)) {
            memset(target, 0, size * sizeof(*target));
            return size;
        }
        const int64_t shift = op == 16 ? count : (count < 0 || count >= 63 ? -63 : -count);
        const int64x2_t shifts = vdupq_n_s64(shift);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            const int64x2_t a = vld1q_s64(source + i);
            const int64x2_t b = vld1q_s64(source + i + 2);
            const int64x2_t c = vld1q_s64(source + i + 4);
            const int64x2_t d = vld1q_s64(source + i + 6);
            vst1q_s64(target + i, vshlq_s64(a, shifts));
            vst1q_s64(target + i + 2, vshlq_s64(b, shifts));
            vst1q_s64(target + i + 4, vshlq_s64(c, shifts));
            vst1q_s64(target + i + 6, vshlq_s64(d, shifts));
        }
        return i;
    #elif NVARRAY_X64_SSE2
        Py_ssize_t i = 0;
        if (op == 16) {
            const __m128i shift = _mm_cvtsi64_si128(count < 0 || count >= 64 ? 64 : count);
            for (; i <= size - 2; i += 2) {
                const __m128i value = _mm_loadu_si128(reinterpret_cast<const __m128i *>(source + i));
                _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i), _mm_sll_epi64(value, shift));
            }
        } else {
            const int64_t amount = count < 0 || count >= 63 ? 63 : count;
            const __m128i shift = _mm_cvtsi64_si128(amount);
            const __m128i extension = _mm_sll_epi64(_mm_set1_epi32(-1),
                                                   _mm_cvtsi64_si128(64 - amount));
            for (; i <= size - 2; i += 2) {
                const __m128i value = _mm_loadu_si128(reinterpret_cast<const __m128i *>(source + i));
                const __m128i sign = _mm_shuffle_epi32(_mm_srai_epi32(value, 31), _MM_SHUFFLE(3, 3, 1, 1));
                const __m128i shifted = _mm_or_si128(_mm_srl_epi64(value, shift),
                                                   _mm_and_si128(sign, extension));
                _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i), shifted);
            }
        }
        return i;
    #else
        return 0;
    #endif
    }
    """
    Py_ssize_t nvarray_forward_scalar_shift(
        const int64_t *source, int64_t *target, Py_ssize_t size, int64_t count, int op
    ) noexcept


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
    template<int Step>
    static inline void nvarray_invert_arm64_pair(const int64_t *source, int64_t *target,
                                               Py_ssize_t i) noexcept {
        int64x2_t pair = vld1q_s64(Step == 1 ? source + i : source - i - 1);
        if (Step == -1) pair = vextq_s64(pair, pair, 1);
        const uint32x4_t inverted = vmvnq_u32(vreinterpretq_u32_s64(pair));
        vst1q_s64(target + i, vreinterpretq_s64_u32(inverted));
    }

    template<int Step>
    static Py_ssize_t nvarray_invert_arm64(const int64_t *source, int64_t *target,
                                          Py_ssize_t size) noexcept {
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            // MSVC stores the grouped vectors on the stack and reloads each one twice.
            if (Step == 1 && !NVARRAY_MSVC_ARM64) {
                int64x2_t values[8];
                for (int j = 0; j < 8; ++j) values[j] = vld1q_s64(source + i + 2*j);
                for (auto &pair : values)
                    pair = vreinterpretq_s64_u32(vmvnq_u32(vreinterpretq_u32_s64(pair)));
                for (int j = 0; j < 8; ++j) vst1q_s64(target + i + 2*j, values[j]);
            } else {
                nvarray_invert_arm64_pair<Step>(source, target, i);
                nvarray_invert_arm64_pair<Step>(source, target, i + 2);
                nvarray_invert_arm64_pair<Step>(source, target, i + 4);
                nvarray_invert_arm64_pair<Step>(source, target, i + 6);
                nvarray_invert_arm64_pair<Step>(source, target, i + 8);
                nvarray_invert_arm64_pair<Step>(source, target, i + 10);
                nvarray_invert_arm64_pair<Step>(source, target, i + 12);
                nvarray_invert_arm64_pair<Step>(source, target, i + 14);
            }
        }
        for (; size - i >= 8; i += 8) {
            nvarray_invert_arm64_pair<Step>(source, target, i);
            nvarray_invert_arm64_pair<Step>(source, target, i + 2);
            nvarray_invert_arm64_pair<Step>(source, target, i + 4);
            nvarray_invert_arm64_pair<Step>(source, target, i + 6);
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_SSE2
    template<int Step>
    static Py_ssize_t nvarray_invert_sse2(const int64_t *source, int64_t *target,
                                         Py_ssize_t size) noexcept {
        const auto ones = _mm_set1_epi32(-1);
        Py_ssize_t i = 0;
        for (; size - i >= 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const auto *p = source + (Step == 1 ? i + j : -i - j - 1);
                auto values = _mm_loadu_si128(reinterpret_cast<const __m128i *>(p));
                if (Step == -1) values = _mm_shuffle_epi32(values, _MM_SHUFFLE(1, 0, 3, 2));
                _mm_storeu_si128(reinterpret_cast<__m128i *>(target + i + j),
                                 _mm_xor_si128(values, ones));
            }
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT && !defined(_MSC_VER)
    __attribute__((target("avx2")))
    static Py_ssize_t nvarray_int64_absolute_avx2(const int64_t *source, int64_t *target,
                                                 Py_ssize_t size) noexcept {
        const auto zero = _mm256_setzero_si256();
        Py_ssize_t i = 0;
        for (; i <= size - 4; i += 4) {
            const auto value = _mm256_loadu_si256(reinterpret_cast<const __m256i *>(source + i));
            const auto sign = _mm256_cmpgt_epi64(zero, value);
            const auto magnitude = _mm256_sub_epi64(_mm256_xor_si256(value, sign), sign);
            _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i), magnitude);
        }
        return i;
    }
    #endif

    #if NVARRAY_X64_VARIABLE_SHIFT
    #if defined(_MSC_VER)
    __declspec(noinline)
    #else
    __attribute__((target("avx2")))
    #endif
    static Py_ssize_t nvarray_invert_avx2(const int64_t *source, int64_t *target,
                                         Py_ssize_t size) noexcept {
        const auto ones = _mm256_set1_epi64x(-1);
        Py_ssize_t i = 0;
        for (; size - i >= 16; i += 16) {
            for (int lane = 0; lane < 16; lane += 4) {
                const auto values = _mm256_loadu_si256(
                    reinterpret_cast<const __m256i *>(source + i + lane));
                _mm256_storeu_si256(reinterpret_cast<__m256i *>(target + i + lane),
                                    _mm256_xor_si256(values, ones));
            }
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_integer_unary(const int64_t *source, int64_t *target,
                                            Py_ssize_t size, int op, int step) noexcept {
    #if !NVARRAY_ARM_NEON
        if (op == 0) {
            for (Py_ssize_t i = 0; i < size; ++i)
                target[i] = static_cast<int64_t>(-static_cast<uint64_t>(source[i]));
            return size;
        }
    #endif
    #if NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64
        if (op == 2)
            return step == 1 ? nvarray_invert_arm64<1>(source, target, size)
                             : nvarray_invert_arm64<-1>(source, target, size);
        Py_ssize_t i = 0;
    #if NVARRAY_ARM_NEON
        if (op == 0) {
            for (; i <= size - 8; i += 8)
                for (int j = 0; j < 8; j += 2)
                    vst1q_s64(target + i + j, vnegq_s64(vld1q_s64(source + i + j)));
            return i;
        }
    #endif
        if (op == 1) {
    #if NVARRAY_MSVC_ARM64
            for (; size - i >= 8; i += 8) {
                const auto a = vld1q_s64(source + i);
                const auto b = vld1q_s64(source + i + 2);
                const auto c = vld1q_s64(source + i + 4);
                const auto d = vld1q_s64(source + i + 6);
                const auto magnitude_a = vabsq_s64(a);
                const auto magnitude_b = vabsq_s64(b);
                const auto magnitude_c = vabsq_s64(c);
                const auto magnitude_d = vabsq_s64(d);
                vst1q_s64(target + i, magnitude_a);
                vst1q_s64(target + i + 2, magnitude_b);
                vst1q_s64(target + i + 4, magnitude_c);
                vst1q_s64(target + i + 6, magnitude_d);
            }
            for (; size - i >= 2; i += 2) {
                const auto values = vld1q_s64(source + i);
                const auto magnitude = vabsq_s64(values);
                vst1q_s64(target + i, magnitude);
            }
    #else
            for (; i <= size - 8; i += 8)
                for (int j = 0; j < 8; j += 2)
                    vst1q_s64(target + i + j, vabsq_s64(vld1q_s64(source + i + j)));
    #endif
        }
        return i;
    #else
    #if NVARRAY_X64_VARIABLE_SHIFT && !defined(_MSC_VER)
        if (op == 1 && size >= 32 && nvarray_avx2_supported())
            return nvarray_int64_absolute_avx2(source, target, size);
    #endif
    #if NVARRAY_X64_VARIABLE_SHIFT
        if (op == 2 && step == 1 && size >= 128 && nvarray_avx2_supported())
            return nvarray_invert_avx2(source, target, size);
    #endif
    #if NVARRAY_X64_SSE2
        if (op == 2)
            return step == 1 ? nvarray_invert_sse2<1>(source, target, size)
                             : nvarray_invert_sse2<-1>(source, target, size);
    #endif
        return 0;
    #endif
    }
    """
    Py_ssize_t nvarray_integer_unary(
        const int64_t *source, int64_t *target, Py_ssize_t size, int op, int step
    ) noexcept


cdef extern from *:
    """
    #if NVARRAY_ARM_NEON
    template<bool negate>
    static Py_ssize_t nvarray_float_sign_neon(const double *source, double *target,
                                              Py_ssize_t size) noexcept {
        const auto mask = vdupq_n_u64(negate ? UINT64_C(0x8000000000000000)
                                             : UINT64_C(0x7fffffffffffffff));
        const auto transform = [mask](float64x2_t values) {
            const auto bits = vreinterpretq_u64_f64(values);
            return vreinterpretq_f64_u64(negate ? veorq_u64(bits, mask) : vandq_u64(bits, mask));
        };
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            float64x2_t values[8];
            for (int j = 0; j < 8; ++j) values[j] = vld1q_f64(source + i + 2*j);
            for (auto &pair : values) pair = transform(pair);
            for (int j = 0; j < 8; ++j) vst1q_f64(target + i + 2*j, values[j]);
        }
        if (i <= size - 8) {
            for (int j = 0; j < 8; j += 2)
                vst1q_f64(target + i + j, transform(vld1q_f64(source + i + j)));
            i += 8;
        }
        return i;
    }
    #endif

    static Py_ssize_t nvarray_float_sign_unary(const double *source, double *target,
                                               Py_ssize_t size, int op) noexcept {
    #if NVARRAY_ARM_NEON
        if (op == 0) return nvarray_float_sign_neon<true>(source, target, size);
        if (op == 1) return nvarray_float_sign_neon<false>(source, target, size);
    #endif
        return 0;
    }
    """
    Py_ssize_t nvarray_float_sign_unary(
        const double *source, double *target, Py_ssize_t size, int op
    ) noexcept

#pragma once

#include <Python.h>
#include <algorithm>
#include <cstdint>
#include <random>
#include "platform.h"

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


void nvarray_random_real(nvarray_random_engine& engine, double *out,
                                Py_ssize_t count, double low, double high);

void nvarray_random_int(nvarray_random_engine& engine, int64_t *out,
                               Py_ssize_t count, int64_t low, int64_t high);

void nvarray_random_bool(nvarray_random_engine& engine, unsigned char *out,
                                Py_ssize_t count, int64_t low, int64_t high);

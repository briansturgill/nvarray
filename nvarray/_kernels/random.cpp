#include "random.h"

#include <cmath>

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

void nvarray_random_real(nvarray_random_engine& engine, double *out,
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
void nvarray_random_int(nvarray_random_engine& engine, int64_t *out,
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
void nvarray_random_bool(nvarray_random_engine& engine, unsigned char *out,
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

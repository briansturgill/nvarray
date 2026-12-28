// Random numbers.
#if defined(__GNUC__) && !defined(__clang__)
#pragma GCC optimize("O3")
#endif
#include "random.h"

namespace {

constexpr int middle = 397;

// The new word from an old one, its neighbor, and one from the middle.
inline uint32_t twist(uint32_t word, uint32_t neighbor, uint32_t other) {
    const uint32_t joined = (word & 0x80000000u) | (neighbor & 0x7fffffffu);
    return other ^ (joined >> 1) ^ ((0u - (joined & 1u)) & 0x9908b0dfu);
}

// Below `width`, which is not zero, from the high half of draw * width. Draws that would
// make some values more likely than others are left out.
inline uint32_t below(nvarray_random_engine &engine, uint32_t width, uint32_t threshold) {
    uint64_t product;
    do {
        product = uint64_t(engine.next()) * width;
    } while (uint32_t(product) < threshold);
    return uint32_t(product >> 32);
}

void whole_numbers(nvarray_random_engine &engine, int64_t *out, Py_ssize_t count, int64_t low, int64_t high) {
    const uint64_t span = uint64_t(high) - uint64_t(low), base = uint64_t(low);
    if (span < UINT32_MAX) {
        const uint32_t width = uint32_t(span) + 1, threshold = (0u - width) % width;
        for (Py_ssize_t i = 0; i < count; ++i) out[i] = int64_t(base + below(engine, width, threshold));
        return;
    }
    // Two draws, the first for the upper half.
    const uint32_t upper = uint32_t(span >> 32), width = upper + 1;
    const uint32_t threshold = width ? (0u - width) % width : 0;
    for (Py_ssize_t i = 0; i < count; ++i) {
        uint64_t value;
        do {
            value = 0;
            if (upper) value = uint64_t(width ? below(engine, width, threshold) : engine.next()) << 32;
            value |= engine.next();
        } while (value > span);
        out[i] = int64_t(base + value);
    }
}

}  // namespace

void nvarray_random_engine::refill() noexcept {
    if (fresh) {
        state[0] = start;
        for (int i = 1; i < size; ++i)
            state[i] = 1812433253u * (state[i - 1] ^ (state[i - 1] >> 30)) + uint32_t(i);
        fresh = false;
    }
    constexpr int wrap = size - middle;
    // Each loop reads only words that are old or long finished, so it can use vectors.
    for (int i = 0; i < wrap; ++i) state[i] = twist(state[i], state[i + 1], state[i + middle]);
    for (int i = wrap; i < size - 1; ++i) state[i] = twist(state[i], state[i + 1], state[i - wrap]);
    state[size - 1] = twist(state[size - 1], state[0], state[middle - 1]);
    for (int i = 0; i < size; ++i) {
        uint32_t word = state[i];
        word ^= word >> 11;
        word ^= (word << 7) & 0x9d2c5680u;
        word ^= (word << 15) & 0xefc60000u;
        draws[i] = word ^ (word >> 18);
    }
    index = 0;
}

void nvarray_random_real(nvarray_random_engine &engine, double *out, Py_ssize_t count,
                         double low, double high) noexcept {
    // 64 random bits as a fraction, the first draw in the lower half.
    const auto between = [=](double lower, double upper) {
        const double unit = (lower + upper * 0x1p32) * 0x1p-64, last = 0x1.fffffffffffffp-1;
        return (unit < last ? unit : last) * (high - low) + low;
    };
    constexpr int block = 64;
    double drawn[block];
    for (Py_ssize_t i = 0; i < count;) {
        const uint32_t *draws = count - i < block / 2 ? nullptr : engine.next(block);
        if (!draws) {
            const double lower = engine.next(), upper = engine.next();
            out[i++] = between(lower, upper);
            continue;
        }
        // Processors turn signed numbers into doubles quicker.
        for (int j = 0; j < block; ++j) drawn[j] = double(int32_t(draws[j] ^ 0x80000000u)) + 0x1p31;
        for (int j = 0; j < block / 2; ++j) out[i + j] = between(drawn[2 * j], drawn[2 * j + 1]);
        i += block / 2;
    }
}

void nvarray_random_int(nvarray_random_engine &engine, int64_t *out, Py_ssize_t count,
                        int64_t low, int64_t high) noexcept {
    whole_numbers(engine, out, count, low, high);
}

void nvarray_random_bool(nvarray_random_engine &engine, unsigned char *out, Py_ssize_t count,
                         int64_t low, int64_t high) noexcept {
    // A byte may be a part of anything, so writing one makes the compiler look up the
    // engine again. Whole blocks avoid that.
    int64_t values[256];
    for (Py_ssize_t start = 0; start < count; start += 256) {
        const Py_ssize_t part = count - start < 256 ? count - start : 256;
        whole_numbers(engine, values, part, low, high);
        for (Py_ssize_t i = 0; i < part; ++i) out[start + i] = values[i] != 0;
    }
}

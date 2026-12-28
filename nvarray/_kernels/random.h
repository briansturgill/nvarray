#pragma once

#include <Python.h>
#include <cstdint>

// The Mersenne Twister, MT19937, with a whole block of draws made at once. The same seed
// gives the same numbers on every platform.
class nvarray_random_engine {
    static constexpr int size = 624;
    uint32_t state[size], draws[size];
    int index = size;
    uint32_t start = 5489;
    bool fresh = true;

    void refill() noexcept;

public:
    // The state is worked out from the seed when the first number is asked for.
    void seed(uint32_t value) noexcept { start = value, fresh = true, index = size; }
    uint32_t next() noexcept {
        if (index == size) refill();
        return draws[index++];
    }
    // The next `count` together, or nothing if there are not as many left.
    const uint32_t *next(int count) noexcept {
        if (size - index < count) return nullptr;
        index += count;
        return draws + index - count;
    }
};

// From low up to high. Rounding can give `high` itself.
void nvarray_random_real(nvarray_random_engine &engine, double *out, Py_ssize_t count,
                         double low, double high) noexcept;

// From low to high, both included. Every value is equally likely.
void nvarray_random_int(nvarray_random_engine &engine, int64_t *out, Py_ssize_t count,
                        int64_t low, int64_t high) noexcept;
void nvarray_random_bool(nvarray_random_engine &engine, unsigned char *out, Py_ssize_t count,
                         int64_t low, int64_t high) noexcept;

// Floor division, remainder and integer power on two inputs.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "calculate.h"
#include "pairs.h"

#include <cmath>
#include <cstring>
#include <type_traits>

namespace {

using uint = uint64_t;

// Adding this rounds |x| < 2**51 to a whole number, held in the low bits.
constexpr double whole = 6755399441055744.0;
[[maybe_unused]] constexpr uint whole_bits = UINT64_C(0x4338000000000000);

// These loops divide once and then correct the answer, which is exact inside the
// limits below and a vector operation everywhere. misfit() sets the top bit for
// a pair outside them, and that pair alone takes the exact route.
//
// MSVC makes no vector of a loop that has both doubles and their bits in it. So a
// loop here has one or the other, and a batch crosses between them in memory.
PAIRS_INLINE uint misfit(uint x, uint y) {
    // x is zero or 2**-960 to 2**990, y is 2**-900 to 2**990, |x / y| < 2**50.
    constexpr uint one = UINT64_C(1) << 52;
    const uint a = x & (UINT64_MAX >> 1), b = y & (UINT64_MAX >> 1);
    return ((a - 63 * one) & ~(a - 1)) | (2013 * one - a) | (b - 123 * one) | (2013 * one - b) |
           (b + 50 * one - a);
}

[[maybe_unused]] PAIRS_INLINE uint too_big(uint x) {
    constexpr uint limit = UINT64_C(1) << 50;
    return (x + limit) | (limit - x);
}

// All ones where the top bit is set, or else 0. Not 0 - (x >> 63), which GCC 11
// makes into a shift AVX2 lacks.
PAIRS_INLINE uint spread_top(uint x) { return ((x >> 63) ^ 1) - 1; }

PAIRS_INLINE double product_rest(double x, double q, double y) {
    // x - q * y without rounding. |q * y| is close to |x|, so it is exact.
#if defined(__aarch64__)
    return std::fma(-q, y, x);
#else
    constexpr double split = 134217729.0;
    const double p = q * y, cq = split * q, cy = split * y;
    const double qh = cq - (cq - q), yh = cy - (cy - y), ql = q - qh, yl = y - yh;
    return (x - p) - (((qh * yh - p) + qh * yl + ql * yh) + ql * yl);
#endif
}

// Integer errors are reported the way float ones are, through the float state.
inline void raise_divide() { volatile double zero = 0.0, x = 1.0 / zero; (void)x; }
inline void raise_overflow() { volatile double big = 1e308, x = big * big; (void)x; }

// The answer when there is no remainder: x is infinite or y is zero. NumPy leaves
// this to the platform's fmod(), which warns on some and not on others. The one in
// glibc also leaves an x87 flag behind, so there the warning is raised here. So it
// is on Windows, where fmod() takes 15 ns and gives a NaN of the other sign.
inline double undefined(double x, double y) {
#if defined(__GLIBC__)
    return (x * y) / (x * y);
#elif defined(_WIN32) && defined(__clang__)
    // It drops a minus in front of a division.
    const double none = (x * y) / (x * y);
    return std::copysign(none, std::signbit(none) ? 1.0 : -1.0);
#elif defined(_WIN32)
    return -((x * y) / (x * y));
#else
    return std::fmod(x, y);
#endif
}

// `rest` has been given the sign it would have if y were positive, so it is below
// zero where the quotient was rounded up. One choice at a time keeps every compiler
// from making a branch.
struct floor_divide {
    static double exact(double x, double y) {
        if (std::isnan(x) || std::isnan(y)) return x + y;
        if (y == 0) return x / y;
        if (std::isinf(x)) return undefined(x, y);
        const double rest = std::fmod(x, y);
        double quotient = (x - rest) / y;
        if (std::isnan(quotient)) return quotient;
        if (rest != 0 && (rest < 0) != (y < 0)) quotient -= 1.0;
        if (quotient == 0) return std::copysign(0.0, x / y);
        const double low = std::floor(quotient);
        return quotient - low > 0.5 ? low + 1.0 : low;
    }
    static int64_t exact(int64_t x, int64_t y) {
        if (y == 0) { raise_divide(); return 0; }
        if (y == -1) {
            if (x == INT64_MIN) raise_overflow();
            return int64_t(0 - uint(x));
        }
        return x / y - (x % y != 0 && (x < 0) != (y < 0));
    }
};

struct modulo {
    static double exact(double x, double y) {
        if (std::isnan(x) || std::isnan(y)) return x + y;
        if (y == 0 || std::isinf(x)) return undefined(x, y);
        const double rest = std::fmod(x, y);
        if (rest == 0) return std::copysign(0.0, y);
        return (rest < 0) != (y < 0) ? rest + y : rest;
    }
    static int64_t exact(int64_t x, int64_t y) {
        if (y == 0) { raise_divide(); return 0; }
        if (y == -1) return 0;
        const int64_t rest = x % y;
        return rest != 0 && (rest < 0) != (y < 0) ? rest + y : rest;
    }
};

constexpr Py_ssize_t batch = 128;

// Pairs that all fit.
template<class Op> PAIRS_INLINE void quick(const double *x, const double *y, double *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double divided = x[i] / y[i], q = (divided + whole) - whole;
        const double sign = PAIRS_CHOOSE(y[i] < 0, -1.0, 1.0), rest = product_rest(x[i], q, y[i]) * sign;
        if (std::is_same<Op, floor_divide>::value) {
            const double quotient = q - PAIRS_CHOOSE(rest < 0, 1.0, 0.0);
            out[i] = PAIRS_CHOOSE(quotient == 0, 0.0 * divided, quotient);
        } else {
            // Adding 0.0 makes -0.0 into 0.0, and then the sign is the divisor's.
            out[i] = (rest + PAIRS_CHOOSE(rest < 0, 1.0, 0.0) * (y[i] * sign)) * sign;
        }
    }
}

template<class Op>
PAIRS_INLINE void work(const double *x, const double *y, double *out, Py_ssize_t size) {
    uint a[batch], b[batch], bad = 0;
    std::memcpy(a, x, size * sizeof(uint));
    std::memcpy(b, y, size * sizeof(uint));
    for (Py_ssize_t i = 0; i < size; ++i) bad |= misfit(a[i], b[i]);
    if (!(bad >> 63)) return quick<Op>(x, y, out, size);
    // The quick form gets 1 / 1 in place of a misfit.
    constexpr uint one = UINT64_C(0x3ff0000000000000);
    uint skip[batch];
    for (Py_ssize_t i = 0; i < size; ++i) skip[i] = spread_top(misfit(a[i], b[i]));
    for (Py_ssize_t i = 0; i < size; ++i) a[i] = (a[i] & ~skip[i]) | (one & skip[i]);
    for (Py_ssize_t i = 0; i < size; ++i) b[i] = (b[i] & ~skip[i]) | (one & skip[i]);
    double fits_x[batch], fits_y[batch];
    std::memcpy(fits_x, a, size * sizeof(uint));
    std::memcpy(fits_y, b, size * sizeof(uint));
    quick<Op>(fits_x, fits_y, out, size);
    for (Py_ssize_t i = 0; i < size; ++i) if (skip[i]) out[i] = Op::exact(x[i], y[i]);
}

#if defined(__aarch64__) || defined(_M_ARM64)
// Up to 2**50 the quotient of two doubles is close enough to round down. It is two at a
// time, where the processor divides whole numbers one by one. False if they don't fit.
template<class Op>
PAIRS_INLINE bool by_doubles(const int64_t *x, const int64_t *y, int64_t *out, Py_ssize_t size) {
    uint bad = 0;
    for (Py_ssize_t i = 0; i < size; ++i) bad |= too_big(uint(x[i])) | too_big(uint(y[i])) | ~(uint(y[i]) | (0 - uint(y[i])));
    if (bad >> 63) return false;
    double a[batch], b[batch], q[batch];
    for (Py_ssize_t i = 0; i < size; ++i) a[i] = double(x[i]);
    for (Py_ssize_t i = 0; i < size; ++i) b[i] = double(y[i]);
    for (Py_ssize_t i = 0; i < size; ++i) q[i] = a[i] / b[i];
    for (Py_ssize_t i = native::round<native::down>(q, q, size); i < size; ++i) q[i] = std::floor(q[i]);
    if (std::is_same<Op, modulo>::value)
        for (Py_ssize_t i = 0; i < size; ++i) q[i] = a[i] - q[i] * b[i];
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = int64_t(q[i]);
    return true;
}

// Others are divided as they are. Dividing by 0 and -1 is done as if by 1, and put right
// afterwards.
template<class Op>
PAIRS_INLINE void work(const int64_t *x, const int64_t *y, int64_t *out, Py_ssize_t size) {
#if defined(__clang__)
    constexpr bool worth_it = true;
#else
    constexpr bool worth_it = !std::is_same<Op, modulo>::value;
#endif
    if (worth_it && size >= 16 && by_doubles<Op>(x, y, out, size)) return;
    bool zero = false, too_large = false;
    for (Py_ssize_t i = 0; i < size; ++i) {
        const int64_t a = x[i], b = y[i], divisor = uint(b) + 1 <= 1 ? 1 : b;
        const int64_t quotient = a / divisor, rest = a - quotient * divisor;
        const bool lower = rest != 0 && (rest ^ divisor) < 0;
        zero |= b == 0;
        if (std::is_same<Op, floor_divide>::value) {
            too_large |= (b == -1) & (a == INT64_MIN);
            out[i] = int64_t(b == divisor ? uint(quotient - lower) : b ? 0 - uint(a) : 0);
        } else {
            out[i] = rest + (lower ? divisor : 0);
        }
    }
    if (zero) raise_divide();
    if (too_large) raise_overflow();
}
#else
template<class Op>
PAIRS_INLINE void work(const int64_t *x, const int64_t *y, int64_t *out, Py_ssize_t size) {
    // A whole number becomes a double by its bits. A zero divisor becomes 1 for now.
    uint a[batch], b[batch], bad = 0, zero = 0;
    for (Py_ssize_t i = 0; i < size; ++i) {
        const uint p = uint(x[i]), q = uint(y[i]);
        bad |= too_big(p) | too_big(q);
        zero |= ~(q | (0 - q));
        a[i] = p + whole_bits, b[i] = q + whole_bits;
    }
    if (zero >> 63)
        for (Py_ssize_t i = 0; i < size; ++i) b[i] += ((uint(y[i]) | (0 - uint(y[i]))) >> 63) ^ 1;
    if (bad >> 63)
        for (Py_ssize_t i = 0; i < size; ++i) {
            const uint skip = spread_top(too_big(uint(x[i])) | too_big(uint(y[i])));
            a[i] = (a[i] & ~skip) | ((whole_bits + 1) & skip);
            b[i] = (b[i] & ~skip) | ((whole_bits + 1) & skip);
        }
    double fx[batch], fy[batch], done[batch];
    std::memcpy(fx, a, size * sizeof(uint));
    std::memcpy(fy, b, size * sizeof(uint));
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double p = fx[i] - whole, y1 = fy[i] - whole, q = (p / y1 + whole) - whole;
        const double sign = PAIRS_CHOOSE(y1 < 0, -1.0, 1.0), rest = (p - q * y1) * sign;
        if (std::is_same<Op, floor_divide>::value) done[i] = (q - PAIRS_CHOOSE(rest < 0, 1.0, 0.0)) + whole;
        else done[i] = (rest + PAIRS_CHOOSE(rest < 0, 1.0, 0.0) * (y1 * sign)) * sign + whole;
    }
    std::memcpy(a, done, size * sizeof(uint));
    if (bad >> 63) {
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = (too_big(uint(x[i])) | too_big(uint(y[i]))) >> 63 || !y[i] ? Op::exact(x[i], y[i]) : int64_t(a[i] - whole_bits);
        return;
    }
    if (zero >> 63) {
        raise_divide();
        for (Py_ssize_t i = 0; i < size; ++i) out[i] = int64_t((a[i] - whole_bits) & spread_top(uint(y[i]) | (0 - uint(y[i]))));
        return;
    }
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = int64_t(a[i] - whole_bits);
}
#endif

struct power {};

// Without a wide 64-bit multiply, one element at a time wins.
PAIRS_INLINE void raise_each(const int64_t *x, const int64_t *y, int64_t *out, Py_ssize_t size, bool same) {
    uint every = same ? uint(y[0]) : 0;
    if (!same) for (Py_ssize_t i = 0; i < size; ++i) every |= uint(y[i]);
    if (every < 4 && !same) {
        // The usual powers, with nothing to guess.
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = int64_t((y[i] & 1 ? uint(x[i]) : 1) * (y[i] & 2 ? uint(x[i]) * uint(x[i]) : 1));
        return;
    }
    for (Py_ssize_t i = 0; i < size; ++i) {
        uint base = uint(x[i]), done = 1;
        for (uint left = uint(y[same ? 0 : i]); left; left >>= 1, base *= base)
            if (left & 1) done *= base;
        out[i] = int64_t(done);
    }
}

// Square and multiply, a whole batch at a time. No exponent is negative.

PAIRS_INLINE void raise(const int64_t *x, const int64_t *y, bool same, int64_t *out, Py_ssize_t size) {
    uint base[batch], done[batch], every = 0;
    for (Py_ssize_t i = 0; i < size; ++i) base[i] = uint(x[i]);
    if (same) every = uint(y[0]);
    else for (Py_ssize_t i = 0; i < size; ++i) every |= uint(y[i]);
    for (Py_ssize_t i = 0; i < size; ++i) done[i] = uint(y[i]) & 1 ? base[i] : 1;
    for (int bit = 1; bit < 64 && every >> bit; ++bit) {
        for (Py_ssize_t i = 0; i < size; ++i) base[i] *= base[i];
        if (!same)
            for (Py_ssize_t i = 0; i < size; ++i) done[i] *= uint(y[i]) >> bit & 1 ? base[i] : 1;
        else if (every >> bit & 1)
            for (Py_ssize_t i = 0; i < size; ++i) done[i] *= base[i];
    }
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = int64_t(done[i]);
}

// One number raised to many powers. The powers up to 63 are worked out once.
PAIRS_INLINE bool look_up(int64_t x, const int64_t *y, int64_t *out, Py_ssize_t size, uint *powers) {
    uint every = 0;
    for (Py_ssize_t i = 0; i < size; ++i) every |= uint(y[i]);
    if (every > 63) return false;
    if (!powers[0]) {
        powers[0] = 1;
        for (int i = 1; i < 64; ++i) powers[i] = powers[i - 1] * uint(x);
    }
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = int64_t(powers[y[i]]);
    return true;
}

// Dividing by 2, 4, 8 and so on only moves or masks bits.
template<class Op> PAIRS_INLINE bool by_bits(const int64_t *x, int64_t y, int64_t *out, Py_ssize_t size) {
    if (y <= 0 || (y & (y - 1))) return false;
    if (std::is_same<Op, modulo>::value) {
        for (Py_ssize_t i = 0; i < size; ++i) out[i] = x[i] & (y - 1);
        return true;
    }
    int shift = 0;
    while (y >> shift != 1) ++shift;
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = x[i] >> shift;
    return true;
}
template<class Op> PAIRS_INLINE bool by_bits(const double *x, double y, double *out, Py_ssize_t size) {
    // The quotient and the rest are both exact, so nothing needs correcting.
    uint a[batch], b, bad = 0;
    std::memcpy(&b, &y, sizeof(b));
    if (b << 12) return false;
    std::memcpy(a, x, size * sizeof(uint));
    for (Py_ssize_t i = 0; i < size; ++i) bad |= misfit(a[i], b);
    if (bad >> 63) return false;  // before a misfit can leave a warning
    const double part = 1.0 / y, sign = y < 0 ? -1.0 : 1.0, none = std::copysign(0.0, y);
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) {
        // floor(), in a form that every compiler makes a vector of. The test is on the
        // rest and not on `divided`, which can be too small for a double and so be zero.
        const double divided = x[i] * part, near = (divided + whole) - whole;
        const double over = PAIRS_CHOOSE((x[i] - near * y) * sign < 0, 1.0, 0.0), quotient = near - over;
        const double rest = (x[i] - near * y) + over * y;
        if (std::is_same<Op, floor_divide>::value) out[i] = PAIRS_CHOOSE(quotient == 0, 0.0 * divided, quotient);
        else out[i] = PAIRS_CHOOSE(rest == 0, none, rest);
    }
    return true;
}

template<bool Wide, class Op, class A, class B>
PAIRS_INLINE void batches(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b,
                          void *target, Py_ssize_t size) {
    using C = typename common<A, B>::type;
    using T = typename std::conditional<std::is_same<C, double>::value, double, int64_t>::type;
    const A *a = static_cast<const A *>(left);
    const B *b = static_cast<const B *>(right);
    T *out = static_cast<T *>(target), x[batch], y[batch];
    uint powers[64];
    powers[0] = 0;
    for (Py_ssize_t start = 0; start < size; start += batch) {
        const Py_ssize_t count = size - start < batch ? size - start : batch;
        if (step_a || !start) load(a + start * step_a, step_a, x, count);
        if (step_b || !start) load(b + start * step_b, step_b, y, count);
        if constexpr (std::is_same<Op, power>::value) {
            if (!step_a && size >= 64 && look_up(*x, y, out + start, count, powers)) continue;
            if (!step_b && *y >= 1 && *y <= 3) {
                // By far the usual powers.
                const uint cube = *y == 3;
                if (*y == 1) std::memcpy(out + start, x, count * sizeof(int64_t));
                else for (Py_ssize_t i = 0; i < count; ++i)
                    out[start + i] = int64_t(uint(x[i]) * uint(x[i]) * (cube ? uint(x[i]) : 1));
            } else if (Wide) raise(x, y, step_b == 0, out + start, count);
            else raise_each(x, y, out + start, count, step_b == 0);
        }
        else if (step_b || !by_bits<Op>(x, *y, out + start, count)) work<Op>(x, y, out + start, count);
    }
}

template<class Op, class A, class B> void portable_batches(
        const void *a, Py_ssize_t step_a, const void *b, Py_ssize_t step_b, void *out, Py_ssize_t size) {
    batches<false, Op, A, B>(a, step_a, b, step_b, out, size);
}
#if PAIRS_AVX2
template<class Op, class A, class B> __attribute__((target("avx2"))) void wide_batches(
        const void *a, Py_ssize_t step_a, const void *b, Py_ssize_t step_b, void *out, Py_ssize_t size) {
    batches<true, Op, A, B>(a, step_a, b, step_b, out, size);
}
#endif

#define TABLE(form) {PAIRS_ALL(form, floor_divide), PAIRS_ALL(form, modulo), PAIRS_WHOLE(form, power)}

}  // namespace

nvarray_loop nvarray_divmod_wide(int op, int left, int right) noexcept;

#if defined(PAIRS_WIDE_FILE)
nvarray_loop nvarray_divmod_wide(int op, int left, int right) noexcept {
    static const kernel table[3][3][3] = TABLE(portable_batches);
    return table[op][left][right];
}
#else

nvarray_loop nvarray_divmod_loop(int op, int left, int right) noexcept {
    static const kernel portable_table[3][3][3] = TABLE(portable_batches);
    op -= nvarray_floor_divide;
#if PAIRS_AVX2
    static const kernel wide_table[3][3][3] = TABLE(wide_batches);
    if (nvarray_avx2_supported()) return wide_table[op][left][right];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_divmod_wide(op, left, right);
#endif
    return portable_table[op][left][right];
}

bool nvarray_any_negative(const nvarray_side *side, const Py_ssize_t *dims, int ndim) noexcept {
    // True when an int64 operand holds a negative number.
    if (side->kind != 1) return false;
    const int64_t *data = static_cast<const int64_t *>(side->data);
    Py_ssize_t size[4] = {1, 1, 1, 1}, step[4] = {0, 0, 0, 0};
    for (int axis = 0; axis < ndim; ++axis) {
        if (!dims[axis]) return false;
        if (side->steps[axis]) {
            size[4 - ndim + axis] = dims[axis];
            step[4 - ndim + axis] = side->steps[axis];
        }
    }
    int64_t all = 0;
    for (Py_ssize_t i = 0; i < size[0]; ++i)
        for (Py_ssize_t j = 0; j < size[1]; ++j)
            for (Py_ssize_t k = 0; k < size[2]; ++k) {
                const int64_t *row = data + i * step[0] + j * step[1] + k * step[2];
                for (Py_ssize_t m = 0; m < size[3]; ++m) all |= row[m * step[3]];
            }
    return all < 0;
}
#endif

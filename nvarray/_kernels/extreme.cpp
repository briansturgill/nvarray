// maximum, minimum, fmax, fmin and copysign.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3,no-trapping-math")
#define PAIRS_NO_TRAPS 1
#endif
#include "calculate.h"
#include "native.h"
#include "pairs.h"

#include <cmath>
#include <cstring>

namespace {

using byte = unsigned char;
using uint = uint64_t;

PAIRS_INLINE int64_t bits_of(double x) { int64_t bits; std::memcpy(&bits, &x, sizeof(bits)); return bits; }
PAIRS_INLINE double from_bits(int64_t bits) { double x; std::memcpy(&x, &bits, sizeof(x)); return x; }

struct joined { template<class A, class B> using in = typename common<A, B>::type; };
struct in_float { template<class A, class B> using in = double; };

// A NaN on either side is the answer, and so is the right one of two equal zeros.
//
// These four choose one thing at a time, which every compiler makes a vector of. The
// second choice is between other values than it compares, because MSVC on ARM64 makes
// a plain `a > b ? a : b` an instruction that treats NaN and -0.0 in its own way.
struct maximum : joined {
    static PAIRS_INLINE double of(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, b, a);
        return PAIRS_CHOOSE(a > b, a, other);
    }
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) { return a > b ? a : b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return a | b; }
};
struct minimum : joined {
    static PAIRS_INLINE double of(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, b, a);
        return PAIRS_CHOOSE(a < b, a, other);
    }
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) { return a < b ? a : b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return a & b; }
};

// A single NaN is ignored, and of two the second is the answer. fmax prefers 0.0
// to -0.0, and fmin the other way round. A sum settles that: 0.0 + -0.0 is 0.0, and
// adding -0.0 to anything changes nothing.
struct larger_number : maximum {
    using maximum::of;
    static PAIRS_INLINE double of(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, a, b);
        return PAIRS_CHOOSE(b > a, b, other) + PAIRS_CHOOSE(b == 0, b, -0.0);
    }
};
struct smaller_number : minimum {
    using minimum::of;
    static PAIRS_INLINE double of(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, a, b);
        return -(PAIRS_CHOOSE(b == 0, -b, -0.0) - PAIRS_CHOOSE(b < a, b, other));
    }
};

#if defined(_MSC_VER) && !defined(__clang__)
#define PACKED_FIRST(op) template<class A, class B> struct needs_doubles<op, A, B> : std::true_type {};
#elif defined(__clang__)
// Clang manages the mixed types by itself.
#define PACKED_FIRST(op) template<> struct needs_doubles<op, double, double> : std::true_type {};
#else
#define PACKED_FIRST(op)
#endif
PACKED_FIRST(maximum)
PACKED_FIRST(minimum)
PACKED_FIRST(larger_number)
PACKED_FIRST(smaller_number)

struct copy_sign : in_float {
    static PAIRS_INLINE double of(double a, double b) {
        return from_bits((bits_of(a) & INT64_MAX) | (bits_of(b) & INT64_MIN));
    }
};

#define TABLE(form) \
    {PAIRS_ALL(form, maximum), PAIRS_ALL(form, minimum), PAIRS_ALL(form, larger_number), \
     PAIRS_ALL(form, smaller_number), PAIRS_ALL(form, copy_sign)}

}  // namespace

nvarray_loop nvarray_extreme_wide(int op, int left, int right) noexcept;

#if defined(PAIRS_WIDE_FILE)
nvarray_loop nvarray_extreme_wide(int op, int left, int right) noexcept {
    static const kernel table[5][3][3] = TABLE(portable);
    return table[op][left][right];
}
#else

namespace {

nvarray_loop shared(int op, int left, int right) {
#if PAIRS_AVX2
    static const kernel wide_table[5][3][3] = TABLE(wide);
    if (nvarray_avx2_supported()) return wide_table[op][left][right];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_extreme_wide(op, left, right);
#endif
    static const kernel portable_table[5][3][3] = TABLE(portable);
    return portable_table[op][left][right];
}

// Native code for doubles with a step, and the shared loop for the rest.
template<int Op>
void stepped(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b, void *target, Py_ssize_t size) {
    constexpr bool largest = Op == nvarray_maximum || Op == nvarray_fmax, skip_nan = Op == nvarray_fmax || Op == nvarray_fmin;
    const double *a = static_cast<const double *>(left), *b = static_cast<const double *>(right);
    double *out = static_cast<double *>(target);
    const bool packed = step_a >= 0 && step_a <= 1 && step_b >= 0 && step_b <= 1;
    const Py_ssize_t done = packed ? 0 : native::extremes<largest, skip_nan>(a, step_a, b, step_b, out, size);
    if (done < size) shared(Op - nvarray_maximum, 0, 0)(a + done * step_a, step_a, b + done * step_b, step_b, out + done, size - done);
}

}  // namespace

nvarray_loop nvarray_extreme_loop(int op, int left, int right, bool is_short) noexcept {
    static const kernel brief_table[5][3][3] = TABLE(brief);
    if (is_short) return brief_table[op - nvarray_maximum][left][right];
#if NATIVE_NEON || NATIVE_SSE2
    if (!left && !right) switch (op) {
        case nvarray_maximum: return stepped<nvarray_maximum>;
        case nvarray_minimum: return stepped<nvarray_minimum>;
        case nvarray_fmax: return stepped<nvarray_fmax>;
        case nvarray_fmin: return stepped<nvarray_fmin>;
        default: break;
    }
#endif
    return shared(op - nvarray_maximum, left, right);
}
#endif

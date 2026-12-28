// Operations on one input. They run on the two-input loops, with a second operand that
// nothing looks at, so every layout gets the same treatment there as here.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#if __GNUC__ < 12
// It makes no vector of the rounding otherwise. Only sqrt reports errors here, and it
// doesn't depend on a test.
#pragma GCC optimize("O3,no-trapping-math")
#define PAIRS_NO_TRAPS 1
#else
#pragma GCC optimize("O3")
#endif
#endif
#include "single.h"
#include "calculate.h"
#include "error_state.h"
#include "pairs.h"
#include "threads.h"

#include <cmath>
#include <limits>

namespace {

using byte = unsigned char;
using uint = uint64_t;

struct own { template<class A, class B> using in = A; };
struct in_float { template<class A, class B> using in = double; };

struct negative : own {
    static PAIRS_INLINE double of(double x, double) { return -x; }
    static PAIRS_INLINE int64_t of(int64_t x, int64_t) { return int64_t(0 - uint(x)); }
};
struct absolute : own {
    static PAIRS_INLINE double of(double x, double) { return std::fabs(x); }
    static PAIRS_INLINE int64_t of(int64_t x, int64_t) { return x < 0 ? int64_t(0 - uint(x)) : x; }
    static PAIRS_INLINE byte of(byte x, byte) { return x; }
};
struct positive : own { template<class T> static PAIRS_INLINE T of(T x, T) { return x; } };
struct invert : own {
    static PAIRS_INLINE int64_t of(int64_t x, int64_t) { return ~x; }
    static PAIRS_INLINE byte of(byte x, byte) { return x ^ 1; }
};
struct sign : own {
    static PAIRS_INLINE double of(double x, double) {
        const double below = PAIRS_CHOOSE(x < 0, -1.0, x);
        const double other = PAIRS_CHOOSE(x == 0, 0.0, below);
        return PAIRS_CHOOSE(x > 0, 1.0, other);
    }
    static PAIRS_INLINE int64_t of(int64_t x, int64_t) { return (x > 0) - (x < 0); }
    static PAIRS_INLINE byte of(byte x, byte) { return x; }
};

struct square_root : in_float { static PAIRS_INLINE double of(double x, double) { return std::sqrt(x); } };

#if defined(__aarch64__) || (defined(_MSC_VER) && (defined(_M_ARM64) || defined(__AVX2__)))
#define ONE_INSTRUCTION 1
struct floor_of : in_float { static PAIRS_INLINE double of(double x, double) { return std::floor(x); } };
struct ceil_of : in_float { static PAIRS_INLINE double of(double x, double) { return std::ceil(x); } };
#if defined(_MSC_VER)
// MSVC calls a function for std::trunc.
struct trunc_of : in_float {
    static PAIRS_INLINE double of(double x, double) { return x < 0 ? -std::floor(-x) : std::floor(x); }
};
#else
struct trunc_of : in_float { static PAIRS_INLINE double of(double x, double) { return std::trunc(x); } };
#endif
#else
#define ONE_INSTRUCTION 0
#endif
#if defined(__aarch64__)
struct round_even : in_float { static PAIRS_INLINE double of(double x, double) { return std::nearbyint(x); } };
#else
// x86-64 rounds in one instruction only from SSE4.1 on, and GCC doesn't use it in a
// loop. Adding 2**52 leaves no room for a fraction, so taking it off again leaves a whole
// number within 1 of x, whatever the rounding mode. From 2**52 on, x is whole already.
// Adding zero changes a signaling NaN as the instruction does.
#if defined(_MSC_VER) && !defined(__clang__)
// MSVC calls a function for std::copysign. Multiplying by zero keeps the sign too.
PAIRS_INLINE double near(double x) {
    const double big = x < 0 ? -0x1p52 : 0x1p52;
    return (x + big) - big;
}
PAIRS_INLINE double rounded(double x, double whole) {
    const double size = std::fabs(whole), minus = -size, zero = x * 0.0;
    const double with_sign = x < 0 ? minus : size, signed_whole = whole == 0 ? zero : with_sign;
    const double same = x + 0.0;
    return std::fabs(x) < 0x1p52 ? signed_whole : same;
}
#else
PAIRS_INLINE double near(double x) {
    const double big = std::copysign(0x1p52, x);
    return (x + big) - big;
}
// The sign is for -0.3, which is rounded to -0.0.
PAIRS_INLINE double rounded(double x, double whole) {
    return PAIRS_CHOOSE(std::fabs(x) < 0x1p52, std::copysign(whole, x), x + 0.0);
}
#endif
struct round_even : in_float { static PAIRS_INLINE double of(double x, double) { return rounded(x, near(x)); } };
#if !ONE_INSTRUCTION
struct floor_of : in_float {
    static PAIRS_INLINE double of(double x, double) {
        const double whole = near(x), less = whole - 1;
        return rounded(x, PAIRS_CHOOSE(whole > x, less, whole));
    }
};
struct ceil_of : in_float {
    static PAIRS_INLINE double of(double x, double) {
        const double whole = near(x), more = whole + 1;
        return rounded(x, PAIRS_CHOOSE(whole < x, more, whole));
    }
};
struct trunc_of : in_float {
    static PAIRS_INLINE double of(double x, double) {
        const double size = std::fabs(x), whole = near(size), less = whole - 1;
        return rounded(x, PAIRS_CHOOSE(whole > size, less, whole));
    }
};
#endif
#endif

constexpr double infinity = std::numeric_limits<double>::infinity();
struct is_nan : own { static PAIRS_INLINE bool of(double x, double) { return x != x; } };
struct is_inf : own { static PAIRS_INLINE bool of(double x, double) { return std::fabs(x) == infinity; } };
struct is_finite : own { static PAIRS_INLINE bool of(double x, double) { return std::fabs(x) < infinity; } };
struct is_minus_inf : own { static PAIRS_INLINE bool of(double x, double) { return x == -infinity; } };
struct is_plus_inf : own { static PAIRS_INLINE bool of(double x, double) { return x == infinity; } };
// Whole numbers are finite, and that settles the ones above.
struct never : own { template<class T> static PAIRS_INLINE bool of(T, T) { return false; } };
struct always : own { template<class T> static PAIRS_INLINE bool of(T, T) { return true; } };
// A double has its sign bit where an int64 has, so both are read as int64.
struct sign_bit : own { static PAIRS_INLINE bool of(int64_t x, int64_t) { return x < 0; } };
struct logical_not : own {
    template<class T> static PAIRS_INLINE bool of(T x, T) { return x == 0; }
    static PAIRS_INLINE byte of(byte x, byte) { return x ^ 1; }
};

#define ANY(form, op) {form<op, double, byte>, form<op, int64_t, byte>, form<op, byte, byte>}
#define FLOATS(form, op) {form<op, double, byte>, nullptr, nullptr}
#define PREDICATE(form, op, whole) {form<op, double, byte>, form<whole, int64_t, byte>, form<whole, byte, byte>}
#define TABLE(form) \
    {{form<negative, double, byte>, form<negative, int64_t, byte>, nullptr}, \
     ANY(form, absolute), ANY(form, positive), \
     {nullptr, form<invert, int64_t, byte>, form<invert, byte, byte>}, \
     ANY(form, sign), ANY(form, square_root), \
     FLOATS(form, floor_of), FLOATS(form, ceil_of), FLOATS(form, trunc_of), ANY(form, round_even), \
     PREDICATE(form, is_nan, never), PREDICATE(form, is_inf, never), PREDICATE(form, is_finite, always), \
     PREDICATE(form, is_minus_inf, never), PREDICATE(form, is_plus_inf, never), \
     {form<sign_bit, int64_t, byte>, form<sign_bit, int64_t, byte>, form<never, byte, byte>}, \
     ANY(form, logical_not)}

}  // namespace

nvarray_loop nvarray_single_wide(int op, int kind) noexcept;

#if defined(PAIRS_WIDE_FILE)
nvarray_loop nvarray_single_wide(int op, int kind) noexcept {
    static const kernel table[nvarray_library][3] = TABLE(portable);
    return table[op][kind];
}
#else

namespace {

inline kernel track(int op, int kind) {
    static const kernel portable_table[nvarray_library][3] = TABLE(portable);
#if PAIRS_AVX2
    static const kernel wide_table[nvarray_library][3] = TABLE(wide);
    if (nvarray_avx2_supported()) return wide_table[op][kind];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_single_wide(op, kind);
#endif
    return portable_table[op][kind];
}

// Native code for packed doubles, and the shared loop for what is left or anything else.
template<native::rounding Way, int Op>
void whole(const void *from, Py_ssize_t step, const void *nothing, Py_ssize_t none, void *to, Py_ssize_t size) {
    const double *a = static_cast<const double *>(from);
    double *out = static_cast<double *>(to);
    const Py_ssize_t done = step == 1 ? native::round<Way>(a, out, size) : 0;
    if (done < size) track(Op, 0)(a + done * step, step, nothing, none, out + done, size - done);
}

// The same for the questions.
template<native::question Which, int Op>
void question(const void *from, Py_ssize_t step, const void *nothing, Py_ssize_t none, void *to, Py_ssize_t size) {
    const double *a = static_cast<const double *>(from);
    byte *out = static_cast<byte *>(to);
    const Py_ssize_t done = step == 1 ? native::ask<Which>(a, out, size) : 0;
    if (done < size) track(Op, 0)(a + done * step, step, nothing, none, out + done, size - done);
}

inline kernel best(int op, int kind) {
    if (NATIVE_ASKS && kind == 0) switch (op) {
        case nvarray_is_nan: return question<native::not_a_number, nvarray_is_nan>;
        case nvarray_is_inf: return question<native::infinite, nvarray_is_inf>;
        case nvarray_is_finite: return question<native::finite, nvarray_is_finite>;
        case nvarray_is_minus_inf: return question<native::minus_infinity, nvarray_is_minus_inf>;
        case nvarray_is_plus_inf: return question<native::plus_infinity, nvarray_is_plus_inf>;
    }
    if (NATIVE_ROUNDING && kind == 0) switch (op) {
        case nvarray_rint: return whole<native::nearest, nvarray_rint>;
        case nvarray_floor: return whole<native::down, nvarray_floor>;
        case nvarray_ceil: return whole<native::up, nvarray_ceil>;
        case nvarray_trunc: return whole<native::to_zero, nvarray_trunc>;
    }
    return track(op, kind);
}

// What a few threads do faster than one.
PAIRS_INLINE bool shares(int op, int kind) {
    if (kind) return op == nvarray_invert && kind == 1;
    return op == nvarray_negative || op == nvarray_absolute || op == nvarray_square_root || op == nvarray_floor ||
           (op >= nvarray_is_nan && op <= nvarray_is_plus_inf) || op == nvarray_sign_bit;
}

}  // namespace

int nvarray_single(const nvarray_side *source, void *out, int out_kind, const Py_ssize_t *out_steps,
                   const Py_ssize_t *dims, int ndim, int op, nvarray_loop loop) noexcept {
    static const kernel brief_table[nvarray_library][3] = TABLE(brief);
    static const byte idle = 0;
    nvarray_side single;
    if (source->kind != 0 && op >= nvarray_is_nan && op <= nvarray_is_plus_inf) {
        // Only a float can be one of these. One element answers for all.
        single = {source->data, source->kind, {0, 0, 0, 0}};
        source = &single;
    }
    const nvarray_side nothing = {&idle, 2, {0, 0, 0, 0}};
    const bool reports = op == nvarray_square_root || op == nvarray_library;
    constexpr float_state all = state_invalid | state_zero | state_overflow;
    // Whole numbers, and floats that only change their sign, set no flag.
    const bool quiet = !reports && (source->kind != 0 || op <= nvarray_positive);
    const float_state before = quiet ? float_state() : read_state();
    if (reports && (before & all)) write_state(before & ~all);
    if (!loop && shares(op, source->kind) && (ndim > 1 || dims[0] >= shared_run)) {
        pair_walk(sharing{best(op, source->kind)}, source, &nothing, out, out_kind == 2 ? 1 : 8, out_steps, dims, ndim);
    } else if (ndim == 1 && out_steps[0] == 1) {
        const kernel run = loop ? loop : dims[0] <= short_run ? brief_table[op][source->kind] : best(op, source->kind);
        run(source->data, source->steps[0], &idle, 0, out, dims[0]);
    } else {
        pair_walk(loop ? loop : best(op, source->kind), source, &nothing, out, out_kind == 2 ? 1 : 8,
                  out_steps, dims, ndim);
    }
    if (quiet) return 0;
    const float_state after = read_state();
    if (!reports) {
        // A comparison with a NaN sets a flag that isn't an error here.
        if (after != before) write_state(before);
        return 0;
    }
    if ((after ^ before) & all) write_state((after & ~all) | (before & all));
    return (after & state_invalid ? nvarray_invalid : 0) | (after & state_zero ? nvarray_divide_by_zero : 0) |
           (after & state_overflow ? nvarray_overflow : 0);
}
#endif

#pragma once

// Two-input loops, shared by the comparisons and the arithmetic.
//
//   switch     The caller picks one loop from a table of type pairs.
//   calculate  pair_walk() lines up the axes and runs that loop over whole rows.
//   tail       A layout with no direct loop is packed into a small block and
//              sent down the same track. Nothing is handled one element at a time.
//
// An operation says how to line up its operands and what to do with them:
//
//   template<class A, class B> using in = ...;      the type it calculates in
//   static R of(T a, T b);                          the calculation
//
// Two layouts stay over 3 times the easiest case, and memory is the reason. Bools
// read or written with a step go one byte at a time where packed ones go 16 or 32,
// and a spread output touches far more cache lines than a packed one.
#include "native.h"
#include "platform.h"
#include "side.h"

#include <cstdint>
#include <algorithm>
#include <cstring>
#include <type_traits>

#if NVARRAY_X64_SSE2 && (defined(__GNUC__) || defined(__clang__))
#define PAIRS_AVX2 1
#include "avx2.h"
#else
#define PAIRS_AVX2 0
#endif

// MSVC sets AVX2 for whole files. See compare_wide.cpp.
#if NVARRAY_MSVC_X64 && !defined(__clang__)
#define PAIRS_AVX2_FILES 1
#include "avx2.h"
#else
#define PAIRS_AVX2_FILES 0
#endif

#if defined(_MSC_VER)
#define PAIRS_INLINE __forceinline
#else
#define PAIRS_INLINE inline __attribute__((always_inline))
#endif

// Outputs are separate from the inputs or exactly one of them, so no element
// depends on another.
#if defined(__clang__)
#define PAIRS_LOOP _Pragma("clang loop vectorize(assume_safety)")
#define PAIRS_PLAIN _Pragma("clang loop vectorize(disable)")
#elif defined(__GNUC__)
#define PAIRS_LOOP _Pragma("GCC ivdep")
#define PAIRS_PLAIN
#elif defined(_MSC_VER)
#define PAIRS_LOOP __pragma(loop(ivdep))
#define PAIRS_PLAIN __pragma(loop(no_vector))
#else
#define PAIRS_LOOP
#define PAIRS_PLAIN
#endif

namespace {

// Spread and packed results are finished in a local block before any are stored,
// so an output that is exactly one of the inputs is safe.
constexpr Py_ssize_t pair_block = 256;
// Inner rows shorter than this are packed, several rows to a block.
constexpr Py_ssize_t short_row = 24;

// Like insertion sort inside a larger sort: a run this short is finished by a
// plain loop before the vector loop has set itself up. On x86-64 and ARM64
// the break-even is 12 to 16 elements for numbers, and 8 to 12 for Booleans.
#ifndef NVARRAY_SHORT_RUN
#define NVARRAY_SHORT_RUN 12
#endif
constexpr Py_ssize_t short_run = NVARRAY_SHORT_RUN;

// A Boolean byte is true when it is not zero.
PAIRS_INLINE double value(double x) { return x; }
PAIRS_INLINE int64_t value(int64_t x) { return x; }
PAIRS_INLINE unsigned char value(unsigned char x) { return x != 0; }

// A number in the type it is calculated in.
template<class T, class X> PAIRS_INLINE T converted(X x) { return T(x); }
#if PAIRS_AVX2 && !defined(__clang__)
// AVX2 has no int64 to double, and GCC falls back to one at a time. Instead, put each
// half of the int in the low bits of a double and add the two: only the sum rounds.
template<> PAIRS_INLINE double converted<double, int64_t>(int64_t x) {
    const uint64_t low = (uint64_t(x) & 0xffffffff) | 0x4330000000000000;
    const uint64_t high = (uint64_t(x) >> 32) ^ 0x4530000080000000;
    double a, b;
    std::memcpy(&a, &low, sizeof(a));
    std::memcpy(&b, &high, sizeof(b));
    return (b - 0x1.00000801p84) + a;
}
#endif

template<class A, class B> struct common { using type = double; };
template<> struct common<int64_t, int64_t> { using type = int64_t; };
template<> struct common<int64_t, unsigned char> { using type = int64_t; };
template<> struct common<unsigned char, int64_t> { using type = int64_t; };
template<> struct common<unsigned char, unsigned char> { using type = unsigned char; };

// The truth of an operand, 0 or 1. An enum stays a plain byte to the vectorizer.
enum truth : unsigned char {};

// Element x of type X, ready to calculate in T. Where the answer is made from bytes,
// a bool is written as a minimum, and in the loop itself: MSVC sees a branch in
// `x != 0`. Where a bool widens to a number, `x != 0` is quicker.
#define PAIRS_OPERAND(X, x) \
    (!std::is_same<X, unsigned char>::value ? \
         (std::is_same<T, truth>::value ? T((x) != 0) : converted<T>(x)) \
      : T(sizeof(T) == 1 ? ((x) < 1 ? (x) : 1) : value(x)))

// `test ? a : b`. GCC tends to make a branch of the plain form, and then no vector.
// MSVC makes no vector of anything but the plain form, not even in a function. Files
// that report no errors can tell GCC so, and then the plain form is best before GCC 12.
// From GCC 14 on, `(a & mask) | (b & ~mask)` counts as the plain form, so it is an xor.
#if defined(__GNUC__) && !defined(__clang__) && !(defined(PAIRS_NO_TRAPS) && __GNUC__ < 12)
PAIRS_INLINE double choose(bool test, double a, double b) {
    uint64_t x, y;
    std::memcpy(&x, &a, sizeof(x));
    std::memcpy(&y, &b, sizeof(y));
    const uint64_t mask = 0 - uint64_t(test);
    x = y ^ ((x ^ y) & mask);
    std::memcpy(&a, &x, sizeof(a));
    return a;
}
#define PAIRS_CHOOSE(test, a, b) choose(test, a, b)
#else
#define PAIRS_CHOOSE(test, a, b) ((test) ? (a) : (b))
#endif

// Every loop has this shape. Steps count elements and the output is contiguous.
using kernel = nvarray_loop;

template<class R> struct stored { using type = R; };
template<> struct stored<bool> { using type = unsigned char; };
template<class Op, class A, class B> using pair_result = typename stored<decltype(
    Op::of(typename Op::template in<A, B>(), typename Op::template in<A, B>()))>::type;

// Literal steps let the compiler vectorize the usual layouts.
template<class Op, class A, class B>
PAIRS_INLINE void pair_steps(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b,
                             void *target, Py_ssize_t size) {
    using T = typename Op::template in<A, B>;
    using Out = pair_result<Op, A, B>;
    const A *a = static_cast<const A *>(left);
    const B *b = static_cast<const B *>(right);
    Out *out = static_cast<Out *>(target);
    if (!step_a && !step_b) {
        // One answer. A Boolean fill is a memset.
        const Out same = Op::of(PAIRS_OPERAND(A, *a), PAIRS_OPERAND(B, *b));
        std::fill(out, out + size, same);
    } else if (step_a == 1 && step_b == 1) {
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[i]), PAIRS_OPERAND(B, b[i]));
    } else if (step_a == 1 && step_b == 0) {
        const T y = PAIRS_OPERAND(B, *b);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[i]), y);
    } else if (step_a == 0 && step_b == 1) {
        const T x = PAIRS_OPERAND(A, *a);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(x, PAIRS_OPERAND(B, b[i]));
    } else if (step_a == -1 && step_b == 1) {
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[-i]), PAIRS_OPERAND(B, b[i]));
    } else if (step_a == 1 && step_b == -1) {
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[i]), PAIRS_OPERAND(B, b[-i]));
    } else if (step_a == -1 && step_b == 0) {
        const T y = PAIRS_OPERAND(B, *b);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[-i]), y);
    } else if (step_a == 0 && step_b == -1) {
        const T x = PAIRS_OPERAND(A, *a);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(x, PAIRS_OPERAND(B, b[-i]));
    } else if (step_b == 0) {
        const T y = PAIRS_OPERAND(B, *b);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[i * step_a]), y);
    } else if (step_a == 0) {
        const T x = PAIRS_OPERAND(A, *a);
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(x, PAIRS_OPERAND(B, b[i * step_b]));
    } else {
        PAIRS_LOOP
        for (Py_ssize_t i = 0; i < size; ++i)
            out[i] = Op::of(PAIRS_OPERAND(A, a[i * step_a]), PAIRS_OPERAND(B, b[i * step_b]));
    }
}

inline void gather(int width, const char *from, char *packed, Py_ssize_t rows,
                   Py_ssize_t size, Py_ssize_t row_step, Py_ssize_t step);

// True for an operation too long for its compiler to make a vector of when the types
// are mixed or an input has a step. Then the inputs are converted and packed first.
template<class Op, class A, class B> struct needs_doubles : std::false_type {};

// Copy up to a block of packed elements into the type they are calculated in. MSVC
// makes vectors of these loops only when each one takes a single small step.
template<class T> PAIRS_INLINE void convert(const T *from, T *to, Py_ssize_t size) {
    for (Py_ssize_t i = 0; i < size; ++i) to[i] = from[i];
}
template<class T> PAIRS_INLINE void convert(const unsigned char *from, T *to, Py_ssize_t size) {
    unsigned char one[pair_block];
    int32_t wide[pair_block];
    for (Py_ssize_t i = 0; i < size; ++i) one[i] = from[i] < 1 ? from[i] : 1;
    for (Py_ssize_t i = 0; i < size; ++i) wide[i] = one[i];
    for (Py_ssize_t i = 0; i < size; ++i) to[i] = T(wide[i]);
}
PAIRS_INLINE void convert(const int64_t *from, double *to, Py_ssize_t size) {
#if defined(_M_X64)
    // x86-64 has no int64 to double before AVX-512. See converted().
    uint64_t low[pair_block], high[pair_block];
    double a[pair_block], b[pair_block];
    for (Py_ssize_t i = 0; i < size; ++i) low[i] = (uint64_t(from[i]) & 0xffffffff) | 0x4330000000000000;
    for (Py_ssize_t i = 0; i < size; ++i) high[i] = (uint64_t(from[i]) >> 32) ^ 0x4530000080000000;
    std::memcpy(a, low, size * sizeof(double));
    std::memcpy(b, high, size * sizeof(double));
    for (Py_ssize_t i = 0; i < size; ++i) to[i] = (b[i] - 0x1.00000801p84) + a[i];
#else
    for (Py_ssize_t i = 0; i < size; ++i) to[i] = double(from[i]);
#endif
}

// Any step, for up to a block.
template<class A, class T> PAIRS_INLINE void load(const A *from, Py_ssize_t step, T *to, Py_ssize_t size) {
    A packed[pair_block];
    if (step != 1) {
        gather(sizeof(A), reinterpret_cast<const char *>(from), reinterpret_cast<char *>(packed), 1, size, 0, step);
        from = packed;
    }
    convert(from, to, size);
}

// Convert first, a block at a time, and then calculate on nothing but doubles.
template<class Op, class A, class B>
PAIRS_INLINE void pair_doubles(const A *a, Py_ssize_t step_a, const B *b, Py_ssize_t step_b,
                               void *target, Py_ssize_t size) {
    using Out = pair_result<Op, double, double>;
    constexpr bool same_a = std::is_same<A, double>::value, same_b = std::is_same<B, double>::value;
    const bool ready_a = same_a && step_a >= -1 && step_a <= 1, ready_b = same_b && step_b >= -1 && step_b <= 1;
    if (ready_a && ready_b) return pair_steps<Op, double, double>(a, step_a, b, step_b, target, size);
    double x[pair_block], y[pair_block];
    if (!step_a) x[0] = double(value(*a));
    if (!step_b) y[0] = double(value(*b));
    for (Py_ssize_t start = 0; start < size; start += pair_block) {
        const Py_ssize_t count = size - start < pair_block ? size - start : pair_block;
        if (step_a && !ready_a) load(a + start * step_a, step_a, x, count);
        if (step_b && !ready_b) load(b + start * step_b, step_b, y, count);
        const void *left = ready_a ? static_cast<const void *>(a + start * step_a) : x;
        const void *right = ready_b ? static_cast<const void *>(b + start * step_b) : y;
        pair_steps<Op, double, double>(left, ready_a ? step_a : step_a != 0, right, ready_b ? step_b : step_b != 0,
                                       static_cast<Out *>(target) + start, count);
    }
}

template<class Op, class A, class B>
PAIRS_INLINE void pair_run(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b,
                           void *target, Py_ssize_t size) {
    if constexpr (needs_doubles<Op, A, B>::value && std::is_same<typename Op::template in<A, B>, double>::value)
        return pair_doubles<Op, A, B>(static_cast<const A *>(left), step_a, static_cast<const B *>(right), step_b, target, size);
#if !defined(__clang__)
    using Out = pair_result<Op, A, B>;
    // Only Clang vectorizes a stepped or reversed run where bytes meet wider elements.
    // For the others it is packed first.
    const bool packed_a = step_a == 0 || step_a == 1, packed_b = step_b == 0 || step_b == 1;
    const bool mixed = (step_a && sizeof(A) != sizeof(Out)) || (step_b && sizeof(B) != sizeof(Out));
    if (mixed && !(packed_a && packed_b)) {
        alignas(32) char some_a[pair_block * sizeof(A)], some_b[pair_block * sizeof(B)];
        for (Py_ssize_t start = 0; start < size; start += pair_block) {
            const Py_ssize_t count = size - start < pair_block ? size - start : pair_block;
            const A *a = static_cast<const A *>(left) + start * step_a;
            const B *b = static_cast<const B *>(right) + start * step_b;
            if (!packed_a) {
                gather(sizeof(A), reinterpret_cast<const char *>(a), some_a, 1, count, 0, step_a);
                a = reinterpret_cast<const A *>(some_a);
            }
            if (!packed_b) {
                gather(sizeof(B), reinterpret_cast<const char *>(b), some_b, 1, count, 0, step_b);
                b = reinterpret_cast<const B *>(some_b);
            }
            pair_steps<Op, A, B>(a, step_a != 0, b, step_b != 0, static_cast<Out *>(target) + start, count);
        }
        return;
    }
#endif
    pair_steps<Op, A, B>(left, step_a, right, step_b, target, size);
}

template<class Op, class A, class B> void portable(
        const void *a, Py_ssize_t step_a, const void *b, Py_ssize_t step_b, void *out, Py_ssize_t size) {
    pair_run<Op, A, B>(a, step_a, b, step_b, out, size);
}
#if PAIRS_AVX2
template<class Op, class A, class B> __attribute__((target("avx2"))) void wide(
        const void *a, Py_ssize_t step_a, const void *b, Py_ssize_t step_b, void *out, Py_ssize_t size) {
    pair_run<Op, A, B>(a, step_a, b, step_b, out, size);
}
#endif

template<class Op, class A, class B>
#if defined(__GNUC__) && !defined(__clang__)
__attribute__((optimize("no-tree-vectorize", "no-unroll-loops")))
#endif
void brief(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b,
           void *target, Py_ssize_t size) {
    using T = typename Op::template in<A, B>;
    const A *a = static_cast<const A *>(left);
    const B *b = static_cast<const B *>(right);
    auto *out = static_cast<pair_result<Op, A, B> *>(target);
    PAIRS_PLAIN
    for (Py_ssize_t i = 0; i < size; ++i, a += step_a, b += step_b)
        out[i] = Op::of(PAIRS_OPERAND(A, *a), PAIRS_OPERAND(B, *b));
}

// Every loop of one operation, by the kinds of its operands.
#define PAIRS_ALL(form, op) \
    {{form<op, double, double>, form<op, double, int64_t>, form<op, double, unsigned char>}, \
     {form<op, int64_t, double>, form<op, int64_t, int64_t>, form<op, int64_t, unsigned char>}, \
     {form<op, unsigned char, double>, form<op, unsigned char, int64_t>, \
      form<op, unsigned char, unsigned char>}}
#define PAIRS_WHOLE(form, op) \
    {{nullptr, nullptr, nullptr}, \
     {nullptr, form<op, int64_t, int64_t>, form<op, int64_t, unsigned char>}, \
     {nullptr, form<op, unsigned char, int64_t>, form<op, unsigned char, unsigned char>}}

struct plane {
    const char *a, *b;
    char *out;
    Py_ssize_t rows, size;
    Py_ssize_t row_a, row_b, row_out;
    Py_ssize_t step_a, step_b, step_out;
};

// Eight bytes of any type. Without may_alias, a compiler that sees doubles written
// as integers may read the doubles too early.
#if defined(__GNUC__) || defined(__clang__)
struct __attribute__((may_alias)) word { uint64_t bits; };
#else
struct word { uint64_t bits; };
#endif

// Left to themselves, compilers turn a stepped copy into slower vector code.
#if defined(__GNUC__) && !defined(__clang__)
#define PAIRS_BY_HAND __attribute__((optimize("no-tree-vectorize")))
#else
#define PAIRS_BY_HAND
#endif

template<class T>
PAIRS_INLINE void copy_row(const T *from, Py_ssize_t from_step, T *to, Py_ssize_t to_step, Py_ssize_t size) {
#if defined(_WIN32) && defined(__clang__)
    // It would find each place from the one before, and wait for it. This hides the steps.
    Py_ssize_t from_three = 3 * from_step, to_three = 3 * to_step;
    __asm__("" : "+r"(from_three), "+r"(to_three));
    for (; size >= 4; size -= 4, from += 4 * from_step, to += 4 * to_step) {
        const T a = from[0], b = from[from_step], c = from[2 * from_step], d = from[from_three];
        to[0] = a, to[to_step] = b, to[2 * to_step] = c, to[to_three] = d;
    }
#endif
    for (; size >= 4; size -= 4, from += 4 * from_step, to += 4 * to_step) {
        const T a = from[0], b = from[from_step], c = from[2 * from_step], d = from[3 * from_step];
        to[0] = a, to[to_step] = b, to[2 * to_step] = c, to[3 * to_step] = d;
    }
    PAIRS_PLAIN
    for (Py_ssize_t i = 0; i < size; ++i) to[i * to_step] = from[i * from_step];
}

// Rows of a few elements. Knowing how many leaves no loop to set up for each row. With
// `Truth`, bytes from elsewhere become 0 or 1 on the way.
template<class T> PAIRS_INLINE T truth_of(T x) { return x; }
template<> PAIRS_INLINE unsigned char truth_of(unsigned char x) { return x != 0; }
// Eight at once: adding 127 carries into the top bit of every byte that isn't 0.
PAIRS_INLINE uint64_t truth_of_eight(uint64_t x) {
    constexpr uint64_t most = 0x7f7f7f7f7f7f7f7f;
    return (((x & most) + most) | x) >> 7 & 0x0101010101010101;
}
template<int Count, bool Truth, class T>
PAIRS_BY_HAND void copy_few(const T *from, Py_ssize_t from_row, Py_ssize_t from_step, T *to, Py_ssize_t to_row,
                            Py_ssize_t to_step, Py_ssize_t rows) {
#if defined(_WIN32) && defined(__clang__)
    // It would go one byte at a time. Elsewhere this makes other calls slower.
    if (from_step == 1 && to_step == 1 && (!Truth || Count <= 8)) {
        for (Py_ssize_t i = 0; i < rows; ++i, from += from_row, to += to_row) {
            T some[Count];
            std::memcpy(some, from, sizeof(some));
            if constexpr (Truth && Count <= 8) {
                uint64_t x = 0;
                std::memcpy(&x, some, sizeof(some));
                x = truth_of_eight(x);
                std::memcpy(some, &x, sizeof(some));
            }
            std::memcpy(to, some, sizeof(some));
        }
        return;
    }
#endif
    for (Py_ssize_t i = 0; i < rows; ++i, from += from_row, to += to_row) {
        T some[Count];
        for (int k = 0; k < Count; ++k) some[k] = Truth ? truth_of(from[k * from_step]) : from[k * from_step];
        for (int k = 0; k < Count; ++k) to[k * to_step] = some[k];
    }
}
template<bool Truth = false, class T>
inline bool few_columns(const T *from, Py_ssize_t from_row, Py_ssize_t from_step, T *to, Py_ssize_t to_row,
                        Py_ssize_t to_step, Py_ssize_t rows, Py_ssize_t size) {
    using few = void (*)(const T *, Py_ssize_t, Py_ssize_t, T *, Py_ssize_t, Py_ssize_t, Py_ssize_t);
    static const few table[] = {copy_few<2, Truth, T>, copy_few<3, Truth, T>, copy_few<4, Truth, T>,
                                copy_few<5, Truth, T>, copy_few<6, Truth, T>, copy_few<7, Truth, T>,
                                copy_few<8, Truth, T>, copy_few<9, Truth, T>};
    if (size < 2 || size > 9) return false;
    table[size - 2](from, from_row, from_step, to, to_row, to_step, rows);
    return true;
}

// Copy `rows` rows between a stepped layout and consecutive elements.
template<class T>
PAIRS_INLINE void gather(const char *from, char *packed, Py_ssize_t rows, Py_ssize_t size,
                         Py_ssize_t row_step, Py_ssize_t step) {
    const T *source = reinterpret_cast<const T *>(from);
    T *target = reinterpret_cast<T *>(packed);
    if (rows >= 4 && few_columns(source, row_step, step, target, size, 1, rows, size)) return;
    for (Py_ssize_t row = 0; row < rows; ++row)
        copy_row(source + row * row_step, step, target + row * size, 1, size);
}

template<class T>
PAIRS_INLINE void spread(const char *packed, char *to, Py_ssize_t rows, Py_ssize_t size,
                         Py_ssize_t row_step, Py_ssize_t step) {
    const T *source = reinterpret_cast<const T *>(packed);
    T *target = reinterpret_cast<T *>(to);
    if (rows >= 4 && few_columns(source, size, 1, target, row_step, step, rows, size)) return;
    for (Py_ssize_t row = 0; row < rows; ++row)
        copy_row(source + row * size, 1, target + row * row_step, step, size);
}

// A column beside a short row: each value fills a row. It is written in whole groups,
// and what runs over is written again by the next row, or falls in the spare room.
constexpr Py_ssize_t spare = 8;
template<class T>
inline void repeat(const char *from, char *packed, Py_ssize_t rows, Py_ssize_t size, Py_ssize_t row_step) {
    constexpr int group = sizeof(T) == 1 ? 8 : 4;
    const T *source = reinterpret_cast<const T *>(from);
    T *target = reinterpret_cast<T *>(packed);
    for (Py_ssize_t row = 0; row < rows; ++row, target += size) {
        const T same = source[row * row_step];
        Py_ssize_t i = 0;
        do {
            for (int j = 0; j < group; ++j) target[i + j] = same;
            i += group;
        } while (i < size);
    }
}

PAIRS_BY_HAND inline void gather(int width, const char *from, char *packed, Py_ssize_t rows,
                                 Py_ssize_t size, Py_ssize_t row_step, Py_ssize_t step) {
    if (width == 1) gather<unsigned char>(from, packed, rows, size, row_step, step);
    else gather<word>(from, packed, rows, size, row_step, step);
}

PAIRS_BY_HAND inline void spread(int width, const char *packed, char *to, Py_ssize_t rows,
                                 Py_ssize_t size, Py_ssize_t row_step, Py_ssize_t step) {
    if (width == 1) spread<unsigned char>(packed, to, rows, size, row_step, step);
    else spread<word>(packed, to, rows, size, row_step, step);
}

inline void pack(int width, const char *from, char *packed, Py_ssize_t rows, Py_ssize_t size,
                 Py_ssize_t row_step, Py_ssize_t step) {
    if (step) gather(width, from, packed, rows, size, row_step, step);
    else if (width == 1) repeat<unsigned char>(from, packed, rows, size, row_step);
    else repeat<word>(from, packed, rows, size, row_step);
}

// The same for rows that may be long and packed. Not in the functions above, for the shortest
// rows would be slower.
PAIRS_INLINE void copy_lines(const char *from, Py_ssize_t from_row, char *to, Py_ssize_t to_row, Py_ssize_t rows, Py_ssize_t size) {
    for (Py_ssize_t row = 0; row < rows; ++row) std::memcpy(to + row * to_row, from + row * from_row, size);
}
PAIRS_INLINE void pack_long(int width, const char *from, char *packed, Py_ssize_t rows, Py_ssize_t size,
                            Py_ssize_t row_step, Py_ssize_t step) {
    if (step == 1 && size >= short_row) copy_lines(from, row_step * width, packed, size * width, rows, size * width);
    else pack(width, from, packed, rows, size, row_step, step);
}
PAIRS_INLINE void spread_long(int width, const char *packed, char *to, Py_ssize_t rows, Py_ssize_t size,
                              Py_ssize_t row_step, Py_ssize_t step) {
    if (step == 1 && size >= short_row) copy_lines(packed, size * width, to, row_step * width, rows, size * width);
    else spread(width, packed, to, rows, size, row_step, step);
}

// Lines that are finished together when the result lies across them.
constexpr Py_ssize_t tile = 8, tile_size = 64;

// Write a tile of rows as columns, `step` elements from one line of the output to the next.
template<class T>
PAIRS_INLINE void turn(const T *from, T *to, Py_ssize_t size, Py_ssize_t step) {
    for (Py_ssize_t i = 0; i < size; ++i, ++from, to += step) {
        const T a = from[0], b = from[tile_size], c = from[2 * tile_size], d = from[3 * tile_size];
        const T e = from[4 * tile_size], f = from[5 * tile_size], g = from[6 * tile_size], h = from[7 * tile_size];
        to[0] = a, to[1] = b, to[2] = c, to[3] = d, to[4] = e, to[5] = f, to[6] = g, to[7] = h;
    }
}
PAIRS_BY_HAND inline void turn(int width, const char *from, char *to, Py_ssize_t size, Py_ssize_t step) {
    if (width == 1) {
        const auto *bytes = reinterpret_cast<const unsigned char *>(from);
        auto *lines = reinterpret_cast<unsigned char *>(to);
        const Py_ssize_t done = native::turn(bytes, tile_size, lines, size, step);
        turn(bytes + done, lines + done * step, size - done, step);
    } else turn(reinterpret_cast<const word *>(from), reinterpret_cast<word *>(to), size, step);
}

// The inputs lie along the rows and the result across them. Returns the rows done.
inline Py_ssize_t pair_tiles(kernel run, const plane &p, int width_a, int width_b, int width_out) {
    alignas(32) char done[tile * tile_size * 8];
    Py_ssize_t row = 0;
    for (; row + tile <= p.rows; row += tile)
        for (Py_ssize_t i = 0; i < p.size; i += tile_size) {
            const Py_ssize_t size = std::min(tile_size, p.size - i);
            for (Py_ssize_t k = 0; k < tile; ++k)
                run(p.a + ((row + k) * p.row_a + i * p.step_a) * width_a, p.step_a,
                    p.b + ((row + k) * p.row_b + i * p.step_b) * width_b, p.step_b,
                    done + k * tile_size * width_out, size);
            turn(width_out, done, p.out + (row + i * p.step_out) * width_out, size, p.step_out);
        }
    return row;
}

// Bytes go so many at a time that they need a longer row than others, so a few rows are
// packed together. It shares nothing with pair_plane, or compilers would no longer make
// the functions there one with it, and short rows would be slower.
#if defined(_MSC_VER) && !defined(__clang__)
constexpr Py_ssize_t long_bytes = 5 * short_row;
#else
constexpr Py_ssize_t long_bytes = 2 * short_row;
#endif
inline void byte_rows(kernel run, const plane &p) {
    using byte = unsigned char;
    alignas(32) char left[pair_block + spare], right[pair_block + spare], done[pair_block];
    const Py_ssize_t group = pair_block / p.size;
    const auto packed = [&](const char *from, char *to, Py_ssize_t rows, Py_ssize_t row, Py_ssize_t step) -> const char * {
        if (step == 1 && row == p.size) return from;
        if (step == 1) copy_lines(from, row, to, p.size, rows, p.size);
        else if (step) gather<byte>(from, to, rows, p.size, row, step);
        else repeat<byte>(from, to, rows, p.size, row);
        return to;
    };
    const bool dense = p.step_out == 1 && p.row_out == p.size;
    for (Py_ssize_t row = 0; row < p.rows; row += group) {
        const Py_ssize_t rows = std::min(group, p.rows - row);
        char *out = p.out + row * p.row_out;
        const char *a = packed(p.a + row * p.row_a, left, rows, p.row_a, p.step_a);
        const char *b = packed(p.b + row * p.row_b, right, rows, p.row_b, p.step_b);
        run(a, 1, b, 1, dense ? out : done, rows * p.size);
        if (p.step_out != 1) spread<byte>(done, out, rows, p.size, p.row_out, p.step_out);
        else if (!dense) copy_lines(done, p.size, out, p.row_out, rows, p.size);
    }
}

// Run one loop over a plane. The widths are the bytes per element.
inline void pair_plane(kernel run, plane p, int width_a, int width_b, int width_out) {
    if (p.row_out == 1 && p.step_out != 1 && p.size >= short_row && p.rows >= tile) {
        const Py_ssize_t row = pair_tiles(run, p, width_a, width_b, width_out);
        p.a += row * p.row_a * width_a, p.b += row * p.row_b * width_b, p.out += row * width_out;
        p.rows -= row;
    }
    if (p.rows == 1 || p.size >= short_row) {
        if (p.rows > 1 && p.size < long_bytes && width_a + width_b + width_out == 3) return byte_rows(run, p);
        for (Py_ssize_t row = 0; row < p.rows; ++row) {
            const char *a = p.a + row * p.row_a * width_a, *b = p.b + row * p.row_b * width_b;
            char *out = p.out + row * p.row_out * width_out;
            if (p.step_out == 1) {
                run(a, p.step_a, b, p.step_b, out, p.size);
                continue;
            }
            alignas(32) char done[pair_block * 8];
            for (Py_ssize_t i = 0; i < p.size; i += pair_block) {
                const Py_ssize_t count = p.size - i < pair_block ? p.size - i : pair_block;
                run(a + i * p.step_a * width_a, p.step_a, b + i * p.step_b * width_b, p.step_b,
                    done, count);
                spread(width_out, done, out + i * p.step_out * width_out, 1, count, 0, p.step_out);
            }
        }
        return;
    }
    alignas(32) char left[(pair_block + spare) * 8], right[(pair_block + spare) * 8], done[pair_block * 8];
    const Py_ssize_t group = pair_block / p.size;
    const bool one_a = !p.step_a && !p.row_a, one_b = !p.step_b && !p.row_b;
    const bool dense_a = one_a || (p.step_a == 1 && p.row_a == p.size);
    const bool dense_b = one_b || (p.step_b == 1 && p.row_b == p.size);
    const bool dense_out = p.step_out == 1 && p.row_out == p.size;
    for (Py_ssize_t row = 0; row < p.rows; row += group) {
        const Py_ssize_t rows = p.rows - row < group ? p.rows - row : group;
        const char *a = p.a + row * p.row_a * width_a, *b = p.b + row * p.row_b * width_b;
        char *out = p.out + row * p.row_out * width_out;
        // A single value stays one, and a row that repeats is packed only once.
        if (!dense_a && (p.row_a || !row)) pack(width_a, a, left, rows, p.size, p.row_a, p.step_a);
        if (!dense_b && (p.row_b || !row)) pack(width_b, b, right, rows, p.size, p.row_b, p.step_b);
        run(dense_a ? a : left, !one_a, dense_b ? b : right, !one_b, dense_out ? out : done, rows * p.size);
        if (!dense_out) spread(width_out, done, out, rows, p.size, p.row_out, p.step_out);
    }
}

inline Py_ssize_t distance(Py_ssize_t step) { return step < 0 ? -step : step; }

// Line up two operands and an output, then run the loop over them in planes. `run` is
// a loop, or anything else that has a pair_plane of its own.
template<class Run>
inline void pair_walk(Run run, const nvarray_side *left, const nvarray_side *right,
                      void *target, int width_out, const Py_ssize_t *out_steps,
                      const Py_ssize_t *dims, int ndim) noexcept {
    const int width_a = left->kind == 2 ? 1 : 8, width_b = right->kind == 2 ? 1 : 8;

    // Join axes that all three arrays walk as one, and drop axes of length one.
    // The output is walked forward, unless both inputs run backward.
    struct axis { Py_ssize_t size, a, b, out; } axes[4];
    int count = 0;
    Py_ssize_t first_a = 0, first_b = 0, first_out = 0;
    for (int i = 0; i < ndim; ++i) {
        axis next = {dims[i], left->steps[i], right->steps[i], out_steps[i]};
        if (next.size == 0) return;
        if (next.size == 1) continue;
        if (next.out < 0 ? next.a >= 0 || next.b >= 0 : next.a < 0 && next.b < 0) {
            first_a += (next.size - 1) * next.a;
            first_b += (next.size - 1) * next.b;
            first_out += (next.size - 1) * next.out;
            next.a = -next.a, next.b = -next.b, next.out = -next.out;
        }
        axis *last = count ? &axes[count - 1] : nullptr;
        if (last && last->a == next.size * next.a && last->b == next.size * next.b &&
            last->out == next.size * next.out) {
            *last = {last->size * next.size, next.a, next.b, next.out};
        } else {
            axes[count++] = next;
        }
    }
    while (count < 2) {
        for (int i = count; i > 0; --i) axes[i] = axes[i - 1];
        axes[0] = {1, 0, 0, 0};
        ++count;
    }
    // Walk memory in order. The axis with the shortest steps goes innermost. Steps of the
    // inputs count more, for a result that lies across them is written in tiles.
    const auto reach_of = [](const axis &x) { return 4 * (distance(x.a) + distance(x.b)) + distance(x.out); };
    for (int i = 1; i < count; ++i) {
        const axis moving = axes[i];
        const Py_ssize_t reach = reach_of(moving);
        int j = i;
        while (j > 0 && moving.size > 1 && axes[j - 1].size > 1 && reach_of(axes[j - 1]) < reach) {
            axes[j] = axes[j - 1];
            --j;
        }
        axes[j] = moving;
    }

    const axis &inner = axes[count - 1];
    const char *a = static_cast<const char *>(left->data) + first_a * width_a;
    const char *b = static_cast<const char *>(right->data) + first_b * width_b;
    char *out = static_cast<char *>(target) + first_out * width_out;
    // Long columns side by side in the result go some rows at a time, to stay in the cache.
    constexpr Py_ssize_t some = 128;
    Py_ssize_t columns = 1, length = inner.size;
    for (int i = 0; i < count - 1; ++i) columns *= axes[i].size;
    if (inner.out > 1 && inner.out == columns && columns <= tile_size && length > 4 * some) length = some;
    const auto walk = [&](Py_ssize_t at_a, Py_ssize_t at_b, Py_ssize_t at_out, Py_ssize_t rows, const axis &row) {
        pair_plane(run, {a + at_a * width_a, b + at_b * width_b, out + at_out * width_out,
                         rows, length, row.a, row.b, row.out, inner.a, inner.b, inner.out},
                   width_a, width_b, width_out);
    };
    // The axes between the first and the last one.
    const axis none = {1, 0, 0, 0}, first = axes[0];
    const axis x = count > 2 ? axes[1] : none, y = count > 3 ? axes[2] : none;
    if (count > 2 && first.size >= tile && x.size * y.size * inner.size <= tile_size) {
        // Many small blocks. Take the same row of a lot of them at once.
        for (Py_ssize_t start = 0; start < first.size; start += some)
            for (Py_ssize_t i = 0; i < x.size; ++i)
                for (Py_ssize_t j = 0; j < y.size; ++j)
                    walk(start * first.a + i * x.a + j * y.a, start * first.b + i * x.b + j * y.b,
                         start * first.out + i * x.out + j * y.out, std::min(some, first.size - start), first);
        return;
    }
    const axis &row = axes[count - 2];
    const axis &outer = count > 2 ? axes[count - 3] : none, &outermost = count > 3 ? first : none;
    for (Py_ssize_t start = 0; start < inner.size; start += some) {
        length = length < inner.size ? std::min(some, inner.size - start) : inner.size;
        for (Py_ssize_t i = 0; i < outermost.size; ++i)
            for (Py_ssize_t j = 0; j < outer.size; ++j)
                walk(start * inner.a + i * outermost.a + j * outer.a, start * inner.b + i * outermost.b + j * outer.b,
                     start * inner.out + i * outermost.out + j * outer.out, row.size, row);
        if (length == inner.size) return;
    }
}

}  // namespace

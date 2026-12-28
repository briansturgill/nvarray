// Reductions: sums, products, extremes, truth and counts over any axes.
//
//   switch     The caller picks one loop from a table of operations and types.
//   calculate  Axes go in memory order, the closest elements innermost. Neighbours
//              that are really one longer axis are joined. Then one loop takes the
//              two innermost axes at a time: rows() when the inner one is folded,
//              and columns() when it is kept.
//   tail       There is none. Every layout is one of those two loops.
//
// Sums come out as NumPy's do, to the last bit: pairwise in rows, in order in columns.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "fold.h"
#include "error_state.h"
#include "pairs.h"

#include <algorithm>
#include <cmath>
#include <cstring>
#include <cstdlib>
#include <limits>
#include <utility>

namespace {

using byte = unsigned char;
using uint = uint64_t;

constexpr Py_ssize_t lanes = 8;

// Whole numbers wrap, so they are added and multiplied without a sign.
PAIRS_INLINE double unsign(double x) { return x; }
PAIRS_INLINE uint unsign(int64_t x) { return uint(x); }

// An operation says what to start from, what an element counts for and how two
// results join. `state` is what it joins in, and `same` says whether that is one
// value at a time, so that the order can change.
template<class T> struct sum {
    using state = T;
    static constexpr T start() { return T(0); }
    template<class A> static PAIRS_INLINE T load(A x, double) { return converted<T>(value(x)); }
    static PAIRS_INLINE T join(T a, T b) { return T(unsign(a) + unsign(b)); }
};

template<class T> struct product {
    using state = T;
    static constexpr T start() { return T(1); }
    template<class A> static PAIRS_INLINE T load(A x, double) { return converted<T>(value(x)); }
    static PAIRS_INLINE T join(T a, T b) { return T(unsign(a) * unsign(b)); }
};

struct sum_but_nan : sum<double> {
    static PAIRS_INLINE double load(double x, double) { return PAIRS_CHOOSE(x == x, x, 0.0); }
};

struct squares : sum<double> {
    template<class A> static PAIRS_INLINE double load(A x, double center) {
        const double distance = converted<double>(value(x)) - center;
        return distance * distance;
    }
};

struct own_squares : squares {};

struct count {
    using state = int64_t;
    static constexpr int64_t start() { return 0; }
    template<class A> static PAIRS_INLINE int64_t load(A x, double) { return x != 0; }
    static PAIRS_INLINE int64_t join(int64_t a, int64_t b) { return a + b; }
};

// A NaN stays once it is met, and of equals the first stays. For a long run it is
// quicker to look for the extreme alone, and to keep a mark of the NaNs beside it.
struct minimum_float {
    static constexpr bool marks_nan = true;
    static PAIRS_INLINE bool beats(double x, double best) { return x < best; }
    using state = double;
    static constexpr double start() { return std::numeric_limits<double>::infinity(); }
    static PAIRS_INLINE double load(double x, double) { return x; }
    static PAIRS_INLINE double join(double a, double b) {
        const double other = PAIRS_CHOOSE(b == b, a, b);
        return PAIRS_CHOOSE(b < a, b, other);
    }
};
struct maximum_float : minimum_float {
    static PAIRS_INLINE bool beats(double x, double best) { return x > best; }
    static constexpr double start() { return -std::numeric_limits<double>::infinity(); }
    static PAIRS_INLINE double join(double a, double b) {
        const double other = PAIRS_CHOOSE(b == b, a, b);
        return PAIRS_CHOOSE(b > a, b, other);
    }
};

// These start from NaN, which anything else replaces. Here the mark is for numbers.
struct minimum_but_nan : minimum_float {
    static constexpr bool marks_nan = false;
    static constexpr double start() { return std::numeric_limits<double>::quiet_NaN(); }
    static PAIRS_INLINE double join(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, a, b);
        return PAIRS_CHOOSE(b < a, b, other);
    }
};
struct maximum_but_nan : minimum_but_nan {
    static PAIRS_INLINE bool beats(double x, double best) { return x > best; }
    static PAIRS_INLINE double join(double a, double b) {
        const double other = PAIRS_CHOOSE(a == a, a, b);
        return PAIRS_CHOOSE(b > a, b, other);
    }
};

struct minimum_int {
    using state = int64_t;
    static constexpr int64_t start() { return INT64_MAX; }
    static PAIRS_INLINE int64_t load(int64_t x, double) { return x; }
    static PAIRS_INLINE int64_t join(int64_t a, int64_t b) { return b < a ? b : a; }
};
struct maximum_int : minimum_int {
    static constexpr int64_t start() { return INT64_MIN; }
    static PAIRS_INLINE int64_t join(int64_t a, int64_t b) { return b > a ? b : a; }
};

struct every {
    using state = byte;
    static constexpr byte start() { return 1; }
    template<class A> static PAIRS_INLINE byte load(A x, double) { return x != 0; }
    static PAIRS_INLINE byte join(byte a, byte b) { return a & b; }
};
struct some : every {
    static constexpr byte start() { return 0; }
    static PAIRS_INLINE byte join(byte a, byte b) { return a | b; }
};

// Bools multiplied into a whole number.
struct every_one : every { using state = int64_t; };

template<class Op> struct is_extreme : std::is_base_of<minimum_float, Op> {};
template<class Op> struct is_sum : std::is_base_of<sum<double>, Op> {};
template<class Op> struct is_truth : std::is_base_of<every, Op> {};

// The two innermost axes, `count` of the outer one and `size` of the inner one.
// `row` and `step` move through the source, and `out_row` and `out_step` through the
// result and the centers. An output step is 0 along a folded axis.
struct patch {
    Py_ssize_t count, size, row, step, out_row, out_step;
};

// NumPy's pairwise sum: eight at a time up to 128 elements, and halves above that.
template<class Op, class A>
PAIRS_INLINE double add_block(const A *a, Py_ssize_t step, Py_ssize_t size, double center) {
    if (size < lanes) {
        double total = -0.0;
        for (Py_ssize_t i = 0; i < size; ++i) total += Op::load(a[i * step], center);
        return total;
    }
    double part[lanes];
    for (Py_ssize_t k = 0; k < lanes; ++k) part[k] = Op::load(a[k * step], center);
    Py_ssize_t i = lanes;
    for (; i + lanes <= size; i += lanes)
        for (Py_ssize_t k = 0; k < lanes; ++k) part[k] += Op::load(a[(i + k) * step], center);
    double total = ((part[0] + part[1]) + (part[2] + part[3])) + ((part[4] + part[5]) + (part[6] + part[7]));
    for (; i < size; ++i) total += Op::load(a[i * step], center);
    return total;
}

// Trues are counted in bytes, which hold 255 of them before they are full.
template<class Op, class A> struct counts_trues
    : std::integral_constant<bool, std::is_same<A, byte>::value && (std::is_same<Op, sum<int64_t>>::value ||
                                                                    std::is_same<Op, count>::value)> {};

// Eight bytes at a time, each of them a count of its own up to 255.
PAIRS_INLINE int64_t count_words(const word *a, Py_ssize_t size) {
    constexpr uint low = 0x0101010101010101, most = 0x7f7f7f7f7f7f7f7f, half = 0x00ff00ff00ff00ff;
    int64_t total = 0;
    for (Py_ssize_t start = 0; start < size; start += 255) {
        const Py_ssize_t stop = std::min<Py_ssize_t>(start + 255, size);
        uint counts = 0;
        // Adding carries into the top bit of every byte that isn't zero.
        for (Py_ssize_t i = start; i < stop; ++i) counts += (((a[i].bits & most) + most) | a[i].bits) >> 7 & low;
        counts = (counts & half) + (counts >> 8 & half);
        total += int64_t((counts * 0x0001000100010001) >> 48);
    }
    return total;
}

PAIRS_INLINE int64_t count_trues(const byte *a, Py_ssize_t step, Py_ssize_t size) {
    constexpr Py_ssize_t width = 32;
    int64_t total = 0;
#if defined(__clang__)
    constexpr Py_ssize_t brief = width;  // it does well with the loops below
#else
    constexpr Py_ssize_t brief = 4 * width;
#endif
    if (step != 1 && size >= 8 && size < brief) {
        // Four counts at a time don't have to wait for each other.
        int64_t part[4] = {};
        for (; size >= 4; size -= 4, a += 4 * step)
            for (Py_ssize_t k = 0; k < 4; ++k) part[k] += a[k * step] != 0;
        for (Py_ssize_t i = 0; i < size; ++i) total += a[i * step] != 0;
        return total + part[0] + part[1] + part[2] + part[3];
    }
    if (step == 1) {
        total = count_words(reinterpret_cast<const word *>(a), size / 8);
        a += size - size % 8, size %= 8;
    }
    while (size >= width) {
        byte part[width] = {};
        const Py_ssize_t times = std::min<Py_ssize_t>(size / width, 255);
        for (Py_ssize_t i = 0; i < times; ++i, a += width * step) {
            PAIRS_LOOP
            for (Py_ssize_t k = 0; k < width; ++k) part[k] = byte(part[k] + (a[k * step] != 0));
        }
        for (Py_ssize_t k = 0; k < width; ++k) total += part[k];
        size -= times * width;
    }
    for (Py_ssize_t i = 0; i < size; ++i) total += a[i * step] != 0;
    return total;
}

PAIRS_INLINE void count_trues_down(const byte *a, int64_t *out, const patch &p) {
    constexpr Py_ssize_t width = 256;
    for (Py_ssize_t start = 0; start < p.size; start += width) {
        const Py_ssize_t size = std::min(p.size - start, width);
        const byte *row = a + start * p.step;
        for (Py_ssize_t left = p.count; left > 0; left -= 255) {
            byte part[width] = {};
            for (Py_ssize_t i = std::min<Py_ssize_t>(left, 255); i > 0; --i, row += p.row) {
                if (p.step == 1) {
                    PAIRS_LOOP
                    for (Py_ssize_t k = 0; k < size; ++k) part[k] = byte(part[k] + (row[k] != 0));
                } else {
                    for (Py_ssize_t k = 0; k < size; ++k) part[k] = byte(part[k] + (row[k * p.step] != 0));
                }
            }
            for (Py_ssize_t k = 0; k < size; ++k) out[(start + k) * p.out_step] += part[k];
        }
    }
}

template<class Op, class A>
PAIRS_INLINE double add_pairwise(const A *a, Py_ssize_t step, Py_ssize_t size, double center) {
    // The halves, without recursion: a stack of sizes still to do, and of sums that
    // wait for their other half.
    double waiting[64];
    Py_ssize_t left[64];
    int depth = 0, sums = 0;
    bool second[64];
    Py_ssize_t now = size;
    for (;;) {
        while (now > 128) {
            const Py_ssize_t half = now / 2 - now / 2 % lanes;
            left[depth] = now - half, second[depth++] = false;
            now = half;
        }
        double total = add_block<Op>(a, step, now, center);
        a += now * step;
        while (depth && second[depth - 1]) total = waiting[--sums] + total, --depth;
        if (!depth) return total;
        waiting[sums++] = total;
        second[depth - 1] = true;
        now = left[depth - 1];
    }
}

template<class Op>
PAIRS_INLINE double extreme(const double *a, Py_ssize_t step, Py_ssize_t size) {
    constexpr Py_ssize_t width = 32;
    constexpr bool up = std::is_base_of<maximum_float, Op>::value || std::is_base_of<maximum_but_nan, Op>::value;
    constexpr double start = up ? -std::numeric_limits<double>::infinity() : std::numeric_limits<double>::infinity();
    // Nothing beats a NaN and it beats nothing, but it always shows in a sum.
    double best = start, total = 0;
    Py_ssize_t i = 0;
    if (size >= width) {
        double part[width], sums[width];
        for (Py_ssize_t k = 0; k < width; ++k) part[k] = start, sums[k] = 0;
        for (; i + width <= size; i += width) {
            const double *here = a + i * step;
#if defined(_MSC_VER) && !defined(__clang__)
            // MSVC makes a vector of this, but only one thing at a time.
            double line[width];
            if (step != 1) {
                for (Py_ssize_t k = 0; k < width; ++k) line[k] = here[k * step];
                here = line;
            }
            for (Py_ssize_t k = 0; k < width; ++k)
                if (Op::beats(here[k], part[k])) part[k] = here[k];
            if (Op::marks_nan)
                for (Py_ssize_t k = 0; k < width; ++k) sums[k] += here[k];
#else
            PAIRS_LOOP
            for (Py_ssize_t k = 0; k < width; ++k) {
                const double x = here[k * step];
                part[k] = Op::beats(x, part[k]) ? x : part[k];
                if (Op::marks_nan) sums[k] += x;
            }
#endif
        }
        for (Py_ssize_t k = 0; k < width; ++k) {
            best = Op::beats(part[k], best) ? part[k] : best;
            total += sums[k];
        }
    }
    for (; i < size; ++i) {
        const double x = a[i * step];
        best = Op::beats(x, best) ? x : best;
        total += x;
    }
    if (Op::marks_nan && total != total) {
        // Or it was infinity less infinity.
        for (i = 0; i < size; ++i)
            if (a[i * step] != a[i * step]) return a[i * step];
    }
    if (!Op::marks_nan && best == start) {
        for (i = 0; i < size; ++i)
            if (a[i * step] == start) return start;
        return std::numeric_limits<double>::quiet_NaN();
    }
    if (best == 0)
        // 0.0 and -0.0 are equal, and the lanes don't know which came first.
        for (i = 0; i < size; ++i)
            if (a[i * step] == 0) return a[i * step];
    return best;
}

// Native code for 16 elements or more, or false if it can't tell. Where there are steps, a
// block at a time is packed first, and the last block starts early.
template<bool Largest, bool SkipNan>
bool long_extreme(const double *a, Py_ssize_t step, Py_ssize_t size, double *best) {
    // From either end, for the order makes no difference.
    if (step == 1 || step == -1) return native::run_best<Largest, SkipNan>(step == 1 ? a : a - (size - 1), size, best);
    constexpr Py_ssize_t block = 256;
    double packed[block];
    const Py_ssize_t some = std::min(block, size);
    for (Py_ssize_t i = 0; i < size; i += block) {
        double here;
        copy_row(a + std::min(i, size - some) * step, step, packed, 1, some);
        if (!native::run_best<Largest, SkipNan>(packed, some, &here)) return false;
        *best = i && (Largest ? *best > here : *best < here) ? *best : here;
    }
    return true;
}
template<class Op>
void long_extremes(const double *a, double *out, const patch &p) {
    constexpr bool up = std::is_base_of<maximum_float, Op>::value || std::is_base_of<maximum_but_nan, Op>::value;
    for (Py_ssize_t i = 0; i < p.count; ++i, a += p.row, out += p.out_row) {
        double best;
        // Infinity can also stand for nothing but NaNs.
        if (!long_extreme<up, !Op::marks_nan>(a, p.step, p.size, &best) || best == (up ? -HUGE_VAL : HUGE_VAL))
            best = extreme<Op>(a, p.step, p.size);
        // 0.0 and -0.0 are equal, and the first one counts.
        for (Py_ssize_t k = 0; best == 0 && k < p.size; ++k)
            if (a[k * p.step] == 0) {
                best = a[k * p.step];
                break;
            }
        *out = Op::join(*out, best);
    }
}

// One run of elements, joined to what came before.
template<class Op, class A>
PAIRS_INLINE typename Op::state run(typename Op::state so_far, const A *a, Py_ssize_t step, Py_ssize_t size,
                                    double center) {
    using S = typename Op::state;
    if constexpr (is_extreme<Op>::value) return Op::join(so_far, extreme<Op>(a, step, size));
    if constexpr (counts_trues<Op, A>::value) return so_far + count_trues(a, step, size);
    if (is_sum<Op>::value) {
        // NumPy converts other types 8,192 at a time, and adds up each lot.
        constexpr Py_ssize_t lot =
            std::is_same<A, double>::value || std::is_base_of<squares, Op>::value ? PY_SSIZE_T_MAX : 8192;
        for (; size > lot; a += lot * step, size -= lot)
            so_far = S(so_far + add_pairwise<Op>(a, step, lot, center));
        return S(so_far + (size <= 128 ? add_block<Op>(a, step, size, center) : add_pairwise<Op>(a, step, size, center)));
    }
    if (std::is_same<Op, product<double>>::value || size < 2 * lanes) {
        for (Py_ssize_t i = 0; i < size; ++i) so_far = Op::join(so_far, Op::load(a[i * step], center));
        return so_far;
    }
    if (is_truth<Op>::value) {
        // The answer is often known long before the end.
        constexpr Py_ssize_t look = 64;
        Py_ssize_t i = 0;
        for (; i < 4; ++i)
            if (Op::load(a[i * step], center) != Op::start()) return S(!Op::start());
        // Packed bools are all true if there is no zero byte.
        if (sizeof(A) == 1 && step == 1 && Op::start()) return S(!std::memchr(a, 0, size));
        for (; i + look <= size; i += look) {
            byte here = Op::start();
            for (Py_ssize_t k = 0; k < look; ++k) here = byte(Op::join(here, Op::load(a[(i + k) * step], center)));
            if (here != byte(Op::start())) return S(here);
        }
        for (; i < size; ++i) so_far = Op::join(so_far, Op::load(a[i * step], center));
        return so_far;
    }
    S part[lanes];
    for (Py_ssize_t k = 0; k < lanes; ++k) part[k] = Op::start();
    Py_ssize_t i = 0;
    for (; i + lanes <= size; i += lanes)
        for (Py_ssize_t k = 0; k < lanes; ++k) part[k] = Op::join(part[k], Op::load(a[(i + k) * step], center));
    S found = Op::start();
    for (Py_ssize_t k = 0; k < lanes; ++k) found = Op::join(found, part[k]);
    for (; i < size; ++i) found = Op::join(found, Op::load(a[i * step], center));
    return Op::join(so_far, found);
}

using folder = void (*)(const void *source, void *target, const double *centers, const patch &p);

// Truth is often settled early: once every answer has moved off its start, none can
// change again.
template<class Op>
PAIRS_INLINE bool settled(const typename Op::state *out, Py_ssize_t step, Py_ssize_t size) {
    if constexpr (is_truth<Op>::value) {
        if (step == 1 && sizeof(*out) == 1) return !std::memchr(out, Op::start(), size);
        for (Py_ssize_t k = 0; k < size; ++k)
            if (out[k * step] == Op::start()) return false;
        return true;
    }
    return false;
}

template<class Op, class A>
PAIRS_INLINE void rows(const A *a, typename Op::state *out, const double *centers, const patch &p) {
    constexpr bool centered = std::is_same<Op, squares>::value;
    if constexpr (is_extreme<Op>::value)
        // Apart, for calling a function makes rows of a few elements slower.
        if (p.size >= 16) return long_extremes<Op>(a, out, p);
        else if (p.size == 3) {  // points and triangles
            for (Py_ssize_t i = 0; i < p.count; ++i, a += p.row, out += p.out_row)
                *out = Op::join(Op::join(Op::join(*out, Op::load(a[0], 0.0)), Op::load(a[p.step], 0.0)),
                                Op::load(a[2 * p.step], 0.0));
            return;
        }
    for (Py_ssize_t i = 0; i < p.count; ++i, a += p.row, out += p.out_row) {
        if (is_truth<Op>::value && !p.out_row && *out != Op::start()) return;
        const double center = centered ? centers[i * p.out_row] : 0.0;
        *out = p.step == 1 ? run<Op>(*out, a, 1, p.size, center) : run<Op>(*out, a, p.step, p.size, center);
    }
}

template<class Op, class A, int Width>
PAIRS_INLINE void narrow(const A *a, typename Op::state *out, const double *centers, const patch &p) {
    // So few columns that they fit in registers.
    constexpr bool centered = std::is_same<Op, squares>::value;
    typename Op::state part[Width];
    double center[Width];
    for (int k = 0; k < Width; ++k) {
        part[k] = out[k * p.out_step];
        center[k] = centered ? centers[k * p.out_step] : 0.0;
    }
    for (Py_ssize_t i = 0; i < p.count; ++i, a += p.row)
        for (int k = 0; k < Width; ++k) part[k] = Op::join(part[k], Op::load(a[k * p.step], center[k]));
    for (int k = 0; k < Width; ++k) out[k * p.out_step] = part[k];
}

template<class Op, class A>
PAIRS_INLINE void join_four(const A *a, const A *b, const A *c, const A *d, typename Op::state *out,
                            const double *centers, Py_ssize_t size) {
    constexpr bool centered = std::is_same<Op, squares>::value;
    PAIRS_LOOP
    for (Py_ssize_t k = 0; k < size; ++k) {
        const double center = centered ? centers[k] : 0.0;
        out[k] = Op::join(Op::join(Op::join(Op::join(out[k], Op::load(a[k], center)), Op::load(b[k], center)),
                                   Op::load(c[k], center)), Op::load(d[k], center));
    }
}

template<class Op, class A>
PAIRS_INLINE void join_four_stepped(const A *a, typename Op::state *out, const double *centers, const patch &p) {
    A row[4][pair_block];
    for (Py_ssize_t start = 0; start < p.size; start += pair_block) {
        const Py_ssize_t size = std::min(p.size - start, pair_block);
        for (int n = 0; n < 4; ++n)
            for (Py_ssize_t k = 0; k < size; ++k) row[n][k] = a[n * p.row + (start + k) * p.step];
        join_four<Op>(row[0], row[1], row[2], row[3], out + start, centers + (centers ? start : 0), size);
    }
}

template<class Op, class A>
PAIRS_INLINE void columns(const A *a, typename Op::state *out, const double *centers, const patch &p) {
    constexpr bool centered = std::is_same<Op, squares>::value;
    if (!p.out_row) {
        switch (p.size) {
        case 1: return narrow<Op, A, 1>(a, out, centers, p);
        case 2: return narrow<Op, A, 2>(a, out, centers, p);
        case 3: return narrow<Op, A, 3>(a, out, centers, p);
        case 4: return narrow<Op, A, 4>(a, out, centers, p);
        }
    }
    Py_ssize_t i = 0;
    if (!p.out_row) {
        if constexpr (counts_trues<Op, A>::value) return count_trues_down(a, out, p);
        if (is_truth<Op>::value && settled<Op>(out, p.out_step, p.size)) return;
        // Four rows at a time touch each answer once instead of four times.
        if (p.out_step == 1)
            for (; i + 4 <= p.count; i += 4, a += 4 * p.row) {
                if (p.step == 1)
                    join_four<Op>(a, a + p.row, a + 2 * p.row, a + 3 * p.row, out, centers, p.size);
                else join_four_stepped<Op>(a, out, centers, p);
                if (is_truth<Op>::value && settled<Op>(out, 1, p.size)) return;
            }
    }
    for (; i < p.count; ++i, a += p.row, out += p.out_row) {
        const double *center = centered ? centers + i * p.out_row : nullptr;
        if (p.step == 1 && p.out_step == 1) {
            PAIRS_LOOP
            for (Py_ssize_t k = 0; k < p.size; ++k)
                out[k] = Op::join(out[k], Op::load(a[k], centered ? center[k] : 0.0));
        } else {
            for (Py_ssize_t k = 0; k < p.size; ++k)
                out[k * p.out_step] = Op::join(
                    out[k * p.out_step], Op::load(a[k * p.step], centered ? center[k * p.out_step] : 0.0));
        }
        if (is_truth<Op>::value && !p.out_row && i % 4 == 3 && settled<Op>(out, p.out_step, p.size)) return;
    }
}

template<class Op, class A>
PAIRS_INLINE void fold(const void *source, void *target, const double *centers, const patch &p) {
    const A *a = static_cast<const A *>(source);
    auto *out = static_cast<typename Op::state *>(target);
    if (p.out_step) columns<Op, A>(a, out, centers, p);
    else rows<Op, A>(a, out, centers, p);
}

template<class Op, class A>
void portable_fold(const void *source, void *target, const double *centers, const patch &p) {
    fold<Op, A>(source, target, centers, p);
}
#if PAIRS_AVX2
template<class Op, class A> __attribute__((target("avx2")))
void wide_fold(const void *source, void *target, const double *centers, const patch &p) {
    fold<Op, A>(source, target, centers, p);
}
#endif

#define ALL(form, op) {form<op, double>, form<op, int64_t>, form<op, byte>}
#define FLOATS(form, op) {form<op, double>, nullptr, nullptr}
#define TABLE(form) { \
    ALL(form, sum<double>), ALL(form, product<double>), \
    {form<minimum_float, double>, form<minimum_int, int64_t>, form<every, byte>}, \
    {form<maximum_float, double>, form<maximum_int, int64_t>, form<some, byte>}, \
    ALL(form, every), ALL(form, some), ALL(form, count), \
    FLOATS(form, sum_but_nan), FLOATS(form, minimum_but_nan), FLOATS(form, maximum_but_nan), \
    ALL(form, squares), ALL(form, own_squares), \
    {nullptr, form<sum<int64_t>, int64_t>, form<sum<int64_t>, byte>}, \
    {nullptr, form<product<int64_t>, int64_t>, form<every_one, byte>}}
constexpr int whole_sum = nvarray_fold_own_squares + 1, whole_product = whole_sum + 1, forms = whole_product + 1;

}  // namespace

const void *nvarray_fold_wide(int form, int kind) noexcept;

#if defined(PAIRS_WIDE_FILE)
const void *nvarray_fold_wide(int form, int kind) noexcept {
    static const folder table[forms][3] = TABLE(portable_fold);
    return &table[form][kind];
}
#else

namespace {

inline folder track(int form, int kind) {
    static const folder portable_table[forms][3] = TABLE(portable_fold);
#if PAIRS_AVX2
    static const folder wide_table[forms][3] = TABLE(wide_fold);
    if (nvarray_avx2_supported()) return wide_table[form][kind];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return *static_cast<const folder *>(nvarray_fold_wide(form, kind));
#endif
    return portable_table[form][kind];
}

struct axis {
    Py_ssize_t size, step, out_step;
};

template<class T> inline void fill(void *out, Py_ssize_t size, T start) {
    std::fill_n(static_cast<T *>(out), size, start);
}

void begin(int form, int kind, void *out, Py_ssize_t size) {
    switch (form) {
    case nvarray_fold_sum:
    case nvarray_fold_nansum:
    case nvarray_fold_squares:
    case nvarray_fold_own_squares: return fill(out, size, sum<double>::start());
    case nvarray_fold_product: return fill(out, size, 1.0);
    case nvarray_fold_minimum:
        return kind == 0 ? fill(out, size, minimum_float::start())
             : kind == 1 ? fill(out, size, minimum_int::start()) : fill(out, size, every::start());
    case nvarray_fold_maximum:
        return kind == 0 ? fill(out, size, maximum_float::start())
             : kind == 1 ? fill(out, size, maximum_int::start()) : fill(out, size, some::start());
    case nvarray_fold_all: return fill(out, size, every::start());
    case nvarray_fold_any: return fill(out, size, some::start());
    case nvarray_fold_nanmin:
    case nvarray_fold_nanmax: return fill(out, size, minimum_but_nan::start());
    case whole_product: return fill(out, size, int64_t(1));
    default: return fill(out, size, int64_t(0));
    }
}

// Line up the axes from the closest elements to the furthest, and join neighbours
// that carry on where the other stops. Returns how many are left.
int line_up(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded, axis *axes) {
    int count = 0;
    Py_ssize_t out_step = 1;
    for (int i = ndim - 1; i >= 0; --i) {
        const bool kept = !(folded >> i & 1);
        if (dims[i] != 1) axes[count++] = {dims[i], source->steps[i], kept ? out_step : 0};
        if (kept) out_step *= dims[i];
    }
    for (int i = 1; i < count; ++i)
        for (int k = i; k > 0 && std::abs(axes[k].step) < std::abs(axes[k - 1].step); --k)
            std::swap(axes[k], axes[k - 1]);
    int last = 0;
    for (int i = 1; i < count; ++i) {
        axis &inner = axes[last];
        const axis &next = axes[i];
        if (next.step == inner.step * inner.size && next.out_step == inner.out_step * inner.size &&
            !inner.out_step == !next.out_step)
            inner.size *= next.size;
        else axes[++last] = next;
    }
    return count ? last + 1 : 0;
}

// 0.0 and -0.0 are equal, so the first one in C order is the answer.
double first_zero(const nvarray_side *source, const Py_ssize_t *dims, int ndim) {
    Py_ssize_t size[4] = {1, 1, 1, 1}, step[4] = {0, 0, 0, 0};
    for (int i = 0; i < ndim; ++i) size[4 - ndim + i] = dims[i], step[4 - ndim + i] = source->steps[i];
    const double *data = static_cast<const double *>(source->data);
    for (Py_ssize_t i = 0; i < size[0]; ++i)
        for (Py_ssize_t j = 0; j < size[1]; ++j)
            for (Py_ssize_t k = 0; k < size[2]; ++k) {
                const double *row = data + i * step[0] + j * step[1] + k * step[2];
                for (Py_ssize_t n = 0; n < size[3]; ++n)
                    if (row[n * step[3]] == 0) return row[n * step[3]];
            }
    return 0.0;
}

}  // namespace

int nvarray_fold(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded,
                 int number, void *out, int op, const double *centers) noexcept {
    const int form = number == 1 && op == nvarray_fold_sum ? whole_sum
                   : number == 1 && op == nvarray_fold_product ? whole_product : op;
    Py_ssize_t size = 1, total = 1;
    for (int i = 0; i < ndim; ++i) {
        total *= dims[i];
        if (!(folded >> i & 1)) size *= dims[i];
    }
    begin(form, source->kind, out, size);
    if (total) {
        axis axes[4] = {{1, 1, 0}, {1, 0, 0}, {1, 0, 0}, {1, 0, 0}};
        const int count = line_up(source, dims, ndim, folded, axes);
        for (int i = count; i < 4; ++i) axes[i] = {1, 0, 0};
        const patch p = {axes[1].size, axes[0].size, axes[1].step, axes[0].step, axes[1].out_step, axes[0].out_step};
        const folder loop = track(form, source->kind);
        const Py_ssize_t from = source->kind == 2 ? 1 : 8;
        const Py_ssize_t to = op == nvarray_fold_all || op == nvarray_fold_any ||
                (source->kind == 2 && (op == nvarray_fold_minimum || op == nvarray_fold_maximum)) ? 1 : 8;
        // Comparing with a NaN sets a flag, which only squares and sums may leave.
        const bool squared = op == nvarray_fold_squares || op == nvarray_fold_own_squares;
        const bool quiet = source->kind == 0 && op >= nvarray_fold_minimum && !squared;
        const float_state before = quiet || squared ? read_state() : float_state();
        constexpr float_state all = state_invalid | state_zero | state_overflow;
        if (squared && (before & all)) write_state(before & ~all);
        for (Py_ssize_t i = 0; i < axes[3].size; ++i)
            for (Py_ssize_t j = 0; j < axes[2].size; ++j) {
                const Py_ssize_t place = i * axes[3].out_step + j * axes[2].out_step;
                loop(static_cast<const char *>(source->data) + (i * axes[3].step + j * axes[2].step) * from,
                     static_cast<char *>(out) + place * to, centers ? centers + place : nullptr, p);
            }
        const bool extreme = op == nvarray_fold_minimum || op == nvarray_fold_maximum ||
                             op == nvarray_fold_nanmin || op == nvarray_fold_nanmax;
        if (extreme && source->kind == 0 && size == 1 && count > 1) {
            double *answer = static_cast<double *>(out);
            if (*answer == 0) *answer = first_zero(source, dims, ndim);
        }
        // Looking first is quicker, but not where a NaN is to be expected.
        const bool expected = op == nvarray_fold_nanmin || op == nvarray_fold_nanmax;
        if (quiet && (expected || read_state() != before)) write_state(before);
        if (squared) {
            const float_state after = read_state();
            if (after != before) write_state(before);
            return (after & all) != 0;
        }
    }
    int missing = 0;
    if (op == nvarray_fold_nanmin || op == nvarray_fold_nanmax)
        for (Py_ssize_t i = 0; i < size; ++i) missing |= std::isnan(static_cast<const double *>(out)[i]);
    return missing;
}

namespace {

// Is `x` a better answer than `best`? The first NaN is better than anything.
template<bool Largest, class A> PAIRS_INLINE bool better(A x, A best) { return Largest ? x > best : x < best; }
PAIRS_INLINE bool is_nan(double x) { return x != x; }
template<class A> PAIRS_INLINE bool is_nan(A) { return false; }

// Where an element that is known to be there comes first. NaN finds the first NaN.
template<class A>
PAIRS_INLINE Py_ssize_t first_place(const A *a, Py_ssize_t step, Py_ssize_t size, A wanted) {
    constexpr Py_ssize_t look = 16;
    const bool nan = is_nan(wanted);
    Py_ssize_t place = 0;
    if (step == 1 && !nan) {
        for (place = native::passed(a, size, wanted); place >= 0 && place < size; ++place)
            if (a[place] == wanted) return place;
        place = 0;
    }
    for (;; place = std::min(place + look, size - look)) {
        A here[look];
        for (Py_ssize_t k = 0; k < look; ++k) here[k] = a[(place + k) * step] == wanted ? A(1) : A(0);
        if (nan)
            for (Py_ssize_t k = 0; k < look; ++k) here[k] = is_nan(a[(place + k) * step]);
        // As bits, for doubles have to be added one after the other.
        uint bits[look], met = 0;
        std::memcpy(bits, here, sizeof bits);
        for (Py_ssize_t k = 0; k < look; ++k) met |= bits[k];
        if (!met) continue;
        Py_ssize_t found = 0;
        for (Py_ssize_t k = look - 1; k >= 0; --k) found = here[k] != 0 ? k : found;
        return place + found;
    }
}

template<bool Largest, class A>
PAIRS_INLINE Py_ssize_t place_in_run(const A *a, Py_ssize_t step, Py_ssize_t size, A *best) {
    Py_ssize_t place = 0;
    if constexpr (std::is_same<A, byte>::value) {
        // The first true, or the first false.
        constexpr Py_ssize_t look = 32;
        Py_ssize_t i = 0;
        for (; i + look <= size; i += look) {
            byte found = 0;
            for (Py_ssize_t k = 0; k < look; ++k) found |= byte((a[(i + k) * step] != 0) == Largest);
            if (found) break;
        }
        while (i < size && (a[i * step] != 0) != Largest) ++i;
        *best = (i < size) == Largest;
        return i < size ? i : 0;
    } else if (size < 32) {
        A found = a[0];
        if (is_nan(found)) return *best = found, 0;
        for (Py_ssize_t i = 1; i < size; ++i) {
            const A x = a[i * step];
            if (is_nan(x)) return *best = x, i;
            place = better<Largest>(x, found) ? i : place;
            found = better<Largest>(x, found) ? x : found;
        }
        *best = found;
        return place;
    } else {
        // Find the block with the extreme, and then its place there.
        using Float = typename std::conditional<Largest, maximum_float, minimum_float>::type;
        using Int = typename std::conditional<Largest, maximum_int, minimum_int>::type;
        using Op = typename std::conditional<std::is_same<A, double>::value, Float, Int>::type;
        constexpr Py_ssize_t block = 512;
        const folder loop = track(Largest ? nvarray_fold_maximum : nvarray_fold_minimum, std::is_same<A, int64_t>::value);
        A found = 0;
        for (Py_ssize_t start = 0; start < size; start += block) {
            A here = Op::start();
            const Py_ssize_t some = std::min(block, size - start);
            // A run with steps is packed first, for its elements are looked at twice.
            const bool pack = step != 1 && (step != -1 || size <= block);
            const Py_ssize_t by = pack ? 1 : step;
            const A *run = a + start * step;
            A packed[block];
            if (pack) copy_row(run, step, packed, 1, some), run = packed;
            if (!native::run_best<Largest>(by == 1 ? run : run - (some - 1), some, &here))
                here = Op::start(), loop(run, &here, nullptr, {1, some, 0, by, 0, 0});
            if (pack && size <= block) return *best = here, first_place(packed, 1, size, here);
            if (!start || is_nan(here) || better<Largest>(here, found)) found = here, place = start;
            if (is_nan(here)) break;
        }
        *best = found;
        a += place * step, size -= place;
        // The last block is looked at from the end, so it can't be too short.
        const Py_ssize_t back = size < 32 ? 32 - size : 0;
        a -= back * step, size += back, place -= back;
        return place + (step == 1 ? first_place(a, 1, size, found) : first_place(a, step, size, found));
    }
}

template<bool Largest, class A>
void place_in_columns(const A *a, Py_ssize_t row, Py_ssize_t step, Py_ssize_t count, Py_ssize_t size,
                      int64_t *out, Py_ssize_t out_step) {
    // A block of columns side by side, so that memory is read in order.
    if constexpr (std::is_same<A, byte>::value) {
        // The first true or false of each column, until every column has one.
        for (Py_ssize_t start = 0; start < size; start += pair_block) {
            const Py_ssize_t width = std::min(size - start, pair_block);
            int64_t place[pair_block];
            for (Py_ssize_t k = 0; k < width; ++k) place[k] = count;
            Py_ssize_t missing = width;
            for (Py_ssize_t i = 0; i < count && missing; ++i) {
                const A *here = a + start * step + i * row;
                for (Py_ssize_t k = 0; k < width; ++k) {
                    const bool wins = ((here[k * step] != 0) == Largest) & (place[k] == count);
                    place[k] = wins ? int64_t(i) : place[k];
                    missing -= wins;
                }
            }
            for (Py_ssize_t k = 0; k < width; ++k) out[(start + k) * out_step] = place[k] == count ? 0 : place[k];
        }
        return;
    }
    if constexpr (!std::is_same<A, byte>::value) {
        const Py_ssize_t done = native::arg_columns<Largest>(a, row, step, count, size, out, out_step);
        a += done * step, out += done * out_step, size -= done;
    }
    A best[pair_block];
    int64_t place[pair_block];
    for (Py_ssize_t start = 0; start < size; start += pair_block) {
        const Py_ssize_t width = std::min(size - start, pair_block);
        const A *first = a + start * step;
        for (Py_ssize_t k = 0; k < width; ++k) best[k] = value(first[k * step]), place[k] = 0;
        for (Py_ssize_t i = 1; i < count; ++i) {
            const A *here = first + i * row;
            for (Py_ssize_t k = 0; k < width; ++k) {
                const A x = value(here[k * step]);
                const bool wins = better<Largest>(x, best[k]) || (is_nan(x) && !is_nan(best[k]));
                best[k] = wins ? x : best[k];
                place[k] = wins ? int64_t(i) : place[k];
            }
        }
        for (Py_ssize_t k = 0; k < width; ++k) out[(start + k) * out_step] = place[k];
    }
}

template<bool Largest, class A>
void places(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int along, int64_t *out) {
    const A *a = static_cast<const A *>(source->data);
    // Four axes, the unused ones in front.
    Py_ssize_t size[4] = {1, 1, 1, 1}, step[4] = {0, 0, 0, 0};
    for (int i = 0; i < ndim; ++i) size[4 - ndim + i] = dims[i], step[4 - ndim + i] = source->steps[i];
    if (along < 0) {
        // One answer. Take runs of the last axis, or of everything if it is one run.
        Py_ssize_t done = 0, total = 1;
        bool packed = true;
        for (int i = 3; i >= 0; --i) {
            packed = packed && (size[i] == 1 || step[i] == total);
            total *= size[i];
        }
        if (packed) size[0] = size[1] = size[2] = 1, size[3] = total, step[3] = 1;
        A best = 0;
        *out = 0;
        for (Py_ssize_t i = 0; i < size[0]; ++i)
            for (Py_ssize_t j = 0; j < size[1]; ++j)
                for (Py_ssize_t k = 0; k < size[2]; ++k, done += size[3]) {
                    A here;
                    const Py_ssize_t at = place_in_run<Largest>(
                        a + i * step[0] + j * step[1] + k * step[2], step[3], size[3], &here);
                    if (!done || is_nan(here) || better<Largest>(here, best)) *out = done + at, best = here;
                    if (is_nan(here) || (std::is_same<A, byte>::value && best == A(Largest))) return;
                }
        return;
    }
    along += 4 - ndim;
    Py_ssize_t other[3], out_step[3], next = 1;
    for (int i = 3, n = 2; i >= 0; --i)
        if (i != along) other[n] = i, out_step[n--] = next, next *= size[i];
    // Go down the columns together when they are closer than the elements of each one.
    int inner = 2;
    for (int n = 1; n >= 0; --n)
        if (size[other[n]] > 1 && (size[other[inner]] == 1 || std::abs(step[other[n]]) < std::abs(step[other[inner]]))) inner = n;
    const int x = inner == 0 ? 1 : 0, y = inner == 2 ? 1 : 2;
    const int ax = int(other[x]), ay = int(other[y]), az = int(other[inner]);
    // A few columns that aren't packed are as close as that when each one is long.
    const bool alone = !std::is_same<A, byte>::value && size[along] >= 64 && std::abs(step[along]) <= 16 &&
                       (std::abs(step[az]) != 1 || size[az] == 2);
    const bool side_by_side = size[az] > 1 && std::abs(step[az]) < std::abs(step[along]) && !alone;
    for (Py_ssize_t i = 0; i < size[ax]; ++i)
        for (Py_ssize_t j = 0; j < size[ay]; ++j) {
            const A *here = a + i * step[ax] + j * step[ay];
            int64_t *target = out + i * out_step[x] + j * out_step[y];
            if (side_by_side) {
                place_in_columns<Largest>(here, step[along], step[az], size[along], size[az], target, out_step[inner]);
                continue;
            }
            for (Py_ssize_t k = 0; k < size[az]; ++k) {
                A best;
                target[k * out_step[inner]] =
                    place_in_run<Largest>(here + k * step[az], step[along], size[along], &best);
            }
        }
}

// Bools stay bools when asked to: any so far, or all so far.
struct any_so_far {
    using state = byte;
    static PAIRS_INLINE byte load(byte x, double) { return x != 0; }
    static PAIRS_INLINE byte join(byte a, byte b) { return a | b; }
};
struct all_so_far : any_so_far {
    static PAIRS_INLINE byte join(byte a, byte b) { return a & b; }
};

template<class Op, class A>
void running(const A *a, Py_ssize_t row, Py_ssize_t step, Py_ssize_t count, Py_ssize_t size,
             typename Op::state *out, Py_ssize_t out_row) {
    if (size == 1) {
        typename Op::state total = out[0] = Op::load(a[0], 0);
        for (Py_ssize_t i = 1; i < count; ++i)
            out[i * out_row] = total = Op::join(total, Op::load(a[i * row], 0));
        return;
    }
    // Add each row to the one before. In strips, if the source lies the other way.
    const Py_ssize_t strip = std::abs(step) > std::abs(row) ? lanes : size;
    for (Py_ssize_t start = 0; start < size; start += strip) {
        const Py_ssize_t width = std::min(strip, size - start);
        for (Py_ssize_t i = 0; i < count; ++i) {
            const A *from = a + i * row + start * step;
            typename Op::state *to = out + i * out_row + start;
            if (!i) for (Py_ssize_t k = 0; k < width; ++k) to[k] = Op::load(from[k * step], 0);
            else if (step == 1) for (Py_ssize_t k = 0; k < width; ++k) to[k] = Op::join(to[k - out_row], Op::load(from[k], 0));
            else for (Py_ssize_t k = 0; k < width; ++k) to[k] = Op::join(to[k - out_row], Op::load(from[k * step], 0));
        }
    }
}

template<class Op, class A>
void scan(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis, void *target) {
    // Four axes, the unused ones in front. The last one goes side by side.
    Py_ssize_t size[4] = {1, 1, 1, 1}, step[4] = {}, out_step[4], next = 1;
    for (int i = 0; i < ndim; ++i) size[4 - ndim + i] = dims[i], step[4 - ndim + i] = source->steps[i];
    for (int i = 3; i >= 0; --i) out_step[i] = next, next *= size[i];
    axis += 4 - ndim;
    const int last = axis == 3 ? 2 : 3, y = axis < last - 1 ? last - 1 : last - 2 + (axis > last), x = 6 - axis - last - y;
    const bool beside = last == 3;
    for (Py_ssize_t i = 0; i < size[x]; ++i)
        for (Py_ssize_t j = 0; j < size[y]; ++j) {
            const A *a = static_cast<const A *>(source->data) + i * step[x] + j * step[y];
            typename Op::state *out = static_cast<typename Op::state *>(target) + i * out_step[x] + j * out_step[y];
            if (beside) running<Op>(a, step[axis], step[last], size[axis], size[last], out, out_step[axis]);
            else for (Py_ssize_t k = 0; k < size[last]; ++k)
                running<Op>(a + k * step[last], step[axis], 1, size[axis], 1, out + k * out_step[last], 1);
        }
}

}  // namespace

void nvarray_scan(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis,
                  int number, void *out, bool multiply) noexcept {
    using scanner = void (*)(const nvarray_side *, const Py_ssize_t *, int, int, void *);
    static const scanner table[2][2][3] = {
        {{scan<sum<double>, double>, scan<sum<double>, int64_t>, scan<sum<double>, byte>},
         {nullptr, scan<sum<int64_t>, int64_t>, scan<sum<int64_t>, byte>}},
        {{scan<product<double>, double>, scan<product<double>, int64_t>, scan<product<double>, byte>},
         {nullptr, scan<product<int64_t>, int64_t>, scan<product<int64_t>, byte>}}};
    if (number == 2) (multiply ? scan<all_so_far, byte> : scan<any_so_far, byte>)(source, dims, ndim, axis, out);
    else table[multiply][number][source->kind](source, dims, ndim, axis, out);
}

void nvarray_fold_index(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis,
                        int64_t *out, bool largest) noexcept {
    using finder = void (*)(const nvarray_side *, const Py_ssize_t *, int, int, int64_t *);
    static const finder table[2][3] = {
        {places<false, double>, places<false, int64_t>, places<false, byte>},
        {places<true, double>, places<true, int64_t>, places<true, byte>}};
    const float_state before = read_state();
    table[largest][source->kind](source, dims, ndim, axis, out);
    write_state(before);
}
#endif

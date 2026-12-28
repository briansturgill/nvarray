// Vector and matrix products.
//
//   switch     The type of the result picks the loops: float64, int64 or bool. For bools,
//              "times" is and, and "plus" is or.
//   calculate  A matrix product adds a multiple of one row at a time to a whole row of the
//              result, so that every sum stays in order and the loop is as simple as
//              out[j] += factor * row[j]. Rows that are stepped or of another type are
//              packed first. When the result is narrow, both sides trade places.
//   tail       A few numbers, such as 3x3 matrices, are done by a plain loop. A single long
//              sum has no neighbours to share a vector with, and is split in eight parts.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3,fp-contract=off")
#endif
#include "product.h"
#include "calculate.h"
#include "error_state.h"
#include "pairs.h"

#include <algorithm>

// Round each product before adding it, so that every machine gives the same answer.
#if defined(__clang__)
#pragma clang fp contract(off)
#elif defined(_MSC_VER)
#pragma fp_contract(off)
#endif

namespace {

using byte = unsigned char;
using uint64 = uint64_t;

constexpr Py_ssize_t lanes = 8;
constexpr Py_ssize_t deep = 16;    // rows packed together
constexpr Py_ssize_t stretch = 128; // elements of a row packed together
constexpr Py_ssize_t few = 64;     // multiplications that a plain loop is quicker for

PAIRS_INLINE double times(double a, double b) { return a * b; }
PAIRS_INLINE double plus(double a, double b) { return a + b; }
PAIRS_INLINE uint64 times(uint64 a, uint64 b) { return a * b; }
PAIRS_INLINE uint64 plus(uint64 a, uint64 b) { return a + b; }
PAIRS_INLINE byte times(byte a, byte b) { return a & b; }
PAIRS_INLINE byte plus(byte a, byte b) { return a | b; }

// out += each factor times its row.
template<class T>
PAIRS_INLINE void add_rows_of(const T *factors, const T *rows, Py_ssize_t row_step, Py_ssize_t count, T *out,
                              Py_ssize_t size) {
    for (; count >= 4; count -= 4, factors += 4, rows += 4 * row_step) {
        const T a = factors[0], b = factors[1], c = factors[2], d = factors[3];
        const T *w = rows, *x = w + row_step, *y = x + row_step, *z = y + row_step;
        PAIRS_LOOP
        for (Py_ssize_t j = 0; j < size; ++j)
            out[j] = plus(plus(plus(plus(out[j], times(a, w[j])), times(b, x[j])), times(c, y[j])), times(d, z[j]));
    }
    for (; count; --count, ++factors, rows += row_step) {
        const T a = *factors;
        PAIRS_LOOP
        for (Py_ssize_t j = 0; j < size; ++j) out[j] = plus(out[j], times(a, rows[j]));
    }
}

// out += a * b
template<class T>
PAIRS_INLINE void add_pairs_of(const T *a, const T *b, T *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t j = 0; j < size; ++j) out[j] = plus(out[j], times(a[j], b[j]));
}

// out = a * b - c * d
template<class T>
PAIRS_INLINE void subtract_pairs_of(const T *a, const T *b, const T *c, const T *d, T *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t j = 0; j < size; ++j) out[j] = T(a[j] * b[j] - c[j] * d[j]);
}

// Every eighth product goes to the same part. `size` is a multiple of eight.
template<class T>
PAIRS_INLINE void add_lanes_of(const T *a, const T *b, T *parts, Py_ssize_t size) {
    T part[lanes];
    for (Py_ssize_t k = 0; k < lanes; ++k) part[k] = parts[k];
    for (Py_ssize_t i = 0; i < size; i += lanes)
        for (Py_ssize_t k = 0; k < lanes; ++k) part[k] = plus(part[k], times(a[i + k], b[i + k]));
    for (Py_ssize_t k = 0; k < lanes; ++k) parts[k] = part[k];
}

template<class T> PAIRS_INLINE T joined(const T *part) {
    return plus(plus(plus(part[0], part[1]), plus(part[2], part[3])),
                plus(plus(part[4], part[5]), plus(part[6], part[7])));
}

template<class T> PAIRS_INLINE T sum_lanes_of(const T *a, const T *b, Py_ssize_t size) {
    T part[lanes] = {};
    const Py_ssize_t whole = size - size % lanes;
    add_lanes_of(a, b, part, whole);
    T total = joined(part);
    PAIRS_PLAIN
    for (Py_ssize_t i = whole; i < size; ++i) total = plus(total, times(a[i], b[i]));
    return total;
}

template<class T> struct loops {
    void (*add_rows)(const T *factors, const T *rows, Py_ssize_t row_step, Py_ssize_t count, T *out, Py_ssize_t size);
    void (*add_pairs)(const T *a, const T *b, T *out, Py_ssize_t size);
    void (*add_lanes)(const T *a, const T *b, T *parts, Py_ssize_t size);
    T (*sum_lanes)(const T *a, const T *b, Py_ssize_t size);
    void (*subtract_pairs)(const T *a, const T *b, const T *c, const T *d, T *out, Py_ssize_t size);
};

#define LOOPS(name, target) \
    template<class T> target void add_rows_##name(const T *factors, const T *rows, Py_ssize_t row_step, \
                                                  Py_ssize_t count, T *out, Py_ssize_t size) { \
        add_rows_of(factors, rows, row_step, count, out, size); \
    } \
    template<class T> target void add_pairs_##name(const T *a, const T *b, T *out, Py_ssize_t size) { \
        add_pairs_of(a, b, out, size); \
    } \
    template<class T> target void add_lanes_##name(const T *a, const T *b, T *parts, Py_ssize_t size) { \
        add_lanes_of(a, b, parts, size); \
    } \
    template<class T> target T sum_lanes_##name(const T *a, const T *b, Py_ssize_t size) { \
        return sum_lanes_of(a, b, size); \
    } \
    template<class T> target void subtract_pairs_##name(const T *a, const T *b, const T *c, const T *d, T *out, \
                                                        Py_ssize_t size) { \
        subtract_pairs_of(a, b, c, d, out, size); \
    } \
    template<class T> constexpr loops<T> loops_##name = {add_rows_##name<T>, add_pairs_##name<T>, add_lanes_##name<T>, \
                                                         sum_lanes_##name<T>, subtract_pairs_##name<T>};

LOOPS(any, )

}  // namespace

const void *nvarray_product_wide(int kind) noexcept;

#if defined(PAIRS_WIDE_FILE)
const void *nvarray_product_wide(int kind) noexcept {
    if (kind == 0) return &loops_any<double>;
    if (kind == 1) return &loops_any<uint64>;
    return &loops_any<byte>;
}
#else

namespace {

#if PAIRS_AVX2
LOOPS(avx2, __attribute__((target("avx2"))))
#endif

template<class T> const loops<T> &best_loops(int kind) {
#if PAIRS_AVX2
    if (nvarray_avx2_supported()) return loops_avx2<T>;
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return *static_cast<const loops<T> *>(nvarray_product_wide(kind));
#endif
    (void)kind;
    return loops_any<T>;
}

// A matrix of any layout and type.
struct table {
    const void *data;
    int kind;
    Py_ssize_t rows, size, row_step, step;

    int width() const { return kind == 2 ? 1 : 8; }
    const char *at(Py_ssize_t row, Py_ssize_t place) const {
        return static_cast<const char *>(data) + (row * row_step + place * step) * width();
    }
    table turned() const { return {data, kind, size, rows, step, row_step}; }
};

template<class T> struct number { using type = T; };
template<> struct number<uint64> { using type = int64_t; };

template<class T> T element(const char *from, int kind) {
    using N = typename number<T>::type;
    if (kind == 0) return T(*reinterpret_cast<const double *>(from));
    if (kind == 1) return T(converted<N>(*reinterpret_cast<const int64_t *>(from)));
    return T(*reinterpret_cast<const byte *>(from) != 0);
}

template<class T> constexpr int kind_of() { return std::is_same<T, double>::value ? 0 : sizeof(T) == 1 ? 2 : 1; }

// Can the loops read a table where it is? Bools come from other people's buffers too, where
// true may be any byte, so they are always read into zeros and ones.
template<class T> bool plain(const table &a) { return a.kind == kind_of<T>() && a.kind != 2; }

// Part of some rows of a table, as consecutive elements of type T. No more than a block.
template<class T>
void read(const table &from, Py_ssize_t row, Py_ssize_t rows, Py_ssize_t start, Py_ssize_t size, T *to) {
    using N = typename number<T>::type;
    const char *source = from.at(row, start);
    if (from.kind == kind_of<T>()) {
        pack(sizeof(T), source, reinterpret_cast<char *>(to), rows, size, from.row_step, from.step);
        if constexpr (sizeof(T) == 1) {
            for (Py_ssize_t i = 0; i < rows * size; ++i) to[i] = to[i] < 1 ? to[i] : 1;
        }
        return;
    }
    alignas(32) char packed[(pair_block + spare) * 8];
    pack(from.width(), source, packed, rows, size, from.row_step, from.step);
    if constexpr (sizeof(T) == 8) {
        N *const target = reinterpret_cast<N *>(to);
        if (from.kind == 2) convert(reinterpret_cast<const byte *>(packed), target, rows * size);
        else convert(reinterpret_cast<const int64_t *>(packed), target, rows * size);
    }
}

// One sum, split in eight parts.
template<class T> T long_sum(const loops<T> &run, const table &a, Py_ssize_t row, const table &b, Py_ssize_t column) {
    const table other = b.turned();
    const Py_ssize_t length = a.size, whole = length - length % lanes;
    const bool ready_a = plain<T>(a) && a.step == 1, ready_b = plain<T>(b) && b.row_step == 1;
    if (ready_a && ready_b)
        return run.sum_lanes(reinterpret_cast<const T *>(a.at(row, 0)), reinterpret_cast<const T *>(b.at(0, column)), length);
    T part[lanes] = {}, left[pair_block + spare], right[pair_block + spare];
    // A true pair ends the search, so look at a few bools first.
    Py_ssize_t block = sizeof(T) == 1 ? 32 : pair_block;
    Py_ssize_t i = 0;
    for (Py_ssize_t size; i < whole; i += size) {
        size = std::min(block, whole - i);
        block = std::min(2 * block, pair_block);
        if (!ready_a) read(a, row, 1, i, size, left);
        if (!ready_b) read(other, column, 1, i, size, right);
        run.add_lanes(ready_a ? reinterpret_cast<const T *>(a.at(row, i)) : left,
                      ready_b ? reinterpret_cast<const T *>(b.at(i, column)) : right, part, size);
        // One true pair is enough.
        if (sizeof(T) == 1 && std::find(part, part + lanes, T(1)) != part + lanes) return T(1);
    }
    T total = joined(part);
    for (; i < length; ++i)
        total = plus(total, times(element<T>(a.at(row, i), a.kind), element<T>(b.at(i, column), b.kind)));
    return total;
}

template<class T> void fill_rows(T *out, Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t apart) {
    if (apart == columns) columns *= rows, rows = 1;
    for (Py_ssize_t i = 0; i < rows; ++i) std::fill_n(out + i * apart, columns, T(0));
}

template<class T>
PAIRS_INLINE void small_product(const T *a, Py_ssize_t a_row, Py_ssize_t a_step, const T *b, Py_ssize_t b_row,
                                Py_ssize_t b_step, Py_ssize_t rows, Py_ssize_t length, Py_ssize_t columns, T *out,
                                Py_ssize_t apart) {
    for (Py_ssize_t i = 0; i < rows; ++i)
        for (Py_ssize_t j = 0; j < columns; ++j) {
            T total = T(0);
            for (Py_ssize_t k = 0; k < length; ++k)
                total = plus(total, times(a[i * a_row + k * a_step], b[k * b_row + j * b_step]));
            out[i * apart + j] = total;
        }
}

// Once every bool of the result is true, nothing can change it.
template<class T> bool all_true(const T *out, Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t size, Py_ssize_t step) {
    for (Py_ssize_t i = 0; i < rows; ++i)
        for (Py_ssize_t j = 0; j < size; ++j)
            if (!out[i * row_step + j * step]) return false;
    return true;
}

// The rows of the result are `apart` elements from each other.
template<class T> void matrix_product(const table &a, const table &b, T *out, Py_ssize_t apart) {
    const Py_ssize_t rows = a.rows, length = a.size, columns = b.size;
    if (sizeof(T) == 1 && rows == 1 && columns == 1) {
        // One true pair is enough, and it is often among the first.
        for (Py_ssize_t i = 0; i < std::min(lanes, length); ++i)
            if (*a.at(0, i) && *b.at(i, 0)) return void(*out = T(1));
    }
    const bool ready_a = plain<T>(a), ready_b = plain<T>(b);
    if (rows * columns * length <= few) {
        if (!length) return fill_rows(out, rows, columns, apart);
        T left[few + spare], right[few + spare];
        const T *x = static_cast<const T *>(a.data), *y = static_cast<const T *>(b.data);
        Py_ssize_t x_row = a.row_step, x_step = a.step, y_row = b.row_step, y_step = b.step;
        if (!ready_a) read(a, 0, rows, 0, length, left), x = left, x_row = length, x_step = 1;
        if (!ready_b) read(b, 0, length, 0, columns, right), y = right, y_row = columns, y_step = 1;
        return small_product(x, x_row, x_step, y, y_row, y_step, rows, length, columns, out, apart);
    }
    const loops<T> &run = best_loops<T>(kind_of<T>());
    if (length >= 32 && rows < 4 && columns < 4) {
        for (Py_ssize_t i = 0; i < rows; ++i)
            for (Py_ssize_t j = 0; j < columns; ++j) out[i * apart + j] = long_sum(run, a, i, b, j);
        return;
    }
    fill_rows(out, rows, columns, apart);

    // The longer side of the result goes in the loop.
    const bool turn = columns < lanes && rows > columns;
    const table scale = turn ? b.turned() : a, lines = turn ? a.turned() : b;
    const Py_ssize_t out_row = turn ? 1 : apart, out_step = turn ? apart : 1;
    const bool ready = plain<T>(lines) && lines.step == 1;
    alignas(32) T factors[deep + spare], packed[deep * stretch + spare], sums[stretch + spare];
    for (Py_ssize_t start = 0; start < lines.size; start += stretch) {
        const Py_ssize_t size = std::min(stretch, lines.size - start);
        for (Py_ssize_t top = 0; top < length; top += deep) {
            const Py_ssize_t count = std::min(deep, length - top);
            const T *line = packed;
            Py_ssize_t line_step = size;
            if (ready) {
                line = reinterpret_cast<const T *>(lines.at(top, start));
                line_step = lines.row_step;
            } else {
                const Py_ssize_t group = pair_block / size;
                for (Py_ssize_t k = 0; k < count; k += group)
                    read(lines, top + k, std::min(group, count - k), start, size, packed + k * size);
            }
            for (Py_ssize_t i = 0; i < scale.rows; ++i) {
                read(scale, i, 1, top, count, factors);
                T *const row = out + i * out_row + start * out_step;
                if (out_step == 1) {
                    run.add_rows(factors, line, line_step, count, row, size);
                    continue;
                }
                gather(sizeof(T), reinterpret_cast<const char *>(row), reinterpret_cast<char *>(sums), 1, size, 0, out_step);
                run.add_rows(factors, line, line_step, count, sums, size);
                spread(sizeof(T), reinterpret_cast<const char *>(sums), reinterpret_cast<char *>(row), 1, size, 0, out_step);
            }
            if (sizeof(T) == 1 && all_true(out + start * out_step, scale.rows, out_row, size, out_step)) break;
        }
    }
}

// Rows of eight or more, each added up as sum() does: eight at a time up to 128 products,
// and halves above that.
template<class T> T paired_sum(const loops<T> &run, const table &a, const table &b, Py_ssize_t row, Py_ssize_t start,
                               Py_ssize_t size) {
    if (size > 128) {
        const Py_ssize_t half = size / 2 - size / 2 % lanes;
        const T first = paired_sum(run, a, b, row, start, half);
        if (sizeof(T) == 1 && first) return first;
        return plus(first, paired_sum(run, a, b, row, start + half, size - half));
    }
    T left[128 + spare], right[128 + spare];
    const T *x = left, *y = right;
    if (plain<T>(a) && a.step == 1) x = reinterpret_cast<const T *>(a.at(row, start));
    else read(a, row, 1, start, size, left);
    if (plain<T>(b) && b.step == 1) y = reinterpret_cast<const T *>(b.at(row, start));
    else read(b, row, 1, start, size, right);
    return run.sum_lanes(x, y, size);
}

template<class T> void paired_product(const table &a, const table &b, T *out) {
    const Py_ssize_t rows = a.rows, length = a.size;
    if (rows * length <= few && plain<T>(a) && plain<T>(b) && length < lanes) {
        const T *x = static_cast<const T *>(a.data), *y = static_cast<const T *>(b.data);
        for (Py_ssize_t i = 0; i < rows; ++i) {
            T total = T(0);
            for (Py_ssize_t k = 0; k < length; ++k)
                total = plus(total, times(x[i * a.row_step + k * a.step], y[i * b.row_step + k * b.step]));
            out[i] = total;
        }
        return;
    }
    const loops<T> &run = best_loops<T>(kind_of<T>());
    if (length >= lanes) {
        for (Py_ssize_t i = 0; i < rows; ++i) out[i] = paired_sum(run, a, b, i, 0, length);
        return;
    }
    // Short rows: one column at a time, over many rows.
    const table left = a.turned(), right = b.turned();
    T x[pair_block + spare], y[pair_block + spare];
    std::fill_n(out, rows, T(0));
    for (Py_ssize_t start = 0; start < rows; start += pair_block) {
        const Py_ssize_t size = std::min(pair_block, rows - start);
        for (Py_ssize_t k = 0; k < length; ++k) {
            read(left, k, 1, start, size, x);
            read(right, k, 1, start, size, y);
            run.add_pairs(x, y, out + start, size);
        }
    }
}

// Visit the axes before the last one, in C order.
struct places {
    Py_ssize_t at[4] = {0, 0, 0, 0};
    Py_ssize_t offset = 0;

    bool next(const Py_ssize_t *dims, const Py_ssize_t *steps, int ndim) {
        for (int axis = ndim - 2; axis >= 0; --axis) {
            offset += steps[axis];
            if (++at[axis] < dims[axis]) return true;
            offset -= dims[axis] * steps[axis];
            at[axis] = 0;
        }
        return false;
    }
};

template<class T>
void every_product(const nvarray_side *left, const Py_ssize_t *left_dims, int left_ndim, Py_ssize_t left_step,
                   const nvarray_side *right, const Py_ssize_t *right_dims, int right_ndim, Py_ssize_t right_step,
                   Py_ssize_t length, T *out) {
    table a = {left->data, left->kind, 1, length, 0, left_step}, b = {right->data, right->kind, length, 1, right_step, 0};
    if (left_ndim) a.rows = left_dims[left_ndim - 1], a.row_step = left->steps[left_ndim - 1];
    if (right_ndim) b.size = right_dims[right_ndim - 1], b.step = right->steps[right_ndim - 1];

    // Outer axes make several matrices of each side.
    Py_ssize_t across = 1;
    for (int axis = 0; axis < right_ndim; ++axis) across *= right_dims[axis];
    places i;
    do {
        a.data = static_cast<const char *>(left->data) + i.offset * a.width();
        places j;
        T *target = out;
        do {
            b.data = static_cast<const char *>(right->data) + j.offset * b.width();
            matrix_product(a, b, target, across);
            target += b.size;
        } while (j.next(right_dims, right->steps, right_ndim));
        out += a.rows * across;
    } while (i.next(left_dims, left->steps, left_ndim));
}

// Take the rows of two broadcast sides together. Each row makes `parts` elements of the result.
template<class T, class Run>
void every_pair(const nvarray_side *left, Py_ssize_t left_size, Py_ssize_t left_step, const nvarray_side *right,
                Py_ssize_t right_size, Py_ssize_t right_step, const Py_ssize_t *dims, int ndim, Py_ssize_t parts,
                T *out, Run run) {
    table a = {left->data, left->kind, 1, left_size, 0, left_step};
    table b = {right->data, right->kind, 1, right_size, 0, right_step};
    if (ndim) {
        a.rows = b.rows = dims[ndim - 1];
        a.row_step = left->steps[ndim - 1], b.row_step = right->steps[ndim - 1];
    }
    places i, j;
    bool more;
    do {
        a.data = static_cast<const char *>(left->data) + i.offset * a.width();
        b.data = static_cast<const char *>(right->data) + j.offset * b.width();
        run(a, b, out);
        out += a.rows * parts;
        more = i.next(dims, left->steps, ndim);
        j.next(dims, right->steps, ndim);
    } while (more);
}

// Cross products of rows with two or three elements. A missing third one is zero.
template<class T> void cross_rows(const table &a, const table &b, T *out) {
    if (a.rows == 1) {
        T x[3] = {}, y[3] = {};
        for (Py_ssize_t k = 0; k < a.size; ++k) x[k] = element<T>(a.at(0, k), a.kind);
        for (Py_ssize_t k = 0; k < b.size; ++k) y[k] = element<T>(b.at(0, k), b.kind);
        const T last = x[0] * y[1] - x[1] * y[0];
        if (a.size == 2 && b.size == 2) return void(*out = last);
        out[0] = x[1] * y[2] - x[2] * y[1], out[1] = x[2] * y[0] - x[0] * y[2], out[2] = last;
        return;
    }
    const loops<T> &run = best_loops<T>(kind_of<T>());
    const table left = a.turned(), right = b.turned();
    T x[3][pair_block + spare], y[3][pair_block + spare], z[pair_block];
    if (a.size == 2) std::fill_n(x[2], pair_block, T(0));
    if (b.size == 2) std::fill_n(y[2], pair_block, T(0));
    for (Py_ssize_t start = 0; start < a.rows; start += pair_block) {
        const Py_ssize_t size = std::min(pair_block, a.rows - start);
        for (Py_ssize_t k = 0; k < a.size; ++k) read(left, k, 1, start, size, x[k]);
        for (Py_ssize_t k = 0; k < b.size; ++k) read(right, k, 1, start, size, y[k]);
        if (a.size == 2 && b.size == 2) {
            run.subtract_pairs(x[0], y[1], x[1], y[0], out + start, size);
            continue;
        }
        for (int k = 0; k < 3; ++k) {
            const int next = (k + 1) % 3, last = (k + 2) % 3;
            run.subtract_pairs(x[next], y[last], x[last], y[next], z, size);
            spread(sizeof(T), reinterpret_cast<const char *>(z), reinterpret_cast<char *>(out + 3 * start + k), 1, size, 0, 3);
        }
    }
}

float_state clear_state() {
    const float_state before = read_state(), errors = state_invalid | state_overflow;
    if (before & errors) write_state(before & ~errors);
    return before;
}

// What went wrong since then. The state is put back as it was.
int status_since(float_state before) {
    const float_state after = read_state();
    if (after != before) write_state(before);
    return (after & state_invalid ? nvarray_invalid : 0) | (after & state_overflow ? nvarray_overflow : 0);
}

bool empty(const Py_ssize_t *dims, int ndim) {
    return std::find(dims, dims + ndim, Py_ssize_t(0)) != dims + ndim;
}

}  // namespace

void nvarray_product(const nvarray_side *left, const Py_ssize_t *left_dims, int left_ndim, Py_ssize_t left_step,
                     const nvarray_side *right, const Py_ssize_t *right_dims, int right_ndim, Py_ssize_t right_step,
                     Py_ssize_t length, int kind, void *out) noexcept {
    if (empty(left_dims, left_ndim) || empty(right_dims, right_ndim)) return;
    const auto run = [&](auto *target) {
        every_product(left, left_dims, left_ndim, left_step, right, right_dims, right_ndim, right_step, length, target);
    };
    if (kind == 0) run(static_cast<double *>(out));
    else if (kind == 1) run(static_cast<uint64 *>(out));
    else run(static_cast<byte *>(out));
}

int nvarray_paired_product(const nvarray_side *left, Py_ssize_t left_step, const nvarray_side *right,
                            Py_ssize_t right_step, const Py_ssize_t *dims, int ndim, Py_ssize_t length, int kind,
                            void *out) noexcept {
    if (empty(dims, ndim)) return 0;
    const float_state before = clear_state();
    const auto run = [&](auto *target) {
        every_pair(left, length, left_step, right, length, right_step, dims, ndim, 1, target,
                   [](const table &a, const table &b, auto *to) { paired_product(a, b, to); });
    };
    if (kind == 0) run(static_cast<double *>(out));
    else if (kind == 1) run(static_cast<uint64 *>(out));
    else run(static_cast<byte *>(out));
    return status_since(before);
}

int nvarray_cross(const nvarray_side *left, Py_ssize_t left_size, Py_ssize_t left_step, const nvarray_side *right,
                  Py_ssize_t right_size, Py_ssize_t right_step, const Py_ssize_t *dims, int ndim, int kind,
                  void *out) noexcept {
    if (empty(dims, ndim)) return 0;
    const float_state before = clear_state();
    const Py_ssize_t parts = left_size == 2 && right_size == 2 ? 1 : 3;
    const auto run = [&](auto *target) {
        every_pair(left, left_size, left_step, right, right_size, right_step, dims, ndim, parts, target,
                   [](const table &a, const table &b, auto *to) { cross_rows(a, b, to); });
    };
    if (kind == 0) run(static_cast<double *>(out));
    else run(static_cast<uint64 *>(out));
    return status_since(before);
}
#endif

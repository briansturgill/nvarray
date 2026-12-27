// Norms and determinants.
//
//   switch     A sum goes along rows or down columns, whichever elements are closer.
//   calculate  One loop adds a row of terms to a row of sums, and to a row of what rounding
//              lost. A single long line is taken as many rows of eight.
//   tail       There is none.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3,fp-contract=off")
#endif
#include "norm.h"
#include "calculate.h"
#include "error_state.h"
#include "fold.h"
#include "pairs.h"

#include <algorithm>
#include <cmath>
#include <new>
#include <vector>

#if defined(__clang__)
#pragma clang fp contract(off)
#elif defined(_MSC_VER)
#pragma fp_contract(off)
#endif

namespace {

using byte = unsigned char;
constexpr Py_ssize_t lanes = 8;

// Add `count` rows of terms. `lost` collects what rounding takes from each sum.
template<bool Squares>
PAIRS_INLINE void add_terms(const double *a, Py_ssize_t row_step, Py_ssize_t count, double *total, double *lost,
                            Py_ssize_t size) {
    for (; count; --count, a += row_step) {
        PAIRS_LOOP
        for (Py_ssize_t k = 0; k < size; ++k) {
            const double term = Squares ? a[k] * a[k] : std::fabs(a[k]), before = total[k];
            const double after = before + term, added = after - before;
            lost[k] += (before - (after - added)) + (term - added);
            total[k] = after;
        }
    }
}

using adder = void (*)(const double *a, Py_ssize_t row_step, Py_ssize_t count, double *total, double *lost, Py_ssize_t size);

template<bool Squares>
void add_any(const double *a, Py_ssize_t row_step, Py_ssize_t count, double *total, double *lost, Py_ssize_t size) {
    if (size == lanes) add_terms<Squares>(a, row_step, count, total, lost, lanes);
    else add_terms<Squares>(a, row_step, count, total, lost, size);
}
#if PAIRS_AVX2
template<bool Squares>
__attribute__((target("avx2"))) void add_avx2(const double *a, Py_ssize_t row_step, Py_ssize_t count, double *total,
                                              double *lost, Py_ssize_t size) {
    if (size == lanes) add_terms<Squares>(a, row_step, count, total, lost, lanes);
    else add_terms<Squares>(a, row_step, count, total, lost, size);
}
#endif

adder best_adder(bool squares) {
#if PAIRS_AVX2
    if (nvarray_avx2_supported()) return squares ? add_avx2<true> : add_avx2<false>;
#endif
    return squares ? add_any<true> : add_any<false>;
}

// Whole numbers add up without any loss as long as the sum is below 2**53. The answer shows
// whether it was, for no term is negative.
constexpr double exact = 0x1p53;
template<bool Squares> PAIRS_INLINE double whole_sum_of(const double *a, Py_ssize_t size) {
    double part[lanes] = {};
    Py_ssize_t i = 0;
    for (; i + lanes <= size; i += lanes)
        for (Py_ssize_t k = 0; k < lanes; ++k) part[k] += Squares ? a[i + k] * a[i + k] : std::fabs(a[i + k]);
    for (; i < size; ++i) part[0] += Squares ? a[i] * a[i] : std::fabs(a[i]);
    return ((part[0] + part[1]) + (part[2] + part[3])) + ((part[4] + part[5]) + (part[6] + part[7]));
}
double whole_sum_any(const double *a, Py_ssize_t size, bool squares) {
    return squares ? whole_sum_of<true>(a, size) : whole_sum_of<false>(a, size);
}
#if PAIRS_AVX2
__attribute__((target("avx2"))) double whole_sum_avx2(const double *a, Py_ssize_t size, bool squares) {
    return squares ? whole_sum_of<true>(a, size) : whole_sum_of<false>(a, size);
}
#endif
double whole_sum(const double *a, Py_ssize_t size, bool squares) {
#if PAIRS_AVX2
    if (nvarray_avx2_supported()) return whole_sum_avx2(a, size, squares);
#endif
    return whole_sum_any(a, size, squares);
}

// Up to a block of elements, as consecutive doubles.
const double *read(const nvarray_side *source, Py_ssize_t offset, Py_ssize_t step, Py_ssize_t size, double *room) {
    const char *from = static_cast<const char *>(source->data) + offset * (source->kind == 2 ? 1 : 8);
    if (source->kind == 0) {
        if (step == 1) return reinterpret_cast<const double *>(from);
        pack(8, from, reinterpret_cast<char *>(room), 1, size, 0, step);
        return room;
    }
    alignas(32) char packed[(pair_block + spare) * 8];
    pack(source->kind == 2 ? 1 : 8, from, packed, 1, size, 0, step);
    if (source->kind == 2) convert(reinterpret_cast<const byte *>(packed), room, size);
    else convert(reinterpret_cast<const int64_t *>(packed), room, size);
    return room;
}

double finish(double total, double lost, bool squares) {
    if (std::isfinite(total)) total += lost;
    return squares ? std::sqrt(total) : total;
}

struct axis { Py_ssize_t size, step, out_step; };

// A bool is its own square, so counting the trues is enough, and exact.
bool count_bools(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded, bool squares, double *out) {
    Py_ssize_t cells = 1;
    for (int i = 0; i < ndim; ++i)
        if (!(folded >> i & 1)) cells *= dims[i];
    nvarray_fold(source, dims, ndim, folded, 1, out, nvarray_fold_count, nullptr);
    for (Py_ssize_t i = 0; i < cells; ++i) {
        int64_t trues;
        std::memcpy(&trues, out + i, sizeof trues);
        out[i] = squares ? std::sqrt(double(trues)) : double(trues);
    }
    return false;
}

}  // namespace

bool nvarray_norm_sums(const nvarray_side *source, const Py_ssize_t *dims, int ndim, unsigned folded,
                       bool squares, double *out) noexcept {
    if (source->kind == 2) return count_bools(source, dims, ndim, folded, squares, out);
    // Up to four axes in each group, closest elements first.
    axis kept[4], lines[4];
    int keep = 0, fold = 0;
    Py_ssize_t cells = 1, terms = 1;
    for (int i = ndim - 1; i >= 0; --i) {
        if (folded >> i & 1) lines[fold++] = {dims[i], source->steps[i], 0}, terms *= dims[i];
        else kept[keep++] = {dims[i], source->steps[i], cells}, cells *= dims[i];
    }
    if (!terms) std::fill_n(out, cells, 0.0);
    if (!terms || !cells) return false;
    const auto closer = [](const axis &a, const axis &b) {
        return (a.size > 1) > (b.size > 1) || ((a.size > 1) == (b.size > 1) && std::abs(a.step) < std::abs(b.step));
    };
    std::sort(kept, kept + keep, closer);
    std::sort(lines, lines + fold, closer);
    // Axes that carry on where the last one stops are one axis.
    int last = 0;
    for (int i = 1; i < keep; ++i) {
        axis &inner = kept[last];
        const axis next = kept[i];
        if (next.size == 1) continue;
        if (next.step == inner.size * inner.step && next.out_step == inner.size * inner.out_step) inner.size *= next.size;
        else kept[++last] = next;
    }
    if (keep) keep = last + 1;
    for (int i = keep; i < 4; ++i) kept[i] = {1, 0, 0};
    for (int i = fold; i < 4; ++i) lines[i] = {1, 0, 0};
    // Rows that follow each other are one line, and it is best to have a long line.
    if (lines[1].step == lines[0].size * lines[0].step) lines[0].size *= lines[1].size, lines[1] = {1, 0, 0};
    if (lines[0].size < 2 * lanes && lines[1].size > lines[0].size) std::swap(lines[0], lines[1]);

    const adder add = best_adder(squares);
    const float_state before = read_state();
    if (before & state_overflow) write_state(before & ~state_overflow);
    const axis across = kept[0], along = lines[0];
    const bool columns = across.size > 1 && (along.size < 2 * lanes ||
                         (across.size >= lanes && std::abs(across.step) < std::abs(along.step)));
    const bool ready = source->kind == 0 && (columns ? across.step : along.step) == 1;
    double room[pair_block + spare], total[pair_block], lost[pair_block];

    for (Py_ssize_t cell = 0; cell < cells / across.size; ++cell) {
        Py_ssize_t offset = 0, place = 0, rest = cell;
        for (int i = 1; i < 4; ++i) {
            offset += rest % kept[i].size * kept[i].step, place += rest % kept[i].size * kept[i].out_step;
            rest /= kept[i].size;
        }
        const auto every_line = [&](auto run) {
            for (Py_ssize_t i = 0; i < lines[3].size; ++i)
                for (Py_ssize_t j = 0; j < lines[2].size; ++j)
                    for (Py_ssize_t k = 0; k < lines[1].size; ++k)
                        run(i * lines[3].step + j * lines[2].step + k * lines[1].step);
        };
        if (columns) {
            for (Py_ssize_t start = 0; start < across.size; start += pair_block) {
                const Py_ssize_t size = std::min(pair_block, across.size - start), first = offset + start * across.step;
                std::fill_n(total, size, 0.0), std::fill_n(lost, size, 0.0);
                every_line([&](Py_ssize_t line) {
                    if (ready) return add(static_cast<const double *>(source->data) + first + line, along.step, along.size, total, lost, size);
                    for (Py_ssize_t i = 0; i < along.size; ++i)
                        add(read(source, first + line + i * along.step, across.step, size, room), 0, 1, total, lost, size);
                });
                for (Py_ssize_t i = 0; i < size; ++i)
                    out[place + (start + i) * across.out_step] = finish(total[i], lost[i], squares);
            }
            continue;
        }
        for (Py_ssize_t next = 0; next < across.size; ++next) {
            const Py_ssize_t first = offset + next * across.step;
            std::fill_n(total, lanes, 0.0), std::fill_n(lost, lanes, 0.0);
            every_line([&](Py_ssize_t line) {
                const Py_ssize_t block = ready ? along.size : pair_block;
                for (Py_ssize_t start = 0, size; start < along.size; start += size) {
                    size = std::min(block, along.size - start);
                    const double *a = read(source, first + line + start * along.step, along.step, size, room);
                    if (source->kind == 1) {
                        const double sum = whole_sum(a, size, squares);
                        if (sum < exact) {
                            add_terms<false>(&sum, 0, 1, total, lost, 1);
                            continue;
                        }
                    }
                    add(a, lanes, size / lanes, total, lost, lanes);
                    if (size % lanes) add(a + size - size % lanes, 0, 1, total, lost, size % lanes);
                }
            });
            double sum = 0, gone = 0;
            for (Py_ssize_t k = 0; k < lanes; ++k) add_terms<false>(total + k, 0, 1, &sum, &gone, 1), gone += lost[k];
            out[place + next * across.out_step] = finish(sum, gone, squares);
        }
    }
    const bool overflow = read_state() & state_overflow;
    if (read_state() != before) write_state(before);
    return overflow;
}

namespace {

// Eight sums at once. The order does not matter here.
PAIRS_INLINE double dot_of(const double *a, const double *b, Py_ssize_t size) {
    double part[lanes] = {};
    Py_ssize_t i = 0;
    for (; i + lanes <= size; i += lanes)
        for (Py_ssize_t k = 0; k < lanes; ++k) part[k] += a[i + k] * b[i + k];
    double total = ((part[0] + part[1]) + (part[2] + part[3])) + ((part[4] + part[5]) + (part[6] + part[7]));
    for (; i < size; ++i) total += a[i] * b[i];
    return total;
}

// row -= factor * other
PAIRS_INLINE void take_of(double *row, const double *other, double factor, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) row[i] -= factor * other[i];
}

PAIRS_INLINE void turn_of(double *x, double *y, double cosine, double sine, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double a = x[i], b = y[i];
        x[i] = cosine * a - sine * b;
        y[i] = sine * a + cosine * b;
    }
}

struct steps {
    double (*dot)(const double *a, const double *b, Py_ssize_t size);
    void (*take)(double *row, const double *other, double factor, Py_ssize_t size);
    void (*turn)(double *x, double *y, double cosine, double sine, Py_ssize_t size);
};

#define STEPS(name, target) \
    target double dot_##name(const double *a, const double *b, Py_ssize_t size) { return dot_of(a, b, size); } \
    target void take_##name(double *row, const double *other, double factor, Py_ssize_t size) { \
        take_of(row, other, factor, size); \
    } \
    target void turn_##name(double *x, double *y, double cosine, double sine, Py_ssize_t size) { \
        turn_of(x, y, cosine, sine, size); \
    } \
    constexpr steps steps_##name = {dot_##name, take_##name, turn_##name};

STEPS(any, )
#if PAIRS_AVX2
STEPS(avx2, __attribute__((target("avx2"))))
#endif

const steps &best_steps() {
#if PAIRS_AVX2
    if (nvarray_avx2_supported()) return steps_avx2;
#endif
    return steps_any;
}

// Squares and products of numbers above this are not close to zero.
constexpr double tiny = 1e-140;

double largest_of(const double *x, Py_ssize_t size) {
    double largest = 0;
    for (Py_ssize_t i = 0; i < size; ++i) largest = std::max(largest, std::fabs(x[i]));
    return largest;
}

double length_of(const steps &run, const double *x, Py_ssize_t size) {
    const double length = std::sqrt(run.dot(x, x, size));
    if (length > tiny) return length;
    const double scale = largest_of(x, size);
    if (scale == 0) return 0;
    double total = 0;
    for (Py_ssize_t i = 0; i < size; ++i) total += (x[i] / scale) * (x[i] / scale);
    return scale * std::sqrt(total);
}

// The cosine of the angle between two columns.
double alike(const steps &run, const double *x, double length_x, const double *y, double length_y, Py_ssize_t size) {
    if (length_x > tiny && length_y > tiny) return run.dot(x, y, size) / length_x / length_y;
    double total = 0;
    for (Py_ssize_t i = 0; i < size; ++i) total += (x[i] / length_x) * (y[i] / length_y);
    return total;
}

}  // namespace

// One-sided Jacobi: turn pairs of columns until all are at right angles. Their lengths are
// then the singular values, and small ones are as good as large ones.
int nvarray_singular_values(const nvarray_side *matrix, const Py_ssize_t *dims, double *values) noexcept {
    const bool flat = dims[0] < dims[1];
    const Py_ssize_t size = dims[flat], count = dims[!flat], step = matrix->steps[flat], next = matrix->steps[!flat];
    if (!count) return 0;
    const steps &run = best_steps();
    const float_state before = read_state();
    int status = nvarray_not_found;
    try {
        std::vector<double> work(size * count + spare);
        double room[pair_block + spare];
        for (Py_ssize_t j = 0; j < count; ++j)
            for (Py_ssize_t i = 0; i < size; i += pair_block) {
                const Py_ssize_t some = std::min(pair_block, size - i);
                const double *from = read(matrix, j * next + i * step, step, some, room);
                std::copy_n(from, some, &work[j * size + i]);
            }
        double scale = 0;
        for (Py_ssize_t i = 0; i < size * count; ++i) {
            if (!std::isfinite(work[i])) return nvarray_not_finite;
            scale = std::max(scale, std::fabs(work[i]));
        }
        std::fill_n(values, count, 0.0);
        if (scale == 0) return 0;
        for (Py_ssize_t i = 0; i < size * count; ++i) work[i] /= scale;
        for (Py_ssize_t j = 0; j < count; ++j) values[j] = length_of(run, &work[j * size], size);

        bool turned = true;
        for (int sweep = 0; turned && sweep < 60; ++sweep) {
            turned = false;
            // Columns that depend on each other leave one that is nothing but rounding, and
            // it would be turned forever. Any other pair is done long before this.
            const double nothing = sweep < 12 ? 0 : 1e-15 * *std::max_element(values, values + count);
            for (Py_ssize_t p = 0; p < count; ++p)
                for (Py_ssize_t q = p + 1; q < count; ++q) {
                    double *x = &work[p * size], *y = &work[q * size];
                    if (values[p] <= nothing || values[q] <= nothing) continue;
                    const double cosine_between = alike(run, x, values[p], y, values[q], size);
                    if (std::fabs(cosine_between) <= 1e-15) continue;
                    const double apart = (values[q] / values[p] - values[p] / values[q]) / (2 * cosine_between);
                    const double tangent = std::copysign(1.0, apart) / (std::fabs(apart) + std::hypot(1.0, apart));
                    if (tangent == 0) continue;
                    const double cosine = 1 / std::sqrt(1 + tangent * tangent);
                    run.turn(x, y, cosine, cosine * tangent, size);
                    values[p] = length_of(run, x, size);
                    values[q] = length_of(run, y, size);
                    turned = true;
                }
        }
        if (!turned) status = 0;
        for (Py_ssize_t j = 0; j < count; ++j) values[j] *= scale;
    } catch (const std::bad_alloc &) {
        status = nvarray_no_memory;
    }
    write_state(before);
    return status;
}

// Elimination with the largest pivot of each column. The product is kept as a fraction and
// a power of two, so that it can't overflow along the way.
double nvarray_determinant(double *work, Py_ssize_t n, int *status) noexcept {
    const steps &run = best_steps();
    const auto has_nan = [](const double *x, Py_ssize_t size) {
        bool found = false;
        for (Py_ssize_t i = 0; i < size; ++i) found |= x[i] != x[i];
        return found;
    };
    const auto invalid = [status] {
        *status |= nvarray_invalid;
        return std::numeric_limits<double>::quiet_NaN();
    };
    if (has_nan(work, n * n)) return invalid();
    double fraction = 1;
    Py_ssize_t power = 0;
    int sign = 1;
    bool infinite = false;
    for (Py_ssize_t k = 0; k < n; ++k) {
        double *const top = work + k * n;
        Py_ssize_t best = k;
        for (Py_ssize_t i = k; i < n; ++i) {
            const double x = work[i * n + k];
            if (x != x) return invalid();
            if (std::fabs(x) > std::fabs(work[best * n + k])) best = i;
        }
        if (work[best * n + k] == 0) {
            // Infinities may have left a NaN further on.
            return has_nan(work + k * n, (n - k) * n) ? invalid() : 0.0;
        }
        if (best != k) {
            std::swap_ranges(top + k, top + n, work + best * n + k);
            sign = -sign;
        }
        const double pivot = top[k];
        if (pivot < 0) sign = -sign;
        if (std::isinf(pivot)) {
            infinite = true;
        } else {
            int part, more;
            fraction = std::frexp(fraction * std::frexp(std::fabs(pivot), &part), &more);
            power += part + more;
        }
        for (Py_ssize_t i = k + 1; i < n; ++i) {
            double *const row = work + i * n;
            const double factor = row[k] / pivot;
            run.take(row + k + 1, top + k + 1, factor, n - k - 1);
        }
    }
    const bool overflow = power > 1100;
    if (overflow && !infinite) *status |= nvarray_overflow;
    if (infinite || overflow) return std::copysign(std::numeric_limits<double>::infinity(), sign);
    if (power < -1200) return std::copysign(0.0, sign);
    return std::ldexp(sign * fraction, int(power));
}

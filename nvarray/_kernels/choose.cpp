// where and isclose. Both pack a block of each operand, convert it, and then run plain
// loops over the block.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3,no-trapping-math")
#define PAIRS_NO_TRAPS 1
#endif
#include "choose.h"
#include "error_state.h"
#include "move.h"
#include "pairs.h"

#include <algorithm>
#include <cfloat>

namespace {

using byte = unsigned char;
using uint = uint64_t;

struct alignas(32) room { char bytes[(pair_block + spare) * 8]; };

// Some rows of one operand, as consecutive elements.
inline const char *packed(const char *from, int width, Py_ssize_t rows, Py_ssize_t size, Py_ssize_t row_step,
                          Py_ssize_t step, room &spare_room) {
    if (step == 1 && (rows == 1 || row_step == size)) return from;
    pack_long(width, from, spare_room.bytes, rows, size, row_step, step);
    return spare_room.bytes;
}

// Go through a plane a block at a time: several short rows, or a part of a long one.
template<class Block>
PAIRS_INLINE void each_block(const plane &p, int width_a, int width_b, int width_out, Block block) {
    const Py_ssize_t group = std::max<Py_ssize_t>(pair_block / p.size, 1);
    room left, right;
    for (Py_ssize_t row = 0; row < p.rows; row += group) {
        const Py_ssize_t rows = std::min(group, p.rows - row);
        for (Py_ssize_t start = 0; start < p.size; start += pair_block) {
            const Py_ssize_t size = std::min(pair_block, p.size - start);
            block(packed(p.a + (row * p.row_a + start * p.step_a) * width_a, width_a, rows, size, p.row_a, p.step_a, left),
                  packed(p.b + (row * p.row_b + start * p.step_b) * width_b, width_b, rows, size, p.row_b, p.step_b, right),
                  p.out + (row * p.row_out + start * p.step_out) * width_out, rows, size);
        }
    }
}

// All ones where a number is not zero. A NaN counts as true.
PAIRS_INLINE void masks(const char *test, int kind, uint *mask, Py_ssize_t size) {
    if (kind == 2) {
        const byte *from = reinterpret_cast<const byte *>(test);
        byte one[pair_block];
        int32_t wide[pair_block];
        for (Py_ssize_t i = 0; i < size; ++i) one[i] = from[i] < 1 ? from[i] : 1;
        for (Py_ssize_t i = 0; i < size; ++i) wide[i] = one[i];
        for (Py_ssize_t i = 0; i < size; ++i) mask[i] = uint(-int64_t(wide[i]));
        return;
    }
    const word *from = reinterpret_cast<const word *>(test);
    const int sign = kind == 0;  // -0.0 is zero as well
    for (Py_ssize_t i = 0; i < size; ++i) {
        const uint x = from[i].bits << sign;
        mask[i] = 0 - ((x | (0 - x)) >> 63);
    }
}

// Keep what is in `out`, or replace it.
PAIRS_INLINE void blend(const uint *mask, const word *from, word *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) out[i].bits = (from[i].bits & mask[i]) | (out[i].bits & ~mask[i]);
}
PAIRS_INLINE void blend(const byte *test, const byte *from, byte *out, Py_ssize_t size) {
    byte mask[pair_block];
    for (Py_ssize_t i = 0; i < size; ++i) mask[i] = byte(0 - (test[i] < 1 ? test[i] : 1));
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = ((from[i] < 1 ? from[i] : 1) & mask[i]) | (out[i] & ~mask[i]);
}

struct kinds { int test, from, to; };

PAIRS_INLINE void choose_some(const char *test, const char *from, char *out, Py_ssize_t size, const kinds &kind) {
    room room_to_convert;
    char *const converted = room_to_convert.bytes;
    if (kind.to == 2) {
        byte truths[pair_block];
        const word *numbers = reinterpret_cast<const word *>(test);
        if (kind.test != 2) {
            const int sign = kind.test == 0;
            for (Py_ssize_t i = 0; i < size; ++i) truths[i] = (numbers[i].bits << sign) != 0;
            test = reinterpret_cast<const char *>(truths);
        }
        return blend(reinterpret_cast<const byte *>(test), reinterpret_cast<const byte *>(from),
                     reinterpret_cast<byte *>(out), size);
    }
    uint mask[pair_block];
    masks(test, kind.test, mask, size);
    if (kind.from != kind.to) {
        // Only towards a wider type: bool, int64, float64.
        const byte *bools = reinterpret_cast<const byte *>(from);
        if (kind.to == 1) convert(bools, reinterpret_cast<int64_t *>(converted), size);
        else if (kind.from == 2) convert(bools, reinterpret_cast<double *>(converted), size);
        else convert(reinterpret_cast<const int64_t *>(from), reinterpret_cast<double *>(converted), size);
        from = converted;
    }
    blend(mask, reinterpret_cast<const word *>(from), reinterpret_cast<word *>(out), size);
}

// A block of either operand as float64.
PAIRS_INLINE const double *doubles(const char *from, int kind, double *to, Py_ssize_t size) {
    if (kind == 0) return reinterpret_cast<const double *>(from);
    if (kind == 1) convert(reinterpret_cast<const int64_t *>(from), to, size);
    else convert(reinterpret_cast<const byte *>(from), to, size);
    return to;
}

struct closeness { int left, right; double relative, absolute; bool nan_too; };

// One question to a loop, answered with 1.0 or 0.0, is what every compiler can follow.
PAIRS_INLINE void compare_some(const double *x, const double *y, byte *out, Py_ssize_t size, const closeness &ask) {
    double size_x[pair_block], size_y[pair_block], answer[pair_block];
    const double relative = ask.relative, absolute = ask.absolute;
    for (Py_ssize_t i = 0; i < size; ++i) size_x[i] = PAIRS_CHOOSE(x[i] < 0, -x[i], x[i]);
    for (Py_ssize_t i = 0; i < size; ++i) size_y[i] = PAIRS_CHOOSE(y[i] < 0, -y[i], y[i]);
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double apart = x[i] - y[i], limit = absolute + relative * size_y[i];
        const double below = PAIRS_CHOOSE(apart <= limit, 1.0, 0.0);
        answer[i] = PAIRS_CHOOSE(-apart <= limit, below, 0.0);
    }
    for (Py_ssize_t i = 0; i < size; ++i) answer[i] = PAIRS_CHOOSE(size_x[i] <= DBL_MAX, answer[i], 0.0);
    for (Py_ssize_t i = 0; i < size; ++i) answer[i] = PAIRS_CHOOSE(size_y[i] <= DBL_MAX, answer[i], 0.0);
    for (Py_ssize_t i = 0; i < size; ++i) answer[i] = PAIRS_CHOOSE(x[i] == y[i], 1.0, answer[i]);
    if (ask.nan_too)
        for (Py_ssize_t i = 0; i < size; ++i) {
            const double both = PAIRS_CHOOSE(y[i] == y[i], answer[i], 1.0);
            answer[i] = PAIRS_CHOOSE(x[i] == x[i], answer[i], both);
        }
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = answer[i] != 0;
}

// The same loops for any machine and, where there is a choice, for one with AVX2.
void choose_block(const char *test, const char *from, char *out, Py_ssize_t size, const kinds &kind) {
    choose_some(test, from, out, size, kind);
}
void close_block(const double *x, const double *y, byte *out, Py_ssize_t size, const closeness &ask) {
    compare_some(x, y, out, size, ask);
}
#if PAIRS_AVX2
__attribute__((target("avx2"))) void choose_block_wide(const char *test, const char *from, char *out, Py_ssize_t size,
                                                       const kinds &kind) {
    choose_some(test, from, out, size, kind);
}
__attribute__((target("avx2"))) void close_block_wide(const double *x, const double *y, byte *out, Py_ssize_t size,
                                                      const closeness &ask) {
    compare_some(x, y, out, size, ask);
}
#define BEST(any, wide) (nvarray_avx2_supported() ? wide : any)
#else
#define BEST(any, wide) any
#endif

void pair_plane(const kinds &kind, const plane &p, int width_a, int width_b, int width_out) {
    const auto run = BEST(choose_block, choose_block_wide);
    each_block(p, width_a, width_b, width_out, [&](const char *test, const char *from, char *out, Py_ssize_t rows, Py_ssize_t size) {
        if (p.step_out == 1 && (rows == 1 || p.row_out == size)) return run(test, from, out, rows * size, kind);
        room result;
        pack_long(width_out, out, result.bytes, rows, size, p.row_out, p.step_out);
        run(test, from, result.bytes, rows * size, kind);
        spread_long(width_out, result.bytes, out, rows, size, p.row_out, p.step_out);
    });
}

void pair_plane(const closeness &ask, const plane &p, int width_a, int width_b, int) {
    const auto run = BEST(close_block, close_block_wide);
    each_block(p, width_a, width_b, 1, [&](const char *a, const char *b, char *out, Py_ssize_t rows, Py_ssize_t size) {
        double x[pair_block], y[pair_block];
        byte answer[pair_block];
        const Py_ssize_t count = rows * size;
        run(doubles(a, ask.left, x, count), doubles(b, ask.right, y, count), answer, count, ask);
        spread_long(1, reinterpret_cast<const char *>(answer), out, rows, size, p.row_out, p.step_out);
    });
}

// Does an operand have the type of the result? A single number is converted first.
bool as_result(const nvarray_side *side, int out_kind, int ndim, word &number, nvarray_side &ready) {
    ready = *side;
    if (side->kind == out_kind) return true;
    for (int i = 0; i < ndim; ++i)
        if (side->steps[i]) return false;
    const Py_ssize_t one = 1;
    const nvarray_side single = {side->data, side->kind, {0, 0, 0, 0}};
    nvarray_convert(&single, &number, out_kind, &one, &one, 1);
    ready.data = &number;
    return true;
}

template<class T> PAIRS_INLINE T kept(T x) { return x; }
PAIRS_INLINE byte kept(byte x) { return x < 1 ? x : 1; }

// The test is the same along an axis, so each row of it is copied from one side or the
// other. The result is laid out for the last axis, and in blocks any other does well too.
template<class T>
void choose_rows(const nvarray_side *test, const nvarray_side &yes, const nvarray_side &no, T *out,
                 const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim, int along) {
    Py_ssize_t size[4] = {1, 1, 1, 1}, steps[4][4] = {};
    for (int i = 0, next = 4 - ndim; i < ndim; ++i) {
        const int axis = i == along ? 3 : next++;
        size[axis] = dims[i];
        steps[0][axis] = test->steps[i], steps[1][axis] = yes.steps[i];
        steps[2][axis] = no.steps[i], steps[3][axis] = out_steps[i];
    }
    const T *const sources[] = {static_cast<const T *>(yes.data), static_cast<const T *>(no.data)};
    const auto at = [&](int side, Py_ssize_t i, Py_ssize_t j) { return i * steps[side][0] + j * steps[side][1]; };
    const Py_ssize_t step[] = {0, steps[1][3], steps[2][3]}, out_step = steps[3][3];
    const Py_ssize_t block = along == ndim - 1 ? size[3] : 64;
    const auto copy = [&](Py_ssize_t start, Py_ssize_t count, Py_ssize_t i, Py_ssize_t j, Py_ssize_t k) {
        const Py_ssize_t place = at(0, i, j) + k * steps[0][2];
        // -0.0 is zero as well.
        const bool chosen = test->kind == 2 ? static_cast<const byte *>(test->data)[place] != 0
            : static_cast<const word *>(test->data)[place].bits << (test->kind == 0) != 0;
        // Looked up, for a compiler could make a branch of ?: that is hard to guess.
        const int side = 2 - chosen;
        const T *from = sources[side - 1] + at(side, i, j) + k * steps[side][2] + start * step[side];
        T *to = out + at(3, i, j) + k * steps[3][2] + start * out_step;
        if (sizeof(T) == 8 && count >= short_row && step[side] == 1 && out_step == 1)
            std::memcpy(to, from, count * sizeof(T));
        else if (sizeof(T) == 8) copy_row(from, step[side], to, out_step, count);
        else for (Py_ssize_t n = 0; n < count; ++n) to[n * out_step] = kept(from[n * step[side]]);
    };
    for (Py_ssize_t start = 0; start < size[3]; start += block)
        for (Py_ssize_t i = 0; i < size[0]; ++i)
            for (Py_ssize_t j = 0; j < size[1]; ++j)
                for (Py_ssize_t k = 0; k < size[2]; ++k) copy(start, std::min(block, size[3] - start), i, j, k);
}

// The test is the same for every row, so it is made ready once, for as many rows as fit in a
// block. False if the operands don't lend themselves to that.
PAIRS_INLINE void merge(const uint *mask, const word *yes, const word *no, word *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) out[i].bits = (yes[i].bits & mask[i]) | (no[i].bits & ~mask[i]);
}
PAIRS_INLINE void merge(const byte *mask, const byte *yes, const byte *no, byte *out, Py_ssize_t size) {
    PAIRS_LOOP
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = (kept(yes[i]) & mask[i]) | (kept(no[i]) & ~mask[i]);
}
template<class M, class T> void merge_block(const M *mask, const T *yes, const T *no, T *out, Py_ssize_t size) {
    merge(mask, yes, no, out, size);
}
#if PAIRS_AVX2
template<class M, class T>
__attribute__((target("avx2"))) void merge_block_wide(const M *mask, const T *yes, const T *no, T *out, Py_ssize_t size) {
    merge(mask, yes, no, out, size);
}
#endif

template<class M, class T>
bool choose_repeated(const nvarray_side *test, const nvarray_side &yes, const nvarray_side &no, T *out,
                     const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim) {
    const int last = ndim - 1;
    if (ndim < 2) return false;
    const Py_ssize_t width = dims[last];
    const nvarray_side *const sides[] = {&yes, &no};
    // The other axes, those that carry on where the next one stops taken together.
    Py_ssize_t size[3] = {1, 1, 1}, step[2][3] = {}, next = 1;
    int axis = 3;
    for (int i = last; i >= 0; next *= dims[i--]) {
        if (dims[i] != 1 && out_steps[i] != next) return false;
        if (i == last || dims[i] == 1) continue;
        if (test->steps[i]) return false;
        if (axis < 3 && yes.steps[i] == size[axis] * step[0][axis] && no.steps[i] == size[axis] * step[1][axis]) {
            size[axis] *= dims[i];
            continue;
        }
        --axis;
        size[axis] = dims[i], step[0][axis] = yes.steps[i], step[1][axis] = no.steps[i];
    }
    if (axis == 3 || size[2] < 4) return false;
    const auto run = BEST((merge_block<M, T>), (merge_block_wide<M, T>));
    const int bytes = int(sizeof(T)), test_width = test->kind == 2 ? 1 : 8;
    const Py_ssize_t group = std::max<Py_ssize_t>(pair_block / width, 1);
    room rooms[2], packed_test;
    for (Py_ssize_t start = 0; start < width; start += pair_block) {
        const Py_ssize_t some = std::min(pair_block, width - start), most = std::min(group, size[2]);
        M mask[pair_block];
        const char *truths = static_cast<const char *>(test->data) + start * test->steps[last] * test_width;
        truths = packed(truths, test_width, most, some, 0, test->steps[last], packed_test);
        if constexpr (sizeof(M) == 8) masks(truths, test->kind, mask, most * some);
        else if (test->kind == 2) {
            for (Py_ssize_t i = 0; i < most * some; ++i) mask[i] = byte(0 - kept(reinterpret_cast<const byte *>(truths)[i]));
        } else {
            uint wide[pair_block];
            masks(truths, test->kind, wide, most * some);
            for (Py_ssize_t i = 0; i < most * some; ++i) mask[i] = byte(wide[i]);
        }
        // A single number is written out once.
        const T *values[2];
        bool single[2];
        for (int s = 0; s < 2; ++s) {
            single[s] = !step[s][0] && !step[s][1] && !step[s][2] && !sides[s]->steps[last];
            if (single[s]) values[s] = reinterpret_cast<const T *>(packed(static_cast<const char *>(sides[s]->data), bytes, most, some, 0, 0, rooms[s]));
        }
        for (Py_ssize_t i = 0; i < size[0]; ++i)
            for (Py_ssize_t j = 0; j < size[1]; ++j)
                for (Py_ssize_t k = 0; k < size[2]; k += group) {
                    const Py_ssize_t rows = std::min(group, size[2] - k);
                    for (int s = 0; s < 2; ++s) {
                        if (single[s]) continue;
                        const Py_ssize_t place = i * step[s][0] + j * step[s][1] + k * step[s][2] + start * sides[s]->steps[last];
                        values[s] = reinterpret_cast<const T *>(packed(static_cast<const char *>(sides[s]->data) + place * bytes, bytes, rows,
                                                                       some, step[s][2], sides[s]->steps[last], rooms[s]));
                    }
                    run(mask, values[0], values[1], out + ((i * size[1] + j) * size[2] + k) * width + start, rows * some);
                }
    }
    return true;
}

// The axis to choose whole rows along, or -1 if there is none that is worth it.
int row_axis(const nvarray_side *test, const nvarray_side *yes, const nvarray_side *no, int out_kind,
             const Py_ssize_t *dims, int ndim) {
    const int last = ndim - 1;
    if (last < 0) return -1;
    const auto apart = [&](int i) { return std::max(std::abs(yes->steps[i]), std::abs(no->steps[i])); };
    int along = -1;
    // Another axis only pays if it is where the elements are closest.
    for (int i = 0; i < last; ++i)
        if (!test->steps[i] && dims[i] >= short_row && apart(i) < apart(last) && (along < 0 || apart(i) < apart(along))) along = i;
    if (along >= 0) return along;
    return !test->steps[last] && dims[last] > 1 && (out_kind != 2 || dims[last] < short_row) ? last : -1;
}

}  // namespace

void nvarray_choose(const nvarray_side *test, const nvarray_side *yes, const nvarray_side *no, void *out,
                    int out_kind, const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim) noexcept {
    for (int i = 0; i < ndim; ++i)
        if (!dims[i]) return;
    const int along = row_axis(test, yes, no, out_kind, dims, ndim);
    word numbers[2];
    nvarray_side left, right;
    if (as_result(yes, out_kind, ndim, numbers[0], left) && as_result(no, out_kind, ndim, numbers[1], right)) {
        if (along >= 0) {
            if (out_kind == 2) return choose_rows(test, left, right, static_cast<byte *>(out), out_steps, dims, ndim, along);
            return choose_rows(test, left, right, static_cast<word *>(out), out_steps, dims, ndim, along);
        }
        if (out_kind == 2 ? choose_repeated<byte>(test, left, right, static_cast<byte *>(out), out_steps, dims, ndim)
                          : choose_repeated<uint64_t>(test, left, right, static_cast<word *>(out), out_steps, dims, ndim)) return;
    }
    nvarray_convert(no, out, out_kind, out_steps, dims, ndim);
    pair_walk(kinds{test->kind, yes->kind, out_kind}, test, yes, out, out_kind == 2 ? 1 : 8, out_steps, dims, ndim);
}

void nvarray_is_close(const nvarray_side *left, const nvarray_side *right, unsigned char *out,
                      const Py_ssize_t *out_steps, const Py_ssize_t *dims, int ndim, double relative,
                      double absolute, bool nan_too) noexcept {
    const float_state before = read_state();
    pair_walk(closeness{left->kind, right->kind, relative, absolute, nan_too}, left, right, out, 1, out_steps, dims, ndim);
    if (read_state() != before) write_state(before);
}

// Moving elements: copies, conversions, and what an index array or a mask picks.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "move.h"
#include "error_state.h"
#include "pairs.h"

#include <algorithm>
#include <cfenv>
#include <cstring>

namespace {

using byte = unsigned char;

struct own { template<class A, class B> using in = A; };
template<class T> struct as {
    template<class A, class B> using in = typename std::conditional<std::is_same<A, byte>::value, T, A>::type;
    template<class A> static PAIRS_INLINE T of(A x, A) { return converted<T>(x); }
    static PAIRS_INLINE T of(T x, T) { return x; }
};
struct as_truth : own {
    template<class A> static PAIRS_INLINE bool of(A x, A) { return x != 0; }
    static PAIRS_INLINE byte of(byte x, byte) { return x; }
};

// By the kind it comes from, and then the kind it becomes.
#define TABLE(form) \
    {{nullptr, form<as<int64_t>, double, byte>, form<as_truth, double, byte>}, \
     {form<as<double>, int64_t, byte>, nullptr, form<as_truth, int64_t, byte>}, \
     {form<as<double>, byte, byte>, form<as<int64_t>, byte, byte>, form<as_truth, byte, byte>}}

}  // namespace

nvarray_loop nvarray_convert_wide(int from, int to) noexcept;

#if defined(PAIRS_WIDE_FILE)
nvarray_loop nvarray_convert_wide(int from, int to) noexcept {
    static const kernel table[3][3] = TABLE(portable);
    return table[from][to];
}
#else

namespace {

inline kernel convert_loop(int from, int to) {
    static const kernel portable_table[3][3] = TABLE(portable);
#if PAIRS_AVX2
    static const kernel wide_table[3][3] = TABLE(wide);
    if (nvarray_avx2_supported()) return wide_table[from][to];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_convert_wide(from, to);
#endif
    return portable_table[from][to];
}

// Bytes back to front, eight at a time. Compilers know this for a byte swap.
PAIRS_INLINE void reversed(const byte *from, byte *to, Py_ssize_t size) {
    Py_ssize_t i = 0;
    for (; size - i >= 8; i += 8) {
        uint64_t x;
        std::memcpy(&x, from - i - 7, 8);
        x = (x >> 32) | (x << 32);
        x = ((x >> 16) & 0x0000ffff0000ffff) | ((x & 0x0000ffff0000ffff) << 16);
        x = ((x >> 8) & 0x00ff00ff00ff00ff) | ((x & 0x00ff00ff00ff00ff) << 8);
        std::memcpy(to + i, &x, 8);
    }
    for (; i < size; ++i) to[i] = from[-i];
}
PAIRS_INLINE void reversed(const word *from, word *to, Py_ssize_t size) {
    for (Py_ssize_t i = 0; i < size; ++i) to[i] = from[-i];
}

// Copy between one and two times `Half` bytes, as two pieces that may overlap.
template<int Half>
PAIRS_INLINE void copy_ends(const void *from, void *to, Py_ssize_t bytes) {
    char first[Half], last[Half];
    std::memcpy(first, from, Half);
    std::memcpy(last, static_cast<const char *>(from) + bytes - Half, Half);
    std::memcpy(to, first, Half);
    std::memcpy(static_cast<char *>(to) + bytes - Half, last, Half);
}

// One row, whatever its steps. A call to memcpy only pays for a longer one.
template<class T>
PAIRS_INLINE void row(const T *from, Py_ssize_t from_step, T *to, Py_ssize_t to_step, Py_ssize_t size) {
    const Py_ssize_t bytes = size * Py_ssize_t(sizeof(T));
    if (to_step == 1 && from_step == 1 && bytes >= 8) {
        if (bytes <= 16) copy_ends<8>(from, to, bytes);
        else if (bytes <= 32) copy_ends<16>(from, to, bytes);
        else if (bytes <= 64) copy_ends<32>(from, to, bytes);
        else std::memcpy(to, from, bytes);
    }
    else if (from_step == 0) {
        const T same = *from;
        if (to_step == 1) for (Py_ssize_t i = 0; i < size; ++i) to[i] = same;
        else for (Py_ssize_t i = 0; i < size; ++i) to[i * to_step] = same;
    } else if (to_step == 1 && from_step == -1 && size >= 16) {
        reversed(from, to, size);
    } else if (to_step == 1 && from_step == 2 && size >= 16) {
        for (Py_ssize_t i = 0; i < size; ++i) to[i] = from[2 * i];
    } else copy_row(from, from_step, to, to_step, size);
}

template<class T> struct copying {};

// Every element a few times over. Knowing how many makes a vector of it.
template<int Count, class T>
void few_repeats(const T *__restrict from, Py_ssize_t step, T *__restrict to, Py_ssize_t to_step, Py_ssize_t rows) {
    if (to_step == Count) {
        for (Py_ssize_t i = 0; i < rows; ++i) {
            const T same = from[i * step];
            for (int k = 0; k < Count; ++k) to[i * Count + k] = same;
        }
        return;
    }
    for (Py_ssize_t i = 0; i < rows; ++i) {
        const T same = from[i * step];
        for (int k = 0; k < Count; ++k) to[i * to_step + k] = same;
    }
}

template<class T>
void pair_plane(copying<T>, const plane &p, int, int, int) {
    const T *from = reinterpret_cast<const T *>(p.a);
    T *to = reinterpret_cast<T *>(p.out);
    if (!p.step_a && p.step_out == 1 && p.size > 1 && p.size <= 4) {
        if (p.size == 2) few_repeats<2>(from, p.row_a, to, p.row_out, p.rows);
        else if (p.size == 3) few_repeats<3>(from, p.row_a, to, p.row_out, p.rows);
        else few_repeats<4>(from, p.row_a, to, p.row_out, p.rows);
        return;
    }
    if (p.rows >= 4 && few_columns(from, p.row_a, p.step_a, to, p.row_out, p.step_out, p.rows, p.size)) return;
    // Turning rows into columns goes in strips, to stay on the same few cache lines.
    constexpr Py_ssize_t strip = 16;
    const bool turns = p.rows >= strip && p.size > strip && p.step_a &&
                       (distance(p.step_a) > distance(p.row_a) || distance(p.step_out) > distance(p.row_out));
    const Py_ssize_t width = turns ? strip : p.size;
    for (Py_ssize_t start = 0; start < p.size; start += width) {
        const Py_ssize_t size = std::min(width, p.size - start);
        const T *a = from + start * p.step_a;
        T *out = to + start * p.step_out;
        for (Py_ssize_t i = 0; i < p.rows; ++i)
            row(a + i * p.row_a, p.step_a, out + i * p.row_out, p.step_out, size);
    }
}

// Bools from elsewhere, which can be true without being 1. Bytes with steps on both sides
// go straight from one to the other.
struct cleaning {};
PAIRS_INLINE void clean_eight(const byte *from, byte *to) {
    uint64_t x;
    std::memcpy(&x, from, 8);
    x = truth_of_eight(x);
    std::memcpy(to, &x, 8);
}
// Four at a time, for any steps.
void clean_row(const byte *from, Py_ssize_t from_step, byte *to, Py_ssize_t to_step, Py_ssize_t size) {
#if defined(_WIN32) && defined(__clang__)
    // As in copy_row.
    Py_ssize_t from_three = 3 * from_step, to_three = 3 * to_step;
    __asm__("" : "+r"(from_three), "+r"(to_three));
    for (; size >= 4; size -= 4, from += 4 * from_step, to += 4 * to_step) {
        const byte a = from[0] != 0, b = from[from_step] != 0, c = from[2 * from_step] != 0, d = from[from_three] != 0;
        to[0] = a, to[to_step] = b, to[2 * to_step] = c, to[to_three] = d;
    }
#endif
    for (; size >= 4; size -= 4, from += 4 * from_step, to += 4 * to_step) {
        const byte a = from[0] != 0, b = from[from_step] != 0, c = from[2 * from_step] != 0, d = from[3 * from_step] != 0;
        to[0] = a, to[to_step] = b, to[2 * to_step] = c, to[3 * to_step] = d;
    }
    for (; size > 0; --size, from += from_step, to += to_step) *to = *from != 0;
}
void pair_plane(cleaning, plane p, int, int, int) {
    if (p.step_a == 1 && p.step_out == 1 && p.size >= 8 && p.size < 2 * short_row && p.rows > 1) {
        for (Py_ssize_t i = 0; i < p.rows; ++i) {
            const byte *from = reinterpret_cast<const byte *>(p.a) + i * p.row_a;
            byte *to = reinterpret_cast<byte *>(p.out) + i * p.row_out;
            for (Py_ssize_t k = 0; k + 8 < p.size; k += 8) clean_eight(from + k, to + k);
            clean_eight(from + p.size - 8, to + p.size - 8);
        }
        return;
    }
    if (p.rows >= 4 && few_columns<true>(reinterpret_cast<const byte *>(p.a), p.row_a, p.step_a, reinterpret_cast<byte *>(p.out),
                                         p.row_out, p.step_out, p.rows, p.size)) return;
    if (p.step_out == 1 && (p.size >= short_row || p.step_a == 1 || !p.step_a)) return pair_plane(convert_loop(2, 2), p, 1, 1, 1);
    for (Py_ssize_t i = 0; i < p.rows; ++i) {
        const byte *from = reinterpret_cast<const byte *>(p.a) + i * p.row_a;
        byte *to = reinterpret_cast<byte *>(p.out) + i * p.row_out;
        clean_row(from, p.step_a, to, p.step_out, p.size);
    }
}

// Joined axes, longest runs last. Returns how many are left, one at least.
int join_axes(Py_ssize_t *dims, Py_ssize_t *a, Py_ssize_t *b, int ndim) {
    int count = 0;
    for (int i = 0; i < ndim; ++i) {
        if (dims[i] == 1) continue;
        if (count && a[count - 1] == dims[i] * a[i] && b[count - 1] == dims[i] * b[i]) {
            dims[count - 1] *= dims[i], a[count - 1] = a[i], b[count - 1] = b[i];
        } else {
            dims[count] = dims[i], a[count] = a[i], b[count] = b[i];
            ++count;
        }
    }
    if (!count) dims[0] = 1, a[0] = b[0] = 1, count = 1;
    return count;
}

// Call `body` with the two offsets of every row over the first `ndim` axes, in order.
template<class Body>
PAIRS_INLINE void each_row(const Py_ssize_t *dims, const Py_ssize_t *a, const Py_ssize_t *b, int ndim, Body body) {
    Py_ssize_t at[4] = {}, x = 0, y = 0;
    for (int i = 0; i < ndim; ++i)
        if (!dims[i]) return;
    while (true) {
        body(x, y);
        int i = ndim - 1;
        for (; i >= 0; --i) {
            x += a[i], y += b[i];
            if (++at[i] < dims[i]) break;
            x -= at[i] * a[i], y -= at[i] * b[i];
            at[i] = 0;
        }
        if (i < 0) return;
    }
}

template<class T>
void gather_places(const T *source, const nvarray_pick &pick, const int64_t *places, T *out) {
    const Py_ssize_t none[4] = {};
    Py_ssize_t dims[4], steps[4], dense[4], size = 1;
    int after = pick.ndim - pick.before;
    for (int i = after - 1; i >= 0; --i) {
        dims[i] = pick.dims[pick.before + i], steps[i] = pick.steps[pick.before + i];
        dense[i] = size, size *= dims[i];
    }
    if (!size) return;
    after = join_axes(dims, steps, dense, after);
    each_row(pick.dims, pick.steps, none, pick.before, [&](Py_ssize_t start, Py_ssize_t) {
        const T *from = source + pick.origin + start;
        if (size == 1) {
            for (Py_ssize_t i = 0; i < pick.count; ++i) out[i] = from[places[i]];
        } else if (after == 1) {
            const Py_ssize_t step = steps[0];
            for (Py_ssize_t i = 0; i < pick.count; ++i) row(from + places[i], step, out + i * size, 1, size);
        } else {
            for (Py_ssize_t i = 0; i < pick.count; ++i)
                each_row(dims, steps, dense, after - 1, [&](Py_ssize_t x, Py_ssize_t y) {
                    row(from + places[i] + x, steps[after - 1], out + i * size + y, 1, dims[after - 1]);
                });
        }
        out += pick.count * size;
    });
}

template<class T>
void scatter_places(T *target, const nvarray_pick &pick, const int64_t *places, const T *values, bool repeats) {
    const Py_ssize_t none[4] = {};
    Py_ssize_t dims[4], steps[4], dense[4], size = 1;
    int after = pick.ndim - pick.before;
    for (int i = after - 1; i >= 0; --i) {
        dims[i] = pick.dims[pick.before + i], steps[i] = pick.steps[pick.before + i];
        dense[i] = repeats ? 0 : size, size *= dims[i];
    }
    if (!size) return;
    after = join_axes(dims, steps, dense, after);
    if (repeats) dense[after - 1] = 0;
    const Py_ssize_t block = repeats ? 0 : size;
    each_row(pick.dims, pick.steps, none, pick.before, [&](Py_ssize_t start, Py_ssize_t) {
        T *to = target + pick.origin + start;
        if (size == 1) {
            for (Py_ssize_t i = 0; i < pick.count; ++i) to[places[i]] = values[i * block];
        } else {
            for (Py_ssize_t i = 0; i < pick.count; ++i)
                each_row(dims, steps, dense, after - 1, [&](Py_ssize_t x, Py_ssize_t y) {
                    row(values + i * block + y, dense[after - 1], to + places[i] + x, steps[after - 1], dims[after - 1]);
                });
        }
        values += pick.count * block;
    });
}

// Eight mask bytes at once.
PAIRS_INLINE uint64_t eight(const byte *mask) { uint64_t bits; std::memcpy(&bits, mask, 8); return bits; }

PAIRS_INLINE word chosen(byte test, word a, word b) {
    const uint64_t mask = 0 - uint64_t(test != 0);
    return {(a.bits & mask) | (b.bits & ~mask)};
}
PAIRS_INLINE byte chosen(byte test, byte a, byte b) { return test ? a : b; }

// Write every element and move on only past the ones that count, so that nothing
// depends on guessing the mask. `left` is how many are still to come.
template<class T>
T *mask_row(const T *from, Py_ssize_t step, const byte *mask, Py_ssize_t mask_step, Py_ssize_t size, T *out,
            Py_ssize_t &left) {
    Py_ssize_t i = 0;
    T *const end = out + left;
    if (mask_step == 1)
        for (; size - i >= 8 && end - out >= 8; i += 8) {
            if (!eight(mask + i)) continue;
            for (Py_ssize_t j = i; j < i + 8; ++j) {
                *out = from[j * step];
                out += mask[j] != 0;
            }
        }
    for (; i < size && out < end; ++i) {
        *out = from[i * step];
        out += mask[i * mask_step] != 0;
    }
    left = end - out;
    return out;
}

template<class T>
const T *put_row(T *to, Py_ssize_t step, const byte *mask, Py_ssize_t mask_step, Py_ssize_t size, const T *values,
                 bool repeats, Py_ssize_t &left) {
    const Py_ssize_t next = !repeats;
    Py_ssize_t i = 0;
    if (repeats && step == 1 && mask_step == 1) {
        // Every element is written, with the new value or its own.
        const T same = *values;
        for (; i < size; ++i) to[i] = chosen(mask[i], same, to[i]);
        return values;
    }
    for (; i < size && left; ++i) {
        if (mask_step == 1 && size - i >= 8 && !eight(mask + i)) {
            i += 7;
            continue;
        }
        if (mask[i * mask_step]) {
            to[i * step] = *values;
            values += next, --left;
        }
    }
    return values;
}

// The axes of an array and its mask, joined. Returns the axes outside the innermost.
int mask_axes(const Py_ssize_t *steps, const Py_ssize_t *mask_steps, const Py_ssize_t *dims, int ndim,
              Py_ssize_t *own_dims, Py_ssize_t *own_steps, Py_ssize_t *own_mask) {
    std::copy(dims, dims + ndim, own_dims);
    std::copy(steps, steps + ndim, own_steps);
    std::copy(mask_steps, mask_steps + ndim, own_mask);
    return join_axes(own_dims, own_steps, own_mask, ndim) - 1;
}

template<class T>
void mask_gather(const T *source, const Py_ssize_t *steps, const byte *mask, const Py_ssize_t *mask_steps,
                 const Py_ssize_t *dims, int ndim, T *out, Py_ssize_t count) {
    Py_ssize_t d[4], s[4], m[4];
    const int last = mask_axes(steps, mask_steps, dims, ndim, d, s, m);
    each_row(d, s, m, last, [&](Py_ssize_t x, Py_ssize_t y) {
        out = mask_row(source + x, s[last], mask + y, m[last], d[last], out, count);
    });
}

template<class T>
void mask_scatter(T *target, const Py_ssize_t *steps, const byte *mask, const Py_ssize_t *mask_steps,
                  const Py_ssize_t *dims, int ndim, const T *values, bool repeats, Py_ssize_t count) {
    Py_ssize_t d[4], s[4], m[4];
    const int last = mask_axes(steps, mask_steps, dims, ndim, d, s, m);
    each_row(d, s, m, last, [&](Py_ssize_t x, Py_ssize_t y) {
        values = put_row(target + x, s[last], mask + y, m[last], d[last], values, repeats, count);
    });
}

}  // namespace

void nvarray_copy(const void *source, const Py_ssize_t *steps, void *out, const Py_ssize_t *out_steps,
                  const Py_ssize_t *dims, int ndim, int width) noexcept {
    if (ndim == 1 && *steps == 1 && *out_steps == 1) {
        std::memcpy(out, source, *dims * width);
        return;
    }
    // A few elements take less time than getting ready for more.
    if (ndim == 1 && width == 8 && *dims <= 64) {
        const auto *from = static_cast<const word *>(source);
        auto *to = static_cast<word *>(out);
        for (Py_ssize_t i = 0; i < *dims; ++i) to[i * *out_steps] = from[i * *steps];
        return;
    }
    static const byte idle = 0;
    nvarray_side from = {source, width == 1 ? 2 : 1, {}};
    const nvarray_side nothing = {&idle, 2, {}};
    std::copy(steps, steps + ndim, from.steps);
    if (width == 1) pair_walk(copying<byte>(), &from, &nothing, out, 1, out_steps, dims, ndim);
    else pair_walk(copying<word>(), &from, &nothing, out, 8, out_steps, dims, ndim);
}

bool nvarray_convert(const nvarray_side *source, void *out, int out_kind, const Py_ssize_t *out_steps,
                     const Py_ssize_t *dims, int ndim) noexcept {
    if (source->kind == out_kind && out_kind != 2) {
        nvarray_copy(source->data, source->steps, out, out_steps, dims, ndim, 8);
        return false;
    }
    static const byte idle = 0;
    const nvarray_side nothing = {&idle, 2, {}};
    if (source->kind == out_kind) {
        pair_walk(cleaning(), source, &nothing, out, 1, out_steps, dims, ndim);
        return false;
    }
    const float_state before = read_state();
    if (before & state_invalid) write_state(before & ~state_invalid);
    // An int becomes the nearest float, as in Python, even if the program rounds otherwise.
    const int rounding = std::fegetround();
    if (rounding != FE_TONEAREST) std::fesetround(FE_TONEAREST);
    pair_walk(convert_loop(source->kind, out_kind), source, &nothing, out, out_kind == 2 ? 1 : 8, out_steps, dims,
              ndim);
    if (rounding != FE_TONEAREST) std::fesetround(rounding);
    const float_state after = read_state();
    if (after != before) write_state(before);
    return source->kind == 0 && out_kind == 1 && (after & state_invalid);
}

void nvarray_gather(const void *source, const nvarray_pick *pick, const int64_t *places, void *out,
                    int width) noexcept {
    if (width == 1) gather_places(static_cast<const byte *>(source), *pick, places, static_cast<byte *>(out));
    else gather_places(static_cast<const word *>(source), *pick, places, static_cast<word *>(out));
}

void nvarray_scatter(void *target, const nvarray_pick *pick, const int64_t *places, const void *values,
                     bool repeats, int width) noexcept {
    if (width == 1) scatter_places(static_cast<byte *>(target), *pick, places, static_cast<const byte *>(values), repeats);
    else scatter_places(static_cast<word *>(target), *pick, places, static_cast<const word *>(values), repeats);
}

bool nvarray_add_places(const int64_t *indices, const Py_ssize_t *index_steps, const Py_ssize_t *dims,
                        int ndim, Py_ssize_t length, Py_ssize_t step, int mode, int64_t *places) noexcept {
    const Py_ssize_t none[4] = {}, size = dims[ndim - 1], index_step = index_steps[ndim - 1];
    uint64_t bad = 0;
    each_row(dims, index_steps, none, ndim - 1, [&](Py_ssize_t start, Py_ssize_t) {
        const int64_t *from = indices + start;
        uint64_t wrong = 0;  // MSVC would keep `bad` in memory
        if (mode == nvarray_index_strict) {
            for (Py_ssize_t i = 0; i < size; ++i) {
                const int64_t index = from[i * index_step];
                wrong |= uint64_t(index) >= uint64_t(length);
                places[i] = int64_t(uint64_t(places[i]) + uint64_t(index) * uint64_t(step));
            }
        } else if (mode == nvarray_index_raise) {
            for (Py_ssize_t i = 0; i < size; ++i) {
                const int64_t raw = from[i * index_step], index = raw + (raw < 0 ? length : 0);
                wrong |= uint64_t(index) >= uint64_t(length);
                places[i] = int64_t(uint64_t(places[i]) + uint64_t(index) * uint64_t(step));
            }
        } else {
            for (Py_ssize_t i = 0; i < size; ++i) {
                int64_t index = from[i * index_step];
                if (index < 0 || index >= length) {
                    if (mode == nvarray_index_clip) index = index < 0 ? 0 : length - 1;
                    else if ((index %= length) < 0) index += length;
                }
                places[i] += index * step;
            }
        }
        bad |= wrong;
        places += size;
    });
    return !bad;
}

Py_ssize_t nvarray_mask_count(const unsigned char *mask, const Py_ssize_t *steps, const Py_ssize_t *dims,
                              int ndim) noexcept {
    Py_ssize_t d[4], s[4], m[4], count = 0;
    const int last = mask_axes(steps, steps, dims, ndim, d, s, m);
    each_row(d, s, m, last, [&](Py_ssize_t x, Py_ssize_t) {
        const byte *from = mask + x;
        // A byte can count to 255 before it has to be added up.
        for (Py_ssize_t start = 0; start < d[last]; start += 248) {
            const Py_ssize_t size = std::min<Py_ssize_t>(248, d[last] - start);
            byte some = 0;
            if (s[last] == 1) for (Py_ssize_t i = 0; i < size; ++i) some = byte(some + (from[start + i] != 0));
            else for (Py_ssize_t i = 0; i < size; ++i) some = byte(some + (from[(start + i) * s[last]] != 0));
            count += some;
        }
    });
    return count;
}

void nvarray_mask_gather(const void *source, const Py_ssize_t *steps, const unsigned char *mask,
                         const Py_ssize_t *mask_steps, const Py_ssize_t *dims, int ndim, void *out,
                         Py_ssize_t count, int width) noexcept {
    if (width == 1) mask_gather(static_cast<const byte *>(source), steps, mask, mask_steps, dims, ndim, static_cast<byte *>(out), count);
    else mask_gather(static_cast<const word *>(source), steps, mask, mask_steps, dims, ndim, static_cast<word *>(out), count);
}

void nvarray_mask_scatter(void *target, const Py_ssize_t *steps, const unsigned char *mask,
                          const Py_ssize_t *mask_steps, const Py_ssize_t *dims, int ndim, const void *values,
                          bool repeats, Py_ssize_t count, int width) noexcept {
    if (width == 1) mask_scatter(static_cast<byte *>(target), steps, mask, mask_steps, dims, ndim, static_cast<const byte *>(values), repeats, count);
    else mask_scatter(static_cast<word *>(target), steps, mask, mask_steps, dims, ndim, static_cast<const word *>(values), repeats, count);
}
#endif

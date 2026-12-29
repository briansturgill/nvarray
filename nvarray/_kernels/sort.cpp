// Sorting.
//
//   switch     Values alone, or places too. A run that is in order already is copied.
//   convert    Every element becomes a 64-bit key, and the smaller key always goes
//              first, whatever the type or the direction. A key turns back into its
//              value, so that values alone need nothing beside them.
//   calculate  A run in the opposite order is turned round. A tiny one counts how many go
//              before each element. Others are dealt over as many groups as there are
//              elements, and a group that is still large is dealt again. What has not
//              spread after a few deals is left to std::sort, or dealt byte by byte. In a
//              long run with few different keys, each key is counted instead.
//              All keep the order of equals.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "sort.h"
#include "error_state.h"
#include "native.h"
#include "pairs.h"

#include <algorithm>
#include <cmath>
#include <cstdlib>
#include <cstring>
#include <limits>
#include <type_traits>

namespace {

using byte = unsigned char;
using bits64 = uint64_t;

constexpr bits64 sign = bits64(1) << 63;
constexpr Py_ssize_t tiny = 16, dealt = 256, beside = 8;

PAIRS_INLINE bits64 key_of(int64_t x) { return bits64(x) ^ sign; }
PAIRS_INLINE bits64 key_of(byte x) { return x != 0; }
PAIRS_INLINE bits64 key_of(double x) {
    bits64 bits;
    std::memcpy(&bits, &x, 8);
    // Both zeros are one key, and all NaNs are another, past infinity.
    if (!(bits << 1)) return sign;
    if ((bits & ~sign) > bits64(0x7ff0000000000000)) return ~bits64(0);
    // Turn all bits of a negative number, and only the sign of others.
    return bits ^ ((0 - (bits >> 63)) | sign);
}

PAIRS_INLINE void from_key(bits64 key, int64_t *x) { *x = int64_t(key ^ sign); }
PAIRS_INLINE void from_key(bits64 key, byte *x) { *x = byte(key); }
PAIRS_INLINE void from_key(bits64 key, double *x) {
    const bits64 bits = key ^ (((key >> 63) - 1) | sign);
    std::memcpy(x, &bits, 8);
}

// Whether the key says less than the element did: it knows no sign of a zero, and no NaN
// from another.
PAIRS_INLINE bool forgets(double x) {
    bits64 bits;
    std::memcpy(&bits, &x, 8);
    return bits == sign || x != x;
}
PAIRS_INLINE bool forgets(int64_t) { return false; }
PAIRS_INLINE bool forgets(byte) { return false; }

// What gets moved about: a key, or a key and the place it came from.
struct placed {
    bits64 key;
    int64_t place;
};
PAIRS_INLINE bits64 key(bits64 x) { return x; }
PAIRS_INLINE bits64 key(const placed &x) { return x.key; }
PAIRS_INLINE void make(bits64 *to, bits64 key, Py_ssize_t) { *to = key; }
PAIRS_INLINE void make(placed *to, bits64 key, Py_ssize_t place) { *to = {key, place}; }
inline bool operator<(const placed &a, const placed &b) {
    return a.key != b.key ? a.key < b.key : a.place < b.place;
}

// Compare every two once. That is more work than an insertion sort, but nothing in it
// has to be guessed. Every number is an int64, so that all compilers can use vectors.
template<class E> void sort_tiny(E *run, E *spare, Py_ssize_t size) {
    int64_t keys[tiny], before[tiny] = {};
    for (Py_ssize_t i = 0; i < size; ++i) keys[i] = int64_t(key(run[i]) ^ sign);
    for (Py_ssize_t i = 1; i < size; ++i) {
        const int64_t here = keys[i];
        int64_t earlier = 0;
        for (Py_ssize_t j = 0; j < i; ++j) {
            const int64_t later = here < keys[j] ? 1 : 0;
            before[j] += later, earlier += later;
        }
        before[i] += i - earlier;
    }
    for (Py_ssize_t i = 0; i < size; ++i) spare[before[i]] = run[i];
    std::copy(spare, spare + size, run);
}

// From the lowest byte to the highest. A byte that is the same everywhere, with no bit
// in `varying`, is skipped.
template<class E> void sort_long(E *run, E *spare, Py_ssize_t size, bits64 varying) {
    E *from = run, *to = spare;
    for (int shift = 0; shift < 64; shift += 8) {
        if (!(varying >> shift & 255)) continue;
        Py_ssize_t place[256] = {}, at = 0;
        for (Py_ssize_t i = 0; i < size; ++i) ++place[key(from[i]) >> shift & 255];
        for (Py_ssize_t &n : place) {
            const Py_ssize_t here = n;
            n = at, at += here;
        }
        for (Py_ssize_t i = 0; i < size; ++i) to[place[key(from[i]) >> shift & 255]++] = from[i];
        std::swap(from, to);
    }
    if (from != run) std::copy(from, from + size, run);
}

// The group of an element is found from the smallest and the largest one: for a float by its
// value, and for the others by the first bits of the distance. Those bits also suit floats
// of one sign that are crowded near zero.
constexpr Py_ssize_t most_groups = 8192, first_groups = 512, few = 16;
constexpr int deepest = 4;

template<class A> struct grouping {
    bits64 low;
    int shift = 0;
    Py_ssize_t groups;
    grouping(bits64 low, bits64 high, bits64, Py_ssize_t size) : low(low) {
        while ((high - low) >> shift >= bits64(size)) ++shift;
        groups = Py_ssize_t((high - low) >> shift) + 1;
    }
    PAIRS_INLINE Py_ssize_t of(bits64 key) const { return Py_ssize_t((key - low) >> shift); }
};
template<> struct grouping<double> {
    bits64 flip;
    double first, scale;
    Py_ssize_t groups;
    bool usable;
    grouping(bits64 low, bits64 high, bits64 flip, Py_ssize_t size) : flip(flip), groups(size) {
        double last;
        from_key(low ^ flip, &first), from_key(high ^ flip, &last);
        scale = double(size - 1) / (last - first);
        // Not for infinity, NaN or a distance that overflows.
        usable = std::abs(scale) > 0 && std::abs(scale) <= std::numeric_limits<double>::max();
    }
    PAIRS_INLINE Py_ssize_t of(bits64 key) const {
        double x;
        from_key(key ^ flip, &x);
        // The rounding mode of the caller can put the last one a little over.
        return std::min(Py_ssize_t((x - first) * scale), groups - 1);
    }
};

template<class E> void insertion_sort(const E *from, E *to, Py_ssize_t size) {
    for (Py_ssize_t i = 0; i < size; ++i) {
        const E x = from[i];
        Py_ssize_t at = i;
        for (; at && key(x) < key(to[at - 1]); --at) to[at] = to[at - 1];
        to[at] = x;
    }
}

template<class A, class E>
void sort_run(E *run, E *spare, Py_ssize_t size, bits64 varying, bits64 flip, int depth = 0);

// Deal the elements out over their groups, and sort each group. When it is `alone`, a group
// is a single number.
template<class A, class E, class G>
void deal(E *run, E *spare, Py_ssize_t size, bits64 varying, bits64 flip, int depth, const G &group, bool alone) {
    int32_t place[most_groups + 1];
    std::fill(place, place + group.groups + 1, 0);
    for (Py_ssize_t i = 0; i < size; ++i) ++place[group.of(key(run[i])) + 1];
    if constexpr (std::is_same<E, bits64>::value && std::is_same<G, grouping<int64_t>>::value) if (alone) {
        // Each group is one number, and there is nothing beside it.
        for (Py_ssize_t i = 0; i < group.groups; ++i)
            for (int32_t n = place[i + 1]; n; --n) make(run++, group.low + bits64(i), 0);
        return;
    }
    int32_t largest = 0;
    for (Py_ssize_t i = 1; i <= group.groups; ++i) largest = std::max(largest, place[i]), place[i] += place[i - 1];
    for (Py_ssize_t i = 0; i < size; ++i) spare[place[group.of(key(run[i]))]++] = run[i];
    if (alone) std::copy(spare, spare + size, run);
    else if (largest <= few) insertion_sort(spare, run, size);
    else for (Py_ssize_t i = 0, start = 0; i < group.groups; start = place[i++]) {
        const Py_ssize_t count = place[i] - start;
        if (count <= few) {
            insertion_sort(spare + start, run + start, count);
            continue;
        }
        std::copy(spare + start, spare + start + count, run + start);
        sort_run<A>(run + start, spare + start, count, varying, flip, depth + 1);
    }
}

// Count each different key, and deal the elements out in their order. False, with nothing changed,
// once there are more than a few of them. Each has a slot to itself: when two want the same
// one, all move to where another factor puts them.
template<class E> bool sort_repeated(E *run, E *spare, Py_ssize_t size) {
    constexpr Py_ssize_t slots = 512, most = 32;
    bits64 keys[slots], different[most], factor = bits64(0x9e3779b97f4a7c15);
    int64_t count[slots] = {}, counts[most];
    Py_ssize_t found = 0;
    const auto slot_of = [&](bits64 key) { return size_t(key * factor >> 55); };
    const auto settle = [&] {
        for (int tries = 0; tries < 32; ++tries) {
            Py_ssize_t i = 0;
            for (; i < found && !count[slot_of(different[i])]; ++i)
                keys[slot_of(different[i])] = different[i], count[slot_of(different[i])] = counts[i];
            if (i == found) return true;
            while (i--) count[slot_of(different[i])] = 0;
            factor = factor * bits64(0xd1342543de82ef95) + 2;
        }
        return false;
    };
    for (Py_ssize_t i = 0; i < size; ++i) {
        const bits64 here = key(run[i]);
        const size_t slot = slot_of(here);
        if (count[slot] && keys[slot] == here) {
            ++count[slot];
            continue;
        }
        if (found == most) return false;
        if (!count[slot]) {
            keys[slot] = different[found++] = here, count[slot] = 1;
            continue;
        }
        for (Py_ssize_t j = 0; j < found; ++j) {
            int64_t &n = count[slot_of(different[j])];
            counts[j] = n, n = 0;
        }
        different[found] = here, counts[found++] = 1;
        if (!settle()) return false;
    }
    std::sort(different, different + found);
    if constexpr (std::is_same<E, bits64>::value) {
        for (Py_ssize_t i = 0; i < found; ++i) run = std::fill_n(run, count[slot_of(different[i])], different[i]);
    } else {
        int64_t at = 0;
        for (Py_ssize_t i = 0; i < found; ++i) {
            int64_t &n = count[slot_of(different[i])];
            const int64_t here = n;
            n = at, at += here;
        }
        for (Py_ssize_t i = 0; i < size; ++i) spare[count[slot_of(key(run[i]))]++] = run[i];
        std::copy(spare, spare + size, run);
    }
    return true;
}

template<class A, class E>
void sort_run(E *run, E *spare, Py_ssize_t size, bits64 varying, bits64 flip, int depth) {
    if (size <= tiny) return sort_tiny(run, spare, size);
    if (!depth && size >= 2 * dealt && sort_repeated(run, spare, size)) return;
    if (depth == deepest || size > std::numeric_limits<int32_t>::max()) {
        if (size < dealt) std::sort(run, run + size);
        else sort_long(run, spare, size, varying);
        return;
    }
    bits64 low = key(run[0]), high = low;
    for (Py_ssize_t i = 1; i < size; ++i) low = std::min(low, key(run[i])), high = std::max(high, key(run[i]));
    if (low == high) return;
    // Too many groups at once don't fit in the cache.
    const Py_ssize_t groups = size <= 4 * most_groups ? std::min(size, most_groups) : first_groups;
    if constexpr (std::is_same<A, double>::value) {
        const grouping<double> group(low, high, flip, groups);
        if (group.usable && (!depth || ((low ^ high) & sign)))
            return deal<A>(run, spare, size, varying, flip, depth, group, false);
    }
    const grouping<int64_t> group(low, high, flip, groups);
    deal<A>(run, spare, size, varying, flip, depth, group,
            !std::is_same<A, double>::value && low + bits64(group.groups) - 1 == high);
}

// Give the zeros and the NaNs back as they were, in the order they had.
template<class A>
void restore(const A *from, Py_ssize_t step, const bits64 *run, Py_ssize_t size, A *to, Py_ssize_t to_step,
             bits64 flip) {
    for (const bits64 same : {sign ^ flip, ~bits64(0) ^ flip}) {
        Py_ssize_t at = std::lower_bound(run, run + size, same) - run;
        for (Py_ssize_t i = 0; i < size && at < size && run[at] == same; ++i)
            if ((key_of(from[i * step]) ^ flip) == same) to[at++ * to_step] = from[i * step];
    }
}
PAIRS_INLINE void restore(const void *, Py_ssize_t, const placed *, Py_ssize_t, void *, Py_ssize_t, bits64) {}

PAIRS_INLINE void put(bits64 key, bits64 flip, byte *to) { from_key(key ^ flip, to); }
PAIRS_INLINE void put(bits64 key, bits64 flip, int64_t *to) { from_key(key ^ flip, to); }
PAIRS_INLINE void put(bits64 key, bits64 flip, double *to) { from_key(key ^ flip, to); }
PAIRS_INLINE void put(const placed &x, bits64, int64_t *to) { *to = x.place; }

// Eight tiny runs together. False if the keys forget something, or there is no native code.
template<class A, class T>
bool sort_beside(const A *from, Py_ssize_t step, Py_ssize_t across, Py_ssize_t size, bits64 flip, bool places,
                 T *to, Py_ssize_t to_step, Py_ssize_t to_across) {
    int64_t keys[beside * tiny], place[beside * tiny];
    unsigned lost = 0;
    for (Py_ssize_t i = 0; i < size; ++i)
        for (Py_ssize_t lane = 0; lane < beside; ++lane) {
            const A x = from[i * step + lane * across];
            keys[i * beside + lane] = int64_t(key_of(x) ^ flip ^ sign);
            lost |= forgets(x);
        }
    if (lost && !places) return false;
    if (places)
        for (Py_ssize_t i = 0; i < size * beside; ++i) place[i] = i / beside;
    if (!native::sort_columns(keys, places ? place : nullptr, size)) return false;
    for (Py_ssize_t i = 0; i < size; ++i)
        for (Py_ssize_t lane = 0; lane < beside; ++lane) {
            T &out = to[i * to_step + lane * to_across];
            if (places) out = T(place[i * beside + lane]);
            else put(bits64(keys[i * beside + lane]) ^ sign, flip, &out);
        }
    return true;
}

// `lanes` runs that lie side by side, `across` apart in the source.
template<class A, class E, class T>
void sort_lanes(const A *from, Py_ssize_t step, Py_ssize_t across, Py_ssize_t size, Py_ssize_t lanes, bits64 flip,
                T *to, Py_ssize_t to_step, Py_ssize_t to_across, E *room) {
    constexpr bool values = std::is_same<E, bits64>::value;
    if (lanes == beside && size > 1 && size <= tiny && sort_beside(from, step, across, size, flip, !values, to, to_step, to_across))
        return;
    E *spare = room + lanes * size;
    unsigned lost = 0;
    const bool together = lanes > 1 && std::abs(across) < std::abs(step);
    for (Py_ssize_t i = 0, last = together ? size : lanes; i < last; ++i)
        for (Py_ssize_t j = 0, stop = together ? lanes : size; j < stop; ++j) {
            const Py_ssize_t lane = together ? j : i, at = together ? i : j;
            const A x = from[at * step + lane * across];
            make(room + lane * size + at, key_of(x) ^ flip, at);
            lost |= values && forgets(x);
        }
    for (Py_ssize_t lane = 0; lane < lanes; ++lane) {
        E *run = room + lane * size;
        unsigned disorder = 0, order = 0;
        bits64 varying = 0;
        for (Py_ssize_t i = 1; i < size; ++i) {
            disorder |= key(run[i]) < key(run[i - 1]);
            order |= key(run[i]) >= key(run[i - 1]);
            varying |= key(run[i]) ^ key(run[i - 1]);
        }
        if (disorder && !order) std::reverse(run, run + size);
        else if (disorder) sort_run<A>(run, spare, size, varying, flip);
    }
    if (lanes > 1 && to_across < to_step) {
        for (Py_ssize_t i = 0; i < size; ++i)
            for (Py_ssize_t lane = 0; lane < lanes; ++lane)
                put(room[lane * size + i], flip, to + i * to_step + lane * to_across);
    } else {
        for (Py_ssize_t lane = 0; lane < lanes; ++lane)
            for (Py_ssize_t i = 0; i < size; ++i) put(room[lane * size + i], flip, to + i * to_step + lane * to_across);
    }
    for (Py_ssize_t lane = 0; lost && lane < lanes; ++lane)
        restore(from + lane * across, step, room + lane * size, size, to + lane * to_across, to_step, flip);
}

template<class A, class E, class T>
bool sort_axis(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis, bool descending, void *out) {
    // Four axes, the unused ones in front. Runs along the last other axis go together.
    Py_ssize_t size[4] = {1, 1, 1, 1}, step[4] = {}, out_step[4], next = 1;
    for (int i = 0; i < ndim; ++i) size[4 - ndim + i] = dims[i], step[4 - ndim + i] = source->steps[i];
    for (int i = 3; i >= 0; --i) out_step[i] = next, next *= size[i];
    axis += 4 - ndim;
    const int z = axis == 3 ? 2 : 3, y = axis < z - 1 ? z - 1 : z - 2 + (axis > z), x = 6 - axis - z - y;
    const Py_ssize_t count = size[axis], lanes = std::min(beside, size[z]);
    E few[(beside + 1) * tiny], *room = few;
    if (count > tiny) {
        room = size_t(count) < std::numeric_limits<size_t>::max() / sizeof(E) / (beside + 1)
                   ? static_cast<E *>(std::malloc(size_t(count) * size_t(lanes + 1) * sizeof(E))) : nullptr;
        if (!room) return false;
    }
    for (Py_ssize_t i = 0; i < size[x]; ++i)
        for (Py_ssize_t j = 0; j < size[y]; ++j)
            for (Py_ssize_t k = 0; k < size[z]; k += lanes)
                sort_lanes<A, E>(static_cast<const A *>(source->data) + i * step[x] + j * step[y] + k * step[z],
                                 step[axis], step[z], count, std::min(lanes, size[z] - k),
                                 descending ? ~bits64(0) : 0,
                                 static_cast<T *>(out) + i * out_step[x] + j * out_step[y] + k * out_step[z],
                                 out_step[axis], out_step[z], room);
    if (room != few) std::free(room);
    return true;
}

// Whether a vector is in order already and has no NaN. It stops soon if not.
template<class A> bool in_order(const A *a, Py_ssize_t step, Py_ssize_t size) {
    constexpr Py_ssize_t some = 32;
    for (Py_ssize_t i = 1; i < size; i += some) {
        const Py_ssize_t stop = std::min(some, size - i);
        const A *from = a + (i - 1) * step;
        int64_t wrong = 0;
        if (step == 1) for (Py_ssize_t j = 0; j < stop; ++j) wrong |= int64_t(!(from[j] <= from[j + 1]));
        else for (Py_ssize_t j = 0; j < stop; ++j) wrong |= int64_t(!(from[j * step] <= from[(j + 1) * step]));
        if (wrong) return false;
    }
    return true;
}

// The answer for such a vector: itself, or the places 0, 1, 2 and so on.
template<class A> bool copy_ordered(const nvarray_side *source, Py_ssize_t size, bool places, void *out) {
    const A *a = static_cast<const A *>(source->data);
    const Py_ssize_t step = source->steps[0];
    if (!in_order(a, step, size)) return false;
    if (places) for (Py_ssize_t i = 0; i < size; ++i) static_cast<int64_t *>(out)[i] = i;
    else if (step == 1) std::memcpy(out, a, size * sizeof(A));
    else for (Py_ssize_t i = 0; i < size; ++i) static_cast<A *>(out)[i] = a[i * step];
    return true;
}

PAIRS_INLINE bool before(double a, double b) { return a < b || (a == a && b != b); }
PAIRS_INLINE bool before(int64_t a, int64_t b) { return a < b; }
PAIRS_INLINE bool before(byte a, byte b) { return !a && b; }

template<class A>
void sort_rows(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, int64_t *order) {
    const A *a = static_cast<const A *>(source->data);
    const Py_ssize_t row = source->steps[0], step = source->steps[1];
    for (Py_ssize_t i = 0; i < rows; ++i) order[i] = i;
    std::stable_sort(order, order + rows, [=](int64_t i, int64_t j) {
        for (Py_ssize_t k = 0; k < cols; ++k) {
            const A x = a[i * row + k * step], y = a[j * row + k * step];
            if (before(x, y)) return true;
            if (before(y, x)) return false;
        }
        return false;
    });
}

template<class A>
Py_ssize_t groups(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, const int64_t *order,
                  bool equal_nan, int64_t *starts) {
    const A *a = static_cast<const A *>(source->data);
    const Py_ssize_t row = source->steps[0], step = source->steps[1];
    Py_ssize_t count = 1, last = order ? order[0] : 0;
    starts[0] = 0;
    for (Py_ssize_t i = 1; i < rows; ++i) {
        const Py_ssize_t here = order ? order[i] : i;
        bool differs = false;
        for (Py_ssize_t k = 0; k < cols && !differs; ++k) {
            const A x = a[last * row + k * step], y = a[here * row + k * step];
            const bool same = std::is_same<A, byte>::value ? !x == !y : x == y;
            differs = !same && !(equal_nan && x != x && y != y);
        }
        starts[count] = i;
        count += differs;
        last = here;
    }
    return count;
}

template<class A>
Py_ssize_t distinct(A *a, Py_ssize_t size, bool equal_nan, int64_t *starts) {
    Py_ssize_t count = 1;
    A last = a[0];
    if (starts) starts[0] = 0;
    for (Py_ssize_t i = 1; i < size; ++i) {
        const A x = a[i];
        const bool same = (x == last) | (equal_nan & (x != x) & (last != last));
        a[count] = last = x;
        if (starts) starts[count] = i;
        count += !same;
    }
    return count;
}

}  // namespace

bool nvarray_sort(const nvarray_side *source, const Py_ssize_t *dims, int ndim, int axis, bool descending,
                  bool places, void *out) noexcept {
    using sorter = bool (*)(const nvarray_side *, const Py_ssize_t *, int, int, bool, void *);
    static const sorter table[2][3] = {
        {sort_axis<double, bits64, double>, sort_axis<int64_t, bits64, int64_t>, sort_axis<byte, bits64, byte>},
        {sort_axis<double, placed, int64_t>, sort_axis<int64_t, placed, int64_t>, sort_axis<byte, placed, int64_t>}};
    // Finding groups isn't a calculation that can go wrong for the caller.
    const float_state before = read_state();
    const bool ordered = ndim == 1 && dims[0] > tiny && !descending && source->kind < 2 &&
        (source->kind == 0 ? copy_ordered<double>(source, dims[0], places, out) : copy_ordered<int64_t>(source, dims[0], places, out));
    const bool done = ordered || table[places][source->kind](source, dims, ndim, axis, descending, out);
    if (read_state() != before) write_state(before);
    return done;
}

void nvarray_sort_rows(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, int64_t *order) noexcept {
    if (source->kind == 0) sort_rows<double>(source, rows, cols, order);
    else if (source->kind == 1) sort_rows<int64_t>(source, rows, cols, order);
    else sort_rows<byte>(source, rows, cols, order);
}

Py_ssize_t nvarray_groups(const nvarray_side *source, Py_ssize_t rows, Py_ssize_t cols, const int64_t *order,
                          bool equal_nan, int64_t *starts) noexcept {
    if (!rows) return 0;
    if (source->kind == 0) return groups<double>(source, rows, cols, order, equal_nan, starts);
    if (source->kind == 1) return groups<int64_t>(source, rows, cols, order, equal_nan, starts);
    return groups<byte>(source, rows, cols, order, equal_nan, starts);
}

Py_ssize_t nvarray_distinct(void *values, int kind, Py_ssize_t size, bool equal_nan, int64_t *starts) noexcept {
    if (!size) return 0;
    if (kind == 0) return distinct(static_cast<double *>(values), size, equal_nan, starts);
    if (kind == 1) return distinct(static_cast<int64_t *>(values), size, equal_nan, starts);
    return distinct(static_cast<byte *>(values), size, equal_nan, starts);
}

// Coordinates and bins: from elements to places, and from places to elements.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "places.h"

#include <algorithm>
#include <cstring>

namespace {

using byte = unsigned char;

// For each way eight bools can be, the places of the trues, and how many there are.
struct true_places {
    byte at[256][8] = {}, count[256] = {};
    constexpr true_places() {
        for (int bits = 0; bits < 256; ++bits)
            for (int k = 0; k < 8; ++k)
                if (bits >> k & 1) at[bits][count[bits]++] = byte(k);
    }
};

inline bool low_byte_first() {
    const uint16_t one = 1;
    byte first;
    std::memcpy(&first, &one, 1);
    return first;
}

// Packed bools, eight at a time. Returns how many were looked at.
inline Py_ssize_t find_trues(const byte *row, Py_ssize_t size, int64_t *out, Py_ssize_t apart, Py_ssize_t count,
                             Py_ssize_t *found) {
    static constexpr true_places places;
    constexpr uint64_t low = 0x0101010101010101, most = 0x7f7f7f7f7f7f7f7f;
    Py_ssize_t i = 0, done = *found;
    if (!low_byte_first()) return 0;
    while (i + 8 <= size && done < count) {
        uint64_t eight[8];
        // Most masks have long runs of false.
        if (i + 64 <= size) {
            std::memcpy(eight, row + i, 64);
            if (!(eight[0] | eight[1] | eight[2] | eight[3] | eight[4] | eight[5] | eight[6] | eight[7])) {
                i += 64;
                continue;
            }
        }
        const Py_ssize_t stop = std::min(size - 7, i + 64);
        for (; i < stop && done < count; i += 8) {
            std::memcpy(eight, row + i, 8);
            if (!eight[0]) continue;
            // The top bit of every byte that isn't zero, moved together into one byte.
            const uint64_t trues = (((eight[0] & most) + most) | eight[0]) >> 7 & low;
            const int bits = int((trues * 0x0102040810204080) >> 56);
            int64_t *to = out + done * apart;
            // Writing all eight is quicker than counting, where there is room for them.
            const int writes = done + 8 <= count ? 8 : places.count[bits];
            if (writes == 8) {
                for (int k = 0; k < 8; ++k) to[k * apart] = i + places.at[bits][k];
            } else {
                for (int k = 0; k < writes; ++k) to[k * apart] = i + places.at[bits][k];
            }
            done += places.count[bits];
        }
    }
    *found = done;
    return i;
}

template<class A>
void nonzero(const nvarray_side *source, const Py_ssize_t *dims, int ndim, Py_ssize_t count,
             int64_t *const *targets, Py_ssize_t apart) {
    const int last = ndim - 1;
    const Py_ssize_t size = dims[last], step = source->steps[last];
    const A *row = static_cast<const A *>(source->data);
    int64_t *columns = targets[last];
    Py_ssize_t at[4] = {}, found = 0;
    while (found < count) {
        const Py_ssize_t before = found;
        Py_ssize_t i = 0;
        if constexpr (sizeof(A) == 1)
            if (step == 1) i = find_trues(row, size, columns, apart, count, &found);
        // The place is written first and only kept if the element counts, so that
        // nothing depends on guessing which ones do.
        for (; i < size && found < count; ++i) {
            columns[found * apart] = i;
            found += row[i * step] != 0;
        }
        for (int axis = 0; axis < last; ++axis)
            for (Py_ssize_t k = before; k < found; ++k) targets[axis][k * apart] = at[axis];
        int axis = last - 1;
        for (; axis >= 0; --axis) {
            row += source->steps[axis];
            if (++at[axis] < dims[axis]) break;
            row -= at[axis] * source->steps[axis];
            at[axis] = 0;
        }
        if (axis < 0) return;
    }
}

// Dividing 32-bit numbers is several times quicker, and most arrays are small enough.
template<class Number>
bool unravel(const int64_t *indices, Py_ssize_t size, const Py_ssize_t *dims, const int *order, int ndim,
             int64_t *const *targets, uint64_t total) {
    uint64_t bad = 0;
    for (Py_ssize_t i = 0; i < size; ++i) bad |= uint64_t(indices[i]) >= total;
    if (bad) return false;
    Number length[4] = {1, 1, 1, 1};
    for (int k = 0; k < ndim; ++k) length[k] = Number(dims[order[k]]);
    for (Py_ssize_t i = 0; i < size; ++i) {
        Number left = Number(indices[i]);
        for (int k = 0; k + 1 < ndim; ++k) {
            const Number next = left / length[k];
            targets[order[k]][i] = int64_t(left - next * length[k]);
            left = next;
        }
        targets[order[ndim - 1]][i] = int64_t(left);
    }
    return true;
}

}  // namespace

void nvarray_nonzero(const nvarray_side *source, const Py_ssize_t *dims, int ndim, Py_ssize_t count,
                     int64_t *const *targets, Py_ssize_t step) noexcept {
    if (source->kind == 0) nonzero<double>(source, dims, ndim, count, targets, step);
    else if (source->kind == 1) nonzero<int64_t>(source, dims, ndim, count, targets, step);
    else nonzero<byte>(source, dims, ndim, count, targets, step);
}

bool nvarray_unravel(const int64_t *indices, Py_ssize_t size, const Py_ssize_t *dims, const int *order,
                     int ndim, int64_t *const *targets) noexcept {
    uint64_t total = 1;
    for (int i = 0; i < ndim; ++i) total *= uint64_t(dims[i]);
    if (total <= UINT32_MAX) return unravel<uint32_t>(indices, size, dims, order, ndim, targets, total);
    return unravel<uint64_t>(indices, size, dims, order, ndim, targets, total);
}

void nvarray_count_bins(const int64_t *bins, Py_ssize_t size, int64_t *counts, Py_ssize_t length) noexcept {
    // Adding to the same bin twice in a row is slow, so four counts take turns.
    constexpr Py_ssize_t few = 256;
    Py_ssize_t i = 0;
    if (length <= few && size >= 4 * few) {
        int64_t turns[4][few] = {};
        for (; i + 4 <= size; i += 4)
            for (int k = 0; k < 4; ++k) ++turns[k][bins[i + k]];
        for (Py_ssize_t j = 0; j < length; ++j)
            counts[j] += turns[0][j] + turns[1][j] + turns[2][j] + turns[3][j];
    }
    for (; i < size; ++i) ++counts[bins[i]];
}

void nvarray_add_weights(const int64_t *bins, const double *weights, Py_ssize_t size, double *sums) noexcept {
    // In order, as every other order rounds differently.
    for (Py_ssize_t i = 0; i < size; ++i) sums[bins[i]] += weights[i];
}

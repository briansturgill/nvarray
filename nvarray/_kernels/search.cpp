// Searching in sorted data, and lines between points.
//
// Eight queries go down the data together. Each step halves what is left for all of
// them, so queries in any order do well. Where the last ones ended is tried first, for
// queries are often in order too.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "search.h"
#include "error_state.h"
#include "pairs.h"

#include <algorithm>

namespace {

using byte = unsigned char;
constexpr Py_ssize_t lanes = 8;

// Whether an element goes before the place of the query.
template<bool Right> PAIRS_INLINE bool passes(double x, double query) {
    return Right ? (x <= query) | (query != query) : (x < query) | ((query != query) & (x == x));
}
template<bool Right> PAIRS_INLINE bool passes(int64_t x, int64_t query) { return Right ? x <= query : x < query; }

// `half` or 0. A branch here costs three times as much, and Clang makes one unless it is
// told that the test can't be guessed.
PAIRS_INLINE Py_ssize_t half_if(bool test, Py_ssize_t half) {
#if defined(_WIN32) && defined(__clang__) && defined(__aarch64__)
    // Here it makes one even so, unless the test is hidden.
    Py_ssize_t mask = -Py_ssize_t(test);
    __asm__("" : "+r"(mask));
    return half & mask;
#elif defined(__clang__)
    return __builtin_unpredictable(test) ? half : 0;
#else
    return half & -Py_ssize_t(test);
#endif
}

template<bool Right, class A, class T>
PAIRS_INLINE void find(const A *data, Py_ssize_t step, Py_ssize_t size, const T *queries, Py_ssize_t count, Py_ssize_t *place) {
    for (Py_ssize_t k = 0; k < count; ++k) place[k] = 0;
    if (!size) return;
    for (Py_ssize_t left = size; left > 1; left -= left / 2) {
        const Py_ssize_t half = left / 2;
        for (Py_ssize_t k = 0; k < count; ++k)
            place[k] += half_if(passes<Right>(converted<T>(value(data[(place[k] + half - 1) * step])), queries[k]), half);
    }
    for (Py_ssize_t k = 0; k < count; ++k)
        place[k] += passes<Right>(converted<T>(value(data[place[k] * step])), queries[k]);
}

// The same, but look first at the few elements after `near`, where the last query ended.
// It is 0 if the last ones weren't close together and in order, and then nothing is tried.
template<bool Right, class A, class T>
PAIRS_INLINE void find_near(const A *data, Py_ssize_t step, Py_ssize_t size, const T *queries, Py_ssize_t count,
                            Py_ssize_t *place, Py_ssize_t &near) {
    constexpr Py_ssize_t window = 16;
    if (near && size > 2 * window) {
        const Py_ssize_t low = std::min(near, size - window);
        const T below = converted<T>(value(data[(low - 1) * step])), above = converted<T>(value(data[(low + window - 1) * step]));
        int outside = 0;
        for (Py_ssize_t k = 0; k < count; ++k) outside |= int(!passes<Right>(below, queries[k])) | int(passes<Right>(above, queries[k]));
        if (!outside) {
            find<Right>(data + low * step, step, window - 1, queries, count, place);
            for (Py_ssize_t k = 0; k < count; ++k) place[k] += low;
            near = place[count - 1];
            return;
        }
    }
    find<Right>(data, step, size, queries, count, place);
    const Py_ssize_t across = place[count - 1] - place[0];
    near = across >= 0 && across < window ? place[count - 1] : 0;
}

template<class T, class A>
void search(const nvarray_side *data, Py_ssize_t size, const void *queries, Py_ssize_t count, bool right,
            int64_t *out) {
    Py_ssize_t place[lanes], near = 0;
    for (Py_ssize_t i = 0; i < count; i += lanes) {
        const Py_ssize_t some = std::min(lanes, count - i);
        const T *these = static_cast<const T *>(queries) + i;
        const A *from = static_cast<const A *>(data->data);
        if (right) find_near<true>(from, data->steps[0], size, these, some, place, near);
        else find_near<false>(from, data->steps[0], size, these, some, place, near);
        for (Py_ssize_t k = 0; k < some; ++k) out[i + k] = place[k];
    }
}

}  // namespace

void nvarray_search(const nvarray_side *data, Py_ssize_t size, const void *queries, Py_ssize_t count, int kind,
                    bool right, int64_t *out) noexcept {
    using searcher = void (*)(const nvarray_side *, Py_ssize_t, const void *, Py_ssize_t, bool, int64_t *);
    static const searcher table[2][3] = {{search<double, double>, search<double, int64_t>, search<double, byte>},
                                         {nullptr, search<int64_t, int64_t>, search<int64_t, byte>}};
    const float_state before = read_state();
    table[kind][data->kind](data, size, queries, count, right, out);
    write_state(before);
}

void nvarray_interp(const double *queries, Py_ssize_t count, const double *points, Py_ssize_t point_step,
                    const double *values, Py_ssize_t value_step, Py_ssize_t size, double left, double right,
                    double *out) noexcept {
    const double first = points[0], last = points[(size - 1) * point_step];
    if (size == 1) {
        // Here a NaN gets the value of the only point.
        for (Py_ssize_t i = 0; i < count; ++i) out[i] = queries[i] < first ? left : queries[i] > first ? right : values[0];
        return;
    }
    Py_ssize_t place[lanes], near = 0;
    // The line that the last queries were all on. Often the next ones are too.
    bool held = false;
    double from = 0, to = 0, base = 0, rise = 0;
    for (Py_ssize_t start = 0; start < count; start += lanes) {
        const Py_ssize_t some = std::min(lanes, count - start);
        if (held) {
            int outside = 0;
            for (Py_ssize_t k = 0; k < some; ++k) outside |= int(!(queries[start + k] >= from)) | int(!(queries[start + k] < to));
            if (!outside) {
                for (Py_ssize_t k = 0; k < some; ++k) {
                    const double x = queries[start + k], y = rise * (x - from) + base;
                    out[start + k] = PAIRS_CHOOSE(x == from, base, y);
                }
                continue;
            }
        }
        find_near<true>(points, point_step, size, queries + start, some, place, near);
        Py_ssize_t apart = 0;
        for (Py_ssize_t k = 0; k < some; ++k) apart |= place[k] ^ place[0];
        held = !apart && place[0] > 0 && place[0] < size;
        if (held) {
            const Py_ssize_t i = place[0] - 1;
            from = points[i * point_step], to = points[(i + 1) * point_step], base = values[i * value_step];
            rise = (values[(i + 1) * value_step] - base) / (to - from);
            held = rise - rise == 0;  // not for an infinity or a NaN
        }
        for (Py_ssize_t k = 0; k < some; ++k) {
            const double x = queries[start + k];
            const Py_ssize_t i = place[k] - 1;
            double y;
            if (x != x) y = x;
            else if (x < first || i < 0) y = left;
            else if (x > last) y = right;
            else if (i == size - 1 || points[i * point_step] == x) y = values[i * value_step];
            else {
                const double x0 = points[i * point_step], x1 = points[(i + 1) * point_step];
                const double y0 = values[i * value_step], y1 = values[(i + 1) * value_step];
                const double slope = (y1 - y0) / (x1 - x0);
                y = slope * (x - x0) + y0;
                // An infinity on the left may still give a number from the right.
                if (y != y) y = slope * (x - x1) + y1;
                if (y != y && y0 == y1) y = y0;
            }
            out[start + k] = y;
        }
    }
}

#include "search.h"
#include "platform.h"
#include "axis.h"
#include "sorting.h"
#include <algorithm>
#include <cmath>
#include <cstring>
#include <type_traits>

template<class Compare, class Value>
static inline Compare nvarray_search_value(Value value) noexcept {
    if (std::is_same<Value, unsigned char>::value) return value != 0;
    return static_cast<Compare>(value);
}

template<class Value>
static bool nvarray_search_plain(Value value) noexcept {
    if (std::is_same<Value, double>::value) {
        uint64_t bits;
        const double number = static_cast<double>(value);
        memcpy(&bits, &number, sizeof(bits));
        const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
        return magnitude == 0 || (magnitude >= UINT64_C(0x0010000000000000)
                                  && magnitude < UINT64_C(0x7ff0000000000000));
    }
    return true;
}

template<class Compare, class Source>
static bool nvarray_search_is_ordered(const Source *data, Py_ssize_t size,
                                      Py_ssize_t step) noexcept {
    if (!nvarray_search_plain(data[0])) return false;
    Compare previous = nvarray_search_value<Compare>(data[0]);
    Py_ssize_t i = 1;
    if (std::is_same<Compare, int64_t>::value) {
        for (; i <= size - 8; i += 8) {
            unsigned unordered = 0;
            for (Py_ssize_t lane = 0; lane < 8; ++lane) {
                const Compare current = nvarray_search_value<Compare>(data[(i + lane) * step]);
                unordered |= current < previous;
                previous = current;
            }
            if (unordered) return false;
        }
    }
    for (; i < size; ++i) {
        const Source value = data[i * step];
        if (!nvarray_search_plain(value)) return false;
        const Compare current = nvarray_search_value<Compare>(value);
        if (current < previous) return false;
        previous = current;
    }
    return true;
}

template<class Compare, class Source, class Query, bool right>
static void nvarray_search_ordered_block(
    const Source *data, Py_ssize_t size, Py_ssize_t step,
    const Query *queries, Py_ssize_t query_step, int64_t *target
) noexcept {
    constexpr Py_ssize_t block = 8;
    Compare keys[block];
    Py_ssize_t base[block] = {};
    for (Py_ssize_t lane = 0; lane < block; ++lane)
        keys[lane] = nvarray_search_value<Compare>(queries[lane * query_step]);
    // Each lane keeps the start of its remaining sorted search interval.
    for (Py_ssize_t length = size; length > 1; length -= length / 2) {
        const Py_ssize_t half = length / 2;
        for (Py_ssize_t lane = 0; lane < block; ++lane) {
            const auto item = nvarray_search_value<Compare>(data[(base[lane] + half - 1) * step]);
            base[lane] += (right ? item <= keys[lane] : item < keys[lane]) ? half : 0;
        }
    }
    for (Py_ssize_t lane = 0; lane < block; ++lane) {
        const auto item = nvarray_search_value<Compare>(data[base[lane] * step]);
        target[lane] = base[lane] + (right ? item <= keys[lane] : item < keys[lane]);
    }
}

template<class Source, class Query>
static void nvarray_search_typed(
    const Source *data, Py_ssize_t size, Py_ssize_t step, const Query *queries,
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
    Py_ssize_t count, bool right, int64_t *target
) noexcept {
    using Compare = typename std::conditional<
        std::is_same<Source, double>::value || std::is_same<Query, double>::value,
        double, int64_t
    >::type;
    const Py_ssize_t last = ndim - 1, width = dims[last], rows = count / width;
    const Py_ssize_t query_step = steps[last];
    Py_ssize_t coordinates[4] = {}, offset = 0;
    // Bit screening leaves only normal values and zeros, whose comparisons
    // are exact under all rounding and denormal modes.
    const bool can_batch_float = std::is_same<Source, double>::value
        && std::is_same<Query, double>::value && NVARRAY_IEEE_BINARY64
        && sizeof(double) == sizeof(uint64_t);
    const bool batch = width >= 8 && count >= 64 && count >= size / 4
        && (std::is_same<Compare, int64_t>::value || can_batch_float)
        && nvarray_search_is_ordered<Compare>(data, size, step);
    for (Py_ssize_t row = 0; row < rows; ++row) {
        for (Py_ssize_t col = 0; col < width;) {
            if (batch && col <= width - 8) {
                const Query *start = queries + offset + col * query_step;
                bool plain = true;
                if (std::is_same<Compare, double>::value) {
                    for (Py_ssize_t lane = 0; lane < 8; ++lane)
                        plain &= nvarray_search_plain(start[lane * query_step]);
                }
                if (plain) {
                    if (right)
                        nvarray_search_ordered_block<Compare, Source, Query, true>(
                            data, size, step, start, query_step, target
                        );
                    else
                        nvarray_search_ordered_block<Compare, Source, Query, false>(
                            data, size, step, start, query_step, target
                        );
                    col += 8;
                    target += 8;
                    continue;
                }
            }
            const Compare query = nvarray_search_value<Compare>(queries[offset + col * query_step]);
            Py_ssize_t low = 0, high = size;
            while (low < high) {
                const Py_ssize_t mid = low + (high - low) / 2;
                const Compare item = nvarray_search_value<Compare>(data[mid * step]);
                bool move_right;
                if (std::is_same<Compare, double>::value) {
                    const bool less = !std::isnan(item) && (std::isnan(query) || item < query);
                    const bool equal = (std::isnan(item) && std::isnan(query)) || item == query;
                    move_right = less | (right & equal);
                } else {
                    move_right = item < query || (right && item == query);
                }
                if (move_right) low = mid + 1;
                else high = mid;
            }
            *target++ = low;
            ++col;
        }
        if (row + 1 < rows)
            offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, last, offset);
    }
}

template<class Source>
static void nvarray_search_queries(
    const Source *data, Py_ssize_t size, Py_ssize_t step, const void *queries,
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
    Py_ssize_t count, int query_kind, bool right, int64_t *target
) noexcept {
    if (query_kind == 0)
        nvarray_search_typed(data, size, step, static_cast<const double *>(queries),
                             dims, steps, ndim, count, right, target);
    else if (query_kind == 1)
        nvarray_search_typed(data, size, step, static_cast<const int64_t *>(queries),
                             dims, steps, ndim, count, right, target);
    else
        nvarray_search_typed(data, size, step, static_cast<const unsigned char *>(queries),
                             dims, steps, ndim, count, right, target);
}

template<int stride>
static bool nvarray_uniform_int_grid(const int64_t *data, Py_ssize_t size,
                                     Py_ssize_t step, uint64_t gap) noexcept {
    const Py_ssize_t pitch = stride ? stride : step;
    const uint64_t first = static_cast<uint64_t>(data[0]);
    uint64_t different = 0;
    for (Py_ssize_t i = 1; i < size - 1; ++i)
        different |= static_cast<uint64_t>(data[i * pitch]) ^ (first + i * gap);
    return different == 0;
}

static bool nvarray_search_uniform_int(
    const int64_t *data, Py_ssize_t size, Py_ssize_t step, const int64_t *queries,
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
    Py_ssize_t count, bool right, int64_t *target
) noexcept {
    if (size < 16 || count < 64 || count < size / 4) return false;
    const int64_t first = data[0], last = data[(size - 1) * step];
    if (last <= first || data[step] <= first) return false;
    const uint64_t gap = static_cast<uint64_t>(data[step]) - static_cast<uint64_t>(first);
    const uint64_t distance = static_cast<uint64_t>(last) - static_cast<uint64_t>(first);
    const Py_ssize_t middle = size / 2;
    if (distance / (size - 1) != gap || distance % (size - 1) ||
            static_cast<uint64_t>(data[middle * step]) != static_cast<uint64_t>(first) + middle * gap)
        return false;
    const bool uniform = step == 1 ? nvarray_uniform_int_grid<1>(data, size, step, gap)
        : step == 2 ? nvarray_uniform_int_grid<2>(data, size, step, gap)
        : nvarray_uniform_int_grid<0>(data, size, step, gap);
    if (!uniform) return false;

    // Unsigned differences cover even a grid spanning both signed extremes.
    const bool binary_gap = (gap & (gap - 1)) == 0;
    int shift = 0;
    if (binary_gap)
        for (uint64_t remaining = gap; remaining > 1; remaining >>= 1) ++shift;
    const Py_ssize_t inner_axis = ndim - 1, width = dims[inner_axis], rows = count / width;
    Py_ssize_t coordinates[4] = {}, offset = 0;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        for (Py_ssize_t column = 0; column < width; ++column) {
            const int64_t query = queries[offset + column * steps[inner_axis]];
            if (query < first) {
                *target++ = 0;
            } else if (query > last) {
                *target++ = size;
            } else {
                const uint64_t delta = static_cast<uint64_t>(query) - static_cast<uint64_t>(first);
                const uint64_t slot = binary_gap ? delta >> shift : delta / gap;
                *target++ = slot + (right || slot * gap != delta);
            }
        }
        if (row + 1 < rows)
            offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, inner_axis, offset);
    }
    return true;
}

// Integral binary64 values in this range convert exactly in every rounding mode.
static bool nvarray_search_float_integer(double value, int64_t *result) noexcept {
    uint64_t bits;
    memcpy(&bits, &value, 8);
    const uint64_t magnitude = bits & UINT64_C(0x7fffffffffffffff);
    if (!magnitude) { *result = 0; return true; }
    const int exponent = static_cast<int>(magnitude >> 52) - 1023;
    if (exponent < 0 || exponent > 52) return false;
    const int shift = 52 - exponent;
    const uint64_t mantissa = (magnitude & UINT64_C(0x000fffffffffffff)) | UINT64_C(0x0010000000000000);
    if (mantissa & ((UINT64_C(1) << shift) - 1)) return false;
    const auto integer = static_cast<int64_t>(mantissa >> shift);
    *result = bits >> 63 ? -integer : integer;
    return true;
}
template<int stride>
static bool nvarray_search_float_grid_check(const double *source, Py_ssize_t size,
        Py_ssize_t step, int64_t first, int64_t gap) noexcept {
    const Py_ssize_t pitch = stride ? stride : step;
    uint64_t different = 0;
    for (Py_ssize_t i = 0; i < size; ++i) {
        const double expected = static_cast<double>(first + i * gap);
        uint64_t actual, wanted;
        memcpy(&actual, source + i * pitch, 8);
        memcpy(&wanted, &expected, 8);
        if (!wanted) actual &= UINT64_C(0x7fffffffffffffff);
        different |= actual ^ wanted;
    }
    return different == 0;
}
static bool nvarray_search_uniform_float(const double *source, Py_ssize_t size, Py_ssize_t step,
        const double *queries, const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
        Py_ssize_t count, bool right, int64_t *target) noexcept {
    if (!NVARRAY_IEEE_BINARY64 || sizeof(double) != 8 || size < 32 || count < 64 || count < size / 4)
        return false;
    int64_t first, second, last, check;
    if (!nvarray_search_float_integer(source[0], &first) ||
        !nvarray_search_float_integer(source[step], &second) ||
        !nvarray_search_float_integer(source[(size - 1) * step], &last) || second <= first || last <= second ||
        !nvarray_search_float_integer(queries[0], &check)) return false;
    const int64_t gap = second - first, distance = last - first;
    if (distance / (size - 1) != gap || distance % (size - 1)) return false;
    const bool uniform = step == 1 ? nvarray_search_float_grid_check<1>(source, size, step, first, gap)
        : step == 2 ? nvarray_search_float_grid_check<2>(source, size, step, first, gap)
        : nvarray_search_float_grid_check<0>(source, size, step, first, gap);
    if (!uniform) return false;
    const bool binary_gap = (gap & (gap - 1)) == 0;
    const int shift = binary_gap ? nvarray_sort_bit_length(static_cast<uint64_t>(gap)) - 1 : 0;
    const Py_ssize_t axis = ndim - 1, width = dims[axis], rows = count / width;
    Py_ssize_t coordinates[4] = {}, offset = 0;
    for (Py_ssize_t row = 0; row < rows; ++row) {
        for (Py_ssize_t col = 0; col < width; ++col) {
            const double *query = queries + offset + col * steps[axis];
            int64_t integer;
            if (!nvarray_search_float_integer(*query, &integer)) {
                const Py_ssize_t scalar_dim = 1, scalar_step = 1;
                nvarray_search_typed(source, size, step, query, &scalar_dim, &scalar_step, 1,
                                     1, right, target++);
            } else if (integer < first) *target++ = 0;
            else if (integer > last) *target++ = size;
            else {
                const auto delta = static_cast<uint64_t>(integer - first);
                const auto slot = binary_gap ? delta >> shift : delta / static_cast<uint64_t>(gap);
                *target++ = slot + (right || slot * gap != delta);
            }
        }
        if (row + 1 < rows) offset = nvarray_next_axis_slice(dims, steps, coordinates, ndim, axis, offset);
    }
    return true;
}

void nvarray_search(
    const void *data, Py_ssize_t size, Py_ssize_t step, int source_kind, const void *queries,
    const Py_ssize_t *dims, const Py_ssize_t *steps, Py_ssize_t ndim,
    Py_ssize_t count, int query_kind, bool right, int64_t *target
) noexcept {
    if (!count) return;
    if (!size) {
        std::fill_n(target, count, INT64_C(0));
        return;
    }
    if (source_kind == 1 && query_kind == 1 && nvarray_search_uniform_int(
            static_cast<const int64_t *>(data), size, step,
            static_cast<const int64_t *>(queries), dims, steps, ndim, count, right, target))
        return;
    if (source_kind == 0 && query_kind == 0 && nvarray_search_uniform_float(
            static_cast<const double *>(data), size, step,
            static_cast<const double *>(queries), dims, steps, ndim, count, right, target))
        return;
    if (source_kind == 0)
        nvarray_search_queries(static_cast<const double *>(data), size, step, queries,
                               dims, steps, ndim, count, query_kind, right, target);
    else if (source_kind == 1)
        nvarray_search_queries(static_cast<const int64_t *>(data), size, step, queries,
                               dims, steps, ndim, count, query_kind, right, target);
    else
        nvarray_search_queries(static_cast<const unsigned char *>(data), size, step, queries,
                               dims, steps, ndim, count, query_kind, right, target);
}

#include "sorting.h"
#include "platform.h"

#include <cstring>
#include <algorithm>
#include <cmath>
#include <cstdint>
#include <new>
#include <vector>
#include <fenv.h>
template <int kind>
static inline bool nvarray_sort_less(const void *source, Py_ssize_t stride,
                                     Py_ssize_t i, Py_ssize_t j) {
    if (kind == 0) {
        double a = static_cast<const double *>(source)[i * stride];
        double b = static_cast<const double *>(source)[j * stride];
        return !std::isnan(a) && (std::isnan(b) || a < b);
    }
    if (kind == 1) {
        const int64_t *p = static_cast<const int64_t *>(source);
        return p[i * stride] < p[j * stride];
    }
    const unsigned char *p = static_cast<const unsigned char *>(source);
    return (p[i * stride] != 0) < (p[j * stride] != 0);
}
static inline bool nvarray_sort_less(const void *source, Py_ssize_t stride,
                                     int kind, Py_ssize_t i, Py_ssize_t j) {
    if (kind == 0) return nvarray_sort_less<0>(source, stride, i, j);
    if (kind == 1) return nvarray_sort_less<1>(source, stride, i, j);
    return nvarray_sort_less<2>(source, stride, i, j);
}
int nvarray_sort_direction(const void *source, Py_ssize_t stride,
                                  Py_ssize_t count, int kind) {
    bool ascending = true, strictly_descending = true;
    for (Py_ssize_t i = 1; i < count; ++i) {
        if (nvarray_sort_less(source, stride, kind, i, i - 1)) ascending = false;
        else strictly_descending = false;
        if (!ascending && !strictly_descending) break;
    }
    return ascending ? 1 : (strictly_descending ? -1 : 0);
}
void nvarray_small_sort_indices(const void *source, Py_ssize_t stride,
                                 Py_ssize_t count, int kind, int64_t *out, bool descending) noexcept {
        for (Py_ssize_t i = 0; i < count; ++i) {
            Py_ssize_t j = i;
            while (j > 0 && (descending
                   ? nvarray_sort_less(source, stride, kind, out[j - 1], i)
                   : nvarray_sort_less(source, stride, kind, i, out[j - 1]))) {
                out[j] = out[j - 1];
                --j;
            }
            out[j] = i;
        }
}
template<bool descending>
static void nvarray_sort_float_triplets_ordered(const double *source, void *target,
        Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t column_step,
        bool indices) noexcept {
    for (Py_ssize_t row = 0; row < rows; ++row) {
        const double *values = source + row * row_step;
        const double keys[3] = {values[0], values[column_step], values[2 * column_step]};
        const auto before = [&keys](Py_ssize_t a, Py_ssize_t b) {
            return nvarray_sort_less<0>(keys, 1, descending ? b : a, descending ? a : b);
        };
        Py_ssize_t first = 0, second = 1, third = 2;
        if (before(second, first)) std::swap(first, second);
        if (before(third, second)) {
            std::swap(second, third);
            if (before(second, first)) std::swap(first, second);
        }
        if (indices) {
            int64_t *out = static_cast<int64_t *>(target) + row * 3;
            out[0] = first;
            out[1] = second;
            out[2] = third;
        } else {
            double *out = static_cast<double *>(target) + row * 3;
            out[0] = keys[first];
            out[1] = keys[second];
            out[2] = keys[third];
        }
    }
}

void nvarray_sort_float_triplets(const double *source, void *target,
        Py_ssize_t rows, Py_ssize_t row_step, Py_ssize_t column_step,
        bool descending, bool indices) noexcept {
    if (descending)
        nvarray_sort_float_triplets_ordered<true>(source, target, rows, row_step,
                                                 column_step, indices);
    else
        nvarray_sort_float_triplets_ordered<false>(source, target, rows, row_step,
                                                  column_step, indices);
}

template <int kind, bool descending>
static void nvarray_stable_sort_indices(const void *source, Py_ssize_t stride,
                                        Py_ssize_t count, int64_t *out) {
    for (Py_ssize_t i = 0; i < count; ++i) out[i] = i;
    auto less = [=](int64_t i, int64_t j) {
        if (descending) std::swap(i, j);
        return nvarray_sort_less<kind>(source, stride,
                                       static_cast<Py_ssize_t>(i),
                                       static_cast<Py_ssize_t>(j));
    };
    std::stable_sort(out, out + count, less);
}
template <int kind>
static void nvarray_sort_indices_ordered(const void *source, Py_ssize_t stride,
                                          Py_ssize_t count, int64_t *out, bool descending) {
    if (descending) nvarray_stable_sort_indices<kind, true>(source, stride, count, out);
    else nvarray_stable_sort_indices<kind, false>(source, stride, count, out);
}
template <bool indices>
static bool nvarray_bucket_sort_integer(const int64_t *source, Py_ssize_t stride,
                                        Py_ssize_t count, int64_t *out,
                                        Py_ssize_t output_stride, bool descending) {
    constexpr uint64_t capacity = 256;
    int64_t low = source[0], high = low;
    for (Py_ssize_t i = 1; i < count; ++i) {
        const int64_t value = source[i * stride];
        low = std::min(low, value);
        high = std::max(high, value);
        // Unsigned subtraction also covers the full signed int64 range.
        if (static_cast<uint64_t>(high) - static_cast<uint64_t>(low) >= capacity)
            return false;
    }
    const auto base = static_cast<uint64_t>(low);
    const auto width = static_cast<uint64_t>(high) - base + 1;
    Py_ssize_t offsets[capacity];
    std::fill_n(offsets, width, Py_ssize_t{0});
    unsigned char local_buckets[capacity];
    unsigned char *buckets = local_buckets;
    std::vector<unsigned char> heap_buckets;
    if (indices && count > static_cast<Py_ssize_t>(capacity)) {
        heap_buckets.resize(count);
        buckets = heap_buckets.data();
    }
    for (Py_ssize_t i = 0; i < count; ++i) {
        const auto bucket = static_cast<uint64_t>(source[i * stride]) - base;
        if (bucket >= width) return false;
        if (indices) buckets[i] = static_cast<unsigned char>(bucket);
        ++offsets[bucket];
    }
    Py_ssize_t position = 0;
    for (uint64_t i = 0; i < width; ++i) {
        const auto bucket = descending ? width - 1 - i : i;
        const Py_ssize_t occurrences = offsets[bucket];
        if (indices) {
            offsets[bucket] = position;
            position += occurrences;
        } else {
            const int64_t value = low + static_cast<int64_t>(bucket);
            for (Py_ssize_t j = 0; j < occurrences; ++j)
                out[position++ * output_stride] = value;
        }
    }
    if (indices) {
        // Visit input indices in logical order to preserve ties.
        for (Py_ssize_t i = 0; i < count; ++i)
            out[offsets[buckets[i]]++] = i;
    }
    return true;
}


template <bool indices, bool floating = false>
static bool nvarray_radix_sort(const void *source, Py_ssize_t stride,
        Py_ssize_t count, int64_t *out, Py_ssize_t output_stride, bool descending,
        nvarray_sort_scratch &scratch) noexcept {
    if (count < 256) return false;
    const auto length = static_cast<size_t>(count);
    if (length > scratch.values.max_size() / 2 ||
        (indices && length > scratch.positions.max_size() / 2)) return false;
    try {
        scratch.values.resize(length * 2);
        if (indices) scratch.positions.resize(length * 2);
    } catch (const std::bad_alloc &) {
        return false;
    }
    int64_t *from = scratch.values.data(), *to = from + count;
    int64_t *from_positions = indices ? scratch.positions.data() : nullptr;
    int64_t *to_positions = indices ? from_positions + count : nullptr;
    constexpr uint64_t sign_bit = uint64_t{1} << 63;
    constexpr uint64_t exponent = UINT64_C(0x7ff0000000000000);
    const uint64_t mask = descending ? ~sign_bit : sign_bit;
    for (Py_ssize_t i = 0; i < count; ++i) {
        if (floating) {
            uint64_t bits;
            memcpy(&bits, static_cast<const double *>(source) + i * stride, sizeof(bits));
            const uint64_t magnitude = bits & ~sign_bit;
            // Leave NaN comparisons and subnormal handling to the float comparator.
            if (magnitude > exponent || (magnitude != 0 && magnitude < (UINT64_C(1) << 52)))
                return false;
            // Both zero signs compare equal. Retain their original order through indices.
            if (magnitude == 0) bits = 0;
            else if (bits & sign_bit) bits ^= ~sign_bit;
            memcpy(from + i, &bits, sizeof(bits));
        } else {
            from[i] = static_cast<const int64_t *>(source)[i * stride];
        }
        if (indices) from_positions[i] = i;
    }
    for (unsigned shift = 0; shift < 64; shift += 8) {
        Py_ssize_t offsets[256] = {};
        const auto bucket = [mask, shift](int64_t value) {
            return ((static_cast<uint64_t>(value) ^ mask) >> shift) & 255;
        };
        for (Py_ssize_t i = 0; i < count; ++i) ++offsets[bucket(from[i])];
        Py_ssize_t prefix = 0;
        for (auto &offset : offsets) {
            const auto occurrences = offset;
            offset = prefix;
            prefix += occurrences;
        }
        // Scatter in input order so each byte pass preserves ties.
        for (Py_ssize_t i = 0; i < count; ++i) {
            const auto at = offsets[bucket(from[i])]++;
            to[at] = from[i];
            if (indices) to_positions[at] = from_positions[i];
        }
        std::swap(from, to);
        if (indices) std::swap(from_positions, to_positions);
    }
    const auto *ordered = indices ? from_positions : from;
    for (Py_ssize_t i = 0; i < count; ++i) out[i * output_stride] = ordered[i];
    return true;
}

void nvarray_sort_integer_values(const int64_t *source, Py_ssize_t stride,
        Py_ssize_t count, int64_t *out, Py_ssize_t output_stride,
        int64_t *work, bool descending, nvarray_sort_scratch &scratch) noexcept {
    if (nvarray_bucket_sort_integer<false>(source, stride, count, out,
                                          output_stride, descending))
        return;
    if (nvarray_radix_sort<false>(source, stride, count, out,
                                         output_stride, descending, scratch))
        return;
    int64_t *values = output_stride == 1 ? out : work;
    for (Py_ssize_t i = 0; i < count; ++i) values[i] = source[i * stride];
    if (descending)
        std::sort(values, values + count, [](int64_t a, int64_t b) { return a > b; });
    else
        std::sort(values, values + count);
    if (output_stride != 1)
        for (Py_ssize_t i = 0; i < count; ++i) out[i * output_stride] = values[i];
}
void nvarray_sort_boolean_values(const unsigned char *source, Py_ssize_t stride,
        Py_ssize_t count, unsigned char *out, Py_ssize_t output_stride,
        bool descending) noexcept {
    Py_ssize_t first = 0;
    for (Py_ssize_t i = 0; i < count; ++i)
        first += (source[i * stride] != 0) == descending;
    for (Py_ssize_t i = 0; i < first; ++i) out[i * output_stride] = descending;
    for (Py_ssize_t i = first; i < count; ++i) out[i * output_stride] = !descending;
}
void nvarray_sort_indices(const void *source, Py_ssize_t stride,
        Py_ssize_t count, int kind, int64_t *out, bool descending,
        nvarray_sort_scratch &scratch, bool float_radix) {
    if (count <= 16) {
        nvarray_small_sort_indices(source, stride, count, kind, out, descending);
        return;
    }
    if (kind == 2) {
        const auto *values = static_cast<const unsigned char *>(source);
        Py_ssize_t front = 0, back = count;
        for (Py_ssize_t i = 0; i < count; ++i) {
            if ((values[i * stride] != 0) == descending) out[front++] = i;
            else out[--back] = i;
        }
        std::reverse(out + back, out + count);
        return;
    }
    int direction = nvarray_sort_direction(source, stride, count, kind);
    if (direction && !descending) {
        for (Py_ssize_t i = 0; i < count; ++i)
            out[i] = direction == 1 ? i : count - i - 1;
        return;
    }
    if (kind == 1) {
        const auto *values = static_cast<const int64_t *>(source);
        if (count >= 32 && nvarray_bucket_sort_integer<true>(
                values, stride, count, out, 1, descending))
            return;
        if (nvarray_radix_sort<true>(
                values, stride, count, out, 1, descending, scratch))
            return;
        nvarray_sort_indices_ordered<1>(source, stride, count, out, descending);
    } else {
        if (float_radix && nvarray_radix_sort<true, true>(
                source, stride, count, out, 1, descending, scratch))
            return;
        nvarray_sort_indices_ordered<0>(source, stride, count, out, descending);
    }
}
// Compare independent columns together. Decorated integer ranks preserve
// stable indices when their low four bits are distinct.
#if (NVARRAY_ARM_NEON || NVARRAY_MSVC_ARM64) && (__cplusplus >= 201703L || defined(_MSC_VER) && _MSVC_LANG >= 201703L)
#define NVARRAY_SORT16_ARM 1
#else
#define NVARRAY_SORT16_ARM 0
#endif
#if !NVARRAY_COMMON_KERNELS && (defined(_M_X64) || defined(__x86_64__)) && (defined(_MSC_VER) || defined(__GNUC__) || defined(__clang__))
#define NVARRAY_SORT16_X64 1
#include <immintrin.h>
#include "avx2.h"
#else
#define NVARRAY_SORT16_X64 0
#endif
#if NVARRAY_SORT16_ARM
#include <arm_neon.h>
#endif
#if NVARRAY_SORT16_ARM || NVARRAY_SORT16_X64
#if NVARRAY_SORT16_X64 && !defined(_MSC_VER)
#define NVARRAY_SORT16_TARGET __attribute__((target("avx2")))
#else
#define NVARRAY_SORT16_TARGET
#endif
#if defined(_MSC_VER)
#define NVARRAY_SORT16_NOINLINE __declspec(noinline)
#else
#define NVARRAY_SORT16_NOINLINE __attribute__((noinline))
#endif
namespace nvarray_sort16 {
#if NVARRAY_SORT16_ARM
    using Vec = int64x2_t;
    constexpr int lanes = 2;
    static inline Vec splat(int64_t x) noexcept { return vdupq_n_s64(x); }
    static inline Vec greater(Vec x, Vec y) noexcept { return vreinterpretq_s64_u64(vcgtq_s64(x, y)); }
    static inline Vec equal(Vec x, Vec y) noexcept { return vreinterpretq_s64_u64(vceqq_s64(x, y)); }
    static inline Vec bit_and(Vec x, Vec y) noexcept { return vandq_s64(x, y); }
    static inline Vec bit_or(Vec x, Vec y) noexcept { return vorrq_s64(x, y); }
    static inline Vec clear(Vec x, Vec y) noexcept { return vbicq_s64(x, y); }
    static inline Vec select(Vec mask, Vec x, Vec y) noexcept { return vbslq_s64(vreinterpretq_u64_s64(mask), x, y); }
    static inline bool any(Vec x) noexcept { return vgetq_lane_s64(x, 0) | vgetq_lane_s64(x, 1); }
    static inline Vec rank(Vec x) noexcept {
        return veorq_s64(x, vreinterpretq_s64_u64(vshrq_n_u64(vreinterpretq_u64_s64(vshrq_n_s64(x, 63)), 1)));
    }
    static inline Vec shift4(Vec x) noexcept { return vshlq_n_s64(x, 4); }
    template<int step, bool floating>
    static inline Vec load(const char *data, bool last) noexcept {
        Vec bits;
        if constexpr (step == 1) memcpy(&bits, data, sizeof(bits));
        else if (!last) {
            if constexpr (floating) bits = vreinterpretq_s64_f64(vld2q_f64(reinterpret_cast<const double *>(data)).val[0]);
            else bits = vld2q_s64(reinterpret_cast<const int64_t *>(data)).val[0];
        }
        else {
            int64_t pair[2];
            memcpy(pair, data, 8);
            memcpy(pair + 1, data + 16, 8);
            bits = vld1q_s64(pair);
        }
        return bits;
    }
#else
    using Vec = __m256i;
    constexpr int lanes = 4;
    NVARRAY_SORT16_TARGET static inline Vec splat(int64_t x) noexcept { return _mm256_set1_epi64x(x); }
    NVARRAY_SORT16_TARGET static inline Vec greater(Vec x, Vec y) noexcept { return _mm256_cmpgt_epi64(x, y); }
    NVARRAY_SORT16_TARGET static inline Vec equal(Vec x, Vec y) noexcept { return _mm256_cmpeq_epi64(x, y); }
    NVARRAY_SORT16_TARGET static inline Vec bit_and(Vec x, Vec y) noexcept { return _mm256_and_si256(x, y); }
    NVARRAY_SORT16_TARGET static inline Vec bit_or(Vec x, Vec y) noexcept { return _mm256_or_si256(x, y); }
    NVARRAY_SORT16_TARGET static inline Vec clear(Vec x, Vec y) noexcept { return _mm256_andnot_si256(y, x); }
    NVARRAY_SORT16_TARGET static inline Vec select(Vec mask, Vec x, Vec y) noexcept { return _mm256_blendv_epi8(y, x, mask); }
    NVARRAY_SORT16_TARGET static inline bool any(Vec x) noexcept { return !_mm256_testz_si256(x, x); }
    NVARRAY_SORT16_TARGET static inline Vec rank(Vec x) noexcept {
        return _mm256_xor_si256(x, _mm256_srli_epi64(greater(_mm256_setzero_si256(), x), 1));
    }
    NVARRAY_SORT16_TARGET static inline Vec shift4(Vec x) noexcept { return _mm256_slli_epi64(x, 4); }
    template<int step, bool floating>
    NVARRAY_SORT16_TARGET static inline Vec load(const char *data, bool) noexcept {
        if constexpr (step == 1) return _mm256_loadu_si256(reinterpret_cast<const __m256i *>(data));
        int64_t values[4];
        for (int i = 0; i < 4; ++i) memcpy(values + i, data + i * 16, 8);
        return _mm256_set_epi64x(values[3], values[2], values[1], values[0]);
    }
#endif
    template<int width, int distance, int at>
    NVARRAY_SORT16_TARGET static inline void pass(Vec *keys) noexcept {
        if constexpr (at < 16) {
            constexpr int other = at ^ distance;
            if constexpr (other > at) {
                const auto x = keys[at], y = keys[other];
                const auto gt = greater(x, y);
                const auto low = select(gt, y, x), high = select(gt, x, y);
                keys[at] = (at & width) ? high : low;
                keys[other] = (at & width) ? low : high;
            }
            pass<width, distance, at + 1>(keys);
        }
    }
    template<int width, int distance>
    NVARRAY_SORT16_TARGET static inline void stage(Vec *keys) noexcept {
        pass<width, distance, 0>(keys);
        if constexpr (distance > 1) stage<width, distance / 2>(keys);
    }
    template<int width>
    NVARRAY_SORT16_TARGET static inline void network(Vec *keys) noexcept {
        stage<width, width / 2>(keys);
        if constexpr (width < 16) network<width * 2>(keys);
    }
    template<bool floating, bool indices, int column_step>
    NVARRAY_SORT16_TARGET NVARRAY_SORT16_NOINLINE static bool columns_loop(const char *source, char *target,
            Py_ssize_t columns, Py_ssize_t row_step) noexcept {
        const auto low_bits = splat(15);
        for (Py_ssize_t column = 0; column < columns; column += lanes) {
            Vec keys[16];
            auto invalid = splat(0), too_wide = splat(0);
            for (int row = 0; row < 16; ++row) {
                const char *data = source + (row * row_step + column * column_step) * 8;
                auto bits = load<column_step, floating>(data, column + lanes == columns);
                if constexpr (floating) {
                    const auto magnitude = bit_and(bits, splat(INT64_MAX));
                    invalid = bit_or(invalid, bit_or(
                        greater(splat(INT64_C(0x0010000000000000)), magnitude),
                        greater(magnitude, splat(INT64_C(0x7ff0000000000000)))));
                    bits = rank(bits);
                }
                if constexpr (indices && !floating) {
                    too_wide = bit_or(too_wide, bit_or(
                        greater(bits, splat((INT64_C(1) << 59) - 1)),
                        greater(splat(-(INT64_C(1) << 59)), bits)));
                    keys[row] = bits;
                } else {
                    keys[row] = indices ? bit_or(clear(bits, low_bits), splat(row)) : bits;
                }
            }
            if (any(invalid)) return false;
            bool exact_keys = false;
            if constexpr (indices && !floating) {
                exact_keys = !any(too_wide);
                for (int row = 0; row < 16; ++row) {
                    const auto key = exact_keys ? shift4(keys[row]) : clear(keys[row], low_bits);
                    keys[row] = bit_or(key, splat(row));
                }
            }
            network<2>(keys);
            if constexpr (indices) {
                if (!exact_keys) {
                    auto collision = splat(0);
                    for (int row = 1; row < 16; ++row)
                        collision = bit_or(collision, equal(clear(keys[row - 1], low_bits), clear(keys[row], low_bits)));
                    if (any(collision)) return false;
                }
            }
            for (int row = 0; row < 16; ++row) {
                auto value = keys[row];
                if constexpr (indices) value = bit_and(value, low_bits);
                else if constexpr (floating) value = rank(value);
                memcpy(target + (row * columns + column) * 8, &value, sizeof(value));
            }
        }
        return true;
    }
}
#undef NVARRAY_SORT16_TARGET
#undef NVARRAY_SORT16_NOINLINE
#endif
bool nvarray_sort16_columns(const void *source, void *target,
        Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
        int kind, bool indices) noexcept {
#if NVARRAY_SORT16_ARM || NVARRAY_SORT16_X64
#if NVARRAY_SORT16_X64
    if (!nvarray_avx2_supported()) return false;
#endif
    if (columns < 8 || columns % nvarray_sort16::lanes || (column_step != 1 && column_step != 2)) return false;
    const auto *src = static_cast<const char *>(source);
    auto *dst = static_cast<char *>(target);
    if (kind == 0) {
        if (indices) return column_step == 1
            ? nvarray_sort16::columns_loop<true, true, 1>(src, dst, columns, row_step)
            : nvarray_sort16::columns_loop<true, true, 2>(src, dst, columns, row_step);
        return column_step == 1
            ? nvarray_sort16::columns_loop<true, false, 1>(src, dst, columns, row_step)
            : nvarray_sort16::columns_loop<true, false, 2>(src, dst, columns, row_step);
    }
    if (kind == 1) {
        if (indices) return column_step == 1
            ? nvarray_sort16::columns_loop<false, true, 1>(src, dst, columns, row_step)
            : nvarray_sort16::columns_loop<false, true, 2>(src, dst, columns, row_step);
        return column_step == 1
            ? nvarray_sort16::columns_loop<false, false, 1>(src, dst, columns, row_step)
            : nvarray_sort16::columns_loop<false, false, 2>(src, dst, columns, row_step);
    }
#endif
    return false;
}


static void nvarray_sort_insertion(uint64_t *values, Py_ssize_t count) noexcept {
    for (Py_ssize_t i = 1; i < count; ++i) {
        const auto value = values[i];
        Py_ssize_t j = i;
        while (j && values[j - 1] > value) {
            values[j] = values[j - 1];
            --j;
        }
        values[j] = value;
    }
}
// Partition on the highest differing bits, then sort only within each bucket.
// A uniform high prefix is skipped, including for tightly grouped float ranks.
template<int radix_bits>
static void nvarray_sort_msd(uint64_t *values, uint64_t *scratch,
                             Py_ssize_t count) noexcept {
    if (count <= 16) {
        nvarray_sort_insertion(values, count);
        return;
    }
    auto low = values[0], high = low;
    for (Py_ssize_t i = 1; i < count; ++i) {
        low = (std::min)(low, values[i]);
        high = (std::max)(high, values[i]);
    }
    if (low == high) return;
    constexpr unsigned bins = 1u << radix_bits;
    const int shift = (std::max)(0, nvarray_sort_bit_length(low ^ high) - radix_bits);
    int offsets[bins] = {}, ends[bins];
    for (Py_ssize_t i = 0; i < count; ++i) ++offsets[(values[i] >> shift) & (bins - 1)];
    int prefix = 0;
    for (unsigned bucket = 0; bucket < bins; ++bucket) {
        const int occurrences = offsets[bucket];
        offsets[bucket] = prefix;
        prefix += occurrences;
        ends[bucket] = prefix;
    }
    for (Py_ssize_t i = 0; i < count; ++i)
        scratch[offsets[(values[i] >> shift) & (bins - 1)]++] = values[i];
    memcpy(values, scratch, count * sizeof(uint64_t));
    if (shift) {
        int start = 0;
        for (int end : ends) {
            if (end - start > 1)
                nvarray_sort_msd<radix_bits>(values + start, scratch + start, end - start);
            start = end;
        }
    }
}
static double nvarray_sort_rank_value(uint64_t rank) noexcept {
    constexpr uint64_t sign = UINT64_C(0x8000000000000000);
    rank ^= (rank & sign) ? sign : ~UINT64_C(0);
    double value;
    memcpy(&value, &rank, 8);
    return value;
}
static bool nvarray_sort_float_buckets(uint64_t *values, uint64_t *scratch,
        const char *source, Py_ssize_t count, Py_ssize_t step,
        uint64_t low_rank, uint64_t high_rank, bool descending) noexcept {
    constexpr int bins = 128;
    const double low = nvarray_sort_rank_value(low_rank);
    const double high = nvarray_sort_rank_value(high_rank);
    if (!std::isfinite(low) || !std::isfinite(high) || low == high) return false;
    // Bucket positions are estimates only. Save the environment so their
    // arithmetic cannot change the flags of an exact value sort.
    fenv_t environment;
    if (feholdexcept(&environment)) return false;
    const double span = high - low;
    const double scale = bins / span;
    bool usable = std::isfinite(span) && std::isfinite(scale) && scale > 0;
    unsigned char groups[256];
    int offsets[bins] = {}, ends[bins];
    if (usable) {
        for (Py_ssize_t i = 0; i < count; ++i) {
            double value;
            memcpy(&value, source + i * step * 8, 8);
            const double position = (value - low) * scale;
            if (!(position >= 0)) { usable = false; break; }
            int bucket = position >= bins ? bins - 1 : static_cast<int>(position);
            if (descending) bucket = bins - 1 - bucket;
            groups[i] = static_cast<unsigned char>(bucket);
            ++offsets[bucket];
        }
    }
    if (fesetenv(&environment) || !usable) return false;
    int prefix = 0;
    for (int bucket = 0; bucket < bins; ++bucket) {
        const int occurrences = offsets[bucket];
        offsets[bucket] = prefix;
        prefix += occurrences;
        ends[bucket] = prefix;
    }
    for (Py_ssize_t i = 0; i < count; ++i) scratch[offsets[groups[i]]++] = values[i];
    int start = 0;
    bool ordered = true;
    for (int end : ends) {
        if (end > start) {
            nvarray_sort_msd<6>(scratch + start, values + start, end - start);
            if (start && scratch[start - 1] > scratch[start]) ordered = false;
        }
        start = end;
    }
    memcpy(values, scratch, count * sizeof(uint64_t));
    return ordered;
}
template<bool floating, bool indices>
static bool nvarray_sort_msd_column(const char *source, char *target,
        Py_ssize_t count, Py_ssize_t source_step, Py_ssize_t target_step,
        bool descending) noexcept {
    uint64_t values[256], scratch[256];
    constexpr uint64_t sign = UINT64_C(0x8000000000000000);
    uint64_t low_rank = UINT64_MAX, high_rank = 0;
    for (Py_ssize_t i = 0; i < count; ++i) {
        uint64_t bits;
        memcpy(&bits, source + i * source_step * 8, 8);
        if (floating) {
            const auto magnitude = bits & ~sign;
            if (magnitude < UINT64_C(0x0010000000000000) ||
                magnitude > UINT64_C(0x7ff0000000000000)) return false;
            bits ^= (bits & sign) ? ~UINT64_C(0) : sign;
            low_rank = (std::min)(low_rank, bits);
            high_rank = (std::max)(high_rank, bits);
        } else bits ^= sign;
        if (descending) bits = ~bits;
        values[i] = indices ? (bits & ~UINT64_C(255)) | static_cast<uint64_t>(i) : bits;
    }
    if (!floating || !nvarray_sort_float_buckets(values, scratch, source, count,
            source_step, low_rank, high_rank, descending))
        nvarray_sort_msd<floating ? 6 : 8>(values, scratch, count);
    if (indices) {
        // If two distinct ranks differ only in their low byte, sort them
        // with the existing full-key stable algorithm instead.
        for (Py_ssize_t i = 1; i < count; ++i)
            if ((values[i] ^ values[i - 1]) < 256) return false;
    }
    for (Py_ssize_t i = 0; i < count; ++i) {
        auto bits = values[i];
        if (indices) bits &= 255;
        else {
            if (descending) bits = ~bits;
            if (floating) bits ^= (bits & sign) ? sign : ~UINT64_C(0);
            else bits ^= sign;
        }
        memcpy(target + i * target_step * 8, &bits, 8);
    }
    return true;
}

// Share the existing typed sorting kernels for independent matrix columns.
bool nvarray_sort_columns(const char *source, char *target,
        Py_ssize_t count, Py_ssize_t columns, Py_ssize_t row_step, Py_ssize_t column_step,
        Py_ssize_t first, Py_ssize_t last, int kind, bool indices, bool descending,
        bool float_radix) noexcept {
    if (count > 256 || count < 16 || kind == 2) return false;
    int64_t positions[256];
    nvarray_sort_scratch scratch;
    try {
        for (Py_ssize_t column = first; column < last; ++column) {
            const char *src = source + column * column_step * 8;
            auto *dst = reinterpret_cast<int64_t *>(target + column * 8);
            if (kind == 1 && !indices) {
                if (count >= 128) {
                    if (nvarray_bucket_sort_integer<false>(reinterpret_cast<const int64_t *>(src),
                            row_step, count, dst, columns, descending)) continue;
                    if (nvarray_sort_msd_column<false, false>(src, target + column * 8,
                            count, row_step, columns, descending)) continue;
                }
                nvarray_sort_integer_values(reinterpret_cast<const int64_t *>(src), row_step,
                                           count, dst, columns, positions, descending, scratch);
                continue;
            }
            if (!(kind == 1 && nvarray_bucket_sort_integer<true>(
                    reinterpret_cast<const int64_t *>(src), row_step, count,
                    positions, 1, descending))) {
                if (count >= 128) {
                    if (kind == 1 && nvarray_sort_msd_column<false, true>(src,
                            target + column * 8, count, row_step, columns, descending)) continue;
                    if (kind == 0 && float_radix) {
                        const bool sorted = indices
                            ? nvarray_sort_msd_column<true, true>(src, target + column * 8,
                                count, row_step, columns, descending)
                            : nvarray_sort_msd_column<true, false>(src, target + column * 8,
                                count, row_step, columns, descending);
                        if (sorted) continue;
                    }
                }
                nvarray_sort_indices(src, row_step, count, kind, positions, descending,
                                     scratch, float_radix);
            }
            for (Py_ssize_t i = 0; i < count; ++i) {
                if (indices) dst[i * columns] = positions[i];
                else memcpy(target + (i * columns + column) * 8,
                            src + positions[i] * row_step * 8, 8);
            }
        }
    } catch (...) {
        // The caller can retry with the ordinary allocation/error path.
        return false;
    }
    return true;
}

template <int kind>
static void nvarray_stable_sort_rows(const void *source, Py_ssize_t row_stride,
                                     Py_ssize_t col_stride, Py_ssize_t rows,
                                     Py_ssize_t cols, int64_t *out) {
    for (Py_ssize_t i = 0; i < rows; ++i) out[i] = i;
    auto less = [=](int64_t i, int64_t j) {
        const Py_ssize_t first = static_cast<Py_ssize_t>(i) * row_stride;
        const Py_ssize_t second = static_cast<Py_ssize_t>(j) * row_stride;
        for (Py_ssize_t k = 0; k < cols; ++k) {
            const Py_ssize_t column = k * col_stride;
            if (nvarray_sort_less<kind>(source, 1, first + column, second + column)) return true;
            if (nvarray_sort_less<kind>(source, 1, second + column, first + column)) return false;
        }
        return false;
    };
    std::stable_sort(out, out + rows, less);
}
void nvarray_sort_rows(const void *source, Py_ssize_t row_stride,
                              Py_ssize_t col_stride, Py_ssize_t rows,
                              Py_ssize_t cols, int kind, int64_t *out) {
    if (kind == 0) nvarray_stable_sort_rows<0>(source, row_stride, col_stride, rows, cols, out);
    else if (kind == 1) nvarray_stable_sort_rows<1>(source, row_stride, col_stride, rows, cols, out);
    else nvarray_stable_sort_rows<2>(source, row_stride, col_stride, rows, cols, out);
}

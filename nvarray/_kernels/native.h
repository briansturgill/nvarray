#pragma once

// Native code for the shared loops. Each piece does whole groups of elements and returns
// how many it did: none where the processor or the build has nothing for it. The common
// loop that called it does the rest, so that one is both the fallback and the tail.
#include "platform.h"

#include <cmath>

#if !NVARRAY_COMMON_KERNELS && (defined(__aarch64__) || defined(_M_ARM64))
#include <arm_neon.h>
#define NATIVE_NEON 1
#else
#define NATIVE_NEON 0
#endif
// What every x86-64 processor has.
#if NVARRAY_X64_SSE2
#include "avx2.h"
#include <immintrin.h>
#define NATIVE_SSE2 1
#else
#define NATIVE_SSE2 0
#endif
// GCC and Clang have to be told where they may use AVX2. MSVC always may.
#if NATIVE_SSE2 && (defined(__GNUC__) || defined(__clang__))
#define NATIVE_AVX2 __attribute__((target("avx2")))
#else
#define NATIVE_AVX2
#endif

namespace native {

// MSVC has to be told when the wide registers are done with. GCC and Clang see to it, and
// GCC 11 can go wrong if it is done for them.
#if NATIVE_SSE2 && defined(_MSC_VER) && !defined(__clang__)
inline void leave_wide() { _mm256_zeroupper(); }
#else
inline void leave_wide() {}
#endif

// Eight rows of bytes, `row` apart, become columns.
inline Py_ssize_t turn(const unsigned char *from, Py_ssize_t row, unsigned char *to, Py_ssize_t size, Py_ssize_t step) {
    Py_ssize_t i = 0;
#if NATIVE_SSE2
    for (; i + 8 <= size; i += 8, from += 8, to += 8 * step) {
        const auto load = [&](int k) { return _mm_loadl_epi64(reinterpret_cast<const __m128i *>(from + k * row)); };
        const __m128i a = _mm_unpacklo_epi8(load(0), load(1)), b = _mm_unpacklo_epi8(load(2), load(3));
        const __m128i c = _mm_unpacklo_epi8(load(4), load(5)), d = _mm_unpacklo_epi8(load(6), load(7));
        const __m128i e = _mm_unpacklo_epi16(a, b), f = _mm_unpackhi_epi16(a, b);
        const __m128i g = _mm_unpacklo_epi16(c, d), h = _mm_unpackhi_epi16(c, d);
        const __m128i pairs[] = {_mm_unpacklo_epi32(e, g), _mm_unpackhi_epi32(e, g),
                                 _mm_unpacklo_epi32(f, h), _mm_unpackhi_epi32(f, h)};
        for (int k = 0; k < 4; ++k) {
            _mm_storel_epi64(reinterpret_cast<__m128i *>(to + 2 * k * step), pairs[k]);
            _mm_storel_epi64(reinterpret_cast<__m128i *>(to + (2 * k + 1) * step), _mm_unpackhi_epi64(pairs[k], pairs[k]));
        }
    }
#elif NATIVE_NEON
    for (; i + 8 <= size; i += 8, from += 8, to += 8 * step) {
        const auto load = [&](int k) { return vcombine_u8(vld1_u8(from + k * row), vld1_u8(from + (k + 4) * row)); };
        // The rows are 0 and 4, 1 and 5, and so on.
        const uint8x16x2_t a = vzipq_u8(load(0), load(2)), b = vzipq_u8(load(1), load(3));
        const uint8x16x2_t low = vzipq_u8(a.val[0], b.val[0]), high = vzipq_u8(a.val[1], b.val[1]);
        const uint32x4x2_t done[] = {
            vzipq_u32(vreinterpretq_u32_u8(low.val[0]), vreinterpretq_u32_u8(high.val[0])),
            vzipq_u32(vreinterpretq_u32_u8(low.val[1]), vreinterpretq_u32_u8(high.val[1]))};
        for (int k = 0; k < 4; ++k) {
            const uint8x16_t two = vreinterpretq_u8_u32(done[k / 2].val[k % 2]);
            vst1_u8(to + 2 * k * step, vget_low_u8(two));
            vst1_u8(to + (2 * k + 1) * step, vget_high_u8(two));
        }
    }
#else
    (void)from, (void)row, (void)to, (void)size, (void)step;
#endif
    return i;
}

// Round doubles to whole numbers. GCC makes no vector of these on x86-64, and MSVC not of
// all of them anywhere. GCC and Clang do on ARM64.
#if NATIVE_SSE2 || (NATIVE_NEON && defined(_MSC_VER) && !defined(__clang__))
#define NATIVE_ROUNDING 1
#else
#define NATIVE_ROUNDING 0
#endif
// `nearest` obeys the rounding mode, like the shared loop.
enum rounding { nearest, down, up, to_zero };
#if NATIVE_SSE2
template<rounding way>
NATIVE_AVX2 inline Py_ssize_t round_wide(const double *from, double *to, Py_ssize_t size) {
    constexpr int mode = _MM_FROUND_NO_EXC | (way == nearest ? _MM_FROUND_CUR_DIRECTION : way == down ? _MM_FROUND_TO_NEG_INF
                                              : way == up ? _MM_FROUND_TO_POS_INF : _MM_FROUND_TO_ZERO);
    Py_ssize_t i = 0;
    for (; i + 8 <= size; i += 8) {
        const __m256d a = _mm256_loadu_pd(from + i), b = _mm256_loadu_pd(from + i + 4);
        _mm256_storeu_pd(to + i, _mm256_round_pd(a, mode));
        _mm256_storeu_pd(to + i + 4, _mm256_round_pd(b, mode));
    }
    leave_wide();
    return i;
}
#endif
template<rounding way> inline Py_ssize_t round(const double *from, double *to, Py_ssize_t size) {
    Py_ssize_t i = 0;
#if NATIVE_SSE2
    if (nvarray_avx2_supported()) return round_wide<way>(from, to, size);
#elif NATIVE_ROUNDING
    const auto whole = [](float64x2_t x) {
        return way == nearest ? vrndiq_f64(x) : way == down ? vrndmq_f64(x) : way == up ? vrndpq_f64(x) : vrndq_f64(x);
    };
    for (; i + 4 <= size; i += 4) {
        const float64x2_t a = vld1q_f64(from + i), b = vld1q_f64(from + i + 2);
        vst1q_f64(to + i, whole(a));
        vst1q_f64(to + i + 2, whole(b));
    }
#endif
    (void)from, (void)to, (void)size;
    return i;
}

// Where the largest or smallest element comes first in each column, or its first NaN.
// The columns lie side by side, and the answers `out_step` apart. A block of rows at a
// time, for the best of a few columns fits in the registers.
#if NATIVE_SSE2 || NATIVE_NEON
#define NATIVE_PLACES 1
#if NATIVE_SSE2
constexpr Py_ssize_t lanes = 4;
using doubles = __m256d;
using wholes = __m256i;
#define NATIVE_INLINE NATIVE_AVX2 inline
NATIVE_INLINE __m256i some_lanes(Py_ssize_t count) {
    alignas(32) static const int64_t on[] = {-1, -1, -1, -1, 0, 0, 0};
    return _mm256_loadu_si256(reinterpret_cast<const __m256i *>(on + 4 - count));
}
NATIVE_INLINE __m256d get(const double *from, Py_ssize_t count) {
    return count == lanes ? _mm256_loadu_pd(from) : _mm256_maskload_pd(from, some_lanes(count));
}
NATIVE_INLINE __m256i get(const int64_t *from, Py_ssize_t count) {
    return count == lanes ? _mm256_loadu_si256(reinterpret_cast<const __m256i *>(from))
                          : _mm256_maskload_epi64(reinterpret_cast<const long long *>(from), some_lanes(count));
}
NATIVE_INLINE void put(double *to, __m256d x) { _mm256_storeu_pd(to, x); }
NATIVE_INLINE void put(int64_t *to, __m256i x) { _mm256_storeu_si256(reinterpret_cast<__m256i *>(to), x); }
NATIVE_INLINE __m256i all_of(int64_t x) { return _mm256_set1_epi64x(x); }
NATIVE_INLINE __m256i plus(__m256i a, __m256i b) { return _mm256_add_epi64(a, b); }
template<bool Largest> NATIVE_INLINE __m256i wins(double, __m256d x, __m256d best) {
    // "Not less or equal" is true for a NaN as well.
    const __m256d ahead = Largest ? _mm256_cmp_pd(x, best, _CMP_NLE_UQ) : _mm256_cmp_pd(x, best, _CMP_NGE_UQ);
    return _mm256_castpd_si256(_mm256_and_pd(ahead, _mm256_cmp_pd(best, best, _CMP_ORD_Q)));
}
template<bool Largest> NATIVE_INLINE __m256i wins(int64_t, __m256i x, __m256i best) {
    return Largest ? _mm256_cmpgt_epi64(x, best) : _mm256_cmpgt_epi64(best, x);
}
template<bool Largest> NATIVE_INLINE __m256d top(double, __m256d x, __m256d best) { return Largest ? _mm256_max_pd(x, best) : _mm256_min_pd(x, best); }
// The same, but a NaN never wins.
template<bool Largest> NATIVE_INLINE __m256d top_number(__m256d x, __m256d best) { return top<Largest>(0.0, x, best); }
NATIVE_INLINE __m256d pick(__m256i test, __m256d a, __m256d b) { return _mm256_blendv_pd(b, a, _mm256_castsi256_pd(test)); }
NATIVE_INLINE __m256i pick(__m256i test, __m256i a, __m256i b) { return _mm256_blendv_epi8(b, a, test); }
#else
// To MSVC all vectors are of one type, so some functions are told what is in them.
constexpr Py_ssize_t lanes = 2;
using doubles = float64x2_t;
using wholes = int64x2_t;
#define NATIVE_INLINE inline
NATIVE_INLINE float64x2_t get(const double *from, Py_ssize_t count) { return count == lanes ? vld1q_f64(from) : vld1q_dup_f64(from); }
NATIVE_INLINE int64x2_t get(const int64_t *from, Py_ssize_t count) { return count == lanes ? vld1q_s64(from) : vld1q_dup_s64(from); }
NATIVE_INLINE void put(double *to, float64x2_t x) { vst1q_f64(to, x); }
NATIVE_INLINE void put(int64_t *to, int64x2_t x) { vst1q_s64(to, x); }
NATIVE_INLINE int64x2_t all_of(int64_t x) { return vdupq_n_s64(x); }
NATIVE_INLINE int64x2_t plus(int64x2_t a, int64x2_t b) { return vaddq_s64(a, b); }
template<bool Largest> NATIVE_INLINE uint64x2_t wins(double, float64x2_t x, float64x2_t best) {
    // Not less or equal, which is true for a NaN as well, while the best is a number.
    return vbicq_u64(vceqq_f64(best, best), Largest ? vcleq_f64(x, best) : vcgeq_f64(x, best));
}
template<bool Largest> NATIVE_INLINE uint64x2_t wins(int64_t, int64x2_t x, int64x2_t best) {
    return Largest ? vcgtq_s64(x, best) : vcltq_s64(x, best);
}
template<bool Largest> NATIVE_INLINE float64x2_t top(double, float64x2_t x, float64x2_t best) { return Largest ? vmaxq_f64(x, best) : vminq_f64(x, best); }
// The same, but a NaN never wins.
template<bool Largest> NATIVE_INLINE float64x2_t top_number(float64x2_t x, float64x2_t best) { return Largest ? vmaxnmq_f64(x, best) : vminnmq_f64(x, best); }
NATIVE_INLINE float64x2_t pick(uint64x2_t test, float64x2_t a, float64x2_t b) { return vbslq_f64(test, a, b); }
#if !defined(_MSC_VER) || defined(__clang__)
NATIVE_INLINE int64x2_t pick(uint64x2_t test, int64x2_t a, int64x2_t b) { return vbslq_s64(test, a, b); }
#endif
#endif

template<bool Largest> NATIVE_INLINE wholes top(int64_t type, wholes x, wholes best) { return pick(wins<Largest>(type, x, best), x, best); }

// The largest or smallest of 16 elements or more, or false if there is a NaN among them.
#if NATIVE_SSE2
NATIVE_INLINE bool no_nan(double, const __m256d *found) {
    return !_mm256_movemask_pd(_mm256_or_pd(_mm256_or_pd(found[0], found[1]), _mm256_or_pd(found[2], found[3])));
}
NATIVE_INLINE __m256d with_nan(double, __m256d found, __m256d x) { return _mm256_or_pd(found, _mm256_cmp_pd(x, x, _CMP_UNORD_Q)); }
NATIVE_INLINE bool no_nan(int64_t, const wholes *) { return true; }
NATIVE_INLINE wholes with_nan(int64_t, wholes found, wholes) { return found; }
#else
// Here the answer itself is NaN then.
template<class A, class V> NATIVE_INLINE bool no_nan(A, const V *) { return true; }
template<class A, class V> NATIVE_INLINE V with_nan(A, V found, V) { return found; }
#endif
template<bool Largest, bool SkipNan, int Vectors, class A>
NATIVE_INLINE bool run_best_wide(const A *a, Py_ssize_t size, A *best) {
    using V = decltype(get(a, lanes));
    static const A none[lanes] = {};
    constexpr double limit = Largest ? -HUGE_VAL : HUGE_VAL;
    const double start[4] = {limit, limit, limit, limit};
    V first = get(a, lanes);
    if constexpr (SkipNan) first = get(start, lanes);
    V most[Vectors], odd[Vectors];
    for (V &x : most) x = first;
    for (V &x : odd) x = get(none, lanes);
    const auto some = [&](Py_ssize_t i) NATIVE_AVX2 {
        for (int v = 0; v < Vectors; ++v) {
            const V x = get(a + i + v * lanes, lanes);
            if constexpr (SkipNan) most[v] = top_number<Largest>(x, most[v]);
            else {
                odd[v] = with_nan(A(), odd[v], x);
                most[v] = top<Largest>(A(), x, most[v]);
            }
        }
    };
    for (Py_ssize_t i = 0; i + Vectors * lanes <= size; i += Vectors * lanes) some(i);
    // The last ones, with some that were done before.
    some(size - Vectors * lanes);
    for (int v = 4; v < Vectors; ++v) most[v - 4] = top<Largest>(A(), most[v - 4], most[v]), odd[v - 4] = with_nan(A(), odd[v - 4], odd[v]);
    const bool good = no_nan(A(), odd);
    A each[lanes];
    put(each, top<Largest>(A(), top<Largest>(A(), most[0], most[1]), top<Largest>(A(), most[2], most[3])));
    A answer = each[0];
    for (Py_ssize_t k = 1; k < lanes; ++k) answer = (Largest ? each[k] > answer : each[k] < answer) ? each[k] : answer;
    *best = answer;
    leave_wide();
    return good && each[0] == each[0] && each[lanes - 1] == each[lanes - 1];
}

// How many elements come before the eight that hold the first `wanted`.
NATIVE_INLINE Py_ssize_t passed_wide(const double *a, Py_ssize_t size, double wanted) {
    Py_ssize_t i = 0;
#if NATIVE_SSE2
    const __m256d x = _mm256_set1_pd(wanted);
    for (; i + 8 <= size; i += 8) {
        const __m256d low = _mm256_loadu_pd(a + i), high = _mm256_loadu_pd(a + i + 4);
        if (_mm256_movemask_pd(_mm256_or_pd(_mm256_cmp_pd(low, x, _CMP_EQ_OQ), _mm256_cmp_pd(high, x, _CMP_EQ_OQ)))) break;
    }
    leave_wide();
#else
    const float64x2_t x = vdupq_n_f64(wanted);
    for (; i + 8 <= size; i += 8) {
        const uint64x2_t low = vorrq_u64(vceqq_f64(vld1q_f64(a + i), x), vceqq_f64(vld1q_f64(a + i + 2), x));
        const uint64x2_t high = vorrq_u64(vceqq_f64(vld1q_f64(a + i + 4), x), vceqq_f64(vld1q_f64(a + i + 6), x));
        if (vmaxvq_u32(vreinterpretq_u32_u64(vorrq_u64(low, high)))) break;
    }
#endif
    return i;
}
NATIVE_INLINE Py_ssize_t passed_wide(const int64_t *a, Py_ssize_t size, int64_t wanted) {
    Py_ssize_t i = 0;
#if NATIVE_SSE2
    const __m256i x = all_of(wanted);
    for (; i + 8 <= size; i += 8) {
        const __m256i low = _mm256_cmpeq_epi64(get(a + i, lanes), x), high = _mm256_cmpeq_epi64(get(a + i + 4, lanes), x);
        if (_mm256_movemask_epi8(_mm256_or_si256(low, high))) break;
    }
    leave_wide();
#else
    const int64x2_t x = vdupq_n_s64(wanted);
    for (; i + 8 <= size; i += 8) {
        const uint64x2_t low = vorrq_u64(vceqq_s64(vld1q_s64(a + i), x), vceqq_s64(vld1q_s64(a + i + 2), x));
        const uint64x2_t high = vorrq_u64(vceqq_s64(vld1q_s64(a + i + 4), x), vceqq_s64(vld1q_s64(a + i + 6), x));
        if (vmaxvq_u32(vreinterpretq_u32_u64(vorrq_u64(low, high)))) break;
    }
#endif
    return i;
}

inline doubles vector_of(double);
inline wholes vector_of(int64_t);

// A few vectors of columns, of which the last one holds `count`. `a` is at row `first`. With
// several `Parts` the rows are taken from as many places at a time, for a processor can do
// more at once than one row after the other.
template<bool Largest, int Vectors, int Parts, class A>
NATIVE_INLINE void arg_block(const A *a, Py_ssize_t row, Py_ssize_t first, Py_ssize_t rows, Py_ssize_t count,
                             A *best, int64_t *place) {
    using V = decltype(vector_of(A()));
    V top[Parts * Vectors];
    wholes at[Parts * Vectors];
    for (int n = 0; n < Parts * Vectors; ++n)
        top[n] = get(best + n % Vectors * lanes, lanes), at[n] = get(place + n % Vectors * lanes, lanes);
    const Py_ssize_t part = rows / Parts;
    wholes here[Parts];
    for (int p = 0; p < Parts; ++p) here[p] = all_of(first + p * part);
    const wholes one = all_of(1);
    const auto look = [&](const A *line, wholes number, int p) NATIVE_AVX2 {
        for (int v = 0; v < Vectors; ++v) {
            const V x = get(line + v * lanes, v == Vectors - 1 ? count : lanes);
            V &most = top[p * Vectors + v];
            wholes &where = at[p * Vectors + v];
            const auto test = wins<Largest>(A(), x, most);
            most = pick(test, x, most);
            where = pick(test, number, where);
        }
    };
    for (Py_ssize_t i = 0; i < part; ++i)
        for (int p = 0; p < Parts; ++p) look(a + (p * part + i) * row, here[p], p), here[p] = plus(here[p], one);
    for (Py_ssize_t i = Parts * part; i < rows; ++i) look(a + i * row, all_of(first + i), Parts - 1);
    for (int v = 0; v < Vectors; ++v) {
        for (int p = 1; p < Parts; ++p) {
            const auto test = wins<Largest>(A(), top[p * Vectors + v], top[v]);
            top[v] = pick(test, top[p * Vectors + v], top[v]);
            at[v] = pick(test, at[p * Vectors + v], at[v]);
        }
        put(best + v * lanes, top[v]), put(place + v * lanes, at[v]);
    }
}
// Some rows, from row `start` on.
template<bool Largest, class A>
NATIVE_INLINE void arg_columns_wide(const A *a, Py_ssize_t row, Py_ssize_t start, Py_ssize_t count, Py_ssize_t size,
                                    A *best, int64_t *place) {
    constexpr Py_ssize_t block = 64;
    // One pass is enough for a few columns.
    const Py_ssize_t at_once = size <= 4 * lanes ? count : block;
    for (Py_ssize_t first = 0; first < count; first += at_once) {
        const Py_ssize_t rows = first + at_once < count ? at_once : count - first, number = start + first;
        const A *from = a + first * row;
        Py_ssize_t k = 0;
        for (; k + 4 * lanes <= size; k += 4 * lanes)
            arg_block<Largest, 4, 1>(from + k, row, number, rows, lanes, best + k, place + k);
        // What is left, in one go too. Only the last vector can be a partial one.
        const Py_ssize_t left = size - k, part = left - (left - 1) / lanes * lanes;
        switch ((left + lanes - 1) / lanes) {
            case 1: arg_block<Largest, 1, 4>(from + k, row, number, rows, part, best + k, place + k); break;
            case 2: arg_block<Largest, 2, 2>(from + k, row, number, rows, part, best + k, place + k); break;
            case 3: arg_block<Largest, 3, 1>(from + k, row, number, rows, part, best + k, place + k); break;
            case 4: arg_block<Largest, 4, 1>(from + k, row, number, rows, part, best + k, place + k); break;
        }
    }
    leave_wide();
}
#endif
// Returns how many elements can be passed over in the search for `wanted`, a number that
// is among the next eight or in the tail. -1 if there is nothing to search with.
template<class A>
inline Py_ssize_t passed(const A *a, Py_ssize_t size, A wanted) {
#if NATIVE_SSE2
    if (!nvarray_avx2_supported()) return -1;
#endif
#if NATIVE_PLACES
    return passed_wide(a, size, wanted);
#else
    (void)a, (void)size, (void)wanted;
    return -1;
#endif
}
// The largest or smallest of a packed run. False if there is a NaN or nothing to do it with.
// With `SkipNan` a run of nothing but NaNs gives an infinity.
template<bool Largest, bool SkipNan = false, class A>
inline bool run_best(const A *a, Py_ssize_t size, A *best) {
#if NATIVE_SSE2
    if (!nvarray_avx2_supported()) return false;
#endif
#if NATIVE_PLACES
    if (size < 16) return false;
    // A mark of the NaNs beside eight vectors is more than the registers of x86-64 hold.
    if (size < 64 || (NATIVE_SSE2 && !SkipNan)) return run_best_wide<Largest, SkipNan, 4>(a, size, best);
    return run_best_wide<Largest, SkipNan, 8>(a, size, best);
#else
    (void)a, (void)size, (void)best;
    return false;
#endif
}
// Returns how many columns it did.
template<bool Largest, class A>
inline Py_ssize_t arg_columns(const A *a, Py_ssize_t row, Py_ssize_t step, Py_ssize_t count, Py_ssize_t size,
                              int64_t *out, Py_ssize_t out_step) {
#if NATIVE_PLACES
    if (step == -1) {
        // From the other side.
        a -= size - 1, out += (size - 1) * out_step, out_step = -out_step, step = 1;
    }
#if NATIVE_SSE2
    if (!nvarray_avx2_supported()) return 0;
#endif
    if (size < 2) return 0;
    // Columns with steps are packed first, some rows at a time.
    constexpr Py_ssize_t block = 128, some_rows = 64, few = 16;
    const Py_ssize_t together = step == 1 ? block : few;
    for (Py_ssize_t start = 0; start < size; start += together) {
        const Py_ssize_t width = size - start < together ? size - start : together;
        const A *from = a + start * step;
        // Room for the lanes that aren't used.
        A best[block + lanes] = {};
        int64_t place[block + lanes] = {};
        for (Py_ssize_t k = 0; k < width; ++k) best[k] = from[k * step];
        if (step == 1) arg_columns_wide<Largest>(from, row, 0, count, width, best, place);
        else for (Py_ssize_t first = 0; first < count; first += some_rows) {
            const Py_ssize_t rows = count - first < some_rows ? count - first : some_rows;
            A packed[some_rows * few];
            for (Py_ssize_t i = 0; i < rows; ++i)
                for (Py_ssize_t k = 0; k < width; ++k) packed[i * width + k] = from[(first + i) * row + k * step];
            arg_columns_wide<Largest>(packed, width, first, rows, width, best, place);
        }
        for (Py_ssize_t k = 0; k < width; ++k) out[(start + k) * out_step] = place[k];
    }
    return size;
#else
    (void)a, (void)row, (void)step, (void)count, (void)size, (void)out, (void)out_step;
    return 0;
#endif
}

// Shift int64 by counts, where a count outside 0 to 63 shifts every bit out. A step is 0 or 1.
// On ARM only GCC needs help with it.
#if NATIVE_SSE2 || (NATIVE_NEON && defined(__GNUC__) && !defined(__clang__))
#define NATIVE_SHIFTS 1
template<bool Right>
NATIVE_INLINE Py_ssize_t shift_wide(const int64_t *a, Py_ssize_t step_a, const int64_t *b, Py_ssize_t step_b, int64_t *out, Py_ssize_t size) {
    const wholes only_a = all_of(*a), only_b = all_of(*b);
    Py_ssize_t i = 0;
    for (; i + lanes <= size; i += lanes) {
        const wholes x = step_a ? get(a + i, lanes) : only_a, count = step_b ? get(b + i, lanes) : only_b;
#if NATIVE_SSE2
        // Only zeros are shifted in, so a negative number goes in with its bits turned.
        const __m256i sign = _mm256_cmpgt_epi64(_mm256_setzero_si256(), x);
        put(out + i, Right ? _mm256_xor_si256(_mm256_srlv_epi64(_mm256_xor_si256(x, sign), count), sign) : _mm256_sllv_epi64(x, count));
#else
        // To the right is to the left by less than nothing.
        const uint64x2_t outside = vcgtq_u64(vreinterpretq_u64_s64(count), vdupq_n_u64(63));
        const wholes most = vbslq_s64(outside, vdupq_n_s64(Right ? 63 : 64), count);
        put(out + i, vshlq_s64(x, Right ? vnegq_s64(most) : most));
#endif
    }
    leave_wide();
    return i;
}
template<bool Right>
inline Py_ssize_t shift(const int64_t *a, Py_ssize_t step_a, const int64_t *b, Py_ssize_t step_b, int64_t *out, Py_ssize_t size) {
#if NATIVE_SSE2
    if (!nvarray_avx2_supported()) return 0;
#endif
    return size < lanes ? 0 : shift_wide<Right>(a, step_a, b, step_b, out, size);
}
#else
#define NATIVE_SHIFTS 0
#endif

// Sort eight columns that lie side by side, of 2 to 16 rows. The same elements are compared
// whatever they are, so all columns go together. Where keys are equal, the place decides.
#if NATIVE_PLACES
template<bool Places>
NATIVE_INLINE void sort_columns_wide(int64_t *keys, int64_t *places, Py_ssize_t rows) {
    const auto swap = [&](Py_ssize_t one, Py_ssize_t two) NATIVE_AVX2 {
        for (Py_ssize_t k = 0; k < 8; k += lanes) {
            const wholes x = get(keys + 8 * one + k, lanes), y = get(keys + 8 * two + k, lanes);
            auto later = wins<true>(int64_t(), x, y);
            if (Places) {
                const wholes from_x = get(places + 8 * one + k, lanes), from_y = get(places + 8 * two + k, lanes);
#if NATIVE_SSE2
                later = _mm256_or_si256(later, _mm256_and_si256(_mm256_cmpeq_epi64(x, y), _mm256_cmpgt_epi64(from_x, from_y)));
#else
                later = vorrq_u64(later, vandq_u64(vceqq_s64(x, y), vcgtq_s64(from_x, from_y)));
#endif
                put(places + 8 * one + k, pick(later, from_y, from_x)), put(places + 8 * two + k, pick(later, from_x, from_y));
            }
            put(keys + 8 * one + k, pick(later, y, x)), put(keys + 8 * two + k, pick(later, x, y));
        }
    };
    // Batcher's odd-even merge sort.
    for (Py_ssize_t run = 1; run < rows; run *= 2)
        for (Py_ssize_t apart = run; apart; apart /= 2)
            for (Py_ssize_t first = apart % run; first + apart < rows; first += 2 * apart)
                for (Py_ssize_t i = first; i < first + apart && i + apart < rows; ++i)
                    if ((i ^ (i + apart)) < 2 * run) swap(i, i + apart);
    leave_wide();
}
#endif
// False if nothing was done.
inline bool sort_columns(int64_t *keys, int64_t *places, Py_ssize_t rows) {
#if NATIVE_SSE2
    if (!nvarray_avx2_supported()) return false;
#endif
#if NATIVE_PLACES
    if (places) sort_columns_wide<true>(keys, places, rows);
    else sort_columns_wide<false>(keys, places, rows);
    return true;
#else
    (void)keys, (void)places, (void)rows;
    return false;
#endif
}

#undef NATIVE_INLINE

// The larger or smaller of two doubles, `skip_nan` as in fmax and fmin, for any steps.
// Compilers don't see a vector in a loop with steps, where both processors can load two at a
// time.
template<bool Largest, bool SkipNan>
inline Py_ssize_t extremes(const double *a, Py_ssize_t step_a, const double *b, Py_ssize_t step_b, double *out, Py_ssize_t size) {
    Py_ssize_t i = 0;
#if NATIVE_NEON
    const auto load = [](const double *from, Py_ssize_t step) { return vcombine_f64(vld1_f64(from), vld1_f64(from + step)); };
    // The same choices as in extreme.cpp. One instruction makes those of fmax and fmin.
    const auto best = [](float64x2_t x, float64x2_t y) {
        if (SkipNan) return Largest ? vmaxnmq_f64(x, y) : vminnmq_f64(x, y);
        return vbslq_f64(Largest ? vcgtq_f64(x, y) : vcltq_f64(x, y), x, vbslq_f64(vceqq_f64(x, x), y, x));
    };
    for (; i + 4 <= size; i += 4, a += 4 * step_a, b += 4 * step_b) {
        const float64x2_t x = load(a, step_a), z = load(a + 2 * step_a, step_a);
        const float64x2_t y = load(b, step_b), w = load(b + 2 * step_b, step_b);
        const float64x2_t low = best(x, y), high = best(z, w);
        if (SkipNan) {
            // It doesn't skip a signaling NaN, so one more look where the answer is NaN.
            const uint64x2_t fine = vandq_u64(vceqq_f64(low, low), vceqq_f64(high, high));
            if (!(vgetq_lane_u64(fine, 0) & vgetq_lane_u64(fine, 1))) {
                const auto careful = [](float64x2_t one, float64x2_t two, float64x2_t found) {
                    const uint64x2_t fine_one = vceqq_f64(one, one), fine_two = vceqq_f64(two, two);
                    const float64x2_t done = vbslq_f64(vandq_u64(fine_one, fine_two), found, vbslq_f64(fine_one, one, two));
                    // Out of two NaNs the shared fmin makes one of the other sign.
                    return Largest ? done : vbslq_f64(vceqq_f64(done, done), done, vnegq_f64(done));
                };
                vst1q_f64(out + i, careful(x, y, low));
                vst1q_f64(out + i + 2, careful(z, w, high));
                continue;
            }
        }
        vst1q_f64(out + i, low);
        vst1q_f64(out + i + 2, high);
    }
#elif NATIVE_SSE2
    const auto load = [](const double *from, Py_ssize_t step) { return _mm_loadh_pd(_mm_load_sd(from), from + step); };
    // max and min answer with the second one if there is a NaN or both are equal.
    const auto top = [](__m128d x, __m128d y) { return Largest ? _mm_max_pd(x, y) : _mm_min_pd(x, y); };
    const auto pick = [](__m128d mask, __m128d x, __m128d y) { return _mm_or_pd(_mm_and_pd(mask, x), _mm_andnot_pd(mask, y)); };
    const auto best = [&](__m128d x, __m128d y) {
        if (!SkipNan) return pick(_mm_cmpunord_pd(x, x), x, top(x, y));
        // Both ways round, for 0.0 beside -0.0.
        return Largest ? _mm_and_pd(top(x, y), top(y, x)) : _mm_or_pd(top(x, y), top(y, x));
    };
    for (; i + 4 <= size; i += 4, a += 4 * step_a, b += 4 * step_b) {
        const __m128d x = load(a, step_a), z = load(a + 2 * step_a, step_a);
        const __m128d y = load(b, step_b), w = load(b + 2 * step_b, step_b);
        __m128d low = best(x, y), high = best(z, w);
        if (SkipNan && _mm_movemask_pd(_mm_or_pd(_mm_cmpunord_pd(x, y), _mm_cmpunord_pd(z, w)))) {
            const auto careful = [&](__m128d one, __m128d two, __m128d found) {
                const __m128d done = pick(_mm_cmpunord_pd(one, one), two, pick(_mm_cmpunord_pd(two, two), one, found));
                // Out of two NaNs the shared fmin makes one of the other sign.
                return Largest ? done : _mm_xor_pd(done, _mm_and_pd(_mm_cmpunord_pd(done, done), _mm_set1_pd(-0.0)));
            };
            low = careful(x, y, low), high = careful(z, w, high);
        }
        _mm_storeu_pd(out + i, low);
        _mm_storeu_pd(out + i + 2, high);
    }
#else
    (void)a, (void)step_a, (void)b, (void)step_b, (void)out, (void)size;
#endif
    return i;
}

// Compare two packed runs, or one with a single number, and store each answer as a byte.
// GCC and Clang make this themselves, and MSVC only by a long way around.
enum test { is_less, is_less_equal, is_equal, is_not_equal };
#if NATIVE_SSE2
template<test which> NATIVE_AVX2 inline __m256i answer(__m256d x, __m256d y) {
    constexpr int how = which == is_less ? _CMP_LT_OQ : which == is_less_equal ? _CMP_LE_OQ : which == is_equal ? _CMP_EQ_OQ : _CMP_NEQ_UQ;
    return _mm256_castpd_si256(_mm256_cmp_pd(x, y, how));
}
template<test which> NATIVE_AVX2 inline __m256i answer(__m256i x, __m256i y) {
    if (which == is_less) return _mm256_cmpgt_epi64(y, x);
    if (which == is_equal) return _mm256_cmpeq_epi64(x, y);
    const __m256i opposite = which == is_less_equal ? _mm256_cmpgt_epi64(x, y) : _mm256_cmpeq_epi64(x, y);
    return _mm256_xor_si256(opposite, _mm256_set1_epi64x(-1));
}
NATIVE_AVX2 inline __m256d four(const double *from, bool many) { return many ? _mm256_loadu_pd(from) : _mm256_set1_pd(*from); }
NATIVE_AVX2 inline __m256i four(const int64_t *from, bool many) {
    return many ? _mm256_loadu_si256(reinterpret_cast<const __m256i *>(from)) : _mm256_set1_epi64x(*from);
}
template<test which, class T>
NATIVE_AVX2 inline Py_ssize_t compare_wide(const T *a, bool many_a, const T *b, bool many_b, unsigned char *out, Py_ssize_t size) {
    Py_ssize_t i = 0;
    for (; i + 16 <= size; i += 16) {
        __m128i half[2];
        for (int k = 0; k < 2; ++k) {
            const Py_ssize_t at = i + 8 * k, x = many_a ? at : 0, y = many_b ? at : 0;
            const __m256i low = answer<which>(four(a + x, many_a), four(b + y, many_b));
            const __m256i high = answer<which>(four(a + x + (many_a ? 4 : 0), many_a), four(b + y + (many_b ? 4 : 0), many_b));
            // The low halves of the answers, in order.
            const __m256i mixed = _mm256_castps_si256(_mm256_shuffle_ps(_mm256_castsi256_ps(low), _mm256_castsi256_ps(high), 0x88));
            const __m256i eight = _mm256_permute4x64_epi64(mixed, 0xd8);
            half[k] = _mm_packs_epi32(_mm256_castsi256_si128(eight), _mm256_extracti128_si256(eight, 1));
        }
        const __m128i done = _mm_and_si128(_mm_packs_epi16(half[0], half[1]), _mm_set1_epi8(1));
        _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), done);
    }
    leave_wide();
    return i;
}
#endif

// Ask of packed doubles whether each is finite, infinite and so on, 16 at a time.
enum question { finite, infinite, not_a_number, minus_infinity, plus_infinity };
#if NATIVE_SSE2
#define NATIVE_ASKS 1
// In one piece, since MSVC doesn't inline the parts of this one.
template<question Which>
NATIVE_AVX2 inline Py_ssize_t ask_wide(const double *a, unsigned char *out, Py_ssize_t size) {
    constexpr int how = Which == finite ? _CMP_LT_OQ : Which == not_a_number ? _CMP_UNORD_Q : _CMP_EQ_OQ;
    const __m256d dropped = _mm256_set1_pd(Which <= infinite ? -0.0 : 0.0);
    const __m256d limit = _mm256_set1_pd(Which == minus_infinity ? -HUGE_VAL : HUGE_VAL);
    Py_ssize_t i = 0;
#define NATIVE_FOUR(k) _mm256_castpd_ps(_mm256_cmp_pd(_mm256_andnot_pd(dropped, _mm256_loadu_pd(a + i + k)), limit, how))
    for (; i + 16 <= size; i += 16) {
        // The low halves of the answers, and then the middle ones change places.
        const __m256i low = _mm256_castps_si256(_mm256_shuffle_ps(NATIVE_FOUR(0), NATIVE_FOUR(4), 0x88));
        const __m256i high = _mm256_castps_si256(_mm256_shuffle_ps(NATIVE_FOUR(8), NATIVE_FOUR(12), 0x88));
        const __m256i mixed = _mm256_permutevar8x32_epi32(_mm256_packs_epi32(low, high), _mm256_setr_epi32(0, 4, 1, 5, 2, 6, 3, 7));
        const __m128i done = _mm_packs_epi16(_mm256_castsi256_si128(mixed), _mm256_extracti128_si256(mixed, 1));
        _mm_storeu_si128(reinterpret_cast<__m128i *>(out + i), _mm_and_si128(done, _mm_set1_epi8(1)));
    }
#undef NATIVE_FOUR
    leave_wide();
    return i;
}
template<question Which> inline Py_ssize_t ask(const double *a, unsigned char *out, Py_ssize_t size) {
    return nvarray_avx2_supported() ? ask_wide<Which>(a, out, size) : 0;
}
#elif NATIVE_NEON
#define NATIVE_ASKS 1
template<question Which> inline Py_ssize_t ask(const double *a, unsigned char *out, Py_ssize_t size) {
    const float64x2_t limit = vdupq_n_f64(Which == minus_infinity ? -HUGE_VAL : HUGE_VAL);
    const uint8x16_t one = vdupq_n_u8(1);
    Py_ssize_t i = 0;
    for (; i + 16 <= size; i += 16) {
        const auto four = [&](int k) {
            const float64x2_t x = vld1q_f64(a + i + k), y = vld1q_f64(a + i + k + 2);
            const auto two = [&](float64x2_t v) {
                if (Which == finite) return vcaltq_f64(v, limit);
                if (Which == not_a_number) return vceqq_f64(v, v);
                return vceqq_f64(Which == infinite ? vabsq_f64(v) : v, limit);
            };
            return vuzp1q_u32(vreinterpretq_u32_u64(two(x)), vreinterpretq_u32_u64(two(y)));
        };
        const uint16x8_t low = vuzp1q_u16(vreinterpretq_u16_u32(four(0)), vreinterpretq_u16_u32(four(4)));
        const uint16x8_t high = vuzp1q_u16(vreinterpretq_u16_u32(four(8)), vreinterpretq_u16_u32(four(12)));
        const uint8x16_t done = vuzp1q_u8(vreinterpretq_u8_u16(low), vreinterpretq_u8_u16(high));
        vst1q_u8(out + i, Which == not_a_number ? vbicq_u8(one, done) : vandq_u8(one, done));
    }
    return i;
}
#else
#define NATIVE_ASKS 0
template<question> inline Py_ssize_t ask(const double *, unsigned char *, Py_ssize_t) { return 0; }
#endif

}  // namespace native

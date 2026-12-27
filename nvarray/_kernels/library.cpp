// The functions of the math library, one element at a time. With vector math on, two at
// a time where a number is in the usual range. An answer depends only on its own input,
// never on its neighbors or its place in the array.
#if defined(__GNUC__) && !defined(__clang__)
#pragma GCC optimize("O3,fp-contract=off")
#endif
#include "library.h"
#include "vector_exp.h"
#include "vector_trig.h"

#include <cmath>
#include <limits>
#include <type_traits>

#if defined(__clang__)
#pragma clang fp contract(off)
#elif defined(_MSC_VER)
#pragma fp_contract(off)
#endif

namespace {

using byte = unsigned char;

constexpr double infinity = std::numeric_limits<double>::infinity();

template<int call> inline double library(double x) {
    switch (call) {
        case nvarray_call_log: return std::log(x);
        case nvarray_call_log10: return std::log10(x);
        case nvarray_call_log2: return std::log2(x);
        case nvarray_call_log1p: return std::log1p(x);
        case nvarray_call_exp: return std::exp(x);
        case nvarray_call_expm1: return std::expm1(x);
        case nvarray_call_arcsin: return std::asin(x);
        case nvarray_call_arcsinh: return std::asinh(x);
        case nvarray_call_arctan: return std::atan(x);
        case nvarray_call_sinh: return std::sinh(x);
        case nvarray_call_sin: return std::sin(x);
        case nvarray_call_cos: return std::cos(x);
        case nvarray_call_tan: return x != x ? x - x : std::tan(x);  // Apple's calls a NaN an error.
        default: return std::acos(x);
    }
}

template<class T> inline double number(T x) {
    return std::is_same<T, byte>::value ? double(x != 0) : double(x);
}

#if NVARRAY_VECTOR_MATH
thread_local bool vector_math = false;

template<class T>
VECTOR_TARGET inline float64x2_t two(const T *source, Py_ssize_t step) {
    if constexpr (std::is_same<T, double>::value)
        if (step == 1) return vld1q_f64(source);
    return vsetq_lane_f64(number(source[step]), vdupq_n_f64(number(source[0])), 1);
}

VECTOR_TARGET inline uint64x2_t between(uint64x2_t bits, uint64_t low, uint64_t high) {
    // Below `low` wraps around to a very large number.
    const uint64x2_t outside = vcgtq_u64(vsubq_u64(bits, vdupq_n_u64(low)), vdupq_n_u64(high - low));
    return vceqzq_u64(outside);
}

// The powers of two that bound the ranges, as bits.
constexpr uint64_t power_bits(int exponent) { return uint64_t(1023 + exponent) << 52; }

// Which of two numbers the vector function does well. The library gets zeros, very small
// and very large numbers, NaNs, whatever is an error, and exact answers.
template<int call>
VECTOR_TARGET inline uint64x2_t usual(float64x2_t x) {
    if (call <= nvarray_call_log2) {
        const uint64x2_t good = between(vreinterpretq_u64_f64(x), power_bits(-10), power_bits(10));
        return call == nvarray_call_log2 ? vbicq_u64(good, is_power_of_two(x)) : good;
    }
    if (call == nvarray_call_log1p) {
        const uint64x2_t good = between(magnitude(x), power_bits(-23), power_bits(5));
        // As bits, whatever is above -0.875 is below it as a number. A NaN stays quiet.
        return vbicq_u64(good, vcgtq_u64(vreinterpretq_u64_f64(x), vdupq_n_u64(UINT64_C(0xbfec000000000000))));
    }
    if (call == nvarray_call_exp || call == nvarray_call_expm1 || call == nvarray_call_arcsinh ||
        call == nvarray_call_sinh)
        return between(magnitude(x), power_bits(-23), power_bits(5));
    if (call == nvarray_call_arcsin || call == nvarray_call_arccos)
        return between(magnitude(x), power_bits(-10), UINT64_C(0x3fefae147ae147ae));  // 0.99
    if (call == nvarray_call_arctan) return between(magnitude(x), power_bits(-10), power_bits(0));
    return between(magnitude(x), power_bits(-10), power_bits(10));
}

template<int call>
VECTOR_TARGET inline float64x2_t vector_function(float64x2_t x) {
    if (call == nvarray_call_log) return log_pair<0>(x);
    if (call == nvarray_call_log10) return log_pair<10>(x);
    if (call == nvarray_call_log2) return log_pair<2>(x);
    if (call == nvarray_call_log1p) return log1p_pair(x);
    if (call == nvarray_call_exp) return exp_pair<false>(x, vdupq_n_f64(0));
    if (call == nvarray_call_expm1) return expm1_pair(x);
    if (call == nvarray_call_arcsin) return inverse_sine_pair<false>(x);
    if (call == nvarray_call_arcsinh) return asinh_pair(x);
    if (call == nvarray_call_arctan) return inverse_tangent_pair(x);
    if (call == nvarray_call_sinh) return sinh_pair(x);
    if (call == nvarray_call_sin) return sine_pair<false>(x);
    if (call == nvarray_call_cos) return sine_pair<true>(x);
    if (call == nvarray_call_tan) return tangent_pair(x);
    return inverse_sine_pair<true>(x);
}

// Two numbers of which at least one is not usual. That one goes to the library, and a
// harmless 0.75 takes its place in the vector.
template<int call>
VECTOR_TARGET VECTOR_NOINLINE void unusual_two(float64x2_t x, uint64x2_t good, double *out) {
    vst1q_f64(out, vector_function<call>(vbslq_f64(good, x, vdupq_n_f64(0.75))));
    if (!vgetq_lane_u64(good, 0)) out[0] = library<call>(vgetq_lane_f64(x, 0));
    if (!vgetq_lane_u64(good, 1)) out[1] = library<call>(vgetq_lane_f64(x, 1));
}

VECTOR_TARGET inline bool all(uint64x2_t mask) { return vgetq_lane_u64(mask, 0) & vgetq_lane_u64(mask, 1) & 1; }

template<int call, class T>
VECTOR_TARGET VECTOR_NOINLINE void vector_library(const T *source, Py_ssize_t step, double *out, Py_ssize_t size) {
    Py_ssize_t i = 0;
    for (; i + 8 <= size; i += 8) {
        const T *from = source + i * step;
        const float64x2_t a = two(from, step), b = two(from + 2 * step, step);
        const float64x2_t c = two(from + 4 * step, step), d = two(from + 6 * step, step);
        const uint64x2_t good_a = usual<call>(a), good_b = usual<call>(b);
        const uint64x2_t good_c = usual<call>(c), good_d = usual<call>(d);
        if (all(vandq_u64(vandq_u64(good_a, good_b), vandq_u64(good_c, good_d)))) {
            vst1q_f64(out + i, vector_function<call>(a));
            vst1q_f64(out + i + 2, vector_function<call>(b));
            vst1q_f64(out + i + 4, vector_function<call>(c));
            vst1q_f64(out + i + 6, vector_function<call>(d));
        } else {
            unusual_two<call>(a, good_a, out + i);
            unusual_two<call>(b, good_b, out + i + 2);
            unusual_two<call>(c, good_c, out + i + 4);
            unusual_two<call>(d, good_d, out + i + 6);
        }
    }
    for (; i < size; ++i) {
        const float64x2_t x = vdupq_n_f64(number(source[i * step]));
        double both[2];
        unusual_two<call>(x, usual<call>(x), both);
        out[i] = both[0];
    }
}

struct arctan2 {
    static double library(double y, double x) { return std::atan2(y, x); }
    VECTOR_TARGET static uint64x2_t usual(float64x2_t y, float64x2_t x) {
        return vandq_u64(between(magnitude(y), power_bits(-10), power_bits(10)),
                         between(magnitude(x), power_bits(-10), power_bits(10)));
    }
    VECTOR_TARGET static float64x2_t of(float64x2_t y, float64x2_t x) { return atan2_pair(y, x); }
};

struct power {
    static double library(double x, double y) { return std::pow(x, y); }
    // Whole exponents, square roots and powers of two can have an exact answer.
    VECTOR_TARGET static uint64x2_t usual(float64x2_t x, float64x2_t y) {
        const uint64x2_t good =
            vandq_u64(between(vreinterpretq_u64_f64(x), power_bits(-10), power_bits(10)),
                      between(magnitude(y), power_bits(-10), power_bits(3)));
        const uint64x2_t simple = vorrq_u64(vceqq_f64(vrndq_f64(y), y),
                                            vceqq_u64(magnitude(y), vdupq_n_u64(power_bits(-1))));
        return vbicq_u64(good, vorrq_u64(simple, is_power_of_two(x)));
    }
    VECTOR_TARGET static float64x2_t of(float64x2_t x, float64x2_t y) { return power_pair(x, y); }
};

template<class Op>
VECTOR_TARGET VECTOR_NOINLINE void vector_library(const double *left, Py_ssize_t left_step,
                                                  const double *right, Py_ssize_t right_step,
                                                  double *out, Py_ssize_t size) {
    for (Py_ssize_t i = 0; i < size; i += 2) {
        // A single last element is done twice.
        const bool last = i + 1 == size;
        const float64x2_t x = two(left + i * left_step, last ? 0 : left_step);
        const float64x2_t y = two(right + i * right_step, last ? 0 : right_step);
        const uint64x2_t good = Op::usual(x, y);
        double both[2];
        if (all(good)) {
            vst1q_f64(last ? both : out + i, Op::of(x, y));
        } else {
            const float64x2_t safe = vdupq_n_f64(0.75);
            vst1q_f64(both, Op::of(vbslq_f64(good, x, safe), vbslq_f64(good, y, safe)));
            for (int lane = 0; lane < 2; ++lane)
                if (!(lane ? vgetq_lane_u64(good, 1) : vgetq_lane_u64(good, 0)))
                    both[lane] = Op::library(lane ? vgetq_lane_f64(x, 1) : vgetq_lane_f64(x, 0),
                                             lane ? vgetq_lane_f64(y, 1) : vgetq_lane_f64(y, 0));
            if (!last) vst1q_f64(out + i, vld1q_f64(both));
        }
        if (last) out[i] = both[0];
    }
}
#endif

template<int call, class T>
void library_loop(const void *source, Py_ssize_t step, const void *, Py_ssize_t, void *target, Py_ssize_t size) {
    const T *from = static_cast<const T *>(source);
    double *out = static_cast<double *>(target);
#if NVARRAY_VECTOR_MATH
    if (vector_math && vector_ready()) return vector_library<call>(from, step, out, size);
#endif
    for (Py_ssize_t i = 0; i < size; ++i) out[i] = library<call>(number(from[i * step]));
}

template<int call> nvarray_loop track(int kind) {
    return kind == 0 ? library_loop<call, double> : kind == 1 ? library_loop<call, int64_t> : library_loop<call, byte>;
}

// One exponent that needs no power. A step of 1 gets a loop the compiler can use vectors for.
template<class Step>
inline void each(const double *source, Py_ssize_t step, double *out, Py_ssize_t size, Step calculate) {
    if (step == 1)
        for (Py_ssize_t i = 0; i < size; ++i) out[i] = calculate(source[i]);
    else
        for (Py_ssize_t i = 0; i < size; ++i) out[i] = calculate(source[i * step]);
}

}  // namespace

bool nvarray_switch_vector_math(bool enabled) noexcept {
#if NVARRAY_VECTOR_MATH
    const bool previous = vector_math;
    vector_math = enabled;
    return previous;
#else
    return enabled && false;
#endif
}

nvarray_loop nvarray_library_loop_for(int call, int kind) noexcept {
    switch (call) {
        case nvarray_call_log: return track<nvarray_call_log>(kind);
        case nvarray_call_log10: return track<nvarray_call_log10>(kind);
        case nvarray_call_log2: return track<nvarray_call_log2>(kind);
        case nvarray_call_log1p: return track<nvarray_call_log1p>(kind);
        case nvarray_call_exp: return track<nvarray_call_exp>(kind);
        case nvarray_call_expm1: return track<nvarray_call_expm1>(kind);
        case nvarray_call_arcsin: return track<nvarray_call_arcsin>(kind);
        case nvarray_call_arcsinh: return track<nvarray_call_arcsinh>(kind);
        case nvarray_call_arctan: return track<nvarray_call_arctan>(kind);
        case nvarray_call_sinh: return track<nvarray_call_sinh>(kind);
        case nvarray_call_sin: return track<nvarray_call_sin>(kind);
        case nvarray_call_cos: return track<nvarray_call_cos>(kind);
        case nvarray_call_tan: return track<nvarray_call_tan>(kind);
        default: return track<nvarray_call_arccos>(kind);
    }
}

void nvarray_hypot_loop(const void *left, Py_ssize_t left_step, const void *right,
                        Py_ssize_t right_step, void *out, Py_ssize_t size) {
    const double *a = static_cast<const double *>(left), *b = static_cast<const double *>(right);
    double *target = static_cast<double *>(out);
    for (Py_ssize_t i = 0; i < size; ++i) target[i] = std::hypot(a[i * left_step], b[i * right_step]);
}

void nvarray_arctan2_loop(const void *left, Py_ssize_t left_step, const void *right,
                          Py_ssize_t right_step, void *out, Py_ssize_t size) {
    const double *a = static_cast<const double *>(left), *b = static_cast<const double *>(right);
    double *target = static_cast<double *>(out);
#if NVARRAY_VECTOR_MATH
    if (vector_math && vector_ready()) return vector_library<arctan2>(a, left_step, b, right_step, target, size);
#endif
    for (Py_ssize_t i = 0; i < size; ++i) target[i] = std::atan2(a[i * left_step], b[i * right_step]);
}

void nvarray_power_loop(const void *left, Py_ssize_t left_step, const void *right,
                        Py_ssize_t right_step, void *out, Py_ssize_t size) {
    const double *a = static_cast<const double *>(left), *b = static_cast<const double *>(right);
    double *target = static_cast<double *>(out);
    if (!right_step) {
        if (*b == 0.0) return each(a, left_step, target, size, [](double) { return 1.0; });
        if (*b == 1.0) return each(a, left_step, target, size, [](double x) { return x; });
        if (*b == 2.0) return each(a, left_step, target, size, [](double x) { return x * x; });
        if (*b == -1.0) return each(a, left_step, target, size, [](double x) { return 1.0 / x; });
        if (*b == 0.5) return each(a, left_step, target, size, [](double x) { return std::sqrt(x); });
    }
#if NVARRAY_VECTOR_MATH
    if (vector_math && vector_ready()) return vector_library<power>(a, left_step, b, right_step, target, size);
#endif
    for (Py_ssize_t i = 0; i < size; ++i) target[i] = std::pow(a[i * left_step], b[i * right_step]);
}

void nvarray_power_rows_loop(const void *left, Py_ssize_t left_step, const void *right,
                             Py_ssize_t right_step, void *out, Py_ssize_t size) {
    if (right_step || *static_cast<const double *>(right) != 0.5)
        return nvarray_power_loop(left, left_step, right, right_step, out, size);
    each(static_cast<const double *>(left), left_step, static_cast<double *>(out), size,
         [](double x) { return x == -infinity ? infinity : std::sqrt(x) + 0.0; });
}

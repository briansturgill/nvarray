#include <fenv.h>
#include <math.h>
#include <stdint.h>
#include <stddef.h>
#include <string.h>

struct row { double high, tail, c1, c2, c3, c4; };
struct exp_row { double high, tail, m1_high, m1_tail; };
struct log_base { double high, tail; };

#include "_bounded_transcendental_data.h"

static inline double to_double(uint64_t bits) {
    double x;
    memcpy(&x, &bits, sizeof(x));
    return x;
}

static inline uint64_t to_bits(double x) {
    uint64_t bits;
    memcpy(&bits, &x, sizeof(bits));
    return bits;
}

static inline int positive_normal_bits(uint64_t bits) {
    const uint64_t min = UINT64_C(0x0010000000000000);
    const uint64_t max = UINT64_C(0x7ff0000000000000);
    return bits - min < max - min;
}

static inline int in_logarithm_grid(uint64_t bits) {
    const uint64_t min = UINT64_C(0x3fa0000000000000);
    const uint64_t max = UINT64_C(0x4010000000000000);
    return bits - min < max - min;
}

static inline int accept(double high, double correction, double error, double *out) {
    double low = high + (correction - error), upper = high + (correction + error);
    if (low != upper) return 0;
    *out = low;
    return 1;
}

static inline double nearest(double x) {
#if defined(__aarch64__) || defined(__SSE4_1__)
    return __builtin_roundeven(x);
#else
    return nearbyint(x);
#endif
}

// Some toolchains omit FP_FAST_FMA on AArch64 even though FMA is an
// instruction there. Preserve the fused polynomial when FMA is fast.
#if defined(FP_FAST_FMA) || defined(__FP_FAST_FMA) || defined(__aarch64__)
static const int fast_fma = 1;
#else
static const int fast_fma = 0;
#endif

static inline double grid_correction(const struct row *g, double r, double tail, int negate) {
    double signed_r = negate ? -r : r;
    if (fast_fma) {
        double p = fma(r, g->c4, g->c3);
        p = fma(r, p, g->c2);
        p = fma(r, p, g->c1);
        return fma(signed_r, p, tail);
    }
    // Add the smaller terms to the table tail before adding the linear term.
    double q = g->c2 + r * (g->c3 + r * g->c4);
    return signed_r * g->c1 + (tail + (signed_r * r) * q);
}

static inline int direct_grid(double x, double *out, const struct row *table,
                              double scale, double inv, int offset, int odd,
                              double max, double eps) {
    uint64_t bits = to_bits(x);
    uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    if (mag < UINT64_C(0x3f80000000000000) || mag > to_bits(max))
        return 0;
    double angle = odd ? fabs(x) : x;
    double bias = 0x1.8p52 * inv;
    double biased = bias + angle;
    size_t index = to_bits(biased) - (to_bits(bias) - (unsigned)offset);
    const struct row *g = &table[index];
    double r = angle - (biased - bias);
    double d = grid_correction(g, r, g->tail, 0);
    double val;
    if (scale == 16384.0 && mag < to_bits(0.9)) eps = 0x1p-64;
    // Allow eight unit roundoffs of the half-step for the unfused correction.
    if (!fast_fma) {
        // For atan, the residual and the table tail give a tighter bound.
        eps += table == grid_atan_fine ? fabs(r) * 0x1p-50 + 0x1p-102 : inv * 0x1p-51;
    }
    if (!accept(g->high, d, fabs(g->c1) * eps, &val)) return 0;
    *out = odd ? to_double(to_bits(val) ^ (bits ^ mag)) : val;
    return 1;
}

#if defined(FP_FAST_FMA) || defined(__FP_FAST_FMA) || defined(__aarch64__)
static const double exp_polynomial_margin = 0.0;

static inline double expm1_over_residual(double r) {
    double p = fma(r, 0x1.5555555555555p-5, 0x1.5555555555555p-3);
    p = fma(r, p, 0.5);
    return fma(r, p, 1.0);
}
#else
// The active grids have |r| <= 2^-13. Allow this additional relative
// error for the separately rounded terms and final table-tail correction.
static const double exp_polynomial_margin = 0x1p-63;

static inline double expm1_over_residual(double r) {
    double tail = 0x1.5555555555555p-3 + r * 0x1.5555555555555p-5;
    return 1.0 + (r * 0.5 + (r * r) * tail);
}
#endif

static inline double exp_grid_correction(double linear, double r, double tail) {
    double p = 0.5 + r * (0x1.5555555555555p-3 + r * 0x1.5555555555555p-5);
    return linear + (tail + (linear * r) * p);
}

static inline int exponential_grid(double x, double *out, int minus_one) {
    uint64_t mag = to_bits(x) & UINT64_C(0x7fffffffffffffff);
    const uint64_t first = UINT64_C(0x3f80000000000000);
    const uint64_t last = UINT64_C(0x3ff0000000000000);
    if (fast_fma ? mag > last || mag < first : mag - first > last - first)
        return 0;
    double biased = 0x1.8p40 + x;
    size_t index = to_bits(biased) - (to_bits(0x1.8p40) - 24576);
    const struct exp_row *g = &exp_grid[index];
    double r = x - (biased - 0x1.8p40);
    double linear = g->high * r;
    double tail = minus_one ? g->m1_tail : g->tail;
    double d, margin = 0x1p-62 + exp_polynomial_margin;
    if (fast_fma) {
        d = fma(linear, expm1_over_residual(r), tail);
    } else {
        // Combine the small terms before adding the linear term.
        d = exp_grid_correction(linear, r, tail);
        margin += 0x1p-64;
    }
    double error = g->high * margin;
    return accept(minus_one ? g->m1_high : g->high, d, error, out);
}

static inline double log_grid_correction(double residual, double scaled, double tail) {
    double q = -0.5 + scaled * (0x1.5555555555555p-2 - scaled * 0.25);
    return residual + (tail + (residual * scaled) * q);
}

// The per-exponent log anchors are exact dyadics before taking their logarithm.
static inline int logarithm_parts(double x, const struct log_base table[][4097],
                                  const double *reciprocal, double log_base, int plus_one,
                                  double *high, double *low, double *error) {
    uint64_t x_bits = to_bits(x);
    if (plus_one && (x_bits & UINT64_C(0x7fffffffffffffff)) < UINT64_C(0x3f80000000000000))
        return 0;
    if (plus_one && (x_bits & UINT64_C(0x7fffffffffffffff)) >= UINT64_C(0x7ff0000000000000))
        return 0;
    double input = plus_one ? 1.0 + x : x;
    uint64_t bits = to_bits(input);
    if (!in_logarithm_grid(bits)) return 0;
    size_t exponent = bits >> 52;
    uint64_t fraction = bits & UINT64_C(0xfffffffffffff);
    if (!plus_one && !fraction && (log_base == 0x1.62e42fefa39efp-1 || exponent == 1023))
        return 0;
    size_t k = (fraction + (UINT64_C(1) << 39)) >> 40;
    double r;
    if (plus_one) {
        double anchor = to_double((exponent << 52) + ((uint64_t)k << 40));
        r = (x - (anchor - 1.0)) * to_double((2046 - exponent) << 52);
    } else {
        double mantissa = to_double(UINT64_C(0x3ff0000000000000) | fraction);
        double anchor = to_double(UINT64_C(0x3ff0000000000000) + ((uint64_t)k << 40));
        r = mantissa - anchor;
    }
    const struct log_base *g = &table[exponent - 1018][k];
    // Convert the residual to a relative residual for the alternating series.
    double t = r * reciprocal[k];
    double scaled = t * log_base;
    double margin = 0x1p-61;
    if (fast_fma) {
        double p = fma(scaled, -0.25, 0x1.5555555555555p-2);
        p = fma(scaled, p, -0.5);
        p = fma(scaled, p, 1.0);
        *low = fma(t, p, g->tail);
    } else {
        *low = log_grid_correction(t, scaled, g->tail);
        // With |r| <= 2^-13, this covers the separately rounded correction.
        margin += 0x1p-63;
    }
    *high = g->high;
    if (error) *error = margin * fabs(reciprocal[k]);
    return 1;
}

static inline int logarithm_grid(double x, double *out, const struct log_base table[][4097],
                                 const double *reciprocal, double log_base, int plus_one) {
    double high, low, error;
    return logarithm_parts(x, table, reciprocal, log_base, plus_one, &high, &low, &error)
        && accept(high, low, error, out);
}

static inline int try_atan2(double y, double x, double *out) {
    uint64_t xb = to_bits(x), yb = to_bits(y);
    double ax = fabs(x), ay = fabs(y);
    if (!(ax >= 0x1p-500 && ax <= 0x1p500 && ay >= 0x1p-500 && ay <= 0x1p500))
        return 0;
    int swap = ay > ax;
    double small = swap ? ax : ay, large = swap ? ay : ax;
    double ratio = small / large;
    if (ratio < 0x1p-7) return 0;
    // The fused subtraction recovers the rounding residual of the division.
    double residual = fma(-ratio, large, small) / large;
    size_t k;
    double center;
    if (fast_fma) {
        double index = nearest(ratio * 4096.0);
        k = (size_t)index;
        center = index * 0x1p-12;
    } else {
        // The bias has spacing 2^-12, so its low bits give the nearest node.
        const double bias = 0x1.8p40;
        const double biased = bias + ratio;
        k = to_bits(biased) - to_bits(bias);
        center = biased - bias;
    }
    double r = (ratio - center) + residual;
    const struct row *coeff = &grid_atan[k];
    int negative_x = xb >> 63;
    int quadrant = 2*negative_x + swap;
    const struct log_base *base = &atan2_grid[quadrant][k];
    double value;
    double correction = grid_correction(coeff, r, base->tail, negative_x != swap);
    // The additional 2^-63 covers the unfused correction over this grid.
    const double error = 0x1p-61 + (fast_fma ? 0.0 : 0x1p-63);
    if (!accept(base->high, correction, error, &value)) return 0;
    *out = to_double(to_bits(value) ^ (yb & (UINT64_C(1) << 63)));
    return 1;
}

static inline int bounded_power_from_log(double hi, double lo, double y,
                                       double *out, int check_range) {
    double t = hi * y;
    if (check_range && !(t >= -5.99 && t <= 0.99)) return 0;
    double low = fma(y,lo,fma(hi,y,-t));
    if (fast_fma) {
        double k = nearest(4096.0*t);
        const struct exp_row *g = &exp_grid[(int)k + 24576];
        double r = (t-k*0x1p-12)+low;
        double p = fma(r, 0x1.5555555555555p-5, 0x1.5555555555555p-3);
        p = fma(r,p,0.5);
        double correction = fma(g->high*(r*r),p,fma(g->high,r,g->tail));
        return accept(g->high, correction, g->high*0x1p-59, out);
    }
    const double bias = 0x1.8p40;
    const double biased = bias + t;
    const struct exp_row *g = &exp_grid[to_bits(biased) - (to_bits(bias) - 24576)];
    double r = (t - (biased - bias)) + low;
    const double correction = exp_grid_correction(g->high * r, r, g->tail);
    // Allow for the separate rounding of the logarithm and exp correction.
    return accept(g->high, correction, g->high * 0x1p-58, out);
}

static inline int try_bounded_pow_normal_exponent(double x, double y, double *out,
                                                  int check_range) {
    double hi, lo;
    if (x == 1.0 ||
        !logarithm_parts(x, log_base, log_reciprocal, 1.0, 0, &hi, &lo, NULL))
        return 0;
    return bounded_power_from_log(hi, lo, y, out, check_range);
}

static inline int try_bounded_pow(double x, double y, double *out) {
    if (!(y >= -2.0 && y <= 2.0) || y == 0.0) return 0;
    return try_bounded_pow_normal_exponent(x, y, out, 1);
}

#define UFAST(op, code) \
    static inline int try_##op(double value, double *out) { return code; }

UFAST(atan, direct_grid(value,out,grid_atan_fine,8192.0,0x1p-13,0,1,1.0,0x1p-64))
UFAST(asinh, direct_grid(value,out,grid_asinh,4096.0,0x1p-12,0,1,1.0,0x1p-62))
UFAST(sinh, direct_grid(value,out,grid_sinh,4096.0,0x1p-12,0,1,1.0,0x1p-62))
UFAST(asin, direct_grid(value,out,grid_asin,16384.0,0x1p-14,0,1,0.953125,0x1p-60))
UFAST(acos, direct_grid(value,out,grid_acos,16384.0,0x1p-14,15616,0,0.953125,0x1p-60))
struct exp_reduction_row { double high, tail; };
#include "_exp_reduction_data.h"

static inline int try_reduced_exp(double x, double *out) {

    // k indexes powers of 2^(1/4096). These operations run under nearest-even.
    const double bias = 0x1.8p52;
    const double scale = 0x1.71547652b82fep+12;
    // Either index at a grid midpoint keeps the residual below 2^-13.
    const double biased = fast_fma ? fma(x, scale, bias) : x * scale + bias;
    const uint64_t k = to_bits(biased) - to_bits(bias);
    const double kd = biased - bias;
    const struct exp_reduction_row a = exp_reduction_table[k & 4095];
    const double step_high = 0x1.62e42ffp-13, step_tail = 0x1.718432a1b0e26p-47;
    // The grid index has at most 22 bits, so its product with step_high is exact.
    const double r = fast_fma ? fma(kd, step_tail, fma(-kd, step_high, x))
                              : (x - kd * step_high) + kd * step_tail;
    double p = expm1_over_residual(r);
    const double linear = a.high * r;
    const double correction = fast_fma ? fma(linear, p, a.tail) : linear * p + a.tail;
    // Cover the rounding of the separate low-step product and tail correction.
    const double eps = a.high * (0x1p-61 + exp_polynomial_margin + (fast_fma ? 0.0 : 0x1p-63));
    double low;
    if (!accept(a.high, correction, eps, &low)) return 0;
    *out = to_double(to_bits(low) + ((k >> 12) << 52));
    return 1;
}

static __attribute__((noinline)) int try_reduced_exp_scalar(double x, double *out) {
    return try_reduced_exp(x, out);
}

static inline int try_exp(double x, double *out) {
    uint64_t magnitude = to_bits(x) & UINT64_C(0x7fffffffffffffff);
    if (magnitude <= UINT64_C(0x3ff0000000000000))
        return exponential_grid(x, out, 0);
    if (magnitude <= UINT64_C(0x4085e00000000000))
        return try_reduced_exp_scalar(x, out);
    return 0;
}
UFAST(expm1, exponential_grid(value,out,1))

struct log_reduction_row { double high, tail, reciprocal; };
#include "_bounded_transcendental_log_data.h"

enum logarithm_base { NATURAL_LOG, BINARY_LOG, DECIMAL_LOG };

// The caller has checked for a positive normal input and nearest-even rounding.
static inline int try_reduced_log_adjusted(uint64_t bits, double *out,
                                          enum logarithm_base base, double adjustment,
                                          double adjustment_error) {
    if (bits == UINT64_C(0x3ff0000000000000)) {
        *out = 0.0;
        return 1;
    }
    const int exponent = (int)(bits >> 52) - 1023;
    // Powers of two need no inexact arithmetic in log2.
    if (base == BINARY_LOG && (bits & UINT64_C(0xfffffffffffff)) == 0) {
        *out = (double)exponent;
        return 1;
    }
    if (base == DECIMAL_LOG && (unsigned)(exponent - 3) <= 70) {
        // Map the binary exponent of each exact decade to its table index.
        const unsigned decade = ((unsigned)(exponent + 1) * 77) >> 8;
        if (bits == to_bits(log10_exact_powers[decade])) {
            *out = (double)decade;
            return 1;
        }
    }
    const size_t k = (bits >> 42) & 1023;
    const uint64_t residual_mask = (UINT64_C(1) << 42) - 1;
    // The reciprocal includes the mantissa's 2^-52 scale.
    const int64_t offset = (int64_t)(bits & residual_mask) - (INT64_C(1) << 41);
    const struct log_reduction_row a = log_reduction[k];
    const double t = (double)offset * a.reciprocal;
    const double t2 = t * t;
    const double q = (-0.5 + t * 0x1.5555555555555p-2) +
                     t2 * (-0.25 + t * 0x1.999999999999ap-3);
    if (base == BINARY_LOG) {
        // The split of 1/log(2) makes the high product and sum exact.
        const double high = exponent + a.high * 0x1.714p+0;
        const double low = a.high * 0x1.47652b82fe177p-12 +
                           (t + (a.tail + t2 * q)) * 0x1.71547652b82fep+0;
        return accept(high, low, 0x1p-59, out);
    }
    if (base == DECIMAL_LOG) {
        // Both high products and their sum are exact on the 2^-43 grid.
        const double high = exponent * 0x1.34413509f78p-2 + a.high * 0x1.bcp-2;
        const double low = (exponent * 0x1.fef311f12b358p-46 + a.high * 0x1.6f62a4dca1c65p-11) +
                           (t + (a.tail + t2 * q)) * 0x1.bcb7b1526e50ep-2;
        return accept(high, low, 0x1p-60, out);
    }
    // The high terms are multiples of 2^-42 and sum exactly.
    const double high = exponent * 0x1.62e42fefa38p-1 + a.high;
    double tail = (a.tail + exponent * 0x1.ef35793c7673p-45) + t2 * q;
    if (adjustment) tail += adjustment;
    return accept(high, t + tail, 0x1p-60 + adjustment_error, out);
}

static inline int try_reduced_log(uint64_t bits, double *out, enum logarithm_base base) {
    return try_reduced_log_adjusted(bits, out, base, 0.0, 0.0);
}

static inline int try_log_base(double x, double *out, enum logarithm_base base) {
    const uint64_t bits = to_bits(x);
    if (__builtin_expect(in_logarithm_grid(bits), 1)) {
        if (base == DECIMAL_LOG)
            return logarithm_grid(x, out, log10_base, log10_reciprocal, 0x1.26bb1bbb55516p+1, 0);
        const int base_two = base == BINARY_LOG;
        return logarithm_grid(x, out, base_two ? log2_base : log_base,
                              base_two ? log2_reciprocal : log_reciprocal,
                              base_two ? 0x1.62e42fefa39efp-1 : 1.0, 0);
    }
    if (!positive_normal_bits(bits)) return 0;
    return try_reduced_log(bits, out, base);
}

UFAST(log, try_log_base(value, out, NATURAL_LOG))
static inline int try_log1p(double x, double *out) {
    const uint64_t bits = to_bits(x);
    if (bits >= to_bits(3.0) && bits < UINT64_C(0x7ff0000000000000)) {
        const double sum = 1.0 + x;
        // Recover the low part of 1+x with FastTwoSum for x >= 3.
        const double adjustment = x < 0x1p64 ? (1.0 - (sum - x)) / sum : 0.0;
        // For larger x, the omitted correction is at most 2^-64.
        return try_reduced_log_adjusted(to_bits(sum), out, NATURAL_LOG, adjustment, 0x1p-63);
    }
    if (bits > to_bits(-0x1.fp-1) && bits < to_bits(-1.0)) {
        // Sterbenz's lemma makes the sum exact in this interval.
        return try_reduced_log(to_bits(1.0 + x), out, NATURAL_LOG);
    }
    return logarithm_grid(x,out,log_base,log_reciprocal,1.0,1);
}
static inline int outside_log1p_grid(uint64_t bits) {
    return (bits >= to_bits(3.0) && bits < UINT64_C(0x7ff0000000000000)) ||
           (bits > to_bits(-0x1.fp-1) && bits < to_bits(-1.0));
}

UFAST(log2, try_log_base(value, out, BINARY_LOG))
UFAST(log10, try_log_base(value, out, DECIMAL_LOG))

// Positive normal base, finite exponent in the supported range, nearest-even.
static inline int try_reduced_pow(double x, double y, double *out) {
    const uint64_t xbits = to_bits(x);
    const uint64_t ymag = to_bits(y) & UINT64_C(0x7fffffffffffffff);
    if (xbits < UINT64_C(0x0010000000000000) || xbits >= UINT64_C(0x7ff0000000000000) ||
        xbits == UINT64_C(0x3ff0000000000000) ||
        ymag < UINT64_C(0x3cd0000000000000) || ymag > UINT64_C(0x4000000000000000)) return 0;

    const size_t fraction = xbits & UINT64_C(0xfffffffffffff);
    const size_t k = (fraction + (UINT64_C(1) << 39)) >> 40;
    const double mantissa = to_double(UINT64_C(0x3ff0000000000000) | fraction);
    const double anchor = to_double(UINT64_C(0x3ff0000000000000) + ((uint64_t)k << 40));
    const double residual = (mantissa - anchor) * log2_reciprocal[k];
    const double relative = residual * 0x1.62e42fefa39efp-1;
    const struct log_base a = log2_base[5][k];
    double log_tail;
    if (fast_fma) {
        const double p = fma(relative*relative,
                             fma(relative,-0.25,0x1.5555555555555p-2),
                             fma(relative,-0.5,1.0));
        log_tail = fma(residual,p,a.tail);
    } else {
        log_tail = log_grid_correction(residual, relative, a.tail);
    }

    const double e = (int)(xbits >> 52) - 1023;
    // Keep log2(x) in two parts through multiplication by the exponent.
    const double log_high = e + a.high;
    const double log_low = ((e - log_high) + a.high) + log_tail;

    const double t = y * log_high;
    const double t_low = fma(y,log_low,fma(y,log_high,-t));
    const double sum = t + t_low;
    if (!(sum >= -1010.0 && sum <= 1010.0)) return 0;

    // The biased sum rounds to a 1/4096 grid, exactly the exp2 table grid.
    const double bias = 0x1.8p40;
    const double biased = bias + sum;
    const uint64_t j = to_bits(biased) - to_bits(bias);
    const struct exp_reduction_row b = exp_reduction_table[j & 4095];
    const double r = ((t - (biased-bias)) + t_low) * 0x1.62e42fefa39efp-1;
    const double linear = b.high * r;
    double correction;
    if (fast_fma) {
        const double q = fma(r*r, fma(r,0x1.5555555555555p-5,0x1.5555555555555p-3),
                             fma(r,0.5,1.0));
        correction = fma(linear,q,b.tail);
    } else {
        correction = exp_grid_correction(linear, r, b.tail);
    }
    double result;
    if (!accept(b.high,correction,b.high * (fast_fma ? 0x1p-60 : 0x1p-59),&result)) return 0;
    *out = to_double(to_bits(result) + ((j >> 12) << 52));
    return 1;
}

static inline int bounded_pow_base(double x) {
    const uint64_t lower = UINT64_C(0x3fa0000000000000);
    const uint64_t upper = UINT64_C(0x4010000000000000);
    return to_bits(x) - lower < upper - lower;
}

static __attribute__((noinline)) int try_reduced_pow_scalar(double x, double y, double *out) {
    return try_reduced_pow(x,y,out);
}

static inline int try_pow(double x, double y, double *out) {
    return (bounded_pow_base(x) && try_bounded_pow(x,y,out)) ||
           try_reduced_pow_scalar(x,y,out);
}

#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
#include <arm_neon.h>

static inline float64x2_t gather_pair(double left, double right) {
    return vsetq_lane_f64(right, vdupq_n_f64(left), 1);
}

static inline int pow_pair(float64x2_t x, float64x2_t y, double *out) {
    uint64x2_t bits = vreinterpretq_u64_f64(x);
    uint64x2_t legal = vandq_u64(vcgeq_u64(bits,vdupq_n_u64(UINT64_C(0x3fa0000000000000))),
                                vcltq_u64(bits,vdupq_n_u64(UINT64_C(0x4010000000000000))));
    uint64x2_t ym = vandq_u64(vreinterpretq_u64_f64(y),
                             vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
    legal = vandq_u64(legal,vcleq_u64(ym,vdupq_n_u64(UINT64_C(0x4000000000000000))));
    legal = vbicq_u64(legal,vorrq_u64(vceqzq_u64(ym),vceqq_u64(bits,vdupq_n_u64(UINT64_C(0x3ff0000000000000)))));
    if (!(vgetq_lane_u64(legal,0)&vgetq_lane_u64(legal,1))) return 0;
    uint64x2_t bits_m = vandq_u64(bits,vdupq_n_u64(UINT64_C(0xfffffffffffff)));
    uint64x2_t base = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
    float64x2_t mant = vreinterpretq_f64_u64(vorrq_u64(base,bits_m));
    uint64x2_t kvec = vshrq_n_u64(vaddq_u64(bits_m,vdupq_n_u64(UINT64_C(1)<<39)),40);
    float64x2_t anchor = vreinterpretq_f64_u64(vaddq_u64(base,vshlq_n_u64(kvec,40)));
    uint64x2_t exponent = vsubq_u64(vshrq_n_u64(bits,52),vdupq_n_u64(1018));
    unsigned k0 = vgetq_lane_u64(kvec,0), k1 = vgetq_lane_u64(kvec,1);
    const struct log_base *l = &log_base[vgetq_lane_u64(exponent,0)][k0];
    const struct log_base *r = &log_base[vgetq_lane_u64(exponent,1)][k1];
    float64x2_t lh=vld1q_f64(&l->high), rh=vld1q_f64(&r->high);
    float64x2_t hi=vzip1q_f64(lh,rh), tail=vzip2q_f64(lh,rh);
    float64x2_t u = vmulq_f64(vsubq_f64(mant,anchor),
                              gather_pair(log_reciprocal[k0],log_reciprocal[k1]));
    float64x2_t p = vfmaq_n_f64(vdupq_n_f64(0x1.5555555555555p-2),u,-0.25);
    p = vfmaq_f64(vdupq_n_f64(-0.5),u,p);
    p = vfmaq_f64(vdupq_n_f64(1.0),u,p);
    float64x2_t correction = vfmaq_f64(tail,u,p);
    float64x2_t product = vmulq_f64(hi,y);
    float64x2_t residual = vfmaq_f64(vfmaq_f64(vnegq_f64(product),hi,y),correction,y);
    legal = vandq_u64(vcgeq_f64(product,vdupq_n_f64(-5.99)),
                      vcleq_f64(product,vdupq_n_f64(0.99)));
    if (!(vgetq_lane_u64(legal,0)&vgetq_lane_u64(legal,1))) return 0;
    float64x2_t k = vrndnq_f64(vmulq_n_f64(product,4096));
    int64x2_t kexp = vaddq_s64(vcvtq_s64_f64(k),vdupq_n_s64(24576));
    const struct exp_row *a = &exp_grid[vgetq_lane_s64(kexp,0)];
    const struct exp_row *b = &exp_grid[vgetq_lane_s64(kexp,1)];
    float64x2_t left_exp=vld1q_f64(&a->high),right_exp=vld1q_f64(&b->high);
    float64x2_t eh=vzip1q_f64(left_exp,right_exp);
    float64x2_t el=vzip2q_f64(left_exp,right_exp);
    float64x2_t delta = vaddq_f64(vsubq_f64(product,vmulq_n_f64(k,0x1p-12)),residual);
    float64x2_t poly = vfmaq_n_f64(vdupq_n_f64(0x1.5555555555555p-3),delta,0x1.5555555555555p-5);
    poly = vfmaq_f64(vdupq_n_f64(0.5),delta,poly);
    float64x2_t corr = vfmaq_f64(vfmaq_f64(el,eh,delta),
                                 vmulq_f64(eh,vmulq_f64(delta,delta)),poly);
    float64x2_t eps = vmulq_n_f64(eh,0x1p-59);
    float64x2_t lo = vaddq_f64(eh,vsubq_f64(corr,eps));
    float64x2_t up = vaddq_f64(eh,vaddq_f64(corr,eps));
    uint64x2_t match=vceqq_f64(lo,up);
    vst1q_f64(out,lo);
    if (!vgetq_lane_u64(match,0)) out[0] = ref_pow(vgetq_lane_f64(x,0), vgetq_lane_f64(y,0));
    if (!vgetq_lane_u64(match,1)) out[1] = ref_pow(vgetq_lane_f64(x,1), vgetq_lane_f64(y,1));
    return 1;
}

#endif

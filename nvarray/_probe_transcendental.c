#include "_probe_transcendental.h"

int nvarray_reference_common_kernels(void) {
#ifdef NVARRAY_COMMON_KERNELS
    return 1;
#else
    return 0;
#endif
}
#include <math.h>
#include <stdint.h>
#include <string.h>

static inline double ref_pow(double x, double y);
#include "_bounded_transcendental.inc"

#if defined(NVARRAY_RESULT_CACHE) && !defined(__aarch64__) && !defined(FP_FAST_FMA) && !defined(__FP_FAST_FMA)
#define NVARRAY_PACKED_GRID 1
typedef double grid_doubles __attribute__((vector_size(16)));
typedef uint64_t grid_bits __attribute__((vector_size(16)));

static inline grid_bits encode_pair(grid_doubles values) {
    grid_bits bits;
    memcpy(&bits, &values, sizeof(bits));
    return bits;
}

static inline grid_doubles decode_pair(grid_bits bits) {
    grid_doubles values;
    memcpy(&values, &bits, sizeof(values));
    return values;
}
#endif

static inline int finite_normal(double value) {
    uint64_t bits;
    memcpy(&bits, &value, sizeof(bits));
    uint64_t exponent = (bits >> 52) & UINT64_C(2047);
    return exponent != 0 && exponent != UINT64_C(2047);
}

double cr_log(double);
static inline double ref_log(double x) {
    if (!finite_normal(x) || x <= 0.0) return log(x);
    return cr_log(x);
}

double nvarray_reference_log(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_log(x, &value))
        return value;
    return ref_log(x);
}

double cr_log10(double);
static inline double ref_log10(double x) {
    if (!finite_normal(x) || x <= 0.0) return log10(x);
    return cr_log10(x);
}

double nvarray_reference_log10(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_log10(x, &value))
        return value;
    return ref_log10(x);
}

double cr_log2(double);
static inline double ref_log2(double x) {
    if (!finite_normal(x) || x <= 0.0) return log2(x);
    return cr_log2(x);
}

double nvarray_reference_log2(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_log2(x, &value))
        return value;
    return ref_log2(x);
}

double cr_log1p(double);
static inline double ref_log1p(double x) {
    if (!finite_normal(x) || x <= -1.0) return log1p(x);
    return cr_log1p(x);
}

double nvarray_reference_log1p(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_log1p(x, &value))
        return value;
    return ref_log1p(x);
}

double cr_exp(double);
static inline double ref_exp(double x) {
    if (!finite_normal(x) || x > 709.0 || x < -708.0) return exp(x);
    return cr_exp(x);
}

double nvarray_reference_exp(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_exp(x, &value))
        return value;
    return ref_exp(x);
}

double cr_expm1(double);
static inline double ref_expm1(double x) {
    if (!finite_normal(x) || x > 709.0) return expm1(x);
    return cr_expm1(x);
}

double nvarray_reference_expm1(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_expm1(x, &value))
        return value;
    return ref_expm1(x);
}

double cr_asin(double);
static inline double ref_asin(double x) {
    if (!finite_normal(x) || fabs(x) >= 1.0) return asin(x);
    return cr_asin(x);
}

double nvarray_reference_asin(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_asin(x, &value))
        return value;
    return ref_asin(x);
}

double cr_asinh(double);
static inline double ref_asinh(double x) {
    if (!finite_normal(x)) return asinh(x);
    return cr_asinh(x);
}

double nvarray_reference_asinh(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_asinh(x, &value))
        return value;
    return ref_asinh(x);
}

double cr_atan(double);
static inline double ref_atan(double x) {
    if (!finite_normal(x)) return atan(x);
    return cr_atan(x);
}

double nvarray_reference_atan(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_atan(x, &value))
        return value;
    return ref_atan(x);
}

double cr_sinh(double);
static inline double ref_sinh(double x) {
    if (!finite_normal(x) || fabs(x) > 710.0) return sinh(x);
    return cr_sinh(x);
}

double nvarray_reference_sinh(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_sinh(x, &value))
        return value;
    return ref_sinh(x);
}

double cr_acos(double);
static inline double ref_acos(double x) {
    if (!finite_normal(x) || fabs(x) >= 1.0) return acos(x);
    return cr_acos(x);
}

double nvarray_reference_acos(double x) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && try_acos(x, &value))
        return value;
    return ref_acos(x);
}

double cr_atan2(double, double);
static inline double ref_atan2(double x, double y) {
    if (!finite_normal(x) || !finite_normal(y)) return atan2(x, y);
    return cr_atan2(x, y);
}

double nvarray_reference_atan2(double x, double y) {
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && finite_normal(y)
        && try_atan2(x, y, &value))
        return value;
    return ref_atan2(x, y);
}

#if defined(NVARRAY_PACKED_GRID)
static inline unsigned try_atan2_pair(grid_doubles y, grid_doubles x, double *out) {
    const uint64_t abs_mask = UINT64_C(0x7fffffffffffffff);
    const uint64_t minimum = to_bits(0x1p-500);
    const uint64_t span = to_bits(0x1p500) - minimum;
    const grid_bits x_bits = encode_pair(x), y_bits = encode_pair(y);
    const grid_bits x_abs = x_bits & abs_mask, y_abs = y_bits & abs_mask;
    if (x_abs[0] - minimum > span || x_abs[1] - minimum > span ||
        y_abs[0] - minimum > span || y_abs[1] - minimum > span) return 3;

    const grid_bits swap = (grid_bits)(decode_pair(y_abs) > decode_pair(x_abs));
    const grid_bits exchanged = (x_abs ^ y_abs) & swap;
    const grid_doubles large = decode_pair(x_abs ^ exchanged);
    const grid_doubles small = decode_pair(y_abs ^ exchanged);
    const grid_doubles ratio = small / large;
    if (ratio[0] < 0x1p-7 || ratio[1] < 0x1p-7) return 3;

    // Recover small - ratio*large with the products of the split operands.
    const uint64_t high_mask = ~((UINT64_C(1) << 27) - 1);
    const grid_doubles a = decode_pair(encode_pair(ratio) & high_mask);
    const grid_doubles b = decode_pair(encode_pair(large) & high_mask);
    const grid_doubles a_tail = ratio - a, b_tail = large - b;
    const grid_doubles tail = ((small - a * b) - (a * b_tail + a_tail * b)) - a_tail * b_tail;
    const double bias = 0x1.8p40;
    const grid_doubles biased = bias + ratio;
    const grid_doubles residual = (ratio - (biased - bias)) + tail / large;
    const grid_bits index = encode_pair(biased) - to_bits(bias);
    const grid_bits signs = x_bits >> 63;
    const grid_bits swapped = swap >> 63;
    const grid_bits quadrant = 2 * signs + swapped;
    const struct row *u = &grid_atan[index[0]], *v = &grid_atan[index[1]];
    const struct log_base *g = &atan2_grid[quadrant[0]][index[0]];
    const struct log_base *h = &atan2_grid[quadrant[1]][index[1]];
    const grid_doubles c1 = {u->c1, v->c1}, c2 = {u->c2, v->c2};
    const grid_doubles c3 = {u->c3, v->c3}, c4 = {u->c4, v->c4};
    const grid_doubles high = {g->high, h->high}, low = {g->tail, h->tail};
    const grid_doubles signed_r = decode_pair(encode_pair(residual) ^ ((signs ^ swapped) << 63));
    const grid_doubles polynomial = c2 + residual * (c3 + residual * c4);
    const grid_doubles correction = signed_r * c1 + (low + signed_r * residual * polynomial);
    const double error = 0x1p-61 + 0x1p-63;
    const grid_bits lower = encode_pair(high + (correction - error));
    const grid_bits upper = encode_pair(high + (correction + error));
    const grid_bits result = lower ^ (y_bits & ~abs_mask);
    memcpy(out, &result, sizeof(result));
    return (lower[0] != upper[0]) | ((lower[1] != upper[1]) << 1);
}
#endif

void nvarray_reference_atan2_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep) {
    int nearest = fegetround() == FE_TONEAREST;
    ptrdiff_t i = 0;
#if defined(NVARRAY_PACKED_GRID)
    if (nearest && size >= 16 && nvarray_cache_fp_supported()) {
        for (; i + 1 < size; i += 2) {
            const grid_doubles y_in = {x[i * xstep], x[(i + 1) * xstep]};
            const grid_doubles x_in = {y[i * ystep], y[(i + 1) * ystep]};
            const unsigned retry = try_atan2_pair(y_in, x_in, out + i);
            if ((retry & 1) && !(finite_normal(y_in[0]) && finite_normal(x_in[0]) &&
                                 try_atan2(y_in[0], x_in[0], out + i)))
                out[i] = ref_atan2(y_in[0], x_in[0]);
            if ((retry & 2) && !(finite_normal(y_in[1]) && finite_normal(x_in[1]) &&
                                 try_atan2(y_in[1], x_in[1], out + i + 1)))
                out[i + 1] = ref_atan2(y_in[1], x_in[1]);
        }
    }
#endif
    for (; i < size; ++i) {
        double a = x[i * xstep], b = y[i * ystep];
        if (!(nearest && finite_normal(a) && finite_normal(b) && try_atan2(a,b,out+i)))
            out[i] = ref_atan2(a,b);
    }
}

double cr_pow(double, double);
static inline double ref_pow(double x, double y) {
    if (!finite_normal(x) || !finite_normal(y) || (x < 0.0 && trunc(y) != y)) return pow(x, y);
    return cr_pow(x, y);
}

double nvarray_reference_pow(double x, double y) {
    double ax = fabs(x);
    if (y == 1.0 && finite_normal(x))
        return x;
    if (y == 2.0 && ax >= 0x1p-510 && ax <= 0x1p510)
        return x*x;
    if (y == 4.0 && ax >= 0.25 && ax <= 8.0) {
        double square = x*x;
        double tail = fma(x,x,-square);
        if (tail == 0.0) return square*square;
        if (fegetround() == FE_TONEAREST) {
            double high = square*square;
            double correction = fma(2.0*square,tail,fma(square,square,-high));
            double result;
            if (accept(high,correction,high*0x1p-100,&result)) return result;
        }
    }
    double value;
    if (fegetround() == FE_TONEAREST && finite_normal(x) && finite_normal(y)
        && try_pow(x, y, &value))
        return value;
    return ref_pow(x, y);
}

static __attribute__((noinline)) void pow_reduced_nearest(
        const double *x, const double *y, double *out, ptrdiff_t size) {
    for (ptrdiff_t i = 0; i < size; ++i) {
        if (!try_reduced_pow(x[i],y[i],out+i)) out[i] = ref_pow(x[i],y[i]);
    }
}

#if !defined(__ARM_NEON) || defined(NVARRAY_COMMON_KERNELS)
// The scalar exponent has already passed the finite-range check.
static __attribute__((noinline)) void pow_scalar_exponent_nearest(
        const double *x, double y, double *out, ptrdiff_t size, ptrdiff_t step) {
    // For this exponent interval, every bounded base keeps y*log(x)
    // in [-1.74, 0.87], inside the exponential grid used below.
    const int check_range = y < -0.25 || y > 0.5;
    if (check_range) {
        for (ptrdiff_t i = 0; i < size; ++i) {
            const double a = x[i * step];
            if (bounded_pow_base(a) && try_bounded_pow_normal_exponent(a, y, out + i, 1)) continue;
            if (!try_reduced_pow_scalar(a, y, out + i)) out[i] = ref_pow(a, y);
        }
        return;
    }
    for (ptrdiff_t i = 0; i < size; ++i) {
        const double a = x[i * step];
        if (bounded_pow_base(a) && try_bounded_pow_normal_exponent(a, y, out + i, 0)) continue;
        if (!try_reduced_pow_scalar(a, y, out + i)) out[i] = ref_pow(a, y);
    }
}

#if defined(NVARRAY_RESULT_CACHE)
static __attribute__((noinline)) int pow_scalar_base_nearest(
        double x, const double *y, double *out, ptrdiff_t size, ptrdiff_t step) {
    if (!bounded_pow_base(x) || x == 1.0 || !finite_normal(y[0]) ||
        fabs(y[0]) > 2.0 || !nvarray_cache_fp_supported()) return 0;
    double hi, lo;
    if (!logarithm_parts(x, log_base, log_reciprocal, 1.0, 0, &hi, &lo, NULL)) return 0;
    for (ptrdiff_t i = 0; i < size; ++i) {
        const double b = y[i * step];
        if (finite_normal(b) && fabs(b) <= 2.0) {
            if (bounded_power_from_log(hi, lo, b, out + i, 1)) continue;
            if (try_reduced_pow_scalar(x, b, out + i)) continue;
        }
        out[i] = ref_pow(x, b);
    }
    return 1;
}
#endif

static __attribute__((noinline)) int pow_scalar_argument_nearest(
        const double *x, const double *y, double *out, ptrdiff_t size,
        ptrdiff_t xstep, ptrdiff_t ystep) {
    if (ystep == 0 && finite_normal(y[0]) && fabs(y[0]) <= 2.0) {
        pow_scalar_exponent_nearest(x, y[0], out, size, xstep);
        return 1;
    }
#if defined(NVARRAY_RESULT_CACHE)
    if (xstep == 0 && ystep != 0)
        return pow_scalar_base_nearest(x[0], y, out, size, ystep);
#endif
    return 0;
}
#endif

static __attribute__((noinline)) void pow_array_nearest(
        const double *x, const double *y, double *out, ptrdiff_t size,
        ptrdiff_t xstep, ptrdiff_t ystep) {
    for (ptrdiff_t i = 0; i < size; ++i) {
        const double a = x[i * xstep], b = y[i * ystep];
        const uint64_t mag = to_bits(b) & UINT64_C(0x7fffffffffffffff);
        const uint64_t smallest_normal = UINT64_C(0x0010000000000000);
        const uint64_t largest_exponent = UINT64_C(0x4000000000000000);  // 2.0
        if (mag - smallest_normal <= largest_exponent - smallest_normal) {
            if (bounded_pow_base(a) && try_bounded_pow_normal_exponent(a, b, out + i, 1)) continue;
            if (try_reduced_pow_scalar(a, b, out + i)) continue;
        }
        out[i] = ref_pow(a, b);
    }
}

void nvarray_reference_pow_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep) {
    int nearest = fegetround() == FE_TONEAREST;
#if !defined(__ARM_NEON) || defined(NVARRAY_COMMON_KERNELS)
    if (nearest && size >= 8 && (xstep == 0 || ystep == 0) &&
        pow_scalar_argument_nearest(x, y, out, size, xstep, ystep)) return;
#endif
    if (nearest && size > 1 && xstep == 1 && ystep == 1 &&
        !bounded_pow_base(x[0]) && !bounded_pow_base(x[1])) {
        pow_reduced_nearest(x,y,out,size);
        return;
    }
    ptrdiff_t i = 0;
#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
    if (nearest && (xstep == 0 || xstep == 1) && (ystep == 0 || ystep == 1)) {
        for (; i+1 < size; i+=2) {
            float64x2_t xp = xstep ? vld1q_f64(x+i) : vdupq_n_f64(*x);
            float64x2_t yp = ystep ? vld1q_f64(y+i) : vdupq_n_f64(*y);
            if (!pow_pair(xp,yp,out+i)) {
                double a = vgetq_lane_f64(xp,0), b = vgetq_lane_f64(yp,0);
                if (xstep == 1 && ystep == 1 && !bounded_pow_base(a) &&
                    !bounded_pow_base(vgetq_lane_f64(xp,1))) {
                    // The scalar loop avoids retrying the bounded pair
                    // when the input is outside its base range.
                    pow_reduced_nearest(x+i,y+i,out+i,size-i);
                    return;
                }
                if (!(finite_normal(a) && finite_normal(b) && try_pow(a,b,out+i))) out[i] = ref_pow(a,b);
                a = vgetq_lane_f64(xp,1); b = vgetq_lane_f64(yp,1);
                if (!(finite_normal(a) && finite_normal(b) && try_pow(a,b,out+i+1))) out[i+1] = ref_pow(a,b);
            }
        }
    }
#endif
    if (!fast_fma && nearest && i < size) {
        pow_array_nearest(x + i * xstep, y + i * ystep, out + i, size - i, xstep, ystep);
        return;
    }
    for (; i < size; ++i) {
        double a = x[i * xstep], b = y[i * ystep];
        if (!(nearest && finite_normal(a) && finite_normal(b) && try_pow(a,b,out+i)))
            out[i] = ref_pow(a,b);
    }
}

#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
// This file is compiled only with the ARM64 native candidate.
static inline float64x2_t load_coefficients(const void *record, size_t offset) {
    float64x2_t values;
    memcpy(&values, (const char *)record + offset, sizeof(values));
    return values;
}

static inline double finish_lane(int op, double x) {
    if (op == 4) return ref_exp(x);
    if (op == 6) return ref_asin(x);
    return ref_acos(x);
}

static inline int unary_pair(const double *x, double *out, ptrdiff_t step, int op) {
    float64x2_t input = step == 1 ? vld1q_f64(x) : vextq_f64(vld1q_f64(x-1),vld1q_f64(x-1),1);
    uint64x2_t bits = vreinterpretq_u64_f64(input);
    uint64x2_t mag = vandq_u64(bits,vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
    float64x2_t high, correction, eps;

    uint64_t max = op == 10 || op == 6 ? UINT64_C(0x3fee800000000000) : UINT64_C(0x3ff0000000000000);
    uint64x2_t legal = vandq_u64(vcgeq_u64(mag,vdupq_n_u64(UINT64_C(0x3f80000000000000))),
                      vcleq_u64(mag,vdupq_n_u64(max)));
    if (!(vgetq_lane_u64(legal,0)&vgetq_lane_u64(legal,1))) return 0;
    float64x2_t value = op == 6 ? vreinterpretq_f64_u64(mag) : input;
    // The bias has the grid's spacing between consecutive doubles.
    // Add it under nearest-even to obtain both the index and anchor.
    double bias = op == 4 ? 0x1.8p40 : 0x1.8p38;
    unsigned offset = op == 4 ? 24576 : op == 6 ? 0 : 15616;
    float64x2_t biased = vaddq_f64(value, vdupq_n_f64(bias));
    uint64x2_t indices = vsubq_u64(vreinterpretq_u64_f64(biased),
                                  vdupq_n_u64(to_bits(bias) - offset));
    size_t left_index = vgetq_lane_u64(indices, 0);
    size_t right_index = vgetq_lane_u64(indices, 1);
    float64x2_t anchor = vsubq_f64(biased, vdupq_n_f64(bias));
    float64x2_t r = vsubq_f64(value, anchor);
    if (op == 4) {
        float64x2_t l=load_coefficients(&exp_grid[left_index],0);
        float64x2_t u=load_coefficients(&exp_grid[right_index],0);
        high=vzip1q_f64(l,u);
        float64x2_t tail=vzip2q_f64(l,u);
        float64x2_t p = vfmaq_n_f64(vdupq_n_f64(0x1.5555555555555p-3),r,0x1.5555555555555p-5);
        p = vfmaq_f64(vdupq_n_f64(0.5),r,p);
        p = vfmaq_f64(vdupq_n_f64(1.0),r,p);
        correction=vfmaq_f64(tail,vmulq_f64(high,r),p);
        eps=vmulq_n_f64(high,0x1p-62);
    } else {
        const struct row *table=op==6 ? grid_asin : grid_acos;
        const struct row *l=&table[left_index],*u=&table[right_index];
        float64x2_t l0=load_coefficients(l,0),r0=load_coefficients(u,0);
        float64x2_t l1=load_coefficients(l,offsetof(struct row,c1)),r1=load_coefficients(u,offsetof(struct row,c1));
        float64x2_t l2=load_coefficients(l,offsetof(struct row,c3)),r2=load_coefficients(u,offsetof(struct row,c3));
        high=vzip1q_f64(l0,r0);
        float64x2_t tail=vzip2q_f64(l0,r0), c1=vzip1q_f64(l1,r1),c2=vzip2q_f64(l1,r1);
        float64x2_t c3=vzip1q_f64(l2,r2),c4=vzip2q_f64(l2,r2);
        float64x2_t p=vfmaq_f64(c3,r,c4);
        p=vfmaq_f64(c2,r,p);
        p=vfmaq_f64(c1,r,p);
        correction=vfmaq_f64(tail,r,p);
        float64x2_t bound=vdupq_n_f64(0x1p-64);
        if (op==10 || op==6) {
            uint64x2_t close=vcltq_u64(mag,vdupq_n_u64(UINT64_C(0x3feccccccccccccd)));
            bound=vbslq_f64(close,bound,vdupq_n_f64(0x1p-60));
        }
        eps = vmulq_f64(vabsq_f64(c1),bound);
    }
    float64x2_t low=vaddq_f64(high,vsubq_f64(correction,eps));
    float64x2_t upper=vaddq_f64(high,vaddq_f64(correction,eps));
    uint64x2_t match=vceqq_f64(low,upper);
    if (op==6)
        low=vreinterpretq_f64_u64(veorq_u64(vreinterpretq_u64_f64(low),veorq_u64(bits,mag)));
    vst1q_f64(out,low);
    if (!vgetq_lane_u64(match,0)) out[0]=finish_lane(op,vgetq_lane_f64(input,0));
    if (!vgetq_lane_u64(match,1)) out[1]=finish_lane(op,vgetq_lane_f64(input,1));
    return 1;
}

#endif

// Keep the scalar loop separate from the narrow SIMD loop.
static __attribute__((noinline)) void exp_scalar_nearest(
        const double *x, double *out, ptrdiff_t size, ptrdiff_t step) {
    for (ptrdiff_t i = 0; i < size; ++i) {
        double a = x[i*step];
        const uint64_t magnitude = to_bits(a) & UINT64_C(0x7fffffffffffffff);
        if (!fast_fma && exponential_grid(a, out + i, 0)) continue;
        const int accepted = magnitude <= UINT64_C(0x3ff0000000000000)
            ? fast_fma && exponential_grid(a, out + i, 0)
            : magnitude <= UINT64_C(0x4085e00000000000) && try_reduced_exp(a, out + i);
        if (!accepted) out[i] = ref_exp(a);
    }
}

// Use the existing mantissa reduction directly for broadly scaled arrays.
static __attribute__((noinline)) void logarithm_reduced_nearest(
        const double *x, double *out, ptrdiff_t size, ptrdiff_t step, int op) {
    #define REDUCED_LOG(name, base) \
        for (ptrdiff_t i = 0; i < size; ++i) { \
            double value = x[i * step]; \
            uint64_t bits = to_bits(value); \
            if (!(positive_normal_bits(bits) && try_reduced_log(bits, out + i, base))) \
                out[i] = ref_##name(value); \
        }
    switch (op) {
    case 0: REDUCED_LOG(log, NATURAL_LOG); break;
    case 1: REDUCED_LOG(log10, DECIMAL_LOG); break;
    case 2: REDUCED_LOG(log2, BINARY_LOG); break;
    }
    #undef REDUCED_LOG
}

#if defined(NVARRAY_RESULT_CACHE)
static inline int log1p_cacheable(uint64_t bits) {
    // Keep tiny results, possible domain errors, and nonfinite inputs out.
    const uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    return mag >= UINT64_C(0x3f80000000000000) &&
           mag < UINT64_C(0x7ff0000000000000) && bits < UINT64_C(0xbff0000000000000);
}

static __attribute__((noinline)) int cached_transcendental(
        const double *x, double *out, ptrdiff_t size, ptrdiff_t step, int op) {
    uint64_t mask = UINT64_MAX;
    if (op == 6 || op == 7 || op == 8 || op == 9) mask >>= 1;
    union nvarray_result_cache cache;
    if (!nvarray_cache_has_repeats(x, size, step, mask, &cache)) return 0;

    // Replace the sampled keys with an exact seed before caching results.
    const struct nvarray_cache_entry exact = {
        op <= 2 || op == 10 ? UINT64_C(0x3ff0000000000000) : 0,
        op == 4 ? 1.0 : 0.0
    };
    for (size_t i = 0; i < NVARRAY_LIBM_CACHE_SLOTS; ++i)
        cache.entries[i] = exact;

    #define CACHED_LOG(name, eligible) \
        for (ptrdiff_t i = 0; i < size; ++i) { \
            double value = x[i * step]; \
            uint64_t bits = to_bits(value); \
            struct nvarray_cache_entry *entry = cache.entries + nvarray_libm_cache_index(bits); \
            if (entry->bits == bits) { \
                out[i] = entry->result; \
            } else { \
                if (!try_##name(value, out + i)) out[i] = ref_##name(value); \
                if (eligible(bits)) *entry = (struct nvarray_cache_entry){bits, out[i]}; \
            } \
        }
    #define CACHED_FAST(name, odd) \
        for (ptrdiff_t i = 0; i < size; ++i) { \
            const double value = x[i * step]; \
            const uint64_t bits = to_bits(value); \
            const uint64_t key = odd ? bits & UINT64_C(0x7fffffffffffffff) : bits; \
            const uint64_t sign = bits ^ key; \
            struct nvarray_cache_entry *entry = cache.entries + nvarray_libm_cache_index(key); \
            if (entry->bits == key) { \
                out[i] = to_double(to_bits(entry->result) ^ sign); \
            } else if (try_##name(value, out + i)) { \
                *entry = (struct nvarray_cache_entry){key, to_double(to_bits(out[i]) ^ sign)}; \
            } else { \
                out[i] = ref_##name(value); \
            } \
        }
    switch (op) {
    case 0: CACHED_LOG(log, positive_normal_bits); break;
    case 1: CACHED_LOG(log10, positive_normal_bits); break;
    case 2: CACHED_LOG(log2, positive_normal_bits); break;
    case 3: CACHED_LOG(log1p, log1p_cacheable); break;
    case 4: CACHED_FAST(exp, 0); break;
    case 5: CACHED_FAST(expm1, 0); break;
    case 6: CACHED_FAST(asin, 1); break;
    case 7: CACHED_FAST(asinh, 1); break;
    case 8: CACHED_FAST(atan, 1); break;
    case 9: CACHED_FAST(sinh, 1); break;
    case 10: CACHED_FAST(acos, 0); break;
    }
    #undef CACHED_FAST
    #undef CACHED_LOG
    return 1;
}
#endif

#define NEAREST_LOG_LOOP(name) \
    static __attribute__((noinline)) void nearest_##name( \
            const double *x, double *out, ptrdiff_t size, ptrdiff_t step) { \
        for (ptrdiff_t i = 0; i < size; ++i) { \
            const double value = x[i * step]; \
            if (!try_##name(value, out + i)) out[i] = ref_##name(value); \
        } \
    }

NEAREST_LOG_LOOP(log)
NEAREST_LOG_LOOP(log10)
NEAREST_LOG_LOOP(log2)
NEAREST_LOG_LOOP(log1p)
#undef NEAREST_LOG_LOOP

#if defined(NVARRAY_PACKED_GRID)
// Use the scalar grid's unfused polynomial and error bound in both lanes.
// The returned mask identifies values that need the scalar fallback.
static inline unsigned direct_grid_pair(grid_doubles x, double *out, const struct row *table,
                                       double scale, double inv, unsigned offset, int odd,
                                       double maximum, double base_eps) {
    const uint64_t abs_mask = UINT64_C(0x7fffffffffffffff);
    const grid_bits bits = encode_pair(x);
    const grid_bits mag = bits & abs_mask;
    const uint64_t minimum = UINT64_C(0x3f80000000000000);
    const uint64_t span = to_bits(maximum) - minimum;
    if (mag[0] - minimum > span || mag[1] - minimum > span) return 3;

    const grid_doubles angle = odd ? decode_pair(mag) : x;
    const double bias = 0x1.8p52 * inv;
    const grid_doubles biased = angle + bias;
    const grid_doubles residual = angle - (biased - bias);
    const grid_bits key = encode_pair(biased);
    const uint64_t origin = to_bits(bias) - offset;
    const struct row *a = &table[key[0] - origin], *b = &table[key[1] - origin];
    const grid_doubles c1 = {a->c1, b->c1}, c2 = {a->c2, b->c2};
    const grid_doubles c3 = {a->c3, b->c3}, c4 = {a->c4, b->c4};
    const grid_doubles high = {a->high, b->high}, tail = {a->tail, b->tail};
    const grid_doubles q = c2 + residual * (c3 + residual * c4);
    const grid_doubles correction = residual * c1 + (tail + (residual * residual) * q);

    grid_doubles eps = {base_eps, base_eps};
    if (scale == 16384.0) {
        if (mag[0] < to_bits(0.9)) eps[0] = 0x1p-64;
        if (mag[1] < to_bits(0.9)) eps[1] = 0x1p-64;
    }
    if (table == grid_atan_fine)
        eps += decode_pair(encode_pair(residual) & abs_mask) * 0x1p-50 + 0x1p-102;
    else
        eps += inv * 0x1p-51;
    const grid_doubles error = decode_pair(encode_pair(c1) & abs_mask) * eps;
    const grid_bits lower = encode_pair(high + (correction - error));
    const grid_bits upper = encode_pair(high + (correction + error));
    const grid_bits output = odd ? lower ^ (bits ^ mag) : lower;
    memcpy(out, &output, sizeof(output));
    return (lower[0] != upper[0]) | ((lower[1] != upper[1]) << 1);
}

#define DIRECT_PAIR_LOOP(name, table, scale, inv, offset, odd, maximum, eps) \
    static __attribute__((noinline)) void nearest_pair_##name( \
            const double *x, double *out, ptrdiff_t size, ptrdiff_t step) { \
        ptrdiff_t i = 0; \
        for (; i + 1 < size; i += 2) { \
            const grid_doubles input = {x[i * step], x[(i + 1) * step]}; \
            unsigned mask = direct_grid_pair(input, out + i, table, scale, inv, offset, odd, maximum, eps); \
            if ((mask & 1) && !try_##name(input[0], out + i)) out[i] = ref_##name(input[0]); \
            if ((mask & 2) && !try_##name(input[1], out + i + 1)) out[i + 1] = ref_##name(input[1]); \
        } \
        if (i < size && !try_##name(x[i * step], out + i)) out[i] = ref_##name(x[i * step]); \
    }

DIRECT_PAIR_LOOP(asin, grid_asin, 16384.0, 0x1p-14, 0, 1, 0.953125, 0x1p-60)
DIRECT_PAIR_LOOP(acos, grid_acos, 16384.0, 0x1p-14, 15616, 0, 0.953125, 0x1p-60)
DIRECT_PAIR_LOOP(atan, grid_atan_fine, 8192.0, 0x1p-13, 0, 1, 1.0, 0x1p-64)
DIRECT_PAIR_LOOP(sinh, grid_sinh, 4096.0, 0x1p-12, 0, 1, 1.0, 0x1p-62)
DIRECT_PAIR_LOOP(asinh, grid_asinh, 4096.0, 0x1p-12, 0, 1, 1.0, 0x1p-62)
#undef DIRECT_PAIR_LOOP
#endif

// Keep the wider reduction and reference fallback out of the narrow loop.
static __attribute__((noinline)) double finish_log1p(double x) {
    double result;
    if (outside_log1p_grid(to_bits(x)) && try_log1p(x, &result)) return result;
    return ref_log1p(x);
}

static __attribute__((noinline)) void nearest_log1p_narrow(
        const double *x, double *out, ptrdiff_t size, ptrdiff_t step) {
    for (ptrdiff_t i = 0; i < size; ++i) {
        const double value = x[i * step];
        if (!logarithm_grid(value, out + i, log_base, log_reciprocal, 1.0, 1))
            out[i] = finish_log1p(value);
    }
}

void nvarray_reference_unary_apply(const double *x, double *out, ptrdiff_t size,
                                  ptrdiff_t step, int op) {
    int nearest = fegetround() == FE_TONEAREST;
#if defined(NVARRAY_RESULT_CACHE)
    if (nearest && (unsigned)op <= 10 && cached_transcendental(x, out, size, step, op)) return;
#endif
    if (nearest && (unsigned)op <= 2 && size >= 32) {
        const uint64_t first = to_bits(x[0]);
        const uint64_t last = to_bits(x[(size - 1) * step]);
        if (positive_normal_bits(first) && positive_normal_bits(last) &&
            !in_logarithm_grid(first) && !in_logarithm_grid(last)) {
            logarithm_reduced_nearest(x, out, size, step, op);
            return;
        }
    }
    if (nearest) {
        switch (op) {
        case 0: nearest_log(x, out, size, step); return;
        case 1: nearest_log10(x, out, size, step); return;
        case 2: nearest_log2(x, out, size, step); return;
        case 3:
            // Sample the range to choose a loop. Each lane still checks its own input.
            if (size > 0 &&
                (outside_log1p_grid(to_bits(x[0])) ||
                 outside_log1p_grid(to_bits(x[(size / 2) * step])) ||
                 outside_log1p_grid(to_bits(x[(size - 1) * step])))) {
                nearest_log1p(x, out, size, step);
            } else {
                nearest_log1p_narrow(x, out, size, step);
            }
            return;
        }
    }
#if defined(NVARRAY_PACKED_GRID)
    if (nearest && (unsigned)op - 6u <= 4u && size >= 16 &&
        (step == 1 || step == -1) && nvarray_cache_fp_supported()) {
        switch (op) {
        case 6: nearest_pair_asin(x, out, size, step); return;
        case 7: nearest_pair_asinh(x, out, size, step); return;
        case 8: nearest_pair_atan(x, out, size, step); return;
        case 9: nearest_pair_sinh(x, out, size, step); return;
        case 10: nearest_pair_acos(x, out, size, step); return;
        }
    }
#endif
    if (!fast_fma && nearest && op == 4) {
        exp_scalar_nearest(x, out, size, step);
        return;
    }
    if (nearest && op == 4 && size > 1) {
        const uint64_t first = to_bits(x[0]) & UINT64_C(0x7fffffffffffffff);
        const uint64_t second = to_bits(x[step]) & UINT64_C(0x7fffffffffffffff);
        if (first > UINT64_C(0x3ff0000000000000) &&
            second > UINT64_C(0x3ff0000000000000)) {
            exp_scalar_nearest(x,out,size,step);
            return;
        }
    }
#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
    if (nearest && (step == 1 || step == -1)) {
        #define PAIRED_CASE(code, name) \
            case code: { \
                ptrdiff_t i = 0; \
                for (; i+1<size; i+=2) { \
                    if (!unary_pair(x+i*step,out+i,step,code)) { \
                        if (!try_##name(x[i*step],out+i)) out[i]=ref_##name(x[i*step]); \
                        if (!try_##name(x[(i+1)*step],out+i+1)) out[i+1]=ref_##name(x[(i+1)*step]); \
                    } \
                } \
                if (i<size && !try_##name(x[i*step],out+i)) out[i]=ref_##name(x[i*step]); \
                return; \
            }
        switch (op) {
            PAIRED_CASE(4,exp)
            PAIRED_CASE(6,asin)
            PAIRED_CASE(10,acos)
        }
        #undef PAIRED_CASE
    }
#endif
    switch (op) {
    case 0:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            out[i] = ref_log(a);
        }
        break;
    case 1:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            out[i] = ref_log10(a);
        }
        break;
    case 2:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            out[i] = ref_log2(a);
        }
        break;
    case 3:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            out[i] = ref_log1p(a);
        }
        break;
    case 4:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_exp(a,out+i))) out[i] = ref_exp(a);
        }
        break;
    case 5:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_expm1(a,out+i))) out[i] = ref_expm1(a);
        }
        break;
    case 6:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_asin(a,out+i))) out[i] = ref_asin(a);
        }
        break;
    case 7:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_asinh(a,out+i))) out[i] = ref_asinh(a);
        }
        break;
    case 8:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_atan(a,out+i))) out[i] = ref_atan(a);
        }
        break;
    case 9:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_sinh(a,out+i))) out[i] = ref_sinh(a);
        }
        break;
    case 10:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_acos(a,out+i))) out[i] = ref_acos(a);
        }
        break;
    }
}

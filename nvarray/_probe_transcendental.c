#include "_probe_transcendental.h"
#include <math.h>
#include <stdint.h>
#include <string.h>

static inline double ref_pow(double x, double y);
#include "_bounded_transcendental.inc"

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

void nvarray_reference_atan2_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep) {
    int nearest = fegetround() == FE_TONEAREST;
    ptrdiff_t i = 0;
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

void nvarray_reference_pow_apply(const double *x, const double *y, double *out,
                                  ptrdiff_t size, ptrdiff_t xstep, ptrdiff_t ystep) {
    int nearest = fegetround() == FE_TONEAREST;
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
    if (op == 2) return ref_log2(x);
    if (op == 4) return ref_exp(x);
    if (op == 6) return ref_asin(x);
    return ref_acos(x);
}

static inline int unary_pair(const double *x, double *out, ptrdiff_t step, int op) {
    float64x2_t input = step == 1 ? vld1q_f64(x) : vextq_f64(vld1q_f64(x-1),vld1q_f64(x-1),1);
    uint64x2_t bits = vreinterpretq_u64_f64(input);
    uint64x2_t mag = vandq_u64(bits,vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
    uint64x2_t legal;
    float64x2_t high, correction, eps;

    if (op == 2) {
        legal = vandq_u64(vcgeq_u64(bits,vdupq_n_u64(UINT64_C(0x3fa0000000000000))),
                          vcltq_u64(bits,vdupq_n_u64(UINT64_C(0x4010000000000000))));
        const uint64x2_t fraction = vdupq_n_u64(UINT64_C(0xfffffffffffff));
        legal = vbicq_u64(legal,vceqq_u64(vandq_u64(bits,fraction),vdupq_n_u64(0)));
        if (!(vgetq_lane_u64(legal,0)&vgetq_lane_u64(legal,1))) return 0;
        uint64x2_t e = vsubq_u64(vshrq_n_u64(bits,52),vdupq_n_u64(1018));
        uint64x2_t f = vandq_u64(bits,fraction);
        uint64x2_t k = vshrq_n_u64(vaddq_u64(f,vdupq_n_u64(UINT64_C(1)<<39)),40);
        uint64x2_t one = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
        float64x2_t m = vreinterpretq_f64_u64(vorrq_u64(one,f));
        float64x2_t a = vreinterpretq_f64_u64(vaddq_u64(one,vshlq_n_u64(k,40)));
        size_t k0 = vgetq_lane_u64(k,0), k1=vgetq_lane_u64(k,1);
        const struct log_base *l=&log2_base[vgetq_lane_u64(e,0)][k0];
        const struct log_base *r=&log2_base[vgetq_lane_u64(e,1)][k1];
        float64x2_t left = load_coefficients(l,0), right = load_coefficients(r,0);
        high = vzip1q_f64(left,right);
        float64x2_t tail = vzip2q_f64(left,right);
        float64x2_t recip = gather_pair(log2_reciprocal[k0],log2_reciprocal[k1]);
        float64x2_t d = vmulq_f64(vsubq_f64(m,a),recip);
        float64x2_t scaled = vmulq_n_f64(d,0x1.62e42fefa39efp-1);
        float64x2_t p = vfmaq_n_f64(vdupq_n_f64(0x1.5555555555555p-2),scaled,-0.25);
        p = vfmaq_f64(vdupq_n_f64(-0.5),scaled,p);
        p = vfmaq_f64(vdupq_n_f64(1.0),scaled,p);
        correction = vfmaq_f64(tail,d,p);
        eps = vmulq_n_f64(recip,0x1p-61);
    } else {
        uint64_t max = op == 10 || op == 6 ? UINT64_C(0x3fee800000000000) : UINT64_C(0x3ff0000000000000);
        legal = vandq_u64(vcgeq_u64(mag,vdupq_n_u64(UINT64_C(0x3f80000000000000))),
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

// Keep the wide scalar loop separate from the narrow SIMD loop.
static __attribute__((noinline)) void exp_scalar_nearest(
        const double *x, double *out, ptrdiff_t size, ptrdiff_t step) {
    for (ptrdiff_t i = 0; i < size; ++i) {
        double a = x[i*step];
        const uint64_t magnitude = to_bits(a) & UINT64_C(0x7fffffffffffffff);
        const int accepted = magnitude <= UINT64_C(0x3ff0000000000000)
            ? exponential_grid(a,out+i,0)
            : magnitude <= UINT64_C(0x4085e00000000000) && try_reduced_exp(a,out+i);
        if (!accepted) out[i] = ref_exp(a);
    }
}

void nvarray_reference_unary_apply(const double *x, double *out, ptrdiff_t size,
                                  ptrdiff_t step, int op) {
    int nearest = fegetround() == FE_TONEAREST;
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
        #if defined(_WIN32)
            PAIRED_CASE(2,log2)
        #endif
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
            if (!(nearest && try_log(a,out+i))) out[i] = ref_log(a);
        }
        break;
    case 1:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_log10(a,out+i))) out[i] = ref_log10(a);
        }
        break;
    case 2:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_log2(a,out+i))) out[i] = ref_log2(a);
        }
        break;
    case 3:
        for (ptrdiff_t i = 0; i < size; ++i) {
            double a = x[i * step];
            if (!(nearest && try_log1p(a,out+i))) out[i] = ref_log1p(a);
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

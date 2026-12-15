#include <fenv.h>
#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "_probe_trig.h"
#include "_probe_transcendental.h"

int nvarray_probe_trig_common_kernels(void) {
#ifdef NVARRAY_COMMON_KERNELS
    return 1;
#else
    return 0;
#endif
}

double cr_sin(double);
double cr_cos(double);
double cr_tan(double);

struct sc_entry { double sine, sine_low, cosine; };
struct tan_entry { double high, low, sec2; };

#include "_probe_trig_data.h"

static inline uint64_t encode(double value) {
    uint64_t bits;
    memcpy(&bits, &value, sizeof(bits));
    return bits;
}

static inline double decode(uint64_t bits) {
    double value;
    memcpy(&value, &bits, sizeof(value));
    return value;
}

static inline double flip_sign(double value, uint64_t flip) {
    return decode(encode(value) ^ flip);
}


// Use the fused formulas on targets with a fast binary64 FMA. Some
// AArch64 toolchains only advertise it through the architecture macro.
#if defined(FP_FAST_FMA) || defined(__FP_FAST_FMA) || defined(__aarch64__)
#define TRIG_FAST_FMA 1
#else
#define TRIG_FAST_FMA 0
#endif

#define TRIG_MIN UINT64_C(0x3f20000000000000)  // 2^-13
#define TRIG_MAX UINT64_C(0x40c0000000000000)  // 8192

static inline unsigned grid_index(double angle, double *k) {
    double scaled = angle * 0x1.45f306dc9c883p+12;
#if TRIG_FAST_FMA && (defined(__aarch64__) || defined(__SSE4_1__))
    *k = __builtin_roundeven(scaled);
    return (unsigned)*k;
#else
    // At 2^52 each increment of the significand is one. In nearest-even
    // mode the low bits hold the rounded grid index, which is below 2^26.
    double biased = scaled + 0x1p52;
    *k = biased - 0x1p52;
    return (unsigned)(uint32_t)encode(biased);
#endif
}

static inline double grid_residual(double angle, double k) {
#if TRIG_FAST_FMA
    return fma(k, -0x1.921fb54442d18p-13, angle) - k * 0x1.1a62633145c07p-67;
#else
    // The leading part of pi/16384 has 27 significant bits, so k times
    // that part is exact. The first subtraction is exact by Sterbenz's
    // lemma. The tail product and final subtraction cost less than 2^-66
    // of absolute error in total, including rounding the step constant.
    return (angle - k * 0x1.921fb54000000p-13) - k * 0x1.10b4611a62633p-43;
#endif
}

static inline unsigned fold_grid(unsigned index) {
    unsigned rest = index & 8191;
    return index & 8192 ? 8192 - rest : rest;
}

static inline double sincos_correction(double r, double high, double low, double cross) {
    double r2 = r * r;
#if TRIG_FAST_FMA
    double sine_r = fma(r * r2, -0x1.5555555555555p-3, r);
    double cos_delta = r2 * fma(r2, 0x1.5555555555555p-5, -0.5);
    return fma(cross, sine_r, fma(high, cos_delta, low));
#else
    // The separate cross product adds at most 2^-67 of error, and
    // rounding the smaller terms adds less than 2^-77. The original
    // 2^-63 enclosure covers these errors.
    double sine_r = r + (r * r2) * -0x1.5555555555555p-3;
    double cos_delta = r2 * (r2 * 0x1.5555555555555p-5 - 0.5);
    return cross * sine_r + (high * cos_delta + low);
#endif
}

static inline double tangent_correction(double r, double high, double low, double sec2) {
#if TRIG_FAST_FMA
    double u = fma(r * (r * r), 0x1.5555555555555p-2, r);
#else
    double u = r + (r * (r * r)) * 0x1.5555555555555p-2;
#endif
    return u * sec2 / (1.0 - high * u) + low;
}

static inline int try_sincos(double x, double *out, int cosine) {
    uint64_t bits = encode(x);
    uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    if (mag < TRIG_MIN || mag > TRIG_MAX)
        return 0;
    double angle = fabs(x);
    double k;
    unsigned index = grid_index(angle, &k) + (cosine ? 8192 : 0);
    const struct sc_entry *anchor = &sc_14[fold_grid(index)];
    double r = grid_residual(angle, k);
    double cross = flip_sign(anchor->cosine, (uint64_t)(index & 8192) << 50);
    double high = anchor->sine;
    double corr = sincos_correction(r, high, anchor->sine_low, cross);
    double lower = high + (corr - 0x1p-63);
    double upper = high + (corr + 0x1p-63);
    if (lower != upper) return 0;
    uint64_t sign = (uint64_t)(index & 16384) << 49;
    *out = flip_sign(lower, sign ^ (cosine ? 0 : bits ^ mag));
    return 1;
}

static inline int try_tangent(double x, double *out) {
    uint64_t bits = encode(x);
    uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    if (mag < TRIG_MIN || mag > TRIG_MAX)
        return 0;
    double angle = fabs(x);
    double k;
    unsigned index = grid_index(angle, &k);
    unsigned folded = fold_grid(index);
    if (folded >= 7544) return 0;
    const struct tan_entry *anchor = &tan_14[folded];
    uint64_t sign = (uint64_t)(index & 8192) << 50;
    double r = flip_sign(grid_residual(angle, k), sign);
    double high = anchor->high;
    double corr = tangent_correction(r, high, anchor->low, anchor->sec2);
    double eps = anchor->sec2 * 0x1p-63;
    double lower = high + (corr - eps);
    double upper = high + (corr + eps);
    if (lower != upper) return 0;
    *out = flip_sign(lower, sign ^ bits ^ mag);
    return 1;
}


static inline double trig_value(double x, int op, int nearest) {
    double value;
    if (nearest && (op == 3 ? try_tangent(x, &value) : try_sincos(x, &value, op == 2)))
        return value;
    uint64_t magnitude = encode(x) & UINT64_C(0x7fffffffffffffff);
    // Preserve the existing platform policy for signed zeros, subnormals, NaNs and infinity.
    if (magnitude < UINT64_C(0x0010000000000000) ||
        magnitude >= UINT64_C(0x7ff0000000000000)) {
        return op == 1 ? sin(x) : op == 2 ? cos(x) : tan(x);
    }
    return op == 1 ? cr_sin(x) : op == 2 ? cr_cos(x) : cr_tan(x);
}

int nvarray_probe_trig_nearest(void) {
    return fegetround() == FE_TONEAREST;
}

double nvarray_probe_trig_value(double x, int op, int nearest) {
    return trig_value(x, op, nearest);
}

#if (!TRIG_FAST_FMA && !defined(__clang__)) || \
    (defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS))
struct quartic_entry { double t, low, g1, g2, g3, g4; };
#include "_probe_quartic_data.h"
#endif

#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
#include <arm_neon.h>

static inline float64x2_t load_pair(const double *a, const double *b) {
    float64x2_t pair = vdupq_n_f64(*a);
    return vsetq_lane_f64(*b, pair, 1);
}

static inline int trig_pair(const double *source, double *target, ptrdiff_t step, int op) {
    float64x2_t input = step == 1 ? vld1q_f64(source) : vextq_f64(vld1q_f64(source - 1), vld1q_f64(source - 1), 1);
    uint64x2_t raw = vreinterpretq_u64_f64(input);
    uint64x2_t magnitudes = vandq_u64(raw, vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
    uint64x2_t outside = vorrq_u64(
        vcltq_u64(magnitudes, vdupq_n_u64(UINT64_C(0x3f80000000000000))),
        vcgtq_u64(magnitudes, vdupq_n_u64(UINT64_C(0x3ff0000000000000))));
    if ((vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) != 0)
        return 0;

    float64x2_t angle = vreinterpretq_f64_u64(magnitudes);
    float64x2_t k = vrndnq_f64(vmulq_n_f64(angle, 0x1.45f306dc9c883p+12));
    uint64x2_t indexes = vcvtq_u64_f64(k);
    size_t left = vgetq_lane_u64(indexes, 0), right = vgetq_lane_u64(indexes, 1);
    float64x2_t r = vaddq_f64(vfmaq_n_f64(angle, k, -0x1.921fb54442d18p-13),
                             vmulq_n_f64(k, -0x1.1a62633145c07p-67));
    float64x2_t r2 = vmulq_f64(r, r);
    float64x2_t high, correction, eps;
        if (op == 2) {
            left = 8192 - left;
            right = 8192 - right;
        }
        const struct sc_entry *a = &sc_14[left], *b = &sc_14[right];
        float64x2_t al = vld1q_f64(&a->sine), bl = vld1q_f64(&b->sine);
        high = vzip1q_f64(al, bl);
        float64x2_t lo = vzip2q_f64(al, bl);
        float64x2_t cross = load_pair(&a->cosine, &b->cosine);
        if (op == 2) cross = vnegq_f64(cross);
        float64x2_t sine_r = vfmaq_n_f64(r, vmulq_f64(r, r2), -0x1.5555555555555p-3);
        float64x2_t cos_delta = vmulq_f64(r2, vfmaq_n_f64(vdupq_n_f64(-0.5), r2, 0x1.5555555555555p-5));
        correction = vfmaq_f64(vfmaq_f64(lo, high, cos_delta), cross, sine_r);
        eps = vdupq_n_f64(0x1p-63);
    float64x2_t lower = vaddq_f64(high, vsubq_f64(correction, eps));
    float64x2_t upper = vaddq_f64(high, vaddq_f64(correction, eps));
    uint64x2_t equal = vceqq_f64(lower, upper);
    if (op != 2)
        lower = vreinterpretq_f64_u64(veorq_u64(vreinterpretq_u64_f64(lower),
                                              veorq_u64(raw, magnitudes)));
    vst1q_f64(target, lower);
    if (vgetq_lane_u64(equal, 0) == 0)
        target[0] = op == 1 ? cr_sin(vgetq_lane_f64(input, 0))
                   : op == 2 ? cr_cos(vgetq_lane_f64(input, 0)) : cr_tan(vgetq_lane_f64(input, 0));
    if (vgetq_lane_u64(equal, 1) == 0)
        target[1] = op == 1 ? cr_sin(vgetq_lane_f64(input, 1))
                   : op == 2 ? cr_cos(vgetq_lane_f64(input, 1)) : cr_tan(vgetq_lane_f64(input, 1));
    return 1;
}



static inline int tangent_quartic_pair(const double *source, double *target, ptrdiff_t step) {
    float64x2_t input = step == 1 ? vld1q_f64(source) : vextq_f64(vld1q_f64(source - 1), vld1q_f64(source - 1), 1);
    uint64x2_t raw = vreinterpretq_u64_f64(input);
    uint64x2_t magnitudes = vandq_u64(raw, vdupq_n_u64(UINT64_C(0x7fffffffffffffff)));
    uint64x2_t outside = vorrq_u64(
        vcltq_u64(magnitudes, vdupq_n_u64(UINT64_C(0x3f80000000000000))),
        vcgtq_u64(magnitudes, vdupq_n_u64(UINT64_C(0x3fec000000000000))));
    if ((vgetq_lane_u64(outside, 0) | vgetq_lane_u64(outside, 1)) != 0)
        return 0;

    float64x2_t angle = vreinterpretq_f64_u64(magnitudes);
    float64x2_t k = vrndnq_f64(vmulq_n_f64(angle, 0x1.45f306dc9c883p+12));
    uint64x2_t indexes = vcvtq_u64_f64(k);
    size_t left = vgetq_lane_u64(indexes, 0), right = vgetq_lane_u64(indexes, 1);
    float64x2_t r = vaddq_f64(vfmaq_n_f64(angle, k, -0x1.921fb54442d18p-13),
                             vmulq_n_f64(k, -0x1.1a62633145c07p-67));
    float64x2_t high, correction, eps;
        const struct quartic_entry *a = &tan_quartic[left], *b = &tan_quartic[right];
        float64x2_t apair = vld1q_f64(&a->t), bpair = vld1q_f64(&b->t);
        high = vzip1q_f64(apair, bpair);
        float64x2_t low = vzip2q_f64(apair, bpair);
        float64x2_t a12 = vld1q_f64(&a->g1), b12 = vld1q_f64(&b->g1);
        float64x2_t a34 = vld1q_f64(&a->g3), b34 = vld1q_f64(&b->g3);
        float64x2_t g1 = vzip1q_f64(a12, b12), g2 = vzip2q_f64(a12, b12);
        float64x2_t g3 = vzip1q_f64(a34, b34), g4 = vzip2q_f64(a34, b34);
        float64x2_t poly = vfmaq_f64(g3, r, g4);
        poly = vfmaq_f64(g2, r, poly);
        poly = vfmaq_f64(g1, r, poly);
        correction = vfmaq_f64(low, r, poly);
        eps = vmulq_n_f64(g1, 0x1p-63);
    float64x2_t lower = vaddq_f64(high, vsubq_f64(correction, eps));
    float64x2_t upper = vaddq_f64(high, vaddq_f64(correction, eps));
    uint64x2_t equal = vceqq_f64(lower, upper);
    lower = vreinterpretq_f64_u64(veorq_u64(vreinterpretq_u64_f64(lower),
                                              veorq_u64(raw, magnitudes)));
    vst1q_f64(target, lower);
    if (vgetq_lane_u64(equal, 0) == 0)
        target[0] = cr_tan(vgetq_lane_f64(input, 0));
    if (vgetq_lane_u64(equal, 1) == 0)
        target[1] = cr_tan(vgetq_lane_f64(input, 1));
    return 1;
}


#endif

#if !TRIG_FAST_FMA
#if defined(__clang__)
// Keep the range reduction, polynomial and interval test together in pairs.
#define TRIG_BLOCK_SIZE 16

typedef double double_pair __attribute__((vector_size(16)));
typedef uint64_t bits_pair __attribute__((vector_size(16)));

static inline double_pair read_pair(const double *values) {
    double_pair pair;
    memcpy(&pair, values, sizeof(pair));
    return pair;
}

static inline bits_pair pair_bits(double_pair pair) {
    bits_pair result;
    memcpy(&result, &pair, sizeof(result));
    return result;
}

static inline double_pair pair_values(bits_pair pair) {
    double_pair result;
    memcpy(&result, &pair, sizeof(result));
    return result;
}

static inline bits_pair read_pair_bits(const uint64_t *values) {
    bits_pair pair;
    memcpy(&pair, values, sizeof(pair));
    return pair;
}
static inline int trig_direct_pair(const double *source, double *target,
                                   ptrdiff_t step, int op) {
    double_pair x = step == 1 ? read_pair(source) : (double_pair){source[0], source[-1]};
    bits_pair raw = pair_bits(x);
    bits_pair mag = raw & UINT64_C(0x7fffffffffffffff);
    if (mag[0] - TRIG_MIN >= TRIG_MAX - TRIG_MIN || mag[1] - TRIG_MIN >= TRIG_MAX - TRIG_MIN)
        return 0;
    double_pair angle = pair_values(mag);
    double_pair biased = angle * 0x1.45f306dc9c883p+12 + 0x1p52;
    double_pair k = biased - 0x1p52;
    bits_pair indices = pair_bits(biased);
    unsigned a = (uint32_t)indices[0] + (op == 2 ? 8192 : 0);
    unsigned b = (uint32_t)indices[1] + (op == 2 ? 8192 : 0);
    unsigned i = fold_grid(a), j = fold_grid(b);
    bits_pair reflection = {(uint64_t)(a & 8192) << 50, (uint64_t)(b & 8192) << 50};
    bits_pair input_sign = raw ^ mag;
    double_pair r = (angle - k * 0x1.921fb54000000p-13) - k * 0x1.10b4611a62633p-43;
    double_pair high, corr, eps;
    bits_pair sign;
    if (op == 3) {
        if (i >= 7544 || j >= 7544) return 0;
        const struct tan_entry *left = &tan_14[i], *right = &tan_14[j];
        high = (double_pair){left->high, right->high};
        double_pair low = {left->low, right->low}, slope = {left->sec2, right->sec2};
        r = pair_values(pair_bits(r) ^ reflection);
        double_pair u = r + (r * (r * r)) * 0x1.5555555555555p-2;
        corr = u * slope / ((double_pair){1.0, 1.0} - high * u) + low;
        eps = slope * 0x1p-63;
        sign = input_sign ^ reflection;
    } else {
        const struct sc_entry *left = &sc_14[i], *right = &sc_14[j];
        high = (double_pair){left->sine, right->sine};
        double_pair low = {left->sine_low, right->sine_low};
        double_pair slope = {left->cosine, right->cosine};
        slope = pair_values(pair_bits(slope) ^ reflection);
        double_pair r2 = r * r;
        double_pair sine_r = r + (r * r2) * -0x1.5555555555555p-3;
        double_pair cos_delta = r2 * (r2 * 0x1.5555555555555p-5 - 0.5);
        corr = slope * sine_r + (high * cos_delta + low);
        eps = (double_pair){0x1p-63, 0x1p-63};
        sign = (bits_pair){(uint64_t)(a & 16384) << 49, (uint64_t)(b & 16384) << 49};
        if (op != 2) sign ^= input_sign;
    }
    const bits_pair lower = pair_bits(high + (corr - eps));
    const bits_pair upper = pair_bits(high + (corr + eps));
    const bits_pair output = lower ^ sign;
    memcpy(target, &output, sizeof(output));
    if (lower[0] != upper[0])
        target[0] = op == 1 ? cr_sin(x[0]) : op == 2 ? cr_cos(x[0]) : cr_tan(x[0]);
    if (lower[1] != upper[1])
        target[1] = op == 1 ? cr_sin(x[1]) : op == 2 ? cr_cos(x[1]) : cr_tan(x[1]);
    return 1;
}

static inline void trig_bulk(const double *source, double *target, ptrdiff_t size,
                             ptrdiff_t step, int op) {
    ptrdiff_t i = 0;
    for (; size - i >= 2; i += 2) {
        if (!trig_direct_pair(source + i * step, target + i, step, op)) {
            target[i] = trig_value(source[i * step], op, 1);
            target[i + 1] = trig_value(source[(i + 1) * step], op, 1);
        }
    }
    for (; i < size; ++i)
        target[i] = trig_value(source[i * step], op, 1);
}

#else

#define TRIG_BLOCK_SIZE 8

static inline void trig_quartic_block(const double *angle, const double *k,
                                         const unsigned *index, const uint64_t *raw,
                                         double *target) {
    double high[TRIG_BLOCK_SIZE], low[TRIG_BLOCK_SIZE], g1[TRIG_BLOCK_SIZE];
    double g2[TRIG_BLOCK_SIZE], g3[TRIG_BLOCK_SIZE], g4[TRIG_BLOCK_SIZE];
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
        const struct quartic_entry *q = &tan_quartic[index[i]];
        high[i] = q->t;
        low[i] = q->low;
        g1[i] = q->g1;
        g2[i] = q->g2;
        g3[i] = q->g3;
        g4[i] = q->g4;
    }
    uint64_t lo[TRIG_BLOCK_SIZE], hi[TRIG_BLOCK_SIZE];
    uint64_t failed = 0;
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
        const double delta = grid_residual(angle[i], k[i]);
        const double p = g1[i] + delta * (g2[i] + delta * (g3[i] + delta * g4[i]));
        const double corr = delta * p + low[i];
        const double eps = g1[i] * 0x1.8p-63;
        lo[i] = encode(high[i] + (corr - eps));
        hi[i] = encode(high[i] + (corr + eps));
        failed |= lo[i] ^ hi[i];
    }
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i)
        target[i] = decode(lo[i] ^ (raw[i] & (UINT64_C(1) << 63)));
    if (failed) {
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
            if (lo[i] != hi[i]) target[i] = cr_tan(decode(raw[i]));
        }
    }
}

static inline int trig_block(const double *source, double *target, ptrdiff_t step, int op, int prefer_small) {
    uint64_t raw[TRIG_BLOCK_SIZE], mag[TRIG_BLOCK_SIZE];
    unsigned outside = 0;
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
        raw[i] = encode(source[i * step]);
        mag[i] = raw[i] & UINT64_C(0x7fffffffffffffff);
        // A high-word check suffices for the block's half-open range.
        outside |= ((uint32_t)(mag[i] >> 32) - (uint32_t)(TRIG_MIN >> 32)) >=
                   (uint32_t)((TRIG_MAX - TRIG_MIN) >> 32);
    }
    if (outside) return 0;

    double angle[TRIG_BLOCK_SIZE], k[TRIG_BLOCK_SIZE];
    unsigned index[TRIG_BLOCK_SIZE];
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
        angle[i] = decode(mag[i]);
        index[i] = grid_index(angle[i], k + i) + (op == 2 ? 8192 : 0);
    }

    if (prefer_small && op == 3) {
        unsigned wide = 0;
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i)
            wide |= mag[i] > UINT64_C(0x3fec000000000000);
        if (!wide) {
            trig_quartic_block(angle, k, index, raw, target);
            return 1;
        }
    }

    // Keep the scalar table loads separate so the compiler can vectorize
    // range reduction, reconstruction and the interval check.
    double high[TRIG_BLOCK_SIZE], low[TRIG_BLOCK_SIZE], slope[TRIG_BLOCK_SIZE];
    uint64_t reflect[TRIG_BLOCK_SIZE], flip[TRIG_BLOCK_SIZE];
    unsigned high_index = 0;
    if (prefer_small && op != 3) {
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) high_index |= index[i];
    }
    if (prefer_small && op != 3 && high_index < (op == 2 ? 16384 : 8192)) {
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
            unsigned direct = op == 2 ? 16384 - index[i] : index[i];
            const struct sc_entry *anchor = &sc_14[direct];
            high[i] = anchor->sine;
            low[i] = anchor->sine_low;
            slope[i] = op == 2 ? -anchor->cosine : anchor->cosine;
            flip[i] = op == 2 ? 0 : raw[i] ^ mag[i];
        }
    } else {
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
            unsigned idx = index[i];
            unsigned folded = fold_grid(idx);
            uint64_t quadrant = (uint64_t)(idx & 8192) << 50;
            if (op == 3) {
                if (folded >= 7544) return 0;
                const struct tan_entry *anchor = &tan_14[folded];
                high[i] = anchor->high;
                low[i] = anchor->low;
                slope[i] = anchor->sec2;
                reflect[i] = quadrant;
                flip[i] = quadrant ^ raw[i] ^ mag[i];
            } else {
                const struct sc_entry *anchor = &sc_14[folded];
                high[i] = anchor->sine;
                low[i] = anchor->sine_low;
                slope[i] = flip_sign(anchor->cosine, quadrant);
                flip[i] = ((uint64_t)(idx & 16384) << 49) ^ (op == 2 ? 0 : raw[i] ^ mag[i]);
            }
        }
    }

    uint64_t lower[TRIG_BLOCK_SIZE], upper[TRIG_BLOCK_SIZE];
    uint64_t uncertain = 0;
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
        double r = grid_residual(angle[i], k[i]);
        double corr = op == 3
            ? tangent_correction(flip_sign(r, reflect[i]), high[i], low[i], slope[i])
            : sincos_correction(r, high[i], low[i], slope[i]);
        double eps = op == 3 ? slope[i] * 0x1p-63 : 0x1p-63;
        lower[i] = encode(high[i] + (corr - eps));
        upper[i] = encode(high[i] + (corr + eps));
        uncertain |= lower[i] ^ upper[i];
    }
    for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i)
        target[i] = decode(lower[i] ^ flip[i]);
    if (uncertain) {
        for (unsigned i = 0; i < TRIG_BLOCK_SIZE; ++i) {
            if (lower[i] == upper[i]) continue;
            double x = decode(raw[i]);
            target[i] = op == 1 ? cr_sin(x) : op == 2 ? cr_cos(x) : cr_tan(x);
        }
    }
    return 1;
}

static inline void trig_bulk(const double *source, double *target, ptrdiff_t size,
                             ptrdiff_t step, int op) {
    ptrdiff_t i = 0;
    const uint64_t abs_mask = UINT64_C(0x7fffffffffffffff);
    const uint64_t tail = encode(source[(size - 1) * step]) & abs_mask;
    const uint64_t head = encode(source[0]) & abs_mask;
    const uint64_t limit = op == 3 ? UINT64_C(0x3fec000000000000)
                                   : UINT64_C(0x3ff8000000000000);
    const int prefer_small = head <= limit && tail <= limit;
    for (; size - i >= TRIG_BLOCK_SIZE; i += TRIG_BLOCK_SIZE) {
        if (!trig_block(source + i * step, target + i, step, op, prefer_small)) {
            for (unsigned j = 0; j < TRIG_BLOCK_SIZE; ++j)
                target[i + j] = trig_value(source[(i + j) * step], op, 1);
        }
    }
    for (; i < size; ++i)
        target[i] = trig_value(source[i * step], op, 1);
}

#endif
#endif

#if !defined(NVARRAY_COMMON_KERNELS) && defined(__x86_64__) && \
    (defined(__GNUC__) || defined(__clang__))
#define NVARRAY_TRIG_AVX2 1
#include <cpuid.h>
#include <immintrin.h>
#include <stdatomic.h>

double nvarray_cr_tan_fma(double);

__attribute__((target("xsave")))
static uint64_t trig_xcr0(void) {
    return _xgetbv(0);
}

static int trig_has_avx2_fma(void) {
    static atomic_uint available;
    unsigned state = atomic_load_explicit(&available, memory_order_relaxed);
    if (state == 0) {
        unsigned eax, ebx, ecx, edx;
        unsigned required = bit_FMA | bit_AVX | bit_OSXSAVE;
        // XGETBV is usable only after confirming that the OS enabled XSAVE.
        int supported = __get_cpuid(1, &eax, &ebx, &ecx, &edx) &&
            (ecx & required) == required && (trig_xcr0() & 6) == 6 &&
            __get_cpuid_count(7, 0, &eax, &ebx, &ecx, &edx) && (ebx & bit_AVX2);
        state = supported ? 2 : 1;
        atomic_store_explicit(&available, state, memory_order_relaxed);
    }
    return state == 2;
}

#define TRIG_AVX2 __attribute__((target("avx2,fma")))

TRIG_AVX2
static inline void trig_load_anchors(__m128i folded, int op,
                                    __m256d *high, __m256d *low, __m256d *slope) {
    unsigned a = (unsigned)_mm_cvtsi128_si32(folded);
    unsigned b = (unsigned)_mm_extract_epi32(folded, 1);
    unsigned c = (unsigned)_mm_extract_epi32(folded, 2);
    unsigned d = (unsigned)_mm_extract_epi32(folded, 3);
    // Each 32-byte load covers one three-double row and the first
    // double of the next row. The caller excludes the last table row.
    __m256d ap, bp, cp, dp;
    if (op == 3) {
        memcpy(&ap, tan_14 + a, sizeof(ap));
        memcpy(&bp, tan_14 + b, sizeof(bp));
        memcpy(&cp, tan_14 + c, sizeof(cp));
        memcpy(&dp, tan_14 + d, sizeof(dp));
    } else {
        memcpy(&ap, sc_14 + a, sizeof(ap));
        memcpy(&bp, sc_14 + b, sizeof(bp));
        memcpy(&cp, sc_14 + c, sizeof(cp));
        memcpy(&dp, sc_14 + d, sizeof(dp));
    }
    __m256d ab_even = _mm256_unpacklo_pd(ap, bp);
    __m256d cd_even = _mm256_unpacklo_pd(cp, dp);
    *high = _mm256_permute2f128_pd(ab_even, cd_even, 0x20);
    *low = _mm256_permute2f128_pd(_mm256_unpackhi_pd(ap, bp), _mm256_unpackhi_pd(cp, dp), 0x20);
    *slope = _mm256_permute2f128_pd(ab_even, cd_even, 0x31);
}

static inline double trig_x86_value(double x, int op) {
    uint64_t mag = encode(x) & UINT64_C(0x7fffffffffffffff);
    if (op == 3 && mag > TRIG_MAX && mag < UINT64_C(0x7ff0000000000000))
        return nvarray_cr_tan_fma(x);
    return trig_value(x, op, 1);
}

TRIG_AVX2
static inline void trig_avx2_blocks(const double *source, double *target,
                                    ptrdiff_t size, ptrdiff_t step, int op) {
    const __m256i abs_mask = _mm256_set1_epi64x(INT64_MAX);
    const __m256i sign_mask = _mm256_set1_epi64x(INT64_MIN);
    const __m128i quarter = _mm_set1_epi32(8192);
    ptrdiff_t i = 0;
    for (; i <= size - 4; i += 4) {
        __m256d x = step == 1 ? _mm256_loadu_pd(source + i)
            : _mm256_permute4x64_pd(_mm256_loadu_pd(source - i - 3), _MM_SHUFFLE(0, 1, 2, 3));
        __m256i bits = _mm256_castpd_si256(x);
        __m256i mag = _mm256_and_si256(bits, abs_mask);
        __m256i outside = _mm256_or_si256(
            _mm256_cmpgt_epi64(_mm256_set1_epi64x(TRIG_MIN), mag),
            _mm256_cmpgt_epi64(mag, _mm256_set1_epi64x(TRIG_MAX)));
        if (_mm256_movemask_pd(_mm256_castsi256_pd(outside))) {
            for (unsigned lane = 0; lane < 4; ++lane)
                target[i + lane] = trig_x86_value(source[(i + lane) * step], op);
            continue;
        }

        __m256d angle = _mm256_castsi256_pd(mag);
        __m256d scaled = _mm256_mul_pd(angle, _mm256_set1_pd(0x1.45f306dc9c883p+12));
        // The caller has checked nearest-even mode, and the grid
        // index fits in int32. Build the residual and lookup in parallel.
        __m128i index = _mm256_cvtpd_epi32(scaled);
        __m256d k = _mm256_cvtepi32_pd(index);
        __m128i folded;
        __m256i reflect;
        __m256i output_sign = op == 2 ? _mm256_setzero_si256() : _mm256_xor_si256(bits, mag);
        // In the first quadrant, sine uses the index directly and
        // cosine uses its complement with the cross term negated.
        if (op != 3 && !_mm256_movemask_pd(_mm256_castsi256_pd(
                _mm256_cmpgt_epi64(mag, _mm256_set1_epi64x(INT64_C(0x3ff8000000000000)))))) {
            folded = op == 2 ? _mm_sub_epi32(quarter, index) : index;
            reflect = op == 2 ? sign_mask : _mm256_setzero_si256();
        } else {
            if (op == 2) index = _mm_add_epi32(index, quarter);
            __m128i rest = _mm_and_si128(index, _mm_set1_epi32(8191));
            __m128i half = _mm_srai_epi32(_mm_slli_epi32(index, 18), 31);
            folded = _mm_blendv_epi8(rest, _mm_sub_epi32(quarter, rest), half);
            // Exclude the last row before the four-double loads.
            __m128i max_fold = _mm_set1_epi32(op == 3 ? 7542 : 8191);
            if (!_mm_testz_si128(_mm_cmpgt_epi32(folded, max_fold), _mm_set1_epi32(-1))) {
                for (unsigned lane = 0; lane < 4; ++lane)
                    target[i + lane] = trig_x86_value(source[(i + lane) * step], op);
                continue;
            }
            __m256i index64 = _mm256_cvtepu32_epi64(index);
            reflect = _mm256_and_si256(_mm256_slli_epi64(index64, 50), sign_mask);
            __m256i quadrant_sign = op == 3 ? reflect
                : _mm256_and_si256(_mm256_slli_epi64(index64, 49), sign_mask);
            output_sign = _mm256_xor_si256(output_sign, quadrant_sign);
        }
        __m256d high, low, slope;
        trig_load_anchors(folded, op, &high, &low, &slope);
        __m256d r = _mm256_add_pd(
            _mm256_fmadd_pd(k, _mm256_set1_pd(-0x1.921fb54442d18p-13), angle),
            _mm256_mul_pd(k, _mm256_set1_pd(-0x1.1a62633145c07p-67)));
        __m256d corr, eps;
        if (op == 3) {
            r = _mm256_xor_pd(r, _mm256_castsi256_pd(reflect));
            __m256d r3 = _mm256_mul_pd(_mm256_mul_pd(r, r), r);
            __m256d u = _mm256_fmadd_pd(r3, _mm256_set1_pd(0x1.5555555555555p-2), r);
            __m256d den = _mm256_sub_pd(_mm256_set1_pd(1.0), _mm256_mul_pd(high, u));
            corr = _mm256_add_pd(_mm256_div_pd(_mm256_mul_pd(u, slope), den), low);
            // For smaller residuals, 12u|r| + 2^-85 (u = 2^-53)
            // covers reduction, reconstruction and rounding the
            // endpoint adjustments, before scaling by the squared secant.
            __m256d abs_r = _mm256_and_pd(r, _mm256_castsi256_pd(abs_mask));
            __m256d local_margin = _mm256_fmadd_pd(
                abs_r, _mm256_set1_pd(0x1.8p-50), _mm256_set1_pd(0x1p-85));
            eps = _mm256_mul_pd(slope, _mm256_min_pd(_mm256_set1_pd(0x1p-63), local_margin));
        } else {
            slope = _mm256_xor_pd(slope, _mm256_castsi256_pd(reflect));
            __m256d r2 = _mm256_mul_pd(r, r);
            __m256d sin_r = _mm256_fmadd_pd(_mm256_mul_pd(r, r2), _mm256_set1_pd(-0x1.5555555555555p-3), r);
            __m256d cos_delta = _mm256_mul_pd(r2,
                _mm256_fmadd_pd(r2, _mm256_set1_pd(0x1.5555555555555p-5), _mm256_set1_pd(-0.5)));
            corr = _mm256_fmadd_pd(slope, sin_r, _mm256_fmadd_pd(high, cos_delta, low));
            // The fused sine/cosine error bound is below 0.365 × 2^-63.
            eps = _mm256_set1_pd(0x1p-64);
        }
        __m256d lower = _mm256_add_pd(high, _mm256_sub_pd(corr, eps));
        __m256d upper = _mm256_add_pd(high, _mm256_add_pd(corr, eps));
        unsigned mask = (unsigned)_mm256_movemask_pd(_mm256_cmp_pd(lower, upper, _CMP_NEQ_OQ));
        _mm256_storeu_pd(target + i, _mm256_xor_pd(lower, _mm256_castsi256_pd(output_sign)));
        if (mask) {
            double inputs[4];
            _mm256_storeu_pd(inputs, x);
            for (unsigned lane = 0; lane < 4; ++lane) {
                if (!(mask & (1u << lane))) continue;
                double v = inputs[lane];
                target[i + lane] = op == 1 ? cr_sin(v) : op == 2 ? cr_cos(v) : cr_tan(v);
            }
        }
    }
    for (; i < size; ++i)
        target[i] = trig_x86_value(source[i * step], op);
}

TRIG_AVX2
static void trig_avx2_apply(const double *source, double *target,
                           ptrdiff_t size, ptrdiff_t step, int op) {
    if (op == 1) trig_avx2_blocks(source, target, size, step, 1);
    else if (op == 2) trig_avx2_blocks(source, target, size, step, 2);
    else trig_avx2_blocks(source, target, size, step, 3);
}
#undef TRIG_AVX2
#endif

#if defined(NVARRAY_COMMON_KERNELS) && defined(NVARRAY_RESULT_CACHE)
static __attribute__((noinline)) int trig_cached_nearest(
        const double *source, double *target, ptrdiff_t size, ptrdiff_t step, int op) {
    union nvarray_result_cache cache;
    if (!nvarray_cache_has_repeats(source, size, step, UINT64_C(0x7fffffffffffffff), &cache)) return 0;
    const struct nvarray_cache_entry seed = {0, op == 2 ? 1.0 : 0.0};
    for (size_t i = 0; i < NVARRAY_LIBM_CACHE_SLOTS; ++i) cache.entries[i] = seed;

    #define TRIG_CACHED(opcode) \
        for (ptrdiff_t i = 0; i < size; ++i) { \
            double x = source[i * step]; \
            uint64_t bits = encode(x); \
            uint64_t key = bits & UINT64_C(0x7fffffffffffffff); \
            uint64_t sign = opcode == 2 ? 0 : bits ^ key; \
            struct nvarray_cache_entry *entry = cache.entries + nvarray_libm_cache_index(key); \
            if (entry->bits == key) { \
                target[i] = flip_sign(entry->result, sign); \
            } else { \
                double value = trig_value(x, opcode, 1); \
                uint64_t mag = bits & UINT64_C(0x7fffffffffffffff); \
                if (mag >= TRIG_MIN && mag <= TRIG_MAX) { \
                    *entry = (struct nvarray_cache_entry){key, flip_sign(value, sign)}; \
                } \
                target[i] = value; \
            } \
        }
    if (op == 1) { TRIG_CACHED(1) }
    else if (op == 2) { TRIG_CACHED(2) }
    else { TRIG_CACHED(3) }
    #undef TRIG_CACHED
    return 1;
}
#endif

void nvarray_probe_trig_apply(const double *source, double *target,
                            ptrdiff_t size, ptrdiff_t step, int op) {
    if (size == 0) return;
    int nearest = nvarray_probe_trig_nearest();
#if defined(NVARRAY_COMMON_KERNELS) && defined(NVARRAY_RESULT_CACHE)
    if (nearest && trig_cached_nearest(source, target, size, step, op)) return;
#endif
#if defined(NVARRAY_TRIG_AVX2)
    if (nearest && size >= 4 && (step == 1 || step == -1) && trig_has_avx2_fma()) {
        trig_avx2_apply(source, target, size, step, op);
        return;
    }
#endif
#if defined(__ARM_NEON) && !defined(NVARRAY_COMMON_KERNELS)
    if (nearest && (step == 1 || step == -1)) {
        #define PAIR_LOOP(opcode) \
            for (ptrdiff_t i = 0; i + 1 < size; i += 2) { \
                int done = opcode == 3 ? tangent_quartic_pair(source + i * step, target + i, step) \
                                      : trig_pair(source + i * step, target + i, step, opcode); \
                if (!done) { \
                    target[i] = trig_value(source[i * step], opcode, 1); \
                    target[i+1] = trig_value(source[(i+1) * step], opcode, 1); \
                } \
            }
        if (op == 1) { PAIR_LOOP(1) }
        else if (op == 2) { PAIR_LOOP(2) }
        else { PAIR_LOOP(3) }
        #undef PAIR_LOOP
        if (size & 1) target[size - 1] = trig_value(source[(size - 1) * step], op, 1);
        return;
    }
#endif
#if !TRIG_FAST_FMA
    if (nearest && size >= TRIG_BLOCK_SIZE && (step == 1 || step == -1)) {
        if (op == 1) trig_bulk(source, target, size, step, 1);
        else if (op == 2) trig_bulk(source, target, size, step, 2);
        else trig_bulk(source, target, size, step, 3);
        return;
    }
#endif
    if (op == 1) {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 1, nearest);
    } else if (op == 2) {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 2, nearest);
    } else {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 3, nearest);
    }
}

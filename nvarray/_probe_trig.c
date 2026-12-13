#include <fenv.h>
#include <math.h>
#include <stddef.h>
#include <stdint.h>
#include <string.h>
#include "_probe_trig.h"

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


static inline double nearest_grid(double scaled) {
#if defined(__aarch64__) || defined(__SSE4_1__)
    return __builtin_roundeven(scaled);
#else
    // The fast path checks nearest-even, and 0 <= scaled < 2^26.
    // At 2^52 the spacing is one, so the addition rounds to the grid.
    return (scaled + 0x1p52) - 0x1p52;
#endif
}

static inline int try_sincos(double x, double *out, int cosine) {
    uint64_t bits = encode(x);
    uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    if (mag < UINT64_C(0x3fa0000000000000) || mag > UINT64_C(0x40c0000000000000))
        return 0;
    double angle = fabs(x);
    double k = nearest_grid(angle * 0x1.45f306dc9c883p+12);
    double r = fma(k, -0x1.921fb54442d18p-13, angle) + k * -0x1.1a62633145c07p-67;
    size_t index = (size_t)k + (cosine ? 8192 : 0);
    size_t rest = index & 8191;
    size_t folded = index & 8192 ? 8192 - rest : rest;
    const struct sc_entry *anchor = &sc_14[folded];
    uint64_t sin_flip = ((uint64_t)(index & 16384)) << 49;
    uint64_t cos_flip = ((uint64_t)((index + 8192) & 16384)) << 49;
    double high = flip_sign(anchor->sine, sin_flip);
    double low = flip_sign(anchor->sine_low, sin_flip);
    double cross = flip_sign(anchor->cosine, cos_flip);
    double r2 = r * r;
    double sine_r = fma(r * r2, -0x1.5555555555555p-3, r);
    double cos_r_minus_one = r2 * fma(r2, 0x1.5555555555555p-5, -0.5);
    double corr = fma(cross, sine_r, fma(high, cos_r_minus_one, low));
    double lower = high + (corr - 0x1p-63);
    double upper = high + (corr + 0x1p-63);
    if (lower != upper) return 0;
    *out = cosine ? lower : flip_sign(lower, bits ^ mag);
    return 1;
}

static inline int try_tangent(double x, double *out) {
    uint64_t bits = encode(x);
    uint64_t mag = bits & UINT64_C(0x7fffffffffffffff);
    if (mag < UINT64_C(0x3f80000000000000) || mag > UINT64_C(0x40c0000000000000))
        return 0;
    double angle = fabs(x);
    const int quarter_turn = 8192;
    double scale = 0x1.45f306dc9c883p+12;
    double step_high = -0x1.921fb54442d18p-13;
    double step_low = -0x1.1a62633145c07p-67;
    double k = nearest_grid(angle * scale);
    size_t index = (size_t)k;
    size_t rest = index & (quarter_turn - 1);
    size_t folded = index & quarter_turn ? quarter_turn - rest : rest;
    if (folded >= 7544) return 0;
    const struct tan_entry *anchor = &tan_14[folded];
    uint64_t sign = ((uint64_t)(index & quarter_turn)) << 50;
    double th = flip_sign(anchor->high, sign);
    double tl = flip_sign(anchor->low, sign);
    double r = fma(k, step_high, angle) + k * step_low;
    double u = fma(r * (r * r), 0x1.5555555555555p-2, r);
    double sec2 = anchor->sec2;
    double w = th * u;
    double correction = u * sec2 / (1.0 - w) + tl;
    double eps = sec2 * 0x1p-63;
    double lower = th + (correction - eps);
    double upper = th + (correction + eps);
    if (lower != upper) return 0;
    *out = flip_sign(lower, bits ^ mag);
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


struct quartic_entry { double t, low, g1, g2, g3, g4; };
#include "_probe_quartic_data.h"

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

void nvarray_probe_trig_apply(const double *source, double *target,
                            ptrdiff_t size, ptrdiff_t step, int op) {
    if (size == 0) return;
    int nearest = nvarray_probe_trig_nearest();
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
    if (op == 1) {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 1, nearest);
    } else if (op == 2) {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 2, nearest);
    } else {
        for (ptrdiff_t i = 0; i < size; ++i) target[i] = trig_value(source[i * step], 3, nearest);
    }
}

from libc.stdint cimport int64_t, uint64_t, uintptr_t, INT64_MIN
from libc.stdlib cimport calloc, free, malloc
from libc.string cimport memcpy, memmove, memset
from libcpp.algorithm cimport sort as cpp_sort, unique as cpp_unique
from libc.math cimport (
    acos, atan2, ceil as c_ceil, cos as c_cos, fabs, floor as c_floor,
    fmod, hypot as c_hypot, pow as c_pow, sin as c_sin, sqrt as c_sqrt,
    tan as c_tan, nearbyint, isnan, isinf, copysign, frexp, ldexp, INFINITY, NAN,
)
from cpython.bytes cimport PyBytes_AS_STRING, PyBytes_FromStringAndSize
from cpython.buffer cimport Py_buffer, PyObject_GetBuffer, PyBuffer_Release, PyBUF_FULL_RO
from cpython.long cimport PyLong_AsDouble, PyLong_AsLongLong, PyLong_AsLongLongAndOverflow
from cpython.float cimport PyFloat_AsDouble, PyFloat_AS_DOUBLE, PyFloat_CheckExact
from cpython.list cimport PyList_New
from cpython.iterobject cimport PySeqIter_New
from cpython.number cimport PyNumber_Index
from cpython.pyport cimport PY_SSIZE_T_MAX
from cpython.ref cimport PyObject, Py_INCREF
from cpython.slice cimport PySlice_GetIndicesEx
from cpython.tuple cimport PyTuple_GET_ITEM
cimport cython

cdef extern from "math.h":
    bint isless(double, double) noexcept
    bint isgreater(double, double) noexcept

cdef extern from "Python.h":
    PyObject* _PyFloat_FromDouble "PyFloat_FromDouble"(double value) except NULL
    PyObject* _PyLong_FromLongLong "PyLong_FromLongLong"(long long value) except NULL
    PyObject* _PyBool_FromLong "PyBool_FromLong"(long value) except NULL
    void _PyList_SET_ITEM "PyList_SET_ITEM"(PyObject* list, Py_ssize_t index, PyObject* item)

cdef extern from *:
    """
    #include <float.h>
    #include <math.h>
    #if defined(__STDC_IEC_559__) && defined(__FLOAT_WORD_ORDER__) && \
        defined(__BYTE_ORDER__) && __FLOAT_WORD_ORDER__ == __BYTE_ORDER__ && \
        FLT_RADIX == 2 && DBL_MANT_DIG == 53 && DBL_MAX_EXP == 1024
    #define NVARRAY_IEEE_BINARY64 1
    #else
    #define NVARRAY_IEEE_BINARY64 0
    #endif
    """
    int NVARRAY_IEEE_BINARY64

cdef extern from *:
    """
    #if defined(__aarch64__) && defined(__ARM_NEON)
    #include <arm_neon.h>
    #endif
    #if defined(__aarch64__) && defined(__ARM_NEON) && defined(__GLIBC__)
    #if __GLIBC_PREREQ(2, 39)
    #include <dlfcn.h>
    #include <errno.h>
    #include <fenv.h>
    #define NVARRAY_AARCH64_GLIBC_239 1
    #endif
    #endif
    #ifndef NVARRAY_AARCH64_GLIBC_239
    #define NVARRAY_AARCH64_GLIBC_239 0
    #endif

    static int nvarray_vector_tan(const double *source, double *target, Py_ssize_t size) {
    #if NVARRAY_AARCH64_GLIBC_239 && NVARRAY_IEEE_BINARY64
        typedef __typeof__(&_ZGVnN2v_tan) vector_tan_fn;
        static vector_tan_fn vector_tan = NULL;
        static int initialized = 0;
        if (size < 16 || fegetround() != FE_TONEAREST) return 0;
        if (!initialized) {
            int saved_errno = errno;
            void *handle = dlopen("libmvec.so.1", RTLD_LAZY | RTLD_LOCAL);
            if (handle) {
                vector_tan = reinterpret_cast<vector_tan_fn>(dlsym(handle, "_ZGVnN2v_tan"));
                if (!vector_tan) dlclose(handle);
            }
            initialized = 1;
            errno = saved_errno;
        }
        if (!vector_tan) return 0;
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x3f50000000000000));
        const uint64x2_t high = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
        uint64x2_t bad = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vandq_u64(
                    vreinterpretq_u64_f64(vld1q_f64(source + i + j)), magnitude);
                bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgtq_u64(bits, high)));
            }
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            bits &= UINT64_C(0x7fffffffffffffff);
            if (bits < UINT64_C(0x3f50000000000000) ||
                    bits > UINT64_C(0x3ff0000000000000)) return 0;
        }
        for (i = 0; i <= size - 2; i += 2)
            vst1q_f64(target + i, vector_tan(vld1q_f64(source + i)));
        if (i < size) target[i] = tan(source[i]);
        return 1;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_shift_neon(const int64_t *left, const int64_t *right,
                                         int64_t *out, Py_ssize_t size, int op) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const uint64x2_t limit = vdupq_n_u64(64);
        const int64x2_t max_shift = vdupq_n_s64(63);
        Py_ssize_t i = 0;
        if (op == 16) {
            for (; i + 2 <= size; i += 2) {
                int64x2_t counts = vld1q_s64(right + i);
                uint64x2_t valid = vcltq_u64(vreinterpretq_u64_s64(counts), limit);
                uint64x2_t values = vreinterpretq_u64_s64(vld1q_s64(left + i));
                vst1q_s64(out + i, vreinterpretq_s64_u64(vandq_u64(vshlq_u64(values, counts), valid)));
            }
        } else {
            for (; i + 2 <= size; i += 2) {
                int64x2_t counts = vld1q_s64(right + i);
                uint64x2_t valid = vcltq_u64(vreinterpretq_u64_s64(counts), limit);
                counts = vbslq_s64(valid, counts, max_shift);
                vst1q_s64(out + i, vshlq_s64(vld1q_s64(left + i), vnegq_s64(counts)));
            }
        }
        return i;
    #else
        return 0;
    #endif
    }

    static int nvarray_dot_neon(const double *left, const double *right,
                               Py_ssize_t size, double *out) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        float64x2_t a = vdupq_n_f64(0), b = a, c = a, d = a;
        float64x2_t e = a, f = a, g = a, h = a;
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            a = vfmaq_f64(a, vld1q_f64(left + i), vld1q_f64(right + i));
            b = vfmaq_f64(b, vld1q_f64(left + i + 2), vld1q_f64(right + i + 2));
            c = vfmaq_f64(c, vld1q_f64(left + i + 4), vld1q_f64(right + i + 4));
            d = vfmaq_f64(d, vld1q_f64(left + i + 6), vld1q_f64(right + i + 6));
            e = vfmaq_f64(e, vld1q_f64(left + i + 8), vld1q_f64(right + i + 8));
            f = vfmaq_f64(f, vld1q_f64(left + i + 10), vld1q_f64(right + i + 10));
            g = vfmaq_f64(g, vld1q_f64(left + i + 12), vld1q_f64(right + i + 12));
            h = vfmaq_f64(h, vld1q_f64(left + i + 14), vld1q_f64(right + i + 14));
        }
        a = vaddq_f64(vaddq_f64(vaddq_f64(a, b), vaddq_f64(c, d)),
                      vaddq_f64(vaddq_f64(e, f), vaddq_f64(g, h)));
        double result = vgetq_lane_f64(a, 0) + vgetq_lane_f64(a, 1);
        for (; i < size; i++) result += left[i] * right[i];
        *out = result;
        return 1;
    #else
        return 0;
    #endif
    }

    static void nvarray_abs_step2_double(const double *source, double *target,
                                        Py_ssize_t size) {
        Py_ssize_t i = 0;
    #if defined(__aarch64__) && defined(__ARM_NEON)
        for (; i <= size - 8; i += 8) {
            const double *s = source + i * 2;
            float64x2_t a = vld1q_lane_f64(s + 2, vld1q_dup_f64(s), 1);
            float64x2_t b = vld1q_lane_f64(s + 6, vld1q_dup_f64(s + 4), 1);
            float64x2_t c = vld1q_lane_f64(s + 10, vld1q_dup_f64(s + 8), 1);
            float64x2_t d = vld1q_lane_f64(s + 14, vld1q_dup_f64(s + 12), 1);
            vst1q_f64(target + i, vabsq_f64(a));
            vst1q_f64(target + i + 2, vabsq_f64(b));
            vst1q_f64(target + i + 4, vabsq_f64(c));
            vst1q_f64(target + i + 6, vabsq_f64(d));
        }
    #endif
        for (; i < size; i++) target[i] = fabs(source[i * 2]);
    }

    #if defined(__aarch64__) && defined(__ARM_NEON)
    static inline float64x2_t nvarray_extreme_load(const double *source, uint64x2_t *nan) {
        uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source));
        uint64x2_t mask = vcgtq_u64(vandq_u64(bits, vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                                    vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        *nan = vorrq_u64(*nan, mask);
        /* Avoid comparing signaling NaNs before falling back to the general reduction. */
        return vreinterpretq_f64_u64(vbicq_u64(bits, mask));
    }
    #endif

    static int nvarray_extreme_neon(const double *source, Py_ssize_t size,
                                   int op, double *result) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        if (size < 8) return 0;
        uint64x2_t nan = vdupq_n_u64(0);
        float64x2_t a = nvarray_extreme_load(source, &nan);
        float64x2_t b = nvarray_extreme_load(source + 2, &nan);
        float64x2_t c = nvarray_extreme_load(source + 4, &nan);
        float64x2_t d = nvarray_extreme_load(source + 6, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = vminq_f64(a, nvarray_extreme_load(source + i, &nan));
                b = vminq_f64(b, nvarray_extreme_load(source + i + 2, &nan));
                c = vminq_f64(c, nvarray_extreme_load(source + i + 4, &nan));
                d = vminq_f64(d, nvarray_extreme_load(source + i + 6, &nan));
            }
            a = vminq_f64(vminq_f64(a, b), vminq_f64(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = vmaxq_f64(a, nvarray_extreme_load(source + i, &nan));
                b = vmaxq_f64(b, nvarray_extreme_load(source + i + 2, &nan));
                c = vmaxq_f64(c, nvarray_extreme_load(source + i + 4, &nan));
                d = vmaxq_f64(d, nvarray_extreme_load(source + i + 6, &nan));
            }
            a = vmaxq_f64(vmaxq_f64(a, b), vmaxq_f64(c, d));
        }
        if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) return 2;
        double x = vgetq_lane_f64(a, 0), y = vgetq_lane_f64(a, 1);
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = source[i];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (x == 0.0) {
            /* Equal zeros retain the sign of the first occurrence. */
            for (i = 0; i < size; i++) {
                if (source[i] == 0.0) {
                    x = source[i];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    #else
        return 0;
    #endif
    }

    #if defined(__aarch64__) && defined(__ARM_NEON)
    template <int op>
    static int64_t nvarray_strided_int_extreme_neon(const int64_t *data, Py_ssize_t size,
                                                    Py_ssize_t step) {
        int64x2_t accum[4] = {vdupq_n_s64(data[0]), vdupq_n_s64(data[0]),
                              vdupq_n_s64(data[0]), vdupq_n_s64(data[0])};
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 4; j++) {
                const int64_t *p = data + (i + 2*j) * step;
                int64x2_t x = step == 1 ? vld1q_s64(p)
                    : vld1q_lane_s64(p + step, vld1q_dup_s64(p), 1);
                uint64x2_t take = op == 1 ? vcltq_s64(x, accum[j]) : vcgtq_s64(x, accum[j]);
                accum[j] = vbslq_s64(take, x, accum[j]);
            }
        }
        int64_t result = data[0];
        for (int j = 0; j < 4; j++) {
            int64_t a = vgetq_lane_s64(accum[j], 0);
            int64_t b = vgetq_lane_s64(accum[j], 1);
            if (op == 1 ? a < result : a > result) result = a;
            if (op == 1 ? b < result : b > result) result = b;
        }
        for (; i < size; i++) {
            int64_t x = data[i * step];
            if (op == 1 ? x < result : x > result) result = x;
        }
        return result;
    }
    #endif

    static int64_t nvarray_strided_int_extreme(const int64_t *data, Py_ssize_t size,
                                               Py_ssize_t step, int op) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        return op == 1 ? nvarray_strided_int_extreme_neon<1>(data, size, step)
                       : nvarray_strided_int_extreme_neon<2>(data, size, step);
    #else
        int64_t a = data[0], b = a, c = a, d = a;
        Py_ssize_t i = 0;
        if (op == 1) {
            for (; i <= size - 4; i += 4) {
                int64_t w = data[i * step], x = data[(i + 1) * step];
                int64_t y = data[(i + 2) * step], z = data[(i + 3) * step];
                if (w < a) a = w;
                if (x < b) b = x;
                if (y < c) c = y;
                if (z < d) d = z;
            }
            if (b < a) a = b;
            if (c < a) a = c;
            if (d < a) a = d;
            for (; i < size; i++) if (data[i * step] < a) a = data[i * step];
        } else {
            for (; i <= size - 4; i += 4) {
                int64_t w = data[i * step], x = data[(i + 1) * step];
                int64_t y = data[(i + 2) * step], z = data[(i + 3) * step];
                if (w > a) a = w;
                if (x > b) b = x;
                if (y > c) c = y;
                if (z > d) d = z;
            }
            if (b > a) a = b;
            if (c > a) a = c;
            if (d > a) a = d;
            for (; i < size; i++) if (data[i * step] > a) a = data[i * step];
        }
        return a;
    #endif
    }

    static Py_ssize_t nvarray_logical_and_neon(const double *left, const double *right,
                                               unsigned char *out, Py_ssize_t size,
                                               int *signaling) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        Py_ssize_t i = 0;
        if (left == right) {
            for (; i <= size - 8; i += 8) {
                uint32x2_t values[4];
                for (int j = 0; j < 4; j++) {
                    uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                    invalid = vorrq_u64(invalid, vandq_u64(vcgtq_u64(a, infinity),
                                                          vceqq_u64(vandq_u64(a, quiet), zero)));
                    values[j] = vmovn_u64(vcgtq_u64(a, zero));
                }
                uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
                uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
                vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
            }
            *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
            return i;
        }
        for (; i <= size - 8; i += 8) {
            uint32x2_t values[4];
            for (int j = 0; j < 4; j++) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + i + 2*j)), magnitude);
                uint64x2_t b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(right + i + 2*j)), magnitude);
                uint64x2_t at = vcgtq_u64(a, zero);
                uint64x2_t bt = vcgtq_u64(b, zero);
                uint64x2_t as = vandq_u64(vcgtq_u64(a, infinity), vceqq_u64(vandq_u64(a, quiet), zero));
                uint64x2_t bs = vandq_u64(vcgtq_u64(b, infinity), vceqq_u64(vandq_u64(b, quiet), zero));
                invalid = vorrq_u64(invalid, vorrq_u64(as, vandq_u64(at, bs)));
                values[j] = vmovn_u64(vandq_u64(at, bt));
            }
            uint16x4_t lo = vmovn_u32(vcombine_u32(values[0], values[1]));
            uint16x4_t hi = vmovn_u32(vcombine_u32(values[2], values[3]));
            vst1_u8(out + i, vand_u8(vmovn_u16(vcombine_u16(lo, hi)), vdup_n_u8(1)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_sqrt_neon(const double *source, double *target, Py_ssize_t size) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t zero = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 16; i += 16) {
            float64x2_t values[8];
            uint64x2_t bad = zero;
            for (int j = 0; j < 8; j++) {
                values[j] = vld1q_f64(source + i + 2*j);
                bad = vorrq_u64(bad, vreinterpretq_u64_f64(values[j]));
            }
            /* OR can produce false positives, so verify before falling back to libc. */
            if (vgetq_lane_u64(bad, 0) > UINT64_C(0x7ff0000000000000) ||
                    vgetq_lane_u64(bad, 1) > UINT64_C(0x7ff0000000000000)) {
                for (int j = 0; j < 8; j++) {
                    uint64x2_t bits = vreinterpretq_u64_f64(values[j]);
                    if (vgetq_lane_u64(bits, 0) > UINT64_C(0x7ff0000000000000) ||
                            vgetq_lane_u64(bits, 1) > UINT64_C(0x7ff0000000000000)) return i;
                }
            }
            for (int j = 0; j < 8; j++)
                vst1q_f64(target + i + 2*j, vsqrtq_f64(values[j]));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_round_neon(const double *source, double *target, Py_ssize_t size) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            vst1q_f64(target + i, vrndiq_f64(vld1q_f64(source + i)));
            vst1q_f64(target + i + 2, vrndiq_f64(vld1q_f64(source + i + 2)));
            vst1q_f64(target + i + 4, vrndiq_f64(vld1q_f64(source + i + 4)));
            vst1q_f64(target + i + 6, vrndiq_f64(vld1q_f64(source + i + 6)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_divide_neon(const double *left, const double *right,
                                         double *out, Py_ssize_t size) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            vst1q_f64(out + i, vdivq_f64(vld1q_f64(left + i), vld1q_f64(right + i)));
            vst1q_f64(out + i + 2, vdivq_f64(vld1q_f64(left + i + 2), vld1q_f64(right + i + 2)));
            vst1q_f64(out + i + 4, vdivq_f64(vld1q_f64(left + i + 4), vld1q_f64(right + i + 4)));
            vst1q_f64(out + i + 6, vdivq_f64(vld1q_f64(left + i + 6), vld1q_f64(right + i + 6)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
    static inline float64x2_t nvarray_load_strided_pair(const double *data, Py_ssize_t step) {
        if (step == 1) return vld1q_f64(data);
        if (step == 0) return vdupq_n_f64(*data);
        return vld1q_lane_f64(data + step, vld1q_dup_f64(data), 1);
    }

    static inline float64x2_t nvarray_extreme_strided_load(const double *source,
                                                           Py_ssize_t step, uint64x2_t *nan) {
        uint64x2_t bits = vreinterpretq_u64_f64(nvarray_load_strided_pair(source, step));
        uint64x2_t mask = vcgtq_u64(vandq_u64(bits, vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                                    vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        *nan = vorrq_u64(*nan, mask);
        return vreinterpretq_f64_u64(vbicq_u64(bits, mask));
    }

    static inline double nvarray_ordered_arithmetic(double left, double right, int op) {
        double result;
        /* Preserve operand order when both values are NaNs. */
        if (op == 0)
            __asm__ volatile ("fadd %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        else
            __asm__ volatile ("fmul %d0, %d1, %d2" : "=w"(result) : "w"(left), "w"(right));
        return result;
    }

    template <bool Strided>
    static inline float64x2_t nvarray_load_division_pair(
            const double *data, Py_ssize_t index, Py_ssize_t step, float64x2_t scalar) {
        if (Strided) return nvarray_load_strided_pair(data + index * step, step);
        return step ? vld1q_f64(data + index) : scalar;
    }

    template <bool Strided>
    static Py_ssize_t nvarray_divide_with_zeros_neon_impl(
            const double *left, const double *right, double *out, Py_ssize_t size,
            Py_ssize_t left_step, Py_ssize_t right_step) {
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        const float64x2_t nan = vdupq_n_f64(NAN);
        const float64x2_t left_scalar = left_step ? vdupq_n_f64(0) : vdupq_n_f64(*left);
        const float64x2_t right_scalar = right_step ? vdupq_n_f64(0) : vdupq_n_f64(*right);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            uint64x2_t bzero[4];
            float64x2_t divisors[4];
            uint64x2_t any = zero;
            for (int j = 0; j < 4; j++) {
                divisors[j] = nvarray_load_division_pair<Strided>(
                    right, i + 2*j, right_step, right_scalar);
                uint64x2_t bits = vreinterpretq_u64_f64(divisors[j]);
                bzero[j] = vceqq_u64(vandq_u64(bits, magnitude), zero);
                any = vorrq_u64(any, bzero[j]);
            }
            if (!(vgetq_lane_u64(any, 0) | vgetq_lane_u64(any, 1))) {
                for (int j = 0; j < 8; j += 2)
                    vst1q_f64(out + i + j, vdivq_f64(
                        nvarray_load_division_pair<Strided>(left, i + j, left_step, left_scalar),
                        divisors[j / 2]));
                continue;
            }
            for (int j = 0; j < 8; j += 2) {
                float64x2_t a = nvarray_load_division_pair<Strided>(left, i + j, left_step, left_scalar);
                float64x2_t b = divisors[j / 2];
                uint64x2_t abits = vandq_u64(vreinterpretq_u64_f64(a), magnitude);
                float64x2_t quotient = vdivq_f64(a, b);
                /* The scalar zero-divisor path retains NaN bits, even for signaling NaNs. */
                quotient = vbslq_f64(vandq_u64(bzero[j / 2], vceqq_u64(abits, zero)), nan, quotient);
                quotient = vbslq_f64(vandq_u64(bzero[j / 2], vcgtq_u64(abits, infinity)), a, quotient);
                vst1q_f64(out + i + j, quotient);
            }
        }
        return i;
    }
    #endif

    static int nvarray_strided_float_extreme(const double *data, Py_ssize_t size,
                                              Py_ssize_t step, int op, double *result) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        if (size < 8) return 0;
        uint64x2_t nan = vdupq_n_u64(0);
        float64x2_t a = nvarray_extreme_strided_load(data, step, &nan);
        float64x2_t b = nvarray_extreme_strided_load(data + 2 * step, step, &nan);
        float64x2_t c = nvarray_extreme_strided_load(data + 4 * step, step, &nan);
        float64x2_t d = nvarray_extreme_strided_load(data + 6 * step, step, &nan);
        Py_ssize_t i = 8;
        if (op == 1) {
            for (; i <= size - 8; i += 8) {
                a = vminq_f64(a, nvarray_extreme_strided_load(data + i * step, step, &nan));
                b = vminq_f64(b, nvarray_extreme_strided_load(data + (i + 2) * step, step, &nan));
                c = vminq_f64(c, nvarray_extreme_strided_load(data + (i + 4) * step, step, &nan));
                d = vminq_f64(d, nvarray_extreme_strided_load(data + (i + 6) * step, step, &nan));
            }
            a = vminq_f64(vminq_f64(a, b), vminq_f64(c, d));
        } else {
            for (; i <= size - 8; i += 8) {
                a = vmaxq_f64(a, nvarray_extreme_strided_load(data + i * step, step, &nan));
                b = vmaxq_f64(b, nvarray_extreme_strided_load(data + (i + 2) * step, step, &nan));
                c = vmaxq_f64(c, nvarray_extreme_strided_load(data + (i + 4) * step, step, &nan));
                d = vmaxq_f64(d, nvarray_extreme_strided_load(data + (i + 6) * step, step, &nan));
            }
            a = vmaxq_f64(vmaxq_f64(a, b), vmaxq_f64(c, d));
        }
        if (vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1)) return 2;
        double x = vgetq_lane_f64(a, 0), y = vgetq_lane_f64(a, 1);
        if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, data + i * step, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) return 2;
            y = data[i * step];
            if ((op == 1 && y < x) || (op == 2 && y > x)) x = y;
        }
        if (x == 0.0) {
            for (i = 0; i < size; i++) {
                if (data[i * step] == 0.0) {
                    x = data[i * step];
                    break;
                }
            }
        }
        *result = x;
        return 1;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_divide_with_zeros_neon(const double *left, const double *right,
                                                     double *out, Py_ssize_t size,
                                                     Py_ssize_t left_step, Py_ssize_t right_step) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        if ((left_step == 0 || left_step == 1) && (right_step == 0 || right_step == 1))
            return nvarray_divide_with_zeros_neon_impl<false>(
                left, right, out, size, left_step, right_step);
        return nvarray_divide_with_zeros_neon_impl<true>(
            left, right, out, size, left_step, right_step);
    #else
        return 0;
    #endif
    }

    static int nvarray_positive_normal(const double *source, Py_ssize_t size) {
        Py_ssize_t i = 0;
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t low = vdupq_n_u64(UINT64_C(0x0010000000000000));
        const uint64x2_t high = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t bad = vdupq_n_u64(0);
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                bad = vorrq_u64(bad, vorrq_u64(vcltq_u64(bits, low), vcgeq_u64(bits, high)));
            }
        }
        if (vgetq_lane_u64(bad, 0) | vgetq_lane_u64(bad, 1)) return 0;
    #endif
        for (; i < size; i++) {
            uint64_t bits;
            memcpy(&bits, source + i, sizeof(bits));
            if (bits < UINT64_C(0x0010000000000000) ||
                    bits >= UINT64_C(0x7ff0000000000000)) return 0;
        }
        return 1;
    }

    static int nvarray_copy_self_extreme(const double *source, double *target, Py_ssize_t size) {
        Py_ssize_t i = 0;
        uint64_t signaling = 0;
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i + j));
                uint64x2_t nan = vcgtq_u64(vandq_u64(bits, magnitude), infinity);
                invalid = vorrq_u64(invalid, vandq_u64(nan, vceqq_u64(vandq_u64(bits, quiet), zero)));
                vst1q_f64(target + i + j, vreinterpretq_f64_u64(bits));
            }
        }
        signaling = vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1);
    #endif
        for (; i < size; i++) {
            uint64_t bits, mag;
            memcpy(&bits, source + i, sizeof(bits));
            memcpy(target + i, &bits, sizeof(bits));
            mag = bits & UINT64_C(0x7fffffffffffffff);
            signaling |= mag > UINT64_C(0x7ff0000000000000)
                && !(bits & UINT64_C(0x0008000000000000));
        }
        return signaling != 0;
    }

    static Py_ssize_t nvarray_contains_nan_neon(const double *data, Py_ssize_t size) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t found = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(data + i + j));
                found = vorrq_u64(found, vcgtq_u64(vandq_u64(bits, magnitude), infinity));
            }
        }
        return (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) ? -1 : i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_contains_nan_strided_neon(const double *data, Py_ssize_t size,
                                                        Py_ssize_t step) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        uint64x2_t found = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const double *p = data + (i + j) * step;
                float64x2_t values = nvarray_load_strided_pair(p, step);
                found = vorrq_u64(found, vcgtq_u64(
                    vandq_u64(vreinterpretq_u64_f64(values), magnitude), infinity));
            }
        }
        return (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) ? -1 : i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_nonzero_strided_neon(const double *data, Py_ssize_t size,
                                                   Py_ssize_t step) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t found = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            for (int j = 0; j < 8; j += 2) {
                const double *p = data + (i + j) * step;
                float64x2_t values = vld1q_lane_f64(p + step, vld1q_dup_f64(p), 1);
                found = vorrq_u64(found, vceqq_u64(
                    vandq_u64(vreinterpretq_u64_f64(values), magnitude), zero));
            }
        }
        if (vgetq_lane_u64(found, 0) | vgetq_lane_u64(found, 1)) return -1;
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_arithmetic_strided_neon(
            const double *left, const double *right, double *out, Py_ssize_t size,
            Py_ssize_t left_step, Py_ssize_t right_step, Py_ssize_t out_step, int op) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            float64x2_t a[4], b[4];
            uint64x2_t both_nan = vdupq_n_u64(0);
            for (int j = 0; j < 4; j++) {
                a[j] = nvarray_load_strided_pair(left + (i + 2*j) * left_step, left_step);
                b[j] = nvarray_load_strided_pair(right + (i + 2*j) * right_step, right_step);
                uint64x2_t anan = vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(a[j]), magnitude), infinity);
                uint64x2_t bnan = vcgtq_u64(vandq_u64(vreinterpretq_u64_f64(b[j]), magnitude), infinity);
                both_nan = vorrq_u64(both_nan, vandq_u64(anan, bnan));
            }
            if (vgetq_lane_u64(both_nan, 0) | vgetq_lane_u64(both_nan, 1)) {
                for (int j = 0; j < 8; j++) {
                    double x = left[(i + j) * left_step];
                    double y = right[(i + j) * right_step];
                    out[(i + j) * out_step] = nvarray_ordered_arithmetic(x, y, op);
                }
            } else {
                for (int j = 0; j < 4; j++) {
                    float64x2_t value = op == 0 ? vaddq_f64(a[j], b[j]) : vmulq_f64(a[j], b[j]);
                    double *target = out + (i + 2*j) * out_step;
                    if (out_step == 1) {
                        vst1q_f64(target, value);
                    } else {
                        vst1q_lane_f64(target, value, 0);
                        vst1q_lane_f64(target + out_step, value, 1);
                    }
                }
            }
        }
        for (; i < size; i++) {
            double x = left[i * left_step];
            double y = right[i * right_step];
            out[i * out_step] = nvarray_ordered_arithmetic(x, y, op);
        }
        return size;
    #else
        return 0;
    #endif
    }

    static int nvarray_has_ordered_arithmetic(void) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        return 1;
    #else
        return 0;
    #endif
    }

    static void nvarray_masked_ordered_arithmetic(
            const double *left, const double *right, double *out, const unsigned char *mask,
            Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step,
            Py_ssize_t out_step, Py_ssize_t mask_step, int op) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        for (Py_ssize_t i = 0; i < size; i++) {
            if (mask[i * mask_step])
                out[i * out_step] = nvarray_ordered_arithmetic(
                    left[i * left_step], right[i * right_step], op);
        }
    #endif
    }

    static Py_ssize_t nvarray_nonzero_divisors_neon(const double *data, Py_ssize_t size) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t a = zero, b = zero, c = zero, d = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 8; i += 8) {
            a = vorrq_u64(a, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i)), magnitude), zero));
            b = vorrq_u64(b, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 2)), magnitude), zero));
            c = vorrq_u64(c, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 4)), magnitude), zero));
            d = vorrq_u64(d, vceqq_u64(vandq_u64(vreinterpretq_u64_f64(vld1q_f64(data + i + 6)), magnitude), zero));
        }
        a = vorrq_u64(vorrq_u64(a, b), vorrq_u64(c, d));
        return (vgetq_lane_u64(a, 0) | vgetq_lane_u64(a, 1)) ? -1 : i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_float_neon(const double *left, const double *right,
                                               const unsigned char *condition, double *out,
                                               Py_ssize_t size, Py_ssize_t right_step) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        Py_ssize_t i = 0;
        float64x2_t scalar = vdupq_n_f64(right[0]);
        const uint64x2_t zero = vdupq_n_u64(0);
        for (; i <= size - 8; i += 8) {
            uint16x8_t c16 = vmovl_u8(vld1_u8(condition + i));
            uint32x4_t low = vmovl_u16(vget_low_u16(c16));
            uint32x4_t high = vmovl_u16(vget_high_u16(c16));
            uint64x2_t masks[4] = {
                vcgtq_u64(vmovl_u32(vget_low_u32(low)), zero),
                vcgtq_u64(vmovl_u32(vget_high_u32(low)), zero),
                vcgtq_u64(vmovl_u32(vget_low_u32(high)), zero),
                vcgtq_u64(vmovl_u32(vget_high_u32(high)), zero)
            };
            for (int j = 0; j < 4; j++) {
                float64x2_t a = vld1q_f64(left + i + 2*j);
                float64x2_t b = right_step ? vld1q_f64(right + i + 2*j) : scalar;
                vst1q_f64(out + i + 2*j, vbslq_f64(masks[j], a, b));
            }
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_strided_64(const void *left, const void *right,
                                               const unsigned char *condition, void *out,
                                               Py_ssize_t size, Py_ssize_t left_step,
                                               Py_ssize_t right_step, Py_ssize_t condition_step) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        unsigned char *dst = (unsigned char *)out;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1;
            memcpy(&a0, a + i * left_step * 8, 8);
            memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            memcpy(&b0, b + i * right_step * 8, 8);
            memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            uint64x2_t mask = vdupq_n_u64((uint64_t)-(condition[i * condition_step] != 0));
            mask = vsetq_lane_u64((uint64_t)-(condition[(i + 1) * condition_step] != 0), mask, 1);
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(mask, av, bv)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_mixed_64(const void *left, const void *right,
                                             const void *condition, void *out,
                                             Py_ssize_t size, Py_ssize_t left_step,
                                             Py_ssize_t right_step, Py_ssize_t condition_step,
                                             int left_bool, int right_bool, int float_output,
                                             int left_float, int bool_condition, int float_condition) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        const unsigned char *c = (const unsigned char *)condition;
        unsigned char *dst = (unsigned char *)out;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1, c0, c1;
            if (left_bool) {
                a0 = a[i * left_step];
                a1 = a[(i + 1) * left_step];
            } else {
                memcpy(&a0, a + i * left_step * 8, 8);
                memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            }
            if (right_bool) {
                b0 = b[i * right_step];
                b1 = b[(i + 1) * right_step];
            } else {
                memcpy(&b0, b + i * right_step * 8, 8);
                memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            }
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            uint64x2_t mask;
            if (bool_condition) {
                mask = vdupq_n_u64((uint64_t)-(c[i * condition_step] != 0));
                mask = vsetq_lane_u64((uint64_t)-(c[(i + 1) * condition_step] != 0), mask, 1);
            } else {
                memcpy(&c0, c + i * condition_step * 8, 8);
                memcpy(&c1, c + (i + 1) * condition_step * 8, 8);
                uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
                float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                                                       : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
                uint64x2_t zero = vceqq_f64(compared, vdupq_n_f64(0));
                mask = veorq_u64(zero, vdupq_n_u64(UINT64_MAX));
            }
            if (float_output) {
                if (left_float)
                    bv = vreinterpretq_u64_f64(vcvtq_f64_s64(
                        vreinterpretq_s64_u64(vbicq_u64(bv, mask))));
                else
                    av = vreinterpretq_u64_f64(vcvtq_f64_s64(
                        vreinterpretq_s64_u64(vandq_u64(av, mask))));
            }
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(mask, av, bv)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_where_numeric_condition_64(const void *left, const void *right,
                                                          const void *condition, void *out,
                                                          Py_ssize_t size, Py_ssize_t left_step,
                                                          Py_ssize_t right_step, Py_ssize_t condition_step,
                                                          int float_condition) {
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const unsigned char *a = (const unsigned char *)left;
        const unsigned char *b = (const unsigned char *)right;
        const unsigned char *c = (const unsigned char *)condition;
        unsigned char *dst = (unsigned char *)out;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64_t a0, a1, b0, b1, c0, c1;
            memcpy(&a0, a + i * left_step * 8, 8);
            memcpy(&a1, a + (i + 1) * left_step * 8, 8);
            memcpy(&b0, b + i * right_step * 8, 8);
            memcpy(&b1, b + (i + 1) * right_step * 8, 8);
            uint64x2_t av = vsetq_lane_u64(a1, vdupq_n_u64(a0), 1);
            uint64x2_t bv = vsetq_lane_u64(b1, vdupq_n_u64(b0), 1);
            memcpy(&c0, c + i * condition_step * 8, 8);
            memcpy(&c1, c + (i + 1) * condition_step * 8, 8);
            uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
            float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                                                   : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
            uint64x2_t zero = vceqq_f64(compared, vdupq_n_f64(0));
            vst1q_u8(dst + i * 8, vreinterpretq_u8_u64(vbslq_u64(zero, bv, av)));
        }
        return i;
    #else
        return 0;
    #endif
    }

    static void nvarray_where_numeric_condition_bool(
            const unsigned char *left, const unsigned char *right, const void *condition,
            unsigned char *out, Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step,
            Py_ssize_t condition_step, int float_condition) {
        Py_ssize_t i = 0;
    #if defined(__aarch64__) && defined(__ARM_NEON)
        const unsigned char *c = (const unsigned char *)condition;
        for (; i <= size - 8; i += 8) {
            uint32x2_t pairs[4];
            for (int j = 0; j < 4; j++) {
                uint64_t c0, c1;
                memcpy(&c0, c + (i + 2*j) * condition_step * 8, 8);
                memcpy(&c1, c + (i + 2*j + 1) * condition_step * 8, 8);
                uint64x2_t cv = vsetq_lane_u64(c1, vdupq_n_u64(c0), 1);
                float64x2_t compared = float_condition ? vreinterpretq_f64_u64(cv)
                    : vcvtq_f64_s64(vreinterpretq_s64_u64(cv));
                pairs[j] = vmovn_u64(vceqq_f64(compared, vdupq_n_f64(0)));
            }
            uint16x8_t halves = vcombine_u16(
                vmovn_u32(vcombine_u32(pairs[0], pairs[1])),
                vmovn_u32(vcombine_u32(pairs[2], pairs[3])));
            uint8x8_t zero = vmovn_u16(halves);
            unsigned char a[8], b[8];
            for (int j = 0; j < 8; j++) {
                a[j] = left[(i + j) * left_step];
                b[j] = right[(i + j) * right_step];
            }
            uint8x8_t selected = vbsl_u8(zero, vld1_u8(b), vld1_u8(a));
            vst1_u8(out + i, vand_u8(vcgt_u8(selected, vdup_n_u8(0)), vdup_n_u8(1)));
        }
    #endif
        if (float_condition) {
            const double *c = (const double *)condition;
            for (; i < size; i++) {
                volatile double value = c[i * condition_step];
                out[i] = (value != 0 ? left[i * left_step] : right[i * right_step]) != 0;
            }
        } else {
            const int64_t *c = (const int64_t *)condition;
            for (; i < size; i++) {
                volatile double value = (double)c[i * condition_step];
                out[i] = (value != 0 ? left[i * left_step] : right[i * right_step]) != 0;
            }
        }
    }

    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
    template <int op>
    static inline uint64x2_t nvarray_extreme_vector_bits(uint64x2_t a, uint64x2_t b,
                                                        double *out) {
        uint64x2_t nan = vcgtq_u64(vandq_u64(a, vdupq_n_u64(UINT64_C(0x7fffffffffffffff))),
                                   vdupq_n_u64(UINT64_C(0x7ff0000000000000)));
        uint64x2_t signals = vandq_u64(nan, vceqq_u64(
            vandq_u64(a, vdupq_n_u64(UINT64_C(0x0008000000000000))), vdupq_n_u64(0)));
        float64x2_t x = vreinterpretq_f64_u64(vbicq_u64(a, nan));
        float64x2_t y = vreinterpretq_f64_u64(vbicq_u64(b, nan));
        uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
        vst1q_f64(out, vreinterpretq_f64_u64(vbslq_u64(vorrq_u64(nan, select), a, b)));
        return signals;
    }

    template <int op>
    static inline uint64x2_t nvarray_pair_extreme_vector(const double *left, const double *right,
                                                        double *out) {
        return nvarray_extreme_vector_bits<op>(
            vreinterpretq_u64_f64(vld1q_f64(left)),
            vreinterpretq_u64_f64(vld1q_f64(right)), out);
    }

    template <int op>
    static Py_ssize_t nvarray_scalar_extreme_loop(const double *left, const double *right,
                                                  double *out, Py_ssize_t size,
                                                  Py_ssize_t left_step, Py_ssize_t right_step,
                                                  int *signaling) {
        uint64x2_t signals = vdupq_n_u64(0);
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        Py_ssize_t i = 0;
        if (left_step == 0) {
            uint64_t bits;
            memcpy(&bits, left, sizeof(bits));
            if ((bits & UINT64_C(0x7fffffffffffffff)) > UINT64_C(0x7ff0000000000000)) {
                uint64x2_t value = vdupq_n_u64(bits);
                for (; i <= size - 8; i += 8) {
                    vst1q_f64(out + i, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 2, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 4, vreinterpretq_f64_u64(value));
                    vst1q_f64(out + i + 6, vreinterpretq_f64_u64(value));
                }
                *signaling = (bits & UINT64_C(0x0008000000000000)) == 0;
                return i;
            }
        }
        for (; i <= size - 8; i += 8) {
            uint64x2_t a[4], b[4], nan = vdupq_n_u64(0);
            for (int j = 0; j < 4; j++) {
                a[j] = vreinterpretq_u64_f64(
                    nvarray_load_strided_pair(left + (i + 2*j) * left_step, left_step));
                b[j] = vreinterpretq_u64_f64(
                    nvarray_load_strided_pair(right + (i + 2*j) * right_step, right_step));
                if (left_step != 0)
                    nan = vorrq_u64(nan, vcgtq_u64(vandq_u64(a[j], magnitude), infinity));
            }
            if (!(vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1))) {
                for (int j = 0; j < 4; j++) {
                    float64x2_t x = vreinterpretq_f64_u64(a[j]), y = vreinterpretq_f64_u64(b[j]);
                    uint64x2_t select = op == 0 ? vcgtq_f64(x, y) : vcltq_f64(x, y);
                    vst1q_f64(out + i + 2*j, vreinterpretq_f64_u64(vbslq_u64(select, a[j], b[j])));
                }
            } else {
                for (int j = 0; j < 4; j++)
                    signals = vorrq_u64(signals,
                        nvarray_extreme_vector_bits<op>(a[j], b[j], out + i + 2*j));
            }
        }
        *signaling = (vgetq_lane_u64(signals, 0) | vgetq_lane_u64(signals, 1)) != 0;
        return i;
    }

    template <int op>
    static inline void nvarray_pair_extreme_no_nan(const double *left, const double *right,
                                                  double *out) {
        float64x2_t a = vld1q_f64(left), b = vld1q_f64(right);
        uint64x2_t select = op == 0 ? vcgtq_f64(a, b) : vcltq_f64(a, b);
        vst1q_f64(out, vbslq_f64(select, a, b));
    }

    template <int op>
    static Py_ssize_t nvarray_pair_extreme_loop(const double *left, const double *right,
                                               double *out, Py_ssize_t size, int *signaling) {
        uint64x2_t signals = vdupq_n_u64(0);
        Py_ssize_t i = 0;
        if (size >= 32) {
            const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
            const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
            uint64x2_t nan = vdupq_n_u64(0);
            Py_ssize_t j = 0;
            for (; j <= size - 8; j += 8) {
                uint64x2_t a = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + j)), magnitude);
                uint64x2_t b = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + j + 2)), magnitude);
                uint64x2_t c = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + j + 4)), magnitude);
                uint64x2_t d = vandq_u64(vreinterpretq_u64_f64(vld1q_f64(left + j + 6)), magnitude);
                nan = vorrq_u64(nan, vorrq_u64(vorrq_u64(vcgtq_u64(a, infinity), vcgtq_u64(b, infinity)),
                                               vorrq_u64(vcgtq_u64(c, infinity), vcgtq_u64(d, infinity))));
            }
            if (!(vgetq_lane_u64(nan, 0) | vgetq_lane_u64(nan, 1))) {
                for (; i < j; i += 8) {
                    nvarray_pair_extreme_no_nan<op>(left + i, right + i, out + i);
                    nvarray_pair_extreme_no_nan<op>(left + i + 2, right + i + 2, out + i + 2);
                    nvarray_pair_extreme_no_nan<op>(left + i + 4, right + i + 4, out + i + 4);
                    nvarray_pair_extreme_no_nan<op>(left + i + 6, right + i + 6, out + i + 6);
                }
            }
        }
        for (; i <= size - 8; i += 8) {
            uint64x2_t a = nvarray_pair_extreme_vector<op>(left + i, right + i, out + i);
            uint64x2_t b = nvarray_pair_extreme_vector<op>(left + i + 2, right + i + 2, out + i + 2);
            uint64x2_t c = nvarray_pair_extreme_vector<op>(left + i + 4, right + i + 4, out + i + 4);
            uint64x2_t d = nvarray_pair_extreme_vector<op>(left + i + 6, right + i + 6, out + i + 6);
            signals = vorrq_u64(signals, vorrq_u64(vorrq_u64(a, b), vorrq_u64(c, d)));
        }
        for (; i <= size - 2; i += 2) {
            signals = vorrq_u64(signals, nvarray_pair_extreme_vector<op>(left + i, right + i, out + i));
        }
        *signaling = (vgetq_lane_u64(signals, 0) | vgetq_lane_u64(signals, 1)) != 0;
        return i;
    }
    #endif

    static Py_ssize_t nvarray_pair_extreme_neon(const double *left, const double *right,
                                                double *out, Py_ssize_t size,
                                                int op, int *signaling) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        return op == 0 ? nvarray_pair_extreme_loop<0>(left, right, out, size, signaling)
                       : nvarray_pair_extreme_loop<1>(left, right, out, size, signaling);
    #else
        *signaling = 0;
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_scalar_extreme_neon(const double *left, const double *right,
                                                   double *out, Py_ssize_t size,
                                                   Py_ssize_t left_step, Py_ssize_t right_step,
                                                   int op, int *signaling) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        return op == 0 ? nvarray_scalar_extreme_loop<0>(
            left, right, out, size, left_step, right_step, signaling)
                       : nvarray_scalar_extreme_loop<1>(
            left, right, out, size, left_step, right_step, signaling);
    #else
        *signaling = 0;
        return 0;
    #endif
    }

    static Py_ssize_t nvarray_sign_neon(const double *source, double *target,
                                       Py_ssize_t size, int *signaling) {
    #if defined(__aarch64__) && defined(__ARM_NEON) && NVARRAY_IEEE_BINARY64
        const uint64x2_t magnitude = vdupq_n_u64(UINT64_C(0x7fffffffffffffff));
        const uint64x2_t infinity = vdupq_n_u64(UINT64_C(0x7ff0000000000000));
        const uint64x2_t quiet = vdupq_n_u64(UINT64_C(0x0008000000000000));
        const uint64x2_t sign = vdupq_n_u64(UINT64_C(0x8000000000000000));
        const uint64x2_t one = vdupq_n_u64(UINT64_C(0x3ff0000000000000));
        const uint64x2_t zero = vdupq_n_u64(0);
        uint64x2_t invalid = zero;
        Py_ssize_t i = 0;
        for (; i <= size - 2; i += 2) {
            uint64x2_t bits = vreinterpretq_u64_f64(vld1q_f64(source + i));
            uint64x2_t mag = vandq_u64(bits, magnitude);
            uint64x2_t nan = vcgtq_u64(mag, infinity);
            uint64x2_t value = vandq_u64(vcgtq_u64(mag, zero),
                                        vorrq_u64(one, vandq_u64(bits, sign)));
            invalid = vorrq_u64(invalid, vandq_u64(nan, vceqq_u64(vandq_u64(bits, quiet), zero)));
            vst1q_f64(target + i, vreinterpretq_f64_u64(vbslq_u64(nan, bits, value)));
        }
        *signaling = (vgetq_lane_u64(invalid, 0) | vgetq_lane_u64(invalid, 1)) != 0;
        return i;
    #else
        return 0;
    #endif
    }

    #if defined(__GNUC__) && !defined(__clang__)
    __attribute__((noinline, optimize("fp-contract=off")))
    #elif defined(__clang__)
    __attribute__((noinline))
    #endif
    static void nvarray_cross_float(const double *a, const double *b,
                                   double *out, Py_ssize_t vectors) {
    #if defined(__clang__)
        #pragma clang fp contract(off)
    #endif
        Py_ssize_t i = 0;
    #if defined(__aarch64__) && defined(__ARM_NEON)
        for (; i <= vectors - 2; i += 2) {
            float64x2x3_t x = vld3q_f64(a + 3*i);
            float64x2x3_t y = vld3q_f64(b + 3*i);
            float64x2x3_t z;
            z.val[0] = vsubq_f64(vmulq_f64(x.val[1], y.val[2]), vmulq_f64(x.val[2], y.val[1]));
            z.val[1] = vsubq_f64(vmulq_f64(x.val[2], y.val[0]), vmulq_f64(x.val[0], y.val[2]));
            z.val[2] = vsubq_f64(vmulq_f64(x.val[0], y.val[1]), vmulq_f64(x.val[1], y.val[0]));
            vst3q_f64(out + 3*i, z);
        }
    #endif
        for (; i < vectors; i++) {
            const double *x = a + 3*i, *y = b + 3*i;
            volatile double first = x[1] * y[2], second = x[2] * y[1];
            out[3*i] = first - second;
            first = x[2] * y[0]; second = x[0] * y[2];
            out[3*i + 1] = first - second;
            first = x[0] * y[1]; second = x[1] * y[0];
            out[3*i + 2] = first - second;
        }
    }
    """
    void nvarray_abs_step2_double(const double *source, double *target,
                                 Py_ssize_t size) noexcept
    int NVARRAY_AARCH64_GLIBC_239
    int nvarray_vector_tan(const double *source, double *target, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_shift_neon(const int64_t *left, const int64_t *right,
                                 int64_t *out, Py_ssize_t size, int op) noexcept
    int nvarray_dot_neon(const double *left, const double *right,
                        Py_ssize_t size, double *out) noexcept
    int nvarray_extreme_neon(const double *source, Py_ssize_t size,
                            int op, double *result) noexcept
    int64_t nvarray_strided_int_extreme(const int64_t *data, Py_ssize_t size,
                                        Py_ssize_t step, int op) noexcept
    int nvarray_strided_float_extreme(const double *data, Py_ssize_t size,
                                       Py_ssize_t step, int op, double *result) noexcept
    Py_ssize_t nvarray_logical_and_neon(const double *left, const double *right,
                                      unsigned char *out, Py_ssize_t size,
                                      int *signaling) noexcept
    Py_ssize_t nvarray_sqrt_neon(const double *source, double *target, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_round_neon(const double *source, double *target, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_divide_neon(const double *left, const double *right,
                                  double *out, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_divide_with_zeros_neon(const double *left, const double *right,
                                             double *out, Py_ssize_t size,
                                             Py_ssize_t left_step, Py_ssize_t right_step) noexcept
    int nvarray_positive_normal(const double *source, Py_ssize_t size) noexcept
    int nvarray_copy_self_extreme(const double *source, double *target, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_contains_nan_neon(const double *data, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_contains_nan_strided_neon(const double *data, Py_ssize_t size,
                                                Py_ssize_t step) noexcept
    Py_ssize_t nvarray_nonzero_strided_neon(const double *data, Py_ssize_t size,
                                           Py_ssize_t step) noexcept
    Py_ssize_t nvarray_arithmetic_strided_neon(const double *left, const double *right,
                                              double *out, Py_ssize_t size,
                                              Py_ssize_t left_step, Py_ssize_t right_step,
                                              Py_ssize_t out_step, int op) noexcept
    int nvarray_has_ordered_arithmetic() noexcept
    void nvarray_masked_ordered_arithmetic(
        const double *left, const double *right, double *out, const unsigned char *mask,
        Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step,
        Py_ssize_t out_step, Py_ssize_t mask_step, int op) noexcept
    Py_ssize_t nvarray_nonzero_divisors_neon(const double *data, Py_ssize_t size) noexcept
    Py_ssize_t nvarray_where_float_neon(const double *left, const double *right,
                                      const unsigned char *condition, double *out,
                                      Py_ssize_t size, Py_ssize_t right_step) noexcept
    Py_ssize_t nvarray_where_strided_64(const void *left, const void *right,
                                      const unsigned char *condition, void *out,
                                      Py_ssize_t size, Py_ssize_t left_step,
                                      Py_ssize_t right_step, Py_ssize_t condition_step) noexcept
    Py_ssize_t nvarray_where_mixed_64(const void *left, const void *right,
                                      const void *condition, void *out,
                                      Py_ssize_t size, Py_ssize_t left_step,
                                      Py_ssize_t right_step, Py_ssize_t condition_step,
                                      int left_bool, int right_bool, int float_output,
                                      int left_float, int bool_condition, int float_condition) noexcept
    Py_ssize_t nvarray_where_numeric_condition_64(const void *left, const void *right,
                                                  const void *condition, void *out,
                                                  Py_ssize_t size, Py_ssize_t left_step,
                                                  Py_ssize_t right_step, Py_ssize_t condition_step,
                                                  int float_condition) noexcept
    void nvarray_where_numeric_condition_bool(
        const unsigned char *left, const unsigned char *right, const void *condition,
        unsigned char *out, Py_ssize_t size, Py_ssize_t left_step, Py_ssize_t right_step,
        Py_ssize_t condition_step, int float_condition) noexcept
    Py_ssize_t nvarray_pair_extreme_neon(const double *left, const double *right,
                                         double *out, Py_ssize_t size, int op,
                                         int *signaling) noexcept
    Py_ssize_t nvarray_scalar_extreme_neon(const double *left, const double *right,
                                            double *out, Py_ssize_t size,
                                            Py_ssize_t left_step, Py_ssize_t right_step,
                                            int op, int *signaling) noexcept
    Py_ssize_t nvarray_sign_neon(const double *source, double *target,
                               Py_ssize_t size, int *signaling) noexcept
    void nvarray_cross_float(const double *a, const double *b,
                            double *out, Py_ssize_t vectors) noexcept

cdef extern from "fenv.h":
    ctypedef int fexcept_t
    int FE_INVALID
    int FE_DIVBYZERO
    int FE_OVERFLOW
    int fegetexceptflag(fexcept_t *flagp, int excepts)
    int feclearexcept(int excepts)
    int fetestexcept(int excepts)
    int fesetexceptflag(const fexcept_t *flagp, int excepts)
    int feraiseexcept(int excepts)

import operator
import sys
import math
import builtins
import warnings
import itertools


cdef enum:
    FLOAT = 0
    INT = 1
    BOOL = 2


cdef int _dtype_code(object dtype) except -1:
    if dtype is None or dtype is float:
        return FLOAT
    if dtype is int:
        return INT
    if dtype is bool:
        return BOOL
    if dtype == "float64" or dtype == "float":
        return FLOAT
    if dtype == "int64" or dtype == "int":
        return INT
    if dtype == "bool":
        return BOOL
    raise TypeError(f"unsupported dtype: {dtype!r}")


cdef object _dtype_object(int dtype):
    if dtype == FLOAT:
        return float
    if dtype == INT:
        return int
    return bool


cdef Py_ssize_t _itemsize(int dtype) noexcept:
    return 1 if dtype == BOOL else 8


cdef void _copy_strided_bytes(char *source, char *target, Py_ssize_t size,
                              Py_ssize_t step, Py_ssize_t width) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        memcpy(target, source, size * width)
    elif width == 8:
        if step == 2:
            for i in range(size):
                memcpy(target + i * 8, source + i * 16, 8)
        elif step == -1:
            for i in range(size):
                memcpy(target + i * 8, source - i * 8, 8)
        else:
            for i in range(size):
                memcpy(target + i * 8, source + i * step * 8, 8)
    elif step == 2:
        for i in range(size): target[i] = source[i * 2]
    elif step == -1:
        for i in range(size): target[i] = source[-i]
    else:
        for i in range(size): target[i] = source[i * step]


cdef tuple _shape_tuple(object dimensions):
    cdef list shape = []
    cdef object value
    cdef Py_ssize_t dim
    for value in dimensions:
        dim = operator.index(value)
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        shape.append(dim)
    if len(shape) > 4 or not shape:
        raise ValueError("arrays must have one to four dimensions")
    return tuple(shape)


cdef Py_ssize_t _shape_size(tuple shape) except -1:
    cdef Py_ssize_t size = 1
    cdef Py_ssize_t dim
    for dim in shape:
        if dim and size > sys.maxsize // dim:
            raise OverflowError("array is too large")
        size *= dim
    return size


cdef tuple _contiguous_strides(tuple shape):
    cdef list strides = [1] * len(shape)
    cdef Py_ssize_t stride = 1
    cdef Py_ssize_t i
    for i in range(len(shape) - 1, -1, -1):
        strides[i] = stride
        stride *= shape[i]
    return tuple(strides)


# Owned inline data and an exported buffer are never needed at the same time.
cdef union _StorageMemory:
    Py_buffer buffer
    double floats[3]
    int64_t integers[3]
    unsigned char bytes[24]


@cython.freelist(8)
cdef class _Storage:
    cdef void *data
    cdef Py_ssize_t length
    cdef int kind
    cdef _StorageMemory memory
    cdef bint has_buffer
    cdef bint readonly

    def __cinit__(self):
        self.data = NULL

    cdef void allocate(self, Py_ssize_t length, int kind, bint zero_fill=True) except *:
        cdef Py_ssize_t width = _itemsize(kind)
        cdef Py_ssize_t count = length if length else 1
        if length > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if length <= 3:
            if kind == FLOAT:
                self.data = <void *>&self.memory.floats[0]
            elif kind == INT:
                self.data = <void *>&self.memory.integers[0]
            else:
                self.data = <void *>&self.memory.bytes[0]
            if zero_fill:
                memset(self.data, 0, count * width)
        elif zero_fill:
            self.data = calloc(count, width)
        else:
            self.data = malloc(count * width)
        if self.data == NULL:
            raise MemoryError()
        self.length = length
        self.kind = kind

    def __dealloc__(self):
        if self.has_buffer:
            PyBuffer_Release(&self.memory.buffer)
        elif self.data != NULL and self.data != <void *>&self.memory:
            free(self.data)


@cython.freelist(8)
cdef class nvarray:
    cdef _Storage _storage
    cdef tuple _shape
    cdef tuple _strides
    cdef Py_ssize_t _offset
    cdef Py_ssize_t _dims[4]
    cdef Py_ssize_t _steps[4]
    cdef Py_ssize_t _ndim

    def __init__(self, *dimensions, dtype=float):
        cdef Py_ssize_t dim
        if len(dimensions) == 1 and type(dimensions[0]) is int:
            dim = dimensions[0]
            if dim < 0:
                raise ValueError("negative dimensions are not allowed")
            self._shape = dimensions
            self._strides = (1,)
            self._ndim = 1
            self._dims[0] = dim
            self._steps[0] = 1
            self._offset = 0
            self._storage = _Storage()
            self._storage.allocate(dim, _dtype_code(dtype))
            return
        if len(dimensions) == 1 and isinstance(dimensions[0], (tuple, list)):
            dimensions = tuple(dimensions[0])
        self._shape = _shape_tuple(dimensions)
        self._strides = _contiguous_strides(self._shape)
        self._set_layout()
        self._offset = 0
        self._storage = _Storage()
        self._storage.allocate(_shape_size(self._shape), _dtype_code(dtype))

    @property
    def shape(self):
        return self._shape

    @property
    def ndim(self):
        return len(self._shape)

    @property
    def size(self):
        return _shape_size(self._shape)

    @property
    def dtype(self):
        return _dtype_object(self._storage.kind)

    @property
    def strides(self):
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        return tuple(s * width for s in self._strides)

    @property
    def readonly(self):
        return bool(self._storage.readonly)

    @property
    def T(self):
        return _view(self._storage, tuple(reversed(self._shape)),
                     tuple(reversed(self._strides)), self._offset)

    cdef void _set_layout(self) except *:
        cdef Py_ssize_t i
        self._ndim = len(self._shape)
        if self._ndim < 1 or self._ndim > 4:
            raise ValueError("arrays must have one to four dimensions")
        for i in range(self._ndim):
            self._dims[i] = self._shape[i]
            self._steps[i] = self._strides[i]

    @cython.cdivision(True)
    cdef Py_ssize_t _linear_offset(self, Py_ssize_t linear) noexcept:
        cdef Py_ssize_t i, dim, offset = self._offset
        for i in range(self._ndim - 1, -1, -1):
            dim = self._dims[i]
            offset += (linear % dim) * self._steps[i]
            linear //= dim
        return offset

    cdef object _get(self, Py_ssize_t offset):
        if self._storage.kind == FLOAT:
            return (<double *>self._storage.data)[offset]
        if self._storage.kind == INT:
            return (<int64_t *>self._storage.data)[offset]
        return bool((<unsigned char *>self._storage.data)[offset])

    cdef void _set(self, Py_ssize_t offset, object value) except *:
        cdef long long integer
        if self._storage.kind == FLOAT:
            (<double *>self._storage.data)[offset] = PyFloat_AsDouble(value)
        elif self._storage.kind == INT:
            integer = PyLong_AsLongLong(int(value))
            (<int64_t *>self._storage.data)[offset] = integer
        else:
            (<unsigned char *>self._storage.data)[offset] = bool(value)

    cdef inline Py_ssize_t _scalar_offset(self, object key) except? -1:
        cdef Py_ssize_t index = key
        cdef Py_ssize_t dim = self._dims[0]
        if index < 0:
            index += dim
        if index < 0 or index >= dim:
            raise IndexError("array index out of range")
        return self._offset + index * self._steps[0]

    cdef inline void _set_scalar(self, Py_ssize_t offset, object value) except *:
        self._set(offset, value)

    def __len__(self):
        return self._shape[0]

    def __iter__(self):
        if type(self) is nvarray:
            return _QArrayIterator(self, False)
        return PySeqIter_New(self)

    def __reversed__(self):
        if type(self) is not nvarray:
            return reversed(_ReverseSequence(self))
        return _QArrayIterator(self, True)

    def __contains__(self, value):
        cdef nvarray matches
        cdef Py_ssize_t i
        cdef double scalar
        cdef bint found
        if self._storage.kind == FLOAT and type(value) in (float, bool):
            scalar = PyFloat_AsDouble(value)
            if self._ndim == 1:
                if self._steps[0] == 1:
                    found = False
                    for i in range(self._dims[0]):
                        found |= (
                            (<double *>self._storage.data)[self._offset + i] == scalar
                        )
                    return found
                for i in range(self._dims[0]):
                    if (<double *>self._storage.data)[self._offset + i * self._steps[0]] == scalar:
                        return True
                return False
            for i in range(self.size):
                if _read_double(self._storage, self._linear_offset(i)) == scalar:
                    return True
            return False
        if isinstance(value, nvarray) or type(value) in (int, float, bool):
            matches = _as_array(_binary(self, value, 10))
            for i in range(matches.size):
                if _read_int(matches._storage, matches._linear_offset(i)):
                    return True
            return False
        for i in range(self.size):
            if self._get(self._linear_offset(i)) == value:
                return True
        return False

    def __bool__(self):
        if _shape_size(self._shape) != 1:
            raise ValueError("the truth value of an array with size other than one is ambiguous")
        return bool(self._get(self._offset))

    def __getitem__(self, key):
        if self._ndim == 1 and type(key) is int:
            return self._get(self._scalar_offset(key))
        if self._ndim == 2 and type(key) is int:
            return _row_view(self, self._scalar_offset(key))
        if self._ndim > 1 and type(key) is int:
            return _view(self._storage, self._shape[1:], self._strides[1:],
                         self._scalar_offset(key))
        if _has_advanced_index(key):
            return _gather(self, key)
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            return selected
        return self._get(selected)

    def __setitem__(self, key, value):
        self._require_writable()
        if self._ndim == 1 and type(key) is int:
            self._set_scalar(self._scalar_offset(key), value)
            return
        if _has_advanced_index(key):
            _scatter(self, key, value)
            return
        cdef object selected = self._select(key)
        if isinstance(selected, nvarray):
            (<nvarray>selected)._assign(value)
        else:
            self._set_scalar(selected, value)

    cdef object _select(self, object key):
        cdef tuple keys
        cdef list expanded = []
        cdef list shape = []
        cdef list strides = []
        cdef Py_ssize_t axis = 0
        cdef Py_ssize_t offset = self._offset
        cdef Py_ssize_t index, dim, stride, start, stop, step
        cdef object part
        cdef bint has_ellipsis = False
        if not isinstance(key, tuple):
            key = (key,)
        keys = key
        for part in keys:
            if part is Ellipsis:
                if has_ellipsis:
                    raise IndexError("an index can only have a single ellipsis")
                has_ellipsis = True
                expanded.extend([slice(None)] * (len(self._shape) - builtins.sum(
                    1 for p in keys if p is not None and p is not Ellipsis
                )))
            else:
                expanded.append(part)
        while builtins.sum(1 for p in expanded if p is not None) < len(self._shape):
            expanded.append(slice(None))
        for part in expanded:
            if part is None:
                shape.append(1)
                strides.append(0)
                continue
            if axis >= len(self._shape):
                raise IndexError("too many indices for array")
            dim = self._shape[axis]
            stride = self._strides[axis]
            axis += 1
            if isinstance(part, slice):
                start, stop, step = part.indices(dim)
                shape.append(len(range(start, stop, step)))
                strides.append(stride * step)
                offset += start * stride
            else:
                if isinstance(part, bool):
                    raise IndexError("scalar Boolean indices are not supported")
                index = operator.index(part)
                if index < 0:
                    index += dim
                if index < 0 or index >= dim:
                    raise IndexError("array index out of range")
                offset += index * stride
        if len(shape) > 4:
            raise IndexError("arrays support at most four dimensions")
        if not shape:
            return offset
        return _view(self._storage, tuple(shape), tuple(strides), offset)

    cdef void _require_writable(self) except *:
        if self._storage.readonly:
            raise ValueError("array is read-only")

    cdef void _assign(self, object value) except *:
        cdef Py_ssize_t i, size = _shape_size(self._shape)
        cdef Py_ssize_t width
        cdef nvarray other
        self._require_writable()
        if isinstance(value, nvarray):
            other = value
            if _broadcast_shape(self._shape, other._shape) != self._shape:
                raise ValueError("assignment value cannot be broadcast to target shape")
            if self._shape == other._shape and self._storage.kind == other._storage.kind:
                if size == 0:
                    return
                width = _itemsize(self._storage.kind)
                if _is_contiguous(self) and _is_contiguous(other):
                    memmove(<char *>self._storage.data + self._offset * width,
                            <char *>other._storage.data + other._offset * width, size * width)
                    return
                if self._storage is not other._storage:
                    for i in range(size):
                        memcpy(<char *>self._storage.data + self._linear_offset(i) * width,
                               <char *>other._storage.data + other._linear_offset(i) * width, width)
                    return
            # Copy first so overlapping views behave like NumPy assignments.
            value = [other._get(_fast_broadcast_offset(other, self, i)) for i in range(size)]
            for i in range(size):
                self._set(self._linear_offset(i), value[i])
        elif isinstance(value, (tuple, list)):
            other = array(value, dtype=self.dtype)
            self._assign(other)
        else:
            for i in range(size):
                self._set(self._linear_offset(i), value)

    def tolist(self):
        return _to_list(self, self._offset, 0)

    def copy(self):
        return _copy_array(self)

    def astype(self, dtype):
        # Every element is written before the result is returned.
        cdef int kind = _dtype_code(dtype)
        cdef nvarray result
        cdef Py_ssize_t i, offset, row, inner, rows, step
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _shape_size(self._shape)
        cdef double *source
        cdef int64_t *target
        cdef unsigned char *bool_target
        cdef fexcept_t saved_invalid
        cdef int invalid
        if self._storage.kind == kind:
            result = _copy_array(self)
            if kind != FLOAT or not _contains_nan(<double *>result._storage.data, size):
                return result
        else:
            result = _new_array(self._shape, kind, False)
        if size and self._storage.kind == FLOAT and result._storage.kind == INT:
            if self._ndim == 1 and 2 <= size <= 3 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
                source = <double *>self._storage.data + self._offset
                for i in range(size):
                    if _float_magnitude_bits(source[i * self._steps[0]]) >= <uint64_t>0x43e0000000000000:
                        break
                else:
                    target = <int64_t *>result._storage.data
                    for i in range(size):
                        target[i] = <int64_t>source[i * self._steps[0]]
                    return result
            if fegetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not save floating-point exception state")
            if feclearexcept(FE_INVALID) != 0:
                raise RuntimeError("could not clear floating-point exception state")
            target = <int64_t *>result._storage.data
            if _is_contiguous(self):
                source = <double *>self._storage.data + self._offset
                for i in range(size):
                    target[i] = <int64_t>source[i]
            else:
                source = <double *>self._storage.data
                inner = self._dims[self._ndim - 1]
                rows = size // inner
                step = self._steps[self._ndim - 1]
                for row in range(rows):
                    offset = self._linear_offset(row * inner)
                    for i in range(inner):
                        target[row * inner + i] = <int64_t>source[offset + i * step]
            invalid = fetestexcept(FE_INVALID)
            if fesetexceptflag(&saved_invalid, FE_INVALID) != 0:
                raise RuntimeError("could not restore floating-point exception state")
            if invalid:
                warnings.warn("invalid value encountered in cast", RuntimeWarning, stacklevel=2)
            return result
        if size and (kind == BOOL or self._storage.kind == BOOL):
            inner = self._dims[self._ndim - 1]
            rows = size // inner
            step = self._steps[self._ndim - 1]
            for row in range(rows):
                offset = self._linear_offset(row * inner)
                if kind == BOOL:
                    bool_target = <unsigned char *>result._storage.data + row * inner
                    if self._storage.kind == FLOAT:
                        source = <double *>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = source[i * step] != 0
                    else:
                        target = <int64_t *>self._storage.data + offset
                        for i in range(inner):
                            bool_target[i] = target[i * step] != 0
                elif kind == FLOAT:
                    source = <double *>result._storage.data + row * inner
                    for i in range(inner):
                        source[i] = (<unsigned char *>self._storage.data)[offset + i * step]
                else:
                    target = <int64_t *>result._storage.data + row * inner
                    for i in range(inner):
                        target[i] = (<unsigned char *>self._storage.data)[offset + i * step]
            return result
        for i in range(size):
            result._set(i, self._get(self._linear_offset(i)))
        return result

    def reshape(self, *shape):
        cdef Py_ssize_t inferred = -1
        cdef Py_ssize_t known = 1
        cdef Py_ssize_t i, dim
        cdef Py_ssize_t first, second, stride
        cdef list dims
        cdef nvarray source = self
        cdef nvarray result
        if len(shape) == 1 and isinstance(shape[0], (tuple, list)):
            shape = tuple(shape[0])
        if len(shape) == 2 and type(shape[0]) is int and type(shape[1]) is int:
            first = shape[0]
            if first >= 0:
                second = shape[1]
            else:
                second = -1
            if (first >= 0 and second >= 0
                    and (first == 0 or second <= PY_SSIZE_T_MAX // first)
                    and first * second == (self._dims[0] if self._ndim == 1 else _shape_size(self._shape))):
                stride = 1
                for i in range(self._ndim - 1, -1, -1):
                    if self._steps[i] != stride:
                        break
                    if i:
                        if self._dims[i] and stride > PY_SSIZE_T_MAX // self._dims[i]:
                            break
                        stride *= self._dims[i]
                else:
                    result = nvarray.__new__(nvarray)
                    result._storage = self._storage
                    result._shape = shape
                    result._strides = (second, 1)
                    result._offset = self._offset
                    result._ndim = 2
                    result._dims[0] = first
                    result._dims[1] = second
                    result._steps[0] = second
                    result._steps[1] = 1
                    return result
        dims = [operator.index(value) for value in shape]
        if len(dims) > 4:
            raise ValueError("arrays support at most four dimensions")
        for i in range(len(dims)):
            dim = dims[i]
            if dim == -1:
                if inferred != -1:
                    raise ValueError("can only specify one unknown dimension")
                inferred = i
            elif dim < 0:
                raise ValueError("negative dimensions are not allowed")
        known = _shape_size(tuple(dim for dim in dims if dim != -1))
        if inferred != -1:
            if known == 0 or self.size % known:
                raise ValueError("cannot infer reshape dimensions")
            dims[inferred] = self.size // known
        if _shape_size(tuple(dims)) != self.size:
            raise ValueError("cannot reshape array to requested dimensions")
        if not dims:
            return self._get(self._offset)
        if self._strides != _contiguous_strides(self._shape):
            source = self.copy()
        return _view(source._storage, tuple(dims), _contiguous_strides(tuple(dims)), source._offset)

    def ravel(self):
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _shape_size(self._shape)
        cdef Py_ssize_t axis, stride = 1
        cdef nvarray result
        for axis in range(self._ndim - 1, -1, -1):
            if self._steps[axis] != stride:
                result = _copy_array(self)
                break
            if axis:
                if self._dims[axis] and stride > PY_SSIZE_T_MAX // self._dims[axis]:
                    result = _copy_array(self)
                    break
                stride *= self._dims[axis]
        else:
            result = nvarray.__new__(nvarray)
            result._storage = self._storage
            result._offset = self._offset
        if self._ndim == 1:
            result._shape = self._shape
        else:
            result._shape = (size,)
        result._strides = (1,)
        result._ndim = 1
        result._dims[0] = size
        result._steps[0] = 1
        return result

    def sum(self, axis=None, keepdims=False):
        return _reduce(self, axis, keepdims, 0)

    def min(self, axis=None, keepdims=False):
        return _reduce(self, axis, keepdims, 1)

    def max(self, axis=None, keepdims=False):
        return _reduce(self, axis, keepdims, 2)

    def all(self, axis=None, keepdims=False):
        return _reduce(self, axis, keepdims, 3)

    def __add__(a, b):
        return _binary(a, b, 0)

    def __radd__(self, other):
        return _binary(other, self, 0)

    def __sub__(a, b):
        return _binary(a, b, 1)

    def __rsub__(self, other):
        return _binary(other, self, 1)

    def __mul__(a, b):
        return _binary(a, b, 2)

    def __rmul__(self, other):
        return _binary(other, self, 2)

    def __truediv__(a, b):
        return _binary(a, b, 3)

    def __rtruediv__(self, other):
        return _binary(other, self, 3)

    def __floordiv__(a, b):
        return _binary(a, b, 14)

    def __rfloordiv__(self, other):
        return _binary(other, self, 14)

    def __mod__(a, b):
        return _binary(a, b, 4)

    def __rmod__(self, other):
        return _binary(other, self, 4)

    def __pow__(a, b, modulo):
        if modulo is not None:
            raise TypeError("modular array exponentiation is not supported")
        return _binary(a, b, 5)

    def __rpow__(self, other):
        return _binary(other, self, 5)

    def __and__(a, b):
        return _binary(a, b, 6)

    def __rand__(self, other):
        return _binary(other, self, 6)

    def __or__(a, b):
        return _binary(a, b, 7)

    def __ror__(self, other):
        return _binary(other, self, 7)

    def __xor__(a, b):
        return _binary(a, b, 15)

    def __rxor__(self, other):
        return _binary(other, self, 15)

    def __lshift__(a, b):
        return _binary(a, b, 16)

    def __rlshift__(self, other):
        return _binary(other, self, 16)

    def __rshift__(a, b):
        return _binary(a, b, 17)

    def __rrshift__(self, other):
        return _binary(other, self, 17)

    def __divmod__(a, b):
        return divmod(a, b)

    def __rdivmod__(self, other):
        return divmod(other, self)

    def __richcmp__(a, b, int op):
        return _binary(a, b, 8 + op)

    def __neg__(self):
        return _unary(self, 0)

    def __pos__(self):
        return _unary(self, 3)

    def __abs__(self):
        return _unary(self, 1)

    def __invert__(self):
        return _unary(self, 2)

    def __iadd__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 0) or _inplace_integer_binary(self, value, 0):
            return self
        self._inplace(_binary(self, value, 0))
        return self

    def __isub__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 1) or _inplace_integer_binary(self, value, 1):
            return self
        self._inplace(_binary(self, value, 1))
        return self

    def __imul__(self, value):
        self._require_writable()
        if _inplace_float_binary(self, value, 2) or _inplace_integer_binary(self, value, 2):
            return self
        self._inplace(_binary(self, value, 2))
        return self

    def __itruediv__(self, value):
        self._require_writable()
        if self._storage.kind != FLOAT:
            raise TypeError("in-place division requires a float array")
        if _inplace_float_binary(self, value, 3):
            return self
        self._assign(_binary(self, value, 3))
        return self

    def __ifloordiv__(self, value):
        self._require_writable()
        self._inplace(_binary(self, value, 14))
        return self

    def __imod__(self, value):
        self._require_writable()
        self._inplace(_binary(self, value, 4))
        return self

    def __ipow__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 5):
            return self
        self._inplace(_binary(self, value, 5))
        return self

    def __iand__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 6):
            return self
        self._inplace(_binary(self, value, 6))
        return self

    def __ior__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 7):
            return self
        self._inplace(_binary(self, value, 7))
        return self

    def __ixor__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 15):
            return self
        self._inplace(_binary(self, value, 15))
        return self

    def __ilshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 16):
            return self
        self._inplace(_binary(self, value, 16))
        return self

    def __irshift__(self, value):
        self._require_writable()
        if _inplace_integer_scalar(self, value, 17):
            return self
        self._inplace(_binary(self, value, 17))
        return self

    cdef void _inplace(self, object result) except *:
        cdef nvarray other = _as_array(result)
        if self._storage.kind != FLOAT and other._storage.kind == FLOAT:
            raise TypeError("cannot cast float result to integer or Boolean array in-place")
        if self._storage.kind == BOOL and other._storage.kind != BOOL:
            raise TypeError("cannot cast numeric result to Boolean array in-place")
        self._assign(other)

    def __matmul__(a, b):
        if _is_scalar_input(a) or _is_scalar_input(b):
            raise ValueError("matrix multiplication requires at least one dimension")
        if isinstance(a, nvarray) and a.ndim > 2 or isinstance(b, nvarray) and b.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(a, b)

    def __rmatmul__(self, other):
        if _is_scalar_input(other):
            raise ValueError("matrix multiplication requires at least one dimension")
        if self.ndim > 2 or isinstance(other, nvarray) and other.ndim > 2:
            raise NotImplementedError("batched matrix multiplication is not supported")
        return dot(other, self)

    def tobytes(self):
        cdef Py_ssize_t size = self._dims[0] if self._ndim == 1 else _shape_size(self._shape)
        cdef Py_ssize_t width = _itemsize(self._storage.kind)
        cdef object result
        if size == 0:
            return b""
        if size > PY_SSIZE_T_MAX // width:
            raise OverflowError("array is too large")
        if _is_contiguous(self):
            return PyBytes_FromStringAndSize(
                <char *>self._storage.data + self._offset * width, size * width,
            )
        result = PyBytes_FromStringAndSize(NULL, size * width)
        _copy_strided_to_contiguous(self, PyBytes_AS_STRING(result), size, width)
        return result

    def __repr__(self):
        return f"nvarray({self.tolist()!r}, dtype={self.dtype.__name__})"


cdef void _copy_strided_to_contiguous(nvarray value, char *target,
                                      Py_ssize_t size, Py_ssize_t width) noexcept:
    cdef Py_ssize_t inner = value._dims[value._ndim - 1]
    cdef Py_ssize_t rows = size // inner
    cdef Py_ssize_t row, axis, offset = value._offset
    cdef Py_ssize_t indices[4]
    for axis in range(value._ndim):
        indices[axis] = 0
    for row in range(rows):
        _copy_strided_bytes(<char *>value._storage.data + offset * width,
                            target + row * inner * width, inner,
                            value._steps[value._ndim - 1], width)
        if row + 1 == rows:
            break
        for axis in range(value._ndim - 2, -1, -1):
            if indices[axis] + 1 < value._dims[axis]:
                indices[axis] += 1
                offset += value._steps[axis]
                break
            offset -= indices[axis] * value._steps[axis]
            indices[axis] = 0


cdef nvarray _copy_array(nvarray value):
    cdef nvarray result = _new_array(value._shape, value._storage.kind, False)
    cdef Py_ssize_t size = value._dims[0] if value._ndim == 1 else _shape_size(value._shape)
    cdef Py_ssize_t width = _itemsize(value._storage.kind)
    if size:
        if _is_contiguous(value):
            memcpy(result._storage.data,
                   <char *>value._storage.data + value._offset * width, size * width)
        else:
            _copy_strided_to_contiguous(value, <char *>result._storage.data, size, width)
    return result


cdef nvarray _view(_Storage storage, tuple shape, tuple strides, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._storage = storage
    result._shape = shape
    result._strides = strides
    result._set_layout()
    result._offset = offset
    return result


cdef nvarray _row_view(nvarray source, Py_ssize_t offset):
    cdef nvarray result = nvarray.__new__(nvarray)
    result._storage = source._storage
    if source._dims[1] == 2:
        result._shape = (2,)
    elif source._dims[1] == 3:
        result._shape = (3,)
    else:
        result._shape = source._shape[1:]
    result._strides = (1,) if source._steps[1] == 1 else source._strides[1:]
    result._ndim = 1
    result._dims[0] = source._dims[1]
    result._steps[0] = source._steps[1]
    result._offset = offset
    return result


cdef class _QArrayIterator:
    cdef nvarray source
    cdef tuple parent_shape, parent_strides, shape, strides
    cdef Py_ssize_t index, step

    def __init__(self, nvarray source, bint reverse):
        self.source = source
        self.parent_shape = source._shape
        self.parent_strides = source._strides
        self.shape = source._shape[1:]
        self.strides = source._strides[1:]
        self.step = -1 if reverse else 1
        self.index = source._dims[0] - 1 if reverse else 0

    def __iter__(self):
        return self

    def __next__(self):
        cdef nvarray source = self.source
        cdef object result
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            self.source = None
            raise StopIteration
        if source._shape is not self.parent_shape or source._strides is not self.parent_strides:
            self.parent_shape = source._shape
            self.parent_strides = source._strides
            self.shape = source._shape[1:]
            self.strides = source._strides[1:]
        if len(self.shape) == 0:
            result = source._get(source._offset + self.index * source._steps[0])
        else:
            result = _view(source._storage, self.shape, self.strides,
                           source._offset + self.index * source._steps[0])
        self.index += self.step
        return result

    def __length_hint__(self):
        cdef nvarray source = self.source
        if source is None or self.index < 0 or self.index >= source._dims[0]:
            return 0
        return self.index + 1 if self.step < 0 else source._dims[0] - self.index


cdef class _ReverseSequence:
    cdef object source

    def __init__(self, source):
        self.source = source

    def __len__(self):
        return len(self.source)

    def __getitem__(self, index):
        return self.source[index]


cdef nvarray _new_array(tuple shape, int dtype, bint zero_fill=True):
    cdef nvarray result = nvarray.__new__(nvarray)
    if not shape:
        raise ValueError("arrays must have one to four dimensions")
    result._shape = shape
    if len(shape) == 1:
        result._strides = (1,)
        result._ndim = 1
        result._dims[0] = shape[0]
        result._steps[0] = 1
    else:
        result._strides = _contiguous_strides(shape)
        result._set_layout()
    result._offset = 0
    result._storage = _Storage()
    result._storage.allocate(
        result._dims[0] if result._ndim == 1 and result._dims[0] >= 0 else _shape_size(shape),
        dtype, zero_fill,
    )
    return result


cdef object _to_list(nvarray value, Py_ssize_t offset, Py_ssize_t axis):
    cdef Py_ssize_t i, n, step
    cdef list result
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    if axis == len(value._shape):
        return value._get(offset)
    if axis == value._ndim - 1:
        n = value._dims[axis]
        step = value._steps[axis]
        result = PyList_New(n)
        if not n:
            return result
        # The constructors return a new reference, which PyList_SET_ITEM consumes.
        if value._storage.kind == FLOAT:
            floats = <double *>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(<PyObject *>result, i, _PyFloat_FromDouble(floats[i * step]))
        elif value._storage.kind == INT:
            ints = <int64_t *>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(<PyObject *>result, i, _PyLong_FromLongLong(ints[i * step]))
        else:
            bools = <unsigned char *>value._storage.data + offset
            for i in range(n):
                _PyList_SET_ITEM(<PyObject *>result, i, _PyBool_FromLong(bools[i * step]))
        return result
    return [_to_list(value, offset + i * value._steps[axis], axis + 1)
            for i in range(value._shape[axis])]


cdef tuple _nested_shape(object value):
    cdef tuple child_shape
    cdef object child
    if not isinstance(value, (tuple, list)):
        return ()
    if not value:
        return (0,)
    child_shape = _nested_shape(value[0])
    for child in value[1:]:
        if _nested_shape(child) != child_shape:
            raise ValueError("array input must be rectangular")
    return (len(value),) + child_shape


cdef void _flatten(object value, list out) except *:
    cdef object child
    if isinstance(value, (tuple, list)):
        for child in value:
            _flatten(child, out)
    else:
        out.append(value)


def from_buffer(value):
    """Create a read-only float64 view of a compatible Python buffer."""
    cdef _Storage storage = _Storage()
    cdef Py_ssize_t i, dim, stride
    cdef list shape, strides
    cdef bytes format
    PyObject_GetBuffer(value, &storage.memory.buffer, PyBUF_FULL_RO)
    storage.has_buffer = True
    if storage.memory.buffer.ndim < 1 or storage.memory.buffer.ndim > 4:
        raise ValueError("arrays must have one to four dimensions")
    if storage.memory.buffer.format == NULL:
        raise TypeError("buffer must contain native float64 values")
    format = storage.memory.buffer.format
    if (format not in (b"d", b"@d", b"=d",
                       b"<d" if sys.byteorder == "little" else b">d")
            or storage.memory.buffer.itemsize != sizeof(double)):
        raise TypeError("buffer must contain native float64 values")
    if storage.memory.buffer.shape == NULL:
        raise ValueError("buffer must provide a shape")
    if <uintptr_t>storage.memory.buffer.buf % sizeof(double) != 0:
        raise ValueError("buffer data must be aligned for float64")
    if storage.memory.buffer.ndim == 1:
        if storage.memory.buffer.suboffsets != NULL and storage.memory.buffer.suboffsets[0] >= 0:
            raise ValueError("indirect buffers are not supported")
        dim = storage.memory.buffer.shape[0]
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        stride = sizeof(double) if storage.memory.buffer.strides == NULL else storage.memory.buffer.strides[0]
        if stride % <Py_ssize_t>sizeof(double) != 0:
            raise ValueError("buffer strides must be aligned for float64")
        storage.length = dim
        storage.kind = FLOAT
        storage.readonly = True
        storage.data = storage.memory.buffer.buf
        return _view(storage, (dim,), (stride // <Py_ssize_t>sizeof(double),), 0)
    shape, strides = [], []
    for i in range(storage.memory.buffer.ndim):
        if storage.memory.buffer.suboffsets != NULL and storage.memory.buffer.suboffsets[i] >= 0:
            raise ValueError("indirect buffers are not supported")
        shape.append(storage.memory.buffer.shape[i])
        if storage.memory.buffer.strides == NULL:
            continue
        if storage.memory.buffer.strides[i] % <Py_ssize_t>sizeof(double) != 0:
            raise ValueError("buffer strides must be aligned for float64")
        strides.append(storage.memory.buffer.strides[i] // <Py_ssize_t>sizeof(double))
    shape_tuple = _shape_tuple(shape)
    if storage.memory.buffer.strides == NULL:
        strides = list(_contiguous_strides(shape_tuple))
    storage.length = _shape_size(shape_tuple)
    storage.kind = FLOAT
    storage.readonly = True
    storage.data = storage.memory.buffer.buf
    return _view(storage, shape_tuple, tuple(strides), 0)


def array(value, dtype=None):
    cdef nvarray result
    cdef list flat
    cdef tuple shape
    cdef Py_ssize_t i
    cdef int kind
    cdef object item, original_shape = None, original_dtype = None
    cdef double *floats
    if (type(value) in (tuple, list) and (dtype is None or dtype is float)):
        for item in value:
            if not PyFloat_CheckExact(item):
                break
        else:
            result = _new_array((len(value),), FLOAT, False)
            floats = <double *>result._storage.data
            for i in range(len(value)):
                floats[i] = PyFloat_AS_DOUBLE(value[i])
            return result
    flat = []
    if isinstance(value, nvarray):
        result = (<nvarray>value).copy()
        if dtype is not None and _dtype_code(dtype) != result._storage.kind:
            return result.astype(dtype)
        return result
    if not isinstance(value, (tuple, list)) and hasattr(value, "tolist"):
        original_shape = getattr(value, "shape", None)
        original_dtype = getattr(value, "dtype", None)
        value = value.tolist()
    if original_shape is None:
        original_shape = _nested_shape(value)
    shape = _shape_tuple(original_shape) if original_shape else ()
    _flatten(value, flat)
    if len(flat) != _shape_size(shape):
        raise ValueError("input shape does not match its values")
    if dtype is None:
        if not flat and str(original_dtype) in ("float64", "int64", "bool"):
            kind = _dtype_code(str(original_dtype))
        elif builtins.all(isinstance(item, bool) for item in flat) and flat:
            kind = BOOL
        elif builtins.all(isinstance(item, int) for item in flat) and flat:
            kind = INT
        else:
            kind = FLOAT
    else:
        kind = _dtype_code(dtype)
    if not shape:
        if kind == FLOAT:
            return float(flat[0])
        if kind == INT:
            return int(flat[0])
        return bool(flat[0])
    result = _new_array(shape, kind)
    for i in range(len(flat)):
        result._set(i, flat[i])
    return result


def _has_advanced_index(key):
    if not isinstance(key, tuple):
        key = (key,)
    return builtins.any(isinstance(part, (list, nvarray)) for part in key)


cdef nvarray _index_array(object value):
    if isinstance(value, list) and not value:
        return array(value, dtype=int)
    return _as_array(value)


cdef tuple _advanced_offsets(nvarray source, object key):
    cdef nvarray idx, mask
    cdef Py_ssize_t axis = 0, i, j, count, linear, coord, index, offset
    cdef tuple mask_shape, advanced_shape = ()
    cdef list keys, expanded = [], descriptors = [], advanced_positions = [], placement_positions = []
    cdef list basics = [], offsets = [], dims, coordinates, indexes
    cdef object part, item, output_coord
    cdef bint separated
    if not isinstance(key, tuple):
        key = (key,)
    keys = list(key)
    if builtins.sum(part is Ellipsis for part in keys) > 1:
        raise IndexError("an index can only have a single ellipsis")
    consumed = 0
    for part in keys:
        if part is None or part is Ellipsis:
            continue
        if isinstance(part, (list, nvarray)):
            idx = _index_array(part)
            consumed += idx.ndim if idx.dtype is bool else 1
        else:
            consumed += 1
    if consumed > source.ndim:
        raise IndexError("too many indices for array")
    for part in keys:
        if part is Ellipsis:
            expanded.extend([slice(None)] * (source.ndim - consumed))
        else:
            expanded.append(part)
    if not builtins.any(part is Ellipsis for part in keys):
        expanded.extend([slice(None)] * (source.ndim - consumed))
    for part in expanded:
        if part is None:
            descriptors.append(("basic", 0, [0]))
            basics.append(len(descriptors) - 1)
            continue
        if axis >= source.ndim:
            raise IndexError("too many indices for array")
        if isinstance(part, (list, nvarray)):
            idx = _index_array(part)
            if idx._storage.kind == BOOL:
                mask = idx
                mask_shape = source._shape[axis:axis + mask.ndim]
                if mask_shape != mask._shape:
                    raise IndexError("Boolean index shape does not match array")
                coordinates = [[] for _ in range(mask.ndim)]
                for i in range(mask.size):
                    if _read_int(mask._storage, mask._linear_offset(i)):
                        linear = i
                        for j in range(mask.ndim - 1, -1, -1):
                            coordinates[j].append(linear % <Py_ssize_t>mask._shape[j])
                            linear //= <Py_ssize_t>mask._shape[j]
                for item in coordinates:
                    idx = array(item, dtype=int)
                    descriptors.append(("advanced", source._strides[axis], idx, source._shape[axis]))
                    advanced_positions.append(len(descriptors) - 1)
                    placement_positions.append(len(descriptors) - 1)
                    advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                    axis += 1
            else:
                if idx._storage.kind != INT:
                    raise IndexError("array indices must be integers or Boolean")
                descriptors.append(("advanced", source._strides[axis], idx, source._shape[axis]))
                advanced_positions.append(len(descriptors) - 1)
                placement_positions.append(len(descriptors) - 1)
                advanced_shape = _broadcast_shape(advanced_shape, idx._shape)
                axis += 1
        elif isinstance(part, slice):
            indexes = list(range(*part.indices(source._shape[axis])))
            descriptors.append(("basic", source._strides[axis], indexes))
            basics.append(len(descriptors) - 1)
            axis += 1
        else:
            if isinstance(part, bool):
                raise IndexError("scalar Boolean indices are not supported")
            index = operator.index(part)
            if index < 0:
                index += <Py_ssize_t>source._shape[axis]
            if index < 0 or index >= <Py_ssize_t>source._shape[axis]:
                raise IndexError("array index out of range")
            descriptors.append(("scalar", source._strides[axis], index))
            placement_positions.append(len(descriptors) - 1)
            axis += 1
    separated = builtins.any(
        descriptors[i][0] == "basic"
        for i in range(placement_positions[0], placement_positions[len(placement_positions) - 1] + 1)
    )
    count = 0 if separated else builtins.sum(pos < placement_positions[0] for pos in basics)
    dims = [len(descriptors[pos][2]) for pos in basics]
    dims[count:count] = advanced_shape
    if len(dims) > 4:
        raise IndexError("indexed result exceeds four dimensions")
    for output_coord in itertools.product(*(range(dim) for dim in dims)):
        linear = 0
        for i in range(len(advanced_shape)):
            linear = linear * <Py_ssize_t>advanced_shape[i] + output_coord[count + i]
        offset = source._offset
        j = 0
        for item in descriptors:
            if item[0] == "scalar":
                offset += <Py_ssize_t>item[1] * <Py_ssize_t>item[2]
            elif item[0] == "basic":
                coord = output_coord[j if j < count else j + len(advanced_shape)]
                offset += <Py_ssize_t>item[1] * <Py_ssize_t>item[2][coord]
                j += 1
            else:
                idx = item[2]
                index = _read_int(idx._storage, _broadcast_offset(idx, advanced_shape, linear))
                if index < 0:
                    index += <Py_ssize_t>item[3]
                if index < 0 or index >= <Py_ssize_t>item[3]:
                    raise IndexError("array index out of range")
                offset += index * <Py_ssize_t>item[1]
        offsets.append(offset)
    return tuple(dims), offsets


cdef object _gather_columns(nvarray source, object key):
    cdef nvarray indices, normalized, result
    cdef Py_ssize_t start, stop, step, rows, columns, i, j, index
    cdef Py_ssize_t row_offset, row_step, column_step, width
    cdef int64_t *column_indices
    cdef char *src
    cdef char *dst
    if (source._ndim != 2 or not isinstance(key, tuple) or len(key) != 2
            or not isinstance(key[0], slice) or not isinstance(key[1], (list, nvarray))):
        return None
    indices = _index_array(key[1])
    if indices._ndim != 1 or indices._storage.kind != INT:
        return None
    PySlice_GetIndicesEx(key[0], source._dims[0], &start, &stop, &step, &rows)
    columns = indices._dims[0]
    if not rows:
        return None
    normalized = _new_array((columns,), INT, False)
    column_indices = <int64_t *>normalized._storage.data
    column_step = source._steps[1]
    for j in range(columns):
        index = _read_int(indices._storage, indices._linear_offset(j))
        if index < 0:
            index += source._dims[1]
        if index < 0 or index >= source._dims[1]:
            raise IndexError("array index out of range")
        column_indices[j] = index * column_step
    result = _new_array((rows, columns), source._storage.kind, False)
    width = _itemsize(source._storage.kind)
    row_offset = source._offset + start * source._steps[0]
    row_step = source._steps[0] * step if rows > 1 else 0
    src = <char *>source._storage.data
    dst = <char *>result._storage.data
    if width == 8 and columns == 2:
        for i in range(rows):
            memcpy(dst + (2 * i) * 8, src + (row_offset + column_indices[0]) * 8, 8)
            memcpy(dst + (2 * i + 1) * 8, src + (row_offset + column_indices[1]) * 8, 8)
            row_offset += row_step
    elif width == 8:
        for i in range(rows):
            for j in range(columns):
                memcpy(dst + (i * columns + j) * 8, src + (row_offset + column_indices[j]) * 8, 8)
            row_offset += row_step
    else:
        for i in range(rows):
            for j in range(columns):
                dst[i * columns + j] = src[row_offset + column_indices[j]]
            row_offset += row_step
    return result


cdef object _gather(nvarray source, object key):
    cdef tuple shape
    cdef list offsets
    cdef nvarray result
    cdef Py_ssize_t i
    cdef object fast_result = _gather_columns(source, key)
    if fast_result is not None:
        return fast_result
    shape, offsets = _advanced_offsets(source, key)
    result = _new_array(shape, source._storage.kind)
    for i in range(len(offsets)):
        result._set(i, source._get(offsets[i]))
    return result


cdef void _scatter(nvarray target, object key, object value) except *:
    cdef tuple shape
    cdef list offsets, values
    cdef nvarray other = _as_array(value)
    cdef Py_ssize_t i
    shape, offsets = _advanced_offsets(target, key)
    if _broadcast_shape(shape, other._shape) != shape:
        raise ValueError("assignment value cannot be broadcast to indexed shape")
    values = [other._get(_broadcast_offset(other, shape, i)) for i in range(len(offsets))]
    for i in range(len(offsets)):
        target._set(offsets[i], values[i])


cdef bint _is_scalar_input(object value):
    if isinstance(value, nvarray) or isinstance(value, (tuple, list)):
        return False
    if type(value) in (int, float, bool):
        return True
    return getattr(value, "shape", None) == ()


cdef object _scalar_result(nvarray result, bint scalar):
    if scalar and result.size == 1:
        return result._get(result._linear_offset(0))
    return result


cdef nvarray _as_array(object value):
    cdef object result
    if isinstance(value, nvarray):
        return value
    result = array(value)
    if isinstance(result, nvarray):
        return result
    return array([result])


cdef bint _broadcasts_to(nvarray source, nvarray target) noexcept:
    cdef Py_ssize_t axis, target_axis
    if source._ndim > target._ndim:
        return False
    for axis in range(source._ndim):
        target_axis = axis + target._ndim - source._ndim
        if source._dims[axis] != 1 and source._dims[axis] != target._dims[target_axis]:
            return False
    return True


cdef tuple _broadcast_shape(tuple a, tuple b):
    cdef Py_ssize_t ndim = builtins.max(len(a), len(b))
    cdef Py_ssize_t i, ai, bi
    cdef list shape = [1] * ndim
    for i in range(1, ndim + 1):
        ai = a[len(a) - i] if i <= len(a) else 1
        bi = b[len(b) - i] if i <= len(b) else 1
        if ai != bi and ai != 1 and bi != 1:
            raise ValueError(f"operands could not be broadcast together: {a} and {b}")
        shape[ndim - i] = bi if ai == 1 else ai
    return tuple(shape)


cdef Py_ssize_t _broadcast_offset(nvarray value, tuple shape, Py_ssize_t linear) except -1:
    cdef Py_ssize_t i, j, coordinate, dim
    cdef Py_ssize_t offset = value._offset
    for i in range(len(shape) - 1, -1, -1):
        dim = shape[i]
        coordinate = linear % dim
        linear //= dim
        j = i - (len(shape) - len(value._shape))
        if j >= 0 and value._shape[j] != 1:
            offset += coordinate * <Py_ssize_t>value._strides[j]
    return offset


@cython.cdivision(True)
cdef Py_ssize_t _fast_broadcast_offset(nvarray value, nvarray target, Py_ssize_t linear) noexcept:
    cdef Py_ssize_t i, j, coordinate, dim
    cdef Py_ssize_t offset = value._offset
    for i in range(target._ndim - 1, -1, -1):
        dim = target._dims[i]
        coordinate = linear % dim
        linear //= dim
        j = i - (target._ndim - value._ndim)
        if j >= 0 and value._dims[j] != 1:
            offset += coordinate * value._steps[j]
    return offset


cdef double _read_double(_Storage storage, Py_ssize_t offset) noexcept:
    if storage.kind == FLOAT:
        return (<double *>storage.data)[offset]
    if storage.kind == INT:
        return <double>(<int64_t *>storage.data)[offset]
    return <double>(<unsigned char *>storage.data)[offset]


cdef int64_t _read_int(_Storage storage, Py_ssize_t offset) noexcept:
    if storage.kind == BOOL:
        return (<unsigned char *>storage.data)[offset]
    return (<int64_t *>storage.data)[offset]


cdef void _write_double(_Storage storage, Py_ssize_t offset, double value) noexcept:
    (<double *>storage.data)[offset] = value


cdef void _write_int(_Storage storage, Py_ssize_t offset, int64_t value) noexcept:
    if storage.kind == BOOL:
        (<unsigned char *>storage.data)[offset] = value != 0
    else:
        (<int64_t *>storage.data)[offset] = value


cdef bint _is_contiguous(nvarray value) noexcept:
    cdef Py_ssize_t axis, stride = 1
    for axis in range(value._ndim - 1, -1, -1):
        if value._dims[axis] > 1 and value._steps[axis] != stride:
            return False
        stride *= value._dims[axis]
    return True


@cython.cdivision(True)
cdef bint _inplace_float_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef double scalar = 0.0
    cdef double *out
    cdef double *rhs
    if a._storage.kind != FLOAT or not _is_contiguous(a):
        return False
    if type(value) is int:
        scalar = <double>PyLong_AsLongLong(value)
    elif type(value) is float:
        scalar = PyFloat_AsDouble(value)
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if (b._storage.kind != FLOAT or a._shape != b._shape or not _is_contiguous(b)
                or (a._storage is b._storage and a._offset != b._offset)):
            return False
    else:
        return False
    size = _shape_size(a._shape)
    if size == 0:
        return True
    out = <double *>a._storage.data + a._offset
    if b is None:
        if op == 3 and scalar == 0:
            return False
        if op == 0:
            for i in range(size): out[i] += scalar
        elif op == 1:
            for i in range(size): out[i] -= scalar
        elif op == 2:
            for i in range(size): out[i] *= scalar
        else:
            for i in range(size): out[i] /= scalar
    else:
        rhs = <double *>b._storage.data + b._offset
        if op == 3:
            for i in range(size):
                if rhs[i] == 0:
                    return False
        if op == 0:
            for i in range(size): out[i] += rhs[i]
        elif op == 1:
            for i in range(size): out[i] -= rhs[i]
        elif op == 2:
            for i in range(size): out[i] *= rhs[i]
        else:
            for i in range(size): out[i] /= rhs[i]
    return True


cdef bint _inplace_integer_binary(nvarray a, object value, int op) except -1:
    cdef nvarray b = None
    cdef Py_ssize_t i, size
    cdef uint64_t scalar = 0
    cdef uint64_t *out
    cdef uint64_t *rhs
    cdef unsigned char *bool_out
    cdef unsigned char *bool_rhs
    if (a._storage.kind == FLOAT or not _is_contiguous(a)
            or (a._storage.kind == BOOL and op == 1)):
        return False
    if type(value) is int and a._storage.kind == INT:
        scalar = <uint64_t>PyLong_AsLongLong(value)
    elif type(value) is bool:
        scalar = value is True
    elif isinstance(value, nvarray):
        b = <nvarray>value
        if (b._storage.kind != a._storage.kind or a._shape != b._shape or not _is_contiguous(b)
                or (a._storage is b._storage and a._offset != b._offset)):
            return False
    else:
        return False
    size = _shape_size(a._shape)
    if size == 0:
        return True
    if a._storage.kind == INT:
        out = <uint64_t *>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size): out[i] += scalar
            elif op == 1:
                for i in range(size): out[i] -= scalar
            else:
                for i in range(size): out[i] *= scalar
        else:
            rhs = <uint64_t *>b._storage.data + b._offset
            if op == 0:
                for i in range(size): out[i] += rhs[i]
            elif op == 1:
                for i in range(size): out[i] -= rhs[i]
            else:
                for i in range(size): out[i] *= rhs[i]
    else:
        bool_out = <unsigned char *>a._storage.data + a._offset
        if b is None:
            if op == 0:
                for i in range(size): bool_out[i] |= <unsigned char>scalar
            else:
                for i in range(size): bool_out[i] &= <unsigned char>scalar
        else:
            bool_rhs = <unsigned char *>b._storage.data + b._offset
            if op == 0:
                for i in range(size): bool_out[i] |= bool_rhs[i]
            else:
                for i in range(size): bool_out[i] &= bool_rhs[i]
    return True


cdef bint _inplace_integer_scalar(nvarray a, object value, int op) except -1:
    cdef Py_ssize_t i, size
    cdef int64_t scalar
    cdef int64_t *data
    cdef uint64_t *unsigned_data
    cdef volatile double scalar_float
    if a._storage.kind != INT or not _is_contiguous(a) or type(value) not in (int, bool):
        return False
    scalar = PyLong_AsLongLong(value)
    scalar_float = <double>scalar
    size = _shape_size(a._shape)
    if not size:
        return True
    data = <int64_t *>a._storage.data + a._offset
    if op == 5:
        if scalar < 0:
            raise ValueError("integers to negative powers are not supported")
        if scalar == 2:
            unsigned_data = <uint64_t *>data
            for i in range(size):
                unsigned_data[i] *= unsigned_data[i]
        else:
            _contiguous_power_int(data, &scalar, data, size, 1, 0)
    elif op in (6, 7, 15):
        _scalar_bitwise(data, data, size, scalar, op)
    else:
        _contiguous_scalar_shift(data, data, size, scalar, op, False)
    return True


cdef void _float_scalar_loop(double *source, double *out, Py_ssize_t size,
                             double scalar, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 0:
            for i in range(size): out[i] = scalar + source[i]
        elif op == 1:
            for i in range(size): out[i] = scalar - source[i]
        else:
            for i in range(size): out[i] = scalar * source[i]
    else:
        if op == 0:
            for i in range(size): out[i] = source[i] + scalar
        elif op == 1:
            for i in range(size): out[i] = source[i] - scalar
        else:
            for i in range(size): out[i] = source[i] * scalar


cdef void _integer_scalar_loop(uint64_t *source, uint64_t *out, Py_ssize_t size,
                               uint64_t scalar, Py_ssize_t step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        for i in range(size): out[i] = source[i * step] + scalar
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = scalar - source[i * step]
        else:
            for i in range(size): out[i] = source[i * step] - scalar
    else:
        for i in range(size): out[i] = source[i * step] * scalar


cdef void _integer_scalar_rows(nvarray source, nvarray output, Py_ssize_t size,
                               uint64_t scalar, int op, bint reverse) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, source_step, output_step
    cdef uint64_t *src
    cdef uint64_t *dst
    if not size:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    source_step = source._steps[axis]
    output_step = output._steps[axis]
    for row in range(rows):
        src = <uint64_t *>source._storage.data + source._linear_offset(row * inner)
        dst = <uint64_t *>output._storage.data + output._linear_offset(row * inner)
        if output_step == 1:
            _integer_scalar_loop(src, dst, inner, scalar, source_step, op, reverse)
        elif op == 0:
            for i in range(inner): dst[i * output_step] = src[i * source_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner): dst[i * output_step] = scalar - src[i * source_step]
            else:
                for i in range(inner): dst[i * output_step] = src[i * source_step] - scalar
        else:
            for i in range(inner): dst[i * output_step] = src[i * source_step] * scalar


cdef void _float_scalar_compare(double *source, unsigned char *out, Py_ssize_t size,
                                double scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size): out[i] = source[i] < scalar
    elif op == 9:
        for i in range(size): out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(size): out[i] = source[i] == scalar
    elif op == 11:
        for i in range(size): out[i] = source[i] != scalar
    elif op == 12:
        for i in range(size): out[i] = source[i] > scalar
    else:
        for i in range(size): out[i] = source[i] >= scalar


cdef void _int_scalar_compare(int64_t *source, unsigned char *out, Py_ssize_t size,
                              int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size): out[i] = source[i] < scalar
    elif op == 9:
        for i in range(size): out[i] = source[i] <= scalar
    elif op == 10:
        for i in range(size): out[i] = source[i] == scalar
    elif op == 11:
        for i in range(size): out[i] = source[i] != scalar
    elif op == 12:
        for i in range(size): out[i] = source[i] > scalar
    else:
        for i in range(size): out[i] = source[i] >= scalar


ctypedef fused _comparison_type:
    double
    int64_t
    unsigned char


cdef void _array_compare(_comparison_type *left, _comparison_type *right,
                         unsigned char *out, Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i
    if op == 8:
        for i in range(size): out[i] = left[i] < right[i]
    elif op == 9:
        for i in range(size): out[i] = left[i] <= right[i]
    elif op == 10:
        for i in range(size): out[i] = left[i] == right[i]
    elif op == 11:
        for i in range(size): out[i] = left[i] != right[i]
    elif op == 12:
        for i in range(size): out[i] = left[i] > right[i]
    else:
        for i in range(size): out[i] = left[i] >= right[i]


ctypedef fused _bitwise_type:
    int64_t
    unsigned char


ctypedef fused _bitwise_result_type:
    int64_t
    unsigned char


@cython.cdivision(True)
cdef inline int64_t _shift_integer(int64_t value, int64_t count, int op) noexcept:
    if op == 16:
        if count < 0 or count >= 64:
            return 0
        return <int64_t>(<uint64_t>value << count)
    if count < 0 or count >= 63:
        return -1 if value < 0 else 0
    if value >= 0:
        return value >> count
    return ~((~value) >> count)


cdef void _masked_float_arithmetic(double *left, double *right, double *out,
                                   unsigned char *mask, Py_ssize_t size, int op,
                                   Py_ssize_t left_step, Py_ssize_t right_step,
                                   Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    cdef volatile double x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = left[i * left_step], right[i * right_step]
            if op == 0: out[i] = x + y
            elif op == 1: out[i] = x - y
            else: out[i] = x * y


cdef void _masked_integer_arithmetic(uint64_t *left, uint64_t *right, uint64_t *out,
                                     unsigned char *mask, Py_ssize_t size, int op,
                                     Py_ssize_t left_step, Py_ssize_t right_step,
                                     Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = left[i * left_step], right[i * right_step]
            if op == 0: out[i] = x + y
            elif op == 1: out[i] = x - y
            elif op == 2: out[i] = x * y
            elif op == 6: out[i] = x & y
            elif op == 7: out[i] = x | y
            elif op == 15: out[i] = x ^ y
            else: out[i] = <uint64_t>_shift_integer(<int64_t>x, <int64_t>y, op)


cdef void _masked_boolean_arithmetic(unsigned char *left, unsigned char *right,
                                     unsigned char *out, unsigned char *mask,
                                     Py_ssize_t size, int op, Py_ssize_t left_step,
                                     Py_ssize_t right_step, Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        if mask[i * mask_step]:
            if op in (0, 7): out[i] = left[i * left_step] | right[i * right_step]
            elif op in (2, 6): out[i] = left[i * left_step] & right[i * right_step]
            else: out[i] = left[i * left_step] ^ right[i * right_step]


cdef void _masked_compare(_comparison_type *left, _comparison_type *right,
                          unsigned char *out, unsigned char *mask,
                          Py_ssize_t size, int op, Py_ssize_t left_step,
                          Py_ssize_t right_step, Py_ssize_t mask_step) noexcept:
    cdef Py_ssize_t i
    cdef volatile _comparison_type x, y
    for i in range(size):
        if mask[i * mask_step]:
            x, y = left[i * left_step], right[i * right_step]
            if op == 8: out[i] = x < y
            elif op == 9: out[i] = x <= y
            elif op == 10: out[i] = x == y
            elif op == 11: out[i] = x != y
            elif op == 12: out[i] = x > y
            else: out[i] = x >= y


cdef void _contiguous_shift(int64_t *left, int64_t *right, int64_t *out,
                            Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i, start = 0
    if size >= 16:
        start = nvarray_shift_neon(left, right, out, size, op)
    if op == 16:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 16)
    else:
        for i in range(start, size):
            out[i] = _shift_integer(left[i], right[i], 17)


cdef void _contiguous_scalar_shift(int64_t *source, int64_t *out,
                                   Py_ssize_t size, int64_t scalar,
                                   int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 16:
            for i in range(size): out[i] = _shift_integer(scalar, source[i], 16)
        else:
            for i in range(size): out[i] = _shift_integer(scalar, source[i], 17)
    elif op == 16:
        for i in range(size): out[i] = _shift_integer(source[i], scalar, 16)
    else:
        for i in range(size): out[i] = _shift_integer(source[i], scalar, 17)


cdef void _array_bitwise(_bitwise_type *left, _bitwise_type *right,
                         _bitwise_type *out, Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i
    if op == 6:
        for i in range(size): out[i] = left[i] & right[i]
    elif op == 7:
        for i in range(size): out[i] = left[i] | right[i]
    else:
        for i in range(size): out[i] = left[i] ^ right[i]


cdef void _scalar_bitwise(_bitwise_type *source, _bitwise_result_type *out,
                          Py_ssize_t size, int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if op == 6:
        for i in range(size): out[i] = source[i] & scalar
    elif op == 7:
        for i in range(size): out[i] = source[i] | scalar
    else:
        for i in range(size): out[i] = source[i] ^ scalar


cdef void _strided_array_bitwise(_bitwise_type *left, _bitwise_type *right,
                                 _bitwise_type *out, Py_ssize_t size,
                                 Py_ssize_t left_step, Py_ssize_t right_step,
                                 int op) noexcept:
    cdef Py_ssize_t i
    if left_step == 1 and right_step == 1:
        _array_bitwise(left, right, out, size, op)
    elif left_step == 0 and right_step == 1:
        _scalar_bitwise(right, out, size, left[0], op)
    elif left_step == 1 and right_step == 0:
        _scalar_bitwise(left, out, size, right[0], op)
    elif left_step == 2 and right_step == 2:
        if op == 6:
            for i in range(size): out[i] = left[i * 2] & right[i * 2]
        elif op == 7:
            for i in range(size): out[i] = left[i * 2] | right[i * 2]
        else:
            for i in range(size): out[i] = left[i * 2] ^ right[i * 2]
    elif left_step == -1 and right_step == -1:
        if op == 6:
            for i in range(size): out[i] = left[-i] & right[-i]
        elif op == 7:
            for i in range(size): out[i] = left[-i] | right[-i]
        else:
            for i in range(size): out[i] = left[-i] ^ right[-i]
    elif op == 6:
        for i in range(size): out[i] = left[i * left_step] & right[i * right_step]
    elif op == 7:
        for i in range(size): out[i] = left[i * left_step] | right[i * right_step]
    else:
        for i in range(size): out[i] = left[i * left_step] ^ right[i * right_step]


cdef void _mixed_bitwise(int64_t *integers, unsigned char *booleans, int64_t *out,
                         Py_ssize_t size, Py_ssize_t int_step, Py_ssize_t bool_step,
                         int op) noexcept:
    cdef Py_ssize_t i
    if int_step == 1 and bool_step == 1:
        if op == 6:
            for i in range(size): out[i] = integers[i] & booleans[i]
        elif op == 7:
            for i in range(size): out[i] = integers[i] | booleans[i]
        else:
            for i in range(size): out[i] = integers[i] ^ booleans[i]
    elif int_step == 1 and bool_step == 0:
        _scalar_bitwise(integers, out, size, booleans[0], op)
    elif int_step == 0 and bool_step == 1:
        _scalar_bitwise(booleans, out, size, integers[0], op)
    elif op == 6:
        for i in range(size): out[i] = integers[i * int_step] & booleans[i * bool_step]
    elif op == 7:
        for i in range(size): out[i] = integers[i * int_step] | booleans[i * bool_step]
    else:
        for i in range(size): out[i] = integers[i * int_step] ^ booleans[i * bool_step]


cdef struct _BroadcastRows:
    Py_ssize_t inner, rows, ai, bi, step_a, step_b, ndim
    Py_ssize_t coordinates[4]
    Py_ssize_t a_steps[4]
    Py_ssize_t b_steps[4]
    Py_ssize_t dims[4]


cdef void _broadcast_rows_init(_BroadcastRows *it, nvarray a, nvarray b,
                               nvarray result, Py_ssize_t size) noexcept:
    cdef Py_ssize_t axis, source_axis
    it.inner = result._dims[result._ndim - 1]
    it.rows = size // it.inner if size else 0
    it.step_a = a._steps[a._ndim - 1] if a._dims[a._ndim - 1] != 1 else 0
    it.step_b = b._steps[b._ndim - 1] if b._dims[b._ndim - 1] != 1 else 0
    it.ai, it.bi, it.ndim = a._offset, b._offset, result._ndim
    for axis in range(result._ndim - 1):
        it.coordinates[axis] = 0
        it.dims[axis] = result._dims[axis]
        source_axis = axis - (result._ndim - a._ndim)
        it.a_steps[axis] = (a._steps[source_axis]
                            if source_axis >= 0 and a._dims[source_axis] != 1 else 0)
        source_axis = axis - (result._ndim - b._ndim)
        it.b_steps[axis] = (b._steps[source_axis]
                            if source_axis >= 0 and b._dims[source_axis] != 1 else 0)


cdef inline void _broadcast_rows_next(_BroadcastRows *it) noexcept:
    cdef Py_ssize_t axis
    # Advance the outer coordinates without per-row division.
    for axis in range(it.ndim - 2, -1, -1):
        it.coordinates[axis] += 1
        it.ai += it.a_steps[axis]
        it.bi += it.b_steps[axis]
        if it.coordinates[axis] < it.dims[axis]:
            break
        it.coordinates[axis] = 0
        it.ai -= it.dims[axis] * it.a_steps[axis]
        it.bi -= it.dims[axis] * it.b_steps[axis]


cdef void _broadcast_bitwise_arrays(nvarray a, nvarray b, nvarray result,
                                    Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t row
    cdef _BroadcastRows it
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT and b._storage.kind == INT:
            _strided_array_bitwise(<int64_t *>a._storage.data + it.ai,
                                   <int64_t *>b._storage.data + it.bi,
                                   <int64_t *>result._storage.data + row * it.inner,
                                   it.inner, it.step_a, it.step_b, op)
        elif a._storage.kind == BOOL and b._storage.kind == BOOL:
            _strided_array_bitwise(<unsigned char *>a._storage.data + it.ai,
                                   <unsigned char *>b._storage.data + it.bi,
                                   <unsigned char *>result._storage.data + row * it.inner,
                                   it.inner, it.step_a, it.step_b, op)
        elif a._storage.kind == INT:
            _mixed_bitwise(<int64_t *>a._storage.data + it.ai,
                           <unsigned char *>b._storage.data + it.bi,
                           <int64_t *>result._storage.data + row * it.inner,
                           it.inner, it.step_a, it.step_b, op)
        else:
            _mixed_bitwise(<int64_t *>b._storage.data + it.bi,
                           <unsigned char *>a._storage.data + it.ai,
                           <int64_t *>result._storage.data + row * it.inner,
                           it.inner, it.step_b, it.step_a, op)
        _broadcast_rows_next(&it)


cdef void _strided_scalar_bitwise(_bitwise_type *source, _bitwise_result_type *out,
                                  Py_ssize_t size, Py_ssize_t step,
                                  int64_t scalar, int op) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        if op == 6:
            for i in range(size): out[i] = source[i] & scalar
        elif op == 7:
            for i in range(size): out[i] = source[i] | scalar
        else:
            for i in range(size): out[i] = source[i] ^ scalar
    elif step == 2:
        if op == 6:
            for i in range(size): out[i] = source[i * 2] & scalar
        elif op == 7:
            for i in range(size): out[i] = source[i * 2] | scalar
        else:
            for i in range(size): out[i] = source[i * 2] ^ scalar
    elif step == -1:
        if op == 6:
            for i in range(size): out[i] = source[-i] & scalar
        elif op == 7:
            for i in range(size): out[i] = source[-i] | scalar
        else:
            for i in range(size): out[i] = source[-i] ^ scalar
    elif op == 6:
        for i in range(size): out[i] = source[i * step] & scalar
    elif op == 7:
        for i in range(size): out[i] = source[i * step] | scalar
    else:
        for i in range(size): out[i] = source[i * step] ^ scalar


cdef void _strided_bitwise_arrays(nvarray a, nvarray b, nvarray result,
                                  Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t inner, row, rows, ai, bi, step_a, step_b
    if size == 0:
        return
    inner = a._dims[a._ndim - 1]
    rows = size // inner
    step_a = a._steps[a._ndim - 1]
    step_b = b._steps[b._ndim - 1]
    for row in range(rows):
        ai = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        bi = b._offset if b._ndim == 1 else b._linear_offset(row * inner)
        if a._storage.kind == INT:
            _strided_array_bitwise(<int64_t *>a._storage.data + ai,
                                   <int64_t *>b._storage.data + bi,
                                   <int64_t *>result._storage.data + row * inner,
                                   inner, step_a, step_b, op)
        else:
            _strided_array_bitwise(<unsigned char *>a._storage.data + ai,
                                   <unsigned char *>b._storage.data + bi,
                                   <unsigned char *>result._storage.data + row * inner,
                                   inner, step_a, step_b, op)


cdef void _strided_bitwise_scalar(nvarray a, nvarray result, Py_ssize_t size,
                                  int64_t scalar, int op) noexcept:
    cdef Py_ssize_t inner, row, rows, offset, step
    if size == 0:
        return
    inner = a._dims[a._ndim - 1]
    rows = size // inner
    step = a._steps[a._ndim - 1]
    for row in range(rows):
        offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        if a._storage.kind == INT:
            _strided_scalar_bitwise(<int64_t *>a._storage.data + offset,
                                    <int64_t *>result._storage.data + row * inner,
                                    inner, step, scalar, op)
        elif result._storage.kind == BOOL:
            _strided_scalar_bitwise(<unsigned char *>a._storage.data + offset,
                                    <unsigned char *>result._storage.data + row * inner,
                                    inner, step, scalar, op)
        else:
            _strided_scalar_bitwise(<unsigned char *>a._storage.data + offset,
                                    <int64_t *>result._storage.data + row * inner,
                                    inner, step, scalar, op)


cdef bint _nonzero_divisors(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i, start = nvarray_nonzero_divisors_neon(values, size)
    cdef uint64_t bits, zero = 0
    if start < 0:
        return False
    for i in range(start, size):
        memcpy(&bits, values + i, sizeof(bits))
        zero |= <uint64_t>((bits & <uint64_t>0x7fffffffffffffff) == 0)
    return zero == 0


cdef bint _nonzero_strided_divisors(double *values, Py_ssize_t size,
                                     Py_ssize_t step) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef uint64_t bits, zero = 0
    if step == 1:
        return _nonzero_divisors(values, size)
    if step == 0:
        return _nonzero_divisors(values, 1)
    if step in (-2, 2):
        start = nvarray_nonzero_strided_neon(values, size, step)
        if start < 0:
            return False
    for i in range(start, size):
        memcpy(&bits, values + i * step, sizeof(bits))
        zero |= <uint64_t>((bits & <uint64_t>0x7fffffffffffffff) == 0)
    return zero == 0


cdef inline uint64_t _float_magnitude_bits(double value) noexcept:
    cdef uint64_t bits
    memcpy(&bits, &value, sizeof(bits))
    return bits & <uint64_t>0x7fffffffffffffff


cdef inline bint _small_float_safe(double value) noexcept:
    cdef double limit = 1e150
    return _float_magnitude_bits(value) <= _float_magnitude_bits(limit)


cdef bint _small_float_array_safe(double *data, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t unsafe = 0, limit = _float_magnitude_bits(1e150)
    for i in range(size):
        unsafe |= _float_magnitude_bits(data[i]) > limit
    return unsafe == 0


cdef bint _small_float_norm(nvarray vector, double *values, double *length) noexcept:
    cdef Py_ssize_t i, n = vector._dims[0]
    cdef double total = 0.0
    cdef volatile double square
    if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
            or vector._ndim != 1 or n < 2 or n > 3 or vector._storage.kind != FLOAT):
        return False
    for i in range(n):
        values[i] = (<double *>vector._storage.data)[vector._offset + i * vector._steps[0]]
        if not _small_float_safe(values[i]):
            return False
    for i in range(n):
        square = values[i] * values[i]
        total += square
    length[0] = c_sqrt(total)
    return True


@cython.cdivision(True)
cdef object _small_float_binary(nvarray a, object other, int op, bint reverse):
    cdef nvarray b
    cdef Py_ssize_t i, n = a._dims[0]
    cdef double av[3]
    cdef double bv[3]
    cdef double minimum = 1e-150
    cdef double *out
    cdef nvarray result
    cdef PyObject *item
    cdef bint tuple_operand = type(other) is tuple
    cdef bint scalar_operand = type(other) is float
    if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
            or a._ndim != 1 or n < 2 or n > 3 or a._storage.kind != FLOAT):
        return None
    if tuple_operand:
        if len(other) != n:
            return None
    elif not scalar_operand:
        if not isinstance(other, nvarray):
            return None
        b = other
        if b._ndim != 1 or b._dims[0] != n or b._storage.kind != FLOAT:
            return None
    for i in range(n):
        av[i] = (<double *>a._storage.data)[a._offset + i * a._steps[0]]
        if tuple_operand:
            # The exact tuple owns each borrowed item for the duration of this loop.
            item = PyTuple_GET_ITEM(other, i)
            if not PyFloat_CheckExact(<object>item):
                return None
            bv[i] = PyFloat_AS_DOUBLE(<object>item)
        elif scalar_operand:
            bv[i] = PyFloat_AS_DOUBLE(other)
        else:
            bv[i] = (<double *>b._storage.data)[b._offset + i * b._steps[0]]
        if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
            return None
        if (op == 3 and _float_magnitude_bits(av[i] if reverse else bv[i])
                < _float_magnitude_bits(minimum)):
            return None
    result = _new_array(a._shape, FLOAT, False)
    out = <double *>result._storage.data
    for i in range(n):
        if op == 0: out[i] = av[i] + bv[i]
        elif op == 1: out[i] = bv[i] - av[i] if reverse else av[i] - bv[i]
        elif op == 2: out[i] = av[i] * bv[i]
        else: out[i] = bv[i] / av[i] if reverse else av[i] / bv[i]
    return result


@cython.cdivision(True)
cdef void _float_scalar_divide(double *source, double *out, Py_ssize_t size,
                               double scalar, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        for i in range(size): out[i] = scalar / source[i]
    else:
        for i in range(size): out[i] = source[i] / scalar


@cython.cdivision(True)
cdef void _float_array_divide(double *left, double *right, double *out,
                              Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_divide_neon(left, right, out, size)
    for i in range(i, size):
        out[i] = left[i] / right[i]


@cython.cdivision(True)
cdef bint _contiguous_float_binary(nvarray a, nvarray b, nvarray result,
                                   Py_ssize_t size, int op) except -1:
    cdef bint a_scalar, b_scalar
    cdef double *ap
    cdef double *bp
    cdef double *out = <double *>result._storage.data
    cdef double scalar
    cdef Py_ssize_t i
    if op > 3 or result._storage.kind != FLOAT:
        return False
    a_scalar = _shape_size(a._shape) == 1
    b_scalar = _shape_size(b._shape) == 1
    if not a_scalar and (a._storage.kind != FLOAT or a._shape != result._shape or not _is_contiguous(a)):
        return False
    if not b_scalar and (b._storage.kind != FLOAT or b._shape != result._shape or not _is_contiguous(b)):
        return False
    if a_scalar:
        scalar = _read_double(a._storage, a._offset)
        bp = <double *>b._storage.data + b._offset
        if op == 3:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(bp, size)):
                return False
            _float_scalar_divide(bp, out, size, scalar, True)
        else:
            _float_scalar_loop(bp, out, size, scalar, op, True)
    elif b_scalar:
        scalar = _read_double(b._storage, b._offset)
        ap = <double *>a._storage.data + a._offset
        if op == 3:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(&scalar, 1)):
                return False
            _float_scalar_divide(ap, out, size, scalar, False)
        else:
            _float_scalar_loop(ap, out, size, scalar, op, False)
    else:
        ap = <double *>a._storage.data + a._offset
        bp = <double *>b._storage.data + b._offset
        if op == 0:
            for i in range(size): out[i] = ap[i] + bp[i]
        elif op == 1:
            for i in range(size): out[i] = ap[i] - bp[i]
        elif op == 2:
            for i in range(size): out[i] = ap[i] * bp[i]
        else:
            if (not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
                    or not _nonzero_divisors(bp, size)):
                return False
            _float_array_divide(ap, bp, out, size)
    return True


@cython.cdivision(True)
cdef void _broadcast_float_row(double *left, double *right, double *out,
                               Py_ssize_t size, Py_ssize_t astep, Py_ssize_t bstep,
                               int op) noexcept:
    cdef Py_ssize_t i
    if astep == 1 and bstep == 0:
        if op == 3:
            _float_scalar_divide(left, out, size, right[0], False)
        else:
            _float_scalar_loop(left, out, size, right[0], op, False)
    elif astep == 0 and bstep == 1:
        if op == 3:
            _float_scalar_divide(right, out, size, left[0], True)
        else:
            _float_scalar_loop(right, out, size, left[0], op, True)
    elif astep == 1 and bstep == 1:
        if op == 0:
            for i in range(size): out[i] = left[i] + right[i]
        elif op == 1:
            for i in range(size): out[i] = left[i] - right[i]
        elif op == 2:
            for i in range(size): out[i] = left[i] * right[i]
        else:
            _float_array_divide(left, right, out, size)
    elif op == 0:
        for i in range(size): out[i] = left[i * astep] + right[i * bstep]
    elif op == 1:
        for i in range(size): out[i] = left[i * astep] - right[i * bstep]
    elif op == 2:
        for i in range(size): out[i] = left[i * astep] * right[i * bstep]
    else:
        for i in range(size):
            out[i] = left[i * astep] / right[i * bstep]


cdef void _strided_float_scalar_rows(nvarray source, double *out, Py_ssize_t size,
                                     double scalar, int op, bint reverse,
                                     bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t inner, rows, row, offset, step, axis
    cdef double *data
    cdef double *left
    cdef double *right
    cdef Py_ssize_t left_step, right_step
    if size == 0:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    step = source._steps[axis]
    for row in range(rows):
        offset = source._offset if source._ndim == 1 else source._linear_offset(row * inner)
        data = <double *>source._storage.data + offset
        if reverse:
            left, right = &scalar, data
            left_step, right_step = 0, step
        else:
            left, right = data, &scalar
            left_step, right_step = step, 0
        if op == 3 and (reverse or _float_magnitude_bits(scalar) == 0):
            _divide_strided_with_zeros(left, right, out + row * inner, inner,
                                       left_step, right_step, divide_by_zero, invalid)
        else:
            _broadcast_float_row(left, right, out + row * inner, inner,
                                 left_step, right_step, op)


@cython.cdivision(True)
cdef void _strided_float_scalar_output(nvarray source, nvarray output, Py_ssize_t size,
                                       double scalar, int op, bint reverse,
                                       bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, src_step, out_step
    cdef double *src
    cdef double *dst
    if size == 0:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    src_step, out_step = source._steps[axis], output._steps[axis]
    for row in range(rows):
        src = <double *>source._storage.data + source._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        if op == 0:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar + src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] + scalar
        elif op == 1:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar - src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] - scalar
        elif op == 2:
            if reverse:
                for i in range(inner): dst[i * out_step] = scalar * src[i * src_step]
            else:
                for i in range(inner): dst[i * out_step] = src[i * src_step] * scalar
        elif reverse:
            if _nonzero_strided_divisors(src, inner, src_step):
                for i in range(inner): dst[i * out_step] = scalar / src[i * src_step]
            else:
                for i in range(inner):
                    dst[i * out_step] = _divide_with_zero(
                        scalar, src[i * src_step], divide_by_zero, invalid)
        elif _float_magnitude_bits(scalar) == 0:
            for i in range(inner):
                dst[i * out_step] = _divide_with_zero(
                    src[i * src_step], scalar, divide_by_zero, invalid)
        else:
            for i in range(inner): dst[i * out_step] = src[i * src_step] / scalar


@cython.cdivision(True)
cdef bint _strided_float_arrays_output(nvarray a, nvarray b, nvarray output,
                                        Py_ssize_t size, int op,
                                        bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, astep, bstep, out_step
    cdef double *left
    cdef double *right
    cdef double *dst
    if size == 0:
        return True
    axis = output._ndim - 1
    while axis > 0 and output._dims[axis] == 1:
        axis -= 1
    inner = output._dims[axis]
    rows = size // inner
    astep, bstep, out_step = a._steps[axis], b._steps[axis], output._steps[axis]
    for row in range(rows):
        left = <double *>a._storage.data + a._linear_offset(row * inner)
        right = <double *>b._storage.data + b._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        if op in (0, 2):
            if nvarray_arithmetic_strided_neon(
                    left, right, dst, inner, astep, bstep, out_step, op) == 0:
                return False
        elif op == 1:
            for i in range(inner):
                dst[i * out_step] = left[i * astep] - right[i * bstep]
        elif _nonzero_strided_divisors(right, inner, bstep):
            for i in range(inner):
                dst[i * out_step] = left[i * astep] / right[i * bstep]
        else:
            for i in range(inner):
                dst[i * out_step] = _divide_with_zero(
                    left[i * astep], right[i * bstep], divide_by_zero, invalid)
    return True


cdef bint _masked_float_output(nvarray a, nvarray b, nvarray mask, nvarray output,
                                Py_ssize_t size, double scalar, int op, bint reverse,
                                bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, mask_axis, inner, rows, row, i
    cdef Py_ssize_t astep, bstep = 0, out_step, mask_step
    cdef double *left
    cdef double *right = NULL
    cdef double *dst
    cdef unsigned char *condition
    cdef volatile double x, y
    cdef bint ordered = b is not None and op in (0, 2) and nvarray_has_ordered_arithmetic()
    if size == 0:
        return True
    axis = output._ndim - 1
    while axis > 0 and output._dims[axis] == 1:
        axis -= 1
    inner = output._dims[axis]
    rows = size // inner
    astep, out_step = a._steps[axis], output._steps[axis]
    if b is not None:
        bstep = b._steps[axis]
        if op in (0, 2) and not ordered:
            for row in range(rows):
                left = <double *>a._storage.data + a._linear_offset(row * inner)
                right = <double *>b._storage.data + b._linear_offset(row * inner)
                if (_contains_nan_strided(left, inner, astep)
                        and _contains_nan_strided(right, inner, bstep)):
                    return False
    mask_axis = axis - (output._ndim - mask._ndim)
    mask_step = (mask._steps[mask_axis]
                 if mask_axis >= 0 and mask._dims[mask_axis] != 1 else 0)
    for row in range(rows):
        left = <double *>a._storage.data + a._linear_offset(row * inner)
        if b is not None:
            right = <double *>b._storage.data + b._linear_offset(row * inner)
        dst = <double *>output._storage.data + output._linear_offset(row * inner)
        condition = <unsigned char *>mask._storage.data + _fast_broadcast_offset(
            mask, output, row * inner)
        if ordered:
            nvarray_masked_ordered_arithmetic(
                left, right, dst, condition, inner, astep, bstep, out_step, mask_step, op)
            continue
        for i in range(inner):
            if condition[i * mask_step]:
                if b is not None:
                    x, y = left[i * astep], right[i * bstep]
                elif reverse:
                    x, y = scalar, left[i * astep]
                else:
                    x, y = left[i * astep], scalar
                if op == 0: dst[i * out_step] = x + y
                elif op == 1: dst[i * out_step] = x - y
                elif op == 2: dst[i * out_step] = x * y
                else: dst[i * out_step] = _divide_with_zero(x, y, divide_by_zero, invalid)
    return True


cdef void _strided_float_division_rows(nvarray a, nvarray b, nvarray result,
                                       double *out, Py_ssize_t size,
                                       bint *divide_by_zero, bint *invalid) noexcept:
    cdef Py_ssize_t axis, inner, row, rows, ai, bi
    cdef _BroadcastRows it
    if size == 0:
        return
    axis = result._ndim - 1
    while axis > 0 and result._dims[axis] == 1:
        axis -= 1
    if axis != result._ndim - 1:
        inner = result._dims[axis]
        rows = size // inner
        for row in range(rows):
            ai = a._linear_offset(row * inner)
            bi = b._linear_offset(row * inner)
            _divide_strided_with_zeros(
                <double *>a._storage.data + ai, <double *>b._storage.data + bi,
                out + row * inner, inner, a._steps[axis], b._steps[axis],
                divide_by_zero, invalid)
        return
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        _divide_strided_with_zeros(
            <double *>a._storage.data + it.ai, <double *>b._storage.data + it.bi,
            out + row * it.inner, it.inner, it.step_a, it.step_b, divide_by_zero, invalid)
        _broadcast_rows_next(&it)


cdef void _broadcast_compare_row(_comparison_type *left, _comparison_type *right,
                                  unsigned char *out, Py_ssize_t size,
                                  Py_ssize_t astep, Py_ssize_t bstep, int op) noexcept:
    cdef Py_ssize_t i
    if astep == 1 and bstep == 1:
        _array_compare(left, right, out, size, op)
    elif op == 8:
        for i in range(size): out[i] = left[i * astep] < right[i * bstep]
    elif op == 9:
        for i in range(size): out[i] = left[i * astep] <= right[i * bstep]
    elif op == 10:
        for i in range(size): out[i] = left[i * astep] == right[i * bstep]
    elif op == 11:
        for i in range(size): out[i] = left[i * astep] != right[i * bstep]
    elif op == 12:
        for i in range(size): out[i] = left[i * astep] > right[i * bstep]
    else:
        for i in range(size): out[i] = left[i * astep] >= right[i * bstep]


cdef void _broadcast_integer_arithmetic_row(_bitwise_type *left, _bitwise_type *right,
                                             _bitwise_type *out, Py_ssize_t size,
                                             Py_ssize_t astep, Py_ssize_t bstep,
                                             int op) noexcept:
    cdef Py_ssize_t i
    if _bitwise_type is int64_t:
        if op == 0:
            for i in range(size): out[i] = left[i * astep] + right[i * bstep]
        elif op == 1:
            for i in range(size): out[i] = left[i * astep] - right[i * bstep]
        else:
            for i in range(size): out[i] = left[i * astep] * right[i * bstep]
    elif op == 0:
        for i in range(size): out[i] = left[i * astep] | right[i * bstep]
    else:
        for i in range(size): out[i] = left[i * astep] & right[i * bstep]


cdef void _mixed_float_arithmetic(double *floats, _bitwise_type *integers, double *out,
                                  Py_ssize_t size, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if op == 0:
        if reverse:
            for i in range(size): out[i] = <double>integers[i] + floats[i]
        else:
            for i in range(size): out[i] = floats[i] + <double>integers[i]
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = <double>integers[i] - floats[i]
        else:
            for i in range(size): out[i] = floats[i] - <double>integers[i]
    else:
        if reverse:
            for i in range(size): out[i] = <double>integers[i] * floats[i]
        else:
            for i in range(size): out[i] = floats[i] * <double>integers[i]


cdef void _mixed_float_compare(double *floats, _bitwise_type *integers, unsigned char *out,
                               Py_ssize_t size, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8: op = 12
        elif op == 9: op = 13
        elif op == 12: op = 8
        elif op == 13: op = 9
    if op == 8:
        for i in range(size): out[i] = floats[i] < <double>integers[i]
    elif op == 9:
        for i in range(size): out[i] = floats[i] <= <double>integers[i]
    elif op == 10:
        for i in range(size): out[i] = floats[i] == <double>integers[i]
    elif op == 11:
        for i in range(size): out[i] = floats[i] != <double>integers[i]
    elif op == 12:
        for i in range(size): out[i] = floats[i] > <double>integers[i]
    else:
        for i in range(size): out[i] = floats[i] >= <double>integers[i]


cdef void _broadcast_mixed_float_row(double *floats, _bitwise_type *integers,
                                      double *out, unsigned char *comparison, Py_ssize_t size,
                                      Py_ssize_t fstep, Py_ssize_t istep, int op,
                                      bint reverse) noexcept:
    cdef Py_ssize_t i
    if fstep == 1 and istep == 1:
        if op <= 2:
            _mixed_float_arithmetic(floats, integers, out, size, op, reverse)
        else:
            _mixed_float_compare(floats, integers, comparison, size, op, reverse)
        return
    if op == 0:
        if reverse:
            for i in range(size): out[i] = <double>integers[i * istep] + floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] + <double>integers[i * istep]
    elif op == 1:
        if reverse:
            for i in range(size): out[i] = <double>integers[i * istep] - floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] - <double>integers[i * istep]
    elif op == 2:
        if reverse:
            for i in range(size): out[i] = <double>integers[i * istep] * floats[i * fstep]
        else:
            for i in range(size): out[i] = floats[i * fstep] * <double>integers[i * istep]
    else:
        if reverse:
            if op == 8: op = 12
            elif op == 9: op = 13
            elif op == 12: op = 8
            elif op == 13: op = 9
        if op == 8:
            for i in range(size): comparison[i] = floats[i * fstep] < <double>integers[i * istep]
        elif op == 9:
            for i in range(size): comparison[i] = floats[i * fstep] <= <double>integers[i * istep]
        elif op == 10:
            for i in range(size): comparison[i] = floats[i * fstep] == <double>integers[i * istep]
        elif op == 11:
            for i in range(size): comparison[i] = floats[i * fstep] != <double>integers[i * istep]
        elif op == 12:
            for i in range(size): comparison[i] = floats[i * fstep] > <double>integers[i * istep]
        else:
            for i in range(size): comparison[i] = floats[i * fstep] >= <double>integers[i * istep]


cdef void _masked_mixed_float_row(double *floats, _bitwise_type *integers,
                                  double *out, unsigned char *comparison, unsigned char *mask,
                                  Py_ssize_t size, Py_ssize_t fstep, Py_ssize_t istep,
                                  Py_ssize_t mask_step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef volatile double x, y
    for i in range(size):
        if mask[i * mask_step]:
            if reverse:
                x, y = <double>integers[i * istep], floats[i * fstep]
            else:
                x, y = floats[i * fstep], <double>integers[i * istep]
            if op == 0: out[i] = x + y
            elif op == 1: out[i] = x - y
            elif op == 2: out[i] = x * y
            elif op == 8: comparison[i] = x < y
            elif op == 9: comparison[i] = x <= y
            elif op == 10: comparison[i] = x == y
            elif op == 11: comparison[i] = x != y
            elif op == 12: comparison[i] = x > y
            else: comparison[i] = x >= y


cdef void _broadcast_mixed_integer_row(int64_t *integers, unsigned char *booleans,
                                       int64_t *out, unsigned char *comparison,
                                       Py_ssize_t size, Py_ssize_t istep,
                                       Py_ssize_t bstep, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    if reverse:
        if op == 8: op = 12
        elif op == 9: op = 13
        elif op == 12: op = 8
        elif op == 13: op = 9
    if op == 0:
        for i in range(size): out[i] = integers[i * istep] + booleans[i * bstep]
    elif op == 1 and reverse:
        for i in range(size): out[i] = booleans[i * bstep] - integers[i * istep]
    elif op == 1:
        for i in range(size): out[i] = integers[i * istep] - booleans[i * bstep]
    elif op == 2:
        for i in range(size): out[i] = integers[i * istep] * booleans[i * bstep]
    elif op == 6:
        for i in range(size): out[i] = integers[i * istep] & booleans[i * bstep]
    elif op == 7:
        for i in range(size): out[i] = integers[i * istep] | booleans[i * bstep]
    elif op == 15:
        for i in range(size): out[i] = integers[i * istep] ^ booleans[i * bstep]
    elif op == 8:
        for i in range(size): comparison[i] = integers[i * istep] < booleans[i * bstep]
    elif op == 9:
        for i in range(size): comparison[i] = integers[i * istep] <= booleans[i * bstep]
    elif op == 10:
        for i in range(size): comparison[i] = integers[i * istep] == booleans[i * bstep]
    elif op == 11:
        for i in range(size): comparison[i] = integers[i * istep] != booleans[i * bstep]
    elif op == 12:
        for i in range(size): comparison[i] = integers[i * istep] > booleans[i * bstep]
    else:
        for i in range(size): comparison[i] = integers[i * istep] >= booleans[i * bstep]


cdef void _masked_mixed_integer_row(int64_t *integers, unsigned char *booleans,
                                    int64_t *out, unsigned char *comparison, unsigned char *mask,
                                    Py_ssize_t size, Py_ssize_t istep, Py_ssize_t bstep,
                                    Py_ssize_t mask_step, int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        if mask[i * mask_step]:
            if reverse:
                x, y = booleans[i * bstep], integers[i * istep]
            else:
                x, y = integers[i * istep], booleans[i * bstep]
            if op == 0: out[i] = <int64_t>(<uint64_t>x + <uint64_t>y)
            elif op == 1: out[i] = <int64_t>(<uint64_t>x - <uint64_t>y)
            elif op == 2: out[i] = <int64_t>(<uint64_t>x * <uint64_t>y)
            elif op == 6: out[i] = x & y
            elif op == 7: out[i] = x | y
            elif op == 15: out[i] = x ^ y
            elif op == 8: comparison[i] = x < y
            elif op == 9: comparison[i] = x <= y
            elif op == 10: comparison[i] = x == y
            elif op == 11: comparison[i] = x != y
            elif op == 12: comparison[i] = x > y
            else: comparison[i] = x >= y


cdef bint _contains_nan(double *values, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_contains_nan_neon(values, size)
    cdef uint64_t bits, has_nan = 0
    if i < 0:
        return True
    for i in range(i, size):
        memcpy(&bits, values + i, sizeof(bits))
        has_nan |= (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000
    return has_nan != 0


cdef bint _contains_nan_strided(double *values, Py_ssize_t size,
                                 Py_ssize_t step) noexcept:
    cdef Py_ssize_t i, start = 0
    cdef uint64_t bits, has_nan = 0
    if step == 1:
        return _contains_nan(values, size)
    if step in (-2, 2):
        start = nvarray_contains_nan_strided_neon(values, size, step)
        if start < 0:
            return True
    for i in range(start, size):
        memcpy(&bits, values + i * step, sizeof(bits))
        has_nan |= (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000
    return has_nan != 0


cdef void _broadcast_mixed_float_arrays(nvarray a, nvarray b, nvarray result,
                                         Py_ssize_t size, int op) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef double *out
    cdef unsigned char *comparison
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = (<double *>result._storage.data + result._offset + row * it.inner
               if op <= 2 else NULL)
        comparison = (<unsigned char *>result._storage.data + result._offset + row * it.inner
                      if op >= 8 else NULL)
        if a._storage.kind == FLOAT:
            if b._storage.kind == INT:
                _broadcast_mixed_float_row(
                    <double *>a._storage.data + it.ai, <int64_t *>b._storage.data + it.bi,
                    out, comparison, it.inner, it.step_a, it.step_b, op, False)
            else:
                _broadcast_mixed_float_row(
                    <double *>a._storage.data + it.ai, <unsigned char *>b._storage.data + it.bi,
                    out, comparison, it.inner, it.step_a, it.step_b, op, False)
        elif a._storage.kind == INT:
            _broadcast_mixed_float_row(
                <double *>b._storage.data + it.bi, <int64_t *>a._storage.data + it.ai,
                out, comparison, it.inner, it.step_b, it.step_a, op, True)
        else:
            _broadcast_mixed_float_row(
                <double *>b._storage.data + it.bi, <unsigned char *>a._storage.data + it.ai,
                out, comparison, it.inner, it.step_b, it.step_a, op, True)
        _broadcast_rows_next(&it)


cdef bint _broadcast_binary_native(nvarray a, nvarray b, nvarray result,
                                   Py_ssize_t size, int op) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef int kind = a._storage.kind
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *out
    cdef double *first
    cdef double *second
    cdef double *target
    cdef double x0, x1, x2
    cdef Py_ssize_t first_step, second_step, first_size, second_size, operand_size
    cdef bint nan_checked = False
    if kind != b._storage.kind:
        if ((kind == FLOAT or b._storage.kind == FLOAT)
                and (op <= 2 or 8 <= op <= 13)):
            _broadcast_mixed_float_arrays(a, b, result, size, op)
            return True
        if (kind != FLOAT and b._storage.kind != FLOAT
                and (op <= 2 or op in (6, 7, 15) or 8 <= op <= 13)):
            _broadcast_rows_init(&it, a, b, result, size)
            for row in range(it.rows):
                out = (<int64_t *>result._storage.data + result._offset + row * it.inner
                       if op <= 2 or op in (6, 7, 15) else NULL)
                if kind == INT:
                    _broadcast_mixed_integer_row(
                        <int64_t *>a._storage.data + it.ai,
                        <unsigned char *>b._storage.data + it.bi,
                        out, <unsigned char *>result._storage.data + result._offset + row * it.inner,
                        it.inner, it.step_a, it.step_b, op, False)
                else:
                    _broadcast_mixed_integer_row(
                        <int64_t *>b._storage.data + it.bi,
                        <unsigned char *>a._storage.data + it.ai,
                        out, <unsigned char *>result._storage.data + result._offset + row * it.inner,
                        it.inner, it.step_b, it.step_a, op, True)
                _broadcast_rows_next(&it)
            return True
        return False
    if not ((op <= 3 and kind == FLOAT) or (op <= 2 and kind == INT)
            or (op in (0, 2) and kind == BOOL) or 8 <= op <= 13
            or (op in (16, 17) and kind == INT)):
        return False
    if (kind == FLOAT and op == 1 and a._ndim == 2 and b._ndim == 1
            and a._dims[1] == 3 and b._dims[0] == 3
            and a._shape == result._shape and _is_contiguous(a) and _is_contiguous(b)):
        first = <double *>a._storage.data + a._offset
        second = <double *>b._storage.data + b._offset
        target = <double *>result._storage.data + result._offset
        x0, x1, x2 = second[0], second[1], second[2]
        for row in range(a._dims[0]):
            target[3 * row] = first[3 * row] - x0
            target[3 * row + 1] = first[3 * row + 1] - x1
            target[3 * row + 2] = first[3 * row + 2] - x2
        return True
    _broadcast_rows_init(&it, a, b, result, size)
    if kind == FLOAT and op in (0, 2):
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if (size >= 8 and a._ndim == 1 and b._ndim == 1 and result._ndim == 1
                and a._shape == b._shape == result._shape
                and nvarray_arithmetic_strided_neon(
                    <double *>a._storage.data + a._offset,
                    <double *>b._storage.data + b._offset,
                    <double *>result._storage.data + result._offset,
                    size, a._steps[0], b._steps[0], 1, op) == size):
            return True
        # Commutative vector instructions can select a different NaN payload.
        if _is_contiguous(b):
            operand_size = _shape_size(b._shape)
            if operand_size < size:
                nan_checked = not _contains_nan(<double *>b._storage.data + b._offset, operand_size)
        if not nan_checked and _is_contiguous(a):
            operand_size = _shape_size(a._shape)
            if operand_size < size:
                nan_checked = not _contains_nan(<double *>a._storage.data + a._offset, operand_size)
        if not nan_checked:
            for row in range(it.rows):
                if it.step_b == 0:
                    first = <double *>b._storage.data + it.bi
                    first_step = it.step_b
                    second = <double *>a._storage.data + it.ai
                    second_step = it.step_a
                else:
                    first = <double *>a._storage.data + it.ai
                    first_step = it.step_a
                    second = <double *>b._storage.data + it.bi
                    second_step = it.step_b
                first_size = it.inner if first_step else 1
                second_size = it.inner if second_step else 1
                if (_contains_nan_strided(first, first_size, first_step)
                        and _contains_nan_strided(second, second_size, second_step)):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size)
    if op == 3:
        if not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t):
            return False
        if _is_contiguous(b):
            operand_size = _shape_size(b._shape)
            if not _nonzero_divisors(<double *>b._storage.data + b._offset, operand_size):
                return False
        else:
            for row in range(it.rows):
                if not _nonzero_strided_divisors(<double *>b._storage.data + it.bi,
                                                 it.inner, it.step_b):
                    return False
                _broadcast_rows_next(&it)
            _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if op <= 3 and kind == FLOAT:
            _broadcast_float_row(<double *>a._storage.data + it.ai,
                                 <double *>b._storage.data + it.bi,
                                 <double *>result._storage.data + result._offset + row * it.inner,
                                 it.inner, it.step_a, it.step_b, op)
        elif op <= 2:
            if kind == INT:
                _broadcast_integer_arithmetic_row(<int64_t *>a._storage.data + it.ai,
                                                  <int64_t *>b._storage.data + it.bi,
                                                  <int64_t *>result._storage.data + row * it.inner,
                                                  it.inner, it.step_a, it.step_b, op)
            else:
                _broadcast_integer_arithmetic_row(<unsigned char *>a._storage.data + it.ai,
                                                  <unsigned char *>b._storage.data + it.bi,
                                                  <unsigned char *>result._storage.data + row * it.inner,
                                                  it.inner, it.step_a, it.step_b, op)
        elif 8 <= op <= 13:
            if kind == FLOAT:
                _broadcast_compare_row(<double *>a._storage.data + it.ai,
                                       <double *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
            elif kind == INT:
                _broadcast_compare_row(<int64_t *>a._storage.data + it.ai,
                                       <int64_t *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
            else:
                _broadcast_compare_row(<unsigned char *>a._storage.data + it.ai,
                                       <unsigned char *>b._storage.data + it.bi,
                                       <unsigned char *>result._storage.data + result._offset + row * it.inner,
                                       it.inner, it.step_a, it.step_b, op)
        else:
            ip = <int64_t *>a._storage.data + it.ai
            jp = <int64_t *>b._storage.data + it.bi
            out = <int64_t *>result._storage.data + row * it.inner
            if it.step_a == 1 and it.step_b == 1:
                _contiguous_shift(ip, jp, out, it.inner, op)
            elif it.step_a == 1 and it.step_b == 0:
                _contiguous_scalar_shift(ip, out, it.inner, jp[0], op, False)
            elif it.step_a == 0 and it.step_b == 1:
                _contiguous_scalar_shift(jp, out, it.inner, ip[0], op, True)
            else:
                for i in range(it.inner):
                    out[i] = _shift_integer(ip[i * it.step_a], jp[i * it.step_b], op)
        _broadcast_rows_next(&it)
    return True


cdef void _begin_float_errors(fexcept_t *saved) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    if fegetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(mask) != 0:
        raise RuntimeError("could not clear floating-point exception state")


cdef void _finish_float_errors(fexcept_t *saved, int op,
                               bint divide_by_zero, bint invalid) except *:
    cdef int mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef int flags = fetestexcept(mask)
    cdef object name
    if fesetexceptflag(saved, mask) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    name = "divmod" if op == 18 else "floor_divide" if op == 14 else (
        "add", "subtract", "multiply", "divide", "remainder", "power"
    )[op]
    if divide_by_zero or flags & FE_DIVBYZERO:
        warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
    if flags & FE_OVERFLOW:
        warnings.warn(f"overflow encountered in {name}", RuntimeWarning, stacklevel=2)
    if invalid or flags & FE_INVALID:
        warnings.warn(f"invalid value encountered in {name}", RuntimeWarning, stacklevel=2)


cdef tuple _elementwise_options(tuple shape, int kind, object out, object where):
    cdef nvarray mask = None, output = None, result
    if where is not True:
        if isinstance(where, nvarray):
            mask = where
            if mask._storage.kind != BOOL:
                raise TypeError("where must be a Boolean array")
        else:
            mask = _as_array(where)
            if mask._storage.kind != BOOL:
                mask = mask.astype(bool)
        shape = _broadcast_shape(shape, mask._shape)
    if out is not None:
        if isinstance(out, tuple):
            if len(out) != 1:
                raise ValueError("out must contain exactly one array")
            out = out[0]
        if out is not None:
            if not isinstance(out, nvarray):
                raise TypeError("out must be a nvarray")
            output = out
            if _broadcast_shape(shape, output._shape) != output._shape:
                raise ValueError("out has an incompatible shape")
            if output._storage.kind > kind:
                raise TypeError("cannot cast result to out dtype")
            shape = output._shape
            result = _new_array(shape, kind)
            return result, mask, output
    result = _new_array(shape, kind)
    return result, mask, output


cdef object _elementwise_output(nvarray result, nvarray mask, nvarray output):
    cdef nvarray target
    cdef Py_ssize_t i
    if output is None:
        return result
    if mask is None:
        output._assign(result)
    else:
        target = output.copy()
        for i in range(result.size):
            if not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
                continue
            if target._storage.kind == FLOAT:
                _write_double(target._storage, i, _read_double(result._storage, i))
            else:
                _write_int(target._storage, i, _read_int(result._storage, i))
        output._assign(target)
    return output


@cython.cdivision(True)
cdef inline int64_t _floor_divide_int(int64_t left, int64_t right) noexcept:
    cdef int64_t quotient = left / right
    cdef int64_t remainder = left % right
    if remainder != 0 and ((left < 0) != (right < 0)):
        quotient -= 1
    return quotient


cdef void _contiguous_floor_divide_int(const int64_t *left, const int64_t *right,
                                       int64_t *out, Py_ssize_t size,
                                       Py_ssize_t left_step, Py_ssize_t right_step,
                                       bint *divide_by_zero, bint *overflow) noexcept:
    cdef Py_ssize_t i, shift = 0
    cdef int64_t x, y
    cdef uint64_t magnitude, quotient, mask
    if right_step == 0:
        y = right[0]
        magnitude = <uint64_t>y if y >= 0 else <uint64_t>0 - <uint64_t>y
        if magnitude and (magnitude & (magnitude - 1)) == 0:
            while magnitude >> shift != 1:
                shift += 1
            if shift == 0:
                if y > 0:
                    for i in range(size):
                        out[i] = left[i * left_step]
                else:
                    for i in range(size):
                        x = left[i * left_step]
                        out[i] = <int64_t>(<uint64_t>0 - <uint64_t>x)
                        overflow[0] |= x == INT64_MIN
                return
            mask = magnitude - 1
            if y > 0:
                for i in range(size):
                    x = left[i * left_step]
                    out[i] = <int64_t>(<uint64_t>x >> shift if x >= 0
                                       else ~((~<uint64_t>x) >> shift))
            else:
                for i in range(size):
                    x = left[i * left_step]
                    quotient = (<uint64_t>x >> shift if x >= 0
                                else ~((~<uint64_t>x) >> shift))
                    out[i] = <int64_t>(~quotient + ((<uint64_t>x & mask) == 0))
            return
    for i in range(size):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = x
            overflow[0] = True
        else:
            out[i] = _floor_divide_int(x, y)


@cython.cdivision(True)
cdef inline double _floor_divide_float(double x, double y) noexcept:
    cdef double remainder, quotient, rounded
    if y == 0:
        return x / y
    remainder = fmod(x, y)
    quotient = (x - remainder) / y
    if remainder != 0 and isless(remainder, 0) != isless(y, 0):
        quotient -= 1.0
    if quotient == 0:
        return copysign(0.0, x / y)
    rounded = c_floor(quotient)
    if isgreater(quotient - rounded, 0.5):
        rounded += 1.0
    return rounded


cdef void _contiguous_floor_divide_float(const double *left, const double *right,
                                         double *out, Py_ssize_t size,
                                         Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = _floor_divide_float(left[i * left_step], right[i * right_step])


@cython.cdivision(True)
cdef inline int64_t _remainder_int(int64_t x, int64_t y) noexcept:
    cdef int64_t result = x % y
    if result != 0 and ((x < 0) != (y < 0)):
        result += y
    return result


cdef void _contiguous_remainder_int(const int64_t *left, const int64_t *right,
                                    int64_t *out, Py_ssize_t size,
                                    Py_ssize_t left_step, Py_ssize_t right_step,
                                    bint *divide_by_zero) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        x = left[i * left_step]
        y = right[i * right_step]
        if y == 0:
            out[i] = 0
            divide_by_zero[0] = True
        elif x == INT64_MIN and y == -1:
            out[i] = 0
        else:
            out[i] = _remainder_int(x, y)


cdef inline double _remainder_float(double x, double y) noexcept:
    cdef double result
    if isnan(x) or isnan(y):
        return x + y
    result = fmod(x, y)
    if not isnan(result):
        if result == 0:
            result = copysign(0.0, y)
        elif (result < 0) != (y < 0):
            result += y
    return result


cdef void _contiguous_remainder_float(const double *left, const double *right,
                                      double *out, Py_ssize_t size,
                                      Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        out[i] = _remainder_float(left[i * left_step], right[i * right_step])


cdef inline int64_t _power_int(int64_t x, int64_t y) noexcept:
    cdef uint64_t base = <uint64_t>x, exponent = <uint64_t>y, result = 1
    while exponent:
        if exponent & 1:
            result *= base
        base *= base
        exponent >>= 1
    return <int64_t>result


cdef void _contiguous_power_int(const int64_t *left, const int64_t *right,
                                int64_t *out, Py_ssize_t size,
                                Py_ssize_t left_step, Py_ssize_t right_step) except *:
    cdef Py_ssize_t i
    cdef int64_t exponent
    for i in range(size):
        exponent = right[i * right_step]
        if exponent < 0:
            raise ValueError("integers to negative powers are not supported")
        out[i] = _power_int(left[i * left_step], exponent)


@cython.cdivision(True)
cdef inline double _special_power_float(double value, int mode) noexcept:
    if mode == 1: return 1.0
    if mode == 2: return value
    if mode == 3: return value * value
    if mode == 4: return 1.0 / value
    return c_sqrt(value)


cdef int _scalar_power_mode(double exponent) noexcept:
    cdef uint64_t bits
    if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        memcpy(&bits, &exponent, sizeof(bits))
        if bits & <uint64_t>0x7fffffffffffffff == 0: return 1
        if bits == <uint64_t>0x3ff0000000000000: return 2
        if bits == <uint64_t>0x4000000000000000: return 3
        if bits == <uint64_t>0xbff0000000000000: return 4
        if bits == <uint64_t>0x3fe0000000000000: return 5
    else:
        if exponent == 0.0: return 1
        if exponent == 1.0: return 2
        if exponent == 2.0: return 3
        if exponent == -1.0: return 4
        if exponent == 0.5: return 5
    return 0


@cython.cdivision(True)
cdef void _contiguous_power_float(const double *left, const double *right,
                                  double *out, Py_ssize_t size,
                                  Py_ssize_t left_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t i
    cdef int mode = _scalar_power_mode(right[0]) if right_step == 0 else 0
    if mode == 1:
        for i in range(size): out[i] = 1.0
    elif mode == 2:
        for i in range(size): out[i] = left[i * left_step]
    elif mode == 3:
        for i in range(size): out[i] = left[i * left_step] * left[i * left_step]
    elif mode == 4:
        for i in range(size): out[i] = 1.0 / left[i * left_step]
    elif mode == 5:
        for i in range(size): out[i] = c_sqrt(left[i * left_step])
    else:
        for i in range(size):
            out[i] = c_pow(left[i * left_step], right[i * right_step])


cdef bint _broadcast_division_rows(nvarray a, nvarray b, nvarray result,
                                    Py_ssize_t size, int op,
                                    bint *divide_by_zero, bint *overflow) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iout
    cdef double *xp
    cdef double *yp
    cdef double *fout
    if op not in (4, 5, 14) or a._storage.kind != b._storage.kind:
        return False
    if a._storage.kind not in (INT, FLOAT):
        return False
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        if a._storage.kind == INT:
            ip = <int64_t *>a._storage.data + it.ai
            jp = <int64_t *>b._storage.data + it.bi
            iout = <int64_t *>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_int(ip, jp, iout, it.inner, it.step_a, it.step_b,
                                          divide_by_zero)
            elif op == 5:
                _contiguous_power_int(ip, jp, iout, it.inner, it.step_a, it.step_b)
            else:
                _contiguous_floor_divide_int(ip, jp, iout, it.inner, it.step_a, it.step_b,
                                             divide_by_zero, overflow)
        else:
            xp = <double *>a._storage.data + it.ai
            yp = <double *>b._storage.data + it.bi
            fout = <double *>result._storage.data + row * it.inner
            if op == 4:
                _contiguous_remainder_float(xp, yp, fout, it.inner, it.step_a, it.step_b)
            elif op == 5:
                for i in range(it.inner):
                    fout[i] = c_pow(xp[i * it.step_a], yp[i * it.step_b])
            else:
                _contiguous_floor_divide_float(xp, yp, fout, it.inner, it.step_a, it.step_b)
        _broadcast_rows_next(&it)
    return True


@cython.cdivision(True)
cdef inline void _divmod_int(int64_t x, int64_t y, int64_t *quotient, int64_t *remainder,
                             bint *divide_by_zero, bint *overflow) noexcept:
    if y == 0:
        quotient[0] = remainder[0] = 0
        divide_by_zero[0] = True
    elif x == INT64_MIN and y == -1:
        quotient[0], remainder[0] = x, 0
        overflow[0] = True
    else:
        quotient[0] = x / y
        remainder[0] = x % y
        if remainder[0] != 0 and ((x < 0) != (y < 0)):
            quotient[0] -= 1
            remainder[0] += y


@cython.cdivision(True)
cdef inline void _divmod_float(double x, double y, double *quotient, double *remainder) noexcept:
    cdef double rem = fmod(x, y)
    cdef double div, rounded
    remainder[0] = rem
    if y == 0:
        quotient[0] = x / y
        return
    div = (x - rem) / y
    if rem != 0 and isless(rem, 0) != isless(y, 0):
        remainder[0] = rem + y
        div -= 1.0
    elif rem == 0:
        remainder[0] = copysign(0.0, y)
    if div == 0:
        quotient[0] = copysign(0.0, x / y)
    else:
        rounded = c_floor(div)
        if isgreater(div - rounded, 0.5):
            rounded += 1.0
        quotient[0] = rounded


cdef object _divmod(object left, object right, object out, object where):
    cdef nvarray a = None, b = None, scalar_array = None
    cdef nvarray quotient, remainder, mask = None, quotient_out = None, remainder_out = None
    cdef object scalar_value = None, qout = None, rout = None
    cdef tuple shape
    cdef int kind, scalar_kind, scalar_overflow
    cdef bint reverse = False, options = out is not None or where is not True
    cdef bint divide_by_zero = False, overflow = False, contiguous
    cdef Py_ssize_t i, ai, bi, size, left_step, right_step, row
    cdef Py_ssize_t inner_pos = 0
    cdef _BroadcastRows broadcast_rows
    cdef int64_t scalar_int = 0, ix, iy, iq, ir
    cdef int64_t *ip
    cdef int64_t *jp
    cdef int64_t *iqp
    cdef int64_t *irp
    cdef double scalar = 0.0, x, y, q, r
    cdef double *xp
    cdef double *yp
    cdef double *qp
    cdef double *rp
    cdef fexcept_t saved_errors

    if out is not None:
        if not isinstance(out, tuple) or len(out) != 2:
            raise ValueError("out must contain exactly two arrays")
        qout, rout = out
        options = qout is not None or rout is not None or where is not True

    if not options and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (a._ndim == 1 and b._ndim == 1 and a._storage.kind == FLOAT
                and b._storage.kind == FLOAT and 0 < a._dims[0] <= 4
                and a._dims[0] == b._dims[0] and a._steps[0] == 1 and b._steps[0] == 1):
            quotient = _new_array(a._shape, FLOAT, False)
            remainder = _new_array(a._shape, FLOAT, False)
            xp = <double *>a._storage.data + a._offset
            yp = <double *>b._storage.data + b._offset
            qp = <double *>quotient._storage.data
            rp = <double *>remainder._storage.data
            _begin_float_errors(&saved_errors)
            for i in range(a._dims[0]):
                _divmod_float(xp[i], yp[i], qp + i, rp + i)
            _finish_float_errors(&saved_errors, 18, False, False)
            return quotient, remainder

    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        a = scalar_array = left
        scalar_value = right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        b = scalar_array = right
        scalar_value = left
        reverse = True

    if scalar_array is not None:
        if type(scalar_value) is int:
            scalar_kind = INT
            scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
            if scalar_overflow:
                if scalar_array._storage.kind == FLOAT:
                    scalar = PyLong_AsDouble(scalar_value)
                else:
                    scalar_int = PyLong_AsLongLong(scalar_value)
            else:
                scalar = <double>scalar_int
        elif type(scalar_value) is bool:
            scalar_kind = BOOL
            scalar_int = scalar_value is True
            scalar = <double>scalar_int
        else:
            scalar_kind = FLOAT
            scalar = PyFloat_AsDouble(scalar_value)
        shape = scalar_array._shape
        kind = FLOAT if scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT else INT
    else:
        a, b = _as_array(left), _as_array(right)
        shape = a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
        kind = FLOAT if a._storage.kind == FLOAT or b._storage.kind == FLOAT else INT

    if options:
        if qout is None and rout is not None:
            remainder, mask, remainder_out = _elementwise_options(shape, kind, rout, where)
            quotient, mask, quotient_out = _elementwise_options(remainder._shape, kind, qout, where)
        else:
            quotient, mask, quotient_out = _elementwise_options(shape, kind, qout, where)
            remainder, mask, remainder_out = _elementwise_options(quotient._shape, kind, rout, where)
        if quotient._shape != remainder._shape:
            raise ValueError("out arrays must have the same broadcast shape")
        if mask is not None and (quotient_out is not None or remainder_out is not None):
            mask = mask.copy()
    else:
        quotient = _new_array(shape, kind, False)
        remainder = _new_array(shape, kind, False)
    size = quotient.size

    if kind == FLOAT and size:
        _begin_float_errors(&saved_errors)

    contiguous = mask is None and (
        (scalar_array is not None and scalar_array._shape == quotient._shape
         and scalar_array._storage.kind == kind and _is_contiguous(scalar_array))
        or (scalar_array is None and a._shape == quotient._shape and b._shape == quotient._shape
            and a._storage.kind == kind and b._storage.kind == kind
            and _is_contiguous(a) and _is_contiguous(b)))
    if contiguous and size:
        left_step, right_step = 1, 1
        if scalar_array is not None:
            if reverse:
                left_step = 0
            else:
                right_step = 0
        if kind == INT:
            ip = &scalar_int if reverse else <int64_t *>a._storage.data + a._offset
            jp = &scalar_int if scalar_array is not None and not reverse else <int64_t *>b._storage.data + b._offset
            iqp = <int64_t *>quotient._storage.data
            irp = <int64_t *>remainder._storage.data
            for i in range(size):
                _divmod_int(ip[i * left_step], jp[i * right_step], iqp + i, irp + i,
                            &divide_by_zero, &overflow)
        else:
            xp = &scalar if reverse else <double *>a._storage.data + a._offset
            yp = &scalar if scalar_array is not None and not reverse else <double *>b._storage.data + b._offset
            qp = <double *>quotient._storage.data
            rp = <double *>remainder._storage.data
            for i in range(size):
                _divmod_float(xp[i * left_step], yp[i * right_step], qp + i, rp + i)
    elif (size and not options and scalar_array is not None
            and scalar_array._ndim >= 1 and scalar_array._storage.kind == kind == INT):
        _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, quotient, size)
        for row in range(broadcast_rows.rows):
            ip = <int64_t *>scalar_array._storage.data + broadcast_rows.ai
            iqp = <int64_t *>quotient._storage.data + row * broadcast_rows.inner
            irp = <int64_t *>remainder._storage.data + row * broadcast_rows.inner
            if reverse:
                for i in range(broadcast_rows.inner):
                    _divmod_int(scalar_int, ip[i * broadcast_rows.step_a], iqp + i, irp + i,
                                &divide_by_zero, &overflow)
            else:
                for i in range(broadcast_rows.inner):
                    _divmod_int(ip[i * broadcast_rows.step_a], scalar_int, iqp + i, irp + i,
                                &divide_by_zero, &overflow)
            _broadcast_rows_next(&broadcast_rows)
    elif (size and not options and scalar_array is None
            and a._storage.kind == b._storage.kind == kind):
        _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for row in range(broadcast_rows.rows):
            if kind == INT:
                ip = <int64_t *>a._storage.data + broadcast_rows.ai
                jp = <int64_t *>b._storage.data + broadcast_rows.bi
                iqp = <int64_t *>quotient._storage.data + row * broadcast_rows.inner
                irp = <int64_t *>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_int(ip[i * broadcast_rows.step_a], jp[i * broadcast_rows.step_b],
                                iqp + i, irp + i, &divide_by_zero, &overflow)
            else:
                xp = <double *>a._storage.data + broadcast_rows.ai
                yp = <double *>b._storage.data + broadcast_rows.bi
                qp = <double *>quotient._storage.data + row * broadcast_rows.inner
                rp = <double *>remainder._storage.data + row * broadcast_rows.inner
                for i in range(broadcast_rows.inner):
                    _divmod_float(xp[i * broadcast_rows.step_a], yp[i * broadcast_rows.step_b],
                                  qp + i, rp + i)
            _broadcast_rows_next(&broadcast_rows)
    else:
        if scalar_array is None and not options:
            _broadcast_rows_init(&broadcast_rows, a, b, quotient, size)
        for i in range(size):
            if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, quotient, i)):
                continue
            if scalar_array is None and not options:
                ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
                bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
                inner_pos += 1
                if inner_pos == broadcast_rows.inner:
                    inner_pos = 0
                    _broadcast_rows_next(&broadcast_rows)
            elif scalar_array is None:
                ai = _fast_broadcast_offset(a, quotient, i)
                bi = _fast_broadcast_offset(b, quotient, i)
            else:
                ai = bi = _fast_broadcast_offset(scalar_array, quotient, i)
            if kind == INT:
                ix = scalar_int if reverse else _read_int(a._storage, ai)
                iy = scalar_int if scalar_array is not None and not reverse else _read_int(b._storage, bi)
                _divmod_int(ix, iy, &iq, &ir, &divide_by_zero, &overflow)
                _write_int(quotient._storage, i, iq)
                _write_int(remainder._storage, i, ir)
            else:
                x = scalar if reverse else _read_double(a._storage, ai)
                y = scalar if scalar_array is not None and not reverse else _read_double(b._storage, bi)
                _divmod_float(x, y, &q, &r)
                _write_double(quotient._storage, i, q)
                _write_double(remainder._storage, i, r)

    if kind == FLOAT and size:
        _finish_float_errors(&saved_errors, 18, False, False)
    elif divide_by_zero:
        warnings.warn("divide by zero encountered in divmod", RuntimeWarning, stacklevel=2)
    if overflow:
        warnings.warn("overflow encountered in divmod", RuntimeWarning, stacklevel=2)

    if options:
        return (_elementwise_output(quotient, mask, quotient_out),
                _elementwise_output(remainder, mask, remainder_out))
    if _is_scalar_input(left) and _is_scalar_input(right):
        return _scalar_result(quotient, True), _scalar_result(remainder, True)
    return quotient, remainder


cdef object _binary(object left, object right, int op, object out=None, object where=True):
    cdef nvarray a = None, b = None, result, scalar_array = None, mask = None, output = None
    cdef object scalar_value = None
    cdef tuple shape
    cdef int kind, akind, bkind, scalar_kind
    cdef bint integer, reverse = False, scalar_contiguous = False, valid_divisors
    cdef bint options = out is not None or where is not True, large_compare = False
    cdef bint half_power = op == 5 and type(right) is float and PyFloat_AsDouble(right) == 0.5
    cdef Py_ssize_t i, ai, bi, size, step_a, step_b
    cdef double x, y, z, scalar = 0.0
    cdef double *ap
    cdef double *bp
    cdef double *out_data
    cdef unsigned char *comparison_out
    cdef int64_t ix, iy, iz, scalar_int = 0
    cdef unsigned char scalar_bool
    cdef int64_t *integer_out
    cdef bint divide_by_zero = False, invalid = False, overflow = False
    cdef bint float_errors = False, temporary_output, contiguous_inputs
    cdef fexcept_t saved_errors
    cdef int scalar_overflow, relation = 0, power_mode = 0
    cdef object fast
    cdef _BroadcastRows broadcast_rows, mask_rows
    cdef Py_ssize_t inner_pos = 0, row
    cdef bint use_broadcast_rows = False
    if (not options and op <= 2 and type(left) is nvarray and type(right) is nvarray
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a, b = left, right
        if (a._ndim == 1 and b._ndim == 1 and a._dims[0] == b._dims[0]
                and a._dims[0] >= 4 and a._steps[0] == b._steps[0] == 1
                and a._storage.kind == b._storage.kind == FLOAT):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT, False)
            ap = <double *>a._storage.data + a._offset
            bp = <double *>b._storage.data + b._offset
            out_data = <double *>result._storage.data
            _begin_float_errors(&saved_errors)
            if op == 0:
                for i in range(size): out_data[i] = ap[i] + bp[i]
            elif op == 1:
                for i in range(size): out_data[i] = ap[i] - bp[i]
            else:
                for i in range(size): out_data[i] = ap[i] * bp[i]
            _finish_float_errors(&saved_errors, op, False, False)
            return result
    if (out is not None and where is True and op <= 2
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape and not _is_contiguous(output)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            size = _shape_size(output._shape)
            if (size and _strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)):
                _begin_float_errors(&saved_errors)
                use_broadcast_rows = _strided_float_arrays_output(
                    a, b, output, size, op, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
                if use_broadcast_rows:
                    return output
                use_broadcast_rows = False
    if (out is not None and where is True and op == 1
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._ndim == 1
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape
                and (a._steps[0] != 1 or b._steps[0] != 1)):
            size = a._dims[0]
            if size == 0:
                return output
            if (not output._storage.readonly and not output._storage.has_buffer
                    and not a._storage.has_buffer and not b._storage.has_buffer
                    and output._storage is not a._storage
                    and output._storage is not b._storage and _is_contiguous(output)):
                _begin_float_errors(&saved_errors)
                _broadcast_float_row(<double *>a._storage.data + a._offset,
                                     <double *>b._storage.data + b._offset,
                                     <double *>output._storage.data + output._offset,
                                     size, a._steps[0], b._steps[0], op)
                _finish_float_errors(&saved_errors, op, False, False)
                return output
            result = _new_array(a._shape, FLOAT, False)
            _begin_float_errors(&saved_errors)
            _broadcast_float_row(<double *>a._storage.data + a._offset,
                                 <double *>b._storage.data + b._offset,
                                 <double *>result._storage.data,
                                 size, a._steps[0], b._steps[0], op)
            _finish_float_errors(&saved_errors, op, False, False)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(<double *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(double))
            else:
                output._assign(result)
            return output
    if (out is not None and where is True and op == 5
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(output)):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            temporary_output = _output_needs_temporary(output, a, b, size, True)
            if temporary_output:
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double *>result._storage.data
            else:
                out_data = <double *>output._storage.data + output._offset
            _begin_float_errors(&saved_errors)
            _contiguous_power_float(<double *>a._storage.data + a._offset,
                                    <double *>b._storage.data + b._offset,
                                    out_data, size, 1, 1)
            _finish_float_errors(&saved_errors, op, False, False)
            if temporary_output:
                memcpy(<double *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(double))
            return output
    if (out is not None and where is True and op == 14
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._storage.kind == INT and b._storage.kind == INT
                and output._storage.kind == INT and a._shape == b._shape == output._shape
                and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            contiguous_inputs = _is_contiguous(a) and _is_contiguous(b)
            if (_is_contiguous(output)
                    and (contiguous_inputs
                         or (a._ndim == 1 and not output._storage.has_buffer
                             and not a._storage.has_buffer and not b._storage.has_buffer
                             and output._storage is not a._storage
                             and output._storage is not b._storage))):
                output._require_writable()
                temporary_output = (_output_needs_temporary(output, a, b, size, True)
                                    if contiguous_inputs else False)
                if temporary_output:
                    result = _new_array(a._shape, INT, False)
                    integer_out = <int64_t *>result._storage.data
                else:
                    integer_out = <int64_t *>output._storage.data + output._offset
                _contiguous_floor_divide_int(<int64_t *>a._storage.data + a._offset,
                                            <int64_t *>b._storage.data + b._offset,
                                            integer_out, size,
                                            a._steps[0] if a._ndim == 1 else 1,
                                            b._steps[0] if b._ndim == 1 else 1,
                                            &divide_by_zero, &overflow)
                if divide_by_zero:
                    warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                if overflow:
                    warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                if temporary_output:
                    memcpy(<int64_t *>output._storage.data + output._offset,
                           result._storage.data, size * sizeof(int64_t))
                return output
            result = _binary(left, right, op)
            if _is_contiguous(output):
                output._require_writable()
                memcpy(<int64_t *>output._storage.data + output._offset,
                       result._storage.data, size * sizeof(int64_t))
            else:
                output._assign(result)
            return output
    if out is not None and where is True and op <= 2:
        if isinstance(left, nvarray) and type(right) in (int, float, bool):
            scalar_array, scalar_value = left, right
        elif isinstance(right, nvarray) and type(left) in (int, float, bool):
            scalar_array, scalar_value = right, left
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        if (scalar_array is not None and output is not None
                and scalar_array._shape == output._shape and _is_contiguous(scalar_array)
                and output._storage.kind == scalar_array._storage.kind
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and type(scalar_value) is not float))):
            size = _shape_size(scalar_array._shape)
            if size == 0:
                return output
            if (scalar_array._storage.kind != FLOAT or type(scalar_value) is not float
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (_float_magnitude_bits(PyFloat_AS_DOUBLE(scalar_value))
                             <= <uint64_t>0x7ff0000000000000
                             or not _contains_nan(
                                 <double *>scalar_array._storage.data + scalar_array._offset, size)))):
                if (size > 3 and scalar_array._storage.kind == FLOAT
                        and _is_contiguous(output)
                        and (type(scalar_value) is float or not output._storage.readonly)):
                    if type(scalar_value) is float:
                        scalar = PyFloat_AS_DOUBLE(scalar_value)
                    elif type(scalar_value) is bool:
                        scalar = <double>(scalar_value is True)
                    else:
                        scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
                        scalar = (PyLong_AsDouble(scalar_value) if scalar_overflow
                                  else <double>scalar_int)
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                    if temporary_output:
                        result = _new_array(scalar_array._shape, FLOAT, False)
                        out_data = <double *>result._storage.data
                    else:
                        out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _float_scalar_loop(<double *>scalar_array._storage.data + scalar_array._offset,
                                       out_data, size, scalar,
                                       op, not isinstance(left, nvarray))
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(<double *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(double))
                    return output
                if (scalar_array._storage.kind == INT and _is_contiguous(output)):
                    if type(scalar_value) is bool:
                        scalar_int = scalar_value is True
                    else:
                        scalar_int = PyLong_AsLongLong(scalar_value)
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                    if temporary_output:
                        result = _new_array(scalar_array._shape, INT, False)
                        integer_out = <int64_t *>result._storage.data
                    else:
                        integer_out = <int64_t *>output._storage.data + output._offset
                    _integer_scalar_loop(<uint64_t *>scalar_array._storage.data + scalar_array._offset,
                                         <uint64_t *>integer_out, size, <uint64_t>scalar_int,
                                         1, op, not isinstance(left, nvarray))
                    if temporary_output:
                        memcpy(<int64_t *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(int64_t))
                    return output
                if scalar_array._storage.kind != FLOAT or _is_contiguous(output):
                    result = _binary(left, right, op)
                    output._assign(result)
                    return output
        scalar_array = None
        scalar_value = None
    if (isinstance(where, nvarray) and op <= 2
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        mask, a, b = where, left, right
        if (out is None and a._storage.kind == b._storage.kind == FLOAT
                and a._shape == b._shape and mask._storage.kind == BOOL
                and _broadcasts_to(mask, a)):
            output = _new_array(a._shape, FLOAT)
        elif isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        else:
            output = None
        if (output is not None and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and mask._storage.kind == BOOL and mask._ndim >= 1
                and a._shape == b._shape == output._shape and _broadcasts_to(mask, output)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            size = _shape_size(output._shape)
            if (size and (out is None or not _is_contiguous(output) or a._storage.has_buffer
                          or b._storage.has_buffer or mask._storage.has_buffer
                          or _strided_storage_overlaps_output(a, output, size)
                          or _strided_storage_overlaps_output(b, output, size))
                    and _strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)
                    and _strided_output_safe(mask, output, size)):
                _begin_float_errors(&saved_errors)
                use_broadcast_rows = _masked_float_output(
                    a, b, mask, output, size, 0.0, op, False, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
                if use_broadcast_rows:
                    return output
                use_broadcast_rows = False
    if (out is not None and isinstance(where, nvarray)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        mask, a, b = where, left, right
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        if (output is not None and mask._storage.kind == BOOL
                and a._storage.kind == b._storage.kind
                and a._shape == b._shape == mask._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(mask)
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = _shape_size(a._shape)
            if size == 0:
                return output
            if (a._storage.kind != FLOAT or op >= 8
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (not _contains_nan(<double *>a._storage.data + a._offset, size)
                             or not _contains_nan(<double *>b._storage.data + b._offset, size)))):
                result = _copy_array(output)
                if 8 <= op <= 13:
                    if a._storage.kind == FLOAT:
                        _masked_compare(<double *>a._storage.data + a._offset,
                                        <double *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                    elif a._storage.kind == INT:
                        _masked_compare(<int64_t *>a._storage.data + a._offset,
                                        <int64_t *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                    else:
                        _masked_compare(<unsigned char *>a._storage.data + a._offset,
                                        <unsigned char *>b._storage.data + b._offset,
                                        <unsigned char *>result._storage.data,
                                        <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                elif a._storage.kind == FLOAT:
                    _begin_float_errors(&saved_errors)
                    _masked_float_arithmetic(<double *>a._storage.data + a._offset,
                                             <double *>b._storage.data + b._offset,
                                             <double *>result._storage.data,
                                             <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                    _finish_float_errors(&saved_errors, op, False, False)
                elif a._storage.kind == INT:
                    _masked_integer_arithmetic(<uint64_t *>a._storage.data + a._offset,
                                               <uint64_t *>b._storage.data + b._offset,
                                               <uint64_t *>result._storage.data,
                                               <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                else:
                    _masked_boolean_arithmetic(<unsigned char *>a._storage.data + a._offset,
                                               <unsigned char *>b._storage.data + b._offset,
                                               <unsigned char *>result._storage.data,
                                               <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 1, 1)
                output._assign(result)
                return output
        if (output is not None and a._ndim > 0 and b._ndim > 0
                and mask._ndim > 0 and output._ndim > 0 and mask._storage.kind == BOOL
                and a._storage.kind == b._storage.kind
                and _broadcasts_to(a, output) and _broadcasts_to(b, output)
                and _broadcasts_to(mask, output)
                and not (a._storage.kind == FLOAT and op <= 2
                         and a._shape == b._shape == mask._shape == output._shape
                         and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(mask))
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            result = _copy_array(output)
            _broadcast_rows_init(&broadcast_rows, a, b, result, size)
            _broadcast_rows_init(&mask_rows, mask, mask, result, size)
            if a._storage.kind == FLOAT and op <= 2:
                _begin_float_errors(&saved_errors)
            for row in range(broadcast_rows.rows):
                if 8 <= op <= 13:
                    if a._storage.kind == FLOAT:
                        _masked_compare(<double *>a._storage.data + broadcast_rows.ai,
                                        <double *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a)
                    elif a._storage.kind == INT:
                        _masked_compare(<int64_t *>a._storage.data + broadcast_rows.ai,
                                        <int64_t *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a)
                    else:
                        _masked_compare(<unsigned char *>a._storage.data + broadcast_rows.ai,
                                        <unsigned char *>b._storage.data + broadcast_rows.bi,
                                        <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                        <unsigned char *>mask._storage.data + mask_rows.ai,
                                        broadcast_rows.inner, op, broadcast_rows.step_a,
                                        broadcast_rows.step_b, mask_rows.step_a)
                elif a._storage.kind == FLOAT:
                    _masked_float_arithmetic(<double *>a._storage.data + broadcast_rows.ai,
                                             <double *>b._storage.data + broadcast_rows.bi,
                                             <double *>result._storage.data + row * broadcast_rows.inner,
                                             <unsigned char *>mask._storage.data + mask_rows.ai,
                                             broadcast_rows.inner, op, broadcast_rows.step_a,
                                             broadcast_rows.step_b, mask_rows.step_a)
                elif a._storage.kind == INT:
                    _masked_integer_arithmetic(<uint64_t *>a._storage.data + broadcast_rows.ai,
                                               <uint64_t *>b._storage.data + broadcast_rows.bi,
                                               <uint64_t *>result._storage.data + row * broadcast_rows.inner,
                                               <unsigned char *>mask._storage.data + mask_rows.ai,
                                               broadcast_rows.inner, op, broadcast_rows.step_a,
                                               broadcast_rows.step_b, mask_rows.step_a)
                else:
                    _masked_boolean_arithmetic(<unsigned char *>a._storage.data + broadcast_rows.ai,
                                               <unsigned char *>b._storage.data + broadcast_rows.bi,
                                               <unsigned char *>result._storage.data + row * broadcast_rows.inner,
                                               <unsigned char *>mask._storage.data + mask_rows.ai,
                                               broadcast_rows.inner, op, broadcast_rows.step_a,
                                               broadcast_rows.step_b, mask_rows.step_a)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            if a._storage.kind == FLOAT and op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            output._assign(result)
            return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly and mask._storage.kind == BOOL
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output) and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            _broadcast_rows_init(&broadcast_rows, a, b, output, size)
            _broadcast_rows_init(&mask_rows, mask, mask, output, size)
            if op <= 2:
                _begin_float_errors(&saved_errors)
            for row in range(broadcast_rows.rows):
                out_data = (<double *>output._storage.data + output._offset + row * broadcast_rows.inner
                            if op <= 2 else NULL)
                comparison_out = (<unsigned char *>output._storage.data + output._offset + row * broadcast_rows.inner
                                  if op >= 8 else NULL)
                if a._storage.kind == FLOAT:
                    if b._storage.kind == INT:
                        _masked_mixed_float_row(
                            <double *>a._storage.data + broadcast_rows.ai,
                            <int64_t *>b._storage.data + broadcast_rows.bi, out_data, comparison_out,
                            <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                            broadcast_rows.step_a, broadcast_rows.step_b, mask_rows.step_a, op, False)
                    else:
                        _masked_mixed_float_row(
                            <double *>a._storage.data + broadcast_rows.ai,
                            <unsigned char *>b._storage.data + broadcast_rows.bi, out_data, comparison_out,
                            <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                            broadcast_rows.step_a, broadcast_rows.step_b, mask_rows.step_a, op, False)
                elif a._storage.kind == INT:
                    _masked_mixed_float_row(
                        <double *>b._storage.data + broadcast_rows.bi,
                        <int64_t *>a._storage.data + broadcast_rows.ai, out_data, comparison_out,
                        <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                        broadcast_rows.step_b, broadcast_rows.step_a, mask_rows.step_a, op, True)
                else:
                    _masked_mixed_float_row(
                        <double *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>a._storage.data + broadcast_rows.ai, out_data, comparison_out,
                        <unsigned char *>mask._storage.data + mask_rows.ai, broadcast_rows.inner,
                        broadcast_rows.step_b, broadcast_rows.step_a, mask_rows.step_a, op, True)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            if op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        if (output is not None and (op <= 2 or op in (6, 7, 15) or 8 <= op <= 13)
                and not output._storage.readonly and mask._storage.kind == BOOL
                and output._storage.kind == (BOOL if 8 <= op <= 13 else INT)
                and a._storage.kind != b._storage.kind
                and a._storage.kind != FLOAT and b._storage.kind != FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output) and _broadcasts_to(mask, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and not mask._storage.has_buffer
                and output._storage is not a._storage and output._storage is not b._storage
                and output._storage is not mask._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            _broadcast_rows_init(&broadcast_rows, a, b, output, size)
            _broadcast_rows_init(&mask_rows, mask, mask, output, size)
            for row in range(broadcast_rows.rows):
                integer_out = (<int64_t *>output._storage.data + output._offset + row * broadcast_rows.inner
                               if op <= 2 or op in (6, 7, 15) else NULL)
                comparison_out = (<unsigned char *>output._storage.data + output._offset + row * broadcast_rows.inner
                                  if 8 <= op <= 13 else NULL)
                if a._storage.kind == INT:
                    _masked_mixed_integer_row(
                        <int64_t *>a._storage.data + broadcast_rows.ai,
                        <unsigned char *>b._storage.data + broadcast_rows.bi,
                        integer_out, comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        mask_rows.step_a, op, False)
                else:
                    _masked_mixed_integer_row(
                        <int64_t *>b._storage.data + broadcast_rows.bi,
                        <unsigned char *>a._storage.data + broadcast_rows.ai,
                        integer_out, comparison_out, <unsigned char *>mask._storage.data + mask_rows.ai,
                        broadcast_rows.inner, broadcast_rows.step_b, broadcast_rows.step_a,
                        mask_rows.step_a, op, True)
                _broadcast_rows_next(&broadcast_rows)
                _broadcast_rows_next(&mask_rows)
            return output
    if (out is not None and where is True
            and (op <= 3 or 6 <= op <= 13 or 15 <= op <= 17)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and a._storage.kind == b._storage.kind
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b)
                and ((8 <= op <= 13 and output._storage.kind == BOOL)
                     or (op <= 2 and output._storage.kind == a._storage.kind
                         and not (op == 1 and a._storage.kind == BOOL))
                     or (op == 3 and a._storage.kind == FLOAT and output._storage.kind == FLOAT)
                     or (op in (6, 7, 15) and a._storage.kind != FLOAT
                         and output._storage.kind == a._storage.kind)
                     or (op in (16, 17) and a._storage.kind == INT
                         and output._storage.kind == INT))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            if size == 0:
                return output
            if (a._storage.kind != FLOAT or op == 1 or op >= 8
                    or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and (not _contains_nan(<double *>a._storage.data + a._offset, size)
                             or not _contains_nan(<double *>b._storage.data + b._offset, size)))):
                if (8 <= op <= 13 and _is_contiguous(output)
                        and not _contiguous_storage_overlaps(output, size, a, size)
                        and not _contiguous_storage_overlaps(output, size, b, size)):
                    output._require_writable()
                    if a._storage.kind == FLOAT:
                        _array_compare(<double *>a._storage.data + a._offset,
                                       <double *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    elif a._storage.kind == INT:
                        _array_compare(<int64_t *>a._storage.data + a._offset,
                                       <int64_t *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    else:
                        _array_compare(<unsigned char *>a._storage.data + a._offset,
                                       <unsigned char *>b._storage.data + b._offset,
                                       <unsigned char *>output._storage.data + output._offset, size, op)
                    return output
                if (op in (6, 7, 15) and a._storage.kind != FLOAT and _is_contiguous(output)):
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, a, b, size, True)
                    if temporary_output:
                        result = _new_array(a._shape, a._storage.kind, False)
                    else:
                        result = output
                    if a._storage.kind == INT:
                        _array_bitwise(<int64_t *>a._storage.data + a._offset,
                                       <int64_t *>b._storage.data + b._offset,
                                       <int64_t *>result._storage.data + result._offset, size, op)
                    else:
                        _array_bitwise(<unsigned char *>a._storage.data + a._offset,
                                       <unsigned char *>b._storage.data + b._offset,
                                       <unsigned char *>result._storage.data + result._offset, size, op)
                    if temporary_output:
                        memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                               result._storage.data, size * _itemsize(output._storage.kind))
                    return output
                if (op <= 2 and size > 3 and a._storage.kind == FLOAT
                        and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                        and _is_contiguous(output)):
                    output._require_writable()
                    temporary_output = _output_needs_temporary(output, a, b, size, True)
                    ap = <double *>a._storage.data + a._offset
                    bp = <double *>b._storage.data + b._offset
                    if temporary_output:
                        result = _new_array(a._shape, FLOAT, False)
                        out_data = <double *>result._storage.data
                    else:
                        out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if op == 0:
                        for i in range(size): out_data[i] = ap[i] + bp[i]
                    elif op == 1:
                        for i in range(size): out_data[i] = ap[i] - bp[i]
                    else:
                        for i in range(size): out_data[i] = ap[i] * bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                    if temporary_output:
                        memcpy(<double *>output._storage.data + output._offset,
                               result._storage.data, size * sizeof(double))
                    return output
                if (op == 1 and size > 3 and a._storage.kind == FLOAT
                        and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
                    result = _new_array(a._shape, FLOAT, False)
                    ap = <double *>a._storage.data + a._offset
                    bp = <double *>b._storage.data + b._offset
                    out_data = <double *>result._storage.data
                    _begin_float_errors(&saved_errors)
                    for i in range(size):
                        out_data[i] = ap[i] - bp[i]
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    result = _binary(left, right, op)
                if op == 1 and _is_contiguous(output):
                    output._require_writable()
                    memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                           result._storage.data, size * _itemsize(output._storage.kind))
                else:
                    output._assign(result)
                return output
    if (out is not None and where is True and (op <= 3 or op in (6, 7, 15) or 8 <= op <= 13)
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        if isinstance(out, nvarray):
            output = out
        elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
            output = out[0]
        a, b = left, right
        if (output is not None and op <= 3 and not output._storage.readonly
                and a._storage.kind == b._storage.kind == output._storage.kind == FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if (_strided_output_safe(a, output, size)
                    and _strided_output_safe(b, output, size)):
                _begin_float_errors(&saved_errors)
                if _broadcast_binary_native(a, b, output, size, op):
                    _finish_float_errors(&saved_errors, op, False, False)
                    return output
                _finish_float_errors(&saved_errors, op, False, False)
        if (output is not None and 8 <= op <= 13 and output._storage.kind == BOOL
                and not output._storage.readonly and _is_contiguous(output)
                and _broadcasts_to(a, output) and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op):
                return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and a._shape == b._shape == output._shape
                and _is_contiguous(a) and _is_contiguous(b) and _is_contiguous(output)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if (not _contiguous_storage_overlaps(output, size, a, size)
                    and not _contiguous_storage_overlaps(output, size, b, size)):
                if op <= 2:
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                                    <int64_t *>b._storage.data + b._offset,
                                                    out_data, size, op, False)
                        else:
                            _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                                    <unsigned char *>b._storage.data + b._offset,
                                                    out_data, size, op, False)
                    elif a._storage.kind == INT:
                        _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                                <int64_t *>a._storage.data + a._offset,
                                                out_data, size, op, True)
                    else:
                        _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                                <unsigned char *>a._storage.data + a._offset,
                                                out_data, size, op, True)
                    _finish_float_errors(&saved_errors, op, False, False)
                else:
                    if a._storage.kind == FLOAT:
                        if b._storage.kind == INT:
                            _mixed_float_compare(<double *>a._storage.data + a._offset,
                                                 <int64_t *>b._storage.data + b._offset,
                                                 <unsigned char *>output._storage.data + output._offset,
                                                 size, op, False)
                        else:
                            _mixed_float_compare(<double *>a._storage.data + a._offset,
                                                 <unsigned char *>b._storage.data + b._offset,
                                                 <unsigned char *>output._storage.data + output._offset,
                                                 size, op, False)
                    elif a._storage.kind == INT:
                        _mixed_float_compare(<double *>b._storage.data + b._offset,
                                             <int64_t *>a._storage.data + a._offset,
                                             <unsigned char *>output._storage.data + output._offset,
                                             size, op, True)
                    else:
                        _mixed_float_compare(<double *>b._storage.data + b._offset,
                                             <unsigned char *>a._storage.data + a._offset,
                                             <unsigned char *>output._storage.data + output._offset,
                                             size, op, True)
                return output
        if (output is not None and (op <= 2 or 8 <= op <= 13)
                and not output._storage.readonly
                and output._storage.kind == (BOOL if op >= 8 else FLOAT)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if op <= 2:
                _begin_float_errors(&saved_errors)
            _broadcast_mixed_float_arrays(a, b, output, size, op)
            if op <= 2:
                _finish_float_errors(&saved_errors, op, False, False)
            return output
        if (output is not None and (op <= 2 or op in (6, 7, 15))
                and not output._storage.readonly and output._storage.kind == INT
                and a._storage.kind != b._storage.kind
                and a._storage.kind != FLOAT and b._storage.kind != FLOAT
                and _is_contiguous(output) and _broadcasts_to(a, output)
                and _broadcasts_to(b, output)
                and not output._storage.has_buffer and not a._storage.has_buffer
                and not b._storage.has_buffer and output._storage is not a._storage
                and output._storage is not b._storage):
            size = _shape_size(output._shape)
            if size == 0:
                return output
            if _broadcast_binary_native(a, b, output, size, op):
                return output
    if not options and op <= 3:
        if isinstance(left, nvarray):
            fast = _small_float_binary(left, right, op, False)
            if fast is not None:
                return fast
        elif isinstance(right, nvarray):
            fast = _small_float_binary(right, left, op, True)
            if fast is not None:
                return fast
    if (not options and op <= 5 and isinstance(left, nvarray) and isinstance(right, nvarray)
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a, b = left, right
        if (op == 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._shape == b._shape
                and not (_is_contiguous(a) and _is_contiguous(b))):
            size = _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(a, b, result, <double *>result._storage.data,
                                             size, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (op == 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._ndim >= 1 and b._ndim >= 1 and a._shape != b._shape):
            shape = _broadcast_shape(a._shape, b._shape)
            size = _shape_size(shape)
            result = _new_array(shape, FLOAT, False)
            if size:
                _broadcast_rows_init(&broadcast_rows, a, b, result, size)
                _begin_float_errors(&saved_errors)
                for row in range(broadcast_rows.rows):
                    _divide_strided_with_zeros(
                        <double *>a._storage.data + broadcast_rows.ai,
                        <double *>b._storage.data + broadcast_rows.bi,
                        <double *>result._storage.data + row * broadcast_rows.inner,
                        broadcast_rows.inner, broadcast_rows.step_a, broadcast_rows.step_b,
                        &divide_by_zero, &invalid)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (op == 0 and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and (a._storage.kind == FLOAT) != (b._storage.kind == FLOAT)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                if a._storage.kind == FLOAT:
                    if b._storage.kind == INT:
                        _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                         <int64_t *>b._storage.data + b._offset,
                                         <double *>result._storage.data, size, op, False)
                    else:
                        _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                         <unsigned char *>b._storage.data + b._offset,
                                         <double *>result._storage.data, size, op, False)
                elif a._storage.kind == INT:
                    _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                     <int64_t *>a._storage.data + a._offset,
                                     <double *>result._storage.data, size, op, True)
                else:
                    _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                                     <unsigned char *>a._storage.data + a._offset,
                                     <double *>result._storage.data, size, op, True)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            if not size:
                return _new_array(a._shape, FLOAT, False)
            if size > 1:
                ap = <double *>a._storage.data + a._offset
                bp = <double *>b._storage.data + b._offset
            if size > 1 and (op != 3 or _nonzero_divisors(bp, size)):
                result = _new_array(a._shape, FLOAT, False)
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                if op == 0:
                    for i in range(size): out_data[i] = ap[i] + bp[i]
                elif op == 1:
                    for i in range(size): out_data[i] = ap[i] - bp[i]
                elif op == 2:
                    for i in range(size): out_data[i] = ap[i] * bp[i]
                elif op == 3:
                    _float_array_divide(ap, bp, out_data, size)
                elif op == 4:
                    for i in range(size):
                        x, y = ap[i], bp[i]
                        if isnan(x) or isnan(y):
                            z = x + y
                        else:
                            z = fmod(x, y)
                            if not isnan(z):
                                if z == 0:
                                    z = copysign(0.0, y)
                                elif (z < 0) != (y < 0):
                                    z += y
                        out_data[i] = z
                else:
                    for i in range(size): out_data[i] = c_pow(ap[i], bp[i])
                _finish_float_errors(&saved_errors, op, False, False)
                return result
        if op <= 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT:
            if _broadcasts_to(b, a):
                shape = a._shape
            elif _broadcasts_to(a, b):
                shape = b._shape
            else:
                shape = None
            if shape is not None:
                size = _shape_size(shape)
                result = _new_array(shape, FLOAT, False)
                if not size:
                    return result
                _begin_float_errors(&saved_errors)
                if _broadcast_binary_native(a, b, result, size, op):
                    _finish_float_errors(&saved_errors, op, False, False)
                    return result
                _finish_float_errors(&saved_errors, op, False, False)
    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        a = scalar_array = left
        scalar_value = right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        b = scalar_array = right
        scalar_value = left
        reverse = True
    if scalar_array is not None:
        if type(scalar_value) is int:
            scalar_kind = INT
            scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
            if scalar_overflow and (scalar_array._storage.kind == FLOAT or op == 3):
                scalar = PyLong_AsDouble(scalar_value)
            elif scalar_overflow and scalar_array._storage.kind == INT and 8 <= op <= 13:
                relation = scalar_overflow if reverse else -scalar_overflow
                if op == 8: iz = relation < 0
                elif op == 9: iz = relation <= 0
                elif op == 10: iz = 0
                elif op == 11: iz = 1
                elif op == 12: iz = relation > 0
                else: iz = relation >= 0
                if not options:
                    result = _new_array(scalar_array._shape, BOOL, False)
                    size = _shape_size(scalar_array._shape)
                    memset(result._storage.data, iz, size)
                    return result
                large_compare = True
            elif scalar_overflow:
                scalar_int = PyLong_AsLongLong(scalar_value)
            else:
                scalar = <double>scalar_int
        elif type(scalar_value) is bool:
            scalar_kind = BOOL
            scalar_int = scalar_value is True
            scalar = <double>scalar_int
        else:
            scalar_kind = FLOAT
            scalar = PyFloat_AsDouble(scalar_value)
        if (op == 5 and not reverse
                and (scalar_array._storage.kind == FLOAT or scalar_kind == FLOAT)):
            power_mode = _scalar_power_mode(scalar)
        shape = scalar_array._shape
        size = _shape_size(shape)
        scalar_contiguous = _is_contiguous(scalar_array)
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and 8 <= op <= 13 and not large_compare
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            result = _new_array(shape, BOOL, False)
            if size:
                scalar_bool = <unsigned char>scalar_int
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    comparison_out = <unsigned char *>result._storage.data + row * broadcast_rows.inner
                    if scalar_array._storage.kind == FLOAT:
                        ap = <double *>scalar_array._storage.data + broadcast_rows.ai
                        if reverse:
                            _broadcast_compare_row(&scalar, ap, comparison_out, broadcast_rows.inner,
                                                   0, broadcast_rows.step_a, op)
                        else:
                            _broadcast_compare_row(ap, &scalar, comparison_out, broadcast_rows.inner,
                                                   broadcast_rows.step_a, 0, op)
                    elif scalar_array._storage.kind == INT:
                        if reverse:
                            _broadcast_compare_row(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                comparison_out, broadcast_rows.inner, 0, broadcast_rows.step_a, op)
                        else:
                            _broadcast_compare_row(
                                <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                                comparison_out, broadcast_rows.inner, broadcast_rows.step_a, 0, op)
                    elif reverse:
                        _broadcast_compare_row(
                            &scalar_bool, <unsigned char *>scalar_array._storage.data + broadcast_rows.ai,
                            comparison_out, broadcast_rows.inner, 0, broadcast_rows.step_a, op)
                    else:
                        _broadcast_compare_row(
                            <unsigned char *>scalar_array._storage.data + broadcast_rows.ai, &scalar_bool,
                            comparison_out, broadcast_rows.inner, broadcast_rows.step_a, 0, op)
                    _broadcast_rows_next(&broadcast_rows)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == INT and scalar_kind != FLOAT
                and op in (4, 5, 14, 16, 17)):
            result = _new_array(shape, INT, False)
            if size:
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    integer_out = <int64_t *>result._storage.data + row * broadcast_rows.inner
                    if op in (16, 17):
                        for i in range(broadcast_rows.inner):
                            ix = (<int64_t *>scalar_array._storage.data)[
                                broadcast_rows.ai + i * broadcast_rows.step_a]
                            integer_out[i] = (_shift_integer(scalar_int, ix, op) if reverse
                                              else _shift_integer(ix, scalar_int, op))
                    elif reverse:
                        if op == 4:
                            _contiguous_remainder_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a, &divide_by_zero)
                        elif op == 5:
                            _contiguous_power_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a)
                        else:
                            _contiguous_floor_divide_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + broadcast_rows.ai,
                                integer_out, broadcast_rows.inner, 0, broadcast_rows.step_a,
                                &divide_by_zero, &overflow)
                    elif op == 4:
                        _contiguous_remainder_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0, &divide_by_zero)
                    elif op == 5:
                        _contiguous_power_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0)
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t *>scalar_array._storage.data + broadcast_rows.ai, &scalar_int,
                            integer_out, broadcast_rows.inner, broadcast_rows.step_a, 0,
                            &divide_by_zero, &overflow)
                    _broadcast_rows_next(&broadcast_rows)
                if divide_by_zero:
                    name = "floor_divide" if op == 14 else "remainder"
                    warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
                if overflow:
                    warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == FLOAT and op in (5, 14)):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    ap = <double *>scalar_array._storage.data + broadcast_rows.ai
                    out_data = <double *>result._storage.data + row * broadcast_rows.inner
                    if op == 5:
                        if reverse:
                            _contiguous_power_float(&scalar, ap, out_data, broadcast_rows.inner,
                                                    0, broadcast_rows.step_a)
                        else:
                            _contiguous_power_float(ap, &scalar, out_data, broadcast_rows.inner,
                                                    broadcast_rows.step_a, 0)
                    elif reverse:
                        _contiguous_floor_divide_float(&scalar, ap, out_data, broadcast_rows.inner,
                                                       0, broadcast_rows.step_a)
                    else:
                        _contiguous_floor_divide_float(ap, &scalar, out_data, broadcast_rows.inner,
                                                       broadcast_rows.step_a, 0)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (not options and not scalar_contiguous and scalar_array._ndim >= 1
                and scalar_array._storage.kind == INT and op == 3):
            result = _new_array(shape, FLOAT, False)
            if size:
                _begin_float_errors(&saved_errors)
                _broadcast_rows_init(&broadcast_rows, scalar_array, scalar_array, result, size)
                for row in range(broadcast_rows.rows):
                    out_data = <double *>result._storage.data + row * broadcast_rows.inner
                    for i in range(broadcast_rows.inner):
                        x = <double>(<int64_t *>scalar_array._storage.data)[
                            broadcast_rows.ai + i * broadcast_rows.step_a]
                        if reverse:
                            out_data[i] = _divide_with_zero(scalar, x, &divide_by_zero, &invalid)
                        else:
                            out_data[i] = _divide_with_zero(x, scalar, &divide_by_zero, &invalid)
                    _broadcast_rows_next(&broadcast_rows)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == INT and scalar_kind != FLOAT):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            else:
                output = None
            if (size and output is not None and not output._storage.readonly
                    and output._storage.kind == INT and output._shape == shape
                    and (not scalar_contiguous or not _is_contiguous(output))
                    and _strided_output_safe(scalar_array, output, size)):
                _integer_scalar_rows(scalar_array, output, size, <uint64_t>scalar_int, op, reverse)
                return output
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_array._ndim >= 1
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and output._shape == shape
                    and not _is_contiguous(output)
                    and _strided_output_safe(scalar_array, output, size)):
                if size:
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_output(scalar_array, output, size, scalar, op,
                                                 reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and where is True and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_array._ndim >= 1
                and not scalar_contiguous and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == FLOAT
                    and not output._storage.readonly and output._shape == shape
                    and _is_contiguous(output)
                    and _strided_output_safe(scalar_array, output, size)):
                if size:
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                               reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and where is True and scalar_contiguous
                and ((scalar_array._storage.kind == INT and scalar_kind != FLOAT
                      and op in (6, 7, 14, 15))
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL
                         and op in (6, 7, 15))
                     or (scalar_array._storage.kind == FLOAT and op in (4, 5)))):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == scalar_array._storage.kind
                    and not output._storage.readonly and output._shape == shape
                    and _is_contiguous(output)):
                if size == 0:
                    return output
                output._require_writable()
                temporary_output = _output_needs_temporary(output, scalar_array, None, size, True)
                if temporary_output:
                    result = _new_array(shape, output._storage.kind, False)
                else:
                    result = output
                if scalar_array._storage.kind == FLOAT:
                    out_data = <double *>result._storage.data + result._offset
                    ap = <double *>scalar_array._storage.data + scalar_array._offset
                    _begin_float_errors(&saved_errors)
                    if op == 4:
                        if reverse:
                            _contiguous_remainder_float(&scalar, ap, out_data, size, 0, 1)
                        else:
                            _contiguous_remainder_float(ap, &scalar, out_data, size, 1, 0)
                    elif reverse:
                        _contiguous_power_float(&scalar, ap, out_data, size, 0, 1)
                    else:
                        _contiguous_power_float(ap, &scalar, out_data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                elif scalar_array._storage.kind == INT:
                    integer_out = <int64_t *>result._storage.data + result._offset
                    if op == 14:
                        if reverse:
                            _contiguous_floor_divide_int(
                                &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                                integer_out, size, 0, 1, &divide_by_zero, &overflow)
                        else:
                            _contiguous_floor_divide_int(
                                <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                                integer_out, size, 1, 0, &divide_by_zero, &overflow)
                        if divide_by_zero:
                            warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                        if overflow:
                            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                    else:
                        _scalar_bitwise(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                        integer_out, size, scalar_int, op)
                else:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <unsigned char *>result._storage.data + result._offset,
                                    size, scalar_int, op)
                if temporary_output:
                    memcpy(<char *>output._storage.data + output._offset * _itemsize(output._storage.kind),
                           result._storage.data, size * _itemsize(output._storage.kind))
                return output
        if (isinstance(where, nvarray) and op <= 2
                and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            mask = where
            if out is None and mask._storage.kind == BOOL and _broadcasts_to(mask, scalar_array):
                output = _new_array(shape, FLOAT)
            elif isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            else:
                output = None
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and mask._storage.kind == BOOL and mask._ndim >= 1
                    and output._shape == shape
                    and (not scalar_contiguous or out is None or not _is_contiguous(output)
                         or mask._shape != shape or not _is_contiguous(mask)
                         or _strided_storage_overlaps_output(scalar_array, output, size))
                    and _broadcasts_to(mask, output)
                    and _strided_output_safe(scalar_array, output, size)
                    and _strided_output_safe(mask, output, size)):
                if size:
                    _begin_float_errors(&saved_errors)
                    _masked_float_output(scalar_array, None, mask, output, size, scalar, op,
                                         reverse, &divide_by_zero, &invalid)
                    _finish_float_errors(&saved_errors, op, False, False)
                return output
        if (out is not None and isinstance(where, nvarray) and op <= 2
                and scalar_array._storage.kind == FLOAT and scalar_contiguous):
            mask = where
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and not output._storage.readonly
                    and output._storage.kind == FLOAT and mask._storage.kind == BOOL
                    and output._shape == mask._shape == shape
                    and _is_contiguous(output) and _is_contiguous(mask)
                    and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                    and (_float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000
                         or not _contains_nan(
                             <double *>scalar_array._storage.data + scalar_array._offset, size))):
                if size == 0:
                    return output
                if (not _contiguous_storage_overlaps(output, size, scalar_array, size)
                        and not _contiguous_storage_overlaps(output, size, mask, size)):
                    ap = <double *>scalar_array._storage.data + scalar_array._offset
                    out_data = <double *>output._storage.data + output._offset
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _masked_float_arithmetic(&scalar, ap, out_data,
                                                 <unsigned char *>mask._storage.data + mask._offset,
                                                 size, op, 0, 1, 1)
                    else:
                        _masked_float_arithmetic(ap, &scalar, out_data,
                                                 <unsigned char *>mask._storage.data + mask._offset,
                                                 size, op, 1, 0, 1)
                    _finish_float_errors(&saved_errors, op, False, False)
                    return output
        if (out is not None and where is True and 8 <= op <= 13 and not large_compare
                and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == BOOL
                    and output._shape == shape and _is_contiguous(output)):
                if size == 0:
                    return output
                if not _contiguous_storage_overlaps(output, size, scalar_array, size):
                    output._require_writable()
                    if reverse:
                        if op == 8: op = 12
                        elif op == 9: op = 13
                        elif op == 12: op = 8
                        elif op == 13: op = 9
                    if scalar_array._storage.kind == FLOAT:
                        _float_scalar_compare(
                            <double *>scalar_array._storage.data + scalar_array._offset,
                            <unsigned char *>output._storage.data + output._offset, size, scalar, op)
                    elif scalar_array._storage.kind == INT:
                        _int_scalar_compare(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <unsigned char *>output._storage.data + output._offset, size, scalar_int, op)
                    else:
                        scalar_bool = <unsigned char>scalar_int
                        _broadcast_compare_row(
                            <unsigned char *>scalar_array._storage.data + scalar_array._offset,
                            &scalar_bool, <unsigned char *>output._storage.data + output._offset,
                            size, 1, 0, op)
                    return output
        if (out is not None and isinstance(where, nvarray) and 8 <= op <= 13
                and not large_compare and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT)
                     or (scalar_array._storage.kind == BOOL and scalar_kind == BOOL))):
            mask = where
            if isinstance(out, nvarray):
                output = out
            elif isinstance(out, tuple) and len(out) == 1 and isinstance(out[0], nvarray):
                output = out[0]
            if (output is not None and output._storage.kind == BOOL and mask._storage.kind == BOOL
                    and output._shape == mask._shape == shape
                    and _is_contiguous(output) and _is_contiguous(mask)):
                if size == 0:
                    return output
                if (not _contiguous_storage_overlaps(output, size, scalar_array, size)
                        and not _contiguous_storage_overlaps(output, size, mask, size)):
                    output._require_writable()
                    if scalar_array._storage.kind == FLOAT:
                        if reverse:
                            _masked_compare(&scalar,
                                            <double *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1)
                        else:
                            _masked_compare(<double *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1)
                    elif scalar_array._storage.kind == INT:
                        if reverse:
                            _masked_compare(&scalar_int,
                                            <int64_t *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1)
                        else:
                            _masked_compare(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar_int, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1)
                    else:
                        scalar_bool = <unsigned char>scalar_int
                        if reverse:
                            _masked_compare(&scalar_bool,
                                            <unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                            <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 0, 1, 1)
                        else:
                            _masked_compare(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                            &scalar_bool, <unsigned char *>output._storage.data + output._offset,
                                            <unsigned char *>mask._storage.data + mask._offset, size, op, 1, 0, 1)
                    return output
        if (not options and op <= 2 and scalar_array._storage.kind == INT
                and scalar_kind != FLOAT):
            result = _new_array(shape, INT, False)
            if size:
                if scalar_contiguous or scalar_array._ndim == 1:
                    _integer_scalar_loop(
                        <uint64_t *>scalar_array._storage.data + scalar_array._offset,
                        <uint64_t *>result._storage.data, size, <uint64_t>scalar_int,
                        1 if scalar_contiguous else scalar_array._steps[0], op, reverse)
                else:
                    _integer_scalar_rows(scalar_array, result, size, <uint64_t>scalar_int, op, reverse)
            return result
        if not options and op == 5 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_power_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_power_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_power_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_power_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 4 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_remainder_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1, &divide_by_zero)
                    else:
                        _contiguous_remainder_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0, &divide_by_zero)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in remainder", RuntimeWarning, stacklevel=2)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_remainder_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_remainder_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if not options and op == 14 and scalar_contiguous:
            if scalar_array._storage.kind == INT and scalar_kind != FLOAT:
                result = _new_array(shape, INT, False)
                if size:
                    if reverse:
                        _contiguous_floor_divide_int(
                            &scalar_int, <int64_t *>scalar_array._storage.data + scalar_array._offset,
                            <int64_t *>result._storage.data, size, 0, 1, &divide_by_zero, &overflow)
                    else:
                        _contiguous_floor_divide_int(
                            <int64_t *>scalar_array._storage.data + scalar_array._offset, &scalar_int,
                            <int64_t *>result._storage.data, size, 1, 0, &divide_by_zero, &overflow)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                    if overflow:
                        warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                return result
            if scalar_array._storage.kind == FLOAT:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    if reverse:
                        _contiguous_floor_divide_float(
                            &scalar, <double *>scalar_array._storage.data + scalar_array._offset,
                            <double *>result._storage.data, size, 0, 1)
                    else:
                        _contiguous_floor_divide_float(
                            <double *>scalar_array._storage.data + scalar_array._offset, &scalar,
                            <double *>result._storage.data, size, 1, 0)
                    _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
                return result
        if (not options and op in (16, 17) and scalar_array._storage.kind == INT
                and scalar_kind != FLOAT and scalar_contiguous):
            result = _new_array(shape, INT, False)
            if size:
                _contiguous_scalar_shift(
                    <int64_t *>scalar_array._storage.data + scalar_array._offset,
                    <int64_t *>result._storage.data, size, scalar_int, op, reverse,
                )
            return result
        if (not options and op in (6, 7, 15) and scalar_contiguous
                and scalar_array._storage.kind != FLOAT and scalar_kind != FLOAT):
            kind = BOOL if scalar_array._storage.kind == BOOL and scalar_kind == BOOL else INT
            result = _new_array(shape, kind, False)
            if size:
                if scalar_array._storage.kind == INT:
                    _scalar_bitwise(<int64_t *>scalar_array._storage.data + scalar_array._offset,
                                    <int64_t *>result._storage.data, size, scalar_int, op)
                elif kind == BOOL:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <unsigned char *>result._storage.data, size, scalar_int, op)
                else:
                    _scalar_bitwise(<unsigned char *>scalar_array._storage.data + scalar_array._offset,
                                    <int64_t *>result._storage.data, size, scalar_int, op)
            return result
        if (not options and op in (6, 7, 15) and not scalar_contiguous
                and scalar_array._storage.kind != FLOAT and scalar_kind != FLOAT):
            kind = BOOL if scalar_array._storage.kind == BOOL and scalar_kind == BOOL else INT
            result = _new_array(shape, kind, False)
            _strided_bitwise_scalar(scalar_array, result, size, scalar_int, op)
            return result
        if (not options and op == 3 and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and not scalar_contiguous
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                           reverse, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (not options and op == 3 and scalar_array._storage.kind == FLOAT
                and scalar_contiguous and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)):
            if reverse:
                valid_divisors = _nonzero_divisors(
                    <double *>scalar_array._storage.data + scalar_array._offset, size)
            else:
                valid_divisors = _nonzero_divisors(&scalar, 1)
            if valid_divisors:
                result = _new_array(shape, FLOAT, False)
                if size:
                    _begin_float_errors(&saved_errors)
                    _float_scalar_divide(
                        <double *>scalar_array._storage.data + scalar_array._offset,
                        <double *>result._storage.data, size, scalar, reverse)
                    _finish_float_errors(&saved_errors, op, False, False)
                return result
        if (not options and 8 <= op <= 13 and scalar_contiguous
                and (scalar_array._storage.kind == FLOAT
                     or (scalar_array._storage.kind == INT and scalar_kind != FLOAT))):
            result = _new_array(shape, BOOL, False)
            if reverse:
                if op == 8: op = 12
                elif op == 9: op = 13
                elif op == 12: op = 8
                elif op == 13: op = 9
            if scalar_array._storage.kind == FLOAT:
                _float_scalar_compare(
                    <double *>scalar_array._storage.data + scalar_array._offset,
                    <unsigned char *>result._storage.data, size, scalar, op)
            else:
                _int_scalar_compare(
                    <int64_t *>scalar_array._storage.data + scalar_array._offset,
                    <unsigned char *>result._storage.data, size, scalar_int, op)
            return result
        if (not options and op <= 2 and scalar_array._storage.kind == FLOAT
                and scalar_contiguous):
            result = _new_array(scalar_array._shape, FLOAT)
            if size:
                _begin_float_errors(&saved_errors)
                _float_scalar_loop(
                    <double *>scalar_array._storage.data + scalar_array._offset,
                    <double *>result._storage.data, size, scalar, op, reverse)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if (not options and op <= 2 and scalar_array._storage.kind == FLOAT
                and scalar_array._ndim >= 1 and NVARRAY_IEEE_BINARY64
                and sizeof(double) == sizeof(uint64_t)
                and _float_magnitude_bits(scalar) <= <uint64_t>0x7ff0000000000000):
            result = _new_array(shape, FLOAT, False)
            if size:
                out_data = <double *>result._storage.data
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(scalar_array, out_data, size, scalar, op,
                                           reverse, &divide_by_zero, &invalid)
                _finish_float_errors(&saved_errors, op, False, False)
            return result
        if reverse:
            akind, bkind = scalar_kind, b._storage.kind
        else:
            akind, bkind = a._storage.kind, scalar_kind
    else:
        a = _as_array(left)
        b = _as_array(right)
        if (op == 5 and _is_scalar_input(right)
                and (a._storage.kind == FLOAT or b._storage.kind == FLOAT)):
            power_mode = _scalar_power_mode(_read_double(b._storage, b._offset))
            half_power = power_mode == 5
        if (not options and op == 5 and a._storage.kind == INT and b._storage.kind == INT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_power_int(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <int64_t *>result._storage.data, size, 1, 1)
            return result
        if (not options and op == 4 and a._storage.kind == INT and b._storage.kind == INT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_remainder_int(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <int64_t *>result._storage.data, size, 1, 1, &divide_by_zero)
                if divide_by_zero:
                    warnings.warn("divide by zero encountered in remainder", RuntimeWarning, stacklevel=2)
            return result
        if (not options and op == 14 and a._storage.kind == b._storage.kind
                and a._storage.kind in (FLOAT, INT) and a._shape == b._shape
                and ((_is_contiguous(a) and _is_contiguous(b))
                     or (a._storage.kind == INT and a._ndim == 1))
                and not (_is_scalar_input(left) and _is_scalar_input(right))):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, a._storage.kind, False)
            if size:
                if a._storage.kind == INT:
                    _contiguous_floor_divide_int(
                        <int64_t *>a._storage.data + a._offset,
                        <int64_t *>b._storage.data + b._offset,
                        <int64_t *>result._storage.data, size,
                        a._steps[0] if a._ndim == 1 else 1,
                        b._steps[0] if b._ndim == 1 else 1, &divide_by_zero, &overflow)
                    if divide_by_zero:
                        warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
                    if overflow:
                        warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
                else:
                    _begin_float_errors(&saved_errors)
                    _contiguous_floor_divide_float(
                        <double *>a._storage.data + a._offset,
                        <double *>b._storage.data + b._offset,
                        <double *>result._storage.data, size, 1, 1)
                    _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
            return result
        if (not options and op in (16, 17) and a._storage.kind == INT
                and b._storage.kind == INT and a._shape == b._shape
                and _is_contiguous(a) and _is_contiguous(b)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, INT, False)
            if size:
                _contiguous_shift(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <int64_t *>result._storage.data, size, op,
                )
            return result
        if (not options and op in (6, 7, 15) and a._storage.kind != FLOAT
                and a._storage.kind == b._storage.kind and a._shape == b._shape
                and _is_contiguous(a) and _is_contiguous(b)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, a._storage.kind, False)
            if a._storage.kind == INT:
                _array_bitwise(<int64_t *>a._storage.data + a._offset,
                               <int64_t *>b._storage.data + b._offset,
                               <int64_t *>result._storage.data, size, op)
            else:
                _array_bitwise(<unsigned char *>a._storage.data + a._offset,
                               <unsigned char *>b._storage.data + b._offset,
                               <unsigned char *>result._storage.data, size, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        if (not options and op in (6, 7, 15) and a._storage.kind != FLOAT
                and a._storage.kind == b._storage.kind and a._shape == b._shape):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, a._storage.kind, False)
            _strided_bitwise_arrays(a, b, result, size, op)
            return result
        if (not options and 8 <= op <= 13 and a._storage.kind == b._storage.kind
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)):
            size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
            result = _new_array(a._shape, BOOL, False)
            if a._storage.kind == FLOAT:
                _array_compare(<double *>a._storage.data + a._offset,
                               <double *>b._storage.data + b._offset,
                               <unsigned char *>result._storage.data, size, op)
            elif a._storage.kind == INT:
                _array_compare(<int64_t *>a._storage.data + a._offset,
                               <int64_t *>b._storage.data + b._offset,
                               <unsigned char *>result._storage.data, size, op)
            else:
                _array_compare(<unsigned char *>a._storage.data + a._offset,
                               <unsigned char *>b._storage.data + b._offset,
                               <unsigned char *>result._storage.data, size, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
        shape = _broadcast_shape(a._shape, b._shape)
        size = _shape_size(shape)
        akind, bkind = a._storage.kind, b._storage.kind
        if not options and op in (6, 7, 15) and akind != FLOAT and bkind != FLOAT:
            kind = BOOL if akind == BOOL and bkind == BOOL else INT
            result = _new_array(shape, kind, False)
            _broadcast_bitwise_arrays(a, b, result, size, op)
            if _is_scalar_input(left) and _is_scalar_input(right):
                return _scalar_result(result, True)
            return result
    if op in (6, 7, 15, 16, 17) and (akind == FLOAT or bkind == FLOAT):
        raise TypeError("bitwise operators require integer or Boolean arrays")
    if op == 1 and akind == BOOL and bkind == BOOL:
        raise TypeError("Boolean subtraction is not supported")
    if 8 <= op <= 13:
        kind = BOOL
    elif op == 3 or akind == FLOAT or bkind == FLOAT:
        kind = FLOAT
    elif op == 14 and (akind == FLOAT or bkind == FLOAT):
        kind = FLOAT
    elif akind == BOOL and bkind == BOOL and op in (0, 2, 6, 7, 15):
        kind = BOOL
    else:
        kind = INT
    integer = akind != FLOAT and bkind != FLOAT and op != 3
    if options:
        result, mask, output = _elementwise_options(shape, kind, out, where)
        shape = result._shape
        size = _shape_size(shape)
        scalar_contiguous = scalar_contiguous and scalar_array is not None and scalar_array._shape == shape
    else:
        result = _new_array(shape, kind)
    if size == 0:
        return output if output is not None else result
    float_errors = not integer and (op <= 5 or op == 14)
    if float_errors:
        _begin_float_errors(&saved_errors)
    if (options and mask is None and output is not None and scalar_array is None
            and op <= 3 and kind == FLOAT
            and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        if _broadcast_binary_native(a, b, result, size, op):
            _finish_float_errors(&saved_errors, op, False, False)
            output._assign(result)
            return output
    if (options and mask is None and output is not None and scalar_array is None
            and op == 0 and kind == FLOAT and a._shape == b._shape == result._shape
            and _is_contiguous(a) and _is_contiguous(b)
            and ((a._storage.kind == FLOAT and b._storage.kind in (INT, BOOL))
                 or (b._storage.kind == FLOAT and a._storage.kind in (INT, BOOL)))):
        if a._storage.kind == FLOAT:
            if b._storage.kind == INT:
                _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                 <int64_t *>b._storage.data + b._offset,
                                 <double *>result._storage.data, size, op, False)
            else:
                _mixed_float_arithmetic(<double *>a._storage.data + a._offset,
                                 <unsigned char *>b._storage.data + b._offset,
                                 <double *>result._storage.data, size, op, False)
        elif a._storage.kind == INT:
            _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                             <int64_t *>a._storage.data + a._offset,
                             <double *>result._storage.data, size, op, True)
        else:
            _mixed_float_arithmetic(<double *>b._storage.data + b._offset,
                             <unsigned char *>a._storage.data + a._offset,
                             <double *>result._storage.data, size, op, True)
        _finish_float_errors(&saved_errors, op, False, False)
        output._assign(result)
        return output
    if (options and mask is None and output is not None and scalar_array is None
            and op == 14 and kind == INT and a._storage.kind == INT
            and b._storage.kind == INT and a._shape == b._shape == result._shape
            and (a._ndim == 1 or (_is_contiguous(a) and _is_contiguous(b)))):
        step_a = a._steps[0] if a._ndim == 1 else 1
        step_b = b._steps[0] if b._ndim == 1 else 1
        _contiguous_floor_divide_int(
            <int64_t *>a._storage.data + a._offset,
            <int64_t *>b._storage.data + b._offset,
            <int64_t *>result._storage.data, size, step_a, step_b,
            &divide_by_zero, &overflow)
        if divide_by_zero:
            warnings.warn("divide by zero encountered in floor_divide", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
        output._assign(result)
        return output
    if not options and scalar_array is None and size > 1 and _contiguous_float_binary(a, b, result, size, op):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return result
    if not options and scalar_array is None and _broadcast_binary_native(a, b, result, size, op):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if (not options and scalar_array is None and not half_power and not power_mode
            and _broadcast_division_rows(a, b, result, size, op, &divide_by_zero, &overflow)):
        if float_errors:
            _finish_float_errors(&saved_errors, op, False, False)
        else:
            if divide_by_zero:
                name = "floor_divide" if op == 14 else "remainder"
                warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
            if overflow:
                warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if not options and scalar_array is None:
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
        use_broadcast_rows = True
    for i in range(size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        if use_broadcast_rows:
            ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
            bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
            inner_pos += 1
            if inner_pos == broadcast_rows.inner:
                inner_pos = 0
                _broadcast_rows_next(&broadcast_rows)
        elif scalar_array is None:
            ai = _fast_broadcast_offset(a, result, i)
            bi = _fast_broadcast_offset(b, result, i)
        elif scalar_contiguous:
            ai = bi = scalar_array._offset + i
        elif options:
            ai = bi = _fast_broadcast_offset(scalar_array, result, i)
        else:
            ai = bi = scalar_array._linear_offset(i)
        if integer:
            ix = scalar_int if reverse else _read_int(a._storage, ai)
            iy = scalar_int if scalar_array is not None and not reverse else _read_int(b._storage, bi)
            if large_compare:
                if op == 8: iz = relation < 0
                elif op == 9: iz = relation <= 0
                elif op == 10: iz = 0
                elif op == 11: iz = 1
                elif op == 12: iz = relation > 0
                else: iz = relation >= 0
            elif op == 0: iz = ix + iy
            elif op == 1: iz = ix - iy
            elif op == 2: iz = ix * iy
            elif op == 4:
                if iy == 0:
                    iz = 0
                    divide_by_zero = True
                elif ix == INT64_MIN and iy == -1:
                    iz = 0
                else:
                    iz = _remainder_int(ix, iy)
            elif op == 5:
                if iy < 0:
                    raise ValueError("integers to negative powers are not supported")
                iz = _power_int(ix, iy)
            elif op == 6: iz = ix & iy
            elif op == 7: iz = ix | iy
            elif op == 14:
                if iy == 0:
                    iz = 0
                    divide_by_zero = True
                elif ix == INT64_MIN and iy == -1:
                    iz = ix
                    overflow = True
                else:
                    iz = _floor_divide_int(ix, iy)
            elif op == 15: iz = ix ^ iy
            elif op in (16, 17): iz = _shift_integer(ix, iy, op)
            elif op == 8: iz = ix < iy
            elif op == 9: iz = ix <= iy
            elif op == 10: iz = ix == iy
            elif op == 11: iz = ix != iy
            elif op == 12: iz = ix > iy
            else: iz = ix >= iy
            _write_int(result._storage, i, iz)
        else:
            x = scalar if reverse else _read_double(a._storage, ai)
            y = scalar if scalar_array is not None and not reverse else _read_double(b._storage, bi)
            if op == 0: z = x + y
            elif op == 1: z = x - y
            elif op == 2: z = x * y
            elif op == 3:
                if y == 0:
                    if isnan(x):
                        z = x
                    elif x == 0:
                        z = NAN
                        invalid = True
                    else:
                        z = copysign(INFINITY, x) * copysign(1.0, y)
                        divide_by_zero = divide_by_zero or (x != INFINITY and x != -INFINITY)
                else:
                    z = x / y
            elif op == 4:
                z = _remainder_float(x, y)
            elif op == 5:
                if power_mode:
                    z = _special_power_float(x, power_mode)
                else:
                    z = c_pow(x, y)
            elif op == 14:
                z = _floor_divide_float(x, y)
            elif op == 8: z = x < y
            elif op == 9: z = x <= y
            elif op == 10: z = x == y
            elif op == 11: z = x != y
            elif op == 12: z = x > y
            else: z = x >= y
            if kind == BOOL:
                _write_int(result._storage, i, <int64_t>z)
            else:
                _write_double(result._storage, i, z)
    if float_errors:
        _finish_float_errors(&saved_errors, op, divide_by_zero, invalid)
    else:
        if divide_by_zero:
            name = "floor_divide" if op == 14 else "remainder"
            warnings.warn(f"divide by zero encountered in {name}", RuntimeWarning, stacklevel=2)
        if overflow:
            warnings.warn("overflow encountered in floor_divide", RuntimeWarning, stacklevel=2)
    if options:
        return _elementwise_output(result, mask, output)
    return _scalar_result(
        result, _is_scalar_input(left) and _is_scalar_input(right)
    )


cdef void _strided_unary(_comparison_type *source, _comparison_type *target,
                         Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    if _comparison_type is double:
        for i in range(size): target[i] = -source[i * step]
    elif _comparison_type is int64_t:
        if op == 0:
            for i in range(size): target[i] = -source[i * step]
        else:
            for i in range(size): target[i] = ~source[i * step]
    else:
        for i in range(size): target[i] = not source[i * step]


cdef object _unary(object value, int op, object out=None, object where=True):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, mask = None, output = None
    cdef bint options = out is not None or where is not True
    cdef Py_ssize_t i, pos, size, inner, rows, row, step
    cdef double x
    cdef double *source
    cdef double *target
    cdef int64_t ix
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if (not options and op == 0 and a._ndim == 1
            and 2 <= a._dims[0] <= 3 and a._storage.kind == FLOAT):
        result = _new_array(a._shape, FLOAT, False)
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        for i in range(a._dims[0]):
            target[i] = -source[i * a._steps[0]]
        return result
    if op == 2 and a._storage.kind == FLOAT:
        raise TypeError("bitwise inversion requires integer or Boolean arrays")
    if op in (0, 3) and a._storage.kind == BOOL:
        raise TypeError("Boolean negation is not supported" if op == 0
                        else "Boolean positive is not supported")
    if not options and op == 3:
        return _scalar_result(_copy_array(a), _is_scalar_input(value))
    if not options and op in (0, 2) and _is_contiguous(a):
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        result = _new_array(a._shape, a._storage.kind, False)
        if size:
            if a._storage.kind == FLOAT:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                for i in range(size): target[i] = -source[i]
            elif a._storage.kind == INT:
                int_source = <int64_t *>a._storage.data + a._offset
                int_target = <int64_t *>result._storage.data
                if op == 0:
                    for i in range(size): int_target[i] = -int_source[i]
                else:
                    for i in range(size): int_target[i] = ~int_source[i]
            else:
                bool_source = <unsigned char *>a._storage.data + a._offset
                bool_target = <unsigned char *>result._storage.data
                for i in range(size): bool_target[i] = not bool_source[i]
        return _scalar_result(result, _is_scalar_input(value))
    if not options and op in (0, 2):
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        result = _new_array(a._shape, a._storage.kind, False)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                pos = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if a._storage.kind == FLOAT:
                    _strided_unary(<double *>a._storage.data + pos,
                                   <double *>result._storage.data + row * inner, inner, step, op)
                elif a._storage.kind == INT:
                    _strided_unary(<int64_t *>a._storage.data + pos,
                                   <int64_t *>result._storage.data + row * inner, inner, step, op)
                else:
                    _strided_unary(<unsigned char *>a._storage.data + pos,
                                   <unsigned char *>result._storage.data + row * inner, inner, step, op)
        return _scalar_result(result, _is_scalar_input(value))
    if options:
        result, mask, output = _elementwise_options(a._shape, a._storage.kind, out, where)
    else:
        result = _new_array(a._shape, a._storage.kind)
    size = _shape_size(result._shape)
    for i in range(size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        pos = _fast_broadcast_offset(a, result, i) if options else a._linear_offset(i)
        if a._storage.kind == FLOAT:
            x = _read_double(a._storage, pos)
            _write_double(result._storage, i, -x if op == 0 else fabs(x) if op == 1 else x)
        else:
            ix = _read_int(a._storage, pos)
            if op == 0: ix = -ix
            elif op == 1: ix = -ix if ix < 0 else ix
            elif op == 2:
                if a._storage.kind == BOOL: ix = not ix
                else: ix = ~ix
            _write_int(result._storage, i, ix)
    if options:
        return _elementwise_output(result, mask, output)
    return _scalar_result(result, _is_scalar_input(value))


cdef double _contiguous_float_dot(double *left, double *right, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i = 0
    cdef double a = 0, b = 0, c = 0, d = 0
    cdef double e = 0, f = 0, g = 0, h = 0
    cdef double total
    if n >= 256 and nvarray_dot_neon(left, right, n, &total):
        return total
    while i <= n - 8:
        a += left[i] * right[i]
        b += left[i + 1] * right[i + 1]
        c += left[i + 2] * right[i + 2]
        d += left[i + 3] * right[i + 3]
        e += left[i + 4] * right[i + 4]
        f += left[i + 5] * right[i + 5]
        g += left[i + 6] * right[i + 6]
        h += left[i + 7] * right[i + 7]
        i += 8
    total = ((a + b) + (c + d)) + ((e + f) + (g + h))
    while i < n:
        total += left[i] * right[i]
        i += 1
    return total


cdef object _dot_vectors(nvarray a, nvarray b):
    cdef Py_ssize_t k, n = a._dims[0]
    cdef double total = 0
    cdef double *left
    cdef double *right
    cdef int64_t total_int = 0
    if n != b._dims[0]:
        raise ValueError("shapes are not aligned for dot product")
    if a._storage.kind == FLOAT and b._storage.kind == FLOAT:
        if n == 0:
            return total
        left = <double *>a._storage.data + a._offset
        right = <double *>b._storage.data + b._offset
        if n >= 32 and a._steps[0] == 1 and b._steps[0] == 1:
            return _contiguous_float_dot(left, right, n)
        for k in range(n):
            total += left[k * a._steps[0]] * right[k * b._steps[0]]
        return total
    if a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        for k in range(n):
            total += (_read_double(a._storage, a._offset + k * a._steps[0]) *
                      _read_double(b._storage, b._offset + k * b._steps[0]))
        return total
    for k in range(n):
        total_int += (_read_int(a._storage, a._offset + k * a._steps[0]) *
                      _read_int(b._storage, b._offset + k * b._steps[0]))
    if a._storage.kind == BOOL and b._storage.kind == BOOL:
        return bool(total_int)
    return int(total_int)


cdef nvarray _contiguous_float_matmul(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t rows = a._dims[0], columns = b._dims[1]
    cdef nvarray result = _new_array((a._shape[0], b._shape[1]), FLOAT, False)
    cdef double *left = <double *>a._storage.data + a._offset
    cdef double *right = <double *>b._storage.data + b._offset
    cdef double *out = <double *>result._storage.data
    cdef double value, x0, x1, x2, x3, x4, x5, x6, x7
    cdef Py_ssize_t i, j, k
    for i in range(rows):
        j = 0
        while j <= columns - 8:
            x0 = x1 = x2 = x3 = x4 = x5 = x6 = x7 = 0.0
            for k in range(n):
                value = left[i * n + k]
                x0 += value * right[k * columns + j]
                x1 += value * right[k * columns + j + 1]
                x2 += value * right[k * columns + j + 2]
                x3 += value * right[k * columns + j + 3]
                x4 += value * right[k * columns + j + 4]
                x5 += value * right[k * columns + j + 5]
                x6 += value * right[k * columns + j + 6]
                x7 += value * right[k * columns + j + 7]
            out[i * columns + j] = x0
            out[i * columns + j + 1] = x1
            out[i * columns + j + 2] = x2
            out[i * columns + j + 3] = x3
            out[i * columns + j + 4] = x4
            out[i * columns + j + 5] = x5
            out[i * columns + j + 6] = x6
            out[i * columns + j + 7] = x7
            j += 8
        while j <= columns - 4:
            x0 = x1 = x2 = x3 = 0.0
            for k in range(n):
                value = left[i * n + k]
                x0 += value * right[k * columns + j]
                x1 += value * right[k * columns + j + 1]
                x2 += value * right[k * columns + j + 2]
                x3 += value * right[k * columns + j + 3]
            out[i * columns + j] = x0
            out[i * columns + j + 1] = x1
            out[i * columns + j + 2] = x2
            out[i * columns + j + 3] = x3
            j += 4
        while j < columns:
            x0 = 0.0
            for k in range(n):
                x0 += left[i * n + k] * right[k * columns + j]
            out[i * columns + j] = x0
            j += 1
    return result


cdef nvarray _small_float_matvec(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t i, rows = a._dims[0]
    cdef Py_ssize_t row_step = a._steps[0], column_step = a._steps[1]
    cdef double *left = <double *>a._storage.data + a._offset
    cdef double *right = <double *>b._storage.data + b._offset
    cdef nvarray result = _new_array((rows,), FLOAT, False)
    cdef double *out = <double *>result._storage.data
    cdef double x0 = right[0], x1 = right[b._steps[0]], x2, total
    if n == 3:
        x2 = right[2 * b._steps[0]]
        for i in range(rows):
            total = 0.0
            total += left[i * row_step] * x0
            total += left[i * row_step + column_step] * x1
            total += left[i * row_step + 2 * column_step] * x2
            out[i] = total
    else:
        for i in range(rows):
            total = 0.0
            total += left[i * row_step] * x0
            total += left[i * row_step + column_step] * x1
            out[i] = total
    return result


cdef nvarray _small_float_matmul_3(nvarray a, nvarray b):
    cdef Py_ssize_t i, j, rows = a._dims[0]
    cdef Py_ssize_t ar = a._steps[0], ac = a._steps[1]
    cdef Py_ssize_t br = b._steps[0], bc = b._steps[1]
    cdef double *left = <double *>a._storage.data + a._offset
    cdef double *right = <double *>b._storage.data + b._offset
    cdef nvarray result = _new_array((rows, 3), FLOAT, False)
    cdef double *out = <double *>result._storage.data
    cdef double total
    for i in range(rows):
        for j in range(3):
            total = 0.0
            total += left[i * ar] * right[j * bc]
            total += left[i * ar + ac] * right[br + j * bc]
            total += left[i * ar + 2 * ac] * right[2 * br + j * bc]
            out[i * 3 + j] = total
    return result


ctypedef fused _matrix_left_type:
    double
    int64_t
    unsigned char


ctypedef fused _matrix_right_type:
    double
    int64_t
    unsigned char


ctypedef fused _matrix_int_right_type:
    int64_t
    unsigned char


cdef void _matrix_float_rows(_matrix_left_type *left, _matrix_right_type *right,
                             double *out, Py_ssize_t rows, Py_ssize_t columns,
                             Py_ssize_t n, Py_ssize_t ar, Py_ssize_t ac,
                             Py_ssize_t br, Py_ssize_t bc) noexcept:
    cdef Py_ssize_t i, j, k
    cdef double total
    for i in range(rows):
        for j in range(columns):
            total = 0.0
            for k in range(n):
                total += <double>left[i * ar + k * ac] * <double>right[k * br + j * bc]
            out[i * columns + j] = total


cdef void _matrix_integer_rows(_bitwise_type *left, _matrix_int_right_type *right,
                               int64_t *out, unsigned char *bool_out,
                               Py_ssize_t rows, Py_ssize_t columns, Py_ssize_t n,
                               Py_ssize_t ar, Py_ssize_t ac, Py_ssize_t br,
                               Py_ssize_t bc, bint boolean_result) noexcept:
    cdef Py_ssize_t i, j, k
    cdef int64_t total
    for i in range(rows):
        for j in range(columns):
            total = 0
            for k in range(n):
                total += (<int64_t>left[i * ar + k * ac]
                          * <int64_t>right[k * br + j * bc])
            if boolean_result:
                bool_out[i * columns + j] = total != 0
            else:
                out[i * columns + j] = total


cdef nvarray _matrix_rows(nvarray a, nvarray b, Py_ssize_t n):
    cdef Py_ssize_t rows = a._dims[0], columns = b._dims[1]
    cdef Py_ssize_t ar = a._steps[0], ac = a._steps[1]
    cdef Py_ssize_t br = b._steps[0], bc = b._steps[1]
    cdef int ak = a._storage.kind, bk = b._storage.kind
    cdef int kind = FLOAT if ak == FLOAT or bk == FLOAT else BOOL if ak == bk == BOOL else INT
    cdef nvarray result = _new_array((rows, columns), kind, False)
    cdef double *out = <double *>result._storage.data
    cdef int64_t *int_out = <int64_t *>result._storage.data
    cdef unsigned char *bool_out = <unsigned char *>result._storage.data
    if kind == FLOAT:
        if ak == FLOAT:
            if bk == FLOAT:
                _matrix_float_rows(<double *>a._storage.data + a._offset,
                                   <double *>b._storage.data + b._offset,
                                   out, rows, columns, n, ar, ac, br, bc)
            elif bk == INT:
                _matrix_float_rows(<double *>a._storage.data + a._offset,
                                   <int64_t *>b._storage.data + b._offset,
                                   out, rows, columns, n, ar, ac, br, bc)
            else:
                _matrix_float_rows(<double *>a._storage.data + a._offset,
                                   <unsigned char *>b._storage.data + b._offset,
                                   out, rows, columns, n, ar, ac, br, bc)
        elif ak == INT:
            _matrix_float_rows(<int64_t *>a._storage.data + a._offset,
                               <double *>b._storage.data + b._offset,
                               out, rows, columns, n, ar, ac, br, bc)
        else:
            _matrix_float_rows(<unsigned char *>a._storage.data + a._offset,
                               <double *>b._storage.data + b._offset,
                               out, rows, columns, n, ar, ac, br, bc)
    elif ak == INT and bk == INT:
        _matrix_integer_rows(<int64_t *>a._storage.data + a._offset,
                             <int64_t *>b._storage.data + b._offset,
                             int_out, bool_out, rows, columns, n, ar, ac, br, bc, False)
    elif ak == INT:
        _matrix_integer_rows(<int64_t *>a._storage.data + a._offset,
                             <unsigned char *>b._storage.data + b._offset,
                             int_out, bool_out, rows, columns, n, ar, ac, br, bc, False)
    elif bk == INT:
        _matrix_integer_rows(<unsigned char *>a._storage.data + a._offset,
                             <int64_t *>b._storage.data + b._offset,
                             int_out, bool_out, rows, columns, n, ar, ac, br, bc, False)
    else:
        _matrix_integer_rows(<unsigned char *>a._storage.data + a._offset,
                             <unsigned char *>b._storage.data + b._offset,
                             int_out, bool_out, rows, columns, n, ar, ac, br, bc, True)
    return result


def dot(left, right):
    cdef nvarray a, b
    cdef Py_ssize_t ad, bd
    cdef Py_ssize_t i, j, k, n, coordinate, linear, ao, bo, size
    cdef Py_ssize_t dims[4]
    cdef Py_ssize_t asteps[4]
    cdef Py_ssize_t bsteps[4]
    cdef list shape
    cdef Py_ssize_t axes = 0
    cdef int kind
    cdef double total
    cdef int64_t total_int
    cdef nvarray result
    if isinstance(left, nvarray) and isinstance(right, nvarray):
        a = left
        b = right
        if a._ndim == 1 and b._ndim == 1:
            return _dot_vectors(a, b)
    if _is_scalar_input(left) or _is_scalar_input(right):
        return _binary(left, right, 2)
    a = _as_array(left)
    b = _as_array(right)
    ad, bd = len(a._shape), len(b._shape)
    n = a._dims[ad - 1]
    if n != b._dims[bd - 2 if bd > 1 else 0]:
        raise ValueError("shapes are not aligned for dot product")
    if (ad - 1) + builtins.max(bd - 2, 0) + (bd > 1) > 4:
        raise ValueError("dot result exceeds four dimensions")
    if (ad == 2 and bd == 2 and a._storage.kind == FLOAT and b._storage.kind == FLOAT
            and _is_contiguous(a) and _is_contiguous(b)):
        return _contiguous_float_matmul(a, b, n)
    if (ad == 2 and bd == 2 and n == 3 and b._dims[1] == 3
            and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        return _small_float_matmul_3(a, b)
    if ad == 2 and bd == 2:
        return _matrix_rows(a, b, n)
    if (ad == 2 and bd == 1 and n in (2, 3)
            and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        return _small_float_matvec(a, b, n)
    shape = []
    for i in range(ad - 1):
        dims[axes] = a._shape[i]
        asteps[axes] = a._strides[i]
        bsteps[axes] = 0
        shape.append(dims[axes])
        axes += 1
    for i in range(bd - 2):
        dims[axes] = b._shape[i]
        asteps[axes] = 0
        bsteps[axes] = b._strides[i]
        shape.append(dims[axes])
        axes += 1
    if bd > 1:
        dims[axes] = b._dims[bd - 1]
        asteps[axes] = 0
        bsteps[axes] = b._steps[bd - 1]
        shape.append(dims[axes])
        axes += 1
    if a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        kind = FLOAT
    elif a._storage.kind == BOOL and b._storage.kind == BOOL:
        kind = BOOL
    else:
        kind = INT
    if not shape:
        return _dot_vectors(a, b)
    result = _new_array(tuple(shape), kind)
    size = _shape_size(result._shape)
    for i in range(size):
        linear = i
        ao, bo = a._offset, b._offset
        for j in range(axes - 1, -1, -1):
            coordinate = linear % dims[j]
            linear //= dims[j]
            ao += coordinate * asteps[j]
            bo += coordinate * bsteps[j]
        if kind == FLOAT:
            total = 0
            for k in range(n):
                total += (_read_double(a._storage, ao + k * a._steps[ad - 1]) *
                          _read_double(b._storage, bo + k * b._steps[bd - 2 if bd > 1 else 0]))
            _write_double(result._storage, i, total)
        else:
            total_int = 0
            for k in range(n):
                total_int += (_read_int(a._storage, ao + k * a._steps[ad - 1]) *
                              _read_int(b._storage, bo + k * b._steps[bd - 2 if bd > 1 else 0]))
            _write_int(result._storage, i, total_int)
    return result


def squared_distance(left, right):
    """Return the squared Euclidean distance between equal-length vectors."""
    cdef nvarray a, b, difference
    cdef Py_ssize_t i, n
    cdef double av[3]
    cdef double bv[3]
    cdef double delta[3]
    cdef double total = 0.0
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("squared distance requires one-dimensional vectors")
    a = _as_array(left)
    b = _as_array(right)
    if a._ndim != 1 or b._ndim != 1:
        raise ValueError("squared distance requires one-dimensional vectors")
    n = a._dims[0]
    if n != b._dims[0]:
        raise ValueError("squared distance requires vectors of equal length")
    if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and 2 <= n <= 3 and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        for i in range(n):
            av[i] = (<double *>a._storage.data)[a._offset + i * a._steps[0]]
            bv[i] = (<double *>b._storage.data)[b._offset + i * b._steps[0]]
            if not _small_float_safe(av[i]) or not _small_float_safe(bv[i]):
                break
        else:
            for i in range(n):
                delta[i] = bv[i] - av[i]
            for i in range(n):
                total += delta[i] * delta[i]
            return total
    difference = _binary(b, a, 1)
    return _dot_vectors(difference, difference)


def squared_length(value):
    """Return the squared length of a one-dimensional vector."""
    cdef nvarray a
    cdef Py_ssize_t i
    cdef Py_ssize_t count = 0
    if _is_scalar_input(value):
        raise ValueError("squared length requires a one-dimensional vector")
    a = _as_array(value)
    if a._ndim != 1:
        raise ValueError("squared length requires a one-dimensional vector")
    if a._storage.kind == BOOL:
        for i in range(a._dims[0]):
            count += _read_int(a._storage, a._offset + i * a._steps[0])
        return count
    return _dot_vectors(a, a)


def distance(left, right):
    """Return the Euclidean distance between equal-length vectors."""
    cdef nvarray a, b
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("distance requires one-dimensional vectors")
    a = _as_array(left)
    b = _as_array(right)
    if a._ndim != 1 or b._ndim != 1:
        raise ValueError("distance requires one-dimensional vectors")
    if a._dims[0] != b._dims[0]:
        raise ValueError("distance requires vectors of equal length")
    if a._storage.kind != FLOAT:
        a = a.astype(float)
    if b._storage.kind != FLOAT:
        b = b.astype(float)
    return c_sqrt(squared_distance(a, b))


@cython.cdivision(True)
def normalize(value):
    """Return the vector divided by its Euclidean length."""
    cdef nvarray a, result
    cdef double values[3]
    cdef double length
    cdef double *out
    cdef Py_ssize_t i
    if _is_scalar_input(value):
        raise ValueError("normalize requires a one-dimensional vector")
    a = _as_array(value)
    if a._ndim != 1:
        raise ValueError("normalize requires a one-dimensional vector")
    if (_small_float_norm(a, values, &length) and _small_float_safe(length)
            and _float_magnitude_bits(length) >= _float_magnitude_bits(1e-150)):
        result = _new_array(a._shape, FLOAT, False)
        out = <double *>result._storage.data
        for i in range(a._dims[0]):
            out[i] = values[i] / length
        return result
    return _binary(a, linalg.norm(a), 3)


def coplanar(points):
    """Test coplanarity with the same tolerance and plane as lin_math."""
    cdef nvarray a
    cdef Py_ssize_t i, n, o, row_step, col_step
    cdef object x0, y0, z0, ux, uy, uz, vx, vy, vz, nx, ny, nz
    n = len(points)
    if n < 4:
        return True
    a = _as_array(points)
    if a._ndim != 2 or a._dims[0] != n or a._dims[1] < 3:
        raise ValueError("coplanarity requires points with at least three coordinates")
    o = a._offset
    row_step = a._steps[0]
    col_step = a._steps[1]
    x0 = a._get(o)
    y0 = a._get(o + col_step)
    z0 = a._get(o + 2 * col_step)
    ux = a._get(o + row_step) - x0
    uy = a._get(o + row_step + col_step) - y0
    uz = a._get(o + row_step + 2 * col_step) - z0
    vx = a._get(o + 2 * row_step) - x0
    vy = a._get(o + 2 * row_step + col_step) - y0
    vz = a._get(o + 2 * row_step + 2 * col_step) - z0
    nx, ny, nz = uy * vz - uz * vy, uz * vx - ux * vz, ux * vy - uy * vx
    for i in range(3, n):
        o = a._offset + i * row_step
        if builtins.abs(
            nx * (a._get(o) - x0) + ny * (a._get(o + col_step) - y0)
            + nz * (a._get(o + 2 * col_step) - z0)
        ) > 1e-12:
            return False
    return True


def matmul(left, right):
    if _is_scalar_input(left) or _is_scalar_input(right):
        raise ValueError("matrix multiplication requires at least one dimension")
    return _as_array(left) @ _as_array(right)


cdef inline nvarray _new_shape_array(object shape, object dtype, bint zero_fill):
    cdef Py_ssize_t dim
    if type(shape) is int:
        dim = shape
        if dim < 0:
            raise ValueError("negative dimensions are not allowed")
        return _new_array((shape,), _dtype_code(dtype), zero_fill)
    if not isinstance(shape, (tuple, list)):
        shape = (shape,)
    return _new_array(_shape_tuple(shape), _dtype_code(dtype), zero_fill)


def zeros(shape, dtype=float):
    if type(shape) is int:
        return _new_shape_array(shape, dtype, True)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, True)


def empty(shape, dtype=float):
    if type(shape) is int:
        return _new_shape_array(shape, dtype, False)
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(0)
    return _new_shape_array(shape, dtype, False)


def zeros_like(value):
    if _is_scalar_input(value):
        return _dtype_object(_dtype_code(type(array(value))))(0)
    cdef nvarray a = _as_array(value)
    return _new_array(a._shape, a._storage.kind)


def ones(shape, dtype=float):
    if isinstance(shape, (tuple, list)) and not shape:
        return _dtype_object(_dtype_code(dtype))(1)
    cdef nvarray result = _new_shape_array(shape, dtype, False)
    cdef Py_ssize_t i, size = _shape_size(result._shape)
    cdef double *float_data
    cdef int64_t *int_data
    if result._storage.kind == FLOAT:
        float_data = <double *>result._storage.data
        for i in range(size):
            float_data[i] = 1.0
    elif result._storage.kind == INT:
        int_data = <int64_t *>result._storage.data
        for i in range(size):
            int_data[i] = 1
    else:
        memset(result._storage.data, 1, size)
    return result


def linspace(start, stop, num=50):
    cdef Py_ssize_t n = operator.index(num)
    cdef Py_ssize_t i
    cdef double first = float(start), last = float(stop), step
    cdef nvarray result
    if n < 0:
        raise ValueError("number of samples must be non-negative")
    result = _new_array((n,), FLOAT)
    if n == 1:
        _write_double(result._storage, 0, first)
    elif n > 1:
        step = (last - first) / (n - 1)
        for i in range(n):
            _write_double(result._storage, i, first + i * step)
        _write_double(result._storage, n - 1, last)
    return result


def arange(start, stop=None, step=1, dtype=None):
    cdef Py_ssize_t n, i
    cdef int kind
    cdef nvarray result
    cdef object delta, last
    cdef int64_t first, stride
    cdef int64_t *target
    if stop is None:
        start, stop = 0, start
    if step == 0:
        raise ZeroDivisionError("step must not be zero")
    n = builtins.max(0, math.ceil((stop - start) / step))
    if dtype is None:
        kind = INT if isinstance(start, int) and isinstance(stop, int) and isinstance(step, int) else FLOAT
    else:
        kind = _dtype_code(dtype)
    if (n and kind == INT and type(start) is int and type(stop) is int
            and type(step) is int):
        delta = (n - 1) * step
        last = start + delta
        if (-(1 << 63) <= start < (1 << 63)
                and -(1 << 63) <= step < (1 << 63)
                and -(1 << 63) <= delta < (1 << 63)
                and -(1 << 63) <= last < (1 << 63)):
            first = start
            stride = step
            result = _new_array((n,), kind, False)
            target = <int64_t *>result._storage.data
            for i in range(n):
                target[i] = first + i * stride
            return result
    result = _new_array((n,), kind)
    for i in range(n):
        result._set(i, start + i * step)
    return result


ctypedef fused _extreme_type:
    double
    int64_t
    unsigned char


cdef _extreme_type _contiguous_extreme(_extreme_type *data, Py_ssize_t n, int op) noexcept:
    cdef Py_ssize_t i
    cdef _extreme_type a, b, c, d, x
    a = data[0]
    if n < 4:
        for i in range(1, n):
            x = data[i]
            if (op == 1 and x < a) or (op == 2 and x > a):
                a = x
        return a
    b, c, d = data[1], data[2], data[3]
    i = 4
    if op == 1:
        while i <= n - 4:
            if data[i] < a: a = data[i]
            if data[i + 1] < b: b = data[i + 1]
            if data[i + 2] < c: c = data[i + 2]
            if data[i + 3] < d: d = data[i + 3]
            i += 4
        if b < a: a = b
        if c < a: a = c
        if d < a: a = d
        while i < n:
            if data[i] < a: a = data[i]
            i += 1
    else:
        while i <= n - 4:
            if data[i] > a: a = data[i]
            if data[i + 1] > b: b = data[i + 1]
            if data[i + 2] > c: c = data[i + 2]
            if data[i + 3] > d: d = data[i + 3]
            i += 4
        if b > a: a = b
        if c > a: a = c
        if d > a: a = d
        while i < n:
            if data[i] > a: a = data[i]
            i += 1
    if _extreme_type is double:
        if a == 0:
            for i in range(n):
                if data[i] == 0:
                    return data[i]
    return a


cdef bint _contains_float_nan(double *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, found = 0
    for i in range(n):
        memcpy(&bits, data + i, sizeof(bits))
        found |= ((bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
    return found != 0


cdef int64_t _contiguous_sum_integer(_bitwise_type *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i
    cdef int64_t total = 0
    for i in range(n):
        total += data[i]
    return total


cdef double _contiguous_sum_float(double *data, Py_ssize_t n) noexcept:
    cdef Py_ssize_t i, middle
    cdef double total = 0
    cdef double a = 0, b = 0, c = 0, d = 0
    cdef double e = 0, f = 0, g = 0, h = 0
    if n < 32:
        for i in range(n):
            total += data[i]
        return total
    if n > 128:
        middle = (n // 2) & ~7
        return (_contiguous_sum_float(data, middle)
                + _contiguous_sum_float(data + middle, n - middle))
    i = 0
    while i <= n - 8:
        a += data[i]
        b += data[i + 1]
        c += data[i + 2]
        d += data[i + 3]
        e += data[i + 4]
        f += data[i + 5]
        g += data[i + 6]
        h += data[i + 7]
        i += 8
    total = ((a + b) + (c + d)) + ((e + f) + (g + h))
    while i < n:
        total += data[i]
        i += 1
    return total


cdef double _contiguous_squared_sum(double *data, Py_ssize_t n) noexcept:
    cdef double squares[128]
    cdef Py_ssize_t i, middle
    if n > 128:
        middle = (n // 2) & ~7
        return (_contiguous_squared_sum(data, middle)
                + _contiguous_squared_sum(data + middle, n - middle))
    for i in range(n):
        squares[i] = data[i] * data[i]
    return _contiguous_sum_float(squares, n)


cdef int64_t _strided_sum_integer(_bitwise_type *data, Py_ssize_t n,
                                   Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    cdef int64_t total = 0
    for i in range(n):
        total += data[i * step]
    return total


cdef double _strided_sum_float(double *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    cdef double total = 0
    for i in range(n):
        total += data[i * step]
    return total


cdef bint _all_float(double *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    for i in range(n):
        if data[i * step] == 0:
            return False
    return True


cdef bint _all_integer(_bitwise_type *data, Py_ssize_t n, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    for i in range(n):
        if data[i * step] == 0:
            return False
    return True


cdef bint _all_slice(nvarray a, Py_ssize_t offset, Py_ssize_t n, Py_ssize_t step) noexcept:
    if not n:
        return True
    if a._storage.kind == FLOAT:
        return _all_float(<double *>a._storage.data + offset, n, step)
    if a._storage.kind == INT:
        return _all_integer(<int64_t *>a._storage.data + offset, n, step)
    return _all_integer(<unsigned char *>a._storage.data + offset, n, step)


cdef double _float_extreme_accumulate(double result, double *data, Py_ssize_t n,
                                      Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    cdef double x
    for i in range(n):
        x = data[i * step]
        if isnan(x) or (not isnan(result) and
                        ((op == 1 and x < result) or (op == 2 and x > result))):
            result = x
    return result


cdef double _small_float_extreme(double *data, Py_ssize_t n, Py_ssize_t step,
                                  int op) noexcept:
    cdef double result
    if (n >= 8 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and nvarray_strided_float_extreme(data, n, step, op, &result) == 1):
        return result
    if n == 1:
        return data[0]
    return _float_extreme_accumulate(data[0], data + step, n - 1, step, op)


cdef _bitwise_type _small_integer_extreme(_bitwise_type *data, Py_ssize_t n,
                                          Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    cdef _bitwise_type x, result = data[0]
    if _bitwise_type is int64_t:
        if n >= 8:
            return nvarray_strided_int_extreme(data, n, step, op)
        for i in range(1, n):
            x = data[i * step]
            if (op == 1 and x < result) or (op == 2 and x > result):
                result = x
        return result
    else:
        if op == 1:
            for i in range(n):
                if data[i * step] == 0:
                    return 0
            return 1
        for i in range(n):
            if data[i * step] != 0:
                return 1
        return 0


cdef void _copy_reduction_identity(nvarray source, nvarray output, Py_ssize_t size) noexcept:
    cdef Py_ssize_t axis, inner, rows, row, i, step, offset, itemsize
    cdef char *src
    cdef char *dst = <char *>output._storage.data
    if not size:
        return
    axis = source._ndim - 1
    while axis > 0 and source._dims[axis] == 1:
        axis -= 1
    inner = source._dims[axis]
    rows = size // inner
    step = source._steps[axis]
    itemsize = _itemsize(source._storage.kind)
    for row in range(rows):
        offset = source._linear_offset(row * inner)
        src = <char *>source._storage.data + offset * itemsize
        if step == 1:
            memcpy(dst + row * inner * itemsize, src, inner * itemsize)
        elif source._storage.kind == INT:
            for i in range(inner):
                (<int64_t *>dst)[row * inner + i] = (<int64_t *>src)[i * step]
        elif source._storage.kind == BOOL:
            for i in range(inner):
                (<unsigned char *>dst)[row * inner + i] = (<unsigned char *>src)[i * step]
        else:
            for i in range(inner):
                memcpy((<double *>dst) + row * inner + i, (<double *>src) + i * step, sizeof(double))


cdef object _reduce(object value, object axis, bint keepdims, int op):
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t ndim = len(a._shape), ax, i, j, k, n, size, linear, coord, offset, step
    cdef Py_ssize_t inner, rows, row, inner_axis
    cdef list shape = []
    cdef tuple output_shape
    cdef nvarray result = None
    cdef int kind, extreme_status
    cdef bint scalar_output
    cdef double acc, x
    cdef double *float_data
    cdef int64_t iacc, ix
    if (op in (1, 2) and axis is None and not keepdims and ndim == 1
            and a._dims[0] > 0 and (a._dims[0] <= 3 or a._steps[0] != 1)):
        n = a._dims[0]
        step = a._steps[0]
        if a._storage.kind == FLOAT:
            return _small_float_extreme(<double *>a._storage.data + a._offset, n, step, op)
        if a._storage.kind == INT:
            return int(_small_integer_extreme(<int64_t *>a._storage.data + a._offset, n, step, op))
        return bool(_small_integer_extreme(<unsigned char *>a._storage.data + a._offset, n, step, op))
    if op == 3 and axis is None and not keepdims and (ndim == 1 or _is_contiguous(a)):
        n = a._dims[0] if ndim == 1 else _shape_size(a._shape)
        step = a._steps[0] if ndim == 1 else 1
        return bool(_all_slice(a, a._offset, n, step))
    if op == 0 and axis is None and not keepdims and (ndim == 1 or _is_contiguous(a)):
        n = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        step = a._steps[0] if ndim == 1 else 1
        if a._storage.kind == FLOAT:
            if n:
                float_data = <double *>a._storage.data + a._offset
                if step == 1:
                    return _contiguous_sum_float(float_data, n)
                return _strided_sum_float(float_data, n, step)
            return 0.0
        if n:
            if a._storage.kind == INT:
                if step == 1:
                    return int(_contiguous_sum_integer(<int64_t *>a._storage.data + a._offset, n))
                return int(_strided_sum_integer(<int64_t *>a._storage.data + a._offset, n, step))
            if step == 1:
                return int(_contiguous_sum_integer(<unsigned char *>a._storage.data + a._offset, n))
            return int(_strided_sum_integer(<unsigned char *>a._storage.data + a._offset, n, step))
        return 0
    if axis is None:
        ax = -1
        n = a.size
        if keepdims:
            shape = [1] * ndim
    else:
        ax = operator.index(axis)
        if ax < 0:
            ax += ndim
        if ax < 0 or ax >= ndim:
            raise ValueError("axis out of bounds")
        n = a._shape[ax]
        for i in range(ndim):
            if i != ax:
                shape.append(a._shape[i])
            elif keepdims:
                shape.append(1)
    if op in (1, 2) and n == 0:
        raise ValueError("zero-size array has no identity for min/max")
    output_shape = tuple(shape)
    kind = BOOL if op == 3 else (INT if op == 0 and a._storage.kind == BOOL else a._storage.kind)
    scalar_output = not output_shape
    if not scalar_output:
        result = _new_array(output_shape, kind)
    size = 1 if scalar_output else _shape_size(output_shape)
    if op in (1, 2) and ax >= 0 and n == 1 and not scalar_output:
        _copy_reduction_identity(a, result, size)
        return result
    if op == 3 and _is_contiguous(a) and (ax < 0 or ndim == 1):
        iacc = _all_slice(a, a._offset, n, 1)
        if scalar_output:
            return bool(iacc)
        _write_int(result._storage, 0, iacc)
        return result
    if op == 0 and _is_contiguous(a) and (ax < 0 or ndim == 1):
        if kind == FLOAT:
            acc = 0
            if n:
                float_data = <double *>a._storage.data + a._offset
                acc = _contiguous_sum_float(float_data, n)
            if scalar_output:
                return acc
            _write_double(result._storage, 0, acc)
        else:
            iacc = 0
            if n:
                if a._storage.kind == INT:
                    iacc = _contiguous_sum_integer(<int64_t *>a._storage.data + a._offset, n)
                else:
                    iacc = _contiguous_sum_integer(<unsigned char *>a._storage.data + a._offset, n)
            if scalar_output:
                return int(iacc)
            _write_int(result._storage, 0, iacc)
        return result
    if (op in (1, 2) and n and _is_contiguous(a)
            and (ax < 0 or ndim == 1)):
        if kind == FLOAT:
            if NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
                extreme_status = nvarray_extreme_neon(<double *>a._storage.data + a._offset, n, op, &acc)
                if extreme_status == 0 and not _contains_float_nan(<double *>a._storage.data + a._offset, n):
                    acc = _contiguous_extreme(<double *>a._storage.data + a._offset, n, op)
                    extreme_status = 1
                if extreme_status == 1:
                    if scalar_output:
                        return acc
                    _write_double(result._storage, 0, acc)
                    return result
        else:
            if kind == INT:
                iacc = _small_integer_extreme(<int64_t *>a._storage.data + a._offset, n, 1, op)
            else:
                iacc = _small_integer_extreme(<unsigned char *>a._storage.data + a._offset, n, 1, op)
            if scalar_output:
                return bool(iacc) if kind == BOOL else int(iacc)
            _write_int(result._storage, 0, iacc)
            return result
    if op in (0, 3) and ax < 0 and ndim > 1:
        acc = 0
        iacc = 1 if op == 3 else 0
        if n:
            inner_axis = ndim - 1
            while inner_axis > 0 and a._dims[inner_axis] == 1:
                inner_axis -= 1
            inner = a._dims[inner_axis]
            rows = n // inner
            step = a._steps[inner_axis]
            for row in range(rows):
                offset = a._linear_offset(row * inner)
                if op == 3:
                    if not _all_slice(a, offset, inner, step):
                        iacc = 0
                        break
                elif kind == FLOAT:
                    float_data = <double *>a._storage.data + offset
                    for k in range(inner):
                        acc += float_data[k * step]
                elif a._storage.kind == INT:
                    for k in range(inner):
                        iacc += (<int64_t *>a._storage.data)[offset + k * step]
                else:
                    for k in range(inner):
                        iacc += (<unsigned char *>a._storage.data)[offset + k * step]
        if scalar_output:
            if op == 3:
                return bool(iacc)
            return acc if kind == FLOAT else int(iacc)
        if kind == FLOAT:
            _write_double(result._storage, 0, acc)
        else:
            _write_int(result._storage, 0, iacc)
        return result
    if op in (1, 2) and ax < 0 and ndim > 1 and kind != FLOAT:
        inner_axis = ndim - 1
        while inner_axis > 0 and a._dims[inner_axis] == 1:
            inner_axis -= 1
        inner = a._dims[inner_axis]
        rows = n // inner
        step = a._steps[inner_axis]
        iacc = _read_int(a._storage, a._offset)
        for row in range(rows):
            offset = a._linear_offset(row * inner)
            if kind == INT:
                ix = _small_integer_extreme(<int64_t *>a._storage.data + offset, inner, step, op)
            else:
                ix = _small_integer_extreme(<unsigned char *>a._storage.data + offset, inner, step, op)
            if (op == 1 and ix < iacc) or (op == 2 and ix > iacc):
                iacc = ix
            if kind == BOOL and ((op == 1 and iacc == 0) or (op == 2 and iacc != 0)):
                break
        if scalar_output:
            return bool(iacc) if kind == BOOL else int(iacc)
        _write_int(result._storage, 0, iacc)
        return result
    if op in (1, 2) and ax < 0 and ndim > 1 and kind == FLOAT:
        inner_axis = ndim - 1
        while inner_axis > 0 and a._dims[inner_axis] == 1:
            inner_axis -= 1
        inner = a._dims[inner_axis]
        rows = n // inner
        step = a._steps[inner_axis]
        acc = (<double *>a._storage.data)[a._offset]
        for row in range(rows):
            offset = a._linear_offset(row * inner)
            float_data = <double *>a._storage.data + offset
            if row == 0:
                if inner > 1:
                    acc = _float_extreme_accumulate(acc, float_data + step, inner - 1, step, op)
            else:
                acc = _float_extreme_accumulate(acc, float_data, inner, step, op)
        if scalar_output:
            return acc
        _write_double(result._storage, 0, acc)
        return result
    for i in range(size):
        offset = a._offset
        if ax >= 0:
            linear = i
            for j in range(ndim - 1, -1, -1):
                if j == ax:
                    continue
                coord = linear % a._dims[j]
                linear //= a._dims[j]
                offset += coord * a._steps[j]
        acc = 1 if op == 3 else 0
        iacc = 1 if op == 3 else 0
        if op == 0 and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            if n:
                if kind == FLOAT:
                    float_data = <double *>a._storage.data + offset
                    if step == 1:
                        acc = _contiguous_sum_float(float_data, n)
                    else:
                        acc = _strided_sum_float(float_data, n, step)
                elif a._storage.kind == INT:
                    if step == 1:
                        iacc = _contiguous_sum_integer(<int64_t *>a._storage.data + offset, n)
                    else:
                        iacc = _strided_sum_integer(<int64_t *>a._storage.data + offset, n, step)
                else:
                    if step == 1:
                        iacc = _contiguous_sum_integer(<unsigned char *>a._storage.data + offset, n)
                    else:
                        iacc = _strided_sum_integer(<unsigned char *>a._storage.data + offset, n, step)
        elif op == 3 and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            iacc = _all_slice(a, offset, n, step)
        elif op in (1, 2) and (ax >= 0 or ndim == 1):
            step = a._steps[ax] if ax >= 0 else a._steps[0]
            if kind == FLOAT:
                acc = _small_float_extreme(<double *>a._storage.data + offset, n, step, op)
            elif kind == INT:
                iacc = _small_integer_extreme(<int64_t *>a._storage.data + offset, n, step, op)
            else:
                iacc = _small_integer_extreme(<unsigned char *>a._storage.data + offset, n, step, op)
        else:
            for k in range(n):
                j = a._linear_offset(k) if ax < 0 else offset + k * a._steps[ax]
                if a._storage.kind == FLOAT:
                    x = _read_double(a._storage, j)
                    if op == 0: acc += x
                    elif op == 3: iacc = iacc and x != 0
                    elif k == 0 or isnan(x) or (not isnan(acc) and ((op == 1 and x < acc) or (op == 2 and x > acc))): acc = x
                else:
                    ix = _read_int(a._storage, j)
                    if op == 0: iacc += ix
                    elif op == 3: iacc = iacc and ix != 0
                    elif k == 0 or (op == 1 and ix < iacc) or (op == 2 and ix > iacc): iacc = ix
        if scalar_output:
            if kind == FLOAT:
                return acc
            return bool(iacc) if kind == BOOL else int(iacc)
        if kind == FLOAT:
            _write_double(result._storage, i, acc)
        else:
            _write_int(result._storage, i, iacc)
    return result


def sum(value, axis=None, keepdims=False):
    return _reduce(value, axis, keepdims, 0)


def amin(value, axis=None, keepdims=False):
    return _reduce(value, axis, keepdims, 1)


def amax(value, axis=None, keepdims=False):
    return _reduce(value, axis, keepdims, 2)


def all(value, axis=None, keepdims=False):
    return _reduce(value, axis, keepdims, 3)


ctypedef fused _round_input_type:
    double
    int64_t
    unsigned char


cdef inline _round_input_type _absolute_value(_round_input_type value) noexcept:
    if _round_input_type is double:
        return fabs(value)
    elif _round_input_type is int64_t:
        return -value if value < 0 else value
    else:
        return value != 0


cdef void _strided_absolute(_round_input_type *source, _round_input_type *target,
                            Py_ssize_t size, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    if step == 1:
        for i in range(size): target[i] = _absolute_value(source[i])
    elif step == 2:
        if _round_input_type is double:
            nvarray_abs_step2_double(source, target, size)
        else:
            for i in range(size // 2):
                target[i * 2] = _absolute_value(source[i * 4])
                target[i * 2 + 1] = _absolute_value(source[i * 4 + 2])
            for i in range(size - size % 2, size):
                target[i] = _absolute_value(source[i * 2])
    elif step == -1:
        for i in range(size): target[i] = _absolute_value(source[-i])
    else:
        for i in range(size): target[i] = _absolute_value(source[i * step])


cdef void _floor_ceil(_round_input_type *source, double *target,
                       Py_ssize_t size, int op) noexcept:
    cdef Py_ssize_t i
    if op == 6:
        for i in range(size): target[i] = c_floor(<double>source[i])
    else:
        for i in range(size): target[i] = c_ceil(<double>source[i])


cdef void _contiguous_sqrt(_round_input_type *source, double *target,
                           Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = c_sqrt(<double>source[i])


cdef inline void _contiguous_sqrt_float(double *source, double *target,
                                        Py_ssize_t size) noexcept:
    cdef Py_ssize_t i = nvarray_sqrt_neon(source, target, size)
    if i < size:
        _contiguous_sqrt(source + i, target + i, size - i)


cdef void _strided_math_unary(_round_input_type *source, double *target,
                             Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    cdef double x
    if op == 1:
        for i in range(size): target[i] = c_sin(<double>source[i * step])
    elif op == 2:
        for i in range(size): target[i] = c_cos(<double>source[i * step])
    elif op == 3:
        for i in range(size): target[i] = c_tan(<double>source[i * step])
    elif op == 4:
        for i in range(size): target[i] = acos(<double>source[i * step])
    elif op == 5:
        for i in range(size): target[i] = c_sqrt(<double>source[i * step])
    elif op == 6:
        for i in range(size): target[i] = c_floor(<double>source[i * step])
    elif op == 7:
        for i in range(size): target[i] = c_ceil(<double>source[i * step])
    elif op == 9:
        for i in range(size): target[i] = nearbyint(<double>source[i * step])
    else:
        for i in range(size):
            x = <double>source[i * step]
            target[i] = x if isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))


cdef void _strided_math_integer(_bitwise_type *source, _bitwise_type *target,
                               Py_ssize_t size, Py_ssize_t step, int op) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x
    if op == 9:
        for i in range(size): target[i] = source[i * step]
    else:
        for i in range(size):
            x = source[i * step]
            target[i] = (x > 0) - (x < 0)


cdef void _strided_scale(_round_input_type *source, double *target, Py_ssize_t size,
                         Py_ssize_t step, double factor) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = <double>source[i * step] * factor


cdef void _strided_scale_rows(nvarray a, double *out, Py_ssize_t size,
                              double factor) noexcept:
    cdef Py_ssize_t row, offset, inner = a._dims[a._ndim - 1]
    cdef Py_ssize_t step = a._steps[a._ndim - 1]
    for row in range(size // inner):
        offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
        if a._storage.kind == FLOAT:
            _strided_scale(<double *>a._storage.data + offset, out + row * inner, inner, step, factor)
        elif a._storage.kind == INT:
            _strided_scale(<int64_t *>a._storage.data + offset, out + row * inner, inner, step, factor)
        else:
            _strided_scale(<unsigned char *>a._storage.data + offset, out + row * inner, inner, step, factor)


cdef void _contiguous_sign_float(double *source, double *target,
                                 Py_ssize_t size) except *:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, nan_mask, nonzero_mask, result, signaling = 0
    cdef int vector_signaling = 0
    cdef Py_ssize_t start = nvarray_sign_neon(source, target, size, &vector_signaling)
    signaling = vector_signaling
    for i in range(start, size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        nan_mask = <uint64_t>0 - <uint64_t>(magnitude > <uint64_t>0x7ff0000000000000)
        nonzero_mask = <uint64_t>0 - <uint64_t>(magnitude != 0)
        signaling |= (nan_mask & <uint64_t>((magnitude & <uint64_t>0x0008000000000000) == 0))
        result = ((bits & nan_mask)
                  | ((<uint64_t>0x3ff0000000000000 | (bits & <uint64_t>0x8000000000000000))
                     & ~nan_mask & nonzero_mask))
        memcpy(target + i, &result, sizeof(result))
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _contiguous_sign_integer(_bitwise_type *source, _bitwise_type *target,
                                   Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size):
        target[i] = (source[i] > 0) - (source[i] < 0)


cdef object _math_unary(object value, int op):
    cdef nvarray a
    cdef int kind
    cdef nvarray result
    cdef Py_ssize_t i, offset, size, inner, row, rows, step
    cdef double x, z
    cdef double *source
    cdef double *target
    cdef int64_t ix
    cdef int64_t *int_source
    cdef int64_t *int_target
    cdef unsigned char *bool_source
    cdef unsigned char *bool_target
    if op == 5 and type(value) is nvarray:
        a = value
        if a._ndim == 1 and a._steps[0] == 1 and a._storage.kind == FLOAT:
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT, False)
            if size:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                _contiguous_sqrt_float(source, target, size)
            return result
    a = _as_array(value)
    kind = a._storage.kind if op in (0, 9, 10, 11) else FLOAT
    if op in (1, 2, 3, 4) and a._storage.kind == FLOAT and _is_contiguous(a):
        result = _new_array(a._shape, FLOAT, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            source = <double *>a._storage.data + a._offset
            target = <double *>result._storage.data
            if op == 1:
                for i in range(size): target[i] = c_sin(source[i])
            elif op == 2:
                for i in range(size): target[i] = c_cos(source[i])
            elif op == 3:
                if not nvarray_vector_tan(source, target, size):
                    for i in range(size): target[i] = c_tan(source[i])
            else:
                for i in range(size): target[i] = acos(source[i])
        return _scalar_result(result, _is_scalar_input(value))
    if op == 9 and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if kind == FLOAT:
                source = <double *>a._storage.data + a._offset
                target = <double *>result._storage.data
                i = nvarray_round_neon(source, target, size)
                for i in range(i, size):
                    target[i] = nearbyint(source[i])
            else:
                memcpy(result._storage.data,
                       <char *>a._storage.data + a._offset * _itemsize(kind),
                       size * _itemsize(kind))
        return _scalar_result(result, _is_scalar_input(value))
    if (op in (5, 10) and _is_contiguous(a)
            and (op != 10 or kind != FLOAT
                 or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)))):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if op == 5:
                target = <double *>result._storage.data
                if a._storage.kind == FLOAT:
                    source = <double *>a._storage.data + a._offset
                    _contiguous_sqrt_float(source, target, size)
                elif a._storage.kind == INT:
                    _contiguous_sqrt(<int64_t *>a._storage.data + a._offset, target, size)
                else:
                    _contiguous_sqrt(<unsigned char *>a._storage.data + a._offset, target, size)
            elif kind == FLOAT:
                _contiguous_sign_float(<double *>a._storage.data + a._offset,
                                       <double *>result._storage.data, size)
            elif kind == INT:
                _contiguous_sign_integer(<int64_t *>a._storage.data + a._offset,
                                         <int64_t *>result._storage.data, size)
            else:
                _contiguous_sign_integer(<unsigned char *>a._storage.data + a._offset,
                                         <unsigned char *>result._storage.data, size)
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0 and a._ndim == 1 and 2 <= a._dims[0] <= 3 and kind == FLOAT:
        result = _new_array(a._shape, FLOAT, False)
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        for i in range(a._dims[0]):
            target[i] = fabs(source[i * a._steps[0]])
        return result
    if op == 0 and a._ndim == 1:
        size = a._dims[0]
        result = _new_array(a._shape, kind, False)
        if size:
            if kind == FLOAT:
                _strided_absolute(<double *>a._storage.data + a._offset,
                                  <double *>result._storage.data, size, a._steps[0])
            elif kind == INT:
                _strided_absolute(<int64_t *>a._storage.data + a._offset,
                                  <int64_t *>result._storage.data, size, a._steps[0])
            else:
                _strided_absolute(<unsigned char *>a._storage.data + a._offset,
                                  <unsigned char *>result._storage.data, size, a._steps[0])
        return _scalar_result(result, _is_scalar_input(value))
    if op in (0, 6, 7) and _is_contiguous(a):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if op == 0:
                if kind == FLOAT:
                    source = <double *>a._storage.data + a._offset
                    target = <double *>result._storage.data
                    for i in range(size): target[i] = fabs(source[i])
                elif kind == INT:
                    int_source = <int64_t *>a._storage.data + a._offset
                    int_target = <int64_t *>result._storage.data
                    for i in range(size):
                        ix = int_source[i]
                        int_target[i] = -ix if ix < 0 else ix
                else:
                    bool_source = <unsigned char *>a._storage.data + a._offset
                    bool_target = <unsigned char *>result._storage.data
                    for i in range(size): bool_target[i] = bool_source[i] != 0
            else:
                target = <double *>result._storage.data
                if a._storage.kind == FLOAT:
                    _floor_ceil(<double *>a._storage.data + a._offset, target, size, op)
                elif a._storage.kind == INT:
                    _floor_ceil(<int64_t *>a._storage.data + a._offset, target, size, op)
                else:
                    _floor_ceil(<unsigned char *>a._storage.data + a._offset, target, size, op)
        return _scalar_result(result, _is_scalar_input(value))
    if op == 0:
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    _strided_absolute(<double *>a._storage.data + offset,
                                      <double *>result._storage.data + row * inner, inner, step)
                elif kind == INT:
                    _strided_absolute(<int64_t *>a._storage.data + offset,
                                      <int64_t *>result._storage.data + row * inner, inner, step)
                else:
                    _strided_absolute(<unsigned char *>a._storage.data + offset,
                                      <unsigned char *>result._storage.data + row * inner, inner, step)
        return _scalar_result(result, _is_scalar_input(value))
    if op in (1, 2, 3, 4, 5, 6, 7, 9, 10):
        result = _new_array(a._shape, kind, False)
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            inner = a._dims[a._ndim - 1]
            rows = size // inner
            step = a._steps[a._ndim - 1]
            for row in range(rows):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if kind == FLOAT:
                    target = <double *>result._storage.data + row * inner
                    if a._storage.kind == FLOAT:
                        _strided_math_unary(<double *>a._storage.data + offset, target, inner, step, op)
                    elif a._storage.kind == INT:
                        _strided_math_unary(<int64_t *>a._storage.data + offset, target, inner, step, op)
                    else:
                        _strided_math_unary(<unsigned char *>a._storage.data + offset, target, inner, step, op)
                elif kind == INT:
                    _strided_math_integer(<int64_t *>a._storage.data + offset,
                                          <int64_t *>result._storage.data + row * inner, inner, step, op)
                else:
                    _strided_math_integer(<unsigned char *>a._storage.data + offset,
                                          <unsigned char *>result._storage.data + row * inner, inner, step, op)
        return _scalar_result(result, _is_scalar_input(value))
    result = _new_array(a._shape, kind)
    for i in range(a.size):
        offset = a._linear_offset(i)
        if kind != FLOAT:
            ix = _read_int(a._storage, offset)
            if op == 0: ix = -ix if ix < 0 else ix
            elif op == 10: ix = (ix > 0) - (ix < 0)
            _write_int(result._storage, i, ix)
            continue
        x = _read_double(a._storage, offset)
        if op == 0: z = fabs(x)
        elif op == 1: z = c_sin(x)
        elif op == 2: z = c_cos(x)
        elif op == 3: z = c_tan(x)
        elif op == 4: z = acos(x)
        elif op == 5: z = c_sqrt(x)
        elif op == 6: z = c_floor(x)
        elif op == 7: z = c_ceil(x)
        elif op == 9: z = nearbyint(x)
        elif op == 10: z = x if isnan(x) else (1 if x > 0 else (-1 if x < 0 else 0))
        else: z = x
        _write_double(result._storage, i, z)
    return _scalar_result(result, _is_scalar_input(value))


def abs(value, out=None, *, where=True):
    if out is None and where is True:
        return _math_unary(value, 0)
    return _unary(value, 1, out, where)
absolute = abs
def negative(value, out=None, *, where=True): return _unary(value, 0, out, where)
def positive(value, out=None, *, where=True): return _unary(value, 3, out, where)
def invert(value, out=None, *, where=True): return _unary(value, 2, out, where)
bitwise_not = invert
bitwise_invert = invert
def sin(value): return _math_unary(value, 1)
def cos(value): return _math_unary(value, 2)
def tan(value): return _math_unary(value, 3)
def arccos(value): return _math_unary(value, 4)
def sqrt(value): return _math_unary(value, 5)
def floor(value): return _math_unary(value, 6)
def ceil(value): return _math_unary(value, 7)
def radians(value):
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t i, size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef double factor
    cdef double *out
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    factor = math.pi / 180.0
    out = <double *>result._storage.data
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double *>a._storage.data + a._offset
            for i in range(size):
                out[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>bools[i] * factor
    else:
        _strided_scale_rows(a, out, size, factor)
    return result


def degrees(value):
    cdef nvarray a = _as_array(value)
    cdef nvarray result = _new_array(a._shape, FLOAT, False)
    cdef Py_ssize_t i, size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
    cdef double factor
    cdef double *out
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef fexcept_t saved_overflow
    cdef int overflow
    if not size:
        return _scalar_result(result, _is_scalar_input(value))
    factor = 180.0 / math.pi
    if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and a._ndim == 1 and 2 <= size <= 3 and a._storage.kind == FLOAT):
        floats = <double *>a._storage.data + a._offset
        for i in range(size):
            if not _small_float_safe(floats[i * a._steps[0]]):
                break
        else:
            out = <double *>result._storage.data
            for i in range(size):
                out[i] = floats[i * a._steps[0]] * factor
            return result
    if fegetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not save floating-point exception state")
    if feclearexcept(FE_OVERFLOW) != 0:
        raise RuntimeError("could not clear floating-point exception state")
    out = <double *>result._storage.data
    if _is_contiguous(a):
        if a._storage.kind == FLOAT:
            floats = <double *>a._storage.data + a._offset
            for i in range(size):
                out[i] = floats[i] * factor
        elif a._storage.kind == INT:
            ints = <int64_t *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>ints[i] * factor
        else:
            bools = <unsigned char *>a._storage.data + a._offset
            for i in range(size):
                out[i] = <double>bools[i] * factor
    else:
        _strided_scale_rows(a, out, size, factor)
    overflow = fetestexcept(FE_OVERFLOW)
    if fesetexceptflag(&saved_overflow, FE_OVERFLOW) != 0:
        raise RuntimeError("could not restore floating-point exception state")
    if overflow:
        warnings.warn("overflow encountered in degrees", RuntimeWarning, stacklevel=2)
    return result


deg2rad = radians
rad2deg = degrees
def round(value): return _math_unary(value, 9)
def sign(value): return _math_unary(value, 10)


cdef void _float_extreme_row(double *ap, double *bp, double *out, Py_ssize_t size,
                             Py_ssize_t astep, Py_ssize_t bstep, int op) except *:
    cdef Py_ssize_t i, start = 0
    cdef double x, y, z
    cdef uint64_t abits, bbits, safe_a, safe_b, rbits, nan_bit, nan_mask, signaling = 0
    cdef int vector_signaling = 0
    if astep == 1 and bstep == 1:
        start = nvarray_pair_extreme_neon(ap, bp, out, size, op, &vector_signaling)
        signaling = vector_signaling
    elif size >= 8 and (astep == 0 or bstep == 0):
        start = nvarray_scalar_extreme_neon(
            ap, bp, out, size, astep, bstep, op, &vector_signaling)
        signaling = vector_signaling
    if op == 0:
        for i in range(start, size):
            memcpy(&abits, ap + i * astep, sizeof(abits))
            memcpy(&bbits, bp + i * bstep, sizeof(bbits))
            nan_bit = <uint64_t>(
                (abits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
            nan_mask = <uint64_t>0 - nan_bit
            signaling |= nan_bit & ((abits & <uint64_t>0x0008000000000000) == 0)
            safe_a = abits & ~nan_mask
            safe_b = bbits & ~nan_mask
            memcpy(&x, &safe_a, sizeof(x))
            memcpy(&y, &safe_b, sizeof(y))
            z = x if x > y else y
            memcpy(&rbits, &z, sizeof(rbits))
            rbits = (rbits & ~nan_mask) | (abits & nan_mask)
            memcpy(out + i, &rbits, sizeof(rbits))
    else:
        for i in range(start, size):
            memcpy(&abits, ap + i * astep, sizeof(abits))
            memcpy(&bbits, bp + i * bstep, sizeof(bbits))
            nan_bit = <uint64_t>(
                (abits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
            nan_mask = <uint64_t>0 - nan_bit
            signaling |= nan_bit & ((abits & <uint64_t>0x0008000000000000) == 0)
            safe_a = abits & ~nan_mask
            safe_b = bbits & ~nan_mask
            memcpy(&x, &safe_a, sizeof(x))
            memcpy(&y, &safe_b, sizeof(y))
            z = x if x < y else y
            memcpy(&rbits, &z, sizeof(rbits))
            rbits = (rbits & ~nan_mask) | (abits & nan_mask)
            memcpy(out + i, &rbits, sizeof(rbits))
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _scalar_extreme_row(nvarray source, nvarray result, Py_ssize_t offset,
                              Py_ssize_t output_offset, Py_ssize_t size, Py_ssize_t step,
                              double scalar_float, int64_t scalar_int, bint reverse,
                              int op) except *:
    cdef Py_ssize_t i
    cdef double *out
    cdef unsigned char scalar_bool = <unsigned char>scalar_int
    cdef unsigned char *bools
    cdef int64_t *ints
    if source._storage.kind == FLOAT:
        out = <double *>result._storage.data + output_offset
        if reverse:
            _float_extreme_row(&scalar_float, <double *>source._storage.data + offset,
                               out, size, 0, step, op)
        else:
            _float_extreme_row(<double *>source._storage.data + offset, &scalar_float,
                               out, size, step, 0, op)
    elif result._storage.kind == FLOAT:
        out = <double *>result._storage.data + output_offset
        if source._storage.kind == INT:
            ints = <int64_t *>source._storage.data + offset
            for i in range(size):
                out[i] = <double>ints[i * step]
        else:
            bools = <unsigned char *>source._storage.data + offset
            for i in range(size):
                out[i] = <double>bools[i * step]
        if reverse:
            _float_extreme_row(&scalar_float, out, out, size, 0, 1, op)
        else:
            _float_extreme_row(out, &scalar_float, out, size, 1, 0, op)
    elif source._storage.kind == INT:
        _broadcast_integer_math_row(<int64_t *>source._storage.data + offset,
                                    &scalar_int, <int64_t *>result._storage.data + output_offset,
                                    NULL, size, step, 0, op)
    elif result._storage.kind == BOOL:
        _broadcast_integer_math_row(<unsigned char *>source._storage.data + offset,
                                    &scalar_bool, <unsigned char *>result._storage.data + output_offset,
                                    NULL, size, step, 0, op)
    else:
        bools = <unsigned char *>source._storage.data + offset
        ints = <int64_t *>result._storage.data + output_offset
        if op == 0:
            for i in range(size):
                ints[i] = bools[i * step] if bools[i * step] > scalar_int else scalar_int
        else:
            for i in range(size):
                ints[i] = bools[i * step] if bools[i * step] < scalar_int else scalar_int


cdef bint _contiguous_float_extreme(nvarray a, nvarray b, nvarray result, int op) except -1:
    cdef Py_ssize_t size = result._dims[0] if result._ndim == 1 else _shape_size(result._shape)
    cdef Py_ssize_t astep, bstep
    cdef double *ap
    cdef double *bp
    cdef double ascalar, bscalar
    if (op > 1 or not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)
            or result._storage.kind != FLOAT):
        return False
    if a._storage.kind == FLOAT and a._shape == result._shape and _is_contiguous(a):
        astep = 1
    elif _shape_size(a._shape) == 1:
        astep = 0
    else:
        return False
    if b._storage.kind == FLOAT and b._shape == result._shape and _is_contiguous(b):
        bstep = 1
    elif _shape_size(b._shape) == 1:
        bstep = 0
    else:
        return False
    if not size:
        return True
    if a._storage.kind == FLOAT:
        ap = <double *>a._storage.data + a._offset
    else:
        ascalar = _read_double(a._storage, a._offset)
        ap = &ascalar
    if b._storage.kind == FLOAT:
        bp = <double *>b._storage.data + b._offset
    else:
        bscalar = _read_double(b._storage, b._offset)
        bp = &bscalar
    _float_extreme_row(ap, bp, <double *>result._storage.data, size, astep, bstep, op)
    return True


cdef bint _contiguous_int_extreme(nvarray a, nvarray b, nvarray result, int op) except -1:
    cdef Py_ssize_t size = _shape_size(result._shape)
    cdef Py_ssize_t astep, bstep, i
    cdef int64_t *ap
    cdef int64_t *bp
    cdef int64_t *out
    cdef int64_t ascalar, bscalar
    if op > 1 or result._storage.kind != INT:
        return False
    if _shape_size(a._shape) == 1:
        astep = 0
    elif a._storage.kind == INT and a._shape == result._shape and _is_contiguous(a):
        astep = 1
    else:
        return False
    if _shape_size(b._shape) == 1:
        bstep = 0
    elif b._storage.kind == INT and b._shape == result._shape and _is_contiguous(b):
        bstep = 1
    else:
        return False
    if not size:
        return True
    if a._storage.kind == INT:
        ap = <int64_t *>a._storage.data + a._offset
    else:
        ascalar = _read_int(a._storage, a._offset)
        ap = &ascalar
    if b._storage.kind == INT:
        bp = <int64_t *>b._storage.data + b._offset
    else:
        bscalar = _read_int(b._storage, b._offset)
        bp = &bscalar
    out = <int64_t *>result._storage.data
    if op == 0:
        for i in range(size):
            out[i] = ap[i * astep] if ap[i * astep] > bp[i * bstep] else bp[i * bstep]
    else:
        for i in range(size):
            out[i] = ap[i * astep] if ap[i * astep] < bp[i * bstep] else bp[i * bstep]
    return True


cdef void _logical_and_float(double *left, double *right, unsigned char *out,
                             Py_ssize_t size) except *:
    cdef Py_ssize_t i
    cdef uint64_t a, b, am, bm, signaling = 0
    cdef int vector_signaling = 0
    cdef Py_ssize_t start = nvarray_logical_and_neon(left, right, out, size, &vector_signaling)
    signaling = vector_signaling
    for i in range(start, size):
        memcpy(&a, left + i, sizeof(a))
        memcpy(&b, right + i, sizeof(b))
        am = a & <uint64_t>0x7fffffffffffffff
        bm = b & <uint64_t>0x7fffffffffffffff
        out[i] = (am != 0) & (bm != 0)
        signaling |= (((am > <uint64_t>0x7ff0000000000000)
                       & ((am & <uint64_t>0x0008000000000000) == 0))
                      | ((am != 0) & (bm > <uint64_t>0x7ff0000000000000)
                         & ((bm & <uint64_t>0x0008000000000000) == 0)))
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_and_integer(_bitwise_type *left, _bitwise_type *right,
                               unsigned char *out, Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size): out[i] = (left[i] != 0) & (right[i] != 0)


cdef void _logical_float_binary(double *left, double *right, unsigned char *out,
                                Py_ssize_t size, int op) except *:
    cdef Py_ssize_t i
    cdef uint64_t a, b, am, bm, signaling = 0
    cdef bint x, y
    for i in range(size):
        memcpy(&a, left + i, sizeof(a))
        memcpy(&b, right + i, sizeof(b))
        am = a & <uint64_t>0x7fffffffffffffff
        bm = b & <uint64_t>0x7fffffffffffffff
        x, y = am != 0, bm != 0
        if op == 0: out[i] = x and y
        elif op == 1: out[i] = x or y
        else: out[i] = x != y
        if op == 2:
            signaling |= (
                ((am > <uint64_t>0x7ff0000000000000)
                 & ((am & <uint64_t>0x0008000000000000) == 0))
                | ((bm > <uint64_t>0x7ff0000000000000)
                   & ((bm & <uint64_t>0x0008000000000000) == 0))
            )
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_integer_binary(_bitwise_type *left, _bitwise_type *right,
                                  unsigned char *out, Py_ssize_t size,
                                  int op) noexcept:
    cdef Py_ssize_t i
    cdef bint x, y
    for i in range(size):
        x, y = left[i] != 0, right[i] != 0
        if op == 0: out[i] = x and y
        elif op == 1: out[i] = x or y
        else: out[i] = x != y


cdef void _logical_float_not(double *source, unsigned char *out,
                             Py_ssize_t size) except *:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    for i in range(size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        out[i] = magnitude == 0
        signaling |= ((magnitude > <uint64_t>0x7ff0000000000000)
                      & ((magnitude & <uint64_t>0x0008000000000000) == 0))
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")


cdef void _logical_integer_not(_bitwise_type *source, unsigned char *out,
                               Py_ssize_t size) noexcept:
    cdef Py_ssize_t i
    for i in range(size): out[i] = source[i] == 0


cdef uint64_t _strided_logical_float_not(double *source, unsigned char *out,
                                         Py_ssize_t size, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    for i in range(size):
        memcpy(&bits, source + i * step, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        out[i] = magnitude == 0
        signaling |= ((magnitude > <uint64_t>0x7ff0000000000000)
                      & ((magnitude & <uint64_t>0x0008000000000000) == 0))
    return signaling


cdef void _strided_logical_integer_not(_bitwise_type *source, unsigned char *out,
                                       Py_ssize_t size, Py_ssize_t step) noexcept:
    cdef Py_ssize_t i
    for i in range(size): out[i] = source[i * step] == 0


cdef void _logical_integer_scalar(_bitwise_type *source, unsigned char *out,
                                  Py_ssize_t size, int op, bint scalar) noexcept:
    cdef Py_ssize_t i
    if (op == 0 and not scalar) or (op == 1 and scalar):
        memset(out, op == 1, size)
    elif op == 2 and scalar:
        for i in range(size): out[i] = source[i] == 0
    else:
        for i in range(size): out[i] = source[i] != 0


cdef bint _logical_float_scalar(double *source, unsigned char *out, Py_ssize_t size,
                                 int op, bint scalar, bint scalar_signaling,
                                 bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    cdef bint truth
    cdef bint check_array = op == 2 or (op == 0 and (not reverse or scalar))
    cdef bint check_scalar = scalar_signaling and (
        op == 2 or (op == 0 and reverse))
    cdef bint check_scalar_if_true = scalar_signaling and op == 0 and not reverse
    if check_scalar:
        signaling = 1
    if not check_array and not check_scalar_if_true:
        if (op == 0 and not scalar) or (op == 1 and scalar):
            memset(out, op == 1, size)
            return signaling != 0
        for i in range(size):
            memcpy(&bits, source + i, sizeof(bits))
            truth = (bits & <uint64_t>0x7fffffffffffffff) != 0
            out[i] = not truth if op == 2 and scalar else truth
        return signaling != 0
    for i in range(size):
        memcpy(&bits, source + i, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        truth = magnitude != 0
        if op == 0: out[i] = truth and scalar
        elif op == 1: out[i] = truth or scalar
        else: out[i] = truth != scalar
        if check_array:
            signaling |= ((magnitude > <uint64_t>0x7ff0000000000000)
                          & ((magnitude & <uint64_t>0x0008000000000000) == 0))
        if check_scalar_if_true:
            signaling |= truth
    return signaling != 0


cdef object _logical_scalar(object left, object right, int op):
    cdef nvarray source, result
    cdef object scalar_value
    cdef Py_ssize_t i, size
    cdef int scalar_overflow
    cdef int64_t scalar_int
    cdef int64_t *integer_source
    cdef double scalar_float
    cdef uint64_t bits, magnitude
    cdef bint reverse = False, scalar, scalar_signaling = False, signaling = False
    cdef unsigned char *target
    if isinstance(left, nvarray) and type(right) in (int, float, bool):
        source, scalar_value = left, right
    elif isinstance(right, nvarray) and type(left) in (int, float, bool):
        source, scalar_value = right, left
        reverse = True
    else:
        return None
    if not _is_contiguous(source):
        return None
    if (source._storage.kind == FLOAT or type(scalar_value) is float) and (
            not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)):
        return None
    if type(scalar_value) is float:
        scalar_float = PyFloat_AS_DOUBLE(scalar_value)
        memcpy(&bits, &scalar_float, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        scalar = magnitude != 0
        scalar_signaling = (magnitude > <uint64_t>0x7ff0000000000000
                            and (magnitude & <uint64_t>0x0008000000000000) == 0)
    elif type(scalar_value) is bool:
        scalar = scalar_value is True
    else:
        scalar_int = PyLong_AsLongLongAndOverflow(scalar_value, &scalar_overflow)
        if scalar_overflow:
            return None
        if (op == 0 and source._storage.kind == FLOAT
                and (scalar_int > 9007199254740992 or scalar_int < -9007199254740992)):
            return None
        scalar = scalar_int != 0
    size = _shape_size(source._shape)
    if size and op == 0 and source._storage.kind == INT and type(scalar_value) is float:
        integer_source = <int64_t *>source._storage.data + source._offset
        for i in range(size):
            if integer_source[i] > 9007199254740992 or integer_source[i] < -9007199254740992:
                return None
    result = _new_array(source._shape, BOOL, False)
    if not size:
        return result
    target = <unsigned char *>result._storage.data
    if source._storage.kind == FLOAT:
        signaling = _logical_float_scalar(
            <double *>source._storage.data + source._offset, target, size,
            op, scalar, scalar_signaling, reverse)
    else:
        if source._storage.kind == INT:
            _logical_integer_scalar(<int64_t *>source._storage.data + source._offset,
                                    target, size, op, scalar)
        else:
            _logical_integer_scalar(<unsigned char *>source._storage.data + source._offset,
                                    target, size, op, scalar)
        if scalar_signaling:
            if op == 2 or (op == 0 and reverse):
                signaling = True
            elif op == 0:
                for i in range(size):
                    if target[i]:
                        signaling = True
                        break
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return result


cdef void _where_matching(_round_input_type *left, _round_input_type *right,
                          unsigned char *condition, _round_input_type *out,
                          Py_ssize_t size, Py_ssize_t astep, Py_ssize_t bstep,
                          Py_ssize_t cstep) noexcept:
    cdef Py_ssize_t i, start = 0
    if _round_input_type is double:
        if size and astep == 1 and cstep == 1 and (bstep == 0 or bstep == 1):
            start = nvarray_where_float_neon(left, right, condition, out, size, bstep)
        else:
            start = nvarray_where_strided_64(left, right, condition, out,
                                            size, astep, bstep, cstep)
    elif _round_input_type is int64_t:
        start = nvarray_where_strided_64(left, right, condition, out,
                                        size, astep, bstep, cstep)
    if astep == 1 and bstep == 1 and cstep == 1:
        for i in range(start, size):
            out[i] = left[i] if condition[i] else right[i]
    elif astep == 1 and bstep == 0 and cstep == 1:
        for i in range(start, size):
            out[i] = left[i] if condition[i] else right[0]
    else:
        for i in range(start, size):
            out[i] = left[i * astep] if condition[i * cstep] else right[i * bstep]


cdef void _where_matching_2d(_round_input_type *left, _round_input_type *right,
                             unsigned char *condition, _round_input_type *out,
                             Py_ssize_t rows, Py_ssize_t columns,
                             Py_ssize_t right_row_step, Py_ssize_t right_step) noexcept:
    cdef Py_ssize_t row
    for row in range(rows):
        _where_matching(left + row * columns, right + row * right_row_step,
                        condition + row * columns, out + row * columns,
                        columns, 1, right_step, 1)


cdef void _broadcast_integer_math_row(_bitwise_type *left, _bitwise_type *right,
                                      _bitwise_type *out, unsigned char *logical_out,
                                      Py_ssize_t size, Py_ssize_t astep,
                                      Py_ssize_t bstep, int op) noexcept:
    cdef Py_ssize_t i
    cdef _bitwise_type x, y
    for i in range(size):
        x, y = left[i * astep], right[i * bstep]
        if op == 0: out[i] = x if x > y else y
        elif op == 1: out[i] = x if x < y else y
        else: logical_out[i] = x != 0 and y != 0


cdef void _broadcast_mixed_math_row(int64_t *integers, unsigned char *booleans,
                                    int64_t *out, unsigned char *logical_out,
                                    Py_ssize_t size, Py_ssize_t istep,
                                    Py_ssize_t bstep, int op) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x, y
    for i in range(size):
        x, y = integers[i * istep], booleans[i * bstep]
        if op == 0: out[i] = x if x > y else y
        elif op == 1: out[i] = x if x < y else y
        elif op == 2: logical_out[i] = x != 0 and y != 0
        elif op == 3: logical_out[i] = x != 0 or y != 0
        else: logical_out[i] = (x != 0) != (y != 0)


cdef void _broadcast_mixed_math(nvarray a, nvarray b, nvarray result,
                                Py_ssize_t size, int op) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef int64_t *out
    cdef unsigned char *logical_out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = (<int64_t *>result._storage.data + row * it.inner) if op < 2 else NULL
        logical_out = <unsigned char *>result._storage.data + row * it.inner
        if a._storage.kind == INT:
            _broadcast_mixed_math_row(<int64_t *>a._storage.data + it.ai,
                                      <unsigned char *>b._storage.data + it.bi,
                                      out, logical_out, it.inner, it.step_a, it.step_b, op)
        else:
            _broadcast_mixed_math_row(<int64_t *>b._storage.data + it.bi,
                                      <unsigned char *>a._storage.data + it.ai,
                                      out, logical_out, it.inner, it.step_b, it.step_a, op)
        _broadcast_rows_next(&it)


cdef void _mixed_float_math_row(double *floats, _bitwise_type *integers,
                                double *out, unsigned char *logical_out,
                                Py_ssize_t size, Py_ssize_t fstep, Py_ssize_t istep,
                                int op, bint reverse) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    for i in range(size):
        if reverse:
            x, y = <double>integers[i * istep], floats[i * fstep]
        else:
            x, y = floats[i * fstep], <double>integers[i * istep]
        if op == 0:
            out[i] = x if isnan(x) or x > y else y
        elif op == 1:
            out[i] = x if isnan(x) or x < y else y
        else:
            logical_out[i] = x != 0 and y != 0


cdef void _broadcast_mixed_float_math(nvarray a, nvarray b, nvarray result,
                                      Py_ssize_t size, int op) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef nvarray floats = a if a._storage.kind == FLOAT else b
    cdef nvarray integers = b if floats is a else a
    cdef bint reverse = floats is b
    cdef Py_ssize_t fi, ii, fs, ins
    cdef double *out
    cdef unsigned char *logical_out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        fi, ii = (it.bi, it.ai) if reverse else (it.ai, it.bi)
        fs, ins = (it.step_b, it.step_a) if reverse else (it.step_a, it.step_b)
        out = <double *>result._storage.data + row * it.inner if op != 4 else NULL
        logical_out = <unsigned char *>result._storage.data + row * it.inner
        if integers._storage.kind == INT:
            _mixed_float_math_row(<double *>floats._storage.data + fi,
                                  <int64_t *>integers._storage.data + ii, out, logical_out,
                                  it.inner, fs, ins, op, reverse)
        else:
            _mixed_float_math_row(<double *>floats._storage.data + fi,
                                  <unsigned char *>integers._storage.data + ii, out, logical_out,
                                  it.inner, fs, ins, op, reverse)
        _broadcast_rows_next(&it)


ctypedef fused _binary_math_right_type:
    double
    int64_t
    unsigned char


cdef void _binary_math_row(_round_input_type *left, _binary_math_right_type *right,
                           double *out, Py_ssize_t size,
                           Py_ssize_t astep, Py_ssize_t bstep, int op) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    if op == 2:
        for i in range(size):
            x = <double>left[i * astep]
            y = <double>right[i * bstep]
            out[i] = c_hypot(x, y)
    else:
        for i in range(size):
            x = <double>left[i * astep]
            y = <double>right[i * bstep]
            out[i] = atan2(x, y)


cdef void _broadcast_binary_math_native(nvarray a, nvarray b, nvarray result,
                                        Py_ssize_t size, int op) noexcept:
    cdef _BroadcastRows it
    cdef Py_ssize_t row
    cdef double *out
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = <double *>result._storage.data + row * it.inner
        if a._storage.kind == FLOAT:
            if b._storage.kind == FLOAT:
                _binary_math_row(<double *>a._storage.data + it.ai,
                                 <double *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            elif b._storage.kind == INT:
                _binary_math_row(<double *>a._storage.data + it.ai,
                                 <int64_t *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            else:
                _binary_math_row(<double *>a._storage.data + it.ai,
                                 <unsigned char *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
        elif a._storage.kind == INT:
            if b._storage.kind == FLOAT:
                _binary_math_row(<int64_t *>a._storage.data + it.ai,
                                 <double *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            elif b._storage.kind == INT:
                _binary_math_row(<int64_t *>a._storage.data + it.ai,
                                 <int64_t *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            else:
                _binary_math_row(<int64_t *>a._storage.data + it.ai,
                                 <unsigned char *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
        else:
            if b._storage.kind == FLOAT:
                _binary_math_row(<unsigned char *>a._storage.data + it.ai,
                                 <double *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            elif b._storage.kind == INT:
                _binary_math_row(<unsigned char *>a._storage.data + it.ai,
                                 <int64_t *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
            else:
                _binary_math_row(<unsigned char *>a._storage.data + it.ai,
                                 <unsigned char *>b._storage.data + it.bi, out, it.inner, it.step_a, it.step_b, op)
        _broadcast_rows_next(&it)


cdef bint _broadcast_math_native(nvarray a, nvarray b, nvarray result,
                                 Py_ssize_t size, int op) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef double *ap
    cdef double *bp
    cdef double *out
    cdef double x, y
    cdef unsigned char *logical_out
    cdef uint64_t abits, bbits, safe_a, safe_b, rbits, nan_bit, nan_mask, signaling = 0
    if op not in (0, 1, 4):
        return False
    if a._storage.kind != b._storage.kind:
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT:
            _broadcast_mixed_math(a, b, result, size, 2 if op == 4 else op)
            return True
        _broadcast_mixed_float_math(a, b, result, size, op)
        return True
    if a._storage.kind == FLOAT and op < 2 and (
            not NVARRAY_IEEE_BINARY64 or sizeof(double) != sizeof(uint64_t)):
        return False
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        logical_out = <unsigned char *>result._storage.data + row * it.inner
        if a._storage.kind == FLOAT:
            ap = <double *>a._storage.data + it.ai
            bp = <double *>b._storage.data + it.bi
            out = (<double *>result._storage.data + row * it.inner) if op != 4 else NULL
            if op == 4:
                for i in range(it.inner):
                    x, y = ap[i * it.step_a], bp[i * it.step_b]
                    logical_out[i] = x != 0 and y != 0
            else:
                for i in range(it.inner):
                    memcpy(&abits, ap + i * it.step_a, sizeof(abits))
                    memcpy(&bbits, bp + i * it.step_b, sizeof(bbits))
                    nan_bit = <uint64_t>(
                        (abits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
                    nan_mask = <uint64_t>0 - nan_bit
                    signaling |= nan_bit & ((abits & <uint64_t>0x0008000000000000) == 0)
                    safe_a = abits & ~nan_mask
                    safe_b = bbits & ~nan_mask
                    memcpy(&x, &safe_a, sizeof(x))
                    memcpy(&y, &safe_b, sizeof(y))
                    if op == 0:
                        x = x if x > y else y
                    else:
                        x = x if x < y else y
                    memcpy(&rbits, &x, sizeof(rbits))
                    rbits = (rbits & ~nan_mask) | (abits & nan_mask)
                    memcpy(out + i, &rbits, sizeof(rbits))
        elif a._storage.kind == INT:
            _broadcast_integer_math_row(<int64_t *>a._storage.data + it.ai,
                                        <int64_t *>b._storage.data + it.bi,
                                        (<int64_t *>result._storage.data + row * it.inner) if op != 4 else NULL,
                                        logical_out, it.inner, it.step_a, it.step_b, op)
        else:
            _broadcast_integer_math_row(<unsigned char *>a._storage.data + it.ai,
                                        <unsigned char *>b._storage.data + it.bi,
                                        <unsigned char *>result._storage.data + row * it.inner,
                                        logical_out, it.inner, it.step_a, it.step_b, op)
        _broadcast_rows_next(&it)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef object _math_binary(object left, object right, int op):
    cdef nvarray a, b, scalar_array = None
    cdef tuple shape
    cdef int kind
    cdef nvarray result
    cdef Py_ssize_t i, ai, bi, size, scalar_step, inner_pos = 0
    cdef Py_ssize_t axis, inner, row, rows, offset, astep, bstep
    cdef _BroadcastRows broadcast_rows
    cdef double x, y, z, scalar_float = 0.0
    cdef double *ap
    cdef double *bp
    cdef double *target
    cdef int64_t ix, iy, iz, scalar_int = 0
    cdef object scalar_value = None
    cdef bint scalar_reverse = False, scalar_contiguous
    cdef volatile double unit = 1.0
    if (op == 3 and NVARRAY_AARCH64_GLIBC_239 and left is right and type(left) is nvarray
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a = left
        if (a._ndim == 1 and a._dims[0] >= 16 and a._steps[0] == 1
                and a._storage.kind == FLOAT
                and nvarray_positive_normal(<double *>a._storage.data + a._offset, a._dims[0])):
            result = _new_array(a._shape, FLOAT, False)
            target = <double *>result._storage.data
            x = atan2(unit, unit)
            for i in range(a._dims[0]):
                target[i] = x
            return result
    if (op < 2 and left is right and type(left) is nvarray
            and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
        a = left
        if (a._ndim == 1 and a._dims[0] >= 4 and a._steps[0] == 1
                and a._storage.kind == FLOAT):
            result = _new_array(a._shape, FLOAT, False)
            if nvarray_copy_self_extreme(<double *>a._storage.data + a._offset,
                                         <double *>result._storage.data, a._dims[0]):
                if feraiseexcept(FE_INVALID) != 0:
                    raise RuntimeError("could not raise floating-point invalid exception")
            return result
    if op < 2:
        if isinstance(left, nvarray) and type(right) in (float, int, bool):
            scalar_array, scalar_value = left, right
        elif isinstance(right, nvarray) and type(left) in (float, int, bool):
            scalar_array, scalar_value, scalar_reverse = right, left, True
        if (scalar_array is not None
                and ((scalar_array._storage.kind != FLOAT and type(scalar_value) is not float)
                     or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)))):
            size = _shape_size(scalar_array._shape)
            scalar_contiguous = _is_contiguous(scalar_array)
            if type(scalar_value) is float:
                scalar_float = PyFloat_AS_DOUBLE(scalar_value)
            elif type(scalar_value) is int:
                scalar_int = PyLong_AsLongLong(scalar_value)
                if (scalar_array._storage.kind == FLOAT
                        and (size or scalar_contiguous or scalar_array._ndim == 1)):
                    scalar_float = <double>scalar_int
            else:
                scalar_int = scalar_value is True
                if scalar_array._storage.kind == FLOAT:
                    scalar_float = <double>scalar_int
            if scalar_array._storage.kind == FLOAT or type(scalar_value) is float:
                kind = FLOAT
            elif scalar_array._storage.kind == BOOL and type(scalar_value) is bool:
                kind = BOOL
            else:
                kind = INT
            result = _new_array(scalar_array._shape, kind, False)
            if size:
                if scalar_contiguous or scalar_array._ndim == 1:
                    scalar_step = 1 if scalar_contiguous else scalar_array._steps[0]
                    _scalar_extreme_row(scalar_array, result, scalar_array._offset, 0,
                                        size, scalar_step, scalar_float, scalar_int, scalar_reverse, op)
                else:
                    axis = scalar_array._ndim - 1
                    while axis > 0 and scalar_array._dims[axis] == 1:
                        axis -= 1
                    inner = scalar_array._dims[axis]
                    rows = size // inner
                    scalar_step = scalar_array._steps[axis]
                    for row in range(rows):
                        offset = scalar_array._linear_offset(row * inner)
                        _scalar_extreme_row(scalar_array, result, offset, row * inner,
                                            inner, scalar_step, scalar_float, scalar_int, scalar_reverse, op)
            return result
    if op < 4 and isinstance(left, nvarray) and isinstance(right, nvarray):
        a, b = left, right
        if (a._storage.kind == FLOAT and b._storage.kind == FLOAT
                and a._shape == b._shape and _is_contiguous(a) and _is_contiguous(b)
                and (op >= 2 or (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)))):
            result = _new_array(a._shape, FLOAT, False)
            if op < 2:
                size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
                if (a is b and size and
                        not _contains_nan(<double *>a._storage.data + a._offset, size)):
                    memcpy(result._storage.data,
                           <double *>a._storage.data + a._offset, size * sizeof(double))
                else:
                    _contiguous_float_extreme(a, b, result, op)
            else:
                size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
                if size:
                    ap = <double *>a._storage.data + a._offset
                    bp = <double *>b._storage.data + b._offset
                    target = <double *>result._storage.data
                    if op == 2:
                        for i in range(size): target[i] = c_hypot(ap[i], bp[i])
                    else:
                        for i in range(size): target[i] = atan2(ap[i], bp[i])
            return result
        if (op in (2, 3) and a._storage.kind == b._storage.kind == FLOAT
                and a._ndim == b._ndim == 1 and a._shape == b._shape):
            size = a._dims[0]
            result = _new_array(a._shape, FLOAT, False)
            if size:
                ap = <double *>a._storage.data + a._offset
                bp = <double *>b._storage.data + b._offset
                target = <double *>result._storage.data
                astep, bstep = a._steps[0], b._steps[0]
                if op == 2:
                    for i in range(size):
                        target[i] = c_hypot(ap[i * astep], bp[i * bstep])
                else:
                    for i in range(size):
                        target[i] = atan2(ap[i * astep], bp[i * bstep])
            return result
    a = _as_array(left)
    b = _as_array(right)
    shape = (a._shape if op == 4 and a._shape == b._shape
             else _broadcast_shape(a._shape, b._shape))
    if op == 4:
        kind = BOOL
    elif op in (2, 3) or a._storage.kind == FLOAT or b._storage.kind == FLOAT:
        kind = FLOAT
    elif a._storage.kind == BOOL and b._storage.kind == BOOL:
        kind = BOOL
    else:
        kind = INT
    result = _new_array(shape, kind, op not in (2, 3, 4))
    if op in (2, 3):
        _broadcast_binary_math_native(a, b, result, _shape_size(shape), op)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if (op == 4 and a._storage.kind == b._storage.kind and a._shape == b._shape
            and (a._storage.kind != FLOAT or
                 (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)))
            and _is_contiguous(a) and _is_contiguous(b)):
        size = a._dims[0] if a._ndim == 1 else _shape_size(a._shape)
        if size:
            if a._storage.kind == FLOAT:
                _logical_and_float(<double *>a._storage.data + a._offset,
                                   <double *>b._storage.data + b._offset,
                                   <unsigned char *>result._storage.data, size)
            elif a._storage.kind == INT:
                _logical_and_integer(<int64_t *>a._storage.data + a._offset,
                                     <int64_t *>b._storage.data + b._offset,
                                     <unsigned char *>result._storage.data, size)
            else:
                _logical_and_integer(<unsigned char *>a._storage.data + a._offset,
                                     <unsigned char *>b._storage.data + b._offset,
                                     <unsigned char *>result._storage.data, size)
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if op < 2 and (_contiguous_float_extreme(a, b, result, op)
                   or _contiguous_int_extreme(a, b, result, op)):
        return _scalar_result(
            result, _is_scalar_input(left) and _is_scalar_input(right)
        )
    if _broadcast_math_native(a, b, result, _shape_size(shape), op):
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    size = _shape_size(shape)
    _broadcast_rows_init(&broadcast_rows, a, b, result, size)
    for i in range(size):
        ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
        bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
        inner_pos += 1
        if inner_pos == broadcast_rows.inner:
            inner_pos = 0
            _broadcast_rows_next(&broadcast_rows)
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT and op in (0, 1, 4):
            ix, iy = _read_int(a._storage, ai), _read_int(b._storage, bi)
            if op == 0: iz = ix if ix > iy else iy
            elif op == 1: iz = ix if ix < iy else iy
            else: iz = ix != 0 and iy != 0
            _write_int(result._storage, i, iz)
        else:
            x, y = _read_double(a._storage, ai), _read_double(b._storage, bi)
            if op == 0: z = x if isnan(x) or x > y else y
            elif op == 1: z = x if isnan(x) or x < y else y
            elif op == 2: z = c_hypot(x, y)
            elif op == 3: z = atan2(x, y)
            else: z = x != 0 and y != 0
            if kind == BOOL:
                _write_int(result._storage, i, <int64_t>z)
            else:
                _write_double(result._storage, i, z)
    return _scalar_result(
        result, _is_scalar_input(left) and _is_scalar_input(right)
    )


def maximum(left, right): return _math_binary(left, right, 0)
def minimum(left, right): return _math_binary(left, right, 1)
def hypot(left, right): return _math_binary(left, right, 2)
def arctan2(left, right): return _math_binary(left, right, 3)


cdef inline bint _logical_value(nvarray value, Py_ssize_t offset) noexcept:
    cdef uint64_t bits
    if value._storage.kind == FLOAT:
        memcpy(&bits, <double *>value._storage.data + offset, sizeof(bits))
        return (bits & <uint64_t>0x7fffffffffffffff) != 0
    return _read_int(value._storage, offset) != 0


cdef inline bint _is_signaling_nan(nvarray value, Py_ssize_t offset) noexcept:
    cdef uint64_t bits, magnitude
    if value._storage.kind != FLOAT:
        return False
    memcpy(&bits, <double *>value._storage.data + offset, sizeof(bits))
    magnitude = bits & <uint64_t>0x7fffffffffffffff
    return (magnitude > <uint64_t>0x7ff0000000000000
            and (magnitude & <uint64_t>0x0008000000000000) == 0)


cdef void _broadcast_integer_logical_row(_bitwise_type *left, _bitwise_type *right,
                                         unsigned char *out, Py_ssize_t size,
                                         Py_ssize_t astep, Py_ssize_t bstep,
                                         int op) noexcept:
    cdef Py_ssize_t i
    cdef bint x, y
    for i in range(size):
        x, y = left[i * astep] != 0, right[i * bstep] != 0
        if op == 1: out[i] = x or y
        else: out[i] = x != y


cdef uint64_t _mixed_float_logical_row(double *floats, _bitwise_type *integers,
                                       unsigned char *out, Py_ssize_t size,
                                       Py_ssize_t fstep, Py_ssize_t istep, int op) noexcept:
    cdef Py_ssize_t i
    cdef uint64_t bits, magnitude, signaling = 0
    cdef bint x, y
    for i in range(size):
        memcpy(&bits, floats + i * fstep, sizeof(bits))
        magnitude = bits & <uint64_t>0x7fffffffffffffff
        x, y = magnitude != 0, integers[i * istep] != 0
        if op == 1:
            out[i] = x or y
        else:
            out[i] = x != y
            signaling |= ((magnitude > <uint64_t>0x7ff0000000000000)
                          & ((magnitude & <uint64_t>0x0008000000000000) == 0))
    return signaling


cdef bint _broadcast_logical_native(nvarray a, nvarray b, nvarray result,
                                    Py_ssize_t size, int op) except -1:
    cdef _BroadcastRows it
    cdef Py_ssize_t row, i
    cdef double *ap
    cdef double *bp
    cdef unsigned char *out
    cdef uint64_t abits, bbits, am, bm, signaling = 0
    cdef nvarray floats, integers
    cdef Py_ssize_t fi, ii, fs, ins
    cdef bint reverse
    if op not in (1, 2):
        return False
    if a._storage.kind != b._storage.kind:
        if a._storage.kind != FLOAT and b._storage.kind != FLOAT:
            _broadcast_mixed_math(a, b, result, size, op + 2)
            return True
        floats = a if a._storage.kind == FLOAT else b
        integers = b if floats is a else a
        reverse = floats is b
        _broadcast_rows_init(&it, a, b, result, size)
        for row in range(it.rows):
            fi, ii = (it.bi, it.ai) if reverse else (it.ai, it.bi)
            fs, ins = (it.step_b, it.step_a) if reverse else (it.step_a, it.step_b)
            out = <unsigned char *>result._storage.data + row * it.inner
            if integers._storage.kind == INT:
                signaling |= _mixed_float_logical_row(
                    <double *>floats._storage.data + fi, <int64_t *>integers._storage.data + ii,
                    out, it.inner, fs, ins, op)
            else:
                signaling |= _mixed_float_logical_row(
                    <double *>floats._storage.data + fi, <unsigned char *>integers._storage.data + ii,
                    out, it.inner, fs, ins, op)
            _broadcast_rows_next(&it)
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return True
    _broadcast_rows_init(&it, a, b, result, size)
    for row in range(it.rows):
        out = <unsigned char *>result._storage.data + row * it.inner
        if a._storage.kind == FLOAT:
            ap = <double *>a._storage.data + it.ai
            bp = <double *>b._storage.data + it.bi
            for i in range(it.inner):
                memcpy(&abits, ap + i * it.step_a, sizeof(abits))
                memcpy(&bbits, bp + i * it.step_b, sizeof(bbits))
                am = abits & <uint64_t>0x7fffffffffffffff
                bm = bbits & <uint64_t>0x7fffffffffffffff
                if op == 1:
                    out[i] = (am != 0) or (bm != 0)
                else:
                    out[i] = (am != 0) != (bm != 0)
                    signaling |= (
                        ((am > <uint64_t>0x7ff0000000000000)
                         & ((am & <uint64_t>0x0008000000000000) == 0))
                        | ((bm > <uint64_t>0x7ff0000000000000)
                           & ((bm & <uint64_t>0x0008000000000000) == 0))
                    )
        elif a._storage.kind == INT:
            _broadcast_integer_logical_row(<int64_t *>a._storage.data + it.ai,
                                           <int64_t *>b._storage.data + it.bi,
                                           out, it.inner, it.step_a, it.step_b, op)
        else:
            _broadcast_integer_logical_row(<unsigned char *>a._storage.data + it.ai,
                                           <unsigned char *>b._storage.data + it.bi,
                                           out, it.inner, it.step_a, it.step_b, op)
        _broadcast_rows_next(&it)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    return True


cdef object _logical_binary(object left, object right, int op,
                            object out=None, object where=True):
    cdef nvarray a = _as_array(left), b = _as_array(right)
    cdef nvarray result, mask, output
    cdef tuple shape = a._shape if a._shape == b._shape else _broadcast_shape(a._shape, b._shape)
    cdef Py_ssize_t i, ai, bi, size
    cdef Py_ssize_t inner_pos = 0
    cdef _BroadcastRows broadcast_rows
    cdef bint x, y, value, signaling = False
    cdef bint options = out is not None or where is not True
    if (not options and a._shape == b._shape and a._storage.kind == b._storage.kind
            and _is_contiguous(a) and _is_contiguous(b)):
        size = _shape_size(shape)
        result = _new_array(shape, BOOL, False)
        if size:
            if (op == 2 and a is b
                    and (a._storage.kind != FLOAT or
                         (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                          and not _contains_nan(<double *>a._storage.data + a._offset, size)))):
                memset(result._storage.data, 0, size)
            elif a._storage.kind == FLOAT:
                _logical_float_binary(
                    <double *>a._storage.data + a._offset,
                    <double *>b._storage.data + b._offset,
                    <unsigned char *>result._storage.data, size, op,
                )
            elif a._storage.kind == INT:
                _logical_integer_binary(
                    <int64_t *>a._storage.data + a._offset,
                    <int64_t *>b._storage.data + b._offset,
                    <unsigned char *>result._storage.data, size, op,
                )
            else:
                _logical_integer_binary(
                    <unsigned char *>a._storage.data + a._offset,
                    <unsigned char *>b._storage.data + b._offset,
                    <unsigned char *>result._storage.data, size, op,
                )
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    result, mask, output = _elementwise_options(shape, BOOL, out, where)
    size = _shape_size(result._shape)
    if not options and _broadcast_logical_native(a, b, result, size, op):
        return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))
    if not options:
        _broadcast_rows_init(&broadcast_rows, a, b, result, size)
    for i in range(size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        if not options:
            ai = broadcast_rows.ai + inner_pos * broadcast_rows.step_a
            bi = broadcast_rows.bi + inner_pos * broadcast_rows.step_b
            inner_pos += 1
            if inner_pos == broadcast_rows.inner:
                inner_pos = 0
                _broadcast_rows_next(&broadcast_rows)
        else:
            ai = _fast_broadcast_offset(a, result, i)
            bi = _fast_broadcast_offset(b, result, i)
        x = _logical_value(a, ai)
        y = _logical_value(b, bi)
        if op == 2:
            signaling = signaling or _is_signaling_nan(a, ai) or _is_signaling_nan(b, bi)
        if op == 0:
            value = x and y
        elif op == 1:
            value = x or y
        else:
            value = x != y
        _write_int(result._storage, i, value)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    if out is not None or where is not True:
        return _elementwise_output(result, mask, output)
    return _scalar_result(result, _is_scalar_input(left) and _is_scalar_input(right))


def logical_and(left, right, out=None, *, where=True):
    cdef object fast
    if out is None and where is True:
        if not (isinstance(left, nvarray) and isinstance(right, nvarray)):
            fast = _logical_scalar(left, right, 0)
            if fast is not None:
                return fast
        return _math_binary(left, right, 4)
    return _logical_binary(left, right, 0, out, where)


def logical_or(left, right, out=None, *, where=True):
    cdef object fast
    if (out is None and where is True
            and not (isinstance(left, nvarray) and isinstance(right, nvarray))):
        fast = _logical_scalar(left, right, 1)
        if fast is not None:
            return fast
    return _logical_binary(left, right, 1, out, where)


def logical_xor(left, right, out=None, *, where=True):
    cdef object fast
    if (out is None and where is True
            and not (isinstance(left, nvarray) and isinstance(right, nvarray))):
        fast = _logical_scalar(left, right, 2)
        if fast is not None:
            return fast
    return _logical_binary(left, right, 2, out, where)


def logical_not(value, out=None, *, where=True):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, mask, output
    cdef Py_ssize_t i, offset, size, inner, row, step
    cdef bint signaling = False
    if out is None and where is True and _is_contiguous(a):
        size = _shape_size(a._shape)
        result = _new_array(a._shape, BOOL, False)
        if size:
            if a._storage.kind == FLOAT:
                _logical_float_not(
                    <double *>a._storage.data + a._offset,
                    <unsigned char *>result._storage.data, size,
                )
            elif a._storage.kind == INT:
                _logical_integer_not(
                    <int64_t *>a._storage.data + a._offset,
                    <unsigned char *>result._storage.data, size,
                )
            else:
                _logical_integer_not(
                    <unsigned char *>a._storage.data + a._offset,
                    <unsigned char *>result._storage.data, size,
                )
        return _scalar_result(result, _is_scalar_input(value))
    if out is None and where is True:
        size = _shape_size(a._shape)
        result = _new_array(a._shape, BOOL, False)
        if size:
            inner = a._dims[a._ndim - 1]
            step = a._steps[a._ndim - 1]
            for row in range(size // inner):
                offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
                if a._storage.kind == FLOAT:
                    signaling |= _strided_logical_float_not(
                        <double *>a._storage.data + offset,
                        <unsigned char *>result._storage.data + row * inner, inner, step)
                elif a._storage.kind == INT:
                    _strided_logical_integer_not(
                        <int64_t *>a._storage.data + offset,
                        <unsigned char *>result._storage.data + row * inner, inner, step)
                else:
                    _strided_logical_integer_not(
                        <unsigned char *>a._storage.data + offset,
                        <unsigned char *>result._storage.data + row * inner, inner, step)
        if signaling and feraiseexcept(FE_INVALID) != 0:
            raise RuntimeError("could not raise floating-point invalid exception")
        return _scalar_result(result, _is_scalar_input(value))
    result, mask, output = _elementwise_options(a._shape, BOOL, out, where)
    size = _shape_size(result._shape)
    for i in range(size):
        if mask is not None and not _read_int(mask._storage, _fast_broadcast_offset(mask, result, i)):
            continue
        offset = _fast_broadcast_offset(a, result, i)
        _write_int(result._storage, i, not _logical_value(a, offset))
        signaling = signaling or _is_signaling_nan(a, offset)
    if signaling and feraiseexcept(FE_INVALID) != 0:
        raise RuntimeError("could not raise floating-point invalid exception")
    if out is not None or where is not True:
        return _elementwise_output(result, mask, output)
    return _scalar_result(result, _is_scalar_input(value))


def add(left, right, out=None, *, where=True): return _binary(left, right, 0, out, where)
def subtract(left, right, out=None, *, where=True): return _binary(left, right, 1, out, where)
def multiply(left, right, out=None, *, where=True): return _binary(left, right, 2, out, where)
def floor_divide(left, right, out=None, *, where=True): return _binary(left, right, 14, out, where)
def remainder(left, right, out=None, *, where=True): return _binary(left, right, 4, out, where)
mod = remainder
def power(left, right, out=None, *, where=True): return _binary(left, right, 5, out, where)
pow = power
def bitwise_and(left, right, out=None, *, where=True): return _binary(left, right, 6, out, where)
def bitwise_or(left, right, out=None, *, where=True): return _binary(left, right, 7, out, where)
def bitwise_xor(left, right, out=None, *, where=True): return _binary(left, right, 15, out, where)
def left_shift(left, right, out=None, *, where=True): return _binary(left, right, 16, out, where)
def right_shift(left, right, out=None, *, where=True): return _binary(left, right, 17, out, where)
def less(left, right, out=None, *, where=True): return _binary(left, right, 8, out, where)
def less_equal(left, right, out=None, *, where=True): return _binary(left, right, 9, out, where)
def equal(left, right, out=None, *, where=True): return _binary(left, right, 10, out, where)
def not_equal(left, right, out=None, *, where=True): return _binary(left, right, 11, out, where)
def greater(left, right, out=None, *, where=True): return _binary(left, right, 12, out, where)
def greater_equal(left, right, out=None, *, where=True): return _binary(left, right, 13, out, where)


def divmod(left, right, out=None, *, where=True):
    return _divmod(left, right, out, where)


def where(condition, x, y):
    cdef nvarray c, a, b, result, selected
    cdef tuple shape
    cdef int kind
    cdef Py_ssize_t i, offset, size, astep, bstep, cstep, row, start
    cdef double scalar
    cdef bint row_broadcast, column_broadcast
    cdef _BroadcastRows values, conditions
    if isinstance(condition, nvarray) and isinstance(x, nvarray) and type(y) is float:
        c, a = condition, x
        if (c._storage.kind == BOOL and a._storage.kind == FLOAT
                and c._shape == a._shape):
            result = _new_array(a._shape, FLOAT, False)
            size = _shape_size(a._shape)
            if size:
                scalar = PyFloat_AS_DOUBLE(y)
                if _is_contiguous(c) and _is_contiguous(a):
                    _where_matching(<double *>a._storage.data + a._offset, &scalar,
                                    <unsigned char *>c._storage.data + c._offset,
                                    <double *>result._storage.data, size, 1, 0, 1)
                else:
                    _broadcast_rows_init(&values, a, c, result, size)
                    for row in range(values.rows):
                        _where_matching(<double *>a._storage.data + values.ai, &scalar,
                                        <unsigned char *>c._storage.data + values.bi,
                                        <double *>result._storage.data + row * values.inner,
                                        values.inner, values.step_a, 0, values.step_b)
                        _broadcast_rows_next(&values)
            return result
    if isinstance(condition, nvarray) and isinstance(x, nvarray) and isinstance(y, nvarray):
        c, a, b = condition, x, y
        if (c._storage.kind == BOOL and a._storage.kind == b._storage.kind
                and a._ndim == 2 and c._shape == a._shape
                and _is_contiguous(c) and _is_contiguous(a) and _is_contiguous(b)):
            row_broadcast = b._ndim == 1 and b._dims[0] == a._dims[1]
            column_broadcast = (b._ndim == 2 and b._dims[0] == a._dims[0]
                                and b._dims[1] == 1)
            if row_broadcast or column_broadcast:
                size = _shape_size(a._shape)
                result = _new_array(a._shape, a._storage.kind, False)
                if size:
                    bstep = 1 if row_broadcast else 0
                    offset = 0 if row_broadcast else 1
                    if a._storage.kind == FLOAT:
                        _where_matching_2d(<double *>a._storage.data + a._offset,
                                           <double *>b._storage.data + b._offset,
                                           <unsigned char *>c._storage.data + c._offset,
                                           <double *>result._storage.data,
                                           a._dims[0], a._dims[1], offset, bstep)
                    elif a._storage.kind == INT:
                        _where_matching_2d(<int64_t *>a._storage.data + a._offset,
                                           <int64_t *>b._storage.data + b._offset,
                                           <unsigned char *>c._storage.data + c._offset,
                                           <int64_t *>result._storage.data,
                                           a._dims[0], a._dims[1], offset, bstep)
                    else:
                        _where_matching_2d(<unsigned char *>a._storage.data + a._offset,
                                           <unsigned char *>b._storage.data + b._offset,
                                           <unsigned char *>c._storage.data + c._offset,
                                           <unsigned char *>result._storage.data,
                                           a._dims[0], a._dims[1], offset, bstep)
                return result
    c = _as_array(condition)
    a = _as_array(x)
    b = _as_array(y)
    shape = _broadcast_shape(_broadcast_shape(c._shape, a._shape), b._shape)
    kind = FLOAT if a._storage.kind == FLOAT or b._storage.kind == FLOAT else (
        BOOL if a._storage.kind == BOOL and b._storage.kind == BOOL else INT)
    result = _new_array(shape, kind, False)
    if (c._storage.kind == BOOL and a._storage.kind == b._storage.kind
            and (c._shape == shape or _shape_size(c._shape) == 1)
            and (a._shape == shape or _shape_size(a._shape) == 1)
            and (b._shape == shape or _shape_size(b._shape) == 1)
            and _is_contiguous(c) and _is_contiguous(a) and _is_contiguous(b)):
        size = _shape_size(shape)
        astep = 1 if a._shape == shape else 0
        bstep = 1 if b._shape == shape else 0
        cstep = 1 if c._shape == shape else 0
        if size:
            if kind == FLOAT:
                _where_matching(<double *>a._storage.data + a._offset,
                                <double *>b._storage.data + b._offset,
                                <unsigned char *>c._storage.data + c._offset,
                                <double *>result._storage.data,
                                size, astep, bstep, cstep)
            elif kind == INT:
                _where_matching(<int64_t *>a._storage.data + a._offset,
                                <int64_t *>b._storage.data + b._offset,
                                <unsigned char *>c._storage.data + c._offset,
                                <int64_t *>result._storage.data,
                                size, astep, bstep, cstep)
            else:
                _where_matching(<unsigned char *>a._storage.data + a._offset,
                                <unsigned char *>b._storage.data + b._offset,
                                <unsigned char *>c._storage.data + c._offset,
                                <unsigned char *>result._storage.data,
                                size, astep, bstep, cstep)
        return _scalar_result(
            result, _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y)
        )
    if c._storage.kind == BOOL and a._storage.kind == b._storage.kind:
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            if kind == FLOAT:
                _where_matching(<double *>a._storage.data + values.ai,
                                <double *>b._storage.data + values.bi,
                                <unsigned char *>c._storage.data + conditions.ai,
                                <double *>result._storage.data + row * values.inner,
                                values.inner, values.step_a, values.step_b, conditions.step_a)
            elif kind == INT:
                _where_matching(<int64_t *>a._storage.data + values.ai,
                                <int64_t *>b._storage.data + values.bi,
                                <unsigned char *>c._storage.data + conditions.ai,
                                <int64_t *>result._storage.data + row * values.inner,
                                values.inner, values.step_a, values.step_b, conditions.step_a)
            else:
                _where_matching(<unsigned char *>a._storage.data + values.ai,
                                <unsigned char *>b._storage.data + values.bi,
                                <unsigned char *>c._storage.data + conditions.ai,
                                <unsigned char *>result._storage.data + row * values.inner,
                                values.inner, values.step_a, values.step_b, conditions.step_a)
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result, _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y)
        )
    if sizeof(double) == sizeof(int64_t) and a._storage.kind != b._storage.kind:
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            start = nvarray_where_mixed_64(
                <char *>a._storage.data + values.ai * _itemsize(a._storage.kind),
                <char *>b._storage.data + values.bi * _itemsize(b._storage.kind),
                <char *>c._storage.data + conditions.ai * _itemsize(c._storage.kind),
                <char *>result._storage.data + row * values.inner * sizeof(int64_t),
                values.inner, values.step_a, values.step_b, conditions.step_a,
                a._storage.kind == BOOL, b._storage.kind == BOOL, kind == FLOAT,
                a._storage.kind == FLOAT, c._storage.kind == BOOL, c._storage.kind == FLOAT)
            for i in range(start, values.inner):
                if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                    selected, offset = a, values.ai + i * values.step_a
                else:
                    selected, offset = b, values.bi + i * values.step_b
                if kind == FLOAT:
                    _write_double(result._storage, row * values.inner + i,
                                  _read_double(selected._storage, offset))
                else:
                    _write_int(result._storage, row * values.inner + i,
                               _read_int(selected._storage, offset))
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result, _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y)
        )
    if (c._storage.kind in (FLOAT, INT) and sizeof(double) == sizeof(int64_t)
            and a._storage.kind == b._storage.kind
            and a._storage.kind in (FLOAT, INT)):
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            start = nvarray_where_numeric_condition_64(
                <char *>a._storage.data + values.ai * sizeof(int64_t),
                <char *>b._storage.data + values.bi * sizeof(int64_t),
                <char *>c._storage.data + conditions.ai * sizeof(int64_t),
                <char *>result._storage.data + row * values.inner * sizeof(int64_t),
                values.inner, values.step_a, values.step_b, conditions.step_a,
                c._storage.kind == FLOAT)
            for i in range(start, values.inner):
                if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                    selected, offset = a, values.ai + i * values.step_a
                else:
                    selected, offset = b, values.bi + i * values.step_b
                if kind == FLOAT:
                    _write_double(result._storage, row * values.inner + i,
                                  _read_double(selected._storage, offset))
                else:
                    _write_int(result._storage, row * values.inner + i,
                               _read_int(selected._storage, offset))
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result, _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y)
        )
    if (c._storage.kind in (FLOAT, INT) and a._storage.kind == b._storage.kind == BOOL
            and sizeof(double) == sizeof(int64_t)):
        size = _shape_size(shape)
        _broadcast_rows_init(&values, a, b, result, size)
        _broadcast_rows_init(&conditions, c, a, result, size)
        for row in range(values.rows):
            nvarray_where_numeric_condition_bool(
                <unsigned char *>a._storage.data + values.ai,
                <unsigned char *>b._storage.data + values.bi,
                <char *>c._storage.data + conditions.ai * sizeof(int64_t),
                <unsigned char *>result._storage.data + row * values.inner,
                values.inner, values.step_a, values.step_b, conditions.step_a,
                c._storage.kind == FLOAT)
            _broadcast_rows_next(&values)
            _broadcast_rows_next(&conditions)
        return _scalar_result(
            result, _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y)
        )
    size = _shape_size(shape)
    _broadcast_rows_init(&values, a, b, result, size)
    _broadcast_rows_init(&conditions, c, a, result, size)
    for row in range(values.rows):
        for i in range(values.inner):
            if _read_double(c._storage, conditions.ai + i * conditions.step_a) != 0:
                selected = a
                offset = values.ai + i * values.step_a
            else:
                selected = b
                offset = values.bi + i * values.step_b
            if kind == FLOAT:
                _write_double(result._storage, row * values.inner + i,
                              _read_double(selected._storage, offset))
            else:
                _write_int(result._storage, row * values.inner + i,
                           _read_int(selected._storage, offset))
        _broadcast_rows_next(&values)
        _broadcast_rows_next(&conditions)
    return _scalar_result(
        result,
        _is_scalar_input(condition) and _is_scalar_input(x) and _is_scalar_input(y),
    )


cdef void _strided_clip_scalar(double *source, double *target, Py_ssize_t size,
                               Py_ssize_t step, double low, double high,
                               bint has_low, bint has_high) noexcept:
    cdef Py_ssize_t i
    cdef double x
    if has_low and has_high:
        for i in range(size):
            x = source[i * step]
            x = x if isnan(x) or x > low else low
            target[i] = x if isnan(x) or x < high else high
    elif has_low:
        for i in range(size):
            x = source[i * step]
            target[i] = x if isnan(x) or x > low else low
    else:
        for i in range(size):
            x = source[i * step]
            target[i] = x if isnan(x) or x < high else high


cdef void _strided_clip_integer(_bitwise_type *source, _bitwise_result_type *target,
                                Py_ssize_t size, Py_ssize_t step,
                                int64_t low, int64_t high,
                                bint has_low, bint has_high) noexcept:
    cdef Py_ssize_t i
    cdef int64_t x
    if has_low and has_high:
        for i in range(size):
            x = source[i * step]
            x = x if x > low else low
            target[i] = x if x < high else high
    elif has_low:
        for i in range(size):
            x = source[i * step]
            target[i] = x if x > low else low
    else:
        for i in range(size):
            x = source[i * step]
            target[i] = x if x < high else high


cdef void _strided_clip_float_bounds(double *source, double *lower, double *upper,
                                     double *target, Py_ssize_t size,
                                     Py_ssize_t astep, Py_ssize_t lstep,
                                     Py_ssize_t ustep) noexcept:
    cdef Py_ssize_t i
    cdef double x, y
    if lower != NULL and upper != NULL:
        for i in range(size):
            x = source[i * astep]
            y = lower[i * lstep]
            x = x if isnan(x) or x > y else y
            y = upper[i * ustep]
            target[i] = x if isnan(x) or x < y else y
    elif lower != NULL:
        for i in range(size):
            x = source[i * astep]
            y = lower[i * lstep]
            target[i] = x if isnan(x) or x > y else y
    else:
        for i in range(size):
            x = source[i * astep]
            y = upper[i * ustep]
            target[i] = x if isnan(x) or x < y else y


def clip(value, minimum_value, maximum_value):
    cdef nvarray a, lower = None, upper = None, result
    cdef tuple shape
    cdef int middle_kind, kind, lower_kind = BOOL, upper_kind = BOOL
    cdef Py_ssize_t i, size, inner, row, offset, step
    cdef double x = 0.0, y, low = 0.0, high = 0.0
    cdef int64_t low_int = 0, high_int = 0
    cdef bint lower_scalar = False, upper_scalar = False
    cdef bint scalar_output
    cdef volatile bint input_nan  # Keep NaNs out of speculative vector comparisons.
    cdef double *source
    cdef double *target
    cdef double *lower_data
    cdef double *upper_data
    cdef Py_ssize_t lower_step, upper_step
    cdef int64_t ix = 0, iy
    cdef _BroadcastRows lower_rows, upper_rows
    cdef nvarray lower_source, upper_source
    cdef uint64_t bits, low_bits, safe_bits, result_bits, nan_bit, nan_mask, signaling = 0
    if minimum_value is None and maximum_value is None:
        raise ValueError("at least one clip bound is required")
    scalar_output = (
        _is_scalar_input(value)
        and (minimum_value is None or _is_scalar_input(minimum_value))
        and (maximum_value is None or _is_scalar_input(maximum_value))
    )
    a = _as_array(value)
    shape = a._shape
    middle_kind = a._storage.kind
    if minimum_value is not None:
        if type(minimum_value) is float:
            lower_scalar = True
            lower_kind = FLOAT
            low = PyFloat_AsDouble(minimum_value)
        elif type(minimum_value) is int:
            lower_scalar = True
            lower_kind = INT
            low_int = PyLong_AsLongLong(minimum_value)
        elif type(minimum_value) is bool:
            lower_scalar = True
            low_int = minimum_value is True
        else:
            lower = _as_array(minimum_value)
            lower_kind = lower._storage.kind
            shape = _broadcast_shape(shape, lower._shape)
        if middle_kind == FLOAT or lower_kind == FLOAT:
            middle_kind = FLOAT
        elif middle_kind != BOOL or lower_kind != BOOL:
            middle_kind = INT
    kind = middle_kind
    if maximum_value is not None:
        if type(maximum_value) is float:
            upper_scalar = True
            upper_kind = FLOAT
            high = PyFloat_AsDouble(maximum_value)
        elif type(maximum_value) is int:
            upper_scalar = True
            upper_kind = INT
            high_int = PyLong_AsLongLong(maximum_value)
        elif type(maximum_value) is bool:
            upper_scalar = True
            high_int = maximum_value is True
        else:
            upper = _as_array(maximum_value)
            upper_kind = upper._storage.kind
            shape = _broadcast_shape(shape, upper._shape)
        if kind == FLOAT or upper_kind == FLOAT:
            kind = FLOAT
        elif kind != BOOL or upper_kind != BOOL:
            kind = INT
    result = _new_array(shape, kind, False)
    size = _shape_size(shape)
    if not size:
        return _scalar_result(result, scalar_output)
    if (a._storage.kind == FLOAT and _is_contiguous(a)
            and (minimum_value is None or lower_scalar or _shape_size(lower._shape) == 1)
            and (maximum_value is None or upper_scalar or _shape_size(upper._shape) == 1)):
        source = <double *>a._storage.data + a._offset
        target = <double *>result._storage.data
        if minimum_value is not None:
            if not lower_scalar:
                low = _read_double(lower._storage, lower._offset)
            elif lower_kind != FLOAT:
                low = <double>low_int
        if maximum_value is not None:
            if not upper_scalar:
                high = _read_double(upper._storage, upper._offset)
            elif upper_kind != FLOAT:
                high = <double>high_int
        if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and minimum_value is not None and maximum_value is not None
                and not isnan(low) and not isnan(high)):
            # Mask NaNs before comparisons and restore their original bits afterward.
            memcpy(&low_bits, &low, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & (
                    (bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = low if y <= low else y
                y = high if y >= high else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
            # Signaling NaNs raise invalid after the loop, rather than at the element.
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
        elif (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and minimum_value is not None and maximum_value is None and not isnan(low)):
            memcpy(&low_bits, &low, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & (
                    (bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = low if y <= low else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
        elif (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
                and minimum_value is None and maximum_value is not None and not isnan(high)):
            memcpy(&low_bits, &high, sizeof(low_bits))
            for i in range(size):
                memcpy(&bits, source + i, sizeof(bits))
                nan_bit = <uint64_t>(
                    (bits & <uint64_t>0x7fffffffffffffff) > <uint64_t>0x7ff0000000000000)
                nan_mask = <uint64_t>0 - nan_bit
                signaling |= nan_bit & (
                    (bits & <uint64_t>0x0008000000000000) == 0)
                safe_bits = (bits & ~nan_mask) | (low_bits & nan_mask)
                memcpy(&y, &safe_bits, sizeof(y))
                y = high if y >= high else y
                memcpy(&result_bits, &y, sizeof(result_bits))
                result_bits = (result_bits & ~nan_mask) | (bits & nan_mask)
                memcpy(target + i, &result_bits, sizeof(result_bits))
            if signaling and feraiseexcept(FE_INVALID) != 0:
                raise RuntimeError("could not raise floating-point invalid exception")
        elif minimum_value is not None and maximum_value is not None and not isnan(low) and not isnan(high):
            for i in range(size):
                x = source[i]
                input_nan = isnan(x)
                y = low if input_nan else x
                y = low if y <= low else y
                y = high if y >= high else y
                target[i] = x if input_nan else y
        elif minimum_value is not None and maximum_value is not None:
            for i in range(size):
                x = source[i]
                input_nan = isnan(x)
                x = x if input_nan or x > low else low
                input_nan = isnan(x)
                target[i] = x if input_nan or x < high else high
        elif minimum_value is not None:
            for i in range(size):
                x = source[i]
                input_nan = isnan(x)
                target[i] = x if input_nan or x > low else low
        else:
            for i in range(size):
                x = source[i]
                input_nan = isnan(x)
                target[i] = x if input_nan or x < high else high
        return _scalar_result(result, scalar_output)
    if (a._storage.kind == FLOAT
            and (minimum_value is None or lower_scalar)
            and (maximum_value is None or upper_scalar)):
        if minimum_value is not None and lower_kind != FLOAT:
            low = <double>low_int
        if maximum_value is not None and upper_kind != FLOAT:
            high = <double>high_int
        inner = a._dims[a._ndim - 1]
        step = a._steps[a._ndim - 1]
        target = <double *>result._storage.data
        for row in range(size // inner):
            offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
            _strided_clip_scalar(<double *>a._storage.data + offset, target + row * inner,
                                 inner, step, low, high, minimum_value is not None,
                                 maximum_value is not None)
        return _scalar_result(result, scalar_output)
    if (a._storage.kind != FLOAT and kind != FLOAT
            and (minimum_value is None or lower_scalar)
            and (maximum_value is None or upper_scalar)):
        inner = a._dims[a._ndim - 1]
        step = a._steps[a._ndim - 1]
        for row in range(size // inner):
            offset = a._offset if a._ndim == 1 else a._linear_offset(row * inner)
            if a._storage.kind == INT:
                _strided_clip_integer(<int64_t *>a._storage.data + offset,
                                      <int64_t *>result._storage.data + row * inner,
                                      inner, step, low_int, high_int,
                                      minimum_value is not None, maximum_value is not None)
            elif kind == INT:
                _strided_clip_integer(<unsigned char *>a._storage.data + offset,
                                      <int64_t *>result._storage.data + row * inner,
                                      inner, step, low_int, high_int,
                                      minimum_value is not None, maximum_value is not None)
            else:
                _strided_clip_integer(<unsigned char *>a._storage.data + offset,
                                      <unsigned char *>result._storage.data + row * inner,
                                      inner, step, low_int, high_int,
                                      minimum_value is not None, maximum_value is not None)
        return _scalar_result(result, scalar_output)
    if a._storage.kind == FLOAT:
        lower_source = lower if lower is not None else a
        upper_source = upper if upper is not None else a
        _broadcast_rows_init(&lower_rows, a, lower_source, result, size)
        _broadcast_rows_init(&upper_rows, a, upper_source, result, size)
        target = <double *>result._storage.data
        if ((lower is None or lower._storage.kind == FLOAT)
                and (upper is None or upper._storage.kind == FLOAT)):
            if minimum_value is not None and lower_scalar and lower_kind != FLOAT:
                low = <double>low_int
            if maximum_value is not None and upper_scalar and upper_kind != FLOAT:
                high = <double>high_int
            for row in range(lower_rows.rows):
                source = <double *>a._storage.data + lower_rows.ai
                lower_data = NULL
                upper_data = NULL
                lower_step = upper_step = 0
                if minimum_value is not None:
                    if lower_scalar:
                        lower_data = &low
                    else:
                        lower_data = <double *>lower._storage.data + lower_rows.bi
                        lower_step = lower_rows.step_b
                if maximum_value is not None:
                    if upper_scalar:
                        upper_data = &high
                    else:
                        upper_data = <double *>upper._storage.data + upper_rows.bi
                        upper_step = upper_rows.step_b
                _strided_clip_float_bounds(source, lower_data, upper_data,
                                           target + row * lower_rows.inner, lower_rows.inner,
                                           lower_rows.step_a, lower_step, upper_step)
                _broadcast_rows_next(&lower_rows)
                _broadcast_rows_next(&upper_rows)
            return _scalar_result(result, scalar_output)
        for row in range(lower_rows.rows):
            source = <double *>a._storage.data + lower_rows.ai
            for i in range(lower_rows.inner):
                x = source[i * lower_rows.step_a]
                if minimum_value is not None:
                    if lower_scalar:
                        y = low if lower_kind == FLOAT else <double>low_int
                    else:
                        y = _read_double(lower._storage, lower_rows.bi + i * lower_rows.step_b)
                    x = x if isnan(x) or x > y else y
                if maximum_value is not None:
                    if upper_scalar:
                        y = high if upper_kind == FLOAT else <double>high_int
                    else:
                        y = _read_double(upper._storage, upper_rows.bi + i * upper_rows.step_b)
                    x = x if isnan(x) or x < y else y
                target[row * lower_rows.inner + i] = x
            _broadcast_rows_next(&lower_rows)
            _broadcast_rows_next(&upper_rows)
        return _scalar_result(result, scalar_output)
    for i in range(size):
        if a._storage.kind == FLOAT:
            x = _read_double(a._storage, _fast_broadcast_offset(a, result, i))
        else:
            ix = _read_int(a._storage, _fast_broadcast_offset(a, result, i))
        if minimum_value is not None:
            if middle_kind == FLOAT:
                if a._storage.kind != FLOAT:
                    x = <double>ix
                if lower_scalar:
                    y = low if lower_kind == FLOAT else <double>low_int
                else:
                    y = _read_double(lower._storage, _fast_broadcast_offset(lower, result, i))
                x = x if isnan(x) or x > y else y
            else:
                if lower_scalar:
                    iy = low_int
                else:
                    iy = _read_int(lower._storage, _fast_broadcast_offset(lower, result, i))
                ix = ix if ix > iy else iy
        if maximum_value is not None:
            if kind == FLOAT:
                if middle_kind != FLOAT:
                    x = <double>ix
                if upper_scalar:
                    y = high if upper_kind == FLOAT else <double>high_int
                else:
                    y = _read_double(upper._storage, _fast_broadcast_offset(upper, result, i))
                x = x if isnan(x) or x < y else y
            else:
                if upper_scalar:
                    iy = high_int
                else:
                    iy = _read_int(upper._storage, _fast_broadcast_offset(upper, result, i))
                ix = ix if ix < iy else iy
        if kind == FLOAT:
            _write_double(result._storage, i, x)
        else:
            _write_int(result._storage, i, ix)
    return result


@cython.cdivision(True)
cdef inline double _divide_with_zero(double x, double y, bint *divide_by_zero,
                                     bint *invalid) noexcept:
    if y == 0:
        if isnan(x):
            return x
        if x == 0:
            invalid[0] = True
            return NAN
        if x != INFINITY and x != -INFINITY:
            divide_by_zero[0] = True
        return copysign(INFINITY, x) * copysign(1.0, y)
    return x / y


@cython.cdivision(True)
cdef void _divide_contiguous_with_zeros(double *left, double *right, double *out,
                                        Py_ssize_t size, Py_ssize_t left_step,
                                        Py_ssize_t right_step, bint *divide_by_zero,
                                        bint *invalid) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(left, right, out, size, left_step, right_step)
    for i in range(i, size):
        out[i] = _divide_with_zero(left[i * left_step], right[i * right_step],
                                   divide_by_zero, invalid)


cdef void _divide_strided_with_zeros(double *left, double *right, double *out,
                                     Py_ssize_t size, Py_ssize_t left_step,
                                     Py_ssize_t right_step, bint *divide_by_zero,
                                     bint *invalid) noexcept:
    cdef Py_ssize_t i = 0
    if size >= 32:
        i = nvarray_divide_with_zeros_neon(left, right, out, size, left_step, right_step)
    if i == 0 and _nonzero_strided_divisors(right, size, right_step):
        _broadcast_float_row(left, right, out, size, left_step, right_step, 3)
        return
    for i in range(i, size):
        out[i] = _divide_with_zero(left[i * left_step], right[i * right_step],
                                   divide_by_zero, invalid)


cdef bint _contiguous_storage_overlaps(nvarray a, Py_ssize_t a_size,
                                       nvarray b, Py_ssize_t b_size) noexcept:
    cdef uintptr_t a_start = <uintptr_t>(<char *>a._storage.data + a._offset * _itemsize(a._storage.kind))
    cdef uintptr_t b_start = <uintptr_t>(<char *>b._storage.data + b._offset * _itemsize(b._storage.kind))
    cdef uintptr_t a_width = <uintptr_t>a_size * _itemsize(a._storage.kind)
    cdef uintptr_t b_width = <uintptr_t>b_size * _itemsize(b._storage.kind)
    return a_start < b_start + b_width and b_start < a_start + a_width


cdef bint _strided_storage_overlaps_output(nvarray source, nvarray output,
                                            Py_ssize_t output_size) noexcept:
    cdef Py_ssize_t axis, span, low = source._offset, high = source._offset
    cdef Py_ssize_t output_low = output._offset, output_high = output._offset
    cdef Py_ssize_t source_itemsize = _itemsize(source._storage.kind)
    cdef Py_ssize_t output_itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t low_address, high_address
    cdef uintptr_t output_start, output_end
    if output_size == 0:
        return False
    for axis in range(source._ndim):
        if source._dims[axis] == 0:
            return False
        span = (source._dims[axis] - 1) * source._steps[axis]
        if span < 0:
            low += span
        else:
            high += span
    for axis in range(output._ndim):
        span = (output._dims[axis] - 1) * output._steps[axis]
        if span < 0:
            output_low += span
        else:
            output_high += span
    low_address = <uintptr_t>(<char *>source._storage.data + low * source_itemsize)
    high_address = <uintptr_t>(<char *>source._storage.data + high * source_itemsize)
    output_start = <uintptr_t>(<char *>output._storage.data + output_low * output_itemsize)
    output_end = <uintptr_t>(<char *>output._storage.data + output_high * output_itemsize) + output_itemsize
    return low_address < output_end and high_address + source_itemsize > output_start


cdef bint _strided_output_safe(nvarray source, nvarray output, Py_ssize_t size) noexcept:
    cdef Py_ssize_t axis
    cdef uintptr_t source_start, output_start
    if (not source._storage.has_buffer and not output._storage.has_buffer
            and source._storage is not output._storage):
        return True
    if (source._storage.kind == output._storage.kind and source._shape == output._shape):
        source_start = <uintptr_t>(<char *>source._storage.data
                                   + source._offset * _itemsize(source._storage.kind))
        output_start = <uintptr_t>(<char *>output._storage.data
                                   + output._offset * _itemsize(output._storage.kind))
        if source_start == output_start:
            for axis in range(source._ndim):
                if source._steps[axis] != output._steps[axis]:
                    break
            else:
                return True
    return not _strided_storage_overlaps_output(source, output, size)


cdef bint _output_needs_temporary(nvarray output, nvarray left, nvarray right,
                                    Py_ssize_t size, bint contiguous) noexcept:
    cdef Py_ssize_t itemsize = _itemsize(output._storage.kind)
    cdef uintptr_t left_start = <uintptr_t>(<char *>left._storage.data + left._offset * itemsize)
    cdef uintptr_t right_start = 0
    cdef uintptr_t output_start = <uintptr_t>(<char *>output._storage.data + output._offset * itemsize)
    cdef uintptr_t width = <uintptr_t>size * itemsize
    cdef uintptr_t address, low_address, high_address
    cdef Py_ssize_t i, low = output._offset, high = output._offset, span
    if right is not None:
        right_start = <uintptr_t>(<char *>right._storage.data + right._offset * itemsize)
    if contiguous:
        if size == 1:
            for i in range(output._ndim):
                if ((output_start == left_start and output._steps[i] != left._steps[i])
                        or (right is not None and output_start == right_start
                            and output._steps[i] != right._steps[i])):
                    return True
        return ((output_start > left_start and output_start - left_start < width)
                or (right is not None and output_start > right_start
                    and output_start - right_start < width))
    for i in range(output._ndim):
        span = (output._dims[i] - 1) * output._steps[i]
        if span < 0:
            low += span
        else:
            high += span
    low_address = <uintptr_t>(<char *>output._storage.data + low * itemsize)
    high_address = <uintptr_t>(<char *>output._storage.data + high * itemsize)
    if ((high_address < left_start or low_address >= left_start + width)
            and (right is None or high_address < right_start or low_address >= right_start + width)):
        return False
    for i in range(size):
        address = <uintptr_t>(<char *>output._storage.data + output._linear_offset(i) * itemsize)
        if ((address >= left_start and address - left_start < width)
                or (right is not None and address >= right_start and address - right_start < width)):
            return True
    return False


def divide(left, right, out=None, *, where=True):
    cdef nvarray fast_a = None, fast_b = None, fast_out, fast_result, fast_mask
    cdef Py_ssize_t fast_size, fast_step, fast_left_step, fast_right_step
    cdef double fast_scalar = 0.0
    cdef double *fast_data
    cdef double *fast_left
    cdef double *fast_right
    cdef double *fast_result_data
    cdef int64_t *fast_int_left
    cdef int64_t *fast_int_right
    cdef bint fast_reverse = False, fast_valid_divisors
    cdef bint fast_divide_by_zero = False, fast_invalid = False
    cdef bint fast_contiguous, fast_temporary
    cdef Py_ssize_t fast_i, fast_row
    cdef _BroadcastRows fast_rows, fast_mask_rows
    cdef fexcept_t saved_errors
    if out is None and where is True:
        return _binary(left, right, 3)
    if isinstance(where, nvarray) and isinstance(out, nvarray):
        fast_mask, fast_out = where, out
        if isinstance(left, nvarray) and isinstance(right, nvarray):
            fast_a, fast_b = left, right
            fast_left_step = fast_right_step = 1
        elif isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
            fast_left_step, fast_right_step = 1, 0
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_left_step, fast_right_step = 0, 1
        if (fast_a is not None and fast_a._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                and fast_mask._storage.kind == BOOL
                and fast_a._shape == fast_mask._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_mask)
                and _is_contiguous(fast_out)
                and (fast_b is None or (fast_b._storage.kind == FLOAT
                     and fast_b._shape == fast_out._shape and _is_contiguous(fast_b)))):
            fast_size = _shape_size(fast_out._shape)
            if fast_size == 0:
                return fast_out
            if (not _contiguous_storage_overlaps(fast_out, fast_size, fast_a, fast_size)
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_mask, fast_size)
                    and (fast_b is None
                         or not _contiguous_storage_overlaps(fast_out, fast_size, fast_b, fast_size))):
                if fast_b is not None:
                    fast_left = <double *>fast_a._storage.data + fast_a._offset
                    fast_right = <double *>fast_b._storage.data + fast_b._offset
                elif fast_left_step:
                    fast_left = <double *>fast_a._storage.data + fast_a._offset
                    fast_right = &fast_scalar
                else:
                    fast_left = &fast_scalar
                    fast_right = <double *>fast_a._storage.data + fast_a._offset
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_i in range(fast_size):
                    if (<unsigned char *>fast_mask._storage.data)[fast_mask._offset + fast_i]:
                        fast_result_data[fast_i] = _divide_with_zero(
                            fast_left[fast_i * fast_left_step], fast_right[fast_i * fast_right_step],
                            &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (isinstance(left, nvarray) and isinstance(right, nvarray)):
            fast_a, fast_b = left, right
            if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                    and not fast_out._storage.readonly and fast_mask._storage.kind == BOOL
                    and _is_contiguous(fast_out) and _broadcasts_to(fast_mask, fast_out)
                    and _broadcasts_to(fast_a, fast_out)
                    and _broadcasts_to(fast_b, fast_out)
                    and not fast_out._storage.has_buffer and not fast_a._storage.has_buffer
                    and not fast_b._storage.has_buffer and not fast_mask._storage.has_buffer
                    and fast_out._storage is not fast_a._storage
                    and fast_out._storage is not fast_b._storage
                    and fast_out._storage is not fast_mask._storage):
                fast_size = _shape_size(fast_out._shape)
                if fast_size == 0:
                    return fast_out
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                _broadcast_rows_init(&fast_mask_rows, fast_mask, fast_mask, fast_out, fast_size)
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    fast_left = <double *>fast_a._storage.data + fast_rows.ai
                    fast_right = <double *>fast_b._storage.data + fast_rows.bi
                    for fast_i in range(fast_rows.inner):
                        if (<unsigned char *>fast_mask._storage.data)[
                                fast_mask_rows.ai + fast_i * fast_mask_rows.step_a]:
                            fast_result_data[fast_row * fast_rows.inner + fast_i] = _divide_with_zero(
                                fast_left[fast_i * fast_rows.step_a],
                                fast_right[fast_i * fast_rows.step_b],
                                &fast_divide_by_zero, &fast_invalid)
                    _broadcast_rows_next(&fast_rows)
                    _broadcast_rows_next(&fast_mask_rows)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
    if (isinstance(where, nvarray) and (out is None or isinstance(out, nvarray))
            and isinstance(left, nvarray) and isinstance(right, nvarray)):
        fast_a, fast_b, fast_mask = left, right, where
        if (fast_a._storage.kind == fast_b._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape and fast_a._ndim >= 1
                and fast_mask._storage.kind == BOOL and fast_mask._ndim >= 1
                and _broadcasts_to(fast_mask, fast_a)):
            fast_out = _new_array(fast_a._shape, FLOAT) if out is None else out
            if (fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                    and fast_out._shape == fast_a._shape):
                fast_size = _shape_size(fast_a._shape)
                if (_strided_output_safe(fast_a, fast_out, fast_size)
                        and _strided_output_safe(fast_b, fast_out, fast_size)
                        and _strided_output_safe(fast_mask, fast_out, fast_size)):
                    if fast_size:
                        _begin_float_errors(&saved_errors)
                        _masked_float_output(
                            fast_a, fast_b, fast_mask, fast_out, fast_size, 0.0, 3,
                            False, &fast_divide_by_zero, &fast_invalid)
                        _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
    if isinstance(where, nvarray) and (out is None or isinstance(out, nvarray)):
        fast_mask = where
        fast_a = None
        if isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
            fast_reverse = False
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_reverse = True
        if (fast_a is not None and fast_a._storage.kind == FLOAT and fast_a._ndim >= 1
                and fast_mask._storage.kind == BOOL and fast_mask._ndim >= 1
                and _broadcasts_to(fast_mask, fast_a)):
            fast_out = _new_array(fast_a._shape, FLOAT) if out is None else out
            if (fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                    and fast_out._shape == fast_a._shape):
                fast_size = _shape_size(fast_a._shape)
                if (_strided_output_safe(fast_a, fast_out, fast_size)
                        and _strided_output_safe(fast_mask, fast_out, fast_size)):
                    if fast_size:
                        _begin_float_errors(&saved_errors)
                        _masked_float_output(
                            fast_a, None, fast_mask, fast_out, fast_size, fast_scalar, 3,
                            fast_reverse, &fast_divide_by_zero, &fast_invalid)
                        _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
    if where is True and isinstance(out, nvarray):
        fast_out = out
        if isinstance(left, nvarray) and type(right) is float:
            fast_a, fast_scalar = left, PyFloat_AS_DOUBLE(right)
        elif type(left) is float and isinstance(right, nvarray):
            fast_a, fast_scalar = right, PyFloat_AS_DOUBLE(left)
            fast_reverse = True
        if (fast_a is not None and fast_a._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim >= 1 and fast_out._shape == fast_a._shape
                and not _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_output(
                    fast_a, fast_out, fast_size, fast_scalar, 3, fast_reverse,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a is not None and fast_a._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim > 1 and not _is_contiguous(fast_a)
                and fast_out._shape == fast_a._shape and _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size and _strided_output_safe(fast_a, fast_out, fast_size):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_scalar_rows(
                    fast_a, fast_result_data, fast_size, fast_scalar, 3, fast_reverse,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a is not None and fast_a._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT and fast_out._shape == fast_a._shape
                and (fast_a._ndim == 1 or _is_contiguous(fast_a))
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size:
                fast_step = fast_a._steps[0] if fast_a._ndim == 1 else 1
                fast_data = <double *>fast_a._storage.data + fast_a._offset
                if _is_contiguous(fast_a) and _is_contiguous(fast_out):
                    fast_out._require_writable()
                    fast_temporary = _output_needs_temporary(fast_out, fast_a, None, fast_size, True)
                    if fast_temporary:
                        fast_result = _new_array(fast_a._shape, FLOAT, False)
                        fast_result_data = <double *>fast_result._storage.data
                    else:
                        fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                    _begin_float_errors(&saved_errors)
                    if not fast_reverse and _float_magnitude_bits(fast_scalar) != 0:
                        _float_scalar_divide(fast_data, fast_result_data, fast_size,
                                             fast_scalar, False)
                    elif fast_reverse:
                        _divide_contiguous_with_zeros(&fast_scalar, fast_data, fast_result_data,
                                                      fast_size, 0, 1, &fast_divide_by_zero, &fast_invalid)
                    else:
                        _divide_contiguous_with_zeros(fast_data, &fast_scalar, fast_result_data,
                                                      fast_size, 1, 0, &fast_divide_by_zero, &fast_invalid)
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    if fast_temporary:
                        memcpy(<double *>fast_out._storage.data + fast_out._offset,
                               fast_result._storage.data, fast_size * sizeof(double))
                    return fast_out
                if (_is_contiguous(fast_out)
                        and _strided_output_safe(fast_a, fast_out, fast_size)):
                    fast_out._require_writable()
                    fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                    _begin_float_errors(&saved_errors)
                    if fast_reverse:
                        _divide_strided_with_zeros(
                            &fast_scalar, fast_data, fast_result_data, fast_size, 0, fast_step,
                            &fast_divide_by_zero, &fast_invalid)
                    elif _float_magnitude_bits(fast_scalar) != 0:
                        _broadcast_float_row(fast_data, &fast_scalar, fast_result_data,
                                             fast_size, fast_step, 0, 3)
                    else:
                        _divide_strided_with_zeros(
                            fast_data, &fast_scalar, fast_result_data, fast_size, fast_step, 0,
                            &fast_divide_by_zero, &fast_invalid)
                    _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                    return fast_out
                if fast_reverse:
                    if fast_a._ndim == 1:
                        fast_valid_divisors = _nonzero_strided_divisors(
                            fast_data, fast_size, fast_step)
                    else:
                        fast_valid_divisors = _nonzero_divisors(fast_data, fast_size)
                else:
                    fast_valid_divisors = fast_scalar != 0.0
                if fast_valid_divisors:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double *>fast_result._storage.data
                    _begin_float_errors(&saved_errors)
                    if fast_a._ndim == 1:
                        if fast_reverse:
                            _broadcast_float_row(&fast_scalar, fast_data, fast_result_data,
                                                 fast_size, 0, fast_step, 3)
                        else:
                            _broadcast_float_row(fast_data, &fast_scalar, fast_result_data,
                                                 fast_size, fast_step, 0, 3)
                    else:
                        _float_scalar_divide(fast_data, fast_result_data, fast_size,
                                             fast_scalar, fast_reverse)
                    _finish_float_errors(&saved_errors, 3, False, False)
                    fast_out._assign(fast_result)
                    return fast_out
    if (where is True and isinstance(left, nvarray) and isinstance(right, nvarray)
            and isinstance(out, nvarray)):
        fast_a, fast_b, fast_out = left, right, out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and not _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_out._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                _begin_float_errors(&saved_errors)
                _strided_float_arrays_output(
                    fast_a, fast_b, fast_out, fast_size, 3,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == INT
                and fast_out._storage.kind == FLOAT and not fast_out._storage.readonly
                and fast_a._shape == fast_b._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_b)
                and _is_contiguous(fast_out)):
            fast_size = _shape_size(fast_a._shape)
            if (fast_size
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_a, fast_size)
                    and not _contiguous_storage_overlaps(fast_out, fast_size, fast_b, fast_size)):
                fast_int_left = <int64_t *>fast_a._storage.data + fast_a._offset
                fast_int_right = <int64_t *>fast_b._storage.data + fast_b._offset
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                for fast_i in range(fast_size):
                    fast_result_data[fast_i] = _divide_with_zero(
                        <double>fast_int_left[fast_i], <double>fast_int_right[fast_i],
                        &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._ndim >= 1 and fast_b._ndim >= 1
                and fast_a._shape != fast_b._shape and _is_contiguous(fast_out)
                and _broadcasts_to(fast_a, fast_out) and _broadcasts_to(fast_b, fast_out)
                and _broadcast_shape(fast_a._shape, fast_b._shape) == fast_out._shape
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_out._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _broadcast_rows_init(&fast_rows, fast_a, fast_b, fast_out, fast_size)
                _begin_float_errors(&saved_errors)
                for fast_row in range(fast_rows.rows):
                    _divide_strided_with_zeros(
                        <double *>fast_a._storage.data + fast_rows.ai,
                        <double *>fast_b._storage.data + fast_rows.bi,
                        fast_result_data + fast_row * fast_rows.inner,
                        fast_rows.inner, fast_rows.step_a, fast_rows.step_b,
                        &fast_divide_by_zero, &fast_invalid)
                    _broadcast_rows_next(&fast_rows)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == fast_b._storage.kind == fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and (not _is_contiguous(fast_a) or not _is_contiguous(fast_b))
                and _is_contiguous(fast_out)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if (fast_size and _strided_output_safe(fast_a, fast_out, fast_size)
                    and _strided_output_safe(fast_b, fast_out, fast_size)):
                fast_out._require_writable()
                fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                _strided_float_division_rows(
                    fast_a, fast_b, fast_out, fast_result_data, fast_size,
                    &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                return fast_out
        if (fast_a._storage.kind == FLOAT and fast_b._storage.kind == FLOAT
                and fast_out._storage.kind == FLOAT
                and fast_a._shape == fast_b._shape == fast_out._shape
                and _is_contiguous(fast_a) and _is_contiguous(fast_b)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            fast_size = _shape_size(fast_a._shape)
            if fast_size:
                fast_out._require_writable()
                fast_left = <double *>fast_a._storage.data + fast_a._offset
                fast_right = <double *>fast_b._storage.data + fast_b._offset
                fast_contiguous = _is_contiguous(fast_out)
                if (not fast_contiguous and not fast_a._storage.has_buffer
                        and not fast_b._storage.has_buffer and not fast_out._storage.has_buffer
                        and fast_out._storage is not fast_a._storage
                        and fast_out._storage is not fast_b._storage):
                    fast_temporary = False
                else:
                    fast_temporary = _output_needs_temporary(
                        fast_out, fast_a, fast_b, fast_size, fast_contiguous)
                if fast_temporary:
                    fast_result = _new_array(fast_a._shape, FLOAT, False)
                    fast_result_data = <double *>fast_result._storage.data
                else:
                    fast_result_data = <double *>fast_out._storage.data + fast_out._offset
                _begin_float_errors(&saved_errors)
                if fast_temporary or fast_contiguous:
                    _divide_contiguous_with_zeros(fast_left, fast_right, fast_result_data,
                                                  fast_size, 1, 1, &fast_divide_by_zero, &fast_invalid)
                else:
                    for fast_i in range(fast_size):
                        (<double *>fast_out._storage.data)[fast_out._linear_offset(fast_i)] = _divide_with_zero(
                            fast_left[fast_i], fast_right[fast_i], &fast_divide_by_zero, &fast_invalid)
                _finish_float_errors(&saved_errors, 3, fast_divide_by_zero, fast_invalid)
                if fast_temporary and fast_contiguous:
                    memcpy(<double *>fast_out._storage.data + fast_out._offset,
                           fast_result._storage.data, fast_size * sizeof(double))
                elif fast_temporary:
                    fast_out._assign(fast_result)
                return fast_out
    cdef nvarray a = _as_array(left)
    cdef nvarray b = _as_array(right)
    cdef nvarray mask = _as_array(where)
    cdef tuple shape = _broadcast_shape(_broadcast_shape(a._shape, b._shape), mask._shape)
    cdef nvarray result
    cdef nvarray output
    cdef Py_ssize_t i, ai, bi, size
    cdef double x, y, z
    cdef bint divide_by_zero = False, invalid = False
    if out is not None:
        if not isinstance(out, nvarray):
            raise TypeError("out must be a nvarray")
        output = out
        if output._shape != shape or output._storage.kind != FLOAT:
            raise ValueError("out must be a float array with the broadcast shape")
        result = output.copy()
    else:
        result = _new_array(shape, FLOAT)
    size = _shape_size(shape)
    if size:
        _begin_float_errors(&saved_errors)
    for i in range(size):
        if _read_double(mask._storage, _fast_broadcast_offset(mask, result, i)) == 0:
            continue
        ai = _fast_broadcast_offset(a, result, i)
        bi = _fast_broadcast_offset(b, result, i)
        x, y = _read_double(a._storage, ai), _read_double(b._storage, bi)
        if y == 0:
            if isnan(x):
                z = x
            elif x == 0:
                z = NAN
                invalid = True
            else:
                z = copysign(INFINITY, x) * copysign(1.0, y)
                divide_by_zero = divide_by_zero or (x != INFINITY and x != -INFINITY)
        else:
            z = x / y
        _write_double(result._storage, i, z)
    if size:
        _finish_float_errors(&saved_errors, 3, divide_by_zero, invalid)
    if out is not None:
        output._assign(result)
        return output
    return _scalar_result(
        result, _is_scalar_input(left) and _is_scalar_input(right)
        and _is_scalar_input(where)
    )


true_divide = divide


def result_type(*values):
    cdef nvarray a
    cdef int kind = BOOL
    if not values:
        raise TypeError("result_type requires at least one argument")
    for value in values:
        if value is float or value is int or value is bool or isinstance(value, str):
            current = _dtype_code(value)
        else:
            a = _as_array(value)
            current = a._storage.kind
        if current == FLOAT:
            kind = FLOAT
        elif current == INT and kind != FLOAT:
            kind = INT
    return _dtype_object(kind)


cdef object _stack_vector_columns(object arrays, object axis):
    cdef nvarray a, b, c = None, result
    cdef Py_ssize_t n, count, i, astep, bstep, cstep = 0, width
    cdef char *ap
    cdef char *bp
    cdef char *cp = NULL
    cdef char *out
    if type(arrays) not in (tuple, list) or type(axis) is not int or axis not in (1, -1):
        return None
    count = len(arrays)
    if count not in (2, 3) or type(arrays[0]) is not nvarray or type(arrays[1]) is not nvarray:
        return None
    a, b = arrays[0], arrays[1]
    if a._ndim != 1 or b._shape != a._shape or b._storage.kind != a._storage.kind:
        return None
    if count == 3:
        if type(arrays[2]) is not nvarray:
            return None
        c = arrays[2]
        if c._shape != a._shape or c._storage.kind != a._storage.kind:
            return None
    n = a._dims[0]
    result = _new_array((n, count), a._storage.kind, False)
    if not n:
        return result
    width = _itemsize(a._storage.kind)
    ap = <char *>a._storage.data + a._offset * width
    bp = <char *>b._storage.data + b._offset * width
    astep, bstep = a._steps[0] * width, b._steps[0] * width
    if count == 3:
        cp = <char *>c._storage.data + c._offset * width
        cstep = c._steps[0] * width
    out = <char *>result._storage.data
    if width == 8:
        if count == 2:
            for i in range(n):
                memcpy(out + (i * 2) * 8, ap + i * astep, 8)
                memcpy(out + (i * 2 + 1) * 8, bp + i * bstep, 8)
        else:
            for i in range(n):
                memcpy(out + (i * 3) * 8, ap + i * astep, 8)
                memcpy(out + (i * 3 + 1) * 8, bp + i * bstep, 8)
                memcpy(out + (i * 3 + 2) * 8, cp + i * cstep, 8)
    elif count == 2:
        for i in range(n):
            out[i * 2] = ap[i * astep]
            out[i * 2 + 1] = bp[i * bstep]
    else:
        for i in range(n):
            out[i * 3] = ap[i * astep]
            out[i * 3 + 1] = bp[i * bstep]
            out[i * 3 + 2] = cp[i * cstep]
    return result


def stack(arrays, axis=0):
    cdef nvarray a, item, result
    cdef object value
    cdef list shape, key
    cdef Py_ssize_t i, ax, outer, inner, row, offset, width, j, size
    cdef int kind
    cdef object fast_result = _stack_vector_columns(arrays, axis)
    if fast_result is not None:
        return fast_result
    if (type(arrays) is tuple or type(arrays) is list) and len(arrays):
        if type(arrays[0]) is nvarray:
            a = arrays[0]
            if a._ndim < 4 and _is_contiguous(a):
                kind = a._storage.kind
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (item._shape != a._shape or item._storage.kind != kind
                            or not _is_contiguous(item)):
                        break
                else:
                    ax = operator.index(axis)
                    if ax < 0:
                        ax += a._ndim + 1
                    if ax < 0 or ax > a._ndim:
                        raise ValueError("axis out of bounds")
                    shape = list(a._shape)
                    shape.insert(ax, len(arrays))
                    result = _new_array(_shape_tuple(shape), kind, False)
                    size = _shape_size(result._shape)
                    if size:
                        outer = 1
                        inner = 1
                        for j in range(ax):
                            outer *= a._dims[j]
                        for j in range(ax, a._ndim):
                            inner *= a._dims[j]
                        width = _itemsize(kind)
                        offset = 0
                        for row in range(outer):
                            for value in arrays:
                                item = value
                                memcpy(<char *>result._storage.data + offset * width,
                                       <char *>item._storage.data + (item._offset + row * inner) * width,
                                       inner * width)
                                offset += inner
                    return result
    if ((type(arrays) is tuple or type(arrays) is list) and len(arrays)
            and type(arrays[0]) is nvarray and type(axis) is int):
        a = arrays[0]
        if a._ndim < 4 and axis in (0, -a._ndim - 1):
            kind = a._storage.kind
            for value in arrays:
                if type(value) is not nvarray:
                    break
                item = value
                if item._shape != a._shape or item._storage.kind != kind:
                    break
            else:
                shape = [len(arrays)] + list(a._shape)
                result = _new_array(_shape_tuple(shape), kind, False)
                size = _shape_size(a._shape)
                if size:
                    width = _itemsize(kind)
                    offset = 0
                    for value in arrays:
                        item = value
                        _copy_strided_to_contiguous(
                            item, <char *>result._storage.data + offset * width, size, width)
                        offset += size
                return result
    cdef list items = list(arrays)
    cdef list values = [_as_array(value) for value in items]
    if not values:
        raise ValueError("need at least one array to stack")
    a = values[0]
    scalar_items = builtins.all(_is_scalar_input(value) for value in items)
    if builtins.any(_is_scalar_input(value) != scalar_items for value in items):
        raise ValueError("all arrays must have the same shape")
    if not scalar_items and builtins.any((<nvarray>value)._shape != a._shape for value in values):
        raise ValueError("all arrays must have the same shape")
    if scalar_items:
        shape = []
    else:
        shape = list(a._shape)
    ax = operator.index(axis)
    if ax < 0:
        ax += len(shape) + 1
    if ax < 0 or ax > len(shape):
        raise ValueError("axis out of bounds")
    shape.insert(ax, len(values))
    result = _new_array(_shape_tuple(shape), _dtype_code(result_type(*values)))
    for i in range(len(values)):
        key = [slice(None)] * len(shape)
        key[ax] = i
        result[tuple(key)] = items[i] if scalar_items else values[i]
    return result


def hstack(arrays):
    cdef nvarray a, item, result
    cdef Py_ssize_t axis, offset = 0, end, size = 0, width, row, inner, j, chunk
    cdef int kind
    cdef object value
    cdef list shape, key
    if (type(arrays) is tuple or type(arrays) is list) and len(arrays):
        if type(arrays[0]) is nvarray:
            a = arrays[0]
            kind = a._storage.kind
            if a._ndim == 1:
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (item._ndim != 1 or item._storage.kind != kind
                            or item._dims[0] > PY_SSIZE_T_MAX - size):
                        break
                    size += item._dims[0]
                else:
                    result = _new_array((size,), kind, False)
                    width = _itemsize(kind)
                    for value in arrays:
                        item = value
                        end = item._dims[0]
                        if end:
                            _copy_strided_bytes(
                                <char *>item._storage.data + item._offset * width,
                                <char *>result._storage.data + offset * width,
                                end, item._steps[0], width)
                        offset += end
                    return result
            else:
                for value in arrays:
                    if type(value) is not nvarray:
                        break
                    item = value
                    if (item._ndim != a._ndim or item._storage.kind != kind
                            or item._dims[0] != a._dims[0]
                            or item._dims[1] > PY_SSIZE_T_MAX - size):
                        break
                    for j in range(2, a._ndim):
                        if item._dims[j] != a._dims[j]:
                            break
                    else:
                        size += item._dims[1]
                        continue
                    break
                else:
                    shape = list(a._shape)
                    shape[1] = size
                    result = _new_array(tuple(shape), kind, False)
                    if _shape_size(result._shape):
                        width = _itemsize(kind)
                        inner = 1
                        for j in range(2, a._ndim):
                            inner *= a._dims[j]
                        for row in range(a._dims[0]):
                            offset = row * size * inner
                            for value in arrays:
                                item = value
                                chunk = item._dims[1] * inner
                                if chunk and _is_contiguous(item):
                                    memcpy(<char *>result._storage.data + offset * width,
                                           <char *>item._storage.data
                                           + (item._offset + row * chunk) * width, chunk * width)
                                elif chunk:
                                    for j in range(0, chunk, item._dims[item._ndim - 1]):
                                        _copy_strided_bytes(
                                            <char *>item._storage.data
                                            + item._linear_offset(row * chunk + j) * width,
                                            <char *>result._storage.data + (offset + j) * width,
                                            item._dims[item._ndim - 1],
                                            item._steps[item._ndim - 1], width)
                                offset += chunk
                    return result
    cdef list items = list(arrays)
    cdef list values = [_as_array(value) for value in items]
    offset = 0
    if not values:
        raise ValueError("need at least one array to concatenate")
    if builtins.any(_is_scalar_input(value) for value in items):
        raise ValueError("scalar arrays cannot be concatenated")
    a = values[0]
    axis = 0 if a.ndim == 1 else 1
    shape = list(a._shape)
    shape[axis] = 0
    for item in values:
        if item.ndim != a.ndim or builtins.any(
            item._shape[i] != a._shape[i] for i in range(a.ndim) if i != axis
        ):
            raise ValueError("array shapes do not match for concatenation")
        shape[axis] += item._shape[axis]
    result = _new_array(tuple(shape), _dtype_code(result_type(*values)))
    for item in values:
        end = offset + <Py_ssize_t>item._shape[axis]
        key = [slice(None)] * a.ndim
        key[axis] = slice(offset, end)
        result[tuple(key)] = item
        offset = end
    return result


cdef object _cross_float_vectors(nvarray a, nvarray b):
    cdef double ax = (<double *>a._storage.data)[a._offset]
    cdef double ay = (<double *>a._storage.data)[a._offset + a._steps[0]]
    cdef double bx = (<double *>b._storage.data)[b._offset]
    cdef double by = (<double *>b._storage.data)[b._offset + b._steps[0]]
    cdef double az, bz
    cdef volatile double first, second
    cdef nvarray result
    cdef double *out
    if not (_small_float_safe(ax) and _small_float_safe(ay)
            and _small_float_safe(bx) and _small_float_safe(by)):
        return None
    if a._dims[0] == 2:
        first = ax * by
        second = ay * bx
        return first - second
    az = (<double *>a._storage.data)[a._offset + 2 * a._steps[0]]
    bz = (<double *>b._storage.data)[b._offset + 2 * b._steps[0]]
    if not (_small_float_safe(az) and _small_float_safe(bz)):
        return None
    result = _new_array((3,), FLOAT, False)
    out = <double *>result._storage.data
    first, second = ay * bz, az * by
    out[0] = first - second
    first, second = az * bx, ax * bz
    out[1] = first - second
    first, second = ax * by, ay * bx
    out[2] = first - second
    return result


cdef object _cross_contiguous_float(nvarray a, nvarray b):
    cdef Py_ssize_t i, size = _shape_size(a._shape)
    cdef double *ap = NULL
    cdef double *bp = NULL
    cdef double limit = 1e150
    cdef uint64_t bad = 0, limit_bits = _float_magnitude_bits(limit)
    cdef nvarray result
    if size:
        ap = <double *>a._storage.data + a._offset
        bp = <double *>b._storage.data + b._offset
        for i in range(size):
            bad |= ((_float_magnitude_bits(ap[i]) > limit_bits)
                    | (_float_magnitude_bits(bp[i]) > limit_bits))
        if bad:
            return None
    result = _new_array(a._shape, FLOAT, False)
    if size:
        nvarray_cross_float(ap, bp, <double *>result._storage.data, size // 3)
    return result


def cross(left, right):
    cdef nvarray a = _as_array(left)
    cdef nvarray b = _as_array(right)
    cdef object fast
    if a._dims[a._ndim - 1] not in (2, 3) or b._dims[b._ndim - 1] not in (2, 3):
        raise ValueError("cross product requires vectors of length 2 or 3")
    # Keep the generic path's per-operation warnings for large or non-finite inputs.
    if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and a._ndim == 1 and b._ndim == 1 and a._dims[0] == b._dims[0]
            and a._storage.kind == FLOAT and b._storage.kind == FLOAT):
        fast = _cross_float_vectors(a, b)
        if fast is not None:
            return fast
    if (NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)
            and a._ndim > 1 and a._dims[a._ndim - 1] == 3
            and a._shape == b._shape and a._storage.kind == FLOAT
            and b._storage.kind == FLOAT and _is_contiguous(a) and _is_contiguous(b)):
        fast = _cross_contiguous_float(a, b)
        if fast is not None:
            return fast
    ax, ay = a[..., 0], a[..., 1]
    bx, by = b[..., 0], b[..., 1]
    az = a[..., 2] if a._dims[a._ndim - 1] == 3 else 0
    bz = b[..., 2] if b._dims[b._ndim - 1] == 3 else 0
    if a._dims[a._ndim - 1] == 2 and b._dims[b._ndim - 1] == 2:
        return _binary(_binary(ax, by, 2), _binary(ay, bx, 2), 1)
    return stack((
        _binary(_binary(ay, bz, 2), _binary(az, by, 2), 1),
        _binary(_binary(az, bx, 2), _binary(ax, bz, 2), 1),
        _binary(_binary(ax, by, 2), _binary(ay, bx, 2), 1),
    ), axis=-1)


@cython.cdivision(True)
def argwhere(value):
    cdef nvarray a = _as_array(value)
    cdef Py_ssize_t i, j, linear, offset, count = 0
    cdef Py_ssize_t size = _shape_size(a._shape), row = 0
    cdef bint contiguous = _is_contiguous(a)
    cdef nvarray result
    cdef int64_t *target
    cdef double *source
    if size and a._ndim == 1 and contiguous and a._storage.kind == FLOAT:
        source = <double *>a._storage.data + a._offset
        for i in range(size):
            count += source[i] != 0
        result = _new_array((count, 1), INT, False)
        target = <int64_t *>result._storage.data
        for i in range(size):
            if row == count:
                break
            # Zeros overwrite the slot until the next nonzero fills it.
            target[row] = i
            row += source[i] != 0
        return result
    for i in range(size):
        offset = a._offset + i if contiguous else a._linear_offset(i)
        count += _read_double(a._storage, offset) != 0
    result = _new_array((count, a._ndim), INT, False)
    target = <int64_t *>result._storage.data
    for i in range(size):
        offset = a._offset + i if contiguous else a._linear_offset(i)
        if _read_double(a._storage, offset) != 0:
            linear = i
            for j in range(a._ndim - 1, -1, -1):
                target[row * a._ndim + j] = linear % a._dims[j]
                linear //= a._dims[j]
            row += 1
    return result


def ix_(*values):
    cdef nvarray a, indices
    cdef list result = [], shape
    cdef Py_ssize_t i, j, count
    cdef unsigned char *source
    cdef int64_t *target
    if len(values) > 4:
        raise ValueError("arrays support at most four dimensions")
    for i, value in enumerate(values):
        if _is_scalar_input(value):
            raise ValueError("ix_ inputs must be one-dimensional")
        a = _as_array(value)
        if a.ndim != 1:
            raise ValueError("ix_ inputs must be one-dimensional")
        if a._storage.kind == BOOL:
            source = <unsigned char *>a._storage.data + a._offset
            count = 0
            for j in range(a._dims[0]):
                count += source[j * a._steps[0]] != 0
            indices = _new_array((count,), INT, False)
            target = <int64_t *>indices._storage.data
            count = 0
            for j in range(a._dims[0]):
                if source[j * a._steps[0]]:
                    target[count] = j
                    count += 1
            a = indices
        elif a._storage.kind != INT:
            raise TypeError("ix_ inputs must be integers or Boolean")
        shape = [1] * len(values)
        shape[i] = a.size
        result.append(a.reshape(shape))
    return tuple(result)


cdef nvarray _unique_flat(nvarray a):
    cdef Py_ssize_t i, count = 0, size = _shape_size(a._shape)
    cdef int kind = a._storage.kind
    cdef nvarray work, result
    cdef double *floats
    cdef int64_t *ints
    cdef unsigned char *bools
    cdef double x, first_zero = 0.0
    cdef bint sorted_input = True, seen_zero = False
    cdef bint seen_false = False, seen_true = False
    if kind == BOOL:
        for i in range(size):
            if _read_int(a._storage, a._linear_offset(i)):
                seen_true = True
            else:
                seen_false = True
            if seen_false and seen_true:
                break
        count = seen_false + seen_true
        result = _new_array((count,), BOOL, False)
        bools = <unsigned char *>result._storage.data
        if seen_false:
            bools[0] = 0
        if seen_true:
            bools[count - 1] = 1
        return result
    work = _new_array((size,), kind, False)
    if size == 0:
        return work
    if _is_contiguous(a):
        memcpy(work._storage.data,
               <char *>a._storage.data + a._offset * _itemsize(kind),
               size * _itemsize(kind))
    else:
        _copy_strided_to_contiguous(a, <char *>work._storage.data, size, _itemsize(kind))
    if kind == FLOAT:
        floats = <double *>work._storage.data
        for i in range(size):
            x = floats[i]
            if isnan(x):
                raise NotImplementedError("unique with NaN values is not yet supported")
            if x == 0 and not seen_zero:
                first_zero = x
                seen_zero = True
            if i and x < floats[i - 1]:
                sorted_input = False
        if not sorted_input:
            cpp_sort(floats, floats + size)
            count = cpp_unique(floats, floats + size) - floats
            if seen_zero:
                # Sorting need not preserve which signed zero appeared first.
                for i in range(count):
                    if floats[i] == 0:
                        floats[i] = first_zero
                        break
            result = _new_array((count,), FLOAT, False)
            memcpy(result._storage.data, floats, count * sizeof(double))
            return result
        for i in range(size):
            x = floats[i]
            if count == 0 or x != floats[count - 1]:
                floats[count] = first_zero if x == 0 else x
                count += 1
    else:
        ints = <int64_t *>work._storage.data
        for i in range(1, size):
            if ints[i] < ints[i - 1]:
                sorted_input = False
                break
        if not sorted_input:
            cpp_sort(ints, ints + size)
            count = cpp_unique(ints, ints + size) - ints
            result = _new_array((count,), INT, False)
            memcpy(result._storage.data, ints, count * sizeof(int64_t))
            return result
        for i in range(size):
            if count == 0 or ints[i] != ints[count - 1]:
                ints[count] = ints[i]
                count += 1
    result = _new_array((count,), kind, False)
    memcpy(result._storage.data, work._storage.data, count * _itemsize(kind))
    return result


def unique(value, return_inverse=False, axis=None):
    cdef nvarray a = _as_array(value)
    cdef nvarray result, inverse
    cdef list rows = [], ordered, shape
    cdef dict positions
    cdef Py_ssize_t i, j, width
    if axis is None and return_inverse is False:
        return _unique_flat(a)
    if axis is None:
        width = 1
        for i in range(a.size):
            rows.append((a._get(a._linear_offset(i)),))
    elif axis == 0:
        width = _shape_size(a._shape[1:])
        for i in range(a._shape[0]):
            rows.append(tuple(a._get(a._linear_offset(i * width + j)) for j in range(width)))
    else:
        raise NotImplementedError("unique supports axis=None or axis=0")
    if a._storage.kind == FLOAT and builtins.any(
        math.isnan(element) for row in rows for element in row
    ):
        raise NotImplementedError("unique with NaN values is not yet supported")
    ordered = sorted(set(rows))
    shape = [len(ordered)] if axis is None else [len(ordered)] + list(a._shape[1:])
    result = _new_array(tuple(shape), a._storage.kind)
    for i in range(len(ordered)):
        for j in range(width):
            result._set(i * width + j, ordered[i][j])
    if not return_inverse:
        return result
    positions = {row: i for i, row in enumerate(ordered)}
    shape = list(a._shape) if axis is None else [a._shape[0]]
    inverse = _new_array(tuple(shape), INT)
    for i in range(len(rows)):
        _write_int(inverse._storage, i, positions[rows[i]])
    return result, inverse


@cython.cdivision(True)
cdef double _determinant_lu(double *work, Py_ssize_t n,
                            bint *invalid, bint *overflow) noexcept:
    cdef Py_ssize_t i, j, k, pivot_row
    cdef double pivot, candidate, factor, temp, mantissa = 1.0
    cdef uint64_t bits, magnitude
    cdef Py_ssize_t exponent = 0
    cdef int part, adjustment
    cdef int sign = 1
    cdef bint infinite = False, triangular = False
    if n >= 16 and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t):
        triangular = True
        for i in range(n):
            for j in range(n):
                memcpy(&bits, work + i * n + j, sizeof(bits))
                magnitude = bits & <uint64_t>0x7fffffffffffffff
                if (magnitude >= <uint64_t>0x7ff0000000000000
                        or (magnitude != 0 and magnitude < <uint64_t>0x0010000000000000)
                        or (j < i and magnitude != 0)
                        or (j == i and magnitude == 0)):
                    triangular = False
                    break
            if not triangular:
                break
    for i in range(n * n):
        if isnan(work[i]):
            invalid[0] = True
            return NAN
    for k in range(n):
        pivot_row = k
        pivot = fabs(work[k * n + k])
        for i in range(k + 1, n):
            candidate = fabs(work[i * n + k])
            if candidate > pivot:
                pivot = candidate
                pivot_row = i
        if isnan(pivot):
            invalid[0] = True
            return NAN
        if pivot == 0:
            return 0.0
        if pivot_row != k:
            for j in range(n):
                temp = work[k * n + j]
                work[k * n + j] = work[pivot_row * n + j]
                work[pivot_row * n + j] = temp
            sign = -sign
        pivot = work[k * n + k]
        if pivot < 0:
            sign = -sign
        if isinf(pivot):
            infinite = True
        else:
            factor = frexp(fabs(pivot), &part)
            mantissa *= factor
            mantissa = frexp(mantissa, &adjustment)
            exponent += part + adjustment
        if triangular:
            continue
        for i in range(k + 1, n):
            factor = work[i * n + k] / pivot
            for j in range(k + 1, n):
                work[i * n + j] -= factor * work[k * n + j]
                if isnan(work[i * n + j]):
                    invalid[0] = True
                    return NAN
    if infinite:
        return copysign(INFINITY, <double>sign)
    if exponent > 1100:
        overflow[0] = True
        return copysign(INFINITY, <double>sign)
    if exponent < -1200:
        return copysign(0.0, <double>sign)
    return ldexp(sign * mantissa, <int>exponent)


cdef object _determinant(object value):
    cdef nvarray a = _as_array(value)
    cdef nvarray result = None
    cdef double small[9]
    cdef double *work = small
    cdef double determinant_value = 1.0
    cdef Py_ssize_t n, size, batch_count = 1, batch, linear, offset, i, j
    cdef Py_ssize_t axis, coordinate
    cdef tuple shape
    cdef fexcept_t saved_errors
    cdef int flags, mask = FE_INVALID | FE_DIVBYZERO | FE_OVERFLOW
    cdef bint invalid = False, overflow = False
    if a._ndim < 2:
        raise ValueError("determinant requires an array of square matrices")
    n = a._dims[a._ndim - 1]
    if n != a._dims[a._ndim - 2]:
        raise ValueError("determinant requires square matrices")
    if n and n > PY_SSIZE_T_MAX // <Py_ssize_t>sizeof(double) // n:
        raise OverflowError("matrix is too large")
    size = n * n
    if a._ndim > 2:
        shape = a._shape[:a._ndim - 2]
        result = _new_array(shape, FLOAT, False)
        batch_count = _shape_size(shape)
    if n > 3:
        work = <double *>malloc(size * sizeof(double))
        if work == NULL:
            raise MemoryError()
    try:
        _begin_float_errors(&saved_errors)
        for batch in range(batch_count):
            offset = a._offset
            linear = batch
            for axis in range(a._ndim - 3, -1, -1):
                coordinate = linear % a._dims[axis]
                linear //= a._dims[axis]
                offset += coordinate * a._steps[axis]
            for i in range(n):
                for j in range(n):
                    work[i * n + j] = _read_double(
                        a._storage, offset + i * a._steps[a._ndim - 2]
                        + j * a._steps[a._ndim - 1]
                    )
            determinant_value = _determinant_lu(work, n, &invalid, &overflow)
            if result is not None:
                _write_double(result._storage, batch, determinant_value)
        flags = fetestexcept(mask)
        if fesetexceptflag(&saved_errors, mask) != 0:
            raise RuntimeError("could not restore floating-point exception state")
    finally:
        if n > 3:
            free(work)
    if flags & FE_DIVBYZERO:
        warnings.warn("divide by zero encountered in det", RuntimeWarning, stacklevel=2)
    if overflow or flags & FE_OVERFLOW:
        warnings.warn("overflow encountered in det", RuntimeWarning, stacklevel=2)
    if invalid or flags & FE_INVALID:
        warnings.warn("invalid value encountered in det", RuntimeWarning, stacklevel=2)
    if result is not None:
        return result
    return determinant_value


class _Linalg:
    def det(self, a):
        """Return determinants of square matrices, including batches."""
        return _determinant(a)

    def norm(self, value, axis=None, keepdims=False):
        cdef nvarray vector
        cdef Py_ssize_t size
        cdef double values[3]
        cdef double length
        cdef double *source
        if (axis is None and keepdims is False and isinstance(value, nvarray)
                and NVARRAY_IEEE_BINARY64 and sizeof(double) == sizeof(uint64_t)):
            vector = value
            if _small_float_norm(vector, values, &length):
                return length
            if vector._storage.kind == FLOAT and _is_contiguous(vector):
                size = _shape_size(vector._shape)
                if not size:
                    return 0.0
                source = <double *>vector._storage.data + vector._offset
                if _small_float_array_safe(source, size):
                    return c_sqrt(_contiguous_squared_sum(source, size))
        a = _as_array(value)
        if a.dtype is not float:
            a = a.astype(float)
        return sqrt(_reduce(a * a, axis, keepdims, 0))


linalg = _Linalg()
determinant = linalg.det
pi = math.pi

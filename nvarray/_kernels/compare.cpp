// The six comparisons. They have no error state to report.
#if defined(__GNUC__) && !defined(__clang__)
// The loops are plain C++ and count on the compiler to vectorize them.
// Some Python builds pass only -O2, which leaves older GCC versions scalar.
#pragma GCC optimize("O3")
#endif
#include "compare.h"
#include "pairs.h"
#include "threads.h"

namespace {

using byte = unsigned char;

struct comparison { template<class A, class B> using in = typename common<A, B>::type; };
// Two bools are compared with bits, which MSVC can vectorize.
struct less : comparison {
    template<class T> static PAIRS_INLINE bool of(T a, T b) { return a < b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return byte((a ^ 1) & b); }
};
struct less_equal : comparison {
    template<class T> static PAIRS_INLINE bool of(T a, T b) { return a <= b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return byte((a ^ 1) | b); }
};
struct equal : comparison {
    template<class T> static PAIRS_INLINE bool of(T a, T b) { return a == b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return byte(a ^ b ^ 1); }
};
struct not_equal : comparison {
    template<class T> static PAIRS_INLINE bool of(T a, T b) { return a != b; }
    static PAIRS_INLINE byte of(byte a, byte b) { return byte(a ^ b); }
};

#define TABLE(form) \
    {PAIRS_ALL(form, less), PAIRS_ALL(form, less_equal), PAIRS_ALL(form, equal), PAIRS_ALL(form, not_equal)}

}  // namespace

nvarray_loop nvarray_compare_wide(int op, int left, int right) noexcept;

#if defined(PAIRS_WIDE_FILE)
namespace {

// Native code for packed doubles and ints, and the shared loop for the rest.
template<native::test Test, class Op, class T>
void numbers(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b, void *target, Py_ssize_t size) {
    const T *a = static_cast<const T *>(left), *b = static_cast<const T *>(right);
    byte *out = static_cast<byte *>(target);
    const bool close = (step_a == 0 || step_a == 1) && (step_b == 0 || step_b == 1) && step_a + step_b;
    const Py_ssize_t done = close ? native::compare_wide<Test>(a, step_a, b, step_b, out, size) : 0;
    if (done < size) portable<Op, T, T>(a + done * step_a, step_a, b + done * step_b, step_b, out + done, size - done);
}

}  // namespace

nvarray_loop nvarray_compare_wide(int op, int left, int right) noexcept {
    static const kernel table[4][3][3] = TABLE(portable);
    static const kernel same[4][2] = {{numbers<native::is_less, less, double>, numbers<native::is_less, less, int64_t>},
                                      {numbers<native::is_less_equal, less_equal, double>, numbers<native::is_less_equal, less_equal, int64_t>},
                                      {numbers<native::is_equal, equal, double>, numbers<native::is_equal, equal, int64_t>},
                                      {numbers<native::is_not_equal, not_equal, double>, numbers<native::is_not_equal, not_equal, int64_t>}};
    return left == right && left < 2 ? same[op][left] : table[op][left][right];
}
#else

namespace {

inline kernel track(int op, int left, int right) {
    static const kernel portable_table[4][3][3] = TABLE(portable);
#if PAIRS_AVX2
    static const kernel wide_table[4][3][3] = TABLE(wide);
    if (nvarray_avx2_supported()) return wide_table[op][left][right];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_compare_wide(op, left, right);
#endif
    return portable_table[op][left][right];
}

}  // namespace

// a > b is b < a, so four operations cover all six.
void nvarray_compare_run(const void *left, int left_kind, Py_ssize_t left_step,
                         const void *right, int right_kind, Py_ssize_t right_step,
                         unsigned char *out, Py_ssize_t size, int op) noexcept {
    static const kernel brief_table[4][3][3] = TABLE(brief);
    if (op >= 4) {
        nvarray_compare_run(right, right_kind, right_step, left, left_kind, left_step, out, size, op - 4);
    } else if (size <= short_run) {
        brief_table[op][left_kind][right_kind](left, left_step, right, right_step, out, size);
    } else if (size < shared_run || left_kind || right_kind || left_step != 1 || right_step != 1 ||
               !nvarray_share(track(op, 0, 0), left, 1, 8, right, 1, 8, out, 1, size)) {
        track(op, left_kind, right_kind)(
            left, left_step, right, right_step, out, size);
    }
}

void nvarray_compare(const nvarray_side *left, const nvarray_side *right,
                     unsigned char *out, const Py_ssize_t *out_steps,
                     const Py_ssize_t *dims, int ndim, int op) noexcept {
    if (op >= 4) {
        nvarray_compare(right, left, out, out_steps, dims, ndim, op - 4);
        return;
    }
    if (!left->kind && !right->kind) pair_walk(sharing{track(op, 0, 0)}, left, right, out, 1, out_steps, dims, ndim);
    else pair_walk(track(op, left->kind, right->kind), left, right, out, 1, out_steps, dims, ndim);
}
#endif

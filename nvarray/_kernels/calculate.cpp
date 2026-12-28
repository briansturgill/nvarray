// Arithmetic, bitwise and logical operations on two inputs.
#if defined(__GNUC__) && !defined(__clang__)
// See compare.cpp: some Python builds pass only -O2.
#pragma GCC optimize("O3")
#endif
#include "calculate.h"
#include "error_state.h"
#include "move.h"
#include "native.h"
#include "pairs.h"
#include "threads.h"

#include <cfenv>
#include <cstdlib>
#include <cstring>

namespace {

struct joined { template<class A, class B> using in = typename common<A, B>::type; };
struct in_float { template<class A, class B> using in = double; };
struct in_int { template<class A, class B> using in = int64_t; };

using uint = uint64_t;
using byte = unsigned char;

// int64 wraps, and bool + bool is bool.
struct add : joined {
    static PAIRS_INLINE double of(double a, double b) { return a + b; }
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) { return int64_t(uint(a) + uint(b)); }
    static PAIRS_INLINE byte of(byte a, byte b) { return a | b; }
};
struct subtract : joined {
    static PAIRS_INLINE double of(double a, double b) { return a - b; }
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) { return int64_t(uint(a) - uint(b)); }
    static PAIRS_INLINE byte of(byte a, byte b) { return a ^ b; }
};
struct multiply : joined {
    static PAIRS_INLINE double of(double a, double b) { return a * b; }
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) { return int64_t(uint(a) * uint(b)); }
    static PAIRS_INLINE byte of(byte a, byte b) { return a & b; }
};
struct divide : in_float { static PAIRS_INLINE double of(double a, double b) { return a / b; } };

struct bit_and : joined { template<class T> static PAIRS_INLINE T of(T a, T b) { return a & b; } };
struct bit_or : joined { template<class T> static PAIRS_INLINE T of(T a, T b) { return a | b; } };
struct bit_xor : joined { template<class T> static PAIRS_INLINE T of(T a, T b) { return a ^ b; } };

// A count outside 0 to 63 shifts every bit out.
struct shift_left : in_int {
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) {
#if defined(_MSC_VER)
        // MSVC 14.51 crashes on the form below.
        const uint shifted = uint(a) << (uint(b) & 63);
        return int64_t(uint(b) < 64 ? shifted : 0);
#else
        return uint(b) > 63 ? 0 : int64_t(uint(a) << (uint(b) & 63));
#endif
    }
};
struct shift_right : in_int {
    static PAIRS_INLINE int64_t of(int64_t a, int64_t b) {
        return a >> (uint(b) > 63 ? 63 : uint(b));
    }
};

// Each operand is tested for truth in its own type.
struct logical { template<class A, class B> using in = truth; };
struct logical_and : logical { static PAIRS_INLINE byte of(truth a, truth b) { return byte(a & b); } };
struct logical_or : logical { static PAIRS_INLINE byte of(truth a, truth b) { return byte(a | b); } };
struct logical_xor : logical { static PAIRS_INLINE byte of(truth a, truth b) { return byte(a ^ b); } };

inline bool is_true(const void *number, int kind) {
    if (kind == 0) return *static_cast<const uint *>(number) << 1;  // quiet, whatever the NaN
    if (kind == 1) return *static_cast<const int64_t *>(number) != 0;
    return *static_cast<const unsigned char *>(number) != 0;
}

#define TABLE(form) \
    {PAIRS_ALL(form, add), PAIRS_ALL(form, subtract), PAIRS_ALL(form, multiply), \
     PAIRS_ALL(form, divide), PAIRS_WHOLE(form, bit_and), PAIRS_WHOLE(form, bit_or), \
     PAIRS_WHOLE(form, bit_xor), PAIRS_WHOLE(form, shift_left), PAIRS_WHOLE(form, shift_right), \
     PAIRS_ALL(form, logical_and), PAIRS_ALL(form, logical_or), PAIRS_ALL(form, logical_xor)}

}  // namespace

nvarray_loop nvarray_calculate_wide(int op, int left, int right) noexcept;

#if defined(PAIRS_WIDE_FILE)
nvarray_loop nvarray_calculate_wide(int op, int left, int right) noexcept {
    static const kernel table[12][3][3] = TABLE(portable);
    return table[op][left][right];
}
#else

namespace {

inline kernel shared(int op, int left, int right) {
    static const kernel portable_table[12][3][3] = TABLE(portable);
#if PAIRS_AVX2
    static const kernel wide_table[12][3][3] = TABLE(wide);
    if (nvarray_avx2_supported()) return wide_table[op][left][right];
#elif PAIRS_AVX2_FILES
    if (nvarray_avx2_supported()) return nvarray_calculate_wide(op, left, right);
#endif
    return portable_table[op][left][right];
}

inline kernel brief_loop(int op, int left, int right) {
    static const kernel table[12][3][3] = TABLE(brief);
    return table[op][left][right];
}

#if NATIVE_SHIFTS
// Compilers make poor vectors of shifts by an array, or none.
template<int Op>
void shifted(const void *left, Py_ssize_t step_a, const void *right, Py_ssize_t step_b, void *target, Py_ssize_t size) {
    const int64_t *a = static_cast<const int64_t *>(left), *b = static_cast<const int64_t *>(right);
    int64_t *out = static_cast<int64_t *>(target);
    const bool packed = step_a >= 0 && step_a <= 1 && step_b >= 0 && step_b <= 1;
    const Py_ssize_t done = packed ? native::shift<Op == nvarray_shift_right>(a, step_a, b, step_b, out, size) : 0;
    if (done < size) shared(Op, 1, 1)(a + done * step_a, step_a, b + done * step_b, step_b, out + done, size - done);
}
#endif

inline kernel track(int op, int left, int right) {
    if (op >= nvarray_maximum) return nvarray_extreme_loop(op, left, right, false);
    if (op >= nvarray_floor_divide) return nvarray_divmod_loop(op, left, right);
#if NATIVE_SHIFTS
    if (left == 1 && right == 1 && op == nvarray_shift_left) return shifted<nvarray_shift_left>;
    if (left == 1 && right == 1 && op == nvarray_shift_right) return shifted<nvarray_shift_right>;
#endif
    return shared(op, left, right);
}

// What a few threads do faster than one: arithmetic with floats, and the quick loops with ints.
PAIRS_INLINE bool shares(int op, int left_kind, int right_kind) {
    if (left_kind != right_kind) return false;
    return left_kind == 0 ? op <= nvarray_divide : left_kind == 1 && (op == nvarray_add || (op >= nvarray_and && op <= nvarray_xor));
}

// Every float calculation reports, and so does division between integers. "And" and
// "or" have nothing to say, but a signaling NaN tested for truth sets a flag. NumPy
// leaves that flag up after "xor", and so do we.
PAIRS_INLINE bool and_or(int op) { return op == nvarray_logical_and || op == nvarray_logical_or; }
PAIRS_INLINE bool reports(int op, int left_kind, int right_kind, int out_kind) {
    return out_kind == 0 || op >= nvarray_floor_divide ||
           (and_or(op) && (left_kind == 0 || right_kind == 0));
}

template<class Run>
PAIRS_INLINE int watched(int op, Run run) {
    constexpr float_state all = state_invalid | state_zero | state_overflow;
    const float_state before = read_state();
    if (before & all) write_state(before & ~all);
    run();
    const float_state after = read_state();
    if ((after ^ before) & all) write_state((after & ~all) | (before & all));
    if (and_or(op) || (op >= nvarray_maximum && op < nvarray_hypot)) return 0;
    return (after & state_invalid ? nvarray_invalid : 0) |
           (after & state_zero ? nvarray_divide_by_zero : 0) |
           (after & state_overflow ? nvarray_overflow : 0);
}

// Whether an operand is used again and again, and has few numbers of its own.
inline Py_ssize_t repeated(const nvarray_side &side, const Py_ssize_t *dims, int ndim) {
    Py_ssize_t own = 1, all = 1;
    for (int i = 0; i < ndim; ++i) all *= dims[i], own *= side.steps[i] ? dims[i] : 1;
    return side.kind != 2 && own < all ? own : 0;
}

// Test such numbers for truth only once. The rest is then done with bytes. `room` is null if
// it is no use.
struct truths {
    byte few[512], *room = nullptr;
    nvarray_side side;
    truths(const nvarray_side &from, Py_ssize_t count, const Py_ssize_t *dims, int ndim) {
        room = count <= Py_ssize_t(sizeof few) ? few : static_cast<byte *>(std::malloc(count));
        if (!room) return;
        side = {room, 2, {}};
        Py_ssize_t own[4], next = 1;
        for (int i = ndim - 1; i >= 0; --i) {
            own[i] = from.steps[i] ? dims[i] : 1;
            side.steps[i] = from.steps[i] ? next : 0;
            next *= own[i];
        }
        Py_ssize_t steps[4];
        std::copy(side.steps, side.steps + ndim, steps);
        nvarray_convert(&from, room, 2, steps, own, ndim);
    }
    ~truths() { if (room != few) std::free(room); }
    truths(const truths &) = delete;
};

// Bools again: a column beside a short row, eight answers at a time.
struct beside { kernel run; int op; };
template<class Answer>
PAIRS_INLINE void fill_rows(const plane &p, bool column_first, Answer answer) {
    const byte *column = reinterpret_cast<const byte *>(column_first ? p.a : p.b);
    const byte *row = reinterpret_cast<const byte *>(column_first ? p.b : p.a);
    byte *out = reinterpret_cast<byte *>(p.out);
    const Py_ssize_t down = column_first ? p.row_a : p.row_b, along = column_first ? p.step_b : p.step_a;
    uint few[short_row / 8] = {};
    byte ready[sizeof(few)] = {};
    for (Py_ssize_t i = 0; i < p.size; ++i) ready[i] = row[i * along];
    std::memcpy(few, ready, sizeof(few));
    // The last group of a row runs over into the next one, which is written later.
    const Py_ssize_t groups = (p.size + 7) / 8, safe = p.rows - (8 * groups + p.size - 1) / p.size;
    Py_ssize_t i = 0;
    const auto rows = [&](Py_ssize_t count) {
        for (; i < safe; ++i)
            for (Py_ssize_t k = 0; k < count; ++k) {
                const uint some = answer(few[k], column[i * down] * UINT64_C(0x0101010101010101));
                std::memcpy(out + i * p.size + 8 * k, &some, 8);
            }
    };
    if (groups == 1) rows(1);
    else rows(groups);
    for (; i < p.rows; ++i)
        for (Py_ssize_t k = 0; k < p.size; ++k) out[i * p.size + k] = byte(answer(ready[k], column[i * down]));
}
void pair_plane(beside how, const plane &p, int width_a, int width_b, int width_out) {
    const bool first = !p.step_a && !p.row_b, second = !p.step_b && !p.row_a;
    if (!(first || second) || p.step_out != 1 || p.row_out != p.size || p.size >= short_row || p.rows < tile)
        return pair_plane(how.run, p, width_a, width_b, width_out);
    if (how.op == nvarray_logical_and) fill_rows(p, first, [](uint a, uint b) { return a & b; });
    else if (how.op == nvarray_logical_or) fill_rows(p, first, [](uint a, uint b) { return a | b; });
    else fill_rows(p, first, [](uint a, uint b) { return a ^ b; });
}

}  // namespace

bool nvarray_change_few(double *numbers, const double *other, Py_ssize_t step, Py_ssize_t size, int op) noexcept {
    double answers[nvarray_few];
    const kernel loop = size <= short_run ? brief_loop(op, 0, 0) : track(op, 0, 0);
    if (watched(op, [&] { loop(numbers, 1, other, step, answers, size); })) return false;
    std::memcpy(numbers, answers, size * 8);
    return true;
}

int nvarray_calculate_run(const void *left, int left_kind, Py_ssize_t left_step,
                          const void *right, int right_kind, Py_ssize_t right_step,
                          void *out, int out_kind, Py_ssize_t size, int op,
                          nvarray_loop loop) noexcept {
    if (op == nvarray_logical_or || op == nvarray_logical_and) {
        // One number can settle every answer.
        const bool settles = op == nvarray_logical_or;
        if ((!left_step && is_true(left, left_kind) == settles) ||
            (!right_step && is_true(right, right_kind) == settles)) {
            if (size) std::memset(out, settles, size);
            return 0;
        }
    }
    const auto run = [&] {
        if (loop)
            loop(left, left_step, right, right_step, out, size);
        else if (size <= short_run && op < nvarray_floor_divide)
            brief_loop(op, left_kind, right_kind)(left, left_step, right, right_step, out, size);
        else if (size <= short_run && op >= nvarray_maximum)
            nvarray_extreme_loop(op, left_kind, right_kind, true)(
                left, left_step, right, right_step, out, size);
        else if (size < shared_run || left_step != 1 || right_step != 1 || !shares(op, left_kind, right_kind) ||
                 !nvarray_share(track(op, left_kind, right_kind), left, 1, 8, right, 1, 8, out, 8, size))
            track(op, left_kind, right_kind)(
                left, left_step, right, right_step, out, size);
    };
    if (reports(op, left_kind, right_kind, out_kind)) return watched(op, run);
    run();
    return 0;
}

int nvarray_calculate(const nvarray_side *left, const nvarray_side *right,
                      void *out, int out_kind, const Py_ssize_t *out_steps,
                      const Py_ssize_t *dims, int ndim, int op,
                      nvarray_loop loop) noexcept {
    if (op >= nvarray_logical_and && op <= nvarray_logical_xor) {
        const Py_ssize_t count_a = repeated(*left, dims, ndim), count_b = repeated(*right, dims, ndim);
        if (count_a && count_b) {
            const truths a(*left, count_a, dims, ndim), b(*right, count_b, dims, ndim);
            if (a.room && b.room) {
                pair_walk(beside{track(op, 2, 2), op}, &a.side, &b.side, out, 1, out_steps, dims, ndim);
                return 0;
            }
        }
    }
    const auto run = [&] {
        if (!loop && shares(op, left->kind, right->kind))
            return pair_walk(sharing{track(op, left->kind, right->kind)}, left, right, out, 8, out_steps, dims, ndim);
        pair_walk(loop ? loop : track(op, left->kind, right->kind), left, right, out, out_kind == 2 ? 1 : 8,
                  out_steps, dims, ndim);
    };
    if (reports(op, left->kind, right->kind, out_kind)) return watched(op, run);
    run();
    return 0;
}
#endif

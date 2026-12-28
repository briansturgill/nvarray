// Time every operation of the shared loops. test_vector_speed.py builds this twice, with
// vector code and without, and compares what the two print: a name and nanoseconds.
// Names on the command line limit it to those.
#include "calculate.h"
#include "choose.h"
#include "compare.h"
#include "fold.h"
#include "move.h"
#include "norm.h"
#include "product.h"
#include "random.h"
#include "range.h"
#include "single.h"

#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <set>
#include <string>

namespace {

constexpr Py_ssize_t size = 1000, rows = 25, columns = 40;
const char *const kinds[] = {"float", "int", "bool"};

// Room for stepping through every other element. There is nothing special in it, so
// each operation stays on its main track. Every array starts on a cache line: elsewhere
// a loop can take twice as long, and the two programs need not agree on where that is.
struct numbers {
    alignas(64) double floats[2 * size];
    alignas(64) int64_t ints[2 * size];
    alignas(64) unsigned char bools[2 * size];
    explicit numbers(uint64_t seed) {
        for (Py_ssize_t i = 0; i < 2 * size; ++i) {
            seed = seed * 6364136223846793005u + 1442695040888963407u;
            ints[i] = int64_t(seed >> 60) + 1;
            floats[i] = double(seed >> 40) / 1048576.0 + 0.5;
            bools[i] = seed >> 63;
        }
        bools[0] = 1;
    }
    const void *of(int kind) const {
        if (kind == 0) return floats;
        if (kind == 1) return ints;
        return bools;
    }
};

const numbers left(1), right(2);
alignas(64) double output[2 * size];

std::set<std::string> wanted;

template<class Run> void show(const std::string &name, Run run) {
    if (!wanted.empty() && !wanted.count(name)) return;
    using clock = std::chrono::steady_clock;
    const auto time = [&](int times) {
        const auto start = clock::now();
        for (int i = 0; i < times; ++i) run();
        return std::chrono::duration<double, std::nano>(clock::now() - start).count();
    };
    // Windows counts in steps of 100 ns, so a batch has to be much longer.
    int times = 8;
    while (time(times) < 10000) times *= 2;
    double best = 1e30;
    for (int batch = 0; batch < 40; ++batch) best = std::min(best, time(times) / times);
    std::printf("%s\t%.1f\n", name.c_str(), best);
}

// The layouts two operands can come in.
struct layout { const char *name; Py_ssize_t a, b; };
const layout layouts[] = {{"array array", 1, 1}, {"array number", 1, 0}, {"number array", 0, 1}, {"stepped array", 2, 1}};

void calculations() {
    const char *const names[] = {"add", "subtract", "multiply", "divide", "and", "or", "xor", "shift_left", "shift_right",
                                 "logical_and", "logical_or", "logical_xor", "floor_divide", "remainder", "power",
                                 "maximum", "minimum", "fmax", "fmin", "copysign"};
    for (int op = nvarray_add; op <= nvarray_copysign; ++op)
        for (int a = 0; a < 3; ++a)
            for (int b = 0; b < 3; ++b) {
                const bool bitwise = op >= nvarray_and && op <= nvarray_shift_right;
                const bool logical = op >= nvarray_logical_and && op <= nvarray_logical_xor;
                const bool shift = op == nvarray_shift_left || op == nvarray_shift_right;
                const bool any_float = a == 0 || b == 0, both_bool = a == 2 && b == 2;
                if ((bitwise || op == nvarray_power) && any_float) continue;
                if (op == nvarray_subtract && both_bool) continue;
                const int kind = logical ? 2 : op == nvarray_divide || op == nvarray_copysign || any_float ? 0
                    : both_bool && !shift && (op < nvarray_floor_divide || op >= nvarray_maximum) ? 2 : 1;
                for (const layout &way : layouts)
                    show(std::string(names[op]) + " " + kinds[a] + " " + kinds[b] + ", " + way.name, [&] {
                        nvarray_calculate_run(left.of(a), a, way.a, right.of(b), b, way.b, output, kind, size, op, nullptr);
                    });
            }
}

void comparisons() {
    const char *const names[] = {"less", "less_equal", "equal", "not_equal"};
    for (int op = 0; op < 4; ++op)
        for (int a = 0; a < 3; ++a)
            for (int b = 0; b < 3; ++b)
                for (const layout &way : layouts)
                    show(std::string(names[op]) + " " + kinds[a] + " " + kinds[b] + ", " + way.name, [&] {
                        nvarray_compare_run(left.of(a), a, way.a, right.of(b), b, way.b,
                                            reinterpret_cast<unsigned char *>(output), size, op);
                    });
}

void singles() {
    const char *const names[] = {"negative", "absolute", "positive", "invert", "sign", "sqrt", "floor", "ceil", "trunc",
                                 "rint", "isnan", "isinf", "isfinite", "isneginf", "isposinf", "signbit", "logical_not"};
    const Py_ssize_t dims[] = {size}, packed[] = {1};
    for (int op = nvarray_negative; op < nvarray_library; ++op)
        for (int kind = 0; kind < 3; ++kind) {
            if ((op == nvarray_negative && kind == 2) || (op == nvarray_invert && kind == 0)) continue;
            if (op >= nvarray_floor && op <= nvarray_trunc && kind != 0) continue;
            const int result = op >= nvarray_is_nan ? 2 : op == nvarray_square_root ? 0 : kind;
            for (Py_ssize_t step = 1; step <= 2; ++step) {
                const nvarray_side side = {left.of(kind), kind, {step, 0, 0, 0}};
                show(std::string(names[op]) + " " + kinds[kind] + (step == 1 ? ", array" : ", stepped"),
                     [&] { nvarray_single(&side, output, result, packed, dims, 1, op, nullptr); });
            }
        }
}

void folds() {
    const char *const names[] = {"sum", "product", "min", "max", "all", "any", "count"};
    const char *const ways[] = {"", ", down the columns", ", along the rows", ", everything"};
    const Py_ssize_t dims[] = {rows, columns};
    for (int op = nvarray_fold_sum; op <= nvarray_fold_count; ++op)
        for (int kind = 0; kind < 3; ++kind)
            for (unsigned folded = 1; folded <= 3; ++folded) {
                // The first answer would settle the rest.
                if ((op == nvarray_fold_all || op == nvarray_fold_any) && kind == 2) continue;
                const nvarray_side side = {left.of(kind), kind, {columns, 1, 0, 0}};
                show(std::string(names[op]) + " " + kinds[kind] + ways[folded], [&] {
                    nvarray_fold(&side, dims, 2, folded, kind == 0 ? 0 : 1, output, op, nullptr);
                });
            }
}

void conversions() {
    const Py_ssize_t dims[] = {size}, packed[] = {1};
    for (int from = 0; from < 3; ++from)
        for (int to = 0; to < 3; ++to) {
            if (from == to) continue;
            const nvarray_side side = {left.of(from), from, {1, 0, 0, 0}};
            show(std::string("convert ") + kinds[from] + " " + kinds[to] + ", array",
                 [&] { nvarray_convert(&side, output, to, packed, dims, 1); });
        }
}

void choices() {
    const Py_ssize_t dims[] = {size}, packed[] = {1};
    const nvarray_side test = {left.of(2), 2, {1, 0, 0, 0}};
    for (int a = 0; a < 3; ++a)
        for (int b = a; b < 3; ++b)
            for (Py_ssize_t step = 0; step <= 1; ++step) {
                const nvarray_side yes = {left.of(a), a, {1, 0, 0, 0}}, no = {right.of(b), b, {step, 0, 0, 0}};
                show(std::string("where ") + kinds[a] + " " + kinds[b] + (step ? ", array array" : ", array number"),
                     [&] { nvarray_choose(&test, &yes, &no, output, a, packed, dims, 1); });
            }
    const nvarray_side a = {left.of(0), 0, {1, 0, 0, 0}}, b = {right.of(0), 0, {1, 0, 0, 0}};
    show("isclose float float, array array", [&] {
        nvarray_is_close(&a, &b, reinterpret_cast<unsigned char *>(output), packed, dims, 1, 1e-5, 1e-8, false);
    });
}

void products() {
    const Py_ssize_t one[] = {1}, few[] = {3}, square[] = {25}, lines[] = {rows};
    for (int kind = 0; kind < 3; ++kind) {
        const std::string name = std::string(" ") + kinds[kind];
        const nvarray_side a = {left.of(kind), kind, {}}, b = {right.of(kind), kind, {}};
        show("dot" + name + ", vectors", [&] { nvarray_product(&a, one, 0, 1, &b, one, 0, 1, size, kind, output); });
        const nvarray_side matrix = {left.of(kind), kind, {25, 0, 0, 0}}, other = {right.of(kind), kind, {1, 0, 0, 0}};
        const nvarray_side narrow = {left.of(kind), kind, {3, 0, 0, 0}};
        show("dot" + name + ", 25 x 25", [&] {
            nvarray_product(&matrix, square, 1, 1, &other, square, 1, 25, 25, kind, output);
        });
        show("dot" + name + ", 25 x 3 and 3 x 3", [&] {
            nvarray_product(&narrow, square, 1, 1, &other, few, 1, 3, 3, kind, output);
        });
        const nvarray_side row = {left.of(kind), kind, {columns, 0, 0, 0}}, match = {right.of(kind), kind, {columns, 0, 0, 0}};
        show("vecdot" + name, [&] { nvarray_paired_product(&row, 1, &match, 1, lines, 1, columns, kind, output); });
        if (kind == 2) continue;
        const nvarray_side three = {left.of(kind), kind, {3, 0, 0, 0}}, more = {right.of(kind), kind, {3, 0, 0, 0}};
        const Py_ssize_t vectors[] = {300};
        show("cross" + name, [&] { nvarray_cross(&three, 3, 1, &more, 3, 1, vectors, 1, kind, output); });
        const nvarray_side whole = {left.of(kind), kind, {columns, 1, 0, 0}};
        const Py_ssize_t dims[] = {rows, columns};
        for (unsigned folded = 1; folded <= 3; ++folded)
            for (bool squares : {false, true})
                show(std::string(squares ? "root of squares" : "absolute sums") + name + ", folded " + std::to_string(folded),
                     [&] { nvarray_norm_sums(&whole, dims, 2, folded, squares, output); });
    }
}

void creations() {
    int64_t *whole = reinterpret_cast<int64_t *>(output);
    show("range int", [&] { nvarray_int_range(whole, size, 3, 2); });
    show("range float", [&] { nvarray_float_range(output, size, 0.5, 0.25); });
    const double first[8] = {}, last[8] = {1, 2, 3, 4, 5, 6, 7, 8};
    double steps[8];
    show("spread, 8 lines", [&] { nvarray_spread(output, 1, 125, 8, first, last, steps, 124, true); });
    static nvarray_random_engine engine;
    show("random float", [&] { nvarray_random_real(engine, output, size, -1.0, 1.0); });
    show("random int", [&] { nvarray_random_int(engine, whole, size, 0, 9); });
}

}  // namespace

int main(int count, char **names) {
    wanted.insert(names + 1, names + count);
    calculations();
    comparisons();
    singles();
    folds();
    conversions();
    choices();
    products();
    creations();
}

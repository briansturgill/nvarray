# Learn vectorization with nvarray

Start by getting the compiler to vectorize a portable loop. Then write the
same loop with NEON intrinsics. The portable version gives you a baseline
to compare against before you add architecture-specific code.

## 1. Start with the common path

Use an elementwise operation on contiguous arrays, such as squaring every
element. In Cython, use typed pointers so the C++ compiler sees the loads,
arithmetic, and stores. Look for things that can affect vectorization,
including dependencies between iterations, overlapping buffers, and strides.
[Arm’s autovectorization course](https://learn.arm.com/learning-paths/cross-platform/loop-reflowing/)

Save the exercise below as `square.cpp` and compile it with GCC on ARM64.
`-S` emits assembly, and `-fopt-info-vec-all` reports what GCC vectorized
and where it ran into obstacles.
[GCC’s compiler diagnostics](https://gcc.gnu.org/onlinedocs/gcc-13.3.0/gcc/Developer-Options.html)

```sh
g++ -std=c++17 -O3 -fopt-info-vec-all -S square.cpp -o square.s
g++ -std=c++17 -O3 -fno-tree-vectorize -S square.cpp -o square-scalar.s
```

Find `square_portable` in both outputs. GCC 13.3 on ARM64 reported
16-byte vectors and emitted `fmul v0.2d`, which multiplies two doubles in
parallel. With autovectorization disabled, it emitted `fmul d0`, which
multiplies one double. A common kernel can already be running NEON
instructions even when its source is an ordinary loop.

GCC also reported that it made separate paths because the buffers could
alias. Look for the check before the vector loop. The exercise allows
separate buffers and exact in-place squaring. An overlap where the output
starts partway into the input can make one iteration change a later input.

## 2. Write the same loop with NEON

The explicit loop loads two doubles with `vld1q_f64`, squares them with
`vmulq_f64`, and stores them with `vst1q_f64`. The ordinary loop at the
end handles an odd length. Inspect `square_neon` in `square-scalar.s` to
see the two-lane multiply even with compiler autovectorization disabled.
[Arm’s intrinsics guide](https://support.arm.com/documentation/102467/0201/Overview) · [Intrinsic reference](https://arm-software.github.io/acle/neon_intrinsics/advsimd.html)

nvarray uses the same pattern. Its NEON helper returns the number of
elements it processed. The common loop starts there, so it covers the
tail or the whole array when the helper returns zero.
[Common square loop](nvarray/_predicates.pxi#L287) · [NEON helper](nvarray/_platform.pxi#L541)

Check the results and time the portable and explicit loops with the same
inputs before deciding whether a specialization helps. Follow the project’s
common-first order when applying the exercise to a real kernel.
[Optimization policy](AGENTS.md)

## Exercise

```cpp
#include <cstddef>

#if defined(__aarch64__) && defined(__ARM_NEON)
#include <arm_neon.h>
#endif

// The buffers may be disjoint or the same buffer for in-place squaring.
extern "C" void square_portable(const double *src, double *dst, std::size_t n) {
    for (std::size_t i = 0; i < n; ++i) {
        dst[i] = src[i] * src[i];
    }
}

extern "C" void square_neon(const double *src, double *dst, std::size_t n) {
    std::size_t i = 0;
#if defined(__aarch64__) && defined(__ARM_NEON)
    for (; n - i >= 2; i += 2) {
        float64x2_t values = vld1q_f64(src + i);
        vst1q_f64(dst + i, vmulq_f64(values, values));
    }
#endif
    for (; i < n; ++i) {
        dst[i] = src[i] * src[i];
    }
}

#ifdef SQUARE_CHECK
#include <array>
#include <cassert>
#include <cstdio>

int main() {
    std::array<double, 18> input{};
    for (std::size_t i = 0; i < input.size(); ++i) {
        input[i] = static_cast<double>(i) * 0.375 - 2.0;
    }
    for (auto square : {square_portable, square_neon}) {
        for (std::size_t n = 0; n < input.size(); ++n) {
            auto in_place = input;
            std::array<double, 18> output;
            output.fill(-1.0);
            square(input.data(), output.data(), n);
            square(in_place.data(), in_place.data(), n);
            for (std::size_t i = 0; i < input.size(); ++i) {
                const double expected = input[i] * input[i];
                assert(output[i] == (i < n ? expected : -1.0));
                assert(in_place[i] == (i < n ? expected : input[i]));
            }
        }
    }
    std::puts("Both loops passed for lengths 0 through 17 and in-place output.");
}
#endif
```

Run the correctness checks for lengths 0 through 17 and for in-place
output.

```sh
g++ -std=c++17 -O3 -DSQUARE_CHECK square.cpp -o square-check
./square-check
```

After squaring, try a `where`-style loop for masks and selection, then a dot
product for reductions. Those exercises add one new idea at a time.

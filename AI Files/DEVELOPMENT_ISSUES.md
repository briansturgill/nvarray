# Handoff 'phrase'

Read DEVELOPMENT_ISSUES.md and the machine's `benchmarks/CURRENT_BENCHMARK_<arch>_<platform>.md` before optimizing. Establish the baseline on the target machine. For the Intel and macOS shared math pass, use the [transcendental handoff](TRANSCENDENTAL_HANDOFF.md).

# Development issues and notes

The package version is defined once as `nvarray.__version__`; setuptools
reads it from there for distribution metadata.

## Optimization targets

- Most benchmarks should be at least 1.2× faster than NumPy.
- On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and
  floating-point power operations should be at least 1.25× faster than NumPy.
- For named constructors with at most three elements, including `empty`,
  allow up to 1.05× NumPy's time. Non-small allocations, including `empty`,
  must exceed 1.2× NumPy.
- Aim for parity on `tobytes` and the `tolist*` family.

## Scalar float indexing conversion

A native C loop on Linux ARM64 measured 2.03 ns for `PyFloat_AsDouble`
with a built-in float and 4.39 ns with `np.float64`. An unchecked
`PyFloat_AS_DOUBLE` load took 0.27 ns, excluding the exact-type guard and
indexing dispatch. `PyFloat_FromDouble` plus an immediate decref took
9.77 ns.

Handle exact-int 1D reads before memoryview and slice dispatch, and box a
direct double load for float storage. For scalar writes, check the
read-only flag directly and use an exact-float guard before the
`PyFloat_AS_DOUBLE` store. Both paths reuse the stride-aware offset and
bounds checks. Other assignment values retain the ordinary conversion path.

On Linux ARM64 with CPython 3.15.2, the shuffled 10,000-index case in
`testing_index.py` went from 22.99 to 19.45 ns/read, 20.76 to 8.89 ns/write,
and 53.02 to 36.29 ns for `+=`. The subset of timed operations used the
same preallocated 100,000-element container and seven repeats of 100,000
operations before and after the change.

Two full runs per build in reversed build order showed a flat median
nvarray runtime. The largest repeatable changes in the full report came
from single-call cases. Recheck those rows with batched `timeit` on the
same inputs: the apparent 16.5% broadcast-output logical XOR regression
shrank to 0.2%, and the apparent 16.6% in-place integer XOR gain did not
reproduce. Keep the standalone scalar benchmark for the actual fast path.

A temporary int64 prototype loaded the native value directly and cast exact
Python integers to `int64_t` before the store, bypassing the generic
`int(value)` conversion. Cython still checked overflow before writing.
Compared with the float-only build on Linux ARM64, 10,000-index int64
timings fell from 17.08 to 15.78 ns/read, 14.73 to 9.31 ns/write, and
40.90 to 32.70 ns for `+=`. Float timings moved by at most 5% in either
direction across the 1,000- and 10,000-index cases. Boolean reads and
writes slowed by about 6% at 1,000 indices and under 2% at 10,000.

The three-dtype implementation checks float, int64, then bool. Return a
Boolean from the native byte comparison so Cython generates direct Python
Boolean boxing without an intermediate Python integer. Exact Boolean
stores compare the object with True and write a normalized byte. Other
values still go through the existing conversion.

Four alternating runs per build on Linux ARM64 compared the three-dtype
path with the float-only build at 100, 1,000, 10,000, and 100,000 indices.
Float assignment was 0.29–0.61 ns slower (3.5–7.1%), while float reads
and `+=` varied in both directions. At 10,000 indices, int64 read,
assignment, and `+=` took 6.5%, 36.6%, and 17.0% less time. Boolean
read, assignment, and `+=` took 56.6%, 36.4%, and 5.7% less time.

In a second alternating comparison with NumPy included, the float
assignment slowdown did not reproduce. At 10,000 indices, the float-only
and three-dtype builds respectively ran 2.23× and 2.24× as fast as NumPy
for reads, 3.05× and 3.08× for assignment, and 2.92× and 2.80× for `+=`.

## Compiler-vectorized contiguous float arithmetic

The existing contiguous float64 add, subtract, and multiply loops already
compile to two-lane NEON instructions with GCC 13.3 on Linux ARM64. Keep the
operation and layout decisions outside the loop so ordinary Cython pointer
loops can serve as the portable kernels. GCC emitted an alias check before
the vector loop in an isolated C++ probe with the same arithmetic.

For 4,096 disjoint elements, the probe measured 0.157–0.166 ns/element
with compiler vectorization, 0.157–0.165 with explicit NEON, and
0.305–0.307 with vectorization disabled. At 262,144 elements the two SIMD
versions were also close. These are inner-loop timings on one ARM64
machine. The probe and the public operations matched NumPy on finite
results, signed zeros, and NaN classification for the tested inputs.

A separate Linux ARM64 build with `-O3 -U__ARM_NEON` exercised the
fallbacks in the full extension while leaving compiler vectorization enabled.
All 161 focused tests passed. Allocating float64 add, subtract, and multiply
matched the tuned build within about 5% at 32, 4,096, and 262,144 elements.
At 262,144 elements, reused-output add and multiply took about 148 and 144 µs
versus 88 and 89 µs in the tuned build. Reused-output subtract stayed near
67 µs in both. Keep the tuned add and multiply paths for output reuse.
The portable smoke test covers arithmetic on contiguous and strided views,
overlapping outputs, indexing, buffer export, iteration, and pickle without
importing NumPy. FreeBSD and Raspberry Pi still need native source builds.

The same portable Linux build passed the full correctness suite (11,455
passed, 37 skipped) and won 1,909 of 1,997 NumPy comparisons, with a 1.98×
median speedup. It won 53 of 54 trig cases and tied the other. Separate
262,144-element arrays over bounded and wide input ranges put portable
trig at 0.972–1.003× NumPy's time on this host. These ratios reflect the
Linux ARM64 math libraries and need native verification on other systems.
The five cases over twice NumPy's time were three 1,024-element `fmin` or
`fmax` cases and two true-division cases. Prioritize portable extrema and
division measurements over replacing the portable trig implementation.

For contiguous `fmin` and `fmax`, specialize the portable tail loop by
operation and use the original sign bits to resolve zero ties on
IEEE binary64. Maximum ANDs the sign bits and minimum ORs them. Splitting
the loop alone did not speed up the extension. The combination cut the
1,024-element cases from roughly 2.0 to 0.85–0.87 µs without a separate
NaN scan. Pre-scanning 128-element blocks for NaNs saved little on
ordinary data and slowed NaN-containing data in an isolated probe.

The full portable rerun won 1,905 of 1,997 cases at a 1.98× median.
Only `divide`, `true_divide`, and `fmin.different` exceeded twice
NumPy's time, at 2.10×, 2.14×, and 2.05× respectively. Larger
32,768-element extrema still took about 2.7× NumPy's time in focused
tests. All 11,455 correctness tests passed in both builds. A separate
old/new portable comparison matched result bits and exception flags
for zeros, subnormals, infinities, and quiet and signaling NaNs across
four rounding modes and exact output aliasing.

The ordinary portable division loop already generates packed hardware
division. Benchmark the zero-divisor scan separately before changing the
quotient loop. Four independent integer accumulators cut a GCC ARM64
probe's 1,024-element scan from 283 to 164 ns. A bitwise check retains
both signed-zero cases without comparing signaling NaNs as floats.
In the extension, the four-accumulator fallback reduced portable
1,024-element true division from 969 to 685 ns with allocation and from
639 to 497 ns with a reused output. At 262,144 elements it reduced the
allocating case from 218 to 143 µs. The tuned 1,024-element path remained
near its previous timing. Keep the existing NEON screening before the
portable tail.
All 1,997 comparisons in the full portable rerun landed within twice
NumPy's time. NV Array won 1,907 cases with a 2.00× median speedup. The
1,024-element divide and true-divide rows reached 1.47× and 1.45× NumPy's
time. Separate large-array probes still show slower allocation and
extrema paths, so the 2× limit applies to the full benchmark fixtures.

For an ARM64 build that exercises portable kernels, explicitly guard
`arm_neon.h` and its callers on `__ARM_NEON`. Clang rejects the header
when that macro is undefined, even on an ARM64 target. The integer
min/max and square helpers now use their existing fallbacks in that
configuration.

Clang 18 on Linux ARM64 omits GCC's `__FLOAT_WORD_ORDER__` macro, so
the binary64 guard routes several operations through generic fallbacks.
Both ordinary and portable Clang builds passed 11,461 tests with this
guard and reached median speedups of 1.90× and 1.86× against NumPy.
A checked Clang-specific binary64 override made four extrema tests
fail on spurious invalid flags for quiet NaNs. Mask NaNs on both sides
before the floating compare in contiguous minimum and maximum. Select
the original operand bits to preserve payloads and ties, and record
signaling NaNs explicitly with left-NaN precedence. The NEON block
screen must check both operands. This lets the checked little-endian
AArch64 Clang override run with 11,467 tests passing both with and
without the handwritten NEON paths.

Use the same bitwise extrema helper for the contiguous tail and
broadcast rows. GCC's original broadcast compare could raise invalid
for a quiet right NaN. Masking both inputs in both paths keeps flags
independent of layout.

For quiet minimum and maximum, check the quiet bit of the selected result
once. If either input is NaN, the selected result is NaN. In a Clang ARM64
kernel probe this cut the 1,536-element loop from about 1.15 to 0.97 µs.
Using literal unit strides alone had little effect. Clang already emitted
a vectorized unit-stride loop from the runtime-stride version.

Scalar broadcast is different: a runtime stride of zero missed Clang's
vectorized unit-stride branch. Supplying literal zero and one strides to
the inline loop gave the compiler an invariant scalar and consecutive
loads. The 1,536-element kernel probe fell from 1.88 to 0.73 µs.
In the public Clang portable calls, reusing a 512-by-3 output with a
scalar fell from about 2.0 to 1.0 µs in either operand order. At
32,769 elements it fell from about 40 to 20 µs.

The same bit-masking approach for `fmin` would also need signed-zero tie
handling and must check the discarded NaN for signaling. A separate Clang
kernel probe took about 1.27 µs for 1,024 values versus 0.85 µs for the
existing comparison loop. Both loops vectorized.

An integer ordering key can select the smaller binary64 value, including
the negative zero on a signed-zero tie. Keep the regular float handling for
NaNs and subnormals. This still lost in a 1,024-element ARM64 `fmin` probe:
GCC took 1.34 µs versus 0.61 µs for the existing loop, and Clang took
2.01 µs versus 0.80 µs. Sparse special values gave similar results.

Use the existing typed `where` loop on Clang Linux ARM64 when both inputs have
the same unit stride in either direction and the condition has unit stride.
The handwritten two-element gather took about 6 µs on the 48-by-64 int64
reversed-row fixture. The typed loop took 1.5 µs with forward columns
and 2.0 µs with reversed columns, and reduced reversed float64 columns
from 6.0 to 2.4 µs. GCC performed better with the gather on these layouts.

Clang on ARM64 with libstdc++ 13 did not fold the long-double logarithms
used by `generate_canonical` to count MT19937 draws. Reproduce that
library's two-draw double calculation and clamp at the upper endpoint
only for this toolchain. The tested seeded streams matched bit for bit
across four rounding modes, including interleaved integer draws.
The 1,024-value `rand` and `uniform` calls fell from about 350 µs to
about 6 µs in focused Clang timings.

For portable signed right shift, clamp the unsigned count to 63 and XOR
with a sign mask before and after the unsigned shift. This preserves the
sign-filled result for negative and oversized counts and avoids an
implementation-defined signed shift. Clang ARM64 vectorized the resulting
loop and cut the 1,024-element probe from roughly 770 to 290 ns. GCC
already optimized the existing loop and measured about 310 ns in either
form. In the Clang portable extension, the 1,024-element operator fell
from 1.15 µs to 0.41 µs, and the reused-output call from 1.62 µs to
0.90 µs. Signed input extremes, boundary counts, strided views, and
in-place output matched NumPy.

The final Linux ARM64 builds passed 11,467 tests each, with 37 skipped.
With handwritten NEON disabled, Clang won 1,891 of 1,997 NumPy comparisons
at a 2.00× median speedup and GCC won 1,904 at 1.88×. The tuned builds
won 1,978 at 2.19× on Clang and 1,990 at 2.14× on GCC. The only rows
above twice NumPy's time were three 1,024-element `fmin` or `fmax`
cases on portable Clang. Pin the checkout on the Python import path
when benchmarking temporary builds from the same virtual environment,
and verify the loaded extension before timing. FreeBSD and Raspberry Pi
still need native validation.

For repeated integer data, stable counting sort can replace the indirect
comparison sort used by `argsort` and the indexed forms of `unique`.
Bound the bucket table and reject wide ranges during the initial scan.
Compute range widths with unsigned subtraction, including at both int64
limits. Cache bucket indices and visit the logical input order when writing
the permutation so negative strides and equal values retain their ordering.

Clang's elementwise square-root builtin vectorizes without the scalar libm
call's errno check. Screen each block by integer bits before using it so
negative values and NaNs retain the existing libm behavior. A Linux ARM64
probe at 3,072 ordinary values fell from 1.99 to 1.32 µs with screening.
GCC's local no-math-errno attribute did not vectorize the corresponding
loop on this host, and the extra scan made it slower.

On ARM64 libstdc++ 13, `std::mt19937` uses a 64-bit storage type for
32-bit state words. Instantiate the same recurrence with the library's
MT19937 constants and exact-width storage. The isolated 1,024-value
generator took about 2.55 instead of 2.9 µs on GCC and Clang.

For mixed float64/int64 output with a repeated three-value row, dispatch
the arithmetic or comparison once and keep the fixed-width row iteration
inside the typed kernel. Preserve logical operand and write order so the
same loop accepts reversed input rows and strided outputs.

For the portable infinite-order vector norm, combine the existing
magnitude guard and the min/max reduction. IEEE binary64 magnitude bits
sort in numeric order for these values. Reduce and validate in one
integer loop, and defer exceptional inputs to the existing fallback.
At 512 elements the isolated maximum loop fell from about 900 to 190 ns
on Clang and 700 to 330 ns on GCC.

For float logical AND and XOR, signaling NaNs occupy one unsigned range
between infinity and the first quiet NaN. One unsigned subtraction and
comparison replaces the two bit tests per operand. The 1,024-element
kernel probe saved about 12–24% on ARM64, retaining AND's left-to-right
signaling rule.

Masking the shift count before the integer left shift also vectorized,
but took roughly 197 ns versus 177 ns for the existing Clang loop.
Inspect the built extension as well: Cython's two signed comparisons
generated vector narrow/widen operations in the actual left-shift kernel.
An unsigned count comparison handles negatives and counts of 64 or more
in one check and exposes the simpler loop. The 1,024-element public
operator fell from 675 to 299 ns on common Clang. Counts from int64
minimum through int64 maximum matched NumPy on contiguous, reversed,
and strided inputs, including in-place output. OR-reducing square-root
block bits instead of testing each lane saved only about 7% on a narrow
positive input range and can classify ordinary values as exceptional.

For a Boolean concatenation block, load the array offset before the
byte-normalization loop. A `char *` store can alias the array metadata,
so loading the offset in that loop can stop the compiler from vectorizing.
With local pointers the 1,536-byte ARM64 probe went from 0.56–0.72 µs
to 0.02–0.04 µs for forward and reversed reads on both compilers.

An unsigned ordering key worked for Clang's scalar-result NaN-ignoring
reduction, where one result can be converted back after the scan. Assign
quiet NaNs the reduction identity, restore the first zero's sign on a
zero result, and keep the existing float fallback for subnormals and
signaling NaNs. At 1,024 values the Clang ARM64 probe fell from 2.81
to 0.65 µs. The same rewrite slowed GCC from 0.58 to 1.20 µs.

Focused Clang common-path calls at 1,024 values measured roughly 0.8 µs
for `nanmin` and `nanmax` after the change. Result bits, warnings, and
exception flags matched the prior build across four rounding modes,
including signed zeros, infinities, quiet/signaling NaNs, and subnormals.

The next full common-path pass met 1,850 of 1,997 targets with Clang
and 1,847 with GCC, up from 1,794 and 1,787. Median speedups over
NumPy were 2.08× and 2.05×. The Clang 512-element `unique(return_index=True)`
row went from 17.43 to 4.09 µs, and the reversed mixed broadcast division
row from 4.10 to 1.20 µs. The two new compiler-vectorized square-root
layouts improved on Clang, with the contiguous case at 1.38 µs, and
GCC retained its prior square-root kernel.

The corresponding tuned runs met 1,955 targets on Clang and 1,979 on
GCC, with median speedups of 2.18× and 2.17×. All four builds passed
11,483 tests with 37 skipped. The seeded random streams matched the
prior builds across four rounding modes and the tested int64 ranges.

Run `python -m benchmarks.full_benchmark --common` to build the common
kernels in a temporary checkout and run the complete benchmark. It writes
`benchmarks/COMMMON_FULL_BENCHMARK_<arch>_<platform>.md`.

Use `NVARRAY_COMMON_KERNELS` to select the portable implementation while
preserving compiler auto-vectorization and feature detection for portable
code. On x86-64, undefining ARM NEON leaves the SSE2 and system vector math
paths enabled. The benchmark checks both the extension's checkout and its
build mode before timing. On ARM64, the flag also excludes architecture or
toolchain-specific paths that the previous NEON-only switch could leave
enabled, so those older reports can measure different kernels.

The first paired runs with this switch used CPython 3.15.2, NumPy 2.5.5,
and Cython 3.3.2. Linux x86-64 on the Core i5-8279U with GCC 11.4 met
1,845 of 1,997 targets natively and 1,729 with common kernels. The median
speedups were 2.56× and 2.48×, respectively. Linux ARM64 with GCC 13.3
met 1,980 targets natively and 1,862 with common kernels, with median
speedups of 2.28× and 2.14×. Both builds passed the functional suite on
each host.

Elementwise float64 `minimum` and `maximum` at 1,024 elements leave a
gap on both hosts. On x86-64, `minimum` took 594 ns natively and
5,355 ns with common kernels. On ARM64 it took 324 ns and 724 ns.
NumPy took 655–668 ns and 456–470 ns on the respective hosts. These are
single full runs with matching fixtures. Repeat focused timings before
evaluating a kernel change.

For contiguous elementwise `minimum` and `maximum`, screen both inputs in
128-element blocks using the binary64 bits. The compiler can optimize a
plain compare-and-select loop for blocks with ordinary values, including
signed zeros. When the screen sees a subnormal, infinity, or NaN,
run the existing bit-preserving loop over the remaining elements. A
prototype that screened every block raised the ARM64 reused-output
1,024-element `minimum` case from about 0.66 µs to 1.12 µs with one quiet
NaN per block. Falling back for the rest of the row avoids that repeated
screening cost. With a quiet NaN at the start of the row, the final
version still costs about 0.04–0.07 µs extra on ARM64 and 0.20 µs extra
on x86-64 in the reused-output case.

Using the same compilers and Python environment as the paired baseline,
the portable 1,024-element allocating `minimum` and `maximum` calls fell
from 5.36 µs each to 1.05 and 0.97 µs on x86-64, and from 0.715 and
0.718 µs to 0.663 µs each on ARM64. NumPy took about 0.70 µs on x86-64
and 0.45 µs on ARM64, so both cases still miss the 1.2× target. The
full runs met 1,847 native and 1,732 common targets on x86-64, and 1,982
native and 1,871 common targets on ARM64, out of 1,997 comparisons each.
The native and common builds passed the full functional suite on both
hosts. The regression fixture covers operand bits and exact output aliasing
across a block boundary.

Standalone single-pass C++ probes on the same GCC toolchains compared
combined-exponent branching, 32-bit NaN masks with conditional or bitwise
selection, and branching on the classified NaNs. All matched the block
kernel's output bits and signaling-NaN decision on the probe fixtures.
On ARM64 the best single pass took 772 ns versus 640 ns for blocking on
1,024 finite values and 25.6 µs versus 16.9 µs on 32,768. On x86-64
the combined-exponent branch took 1,010 ns versus 947 ns on 1,024 finite
values and 1,123 ns versus 5,431 ns with a NaN every 128 entries, but it
took 6,627 ns versus 5,432 ns when every value was NaN. None of these
variants warranted replacing the portable block loop across both hosts.

The 512 × 3 reused-output benchmarks use a scalar bound, so the earlier
contiguous pair optimization did not reach them. Reuse the same screened
loop with literal strides of 0 and 1 for the scalar and array. In the
first focused extension runs, a right scalar `minimum` took 8.13 → 0.94 µs
on x86-64 and 0.88 → 0.67 µs on ARM64. A NaN at the start uses the prior
bit-preserving loop with one block of additional screening.

An eight-lane reduction prototype fused the special-value screen with
the min/max accumulation. In the full extension it cut the portable ARM64
1,024-element finite `min` from 869 to 637 ns, but increased x86-64
from 1,047 to 1,168 ns. A NaN in the last lane caused a second scan and
raised ARM64 time from 1.59 to 2.27 µs and x86-64 time from 2.76 to
3.78 µs. That fused reduction was discarded.
Keeping the existing checks and moving just the eight-lane accumulation
to C++ also failed to improve both hosts. It left the ARM64 1,024-element
case near 0.84 µs and raised x86-64 `min` from 1.04 to 1.30 µs, so the
existing reduction remains in use.

One portable zero-divisor scan prototype ORed the low 32 bits with the
sign-cleared high 32 bits before testing for zero. Eight independent
32-bit accumulators gave GCC a simpler vectorization pattern. On
1,024 finite divisors the standalone probe moved from 159 to 142 ns
on ARM64 and 371 to 237 ns on x86-64 versus the four 64-bit accumulators.
The predicate still distinguishes both signed zeros from subnormals,
infinities, and NaNs using only integer operations. The change improved
the 1,024-element x86-64 reused-output division from 1.32 to 1.12 µs,
but repeated full-extension measurements on ARM64 rose from 0.50–0.51
to 0.63 µs. The existing guard remains in use.

After extending the floating-point loop to scalar bounds, the ARM64
portable integer `maximum` fixture repeatedly moved from 276–293 ns
to 430–433 ns. The disassembled integer loops had identical instructions
at different addresses. An isolated plain C++ loop probe with eight
elements per iteration took 130 ns versus 210 ns on ARM64 and 506 ns
versus 523 ns on x86-64. A four-element loop helped ARM64 and slowed
x86-64.

The shared eight-element loop measured 235 ns for the ARM64
1,024-element integer `maximum`, versus 273 ns before the scalar-bound
change. On x86-64 it measured 502 ns versus 642 ns. The 32,768-element
ARM64 case was within 2% of the original, and x86-64 improved from
18.1 to 17.2 µs. With the integer loop in place, the portable
512 × 3 reused-output float `minimum` with a scalar on the right measured
0.71 µs versus 0.88 µs on ARM64 and 1.05 µs versus 8.13 µs on x86-64.

Repeated ARM64 timings for the reversed, strided-output 512 × 3 integer
remainder fixture rose from 0.87–0.88 µs to 1.13–1.15 µs after the
extrema changes. It still ran at least 3.2× as fast as NumPy on the
same inputs. The apparent `meshgrid` regression did not repeat.

The largest shared gaps in absolute time in the final portable reports
include the 48 × 64 `arcsinh`, `sinh`, and `log10` fixtures. These
contiguous and reversed cases are near NumPy parity on both hosts
(about 1.01–1.08×), below the 1.2× target. Their inner loops call scalar
libm, so they offer less scope for the loop and dispatch changes used
in this pass.

The final native and common builds each passed 11,529 tests with 37 skips
on Linux ARM64 and 10,605 tests with 961 skips on Linux x86-64. The full
ARM64 benchmarks met 1,976 native and 1,859 common targets. The full
x86-64 benchmarks met 1,855 native and 1,732 common targets. Each report
contained 1,997 NumPy comparisons.

### Windows ARM64 common-path extrema

Separate integer-bit screening from floating-point reduction. For axis 0,
stream rows over a contiguous destination, using strict comparisons to keep
the first zero's sign. For unit-stride axis 1, reuse the four-accumulator
contiguous reducer and restore the first zero in logical order for reversed
rows. NaNs and subnormals retain the original reduction path. These kernels
use ordinary C++ and Cython loops, without compiler- or CPU-specific intrinsics.

On native Windows ARM64 (CPython 3.15.0, NumPy 2.5.5, MSVC 14.51), the
48 × 64 float64 amin/amax cases across both layouts and keepdims settings
fell from 13.5–14.7 µs to 3.7 µs on axis 0 and 4.5–4.6 µs on axis 1.

For two nonzero scalar clip bounds, the same integer screening allows plain
comparisons and stores. Equal values cannot introduce a signed-zero tie at
either bound. Keep the established code for zero bounds, NaNs and subnormals.
At 512 × 3, portable `clip` fell from 6.83 to 2.30 µs with allocating bounds
and from 6.63 to 2.75 µs with a supplied output.

Alternating baseline and final builds in separate processes confirmed the
improvement. Medians of five 10,000-call batches on four matrix extrema
cases were 12.47–13.72 µs before and 3.38–4.56 µs after. The two clip cases
went from 5.96–6.39 µs to 2.20–2.70 µs. The final common chart met 1,736
of 1,997 targets, up from 1,727, and its median speedup rose from 2.08× to
2.20×. The tuned Windows chart met 1,966 targets at a 2.42× median.

Screening both inputs before a plain comparison loop for elementwise
minimum and maximum left the 512 × 3 reused-output cases at about 2.51 µs.
The 1,024-element allocating cases stayed near 1.8–2.0 µs. Keep the
existing single-pass handling of NaN payloads and signaling flags.

The reflected integer division table can be shared across platforms. Scan
for nonzero divisors in [-8, 8] before writing outputs, using unsigned bias
to cover the full int64 range. On Windows ARM64, the portable scan and table
reduced 48 × 64 reflected divmod from 5.8–7.1 µs to 4.4 µs. The tuned
build previously took about 3 µs, so retain a NEON scan shared by ARM64
toolchains and use the same table and writes with either scan.

For array conversion, a second builtin dispatch layer saved only a few ns
on no-copy calls and did not reach the target. A matrix copy layout shortcut
and replacing short calloc requests with malloc plus memset also failed to
give a repeatable material improvement on Windows. These trials were removed.

For contiguous integer power, OR four exponents and check the unsigned
result against 3 before storing any results. A shared unsigned multiply loop
then handles exponents 0–3 and retains modular overflow. The Windows common
1,024-element case took 0.69 µs, close to the former Windows-specific kernel
at 0.66 µs. Keep the established fallback for larger or negative exponents.

Reuse the native length on integer-shape creation so the vector allocator
does not convert it from the shape tuple again. For exact tuple shapes, defer
the temporary list until an axis actually needs index conversion. An
`empty_like` shape override can use an exact input array's stored dtype
directly and allocate without a second public call.

The standalone Windows `zeros(1024)` probe measured 196 ns after removing
redundant private storage initialization. A one-block thread-local cache
for 1–16 KiB zero-filled allocations reduced it to 184 ns versus 224 ns
for NumPy. Reuse only exact byte sizes, clear every acquired block, and
release to the cache only when storage ownership ends. This bounds retained
memory at 16 KiB per thread and leaves exported views holding their storage.

Sharing the same slot with uninitialized allocations, including 64-byte
and larger buffers, also sped up Windows `empty(1024)`. Alternating focused
timings measured 181.5 ns for `zeros(1024)` and 102.9 ns for `empty(1024)`,
versus 224.5 and 132.8 ns for NumPy. Switching from `empty` to `zeros` at
the same size still clears a block before it becomes visible to the caller.

Across three unchanged Windows ARM64 full runs, all 35 measured non-small
creation cases cleared 1.2× using the ratio of per-backend medians. The
closest was `fromiter(1024)` at 1.318×. The resulting ratios were 1.368×
for `zeros(1024)`, 1.479× for `empty(1024)`, and 1.429× for the 8 × 3
`empty_like` shape-override fixture. The `asarray` and `ascontiguousarray`
identity calls and the `copy=False` fixtures remain separate no-copy timings.
Across all comparisons, 1,980 of 1,997 cleared their documented targets.

## Owned array storage

On Linux ARM64 with GCC 13.3, CPython 3.15.2 and NumPy 2.5.5, embedding the
storage descriptor and inline bytes in each owned array eliminated a Python
object from creation. In two focused runs per build, `empty(3)` went from
73–76 ns to 54 ns and `empty(1024)` from 107–109 ns to 86–87 ns. An initial
implementation used Cython `__dealloc__` to release a backing reference on
every view. `a[1]` on a 512 × 3 array regressed from 31–32 ns to 40 ns, and
`list(a)` from 18.2–18.6 µs to 22.6–22.7 µs. In the baseline, neither view
needed a Cython deallocation hook of its own.

A native destructor avoided that hook while retaining the exact backing for
slices and exported buffers. With the same focused fixtures, `empty(3)` took
45–47 ns, `empty(1024)` 81 ns, and `empty_like` for 1,024 elements 65–66 ns
versus 91–93 ns. Row views took 31–33 ns and `list(a)` took 19.1–19.5 µs.
The Python object size on this host grew from 128 to 200 bytes for a view.
An owned array now uses one 200-byte object instead of 128- and 144-byte
objects, excluding shape tuples and any out-of-line data. Keep imported
buffers on a standalone owner and pin the exact backing across explicit
reinitialization. Release a retired backing when its last view or export ends.

The storage layout change also changed GCC's inlining decision for the
ARM64 axis-0 extrema dispatcher. The 48 × 64 float64 min and max fixtures
took 2.76–2.88 µs after inlining versus 2.04–2.16 µs in repeated focused
runs of the pre-change build. Preserving the call boundary on GCC ARM64
restored the fixtures to 2.04–2.15 µs. The same fixture set measured
`prod(1024)` at 1.28–1.29 µs after the fix, compared with 1.29 µs before
the storage change.

The final full benchmarks met 1,979 of 1,997 targets on the native build and
1,867 on the common build. The same-machine native baseline met 1,976.
`empty(1024)` took 135.7 ns before, 109.8 ns in the final native run, and
101.7 ns in the common run. The full native sample flagged descending sort
and argsort for 512 × 3 float64. Focused repeats with those inputs took
4.23–4.27 µs versus 4.28–4.34 µs on the baseline.

Pinned Linux ARM64 indexing timings on the same two builds put one-dimensional
float reads at 21.8 → 22.0 ns and writes at 14.6 → 14.5 ns. A 2D float scalar
read stayed near 566 ns. Three-column row view creation cost 29.5 → 31.3 ns,
and summing one element from each of 512 iterated rows took 24.9 → 26.1 µs.
Gathering 128 elements from a float vector took 298 → 318 ns. Gathering eight
rows from a 512 × 3 float matrix took 125 → 103 ns. Boolean selection and
assignment in the same matrix stayed within 2%. In a cache-sensitive probe,
random scalar reads through 32,768 retained row views took 56 → 60 ns per
read. Random reads from the same number of independent three-element arrays
took 75 → 59 ns per read. These cache-sensitive timings varied across runs.

On the same Linux ARM64 builds, exporting a 1,024-element float vector via
`memoryview` took 114 → 112 ns and `np.asarray` took 189 → 195 ns. NumPy
export of a reversed 512 × 3 view took 196 → 205 ns, with overlap between run
medians. Byte and Python list conversions stayed within 2% in focused runs.
An initial 8% difference for creating and releasing 256 memoryviews of the
same array measured 32.7 → 32.9 µs in dedicated repeats. Batches of 256 NumPy
exports from existing row views or small owned arrays were within 2%.

An interleaved comparison with NumPy 2.5.5 on this host measured nvarray
versus NumPy at 44 versus 89 ns for `empty(3)`, 79 versus 107 ns for
`empty(1024)`, and 31 versus 64 ns for creating a three-column row view.
`sys.getsizeof` reported 216 versus 112 bytes for those row views, excluding
shared backing. One-dimensional float reads took 21 versus 44 ns. Reading
`float(a[i, j])` from a 2D float array took 621 versus 77 ns. The same tuple
read before the storage change took 628 ns in nvarray.

### Two-integer scalar indexing

Dispatch an exact tuple of two Python integers on 2D arrays before the
general selector. Reuse bounds checks and negative-index normalization for
each axis and compute the offset from the cached strides. The result can be
negative for an imported reversed buffer. Keep such an offset distinct from
an error and use the regular scalar assignment conversions.

On Linux ARM64 with GCC 13.3, CPython 3.15.2 and NumPy 2.5.5, repeated focused
timings put a contiguous 2D float read at 669 → 38 ns and a write at
658 → 25 ns. NumPy took 79 and 46 ns respectively. Negative-index reads and
writes through a reversed view improved from 677 → 41 ns and 666 → 27 ns.
Transposed scalar reads took 678 → 38 ns. Single row views and 1D reads
remained near 32 ns in the same runs.

The indexing change moved the common-build AArch64 integer multiply loop
across a 64-byte instruction boundary without changing the instructions.
Repeated GCC 13.3 timings for 1,024 `int64` elements went from 414–431 ns
to 722–739 ns for `multiply`, with a similar result for `*`. The native
full run still measured 432 ns for `multiply`. A `divmod` slowdown in the
common full report did not reproduce in focused timings.

Process four values per iteration in the portable contiguous unsigned
multiply loop, then handle the tail with the same modular arithmetic. This
reduced the common-build fixture to 358–368 ns for `multiply` and 338 ns for
`*`. The final native build took 362 ns for `multiply`. The exact 2D tuple
read and write stayed at approximately 38 ns and 24 ns in both builds.

The final full runs met 1,980 of 1,997 targets on native and 1,854 on common.
The pre-indexing runs met 1,979 and 1,867 respectively. Focused repeats put
common `tobytes(3)` at 107 → 104 ns, `tobytes(1024)` at 216 → 222 ns, and
three-element `concatenate` at 297 → 303 ns. Native spectral norms for the
2 × 8 × 8 fixture took 10.22 → 10.57 µs in the focused repeat.

### Compact views with separate native backing

An isolated prototype moves the storage descriptor and data into one native
block, with independent references for arrays, views, and buffer exports.
This removed the reserved three-element payload from each array object. On
Linux ARM64 (GCC 13.3, CPython 3.15.2, NumPy 2.5.5), a row view shrank from
216 to 160 bytes. Creating and releasing 32,768 views took 85 → 63 ns per
view, and shuffled reads of those retained views took 61 → 54 ns. Single
rows, tuple reads, and exports were close to baseline. The first prototype
used separate thread-local spares for tiny and larger blocks. It measured
`empty(3)` at 44 → 64 ns, a batch of 512 tiny owners at 30 → 54 µs, and
`zeros(1024)` at 127 → 180 ns. The tiny inline payload had a measured benefit
for owning arrays.

A second prototype used Python's small-block allocator for backing below
64 bytes, kept one C-allocated spare per thread for larger buffers, and
aligned the payload of larger allocations to 64 bytes. `empty(3)` took
46 → 58 ns and a batch of 512 tiny owners took 30 → 34 µs. `empty(1024)`
took 78 → 81 ns and `zeros(1024)` took 128 → 143 ns. A native 2D tuple read
stayed at 38 ns and a vector memoryview took 110 → 112 ns. Creating and
releasing 32,768 views took 85 → 69 ns per view, and shuffled reads took
61 → 51 ns. The 160-byte view size was the same as the first prototype.

The compact layout sizes backing by byte count. In the size sweep, an
integer shape of three versus four `float64` elements took 63 versus 87 ns.
Passing prebuilt one-element shape tuples took about 72 ns in both cases.
Keep the existing shape-tuple shortcut for lengths up to three. The storage
allocator needs no three-element cutoff. The selected compact build met
1,979 of 1,997 targets on native and 1,860 on common, versus 1,980 and 1,854
on the prior build. Both full runs kept `zeros(1024)` above 1.2× NumPy.

### Sharing layout tuples across indexed views

On Linux ARM64 (GCC 13.3, CPython 3.15.2, NumPy 2.5.5), the 160-byte
array object understates the cost of indexed views. A five-column row
retains a separate shape tuple, and an indexed 2 × 3 slice retains both
shape and stride tuples. In batches of 131,072 live views, the process's
private resident memory grew by 225 and 289 bytes per view respectively.
Indexing children of one parent can share the layout tuples, as iteration
already does. Populate the cache on demand in the existing reference slot
and keep any foreign buffer owner in the same slot. Clear the cache when
replacing the parent's backing and layout. Views and exports keep their own
references across parent reinitialization.

The first prototype stored a layout tuple for all rows that missed the
existing two- and three-column shortcuts. It reduced both measured
footprints to 161 bytes per view and improved repeated five-column indexing
from 49 to 35 ns. But batches that take one row from each fresh five-column
parent took 128 → 147 ns per row. A native row with unit column stride can
store the child shape tuple directly and reuse the existing `(1,)` stride
tuple, avoiding the additional allocation on the first access.

With that shortcut, the median time for the first five-column view was
122 ns before and after. Repeated five-column indexing took 49 → 31 ns,
reversed five-column indexing 63 → 33 ns, and indexing a 2 × 3 slice
72 → 40 ns. Creating 32,768 indexed 2 × 3 views took 157 → 94 ns per view.
Three-column row creation, two-integer scalar reads, and vector buffer
exports stayed near 32, 39, and 115 ns respectively. The retained size of
the five-column and 2 × 3 views stayed at 161 bytes each. NumPy used 127
and 143 bytes in the same fixtures.

When retaining one child per parent, native contiguous 2D parents reused
the one tuple already needed by the view, with no material size change.
For one 2 × 3 slice per 3D parent, the combined cache tuple raised the
measured view-and-cache cost from 290 to 370 bytes. The cache lives with
the parent and helps when multiple children share it.

Before layout sharing, a forced full garbage collection with 131,072 live
three-column row views took 10.7 ms for nvarray and 2.6 ms for NumPy. With
the same list filled with `None`, both took about 1.9 ms. nvarray row views
are GC-tracked, so measuring allocation alone misses this traversal cost.

Recompiling moved the GCC 13.3 contiguous float degrees loop from
`0x1ec958` to `0x1a9ff8` without changing its operations. The latter loop
crosses a 64-byte instruction boundary. Focused repeats put 1,024-element
`degrees` at 334 → 474 ns, its `rad2deg` alias at 325 → 484 ns, and the
512 × 3 reusable output at 447 → 691 ns. Apparent `around(decimals=2)`
and transpose slowdowns in one full report did not reproduce.

Process four contiguous float values per iteration in the portable degrees
loop and keep the scalar tail. This restored the throughput without changing
the overflow boundary or the strided and integer paths. With that change,
the same three timings were 250, 250, and 358 ns. The prior and final builds
matched result bits, flags, and warnings in 224 comparisons across four
rounding modes, including remainder lengths, reversed views, and overlapping
outputs. Final focused timings put five-column indexing at 48 → 32 ns, a
2 × 3 view at 71 → 41 ns, a 1D scalar read at 21 ns in both builds, and a
native vector `memoryview` at 113 → 112 ns. `memoryview` on a foreign-backed
array took 117 → 120 ns.

The final Linux ARM64 functional run passed 11,527 tests with 37 skips. Full
native and common runs met 1,980 and 1,864 of 1,997 targets, respectively,
versus 1,979 and 1,860 before sharing. The native run measured `empty(1024)`
at 110 ns versus 148 ns for NumPy and `zeros(1024)` at 165 ns versus 201 ns.
The [native chart](../benchmarks/CURRENT_BENCHMARK_aarch64_linux.md),
[common chart](../benchmarks/COMMMON_FULL_BENCHMARK_aarch64_linux.md), and
[native target report](BENCHMARK_TARGETS.md) record the final results.

## README surface repair benchmark

On Linux ARM64 under WSL2 (CPython 3.15.2, NumPy 2.5.5, SciPy 1.18.1),
generate a smooth, noisy height profile with short positive and negative
spikes and write one float64 height per line. Compare the README's exact
program and a version with `numpy as nv`, keeping `loadtxt`, the SciPy filter,
the mask expression, and the Python loop fixed. Both versions produced
bit-identical repaired output and identical masks. The received arrays and
the returned height array shared their buffers across the handoffs.

With imports warm, medians of 11 alternating runs on one CPU gave full
program speedups of 1.10–1.11× for 4,096 through 1,048,576 heights with
about 4% defects, and 1.17× for 65,536 heights with about 21% defects.
On the million-height input, the exact program took 262 ms with NumPy in
both roles and 237 ms with nvarray in the repair pipeline. Module-scope
instrumentation put the repair loop at 191 → 167 ms and file parsing at
about 54 ms in both versions. A fresh process took about 220 ms for either
backend on the smallest input and 502 → 480 ms on the largest input,
including Python startup and imports. Running the same body inside a
function took 139 → 116 ms on the largest input with warm imports.

## Mesh component filtering

The [mesh island example](../examples/remove_mesh_islands.md) hands a sparse
vertex graph to SciPy and performs area aggregation and face reindexing
with nvarray. In a Linux ARM64 prototype with 27,868 triangles, using direct
Boolean row selection and integer-array assignment took 24.5 ms in nvarray
and 3.0 ms in NumPy, including connectivity. Contiguous index columns,
`take` for label lookup, and `flatnonzero` followed by an integer row gather
kept the work on the native array paths. A `bincount` and prefix sum built
the vertex map without integer-array assignment. The revised prototype took
1.74 ms in nvarray and 2.90 ms in NumPy for the same mesh.

## Combined shared math and portable kernels

The integration worktree carries the common build switch and measured
extrema improvements from `main` into the shared transcendental backend.
Both `--common` and the validation checkout helper set
`NVARRAY_COMMON_KERNELS=1` for the C and C++ sources. The extension checks
that the two C math translation units agree with the C++ build mode.
This replaces the old qualification profile's source rewriting and
compiler-flag detection. Its historical timing reports still describe the
old profile.

The branch base was `4ba3516`. The same source archive and integration
patch (SHA-256 prefixes `f658f42bb776` and `ceda614e316f`) were used on all
three hosts. CPython 3.15.2, NumPy 2.5.5, and Cython 3.3.2 were held
constant. The local ARM64 build used GCC 13.3, `george2` used GCC 11.4,
and the Apple M1 used Apple Clang 21.0.0.

| Host | Functional tests passed per mode | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: | ---: |
| Linux ARM64 | 11,539 | 1,978 / 1,997 | 1,917 / 1,997 | 131 / 132 | 127 / 132 |
| Linux x86-64 (`george2`) | 10,615 | 1,792 / 1,997 | 1,730 / 1,997 | 44 / 132 | 46 / 132 |
| macOS ARM64 (`theburrow`) | 10,615 | 1,806 / 1,997 | 1,792 / 1,997 | 125 / 132 | 115 / 132 |

Each of the six builds matched 12,508,812 ordinary trig results and
34,603,008 other public array results in the reference checks. The trig
probe reported 150 of 384 exceptional values differing from the
reference in each build. The wide-range timing probes completed. Native
and common target counts are single full-run snapshots using the
current policy, including the empty allocation allowance at every size.

### Portable scalar exp and log profiling

The combined common build on `george2` uses GCC 11.4 without an FMA
instruction-set flag. A separate instrumented build of the same grid
functions counted C `fma` evaluations and accepted values. Native sampling
tools were unavailable. Uninstrumented reused-output calls on 262,144
values took about 2.20–2.24 ms for repeated and dense `exp`, and 3.17 ms
over [−600, 600]. The grid accepted 261,447 of 262,144 dense inputs with
four FMAs per input and 260,656 wide inputs with almost seven per input.
For dense `log`, the grid accepted 259,600 values and evaluated four
FMAs per input. For `log` over [exp(−600), exp(600)], only 1,060 inputs
entered the grid arithmetic and 1,048 were accepted. The wide `log`
call took 4.10 ms versus 2.27 ms on dense inputs even though it did
very little grid work. Repeated and dense inputs were close in time,
whereas dropping through to CORE-MATH dominated the wide `log` case.
Shuffling the same 262,144 dense inputs increased `exp` time from
2.240 to 2.293 ms and `log` time from 2.266 to 2.470 ms. The shuffled
wide inputs stayed within 1% of their sorted timings for both calls.

The `exp` trial keeps the range-reduction FMAs and fused anchor-tail
correction. It evaluates the small-residual polynomial with separate
Horner operations. For |r| ≤ 2⁻¹³, the separately rounded polynomial
differs from the fused evaluation by at most 2⁻⁵². Its contribution to
the correction, including rounding the final FMA, stays within
anchor × 2⁻⁶³. Both endpoint intervals grow by that allowance before
any value is accepted.

On x86-64 the separate Horner trial cut dense `exp` from 2.25 to
1.24 ms and broad `exp` from 3.17 to 2.27 ms. On Linux ARM64 repeated
inputs slowed from 0.510 to 0.547 ms. Writing the polynomial as a sum
of independent terms cut the x86-64 broad result further to 2.15 ms,
but repeated inputs on ARM64 took 0.572 ms. The final candidate keeps
the original fused expression and bounds where FMA is fast and uses
the independent terms only where FMA otherwise costs a library call.

On `george2`, the final shared kernel took 1.236 ms for the dense
262,144-element input, down from 2.242 ms, and 2.152 ms for the wide
input, down from 3.169 ms. The dense grid used one FMA per value and
accepted 261,086 values. The wide grid used about four FMAs per value
and accepted 260,256 values. For Linux ARM64 GCC 13.3 the only assembly
differences in the math translation unit were swaps of the two
multiplicands in fused multiply-add instructions. Alternating the
builds on one ARM64 CPU gave medians of 0.525 to 0.511 ms (repeated),
0.567 to 0.547 ms (dense), and 0.622 to 0.635 ms (wide).

The Apple M1 rerun on `theburrow` used the same source archive and
candidate patch as Linux (SHA-256 prefixes `f658f42bb776` and
`40836cdcf586`). Apple Clang 21.0.0 with the macOS 27.3 SDK emitted
identical ARM64 instructions for the math translation unit. The
262,144-element common `exp` medians were 0.390 to 0.391 ms
(repeated), 0.414 to 0.414 ms (dense), and 0.516 to 0.516 ms
(wide).

All three hosts passed the full functional and reference suites in native
and common mode. Each common build matched 1,179,760 targeted normal-input
CORE-MATH comparisons across the four rounding modes. The before-and-after
edge fixtures matched for both result bits and floating-point status
flags.

| Host | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1,978 / 1,997 | 1,922 / 1,997 | 132 / 132 | 124 / 132 |
| Linux x86-64 (`george2`) | 1,796 / 1,997 | 1,733 / 1,997 | 50 / 132 | 49 / 132 |
| macOS ARM64 (`theburrow`) | 1,806 / 1,997 | 1,789 / 1,997 | 125 / 132 | 116 / 132 |

Common counts use medians per backend across three full runs of the same
build. On `george2`, the common `exp` and `expm1` cases meeting 1.2×
increased from 3 of 16 in the baseline snapshot to 7 of 16. The large
`exp` fixtures reached 1.07–1.17× and wide-range `exp` is still behind
NumPy. Seven of eight common `log` cases are below target. All 16 ARM64
common `exp` and `expm1` cases met their targets on both operating
systems. macOS common math misses are in `arctan2`, `cos`, `pow`,
`power`, `sin`, and `tan`.

The targeted boundary check treats platform exceptional-value results
separately. The unmodified Linux backend and both trial expressions
returned negative minimum subnormal for `expm1(-2**-1074)` toward zero,
where CORE-MATH returned negative zero. The public backend delegates
that input to platform libm.

### Portable scalar logarithm correction

The four bounded logarithms share a small-residual correction. On
`george2` with GCC 11.4, a separately evaluated polynomial that kept
the final FMA cut dense `log` on 262,144 elements from 2.219 ms to
1.459 ms. Computing the correction as
`t + (tail + (t * scaled) * q)`, where `q = −1/2 + scaled *
(1/3 − scaled/4)`, cut it to 1.348 ms and removed all four grid FMA
calls. The same zero-FMA trial cut dense `log1p` from 2.310 to
1.814 ms, `log2` from 2.249 to 1.558 ms, and `log10` from 2.278 to
1.442 ms. The `log` grid accepted 258,970 of 262,144 dense values,
compared with 259,600 before the change. Wide `log` still took about
4.1 ms and primarily uses the CORE-MATH fallback.

The mantissa residual obeys |r| ≤ 2⁻¹³, so the rounded relative
residual obeys |t| ≤ 2⁻¹³ × |reciprocal|. For all four logarithms
|scaled| ≤ 2⁻¹². The rounding of the fused polynomial contributes
less than 2⁻⁶⁵ × |reciprocal| to its correction. In the separately
rounded form, the smaller products and the sum with the table tail
contribute less than 2⁻⁷⁶ × |reciprocal|. Each form's final rounding
contributes at most 2⁻⁶⁵ × |reciprocal|. The endpoint test adds
2⁻⁶³ × |reciprocal| to allow for the difference. When hardware FMA
is fast, the original expression and error bound still apply. The
bounded power kernel continues to use the fused split because it
checks rounding after combining the logarithm with the exponent.

Using the same candidate patch (SHA-256 prefix `6f6555810406`), Linux
ARM64, `george2`, and the Apple M1 passed the full functional and
reference suites in native and common builds. Each common build
matched 4,653,368 direct CORE-MATH comparisons across the four
rounding modes, including both sides of grid boundaries. The edge
fixtures matched the prior result bits and floating-point flags.
The dense common `log` median was 0.587 to 0.591 ms on Linux ARM64
and about 0.562 ms before and after on macOS ARM64.

| Host | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1,975 / 1,997 | 1,919 / 1,997 | 132 / 132 | 127 / 132 |
| Linux x86-64 (`george2`) | 1,790 / 1,997 | 1,748 / 1,997 | 61 / 132 | 60 / 132 |
| macOS ARM64 (`theburrow`) | 1,806 / 1,997 | 1,789 / 1,997 | 125 / 132 | 115 / 132 |

Common scores use medians per backend across three runs of the same
build. On `george2`, 16 of 32 common cases for the four logarithms met
the 1.2× target, up from 5. Final counts were 2 of 8 for `log`, 3 of
8 for `log1p`, 3 of 8 for `log2`, and 8 of 8 for `log10`. All 32
common cases met their targets on both ARM64 hosts. The final paired
`george2` timing was 2.219 to 1.352 ms for dense `log`, versus about
1.412 ms for NumPy. Wide `log` took 4.082 ms versus 1.416 ms for NumPy.

### Portable wide-range logarithm reduction

The narrow common `log` grid handles inputs in [1/32, 4). The wide
fixture uses 262,144 values between exp(−600) and exp(600). On
`george2` with GCC 11.4, a reduction using the existing mantissa
row, a split log(2), and a compensated sum took 1.616 ms versus
4.081 ms before the change. On Linux ARM64 with GCC 13.3, the same
trial cut wide `log` from 1.178 to 0.683 ms but raised dense `log`
from 0.584 to 0.661 ms. Using only the coarser anchors of the existing
table and adding polynomial terms was slower on both hosts.

Splitting the new table anchors at 2⁻⁴² makes their sum with the high
part of e·log(2) exact. This removes the runtime compensated sum.
With a compact 1,025-row table and the narrow branch marked likely,
the same Linux runs took 1.391 ms on `george2` and 0.751 ms on
ARM64. Moving the reduced path into a separate fallback function
cost more on both hosts.

The 1,024 dyadic midpoints use the upper ten fraction bits as the
table index and the lower 42 bits for a signed distance to the
midpoint. The table includes the reciprocal scaled by 2⁻⁵², so the
distance converts exactly to double and needs only one multiplication.
The table occupies 24 KiB. Its generator uses 90-digit decimal
precision and rounds the high part of each logarithm to a multiple of
2⁻⁴².

The exact relative residual has magnitude at most 2⁻¹¹. Rounded
reciprocal and product change log(1 + t) by less than 2⁻⁶². The
fifth-degree series has remainder below 2⁻⁶⁸ on this interval.
Evaluating its nonlinear correction contributes less than 2⁻⁷³.
The split exponent product and table-tail errors fit within
2⁻⁸⁵, and rounding the low part and its two interval endpoints
costs at most 2⁻⁶³ each. The endpoint test allows 2⁻⁶⁰. It runs
for positive normal inputs outside the narrow grid in nearest-even
mode. CORE-MATH handles uncertain endpoints and directed rounding.

| Host | Wide common `log` before | Wide common `log` after | NumPy | Dense common `log` before → after |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1.178 ms | 0.728 ms | 0.862 ms | 0.581 → 0.592 ms |
| Linux x86-64 (`george2`) | 4.075 ms | 1.419 ms | 1.417 ms | 1.352 → 1.375 ms |
| macOS ARM64 (`theburrow`) | 1.420 ms | 0.940 ms | 0.752 ms | 0.565 → 0.595 ms |

The Linux x86-64 grid accepted 262,128 of 262,144 wide inputs, up
from 1,044. Shuffling the wide inputs reached 1.429 ms on the
same build. The dense macOS fixture was about 5% slower, and all
eight of its common `log` benchmark cases still met 1.2× NumPy.
The wide cases above did not reach 1.2× NumPy.

The same source archive and candidate patch (SHA-256 prefix
`6498ecbe9861`) passed the native and common functional and reference
suites on all three hosts. Each common build matched 4,636,836
direct CORE-MATH comparisons across all four rounding modes,
including exponent, midpoint, and range boundaries. The edge
fixtures matched the baseline result bits and floating-point flags.
The source distribution included the generated header byte for byte.

| Host | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1,981 / 1,997 | 1,924 / 1,997 | 132 / 132 | 127 / 132 |
| Linux x86-64 (`george2`) | 1,802 / 1,997 | 1,753 / 1,997 | 64 / 132 | 63 / 132 |
| macOS ARM64 (`theburrow`) | 1,805 / 1,997 | 1,792 / 1,997 | 127 / 132 | 115 / 132 |

Common scores use per-backend medians across three runs of the same
build. Six of the eight common `log` cases on `george2` still miss
1.2×, with measured ratios from 1.055× to 1.153×. All eight common
`log` cases on both ARM64 hosts meet the target.

### Sharing wide-range logarithm reduction with log2

On `george2` with GCC 11.4, wide `log2` on 262,144 inputs took
2.785 ms before the change. A trial using the existing table
quantization and a compensated exponent sum took 1.616 ms. With the
same table footprint and the anchors quantized to 2⁻³³, the sum
becomes exact and the trial took 1.517 ms. Linux ARM64 GCC 13.3 took
1.246 ms, 0.812 ms, and 0.746 ms, respectively.

The high part of 1/log(2) is a multiple of 2⁻¹⁰. Its product with the
quantized anchor, and the sum of this product and the integer exponent,
are multiples of 2⁻⁴³ with magnitude below 2¹⁰, so both are exact.
The difference between 1/log(2) and the split constants is below
2⁻⁶⁵. The mantissa correction inherits the wide `log` bounds.
Scaling the low terms and forming the endpoints fits within the
2⁻⁵⁹ acceptance radius. The natural-log high part still lies
on the existing 2⁻⁴² grid, so its sum with the exponent product
remains exact. Powers of two return the exponent before the
mantissa calculation to preserve the exact result and flags.

| Host | Wide common `log2` before | Wide common `log2` after | NumPy | Common `log2` on powers of two before → after |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1.237 ms | 0.742 ms | 0.874 ms | 1.259 → 0.227 ms |
| Linux x86-64 (`george2`) | 2.813 ms | 1.521 ms | 1.743 ms | 1.415 → 0.523 ms |
| macOS ARM64 (`theburrow`) | 1.411 ms | 1.028 ms | 0.753 ms | 0.522 → 0.450 ms |

On `george2`, 262,092 of 262,144 wide inputs were accepted by the
shared grid, compared with 1,047 in the baseline. Wide common
`log2` still misses the 1.2× target on all three hosts. On macOS the
paired dense `log2` timing increased from 0.549 to 0.582 ms, and
wide natural `log` from 0.939 to 0.983 ms. All eight standard common
`log2` cases on macOS still met 1.2×.

The native and common functional and reference suites passed on
all three hosts using the same candidate patch (SHA-256 prefix
`2f054d21cf1c`). On each common build, the natural-log and base-2
boundary probes each matched 4,636,836 direct CORE-MATH comparisons
across the four rounding modes. A separate comparison of 16,368
contiguous and reversed normal powers of two returned exact
exponents without raising floating-point flags. The edge fixtures
agreed with the previous build on result bits and floating-point
flags.

| Host | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1,981 / 1,997 | 1,923 / 1,997 | 132 / 132 | 127 / 132 |
| Linux x86-64 (`george2`) | 1,798 / 1,997 | 1,753 / 1,997 | 65 / 132 | 62 / 132 |
| macOS ARM64 (`theburrow`) | 1,804 / 1,997 | 1,790 / 1,997 | 126 / 132 | 115 / 132 |

Common scores use per-backend medians across three runs. On
`george2`, six of the eight standard common `log2` cases met 1.2×,
down from seven. The two misses were 8 × 12 contiguous at 1.192×
and 8 × 3 with output reuse at 1.172×. All eight standard common
`log2` cases met the target on both ARM64 hosts.

### Sharing wide-range logarithm reduction with log10

The decimal logarithm can reuse the 24 KiB mantissa table. On
`george2` with GCC 11.4, the trial with the shared dispatch took
1.587 ms on 262,144 wide inputs, down from 5.384 ms. Linux ARM64
with GCC 13.3 took 0.840 ms, down from 1.428 ms. Moving the wide
decimal reduction into a separate call raised the times to 1.649
and 0.977 ms.

The high part of log10(2) is a multiple of 2⁻⁴³. The high part of
1/log(10) is a multiple of 2⁻¹⁰, and the table anchor is a multiple
of 2⁻³³. The two high products and their sum therefore lie on a
2⁻⁴³ grid with magnitude below 2⁹ and are exact. The split-constant
errors contribute less than 2⁻⁶⁴ for the anchor and 2⁻⁹¹ for the
exponent. Scaling the existing mantissa correction and rounding the
low sum and its endpoints fits within the 2⁻⁶⁰ acceptance radius.

Exact powers of ten are filtered before the polynomial. The binary
exponents of 10¹ through 10²² map to their decade index with
`((exponent + 1) * 77) >> 8`. A bit match against the 184-byte
table returns that integer without raising inexact. The narrow
path sends 10⁰ to the existing exact return in CORE-MATH.

| Host | Wide common `log10` before | Wide common `log10` after | NumPy | Dense common `log10` before → after |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1.421 ms | 0.862 ms | 1.321 ms | 0.617 → 0.617 ms |
| Linux x86-64 (`george2`) | 5.395 ms | 1.588 ms | 2.249 ms | 1.448 → 1.543 ms |
| macOS ARM64 (`theburrow`) | 1.645 ms | 1.250 ms | 0.837 ms | 0.567 → 0.597 ms |

Linux ARM64 wide timings use a second alternating run after one
baseline block reported 1.946 ms. Wide common `log10` met the 1.2×
target on both Linux hosts. On `george2`, 262,065 of 262,144 wide
inputs were accepted by the grids, compared with 1,043 before the
change. The macOS wide natural `log` control slowed from 0.983 to
1.064 ms in the first paired run and from 0.977 to 1.031 ms in a
second run with the order reversed. A second paired check of wide
`log2` on `george2` gave 1.547 ms before and 1.523 ms after.

The same candidate patch (SHA-256 prefix `89148d04b2c5`) passed
native and common functional and reference suites on all three
hosts. Each common build matched 4,644,228 direct CORE-MATH
comparisons per operation for `log`, `log2`, and `log10` across
all four rounding modes. The 47,288 exact-decade checks returned
the expected integers with clear floating-point status flags. The
exceptional-value fixtures matched baseline result bits and flags.

| Host | Native targets met | Common targets met | Native math targets | Common math targets |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 | 1,981 / 1,997 | 1,916 / 1,997 | 132 / 132 | 127 / 132 |
| Linux x86-64 (`george2`) | 1,795 / 1,997 | 1,752 / 1,997 | 64 / 132 | 63 / 132 |
| macOS ARM64 (`theburrow`) | 1,805 / 1,997 | 1,790 / 1,997 | 127 / 132 | 115 / 132 |

Common scores use per-backend medians across three runs. All
eight standard `log10` cases meet their targets in native and
common mode on all three hosts. The wide macOS case is below
1.2× NumPy.

### NumPy transcendental baseline on Apple Silicon

The NumPy 2.5.5 arm64 wheel in the benchmark environment on
`theburrow` links Accelerate for BLAS and LAPACK. Its compiled
float64 loops for `exp`, `exp2`, `expm1`, `log`, `log2`,
`log10`, `log1p`, `sin`, `cos`, `tan`, the inverse trig
functions, `sinh`, and `cosh` each call a scalar routine per
value. The imported math symbols resolve through libSystem to
`/usr/lib/system/libsystem_m.dylib`. The general `power` path
calls `pow`. [NumPy exponential and logarithm loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_exponent_log.dispatch.c.src) [NumPy real math loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_umath_fp.dispatch.c.src)

NumPy's `tanh` uses its own table and polynomial SIMD kernel for
float32 and float64. The float32 sine and cosine loops also use
NumPy's NEON kernel, with scalar calls for inputs beyond its
vectorized range. [NumPy hyperbolic loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_hyperbolic.dispatch.cpp.src) [NumPy trigonometric loops](https://github.com/numpy/numpy/blob/v2.5.5/numpy/_core/src/umath/loops_trigonometric.dispatch.cpp)

A direct C loop over the same scalar symbols matched NumPy bitwise
on all 262,144 inputs per operation for `log`, `log2`, `log10`,
`log1p`, `exp`, `expm1`, `sin`, and `cos` on the range fixtures.
Wide `log2` took 0.752 ms in both. Wide `log10` took 0.752 ms in C
and 0.837 ms in NumPy. NumPy's baseline dispatch label identifies
the build target and applies to both the scalar and SIMD loops.
[NumPy dispatch introspection](https://numpy.org/doc/stable/reference/generated/numpy.lib.introspect.opt_func_info.html)

### Merge qualification against `main` (2026-12-14)

Compared the integration candidate with `main` at `e832edc` plus its
tracked working-tree edits. The source archive SHA-256 prefixes were
`110e339a1397` for the candidate and `8fd40f649282` for the baseline.
Each comparison used NumPy 2.5.5 and the same 1,997 cases in each mode.
The Windows builds used MSVC 14.51.36231, with Zig 0.17.1 for the candidate
C kernels. The other builds used GCC 13.3 on Linux ARM64 WSL, GCC 11.4 on
`george2`, and Apple Clang 21.0 on `theburrow`.

| Host | Native targets met, main → candidate | Common targets met, main → candidate |
| --- | ---: | ---: |
| Linux ARM64 WSL (`fluffy`) | 1,975 → 1,981 | 1,867 → 1,916 |
| Linux x86-64 (`george2`) | 1,844 → 1,795 | 1,731 → 1,752 |
| macOS ARM64 (`theburrow`) | 1,711 → 1,805 | 1,735 → 1,790 |
| Windows ARM64 (`fluffy`) | 1,976 → 1,971 | 1,753 → 1,798 |
| Windows x86-64 (`bill`) | 1,877 → 1,850 | 1,778 → 1,775 |

The Linux and macOS candidate common scores use three-run per-backend
medians from the qualified build. The other full scores use one run per
checkout. The candidate passed both functional suites on all five
environments. Both Windows modes matched 12,508,812 ordinary trig
results and 34,603,008 other public array results per mode across all
four rounding modes. The trig verifier separately counted 150 differences
among 384 exceptional results on each Windows build, where platform fallback
is allowed. On macOS, both baseline builds failed the two existing
float `pow` scalar-versus-array warning-parity tests. The candidate
passed those cases.

Alternating main/candidate/candidate/main on unchanged builds confirmed
these timings for allocating contiguous 48 × 64 float64 arrays.

| Host | Mode | Operation | Main → candidate |
| --- | --- | --- | ---: |
| Linux x86-64 | Native | `sin` | 5.54 → 33.72 µs |
| Linux x86-64 | Common | `sin` | 19.50 → 33.82 µs |
| Windows x86-64 | Native | `sin` | 9.04 → 35.38 µs |
| Windows x86-64 | Common | `sin` | 10.36 → 32.89 µs |
| Windows ARM64 | Native | `log2` | 3.05 → 7.53 µs |
| Windows ARM64 | Common | `log2` | 9.36 → 7.01 µs |
| macOS ARM64 | Native | `sin` | 10.89 → 5.48 µs |

On Linux x86-64 the loader trace confirmed the native baseline resolved
`sin`, `cos`, and `tan` to glibc's four-lane `libmvec` functions.
The candidate uses the shared trig table and rounding-bound check, with
scalar `fma` calls in the default x86-64 build. The 262,144-element
reused-output fixture over ±1e100 merits separate measurement. Native
`sin` improved from 14.79 to 4.93 ms on Linux x86-64, and native `tan`
slowed from 1.66 to 5.68 ms on macOS. Compare ordinary and large arguments
before changing dispatch. The x86-64 trig and Windows ARM64 native log
regressions hold up the merge. Any faster path needs to preserve the
shared backend's reference results and floating-point behavior.

### Portable trig on builds without fast FMA

The baseline scalar grid calls libm `fma` during range reduction and
reconstruction on baseline x86-64. In nearest-even mode, round the
scaled angle by adding 2^52 and read the grid index from the low bits.
Split π/16384 into a 27-bit leading part and a tail. The index is
below 2^26, so the leading product is exact. For angles in the fast
range, the leading product and angle differ by less than a factor of
two. Their subtraction is exact, and rounding the tail product and
subtraction contributes less than 2^-66 of residual error, including
the error in the tail constant.

Folding the table lets the correction use the positive anchor and apply
the final quadrant sign after rounding. Separate evaluation of the
sine and cosine correction adds at most 2^-67 for rounding the cross
product and less than 2^-77 for the smaller terms. The existing 2^-63
enclosure has room for those terms. For tangent, the additional rounding
of the cubic product contributes less than 2^-91 before scaling by the
squared secant. The split-step reduction has a smaller error budget
than the fused reduction it replaces. Tangent retains its division,
pole cutoff and scaled enclosure. Replacing the division with a
short geometric series slowed the trial.

With GCC 11.4 on `george2`, processing eight eligible inputs together
let the compiler vectorize the arithmetic around the scalar table
loads. A combined check of the eight intervals avoids testing
individual lanes unless a result needs CORE-MATH. Larger blocks
helped some dense inputs and slowed the 48 × 64 sine case. Apple
Clang 21 and GCC 13.3 on ARM64 did better with the fused scalar path
on several fixtures, so the block path is for builds without fast
binary64 FMA. Non-nearest rounding and exceptional inputs keep their
existing fallbacks.

Alternating standalone common loops on one `george2` CPU reduced
the 48 × 64 float64 sine, cosine and tangent fixtures from 32.15,
32.68 and 33.39 µs to 14.78, 14.26 and 22.76 µs. The NumPy loops
took 19.32, 20.96 and 21.40 µs. At 262,144 values over ±5,000,
the timings were 3.137 → 1.350, 3.158 → 1.328 and 3.959 → 3.082 ms.
The ±1e100 fixtures slowed 3–4% and still use the scalar fallback.
The standalone before-and-after checks matched 6,044,114 inputs
per operation on Linux x86-64, including neighbors of grid centers
and half-grid steps, both signs and random bounded values.

Clang 14 on Linux and the Clang frontend in Zig 0.17.1 on Windows
left the strict-rounding arithmetic loops scalar. Two-element vector
types explicitly group the same arithmetic, while scalar loads gather
the table entries. Sixteen-input blocks with those vectors improved
the 48 × 64 Windows x86-64 common benchmark from 22.20 to 15.20 µs
for sine, 21.30 to 14.80 µs for cosine, and 28.20 to 22.60 µs for
tangent compared with the first portable trial. GCC 11.4 did better
with eight inputs and its auto-vectorized arithmetic. Both compilers
keep the same rounding-mode check and interval and table eligibility
guards. Four-element vectors gave similar timings on Windows. An
extra first-lane eligibility check slowed the bounded fixtures.

On Linux x86-64 the final GCC and Clang code each matched 69,552
before-and-after calls for bits, floating-point flags and `errno`,
across all rounding modes. These include neighbors of the fast range
and tangent pole cutoffs, zeros, subnormals, nonfinite values, positive
and negative strides, and contiguous in-place output. The separate
Windows vector trials matched 6,044,114 ordinary results per operation.

The relevant full benchmark counts use the 1,997 fixed comparisons,
including 26 direct trig cases. The baseline is the merge candidate
from the preceding section. Linux and macOS use per-backend medians
for repeated charts. Each Windows score uses one full chart, with
separate alternating repeats for the focused timings.

| Host | Native targets met | Common targets met | Native trig targets met | Common trig targets met |
| --- | ---: | ---: | ---: | ---: |
| Linux ARM64 WSL | 1,981 → 1,979 | 1,916 → 1,929 | 26 → 26 | 25 → 24 |
| Linux x86-64 | 1,795 → 1,815 | 1,752 → 1,765 | 7 → 23 | 7 → 23 |
| macOS ARM64 | 1,805 → 1,805 | 1,790 → 1,797 | 26 → 26 | 15 → 16 |
| Windows ARM64 | 1,971 → 1,969 | 1,798 → 1,806 | 26 → 26 | 17 → 23 |
| Windows x86-64 | 1,850 → 1,863 | 1,775 → 1,785 | 5 → 10 | 5 → 10 |

The native and common functional and reference suites passed on all
five environments. The Windows ARM64 full runs predate the Clang
vector refinement, which is compiled out there. Zig confirmed
identical preprocessed native and common trig code with the final
source. The final x86-64 trig source SHA-256 starts with `da4154772412`.
The trig reference reports separately count the same 150 platform
fallback differences among 384 exceptional comparisons.

Alternating public calls on the common 48 × 64 contiguous fixture
gave 33.74 → 14.05 µs for sine, 31.32 → 13.35 µs for cosine, and
32.46 → 21.43 µs for tangent on Linux x86-64. The same Windows x86-64
repeats gave 30.72 → 15.29 µs, 31.05 → 14.96 µs, and 28.85 → 21.38 µs.
The remaining Linux x86-64 trig misses in both modes are the contiguous
8 × 12 tangent and both 48 × 64 tangent layouts. The Linux ARM64
common 48 × 64 contiguous tangent case reached 1.23× NumPy in the
focused repeat and 1.19× in the full charts. Windows x86-64 still
misses the 1.25× target on the three large contiguous cases. The
native x86-64 trig gap versus `main` and the Windows ARM64 native log
gap remain open.

### Native x86-64 trig

The first four-lane AVX2/FMA trial reused the shared table, split
range reduction, rounding intervals and CORE-MATH fallback.
Four ordinary scalar table loads per field and packed arithmetic
reduced the contiguous 48 × 64 sine, cosine and tangent loops on
`george2` from 14.78, 14.08 and 22.57 µs to 9.74, 9.74 and
15.62 µs with GCC 11.4. On `bill`, Zig 0.17.1 measured 16.45,
15.25 and 22.69 µs before, and 9.74, 9.88 and 15.41 µs after.
AVX2 gathers took 20.96, 20.94 and 29.06 µs on `george2` and
8.90, 8.75 and 14.28 µs on `bill`. Gather performance varied enough
between the two hosts to prefer ordinary loads in a shared kernel.
Both trials matched 6,044,114 inputs per operation against the
common backend on each host, including grid boundaries and wide
arguments.

The final path uses ordinary 32-byte loads and transposes four
adjacent coefficient rows into lane vectors. The full-width loads
read the first double of the next row, so a block containing the last
row uses the scalar fallback. First-quadrant sine and cosine simplify
the index and sign computation. The original fused sine/cosine
error bound, 0.365 × 2^-63, permits a 2^-64 margin. Replacing the tangent
division with the existing ARM64 quartic table was slower on both
x86-64 hosts for the 48 × 64 fixture.

For tangent, let `R = abs(r)` and `u = 2^-53`. The split-step residual
and cubic tangent approximation contribute less than
`5*u*R + 2^-89` in correction units divided by the squared secant.
This includes the sensitivity of tangent addition for
`abs(tan(anchor)) <= 8 + 2^-50`. Rounding the stored squared secant,
products, denominator, division and final endpoint adjustments
contributes less than `6.1*u*R + 2^-90` in the same units.
The interval uses the smaller of the existing 2^-63 margin and
`12*u*R + 2^-85`, scaled by the squared secant. This reduced the
48 × 64 tangent loop from 14.82 to 12.79 µs on `george2` and
from 16.21 to 13.26 µs on `bill` in the standalone trials.

For larger arguments the native path builds the pinned CORE-MATH
tangent with the same strict rounding flags and AVX2/FMA enabled.
For 262,144 reused-output values over ±1e100 this cut the standalone
timing from 19.69 to 9.25 ms on `george2` and from 16.17 to 8.45 ms
on `bill`. The CPU guard checks AVX2, FMA, OSXSAVE and XCR0 before
entering the native path. The final GCC trial matched 105,876
before-and-after calls for result bits, floating-point flags and
`errno` across four rounding modes.

Converting the scaled angle directly to an integer under nearest-even
rounding lets the table lookup start before the index is converted
back for range reduction. This reduced the standalone 48 × 64
tangent time from 12.86 to 11.97 µs on `george2` and from 13.41 to
12.59 µs on `bill` in paired trials. A four-term reciprocal series
slowed tangent on both hosts.

| Environment | Native targets met | Common targets met | Native trig targets met | Common trig targets met |
| --- | ---: | ---: | ---: | ---: |
| Linux x86-64 | 1,815 → 1,809 | 1,765 → 1,778 | 23 → 26 | 23 → 23 |
| Windows x86-64 | 1,863 → 1,871 | 1,785 → 1,782 | 10 → 23 | 10 → 10 |
| Linux ARM64 WSL | 1,979 → 1,982 | 1,929 → 1,931 | 26 → 26 | 24 → 25 |

The full benchmarks used 1,997 cases per mode, including 26 direct
trig cases, with NumPy 2.5.5. The prior counts use the portable pass's
reports. The final native and common functional and reference suites
passed on all three environments. The final index conversion is
compiled out of the common and ARM64 builds. The final standalone
GCC and Zig builds each matched 105,876 calls for result bits, exception
flags and `errno`. The public reference tests matched 12,508,812
ordinary trig results per build, and counted the same 150 platform
fallback differences among 384 exceptional results. The source
distribution includes both CORE-MATH tangent translation units.

| Native 48 × 64 contiguous case | Linux x86-64 before → after | Windows x86-64 before → after |
| --- | ---: | ---: |
| `sin` | 14.11 → 7.20 µs | 15.42 → 7.50 µs |
| `cos` | 13.58 → 7.31 µs | 17.26 → 7.55 µs |
| `tan` | 21.49 → 11.38 µs | 24.14 → 11.57 µs |

The timings are medians from alternating before/after public calls.
On Windows, the full chart missed the 1.25× target for the contiguous
cosine case and both large tangent layouts. The unchanged native
build reached 1.26× and 1.28× NumPy for contiguous and reversed
cosine in the focused repeats. Tangent stayed below target at 1.08×
and 1.11× for those layouts. Windows ARM64 native logarithms remain
an open qualification item.

### Windows ARM64 logarithm throughput

The `main` native ARM64 logarithms use a 128-row vector approximation.
The shared implementation checks an error interval before accepting
each result. On Windows ARM64 with Zig 0.17.1, the existing
Windows-specific `log2` pair loop took 7.51 µs on the contiguous
48 × 64 fixture and 0.606 ms on 262,144 dense inputs. The common
scalar loop took 7.41 µs and 0.535 ms, respectively.

A scalar trial using a centered mantissa and separate pre-scaled
anchors cut the 262,144-element wide `log`, `log10`, and `log2`
timings from 1.023, 1.102, and 1.029 ms to 0.533, 0.564, and
0.511 ms. Dense `log10` increased from 0.558 to 0.695 ms.
The two-lane ARM64 trial with those tables was slower than the
centered scalar trial on the dense and wide fixtures. Packing the
reciprocal into the anchor's unused low bits also increased times.
These trials each matched 1,806,974 normal-input results per
function, including mantissa boundaries, powers of two and exact
decimal powers.

A call-local cache of exact result bits reduced the repeated
48 × 64 inputs from roughly 7.5–8.1 µs to 4.0–4.3 µs. The cache
checks the ARM64 floating-point control register. For `log`,
`log2` and `log10`, it retains results for positive normal inputs.
Other inputs still call the shared backend so domain/range errors
and floating-point flags follow the existing policy.

The retained ARM64 cache uses the existing libm hash and a 512-slot
table. Sampling both ends detects reuse in signed inputs for
`log1p`, where opposite signs can otherwise collide with a simple
bit-folding hash. `log1p` caches finite arguments above −1 with
absolute value at least 1/128. Positive zero can use the exact
seeded result. Both logs and `log1p` keep exceptional inputs on
their usual path. The two-, four-, and eight-input cache lookup
trials all slowed the repeated Windows fixtures. The final probe
initializes only the key portion of the table and samples 64
elements at each end below 2,048 elements, or 128 at each end for
larger arrays. The shorter probe brought the macOS ARM64 dense
`log` output-reuse case at 512 × 3 from 3.81 to 3.71 µs in the
focused check and recovered the 1.2× target. Its timing before
adding the cache was 3.50 µs.

For wide arrays, dispatching once to the existing mantissa reducer
avoids the per-value narrow-grid check and the old Windows ARM64
`log2` pair rejection. This uses the existing tables. The final
Windows standalone timings on 262,144 wide inputs were 1.032 →
0.558 ms for `log`, 1.102 → 0.693 ms for `log10`, and 1.042 →
0.653 ms for `log2`. On Linux x86-64, the equivalent array-level
trial reduced 1.363, 1.596, and 1.535 ms to 1.305, 1.553, and
1.485 ms. The wide loop handles exact ones explicitly, including
when they occur in the middle of an otherwise wide array.

The final Windows ARM64 standalone probe matched 2,016 before/after
calls across all four rounding modes for result bits, exception
flags and `errno`. The checks used contiguous, reversed and
stride-two inputs, in-place buffers, repeated and mixed inputs,
signed zeros, exact powers, and nonfinite values.

Alternating native Windows ARM64 builds with Zig 0.17.1 and MSVC
14.51 gave these median timings on the contiguous 48 × 64 fixture.

| Function | Previous shared build | Updated shared build | Updated speed versus NumPy |
| --- | ---: | ---: | ---: |
| `log` | 6.88 µs | 3.84 µs | 2.30× |
| `log2` | 7.05 µs | 3.99 µs | 2.26× |
| `log10` | 7.45 µs | 3.89 µs | 3.45× |
| `log1p` | 10.10 µs | 5.14 µs | 2.70× |

The full functional suites passed for both builds below. Each
benchmark column counts cases meeting their repository targets.
The macOS ARM64 and Linux x86-64 common runs used the full fixtures
with an isolated common build.

| Environment | Native, all / 1,997 | Common, all / 1,997 | Native logs / 32 | Common logs / 32 |
| --- | ---: | ---: | ---: | ---: |
| Windows ARM64 | 1,976 | 1,807 | 32 | 32 |
| Linux ARM64 | 1,981 | 1,919 | 32 | 32 |
| macOS ARM64 | 1,809 | 1,794 | 32 | 32 |
| Linux x86-64 | 1,814 | 1,764 | 21 | 19 |

The remaining Linux x86-64 logarithm misses include `log` and
`log1p` on small arrays and both 48 × 64 layouts, plus the
contiguous 8 × 12 case for `log2`. The Windows ARM64 1,024-element
`log` case passed in the final native run after measuring 1.189×
with the earlier probe.

### Common exp and expm1 without fast FMA

The Linux x86-64 common baseline on the i5-8279U used GCC 11.4
without an FMA instruction-set flag. It met one of eight `exp`
targets. The narrow grid still called libm `fma` for the final
correction and the wide reduction called it four times per value.

The shared narrow loop groups the quadratic and higher terms
with the anchor tail before adding the linear term. This uses
ordinary arithmetic on targets without fast FMA and allows an
additional anchor-relative 2⁻⁶⁴ in the rounding interval. A
separate multiply and add using the existing polynomial was
also faster than the baseline. Grouping the small terms and
reusing the scalar array loop gave the best combined result
on the repeated and dense `exp` fixtures.

For wide inputs, the grid step's high part has at most 29
significant bits and the integer grid index has at most 22,
so their product is exact. Separate multiplication and addition
may select either adjacent index at a midpoint, with the residual
still below 2⁻¹³. The 2⁻⁶³ extra relative allowance covers rounding
of the low-step product, the residual sum and the separately rounded
tail correction. Targets with fast FMA keep the original fused
expressions. Both paths keep the CORE-MATH fallback.

Paired standalone runs on `george2` gave these medians in
the common build. The 262,144-element cases reuse the output.

| Operation and inputs | Before | After | NumPy |
| --- | ---: | ---: | ---: |
| `exp`, 48 × 64 | 20.53 µs | 14.83 µs | 16.84 µs |
| `exp`, dense | 1.602 ms | 1.124 ms | 1.387 ms |
| `exp`, −600 to 600 | 2.212 ms | 1.836 ms | 1.448 ms |
| `expm1`, 48 × 64 | 19.91 µs | 16.26 µs | 20.97 µs |
| `expm1`, dense | 1.478 ms | 1.285 ms | 1.807 ms |

The standalone verification matched 41,564,568 result bits
against CORE-MATH or the previous backend. It covered values
on and around wide reduction boundaries and random narrow
inputs. Mixed exceptional-value checks used contiguous, reversed,
stride-two and exact in-place arrays. Results, flags and
`errno` matched in all four rounding modes.

The native and common functional and reference suites passed on
Linux x86-64, Windows x86-64, and Linux ARM64. Both full benchmark
modes ran on each host. Windows x86-64 uses the same 1.2× math
target as the other hosts. Its baseline and candidate charts
were rescored from the saved timings.

| Host | Native targets / 1,997 | Common targets / 1,997 | Native `exp` and `expm1` / 16 | Common `exp` and `expm1` / 16 |
| --- | ---: | ---: | ---: | ---: |
| Linux x86-64 | 1,814 → 1,808 | 1,764 → 1,756 | 7 → 14 | 6 → 12 |
| Windows x86-64 | 1,871 → 1,879 | 1,783 → 1,786 | 6 → 8 | 6 → 10 |
| Linux ARM64 | 1,981 → 1,975 | 1,919 → 1,922 | 16 → 16 | 16 → 16 |

The pinned Linux x86-64 common repeat measured contiguous
48 × 64 `exp` at 17.72 → 14.23 µs, reaching 1.189× NumPy.
The 1,024-element `exp` and contiguous 8 × 12 `expm1` cases
reached 1.202× and 1.255× in the repeat. Wide `exp` improved
from 2.228 to 1.842 ms and reached 0.794× NumPy. Wide `expm1`
increased from 2.247 to 2.425 ms on this host. The Windows x86-64
common repeat measured wide `expm1` at 2.314 → 2.306 ms.
Both 48 × 64 layouts of `exp` and `expm1` remain below 1.2×
on Windows x86-64, as does the 1,024-element `exp` case.

### Clang binary64 detection on Linux x86-64

The Clang 21.1.8 builds on `bill` and `bill-wsl` initially met
1,921 and 1,698 native targets, and 1,870 and 1,687 common
targets, respectively. Preprocessing the generated C++ showed
`NVARRAY_IEEE_BINARY64=0` in both WSL builds. Clang on Linux
x86-64 omits `__FLOAT_WORD_ORDER__`, and the existing Clang
fallback only covered AArch64. The Windows build uses its
separate MSVC ABI check.

This affected both portable bit-based kernels and the SSE2
dispatch in native mode. On the same machine, the common
512-element vector norm with `ord=-1` took 1.74 µs on Windows
and 1.97 ms under WSL. NumPy took 4.65 µs and 5.29 µs,
respectively. The fix applies the existing Clang layout and
`is_iec559` checks to x86-64 as well.

The corrected Clang build sets `NVARRAY_IEEE_BINARY64=1` in both
modes. Native also enables SSE2 and glibc vector-math dispatch.
The full functional and reference suites passed in both modes.
Full-run targets on `bill-wsl` moved from 1,698 to 1,869 native
and from 1,687 to 1,815 common, out of 1,997. The common norm
case above moved from 1.966 ms to 1.54 µs. The common math subset
stayed at 73 of 138 targets, which locates the main gains in the
other array operations. Windows retained its 1,921 native and
1,870 common targets from the original Clang comparison.

### Shared table correction on targets without a fast FMA

The portable binary64 grids for `asin`, `acos`, `atan`, `sinh`,
`asinh`, and `atan2` used four fused operations per accepted
value. Clang 21.1.8 on the baseline x86-64 ISA emits calls to
libm for those operations. Grouping the quadratic and higher
terms with the table tail, then adding the linear term, removes
those calls. The unfused Horner form also improved throughput
but was slower overall on the measured fixtures.

The direct grids add eight unit roundoffs of the grid half-step
to the derivative-scaled error interval. The half-step is at
most 2⁻¹³ and the nonlinear terms together are smaller than
0.001 times the linear term across these tables. The same
allowance for `atan2` is 2⁻⁶³ radians. `atan2` also uses a
binary64 bias with spacing 2⁻¹² to select the nearest grid node.
It keeps the fused subtraction that recovers the division
residual. Targets with fast FMA retain the fused polynomial and
their original error interval.

The paired common-kernel timings below are from Bill-WSL with
Clang 21.1.8. The dense case uses 262,144 values and reuses the
output. Times are medians across four alternating runs.

| Operation | 48 × 64 before | 48 × 64 after | Dense before | Dense after |
| --- | ---: | ---: | ---: | ---: |
| `arcsin` | 26.90 µs | 22.74 µs | 1.959 ms | 1.407 ms |
| `arccos` | 27.81 µs | 21.77 µs | 2.066 ms | 1.239 ms |
| `arctan` | 23.38 µs | 22.74 µs | 1.852 ms | 1.388 ms |
| `sinh` | 27.33 µs | 17.97 µs | 2.185 ms | 1.473 ms |
| `arcsinh` | 24.56 µs | 16.95 µs | 2.160 ms | 1.507 ms |
| `arctan2` | 49.95 µs | 39.00 µs | 3.712 ms | 2.976 ms |

The standalone verification matched 25,526,652 result bits
against CORE-MATH or the previous implementation. It covered
values near grid boundaries and random inputs, and checked flags
and `errno` on mixed exceptional inputs in all four rounding modes.

In the Bill-WSL full runs, the six affected operations met 26
of 44 common targets, up from 24, and 29 of 44 native targets,
up from 25. Common `arccos` at 1,024 elements fell from 8.75
to 5.24 µs and reached 1.28× NumPy. The same-size `arctan2`
fell from 17.41 to 13.35 µs and reached 1.19× NumPy.

A same-build, alternating Bill-WSL repeat put the common
1,024-element `arccos` case at 8.34 → 5.13 µs and 1.27× NumPy.
`arctan2` fell from 16.83 to 13.91 µs and still missed at 1.15×.
The 48 × 64 contiguous `arctan` moved from 23.78 to 24.37 µs.
Both builds measured below 1.2× for the reversed 8 × 12
`arctan` fixture in the repeat. On Linux ARM64 the two borderline
native 8 × 12 arc cases both passed 1.2× in the paired repeats.

On George2 with GCC 11.4, the common paired repeat measured
1,024-element `arccos` at 8.68 → 5.03 µs and 1.26× NumPy,
and `arctan2` at 17.92 → 14.57 µs and 1.14× NumPy. The
48 × 64 contiguous `arctan` slowed from 24.47 to 26.45 µs.
The same-size common `log2` control slowed from 17.10 to
18.11 µs, crossing from 1.24× to 1.16× NumPy. The logarithm
arithmetic was unchanged, but GCC emitted a different
instruction layout in the shared unary dispatcher.

Both full build modes passed pytest and the reference suites
on all three hosts using source archive SHA-256 prefix
`9f2cc1cf1dfc`. Each x86-64 run passed 10,616 tests with 961
skips, and each ARM64 run passed 11,540 tests with 37 skips.
The reference runs reported the established 150 exceptional
trig differences from the all-CORE-MATH reference.

| Host | Common math / 138 | Native math / 138 | Common all / 1,997 | Native all / 1,997 |
| --- | ---: | ---: | ---: | ---: |
| Bill-WSL, Clang 21.1.8 | 73 → 75 | 85 → 89 | 1,815 → 1,818 | 1,869 → 1,869 |
| George2, GCC 11.4 | 92 → 92 | 96 → 95 | 1,756 → 1,775 | 1,808 → 1,822 |
| Linux ARM64, GCC 13.3 | 133 → 135 | 137 → 136 | 1,922 → 1,928 | 1,975 → 1,980 |

### Follow-up screening for x86-64 table kernels

Outlining the logarithm loops, the `arctan` loop, or each unary
loop separately failed to recover the George2 `log2` regression.
The paired 48 × 64 control was 16.70 µs in the original build
and 18.12 µs with the shared correction. The outlined variants
took 18.51–20.11 µs. A single unsigned range comparison also failed
to recover the `arctan` regression.

Scaling the extra `arctan` correction allowance with the actual
residual reduced the 48 × 64 contiguous case from 26.41 to
20.81 µs. The original fused grid took 24.28 µs. This trial also
added a constant allowance for rounding the table tail when
the residual is near zero. Using the original fused polynomial
on ambiguous `arctan` lanes recovered part of the regression
but performed worse than the residual-scaled trial.

Reusing the separately rounded logarithm and exponential
corrections in both `power` ranges eliminated eight library calls
on targets without fast FMA while keeping the fused exponent
product residuals. On George2 the 1,024-element public case
went from 25.85 to 17.05 µs. The 262,144-element wide fixture
went from 6.02 to 4.85 ms. This trial matched 25,165,824
CORE-MATH results and matched the previous result bits, flags,
and `errno` on mixed exceptional inputs in all rounding modes.

Removing either remaining fused multiplication from the power
reduction did little for the public cases and slowed dense power.
The 1,024-element George2 case was 17.04 µs with both, 16.92 µs
with a separately rounded outer product, and 16.78 µs with a
split product. Dense power was 4.71, 4.77, and 4.86 ms,
respectively. Keep the fused exponent product in this round.
Returning exact powers of two directly from the narrow `log2`
path and routing through the smaller wide-range table were also
slower on the George2 48 × 64 inputs.

The accepted power trial reuses the separated logarithm and
exponential corrections. The bounded power residual is below
2⁻¹¹ after including the logarithm tail. The reduced power
residual is below 2⁻¹³ in natural-log units. With `|y| ≤ 2`,
the extra rounding in the logarithm and exponential terms
fits inside the added relative allowances of 2⁻⁵⁹ and 2⁻⁶⁰,
respectively. The fused exponent product residuals keep the
compensated reduction in both ranges.

The combined source (kernel SHA-256 prefix `6e298eb27707`)
passed the native and common functional and reference suites
on George2, Bill-WSL, and Linux ARM64. The focused George2
verification matched 50,692,476 results, with matching flags
and `errno` on the exceptional fixtures. The power check also
compared flags and `errno` one exceptional input pair at a time.

| Paired common case | George2 before → after | Bill-WSL before → after |
| --- | ---: | ---: |
| `arctan` 48 × 64 contiguous | 26.36 → 20.86 µs | 21.91 → 17.64 µs |
| `arctan` 8 × 12 reversed | 1.166 → 0.936 µs | 0.996 → 0.815 µs |
| `log2` 48 × 64 contiguous | 18.14 → 19.74 µs | 16.93 → 17.07 µs |
| `power` 1,024 elements | 25.94 → 17.07 µs | 23.94 → 16.51 µs |
| `power` output reuse 512 × 3 | 38.42 → 28.55 µs | 36.85 → 27.12 µs |
| `power` wide, 262,144 elements | 6.02 → 4.86 ms | 5.33 → 4.29 ms |

The 8 × 12 reversed `arctan` repeat reached 1.25× NumPy on
George2 and 1.34× on Bill-WSL. The 1,024-element `power`
repeat reached 0.98× and 0.82× respectively. In the George2
48 × 64 tangent repeat, nvarray took 21.44 → 21.53 µs and NumPy
took 21.43 → 21.35 µs. Both `tan` layouts that lost passing
statuses in the full comparison missed 1.2× on both unchanged
builds in the paired repeat.

| Host | Common math / 138 | Native math / 138 | Common all / 1,997 | Native all / 1,997 |
| --- | ---: | ---: | ---: | ---: |
| Bill-WSL, Clang 21.1.8 | 75 → 82 | 89 → 87 | 1,818 → 1,821 | 1,869 → 1,863 |
| George2, GCC 11.4 | 92 → 92 | 95 → 98 | 1,775 → 1,765 | 1,822 → 1,827 |
| Linux ARM64, GCC 13.3 | 135 → 134 | 136 → 138 | 1,928 → 1,921 | 1,980 → 1,975 |

### Portable logarithm loops and repeated inputs

On George2 with GCC 11.4, moving the nearest-even logarithm loops
out of the shared unary dispatcher recovered the 48 × 64 `log2`
regression. The original, current, and separate-loop builds took
16.62, 19.05, and 16.54 µs on the contiguous fixture. The same trial
reduced the mostly distinct 512 × 3 `log2` output fixture from 9.11
to 8.23 µs and dense 262,144-element `log2` from 1.531 to 1.384 ms.
Constructing the narrow grid residual in integer mantissa bits
helped natural `log` but kept the `log2` fixture at 18.35 µs.

Testing the existing call-local cache with x86 floating-point
environment checks reduced the same repeated `log2` fixture to
7.50 µs. It reduced the corresponding `log`, `log10`, and `log1p`
times from 16.47, 19.54, and 22.66 µs to 7.52, 8.37, and 10.74 µs.
Sampling arrays with mostly distinct values adds a fixed cost.
The unmodified sampling policy raised the dense 512 × 3 natural
`log` fixture from 8.46 to 8.99 µs. Results are alternating medians
on the full public fixtures.

Combining the two changes and shortening the probe for arrays
below 4,096 elements kept the 48 × 64 `log2` case at 7.55 µs
and reduced its dense 512 × 3 output fixture from 9.10 to
8.37 µs. Dense natural `log` at 262,144 elements measured
1.406 → 1.356 ms. The pre-scaled 2,048- and 4,096-row
logarithm tables were slower on the main repeated and dense
fixtures, although they sped up some wide-range cases.

The cache uses the same result-bit comparisons on ARM64 and
x86. It checks the floating-point control registers before
sampling, and only caches ordinary values with no domain or
range errors. Other architectures still use the separate
nearest-even loops. The George2 focused run matched 67,108,864
CORE-MATH results and 2,064,192 baseline layout results with
matching flags and `errno` on mixed inputs. It exercised all four
rounding modes, contiguous, reversed, and strided inputs, and
exact in-place output.

The full George2 portable run went from 92 to 102 of 138 math
targets and from 1,765 to 1,784 of 1,997 total targets. All eight
portable `log2` cases met 1.2× NumPy. The native math total went
from 98 to 105.

Bill-WSL's full common math total went from 82 to 84. Paired
48 × 64 `log2` took 18.48 → 7.78 µs there and 18.22 → 7.31 µs
on George2. The Linux ARM64 full common snapshot showed three
slower 1,024-element rows. In the paired repeats, `arctan`
measured 1.84 → 1.77 µs, `log2` 2.18 → 1.26 µs, and `log1p`
2.43 → 1.26 µs. All three met their targets in the repeats.
The standard Windows x86-64 MSVC and Zig builds passed the full
functional and reference suites. They met 91 common and 103
native math targets out of 138.

### Wide log1p and scalar-exponent power trials

On George2, the wide positive `log1p` trial cut the public
262,144-element reused-output case from 3.230 to 1.595 ms,
reaching 1.37× NumPy. The mixed wide fixture went from 2.509
to 1.769 ms and reached 1.194×. The trial uses the existing
mantissa reduction when `1 + x` falls outside the narrow table.
For `x ≥ 3`, it recovers the low part of `1 + x` by subtracting
the rounded sum from the addends and adds the first-order
logarithm correction. For very large `x`, the omitted
correction is at most 2⁻⁶⁴. Near −1, subtraction makes `1 + x`
exact. The trial matched the checked logarithm values in all
four rounding modes and preserved flags and errno on the
exceptional fixtures.

Moving the scalar exponent range checks outside the power
loop cut the 512 × 3 George2 reused-output case from 28.55
to 24.97 µs, reaching NumPy parity. A pair cache had little
effect on quantized and distinct inputs. Pre-scaling the wide
power mantissa table helped the wide fixture by about 4% but
required additional data. Both tested reciprocal formulations
of `arctan2` passed bit checks and slowed the main fixtures.

Splitting the nearest-even array power loop from the generic
dispatcher and checking the exponent's magnitude once per
element reduced the 1,024-element George2 fixture from
17.08 to 15.50 µs. Dense power went from 4.705 to 4.309 ms.
The scalar-base loop computes the logarithm split once after
checking that the first exponent would use it. It runs under
the same floating-point environment checks as the logarithm
cache. In the same paired trial, 32,768 powers with scalar base
0.6 took 584 → 351 µs and reached 1.47× NumPy. The 512 × 3
reused-output scalar exponent case took 28.60 → 24.86 µs.

The combined wide `log1p` trial with the added rounding
allowance took 3.226 → 1.642 ms over positive wide inputs and
2.505 → 1.865 ms on the mixed wide fixture. Positive wide
inputs reached 1.31× NumPy. The mixed wide case remained below
the target at 1.13×. The full suites will check the ordinary
trigonometric and exponential cases alongside these changes.

### Shared cache for trigonometric and unary array calls

The logarithm cache also helps trigonometric and other unary
arrays with repeated values. Signed magnitudes share a cache
entry for odd functions, and cosine shares an entry for both
signs. Domain and range edge cases keep their existing paths.
Eligibility checks the floating-point control state to preserve
the behavior of calls with traps enabled or nonstandard modes.

For mostly distinct inputs on GCC without fast FMA, the common
tangent loop reuses the bounded quartic table and sine and cosine
use the direct first-quadrant lookup when applicable. Clang's
strict-rounding build handles two inputs together through range
reduction, lookup, and reconstruction. The common trig candidate
matched 25,165,824 CORE-MATH results per focused run, along with
1,548,144 comparisons of layouts, flags, and `errno`.

| 48 × 64 contiguous case | George2 GCC before → after | Bill-WSL Clang before → after |
| --- | ---: | ---: |
| `sin` | 14.21 → 7.20 µs | 15.55 → 8.27 µs |
| `cos` | 13.67 → 5.83 µs | 15.57 → 6.66 µs |
| `tan` | 21.44 → 8.68 µs | 22.26 → 8.97 µs |
| `arcsin` | 19.52 → 7.34 µs | 18.54 → 7.50 µs |
| `arccos` | 20.93 → 12.31 µs | 21.88 → 12.96 µs |
| `arctan` | 20.33 → 7.28 µs | 19.37 → 7.69 µs |

These are paired public-API timings from the combined trial.
With distinct 512 × 3 inputs and reused output, tangent went
from 7.99 to 6.30 µs on George2 and from 7.96 to 7.37 µs on
Bill-WSL. The comparable inverse trigonometric cases saw little
change, and several remain below target.

The December 15 full runs used the preceding wide `log1p` and
`power` build as the same-host baseline. All five environments
passed the functional and reference suites in native and common
builds. Each full chart contains 1,997 cases, including 138 math
cases with the 1.2× target.

| Environment and compiler | Common math targets | Native math targets |
| --- | ---: | ---: |
| George2, GCC 11.4 | 101 → 112 / 138 | 104 → 110 / 138 |
| Bill-WSL, Clang 21.1.8 | 95 → 102 / 138 | 94 → 99 / 138 |
| Linux ARM64, GCC 13.3 | 134 → 134 / 138 | 136 → 137 / 138 |
| Bill Windows x86-64, MSVC and Zig 0.17.1 | 93 → 111 / 138 | 103 → 115 / 138 |
| Fred Windows ARM64, MSVC and Zig 0.17.1 | 119 → 127 / 138 | 132 / 138 |

Fred's preceding checkout was measured in common mode. Its
native score is for the current checkout. All 26 common sine,
cosine, and tangent cases reached target on George2 and
Bill-WSL. The public 1,024-element `arcsin`, `arctan`, and
`log1p` full benchmark cases are supplemental fixtures with
distinct inputs. The small repeating 1D test fixtures exercise a
different workload. Use the supplemental fixture when repeating
the full benchmark timing.

### Distinct inputs in the common inverse-trig and logarithm loops

Without fast FMA, evaluating two table entries together improves
distinct-input `arcsin`, `arccos`, `arctan`, `sinh`, and
`arcsinh`. Each lane uses the scalar grid's error bound. An
uncertain lane retains the scalar check and CORE-MATH fallback.
The George2 trial passed 25,526,652 reference and layout checks
with the floating-point flags and `errno` checked in all four
rounding modes.

| Common case | George2 GCC 11.4 before → after | Bill-WSL Clang 21.1.8 before → after |
| --- | ---: | ---: |
| `arcsin`, distinct 512 × 3 reused output | 12.341 → 10.176 µs | 12.886 → 10.043 µs |
| `arctan`, distinct 512 × 3 reused output | 10.800 → 8.901 µs | 10.452 → 8.311 µs |
| `log1p`, distinct 1,024 elements | 7.497 → 7.466 µs | 9.098 → 7.443 µs |
| `log1p`, distinct 512 × 3 reused output | 10.702 → 10.656 µs | 13.215 → 10.564 µs |
| `log1p`, positive wide range, 262,144 elements | 1.582 → 1.587 ms | 1.670 → 1.719 ms |

The table uses the isolated repeat on Bill-WSL. The George2
inverse-trig cases with reused output remain below 1.2×.

Sampling three input values lets the common `log1p` loop select
between the narrow table and the wide reduction. A wide value
inside a narrow array still takes the wider reduction or exact
fallback. On Bill-WSL this recovered the ordinary slowdown from
the previous wide-range change. The prior narrow-only build
took 10.574 µs for the reused-output case and 3.199 ms for the
positive wide case in this comparison. Outlining only the wide
case recovered less of the ordinary slowdown. Trying the narrow
calculation first for every array increased the positive wide
time to 2.052 ms on Bill-WSL and 1.932 ms on George2.

The unfused `atan2` trials recovered the division residual with
a split product and also tried a reciprocal. Both passed the
bit and floating-point checks. The George2 reused-output case
took 25.663 µs with the existing arithmetic, 26.495 µs with a
split product, and 25.664 µs with a reciprocal. The dense
262,144-element case slowed from 3.355 ms to 3.674 and 3.745 ms,
respectively. Keep the existing `atan2` arithmetic.

George2's clean `main` build (`e832edc`) uses glibc
`libmvec` for eligible native x86-64 calls. The December 15
rerun on the same GCC 11.4 and NumPy 2.5.5 setup moved from
55 to 113 common math targets and from 115 to 113 native math
targets with the shared candidate. Several distinct-input native
cases remain faster with the old path. On 262,144 ordinary
inputs per function, the old and current native results
differed by one ULP in 421 `arcsin`, 147 `arccos`, 515
`arctan`, 63,584 `log`, 20,600 `log1p`, 177 `exp`, and
213 `atan2` cases. The shared candidate keeps the CORE-MATH
result on the verified domain.

The clean `main` Bill-WSL build passed its mode and import checks.
Both modes reproduced two preexisting failures in
`test_python_scalar_operators_match_scalar_array` for float power.
A Python scalar and its one-element array counterpart emitted
different domain warnings. Both candidate builds passed those
tests in the same Clang and NumPy environment.

### Two-lane atan2 and scalar power in common builds

Without fast FMA, evaluate two ordinary `atan2` inputs together
using the shared table and a split product to recover the
quotient residual. The scalar check handles uncertain lanes
and inputs outside the supported interval. A trial without the
scalar finite-input guard changed the exception flags for NaNs.
The guarded trial matched 25,526,652 bit and layout comparisons,
including the flag and `errno` checks in all four rounding modes,
on George2 GCC 11.4 and Bill-WSL Clang 21.1.8.

| Common `atan2` case | George2 before → after | Bill-WSL before → after |
| --- | ---: | ---: |
| 1,024 elements | 14.452 → 10.789 µs | 13.199 → 10.017 µs |
| Dense 262,144-element reused output | 3.346 → 2.583 ms | 3.048 → 2.256 ms |
| 512 × 3 reused output | 25.539 → 25.647 µs | 22.833 → 22.608 µs |

The 1,024-element and dense cases exceeded 1.2× NumPy in the
paired measurements. The scalar-broadcast case retains its
existing timing in this sample.

The common fast-FMA `power` loop can reuse the existing scalar
base and exponent paths. On Linux ARM64 with GCC 13.3, reused
512 × 3 output fell from 9.712 to 6.513 µs, the 32,768-element
scalar-exponent case from 192.437 to 143.175 µs, and the
scalar-base case from 202.725 to 119.994 µs. The scalar reuse
trial matched 25,165,824 CORE-MATH results and the edge, flags,
and `errno` checks. Native ARM64 continues to use its existing
pair loop when eligible.

The full Linux ARM64 common run reached all 138 math targets,
and the same-build repeat medians also reached all 138. The
512 × 3 reused-output power case measured 6.902 µs and 1.54×
NumPy in those repeats. On Fred with MSVC and Zig 0.17.1, the
same common case moved from 10.390 to 6.845 µs in the full
chart and from 0.976× to 1.480× NumPy.

Replacing the remaining fused exponent-product correction with
a split product passed the bit checks and slowed ordinary
`power` on both x86-64 compilers. George2's 1,024-element case
went from 15.442 to 16.251–16.567 µs and Bill-WSL's from 14.346
to 16.541–16.884 µs. The two-lane natural-log trial also slowed
George2's distinct 1,024-element case from 5.884 to 7.319 µs.
On Bill-WSL the two-lane trial improved that case from 5.782
to 5.395 µs and the reused-output `log2` from 8.457 to 6.801 µs.
Both cases remained below 1.2× on Bill-WSL.
Keep the existing scalar logarithm loop and the fused exponent
correction on these targets.

The final December 15 checkout used `_probe_transcendental.c`
SHA-256 prefix `18961406eed7`. All five environments passed the
functional and reference suites in both build modes. The full
benchmarks and the same-build math repeats gave the following
counts out of 138.

| Environment | Clean main common | Candidate common full | Candidate common repeats | Candidate native full |
| --- | ---: | ---: | ---: | ---: |
| George2, GCC 11.4 | 55 | 113 | 109 | 122 |
| Bill-WSL, Clang 21.1.8 | 56 | 103 | 104 | 111 |
| Linux ARM64, GCC 13.3 | 74 | 138 | 138 | 137 |
| Bill Windows x86-64, MSVC and Zig 0.17.1 | 68 | 110 | 113 | 119 |
| Fred Windows ARM64, MSVC and Zig 0.17.1 | 67 | 128 | 128 | 136 |

The main comparisons used fresh December 15 runs on George2,
Bill-WSL, and Fred, and the saved December 14 runs on Linux
ARM64 and Bill Windows. George2's native repeat count was 112,
and Fred's was 135. These are separate measurements from the
full charts. Bill-WSL's preceding common build met 97 targets
in its repeat medians. The final build met 104, with the
1,024-element `arctan2` going from 12.478 to 10.059 µs and from
1.181× to 1.527× NumPy. Bill-WSL still misses for the 512 × 3
reused-output logarithms, `power`, and scalar-broadcast
`arctan2`.

On Fred, paired repetitions measured 8 × 12 contiguous
`arccos` at 0.365 → 0.362 µs and `tan` at 0.408 → 0.409 µs.
The 512 × 3 reused-output `power` gain held at 10.306 → 6.821 µs.
The final macOS checkout remains unverified because SSH to
`theburrow` returned `No route to host`.

## CORE-MATH scalar trig probe

An isolated probe built CORE-MATH `sin`, `cos`, and `tan` from commit
`6dbc24a4ad09d6270979f453955d5cd1f73a22c1` with GCC 13.3, `-O3`,
`-frounding-math`, `-ffp-contract=off`, and `CORE_MATH_SUPPORT_ERRNO`.
The upstream worst-case checks passed 33,455,448 comparisons with MPFR
on Linux ARM64 over all four rounding modes. A separate corpus of 242,433
finite binary64 values gave byte-identical results for all three functions
in all four modes on native ARM64 and on two emulated Linux x86-64 builds,
one baseline and one with FMA. The x86-64 runs checked result bits.
[CORE-MATH](https://core-math.gitlabpages.inria.fr/)

Two alternating timing runs on Linux ARM64 with glibc 2.39 used the same
262,144 input values for each comparison and reused the output buffers.
The scalar columns use standalone C loops. The native column includes
nvarray's array dispatch and its existing vector kernels when eligible.

| Input range | Function | glibc scalar | CORE-MATH scalar | nvarray native |
| --- | --- | ---: | ---: | ---: |
| 0.05 to 0.9 | sin | 0.954 ms | 1.592 ms | 0.353 ms |
| 0.05 to 0.9 | cos | 0.906 ms | 1.302 ms | 0.389 ms |
| 0.05 to 0.9 | tan | 0.974 ms | 2.618 ms | 0.519 ms |
| ±1e100 | sin | 12.157 ms | 1.716 ms | 12.170 ms |
| ±1e100 | cos | 12.255 ms | 1.633 ms | 12.304 ms |
| ±1e100 | tan | 12.821 ms | 3.807 ms | 12.788 ms |

For ±5,000, CORE-MATH was close to scalar glibc for sine and cosine, and
tangent took 3.42 ms versus 2.03 ms. The bounded-input regression rules
out a blanket replacement under the current throughput targets. The
large-argument gains and reproducible finite results make it useful as a
reference. The probe stayed outside the nvarray extension.

Special-value probes on ARM64 found `cr_sin` discarding NaN payloads and
differences in subnormal `errno` and floating-point flags. Exact agreement on
finite outputs and agreement on special-value policy require separate checks.
The upstream C uses 128-bit integer extensions and compiler builtins. A
Windows MSVC build and Windows timings remain unverified.

### Table-based common sine experiment

A separate scalar C prototype used MPFR-generated sine and cosine values
at multiples of π/16384. For each input, it used fused multiply-add to
compute the displacement from the nearest table entry, then reconstructed
the sine with a short polynomial. It accepted the result when both ends of
an estimated error interval rounded to the same binary64 value. For
ambiguous inputs, arguments outside the fast range, and rounding modes
other than round-to-nearest, it called CORE-MATH.

The direct table covers absolute arguments through 4 and addresses about
489 KiB of table data. Folding the table index and restoring the sine and
cosine signs uses one quadrant of about 192 KiB and extends the fast range
to absolute arguments through 8,192. Both start at an absolute argument
of 1/32. A coarser one-quadrant table uses about 48 KiB but missed the
1.2× NumPy target on the ordered bounded cases. Taking a separate direct
branch for the first quadrant also slowed shuffled inputs across that
branch substantially. The consistent fold was faster there.

Two consecutive runs pinned to one CPU on Linux ARM64 WSL2 used GCC 13.3,
the same flags as the scalar probe, glibc 2.39, and NumPy 2.5.5. The
following medians are from the second run, with 262,144 ordered values
and reused output buffers. Prototype and CORE-MATH timings cover
standalone C loops. The NumPy and nvarray timings include their `out=`
call paths. Times are in milliseconds.

| Input range | NumPy | nvarray native | CORE-MATH | Direct table | One-quadrant table |
| --- | ---: | ---: | ---: | ---: | ---: |
| 0.05 to 0.9 | 0.942 | 0.344 | 1.377 | 0.572 | 0.677 |
| ±4 | 1.118 | 1.115 | 1.424 | 0.601 | 0.726 |
| ±5,000 | 1.546 | 1.542 | 1.406 | 1.567 | 0.818 |
| ±1e100 | 12.261 | 12.194 | 1.715 | 1.828 | 1.837 |

The finer one-quadrant kernel handled 99.5% of the bounded inputs and
99.3% of the ±5,000 inputs without a fallback. It beat NumPy by 1.24×
to 1.74× on the ordered 1,024-element fixtures, depending on the range
through ±5,000. Its bounded throughput at both sizes still trailed the
current native kernel. The huge-argument speedup comes from CORE-MATH's
large-argument reduction.

Every prototype matched CORE-MATH in 12,797,833 input and rounding-mode
comparisons on ARM64, including upstream hard cases, random bit patterns,
and neighbors of table boundaries and multiples of π/2. The direct and
one-quadrant candidates also matched CORE-MATH and ARM64 result bits for
1,042,433 inputs in each of four rounding modes on emulated Linux x86-64
with baseline and FMA-enabled builds. The checks compared result bits.
Production use requires validating the error intervals for the entire
fast domain and checking floating-point flags, compiler portability, and
throughput on other hardware. The experiment covered only binary64 sine
and ran outside the extension.

### Shared sine and cosine table and tangent follow-up

Cosine uses the sine table by shifting the integer anchor by a quarter
turn. The residual is still computed from the original argument, so this
implements the phase shift without rounding a floating-point sum with
π/2. Tangent uses the same grid spacing and range reduction, with its own
table of tangent high and low parts and the squared secant of each anchor.
With `t = tan(anchor)` and `u = tan(residual)`, the correction is
`u * (1 + t*t) / (1 - t*u)`. The fast tangent path sends anchors with
`abs(t) > 8` to CORE-MATH to cover the poles. Checking the folded index
before the table load achieves the same cutoff and improves bounded
throughput. The sine and cosine paths share about 192 KiB of table data.
The eligible tangent rows account for another 177 KiB. All three
prototypes use CORE-MATH outside the fast range and for rounding modes
other than nearest-even.

An MPFR checker using directed rounding enclosed the true grid step and
its inverse, the 8,193 sine/cosine rows, and the 7,544 tangent rows its
fast path can use. For `1/32 <= abs(x) <= 8192`, the rounded index keeps
the residual below `1e-4`. The two rounded reduction operations, low-step
product, and error in the split step contribute at most `2^-66 + 2^-93`
of absolute residual error. The sine and cosine error budget includes
the table, Taylor remainders, polynomial evaluation, fused reconstruction,
and the rounding of both endpoint adjustments. Its sum is below
`0.365 * 2^-63`. For tangent with a precomputed squared secant and a
division, propagate the residual error through the cubic approximation
to tangent. Then bound the numerator and denominator errors separately
using `abs(t) <= 8 + 2^-50` and `abs(u) < 1/9900`. The total, including
endpoint rounding, is below `0.823 * 2^-63` times the exact squared
secant. This fits the interval margin scaled by the stored squared
secant. When the two endpoint additions round to the same value, the
exact result rounds to that value as well. These bounds apply to the
stated binary64 operation order with explicit FMA and nearest-even
rounding.

Two alternating timing runs on Linux ARM64 WSL2 used GCC 13.3, the flags
in the scalar probe above, glibc 2.39, and NumPy 2.5.5. The following
medians from the repeat use 262,144 ordered inputs with reused outputs.
Times are in milliseconds. The prototype is timed as a standalone C
loop. NumPy and native nvarray include their array `out=` call paths.

| Range | Function | NumPy | nvarray native | CORE-MATH | Prototype |
| --- | --- | ---: | ---: | ---: | ---: |
| 0.05 to 0.9 | sin | 0.941 | 0.348 | 1.401 | 0.696 |
| 0.05 to 0.9 | cos | 0.918 | 0.392 | 1.278 | 0.649 |
| 0.05 to 0.9 | tan | 0.998 | 0.520 | 2.701 | 0.710 |
| ±4 | sin | 1.125 | 1.124 | 1.456 | 0.726 |
| ±4 | cos | 1.149 | 1.141 | 1.308 | 0.674 |
| ±4 | tan | 1.354 | 1.347 | 2.690 | 0.905 |
| ±5,000 | sin | 1.579 | 1.618 | 1.420 | 0.816 |
| ±5,000 | cos | 1.713 | 1.684 | 1.421 | 0.803 |
| ±5,000 | tan | 2.072 | 2.072 | 3.537 | 1.110 |
| ±1e100 | sin | 12.761 | 12.349 | 1.739 | 1.871 |
| ±1e100 | cos | 12.534 | 12.333 | 1.674 | 1.792 |
| ±1e100 | tan | 13.073 | 13.062 | 4.015 | 4.044 |

Each run cleared 1.2× NumPy on all 42 standalone cases, covering ordered
and shuffled inputs at 1,024 and 262,144 elements. The narrowest margins
were on ordered bounded inputs at 1,024 elements. The repeated speedups
were 1.20× to 1.23× for sine, 1.22× to 1.27× for cosine, and 1.22× to
1.26× for tangent. The coarse π/8192 tangent table with its wider error
interval missed the bounded target. The fine table and index cutoff
brought bounded tangent from 0.943 ms in the first variant to 0.710 ms.

All three candidates matched CORE-MATH result bits across 37,187,343
input, function, and rounding-mode comparisons on ARM64. A separate
1,042,433-input corpus produced identical bits for all three functions
in all four rounding modes on native ARM64 and emulated Linux x86-64
with and without an FMA-enabled build. A 504-case check also matched
CORE-MATH result bits, `errno`, and floating-point exception flags on
ARM64. This check does not settle nvarray's own special-value policy.
The experiments ran outside the extension. Real x86-64 and Windows
throughput, full array fixtures, and integration with native dispatch
remain open.

### Array integration and MSVC build check

An isolated checkout routed the three operations through the common C
loops for allocating calls, output reuse, and contiguous and strided
inputs on Linux ARM64. The compiled fallback remains CORE-MATH for
finite normal arguments. Zeros, subnormals, and nonfinite inputs use the
system functions to retain the platform's existing behavior for those
values. Strict cross-platform agreement for those special inputs needs
its own policy. The full functional suite passed, and 24,336 additional
comparisons matched CORE-MATH for normal scalar inputs, contiguous,
reversed, strided and transposed arrays, and exact and partial `out=`
overlap across all four rounding modes.

The first native and common full runs each had 23 of the 26 direct
`sin`, `cos`, and `tan` rows above target. The three misses were on
ordered 2D tangent fixtures. Both 48 × 64 layouts include values below
1/32, where the initial range check called CORE-MATH. Widening the
tangent fast range down to 1/128 preserved the error bound and reduced
the standalone 48 × 64 loop from about 10.9 µs to 10.1 µs in both
directions. A reciprocal with FMA and a polynomial replacement for the
division gave no further gain on these fixtures.

The final checkout passed 11,527 tests with 37 skipped. The full native
run met all 26 trig targets and 1,980 of 1,997 targets overall. The full
common run met 25 of 26 trig targets and 1,878 of 1,997 overall. Its
8 × 12 contiguous sine was the one trig miss at 1.14× NumPy. A repeat
on the unchanged common build with the same fixture and 49 batches of
1,000 alternating calls put it at 1.46×. On the unchanged native and
common builds, the 48 × 64 contiguous tangent fixture repeated at
1.21× and the reversed fixture at 1.24×. The existing Linux ARM64 native
kernel still took about 1.44 µs on the ordered 1,024-element sine fixture,
compared with about 2.5 µs with the common kernel. The linked Linux
extension grew by about 441 KiB in the `size` text, data, and BSS total,
including the tables and CORE-MATH, relative to the existing native
extension.

The installed MSVC ARM64 toolchain compiled the table-driven C kernel
into an object with `/fp:strict`. It rejected the pinned CORE-MATH sine
fallback at `unsigned __int128` with C4235 and also rejected GNU syntax
later in the file. The existing Windows checkout was untouched. The
fallback needs a compatible compiler or a port before an integrated
Windows benchmark can run. Windows ARM64 is available through the host
of this WSL2 environment. Real Intel hardware remains unmeasured.

### Windows Cython and Clang mixed-build check

Cython 3.3.2 and setuptools built and imported a native Windows ARM64
extension on CPython 3.15.0. The Cython wrapper passed typed buffers to
the C table kernel through `cdef extern`. MSVC accepted the original
table source as an object but left `__builtin_roundeven` unresolved at
link time. Using C `nearbyint` after the existing nearest-even mode
check fixed that dependency. The table object used MSVC 14.51 with
`/MD /fp:strict`, matching the extension's CRT linkage.

The pinned CORE-MATH sine, cosine and tangent sources compiled as
unmodified Windows COFF objects with the Clang frontend in Zig 0.17.1.
The build targeted `aarch64-windows-msvc` with the installed MSVC and
UCRT headers and used `-O3 -frounding-math -ffp-contract=off`. The MSVC
linker accepted all three objects in the Cython `.pyd`, and `dumpbin`
showed the usual CPython and Windows runtime dependencies. The 128-bit
arithmetic stayed inside the C objects. The extension interface passed
only standard C types.

The imported ARM64 extension matched 12,508,812 normal-input result
bits from the Linux ARM64 corpus across all four rounding modes. The
same C sources also built as `x86_64-windows-msvc` objects and linked
into an x64 executable. Windows x64 emulation on the ARM64 host gave
the same result-bit counts. Each Windows run had 150 differences in
384 zero or subnormal comparisons against the Linux CORE-MATH
reference. The Windows test deliberately used the system functions
for those special inputs. Both builds were temporary probes. The
packaged nvarray build and native x64 timings remain to be verified.

### Packaged trig candidate and Windows ARM64 throughput

A Windows ARM64 package candidate linked the shared table and the
pinned CORE-MATH sources into `nvarray._core`. Compiling the table under
MSVC `/fp:strict` emitted calls to UCRT `fma` and `nearbyint` and met
3 of 26 trig targets. Clang with `-frounding-math -ffp-contract=off`
emitted native fused operations and met 17 of 26 in the first native
run. The 1,024-element sine median fell from 31.7 µs to 2.52 µs.
This change kept MSVC for the generated Cython wrapper and linker.

The scalar common build still missed several 2D and output-reuse
targets. The candidate added a two-lane ARM64 path for bounded angles
with unit or reversed strides. It reduces both angles together,
loads each lane's table entry, and checks the rounding intervals
independently so an ambiguous lane can fall back on its own. For
bounded tangent, a table of four Taylor coefficients replaces the
division used by the wider-range scalar path. The new tangent path
applies through absolute arguments of 7/8. MPFR directed bounds
certified all 4,565 coefficient rows and the fourth-degree polynomial
used less than 0.881 of its scaled `2^-63` rounding margin, including
the fifth-order remainder, reduction error, coefficient rounding,
four fused Horner operations, and endpoint adjustments.

The final Windows ARM64 native candidate passed all 26 trig rows
and the full functional suite passed 10,752 tests with 812 skips.
The 48 × 64 contiguous sine, cosine, and tangent fixtures took about
5.7, 6.0, and 7.3 µs in the first two-lane run. Same-build repeats of
the 48 × 64 tangent fixtures beat NumPy by 1.29× contiguous and 1.27×
reversed. The final common build reported 17 of 26 trig rows meeting
target. Its misses were both 48 × 64 layouts for all three calls, the
8 × 12 contiguous tangent case, and 512 × 3 output reuse for sine and
tangent. Across the full suite 1,974 of 1,997 native and 1,753 of 1,997
common comparisons met their targets. The trig timings establish the
need for the ARM64 specialization on this host.

The source distribution declares Windows Zig as a build-only
dependency. The Windows linker still consumes ordinary COFF objects.
The x64 baseline Clang target otherwise emits a call to `roundeven`,
which the Windows SDK did not resolve. On targets without a direct
instruction, adding and subtracting `2^52` rounds the scaled grid
index because nearest-even is active and the index is below `2^26`.
With that change, the baseline Windows x64 executable linked and
matched 12,508,812 normal-input results on Windows x64 emulation.
The Windows ARM64 wheel built from an isolated source distribution,
installed into a separate directory, and matched the same 12,508,812
normal-input results through the public `out=` calls. The Windows
wheel and the Linux candidate also matched on all 384 zero
or subnormal results in that corpus. Both differed from the all-
CORE-MATH reference in 150 of those cases because they preserve
system behavior for those inputs. Zig is absent from the wheel's
runtime dependency metadata.
The real Intel throughput target and macOS qualification still need
hardware runs. All package and benchmark checks use an isolated
candidate and leave the release checkout untouched.

The final Linux ARM64 build passed 11,527 tests with 37 skips and
met all 26 trig targets. Its common build met 25 of 26, with the
8 × 12 contiguous tangent reported at 1.125× NumPy in both full runs
from the same source and flags. Across the full suite the final Linux
native build met 1,980 of 1,997 targets, and the common runs met 1,883
and 1,872. On Linux and Windows the common builds disable the two-lane
trig path as well as the preexisting NEON paths. The source and Windows
wheel include the CORE-MATH license notices.

### Shared reference for the remaining transcendental calls

The additional binary64 calls are `arcsin`, `arccos`, `arctan`,
`arctan2`, `sinh`, `arcsinh`, `exp`, `expm1`, `log`, `log2`, `log10`,
`log1p`, and floating `power` (`pow` and `**`). The isolated all-call
reference uses the same pinned CORE-MATH revision as the trig candidate.
It keeps existing domain and exceptional-value fallbacks and the integer
power paths. Direct CORE-MATH loops did not meet 1.2× NumPy for any of
the thirteen operations on the 262,144-element repeated 1D fixture on
Linux ARM64 with GCC 13.3. For example, raw CORE-MATH took 2.15 ms for
`arctan` and 5.83 ms for `power`, compared with 0.86 ms and 1.72 ms for
NumPy 2.5.5 on those inputs.

The reference candidate passed 11,527 functional tests on Linux ARM64
and 10,752 on Windows ARM64, with 37 and 812 skips, respectively. Both
array builds matched 13,893,632 references across allocating calls,
reused outputs, reversed and strided inputs, and the floating power
operator in all four rounding modes. The bounded fast-path experiments
use split table values, four terms of a Taylor expansion, an endpoint
rounding check, and the pinned reference for ambiguous values and
arguments outside their fast ranges. On the repeated 1,024-element
power fixture, two-lane ARM64 power took 4.36 µs compared with 5.21 µs
for the tuned scalar path and 6.91 µs for NumPy in the standalone probe.

The full suite exposed repeated rounding fallbacks for 2D `arctan`.
For that call, doubling the grid resolution and reducing the interval
radius from 2⁻⁶² to 2⁻⁶⁴ moved the worst Linux ARM64 layout from 0.66×
to above 1.5× NumPy. Mixed-type outputs with small integral exponents
benefit from separate cases for `x`, `x*x`, and a fourth power with a
fused residual for the intermediate square. Keep system `pow` in the
internal norm and rounding implementations. Applying the experimental
public `power` backend inside the norm loop raised Linux ARM64 `ord=3`
for 512 values from 3.85 µs to 13.54 µs.

Use the ARM64 pairs only where the portable loop leaves a throughput
gap. The pair implementations gather the same coefficients and use
the same rounding bounds as the common kernels. Adding a power-of-two
grid bias under nearest-even obtains both the exact grid index and the
rounded anchor for `exp`, `expm1`, and the inverse-trig grids. The bias
is chosen so the spacing between adjacent doubles equals the grid
spacing. This removes the float-to-integer conversion and rescaling
from the reduction. CORE-MATH handles other rounding modes.

An independent check uses directed 220-bit MPFR intervals for each
table constant. It found a spurious residual of −2⁻³³⁴ at one exact
`log2` anchor. Generate the integral anchors directly with a zero
residual. The fast-path arithmetic budgets are checked separately.
The two array corpora exercise 34,603,008 comparisons per build across
the four rounding modes, including inputs specifically drawn from the
fast ranges, reversed 2D layouts, and aliasing.

The edge-value policy still calls the platform math library for some
inputs. An ARM64 comparison across 7,504 edge and rounding-mode cases
found 254 bit differences, of which 160 were between NaNs. The remaining
94 include `arctan2` with axes or subnormal operands and overflow-adjacent
`sinh`. The normal-input corpus and the edge corpus measure different
properties. An x86-64 Windows executable built from the same C sources
also matched 6,815,744 results against the two Linux reference corpora
under Windows ARM64 emulation. It exercises the scalar kernels and the
four rounding modes. Intel throughput and the full x86-64 extension
remain to be measured on Intel hardware.

The bounded grids are expensive in binary size. The generated header
is 18.4 MB and the Linux extension has 6.0 MB more read-only data than
the trig-only candidate. Public calls reusing an output on 262,144
values show what happens when most arguments reach CORE-MATH. For
`exp` across [−600, 600], 432 inputs (0.165%) are eligible for the
table path. On the unchanged Windows ARM64 build, repeats of the
original public benchmark gave 1.212 ms for the candidate and
0.584–0.586 ms for NumPy. A focused repeat gave 1.235 and 0.590 ms.
The first 5.95 ms Windows `exp` result did not reproduce, and the
first 6.05 ms `sinh` result likewise repeated at 1.64–1.68 ms.
Linux ARM64 `exp` measured 1.261 ms for the candidate and 0.790 ms
for NumPy in the focused repeat. Standalone loops calling each build's
compiled CORE-MATH `exp` took 0.996 ms on Windows and 1.013 ms on Linux.
The preceding Windows nvarray build took 0.599 ms for the same
call with a reused output. The bigger Windows shortfall relative to
NumPy comes from the faster comparison baseline.

For `power`, with bases spaced logarithmically from `exp(-30)` to
`exp(30)` and exponents from 0.04 to 2, NumPy and the candidate took
1.66 and 5.66 ms on Linux, and 1.66 and 6.18–6.22 ms in the two
Windows repeats. The preceding Linux candidate took 0.66 and 1.53 ms
for `exp` and `power`, respectively. Within the ordinary dense input
ranges, the new Linux `exp` and `power` measured 1.97× and 1.49× NumPy.
The table check uses
[GNU MPFR](https://www.mpfr.org/mpfr-current/mpfr.html).

On Linux ARM64, the two-lane `log2` kernel varied from 2.56 to 3.61 µs
for the 1,024-element case across three runs, with a median speedup of
1.044×. The preceding scalar loop measured 2.70 µs versus 3.87 µs for
NumPy and cleared the two major 2D layout cases. Restrict the two-lane
dispatch to Windows ARM64, where the 48 × 64 common cases are still
below target. The preprocessed Windows code is identical with this
Linux dispatch change applied.

The unchanged Windows ARM64 build used MSVC 14.51 with Zig 0.17.1
for the C objects. In the median of three native runs, four out of 132
transcendental cases miss 1.2×. They are `exp` at 1,024 elements
(1.189×), 48 × 64 contiguous `exp` (1.161×), 48 × 64 reversed `exp`
(1.164×), and 48 × 64 reversed `arccos` (1.198×). The native median
meets 1,975 of 1,997 targets overall. The common Windows run meets
116 of 132 transcendental targets and 1,797 of 1,997 overall. Its
transcendental misses cover mixed-type broadcast `power`, reused
`power` output, 48 × 64 `log2`, and several `sin`, `cos`, and `tan`
layouts. The Linux native candidate meets all 132 transcendental
targets and 1,978 of 1,997 overall. Linux common meets 129 of 132 and
1,931 of 1,997 overall. Its transcendental misses are reused `power`
output (1.063×), contiguous 512 × 3 `int64/float64` broadcast `power`
(1.167×), and reused `arctan2` output (1.167×). The native and common
`empty(1024)` timings on both systems meet the 1.2× allocation target.

#### Wide-range `exp` reduction probe

Use `x = k·log(2)/4096 + r` to reduce ordinary inputs to one interval.
Split the grid step into two doubles, evaluate the existing exponential
polynomial on the small residual, and rescale the rounded result by a
power of two. One table of 4,096 split anchors takes 64 KiB. CORE-MATH
handles ambiguous rounding, inputs outside the probe's supported range,
and rounding directions other than nearest-even.

On 262,144 values from −600 to 600 with preallocated outputs, the
standalone scalar loop took 0.455 ms on Windows ARM64 with Zig/Clang
0.17.1 and 0.532 ms on Linux ARM64 with GCC 13.3. In the same runs
NumPy 2.5.5 took 0.599 and 0.832 ms, and the existing candidate's public
`exp` took 1.244 and 1.292 ms. The two-lane implementation took 0.481 ms
on Windows and 0.456 ms on Linux. The existing narrow path remains faster
on 0.05 to 0.95, where its public call took 0.375 ms on Windows and
0.355 ms on Linux versus 0.443 and 0.542 ms for the scalar probe.

Both probes matched CORE-MATH in 6,291,448 comparisons per system,
including inputs near reduction boundaries and all four rounding modes.
Directed MPFR intervals verified the anchor table and the two rounded
reduction constants. The arithmetic bound is 21% of the endpoint
radius within the active range. These are standalone kernel results.
The public array path and the effect on the full suite await integration.

#### Integrated wide-range `exp` and `power`

Keep the bounded pair loops for the narrow inputs. When both lanes
leave their supported ranges, continue with the portable scalar loop.
This avoids running a redundant SIMD range check over a broad array.
Adding the expanded scalar `exp` reduction only behind the old pair
fallback initially cost 0.78 ms on Linux ARM64 and 0.62 ms on Windows
ARM64 for 262,144 values from −600 to 600. Moving the fallback to a
scalar loop brought that down to roughly 0.62 and 0.48 ms, respectively.

General `power` keeps a two-part `log2(x)` through multiplication by
the exponent, then uses the same `exp2` anchor table as the wide `exp`
kernel. A natural-log variant was close to NumPy parity. The base-2
variant removes the split `log(2)` product from the logarithm and
reduces the product directly onto the dyadic anchor grid. It matched
7,076,946 finite reference results on Linux ARM64. A conservative
arithmetic bound occupies less than 68% of the endpoint radius. The
two-lane natural-log probe was slower than scalar on Windows ARM64,
and the Linux gain was too small to justify another specialized path.
The wide kernels share the new 64 KiB table. `power` reuses the
existing `log2` anchors.

With reusable outputs on 262,144 elements, the first integrated run
measured wide `exp` at 0.613 ms on Linux ARM64 and 0.499 ms on Windows
ARM64. NumPy 2.5.5 took 0.795 and 0.624 ms. Wide `power` measured 1.347
and 1.306 ms on the same systems, versus 1.665 and 1.655 ms for NumPy.
The `power` bases are logarithmically spaced between `exp(-30)` and
`exp(30)`, with exponents from 0.04 to 2. Linux used GCC 13.3 and
Windows used MSVC 14.51 with Zig 0.17.1 for the C objects.

The final routing step makes the wide-array decision before the native
pair dispatch, so the common build runs the same tight scalar loop.
The first integration left a per-element dispatch in common `power`,
costing 1.72 ms on Linux ARM64 and 1.90 ms on Windows ARM64 on the broad
fixture. Moving the selection ahead of that loop cut Linux common
`power` to 1.352 ms versus 1.668 ms for NumPy. On Linux the final common
`exp` also reached 1.278× NumPy (0.621 versus 0.794 ms). The final two
ARM64 builds matched both public-array corpora. All 7,504 edge values
per platform also matched the preceding candidate, including the
platform-specific results preserved by its exceptional fallbacks.

The final three-run medians on Windows ARM64 put the common wide `exp`
at 0.465 ms versus 0.585 ms for NumPy, and common wide `power` at
1.260 ms versus 1.658 ms. Native wide `exp` and `power` reach 1.26× and
1.35× NumPy on Windows and 1.27× and 1.23× on Linux. In the full suite,
native Linux meets 132 of 132 transcendental targets and 1,978 of 1,997
overall. Native Windows meets 130 of 132 and 1,972 of 1,997. The two
Windows misses are 48 × 64 `exp`, contiguous at 1.097× and reversed at
0.986×. The common runs meet 130 of 132 on Linux and 113 of 132 on
Windows, with 1,931 and 1,803 overall. The C scalar kernels also matched
6,815,744 reference results in the Windows x86-64 smoke test under
emulation. Physical Intel and macOS runs remain pending.

The [Intel and macOS qualification guide](TRANSCENDENTAL_HANDOFF.md)
uses the `integration/shared-transcendentals` branch, its full benchmark
fixtures, and the [checked-in ARM64 reference data and results](transcendental_validation/README.md).
It keeps the shared numerical backend as the starting point for performance
work on both targets.

## Windows ARM64 reduction follow-up

MSVC ARM64 builds leave the existing NEON extrema reducers disabled because
their guards use GCC/Clang architecture macros. The MSVC ARM64 toolchain
provides the double-precision NEON intrinsics through `arm_neon.h`. Enable
individual kernels after checking their compiler and floating-point assumptions.

For 2D float extrema, reduce pairs of adjacent columns in NEON registers
for axis 0 and use the existing contiguous NEON reducer for unit-stride
slices on axis 1. Rebase reversed columns to the physical start of each
row. Reverse the output pairs for axis 0 and scan in logical order for the
first zero on axis 1. Use strict comparisons for axis 0 to preserve the
first equal value, and detect NaNs from their integer bits before comparing.
The scalar fallback retains NaN payload handling and covers alternate
FPCR modes that affect comparisons.

On native Windows ARM64 with NumPy 2.5.5, focused 48 × 64 float64 timings
for both axes and both layouts were 1.23–1.33 µs, or 1.79–2.18× NumPy.
The correctness suite passed 10,443 tests with 893 skips. Another 64
focused UCRT comparisons matched the strided scalar fallback for results
and exception flags across all four rounding modes.

For contiguous `fmin` and `fmax`, MSVC can use the same NEON numeric
min/max and FPSR rollback as GCC and Clang by reading and writing
`ARM64_FPSR` through the status-register intrinsics. Replay requires
disjoint output because exact in-place writes can destroy an operand's
original NaN payload. Integer-only classification NEON kernels can be
enabled independently of rounding mode and exception state.

The NEON index reducers reuse the value reduction, then scan for the first
equal lane to preserve tie order. Use FPSR rollback on a speculative NaN
result before returning to the original contiguous loop. The directed-round
and rint kernels can use MSVC's FPCR intrinsic to keep their guarded
floating-point behavior. The existing NEON integer shift masks keep
out-of-range and negative counts on their established results.

For boolean rows, normalize each input byte with a comparison to zero
before using it as a truth value. Buffer-backed booleans can contain
noncanonical bytes. Float64 comparisons use NEON ordered and equality
compares and share the classification kernel's mask-to-byte packing.
On native Windows ARM64, the resulting comparison values and UCRT
exception flags matched strided scalar inputs under all four rounding modes.

For scalar-bound `fmin` and `fmax`, screen source lanes for NaNs before
storing so the kernel can stop safely with exact in-place output. The
integer-bit `sign` and logical XOR kernels preserve signaling NaN checks
on MSVC. Contiguous division can vectorize both the integer-bit zero
scan and the subsequent division when the operands pass that scan.
The existing vector `sqrt` kernel regressed on this machine despite
matching results and flags. The 48 × 64 contiguous case took 7.36 µs
with the kernel versus about 2 µs before enabling it. The later
Windows ARM64 implementation uses a plain native loop for contiguous
inputs and direct NEON square root with lane reversal for reversed inputs.

An isolated MSVC `/O2` probe at 3,072 doubles measured 1.37 µs for a
`std::sqrt` loop, 1.38 µs for explicit `vsqrtq_f64`, and 2.38 µs for
a separate NaN scan plus `vsqrtq_f64`. The assembly shows MSVC already
emitting vector `fsqrt` for the plain loop. Focus on the surrounding
checks and dispatch before changing the instruction selection.

The saved Linux ARM64 report shows 1.69–2.76× NumPy for output-reuse
`log`, `exp`, `tan`, `cos`, and `sin`. The Linux implementation
resolves the two-double glibc libmvec routines. The same Windows ARM64
cases measured 1.04–1.10× NumPy. MSVC's NEON header provides
`vsqrtq_f64` and has no matching double-vector trig, exp, or log
intrinsics. Arm Performance Libraries supplies libamath for Windows
ARM64 and is a candidate for a separate vector math evaluation.

The Windows Intel ordered `searchsorted` merge and mixed-output
column traversal also work on Windows ARM64 with FPCR checks. Keep the
existing nonoverlapping row requirement so reordered stores are safe.

For three-column `argmin` and `argmax`, `vld3q_f64` deinterleaves two
rows so strict comparisons can keep the first tied index. NaN-containing
rows resume the original serial loop. The Windows ARM64 output-reuse
fixtures reached 4.71–4.72× NumPy. The native integer unary and
scalar-count shift kernels also brought large `abs`, `negative`, and
output-reuse shifts above 1.2× NumPy in the same run.

Use a preloaded scalar vector for either side of `copysign`. Selecting
the sign bit preserves all other bits, including NaN payloads. For
mixed-type broadcast power, the existing per-column cache can share
the Windows ARM64 UCRT path after validating the default FPCR modes.

For pairwise `minimum` and `maximum`, four independent signaling-NaN
accumulators let MSVC use straight-line compare and select instructions.
This reduced the 1,024-element cases from about 1.0 µs to 0.57 µs. The
Windows Intel narrow integer remainder check regressed on ARM64, where
the branch cost outweighed any savings from narrowing the divide.

For contiguous default `linspace` with scalar endpoints, write directly
into the float64 result. Every element is assigned, so a zero fill is
unnecessary. Keep the final endpoint assignment and the original
multiply-then-add order. Contiguous Boolean concatenation can normalize
buffer bytes with the existing NEON nonzero test in forward and reverse
order.

Direct stable sorting of double values was slower than sorting indices
on Windows ARM64. A bounded histogram can sort densely repeated integral
double values while keeping the existing stable path for fractions,
negative zeros, NaNs and larger magnitudes. Screen with integer bit tests
so rejected inputs leave the floating-point environment untouched.
For contiguous int64 bitwise operations, use the same two-lane loop for
array operands and a scalar broadcast, with the existing scalar tail.

The repeated 1,024-element sort finished at 3.87 µs versus NumPy's
11.41 µs. Two final full runs each met 1,851 of 2,009 case targets,
up from 1,720 with the same policy on the ARM64 baseline. The latest
run met every listed parity target. The large `sin` and `log10`
slowdowns from the preceding run did not reproduce on the same build.

Specialize reflected shifts for direction and unit-stride orientation before
the NEON loop so it selects lanes and loads without runtime branches.
For stable argsort of bounded integral doubles, retain the validated bucket
for each input and scatter indices in input order from prefix offsets.
The saved buckets keep scattering safe even if buffer-backed input changes.
The 1,024-element repeated-value `argsort` reached 6.76× NumPy. For
scalar-bound `minimum` and `maximum`, specialize operand orientation
so the bound is loaded once and preserve left-NaN handling in the
shared compare/select routine.

Floating-point `count_nonzero` can sum per-lane equality-to-zero masks
in independent NEON registers, then subtract the zero count from the
processed length. The FPCR guard keeps exceptional comparison modes
on the original scalar path. The 1,024-element case reached 3.39× NumPy.
Boolean `where` reached 4.33× on contiguous and 5.29× on reversed
48 × 64 inputs after enabling the existing NEON byte selector.

Directly initialize the validated one-dimensional `frombuffer` view
with its known length and unit stride. Keep Cython's bound callable so
the `float` default remains inspectable. Large `frombuffer` reached
1.43× NumPy and large signed int64 comparisons reached 1.43–1.52×.

For Windows ARM64 `sqrt`, putting the contiguous `std::sqrt` loop in
the native helper allows MSVC to vectorize it without a separate scan.
Output-reuse `sqrt` reached 1.33× NumPy. Fortran export of three-column
rows uses the NEON deinterleaving load and reached 2.72× on 512 × 3.

The MSVC random probe matched `uniform_real_distribution` bit for bit
when using `generate_canonical`, but the unrolled version took 6.49 µs
versus 6.68 µs for 1,024 draws. That change alone would leave the main
generator gap in place.

Batch the standard MT19937 twist and temper steps with NEON, then feed
the same stream into MSVC's standard distributions. Vectorize the two
recurrence spans separately, keeping the final wraparound word scalar.
This preserves the compiler library's floating-point conversion and
integer rejection sampling, including when calls mix the distributions.
The isolated 1,024-sample draw fell from 6.68 µs to 1.76 µs with the
standard distribution still in use.

For the verified April 2026 MSVC STL, bulk floating draws can convert the
high 53 bits of each consecutive word pair in NEON. Leave the STL path
available on other versions, and use it for draws that cross a refill
boundary. Compare mixed real, integer and Boolean calls against the
original engine across odd-sized draws and reseeds.

For the same STL version, bounded integer and Boolean draws with a
32-bit range can consume buffered MT words directly. Hoist Lemire's
rejection threshold once per call and preserve the order and number
of consumed words. Wider ranges continue through the STL.
The integrated 1,024-element cases reached 3.00× NumPy for `rand`,
3.37× for `uniform`, and 6.31× for `randint`. A separate MSVC reference
matched all 3,840 mixed calls bit for bit across four rounding modes.

On this ARM64 machine, a bounded exact-integer division experiment
using NEON double division, floor, and fused remainder did not clear
the target. The operand screen and conversions offset the savings,
and paired divmod regressed. Explicit small-exponent branches also
slowed integer powers. Both experiments were removed.

Contiguous floating division can attempt the existing NEON kernel
before scanning divisors. Restore FPSR and replay through the original
path if invalid or division-by-zero was raised. This requires separate
output storage and default exception handling. The 1,024-element
`divide` and `true_divide` cases reached 1.35–1.37× NumPy. The
existing ordered column reduction also brought large float64 axis-0
`prod` to 2.18–2.27×.

Fuse int64-to-float conversion with ordered axis-0 means for unit-stride
columns, preserving each column's row order and avoiding a full-size
float array. Use the previous conversion path in directed rounding modes.
For repeated unary libm inputs, a shorter repeat sample makes the exact
scalar cache viable below 2,048 elements on Windows ARM64.

For int64 row means, convert pairs in the kernel and use the same
eight-accumulator sum tree as the float64 path. The 48 × 64 cases
reached 5.56–6.80× NumPy. The two-key cache for floating powers
regressed and was removed. A small cache for repeated integer divisor
pairs moved paired 1,024-element `divmod` close to parity, with zero
divisors and overflow continuing through the regular loop.

Retain the last seed's initial MT19937 state and restore it on reseeding
with the same value, even after intervening draws. The repeated seed
fixture reached 15.52× NumPy. A different seed still runs the full
initialization. For exact nvarray inputs that request a copy without a
dtype conversion, call the existing native array copier directly.

A validated finite upper-triangular matrix has a nonzero diagonal
and no pivot swaps. Skip the second NaN scan and pivot search while
retaining the scaled diagonal product. Copy contiguous float matrices
into the work buffer in one operation. The 32 × 32 determinant cases
reached 3.21–3.53× NumPy.

Repeated mixed broadcast remainder and floor division can use the
existing per-column cache with the original arithmetic as a callback.
Keep zero divisors and out-of-domain bases uncached to preserve warnings
and result semantics. Both dtype orders and output layouts for the
512 × 3 cases reached 4.63–5.41× NumPy. For floating logical OR, combine
the two magnitude bit patterns and test the result for zero.

For Boolean mask selection on Windows ARM64, turn each eight-byte block
into lane bits with a NEON nonzero comparison. Iterate its set bits in
order so sparse masks copy only the selected values. A focused reversed
48 × 64 fixture fell from about 3.6 µs to about 1.0 µs. Count and gather
from the same snapshot because writable masks can be shared externally.

The native signed integer divide loop can reuse the quotient to calculate
the remainder and correct both with a shared mask for mixed signs.
Stop before zero divisors and signed overflow so the established loop
still handles those results and warnings. The first focused run reduced
1,024-element floor division with varied divisors from 2.41 µs to 1.31 µs.
Screen four adjacent pairs for exceptional divisors in NEON, then let
MSVC schedule their independent integer divides. Focused floor division
and paired divmod reached 1.28–1.36× NumPy with repeated and varied inputs.

MSVC's ordered floating-point comparisons in floor division and divmod
call UCRT comparison helpers. Compare the IEEE binary64 representation
directly for normal numbers, infinities, and signed zeros. NaNs and
subnormals still use UCRT. Focused 512 × 3 output-reuse cases reached
1.52× NumPy for floor division and 1.31× for divmod. Results, warning
messages, and UCRT flags matched the previous build in 112 checks across
all four rounding modes.

Use NEON self-equality to detect the left NaN in pairwise extrema
when FPCR allows the instruction to record signaling NaNs directly.
Mask both comparison operands for those lanes and keep the original
left payload. Focused 1,024-element minimum and maximum reached
1.33–1.37× NumPy. The pooled NaN screen and a remainder classification
shortcut were slower or unchanged on the same machine and were removed.

With ordinary ARM64 exception handling, compare floating XOR operands to
zero in NEON and XOR the resulting masks. The compare treats NaNs as
nonzero in the Boolean result and records invalid for signaling NaNs.
Keep the integer-bit path for other FPCR modes. The scalar-output path
uses the same packing loop with a preloaded Boolean mask. The 512 × 3
floating output-reuse case measured 4.02× NumPy in the first full run.

Contiguous in-place integer remainder can reuse the scalar-divisor
kernel directly. A nonzero divisor cannot trigger a divide warning,
and the existing power-of-two path uses a bit mask. A zero divisor
continues through the temporary result so a warning raised as an
exception leaves the input intact. The 1,024-element in-place case
reached 3.17× NumPy in that run.

For array integer powers with exponents zero through three, test four
adjacent exponents together and select the unsigned factors for the
low two exponent bits. Unsigned multiplication preserves wraparound.
Larger and negative exponents resume the established integer loop.
The 1,024-element power, pow, and operator cases reached 1.88–2.08× NumPy.

Keep MSVC's int64 bitwise vector loop out of line and spell out its
four vector stores. An unrelated kernel build moved the XOR fixture
from roughly 0.42 µs to 0.58 µs. The out-of-line loop measured
0.30–0.32 µs for AND, OR, and XOR on repeated 1,024-element timings.

Both full runs after these changes met 1,931 of 2,009 targets, up from
1,907 in the preceding saved report. Using the median time for each
backend across the two new runs gives 1,927 passing comparisons.

Arm Optimized Routines v26.07's double-precision NEON sine, cosine and
tangent polynomials compile with MSVC ARM64 intrinsics. The prototype
stayed within three ULPs of UCRT over a dense and random sweep in
[-2, 2]. Use an integer-bit domain screen before writing output, keep
mixed zero pairs on UCRT, and use UCRT for the whole array when it
contains another ineligible value or FPCR selects alternate handling.

The inverse sine and cosine kernels share Arm's polynomial, using a
vector square root to reduce larger magnitudes. The inverse tangent
uses Arm's polynomial directly for magnitudes through one. Focused
512 × 3 output-reuse cases took 1.74, 1.84, 2.60, 2.61, 2.65 and
2.36 µs for sin, cos, tan, arcsin, arccos and arctan, respectively.
The public-call sweep observed at most three ULPs of difference from
UCRT, with scalar special-value bytes and exception flags preserved.
Pairs consisting of two zeros can return UCRT's exact zero results
directly and leave the floating-point flags untouched. Keep the zero
block handler out of line so MSVC can schedule the vector loop without
inlining the scalar fallback into it.
All six 512 × 3 output-reuse cases reached 1.79–2.77× NumPy in the full
Windows ARM64 benchmark. The overall target count reached 1,946 of 2,009.

Arm's table-based NEON logarithm and exponential also compile with
MSVC. Screen domains with integer bits before writing results, use
UCRT for tiny exponential input pairs, and share the exponential
scale table with the compensated power path. Keep the low part of
ln(2) when rounding logarithms so exact powers of two set the same
inexact flag as UCRT. The 512 × 3 output-reuse log and exp probes
fell from 4.66 and 3.36 µs to 1.53 and 1.63 µs, respectively.

Retain the low part of Arm's logarithm and the multiply residual for
floating-point power. Leading with rounded log(x) loses accuracy before
the exponential. Keep integer and half exponents, unit bases, and
out-of-domain arrays on the existing scalar path. On the focused
Windows cases, output-reuse power fell from 10.59 to 5.56 µs, and
paired-array power fell from 7.08 to 4.44 µs. The accuracy sweep found
at most two ULPs of difference from UCRT for log and one ULP for exp
and power. UCRT flags, errno and warnings matched across all four
rounding modes in the focused checks.

The Windows ARM64 vector norm can use the existing NEON input screen
before the compensated sum. A biased integer range check detects
ineligible magnitudes, with a separate mask for zero, without setting
floating-point flags. For 512 elements and `ord=2`, the focused case
fell from 1.38–1.41 µs to 0.87 µs.

For reversed contiguous Windows ARM64 views, try the guarded NEON
libm path before the repeated-value scalar cache. The cache could
otherwise handle the entire reversed view and hide the vector code,
as it did for the 48 × 64 exponential fixture. The full benchmark
measured 6.6 µs before this change and 3.2 µs afterward.

Same-machine Windows and WSL ARM64 repeats show complementary math
gaps. For 512 × 3 with reused output, Linux's vector `arctan2` took
4.90 µs versus 11.34 µs on Windows, while Windows's compensated
NEON `power` took 5.40 µs versus 8.81 µs on Linux. The power kernel
uses the same NEON operations on both systems and needs only a
toolchain-specific FPCR read. Arm's `atan2` reduction shares the
existing inverse tangent polynomial and keeps axis, special-value,
and alternate-mode cases on the scalar library.

Use the complete inverse tangent kernel to evaluate the reduced ratio
in Windows `arctan2`, then apply the quadrant shift. Factoring out the
polynomial alone moved unary `arctan` on 48 × 64 arrays from about
5.0 µs to 6.4 µs in the MSVC build. Restoring the full evaluator brought
unary back to 5.09 µs contiguous and 5.27 µs reversed on the focused
fixture. `arctan2` stayed within two ULPs of UCRT across all three input
layouts in a 900,003-sample sweep.

### Same-machine ARM64 benchmark comparison

The Snapdragon X Plus X1P42100 ran the full 2,009-case suite twice per
platform, sequentially in Windows, Linux, Linux, Windows order. The
checkouts matched and both used NumPy 2.5.5. Windows used CPython 3.15.0
and MSVC, while Ubuntu under WSL used CPython 3.15.2, GCC, and glibc 2.39.
The table shows median nvarray times before the two transfers.

| Case | Windows | Linux under WSL |
| --- | ---: | ---: |
| `arctan2`, 512 × 3, reused output | 11.34 µs | 4.90 µs |
| `sinh`, 512 × 3, reused output | 7.37 µs | 3.67 µs |
| `log10`, 512 × 3, reused output | 7.11 µs | 3.47 µs |
| `remainder`, 1,024 elements | 7.02 µs | 2.97 µs |
| `power`, 512 × 3, reused output | 5.40 µs | 8.81 µs |
| `log`, 512 × 3, reused output | 1.55 µs | 3.21 µs |
| `exp`, 512 × 3, reused output | 1.55 µs | 2.57 µs |
| `sqrt`, 512 × 3, reused output | 0.60 µs | 0.69 µs |
| `argsort`, 1,024 repeated, non-monotonic values | 2.04 µs | 10.81 µs |
| Mixed `power`, 512 × 3, contiguous broadcast output | 2.90 µs | 9.40 µs |

The `argsort` fixture reaches the Windows-only bucket count for
exact, bounded floating-point integers. Mixed `power` uses the
Windows-only repeated-operand cache. These are concrete paths to
evaluate on Linux. Windows can use the Arm vector implementations of
`log10` and the hyperbolic functions as models for further ports.

The transfers reduced Windows `arctan2` from 11.34 to 4.32 µs and
Linux `power` from 8.81 to 6.68 µs with 512 × 3 output reuse. The same
functions at 1,024 elements fell from 8.52 to 3.01 µs and from 6.26
to 4.38 µs, respectively. The Linux `power` sweep was within one ULP
of glibc across 900,003 samples. After the changes, 1,956 Windows and
1,993 Linux comparisons met their NumPy targets using the median
times across two runs per platform.

The final Windows full runs measured 2.40 µs for the int64 `where`
fixture with reversed rows, up from 1.70 µs before this pass and
still 1.46× NumPy. The math changes did not edit this operation.

The bounded float `sort` and stable `argsort` count buckets from
binary64 bits and need no Windows runtime functions. Enable the same
path on Linux ARM64. Keep the general stable sorter for any input with
a fractional, special, or out-of-range value, including negative zero.

Windows can share the existing NEON logarithm reduction for `log10`.
Use the decimal center table and polynomial, with the low part of
log10(2) to preserve the inexact flag for powers of two. For `sinh`,
compute t = expm1(abs(x)) and combine t with t / (1 + t), applying the
sign when halving the result. The rearrangement avoids cancellation.
Keep tiny values on UCRT to preserve its inexact and underflow behavior.
On the focused Windows 512 × 3 output-reuse cases, `log10` fell from
7.28 to 1.55 µs and `sinh` fell from 7.29 to 2.72 µs. Both stayed within
two ULPs of UCRT in the contiguous and reversed accuracy sweeps. On
Linux the bounded `argsort` and `sort` probes took 1.88 and 2.10 µs.

Across two full runs, Windows 512 × 3 output reuse took 1.55 µs for
`log10` and 2.73 µs for `sinh`, down from 7.30 and 7.56 µs. Linux
1,024-element `argsort` and `sort` on repeated values went from 10.62
and 11.07 µs to 1.97 and 1.95 µs. Windows met 1,964 of 2,009 NumPy
targets and Linux met 1,993. The Linux 1,024-element `cos` case rose
from 1.63 to 2.35 µs across those runs and met its target at 1.89× NumPy.

Use Arm's binary logarithm centers for `log2`. UCRT reports inexact on
nonunit powers of two, even when the returned integer is exact. A small
exponent-dependent correction preserves that flag and leaves the exact
integer result intact. For `log1p`, recover the rounding residual of
`1 + x` and divide it by the rounded sum before adding it to the log.
Use the `sinh` exponential-minus-one polynomial directly for `expm1`.
For `arcsinh`, use Arm's polynomial below unit magnitude and the existing
logarithm with hardware square root for larger bounded magnitudes.
Continue using scalar UCRT for tiny lanes and out-of-domain arrays.
The focused Windows 512 × 3 output-reuse probes reached 1.81 µs for
`log2`, 2.49 µs for `log1p`, 2.05 µs for `expm1`, and 2.78 µs for
`arcsinh`. The sweep found at most two ULPs of difference from UCRT for
the logarithms and three for the exponential and inverse hyperbolic sine.

For contiguous vector norms with order ±infinity, screen integer
magnitudes using the existing NEON guard before taking a floating-point
minimum or maximum of the absolute values. This avoids scalar ordered
comparisons on MSVC and prevents speculative comparisons of signaling
NaNs. Handle the odd tail without changing the sign of the returned zero.

For 512-element vectors, the infinity-order cases reached 0.33–0.34 µs
on Windows and 0.38 µs on Linux. At 512 × 3 with reused output, the new
Windows kernels reached 1.63 µs for `log2`, 2.52 µs for `log1p`, 2.09 µs
for `expm1`, and 2.81 µs for `arcsinh`. Two full runs per platform met
1,977 Windows and 1,985 Linux NumPy targets out of 2,009.

The Windows 1,024-element fractional array `power` case shifted from
about 4.49 to 5.61 µs and still met its target at 1.29× NumPy. The
fixed-exponent array case with exponent 1 stayed near 4.1 µs. Forcing
MSVC to inline the compensated pair, logarithm, and exponential yielded
5.51 µs in the focused fractional case. The final build uses the
compiler's default inlining.

The bare `fmod` loop took about 2.4 µs on both ARM64 platforms for the
1,024-element remainder fixture. If both arrays contain only normal
values with matching signs in each pair, `fmod` already has the desired
remainder sign, including exact divisions. A Windows NEON bit screen
can check that condition once before the loop and leave alternate modes,
mixed signs, and exceptional operands with the general remainder code.

Across two full runs, Windows `remainder` on the 1,024-element fixture
fell from 7.11 to 3.11 µs and met its target at 2.56× NumPy. Linux
took 2.99 µs. The focused pair with a subnormal in the last lane cost
about 0.4 µs more for a reused output because the screen reached the
end of the array before falling back. All four rounding modes matched
the scalar results, flags, errno, and warnings in the targeted tests.
The Linux 512 × 3 reused-output `power` case rose from 5.06 to 6.52 µs
across the full runs and met its target at 1.60× NumPy.

For two-column float `unique` on ARM64, derive the sort keys once from
binary64 bits and include the input position as the final key. This
preserves stable order across equal values and signed zeros, while
quiet NaNs sort after infinities. Group membership still uses the
original comparisons, so rows containing NaNs stay separate. Keep the
general row comparator for signaling NaNs, subnormals, and alternate
FPCR modes.
Use the integer keys for NaN-containing inputs. In the full Windows
benchmark, they cut the NaN fixture from 46.82 to 27.40 µs, while the
finite `return_counts` fixture with the keys took 40.64 µs compared to
34.60 µs with the original comparator.

For scalar-left integer floor division by small nonzero divisors on
Windows ARM64, use one quotient table across all rows. Screen `[-8, 8]` with integer NEON
comparisons and handle both directions of the last axis. Each absolute
divisor needs one signed divide for both table entries. Keep the general
loop for out-of-range values, zero divisors, and the minimum numerator.
`divmod` can fill a second table from the same integer divides and
write both outputs after reading each divisor once, including when
either destination shares its storage.
On the focused reversed 48 × 64 case, the Windows quotient table took
2.21 µs. In the Linux probe the contiguous table took 2.91 µs, up from
about 2.0 µs, so Linux keeps its existing reflected division loop.

The mixed-dtype broadcast `power` cache can run on Linux ARM64 with
the same FPCR guard. It reuses results for bounded operands with
integral exponents. Exceptional pairs still run through scalar `pow`
in row order so the library supplies their warnings and exception flags.

Extract only the high 32-bit words for NEON `isfinite` and `signbit`.
Two unzips put eight exponent or sign fields into two four-lane vectors
and eliminate a narrowing step before storing the Boolean bytes. On
the 1,536-element standalone Windows probe, the finite kernel went
from about 283 to 164 ns and signbit went from 227 to 139 ns. The same
probe on Linux dropped from 214 to 166 ns and from 155 to 122 ns.

Across two full runs per ARM64 platform, Windows NaN-row `unique`
took 27.41 µs versus 46.82 µs previously, and the finite `return_counts`
fixture took 36.13 µs. Windows reversed integer floor division improved
from 4.20 to 2.45 µs and reversed `divmod` from 4.50 to 2.90 µs.
The two Linux mixed `power` fixtures fell from 8.98–9.65 to 3.00 µs.
Windows 512 × 3 predicate outputs dropped from 400 to 290 ns for
`isfinite` and from 350 to 253 ns for `signbit`.
Windows met 1,971 of 2,009 targets by paired medians (previously 1,977)
and Linux met 1,991 (previously 1,986). Windows contiguous reflected
matrix multiplication rose from 3.25 to 3.90 µs and stayed above its
target. Linux reversed Boolean column concatenation rose from 2.90 to
3.80 µs, reaching 1.16× NumPy. The source-built Windows wheel passed
the array and targeted kernel tests. The full local suites passed.

For Boolean matrix concatenation, copy narrow rows with explicit byte
loads and stores. Compute the row addresses once and reuse the column
stride for each load. Keep normalization on every byte, including data
supplied through external buffers. The reversed 512-row, 3+2-column
probe fell from 3.34 to 0.88 µs on Linux and from 2.32 to 1.17 µs on
Windows. The test also covers a reused output at a nonzero offset.

Enable the existing three-row integer matrix-product loop on MSVC
ARM64. Each right-hand load feeds three accumulators, reducing memory
traffic and exposing independent multiplies. It preserves unsigned
wraparound and handles both column directions. The 3 × 48 by 48 × 64
Windows probe took 2.18–2.21 µs, down from 4.14–4.23 µs. The 48 × 48
by 48 × 64 probe dropped from 59–61 to 29–30 µs.

After both follow-ups, two full runs per platform put reversed Boolean
concatenation at 1.20 µs on Windows and 1.15 µs on Linux, or 2.83× and
3.70× NumPy. The Windows reflected integer matrix product took
2.20 µs contiguous and 2.25 µs reversed. Across all 2,009 comparisons,
Windows met 1,979 targets by paired medians, up from 1,977 before this
round, and Linux met 1,992, up from 1,986. Windows NaN-row `unique`
took 28.13 µs versus Linux's 15.58 µs. Finite row `unique` with counts
took 34.51 µs on Windows and 12.63 µs on Linux. The 1,024-element
array-conversion fixtures remain near parity with NumPy on both
systems. Linux's reused-output `all` on 512 × 3 floats rose from
1.56 to 1.91 µs across the repeats and still reached 2.93× NumPy.
The full suites passed 10,658 tests on Windows and 11,427 on Linux.
The Windows wheel built from the source archive passed 4,911 array
and kernel tests from an isolated installation.

For `unique(axis=0)`, mark the first index of each group in the sorted
index array so the output pass can recover both the boundary and the
original row without comparing neighbors again. Select the row comparator
and grouping loop once per dtype. Stable bucket passes for a two-column
matrix of bounded integers process the second column first. Reuse the
IEEE bit test for integer-valued doubles, treating signed zeros as one
bucket and keeping the original input row as the representative. Fall
back to the stable comparator when either column leaves the domain.

When `asarray` already owns a memoryview, read its format, item size and
read-only flag from the native buffer descriptor. Share the layout and
alignment checks with typed imports. The Windows 1,024-element NumPy
float64 import took about 275 ns instead of 358 ns in the first focused
probe. An exact native `ascontiguousarray` with a noncontiguous layout
can invoke the copy kernel directly after the layout check. Compatible
contiguous arrays still take the identity path.

For float `all` and `any` over three contiguous columns, put the operation
test outside the row loop and express the three comparisons with ordered
short-circuit operators. This retains zero and NaN truth values without
evaluating lanes that the scalar row loop would skip. On the standalone
ARM64 probe with a zero every five values, the `all` loop took about
0.55 µs on Windows and 0.34 µs on Linux, down from 1.08 and 1.14 µs.
The installed extension matched 2,744 pre-change result and exception
flag observations on each platform, including short-circuited signaling
NaNs, subnormals, and all four rounding modes.

In focused runs, 512 bounded int64 rows with counts took 3.66 µs on
Windows and 4.54 µs on Linux, down from 35.45 and 13.19 µs. The
fractional float64 case uses the general sorter and fell from 39.22 to
18.35 µs on Windows and from 16.26 to 9.76 µs on Linux. Sharing a
1,024-element NumPy float64 buffer took 275 ns on Windows and 314 ns
on Linux, down from 358 and 409 ns. The native contiguous identity
paths remained close to their earlier times.

The same two-column bucket sort can reserve its last bucket for quiet
NaNs under the default ARM64 floating-point mode. Keep each NaN row in
its stable sort position and preserve its original bits. The grouping
pass still compares the row values and keeps NaN rows distinct.
Signaling NaNs and other unsupported values use the existing sort.
The focused bounded quiet-NaN case fell from 15.3 to 7.2 µs on
Windows and from 11.4 to 7.7 µs on Linux. A rejected value near the end
of an otherwise eligible input added roughly 1–2 µs in the 512-row
checks. All 180 result, warning, and exception-flag checks matched
the previous build on each platform across four rounding modes.

In the final paired full runs, 512 × 2 int64 `unique` with counts fell
from 34.51 to 3.72 µs on Windows and from 12.63 to 4.51 µs on Linux.
NaN-row `unique` fell from 28.13 to 8.26 µs and from 15.58 to 8.40 µs.
The reused-output float `all` on 512 × 3 dropped from 1.13 to 0.48 µs
and from 1.91 to 0.48 µs. The full suites passed 10,673 tests on
Windows and 11,442 on Linux. Across 2,009 comparisons, paired median
target counts fell from 1,979 to 1,974 on Windows and from 1,992
to 1,988 on Linux. The reversed float64/int64 `greater_equal` with a
strided output took 1.70 µs on Linux, up from 1.40 µs in both previous
runs, and met its target at 1.75× NumPy.

An alternating run of the saved and current extensions reproduced the Linux
512 × 3 mixed comparison slowdown. Float64 `>=` int64 rose from 1.02 to
1.22 µs contiguous and from 1.00 to 1.22 µs with reversed inputs and a
strided output. The equivalent int64 `<=` float64 rose from roughly 1.00 to
1.25 µs. Float64 `<=` int64 and int64 `>=` int64 controls stayed near their
previous times, as did the Windows cases. The Linux mixed broadcast kernels
keep the same instructions apart from address and constant relocations.
Use this comparison pair to test a typed broadcast loop with one conversion
per repeated integer value. Keep the floating-point mode and output-overlap
checks, and remeasure broadly before keeping the change.

For a three-column mixed `>=` comparison with a repeated row, load two
input rows with `vld3` and reuse the three bounds. The reversed-both-axes
case rebases the load and reverses the column and lane selections. Screen
NaNs and keep the scalar path under alternate FPCR modes. In the focused
Linux run, reversed float/int `greater_equal` went from 1.25 to 0.81 µs
and reversed int/float `less_equal` from 1.20 to 0.64 µs. The complementary
`less_equal` control stayed near its earlier time.

For float `ptp` along three contiguous columns, compute the minimum and
maximum together and write the difference to a validated disjoint output.
The bit screen rejects nonfinite values and magnitudes that could cause
the subtraction to overflow. This keeps the warning and temporary-output
behavior for those inputs. The 512-row focused case fell from 10.76 to
0.87 µs on Windows and from 4.05 to 0.74 µs on Linux.

For a scalar power-of-two divisor and bounded finite float64 inputs,
scale exactly, round down with NEON and form the remainder from the
exactly scaled quotient. Restore the divisor's sign on zero remainders.
The bit screen and default FPCR check keep exceptional values and alternate
modes on the scalar path. The 512 × 3 partial-output `divmod` by two fell
from 11.93 to 1.34 µs on Windows and from 6.47 to 1.39 µs on Linux.
UCRT can set inexact even when the binary remainder is exact. If the flag
is clear, run `fmod` on a bounded prefix before entering the Windows vector
loop. Keep the scalar path if the flag stays clear. Per-value checks exposed
this difference even though comparisons on mixed arrays matched.

For other bounded same-sign pairs, retain scalar `fmod` and vectorize
the quotient arithmetic and rounding. Perform the scalar algorithm's
extra x/y division in zero-quotient lanes to retain its inexact flag.
The 1,024-element `divmod` fixture fell from 6.99 to 4.08 µs on Windows
and stayed at about 3.62 µs on Linux. Keep this variant on MSVC ARM64.
Floor division can share both paths and skip computing or storing the
final remainder when it is unused.
The final `divmod` and `floor_divide` paths each matched the previous
extension on 13,520 per-value result and flag checks on each ARM64
platform. A second sweep compared 152 cases per platform across all four
rounding modes, checking result bits, flags, warnings, and `errno` for
the division, comparison, and range paths.
After the inexact guard, the focused 512 × 3 partial-output `divmod`
by two took 1.44 µs on Windows and 1.34 µs on Linux. Windows reused-output
`floor_divide` by 0.3 fell from 8.85 to 5.86 µs. The 1,024-element
Windows array `floor_divide` fell from 6.00 to 3.72 µs.

In the paired full runs, the large reused-output `ptp` fell from 10.42 to
0.84 µs on Windows and from 3.86 to 0.82 µs on Linux. Partial-output
`divmod` by two fell from 11.86 to 1.38 µs and from 6.52 to 1.39 µs.
Plain Windows array `divmod` and `floor_divide` fell from 7.15 to 4.31 µs
and from 6.12 to 3.79 µs. The reversed Linux mixed `greater_equal` fell
from 1.70 to 1.30 µs and the equivalent `less_equal` from 1.65 to
1.00 µs. Windows met 1,983 of 2,009 targets by paired medians, up nine.
Linux stayed at 1,988. The full tests passed 10,704 on Windows and 11,471
on Linux. Windows mixed `add` with unsafe casting rose from 0.84 to
1.28 µs and Linux reflected integer matrix multiplication rose from
3.63 to 4.30 µs. Both still met their NumPy targets.

### Apple Silicon handoff

Use the [transcendental qualification guide](TRANSCENDENTAL_HANDOFF.md) for
the current macOS math pass. The preceding native path supplies the vForce
baseline for that comparison.

Enable the shared ARM64 paths for quiet float predicates, bounded numeric
sort and row `unique`, mixed three-column comparisons, and three-column
`ptp`. Clang's Darwin target exposes `__aarch64__`, NEON and little-endian
byte order, and omits the GCC macros in the general binary64 check. Match
native macOS explicitly and check its double representation before enabling
these kernels. Keep their original bounds, layout checks, overlap handling,
and slow paths.

A freestanding Clang compile targeting `arm64-apple-macos11` produced a
Mach-O object from the predicate, comparison, and range kernels with a
minimal header shim. This checks the Darwin instruction and macro selection.
That earlier pass left the full macOS SDK build and native run open. Its
Accelerate vForce and scalar-library paths are part of the comparison
baseline. The current shared candidate needs its own native macOS result
and exception checks.
The full post-change suites passed 10,704 tests on Windows ARM64 and 11,471
on Linux ARM64 under WSL.

From the same checkout on Apple Silicon, use a native arm64 Python and the
same stable NumPy release as the other reports when available. Record the
actual Python, NumPy, macOS, and compiler versions with the results.

```sh
python -c 'import platform; assert platform.machine() == "arm64"'
PIP_ONLY_FINAL=numpy python -m pip install -e '.[test]'
python -m pytest -q -rs
python -m benchmarks.full_benchmark
```

Save the first full report as `benchmarks/CURRENT_BENCHMARK_arm64_darwin.md`.
Repeat the timings on the same machine before choosing which additional
kernels to transfer. Compare the built-in math paths against their scalar
fallbacks for flags, warnings, signed zeros, and nonfinite values.

### Coplanarity and three-dimensional reductions

Read float coordinates directly from the native buffer for `coplanar`,
including strided views. Reuse the exact-order cross product for the
plane normal and round each dot-product multiplication before addition.
The integer path continues to use Python integers, which can represent
large coordinate differences and products exactly. The 1,024-point
focused case fell from about 114 to 1.02 µs on Windows and from 192 to
0.96 µs on Linux.

For `sum` and `mean` across the middle axis of three-column float64
arrays, accumulate each column in a scalar register and write it once
per batch. Preserve the original order of additions. Scale the completed
float `mean` through the typed contiguous result pointer after checking
the divisor. The 512 × 4 × 3 reused-output case fell from 14.77 to
2.08 µs on Windows and from 10.15 to 1.86 µs on Linux in the focused
tests. The initial implementations matched 392 result, flag, warning,
and `errno` observations on each platform across four rounding modes.

When the last axis is reduced in a 3D float array, load the current partial
sum once per row, add its values in the existing order, and store once at
the end of the row. Use this loop only where the floating-point mode
permits delaying the output write. For `mean(axis=(0, 2), out=...)`, the
focused 512 × 4 × 3 case fell from 20.57 to 5.06 µs on Windows and from
21.93 to 3.70 µs on Linux. The final builds matched 536 result, flag,
warning, and `errno` observations per platform across four rounding modes.

The first reduction build regressed reversed integer matrix multiplication
on Linux. The 3 × 48 by 48 × 64 fixture rose from 3.70 to 6.28 µs in the
full runs, and the slowdown reproduced in focused probes across output
widths and row counts, including the two-row path. Rebase the reversed
right-hand view to its physical first column and use the forward kernel.
Restore logical order by reversing each output row once after accumulation.
The unsigned products and sums retain int64 wraparound, and the change
avoids a separate reverse traversal inside the inner loop.
The focused Linux fixture recovered from 6.00 to 3.25 µs with this loop.
Retain the existing three-row tiled kernel for MSVC and apply forward
traversal to the remaining rows. Applying the new traversal to the full
tile also slowed some contiguous Windows controls in the rebuilt module.
With the tiled loop retained, the focused Linux reversed case took
3.26 µs versus 3.49 µs at the start of the pass. The Windows three-row
controls stayed close to their original times and the reversed two-row
case fell from 2.77 to 2.37 µs.

Across the final paired full runs, the float `coplanar` fixture fell from
119.02 to 1.02 µs on Windows and from 188.58 to 0.98 µs on Linux. The
512 × 4 × 3 reused-output `mean` fell from 14.56 to 2.10 µs and from
9.08 to 2.07 µs. With axes (0, 2), an explicit float dtype and a reused
output, it fell from 20.68 to 5.16 µs and from 20.68 to 3.47 µs.
Linux reversed reflected integer matrix multiplication recovered to
3.45 µs, down from the 3.70 µs starting point and the 6.28 µs intermediate
build. Windows met 1,982 of 2,009 targets by paired medians, down one, and
Linux met 1,992, up four. The Linux 1,024-element `cos` case rose from
1.63 to 2.20 µs and still met its target at 1.94× NumPy. The full suites
passed 10,723 tests on Windows and 11,490 on Linux.

## Intel handoff

Use the [transcendental qualification guide](TRANSCENDENTAL_HANDOFF.md) for
the current Windows and Linux x86-64 math pass. The dispatch described here
provides the previous-build baseline.

The Linux x86-64 vector math backend resolves glibc's four-double
`_ZGVdN4` libmvec symbols at runtime. Check AVX2 and FMA support before
entering compiler-targeted code so the extension can still load on
baseline x86-64. Restrict vector calls to bounded ordinary inputs.
Substitute safe inputs for zero and exact logarithm lanes, then
replace those lanes with scalar results. This keeps neighboring lanes
on the same vector path. Check the tail before vectorizing the prefix.
If a vector attempt encounters an out-of-range lane or an unexpected math error,
restore the floating-point environment and errno before replaying the
disjoint inputs through the scalar path. Overlapping outputs keep the
scalar path so the original inputs remain available.

Windows and x86-64 Ubuntu under WSL with glibc 2.43 each passed 10,435
tests with 893 skips. Focused WSL checks matched scalar floating-point
flags in all four rounding modes for the 14 unary operations. The
512 × 3 cosine output fixture measured 3.39 µs versus NumPy's 11.71 µs
in one focused WSL run. Measure again on the native Linux Intel machine
before using that comparison as its baseline.

On Intel and Apple Silicon Macs, Accelerate vForce provides array-oriented
trig, exp, and log entry points through the same guarded dispatch. Resolve
the symbols from the system framework and send bounded blocks. On a missing
symbol or a floating-point state mismatch, use scalar libm. For Windows
ARM64, reuse the exact-bit UCRT result cache on repetitive inputs and check
FPCR with the MSVC status-register intrinsic. This keeps UCRT scalar
evaluation for cache misses and avoids guessing an external vector ABI.
Windows x64 and Linux x86-64 under WSL both passed 10,435 tests after
adding the adapters. Local C++ smoke checks used a mock vForce provider
and simulated ARM64 FPCR values. Native macOS and Windows ARM64 builds,
floating-point checks, and benchmarks remain to be run.

The original timings were taken on an AArch64 machine,
not an Intel baseline. On Intel, build locally and measure before choosing
optimization targets. NEON-specific techniques need portable fallbacks or
separately justified x86 implementations; do not assume an ARM improvement
will also improve Intel.

Run correctness tests separately from timed benchmarks. Compare repeated,
focused measurements on the same machine and preserve behavior for exceptional
values, floating-point flags, rounding modes, strides, masks, and overlapping
outputs. Record useful successes and unsuccessful experiments here.

The full benchmark writes a machine-specific
`benchmarks/CURRENT_BENCHMARK_<arch>_<platform>.md` (for example
`benchmarks/CURRENT_BENCHMARK_amd64_windows.md` or `benchmarks/CURRENT_BENCHMARK_aarch64_linux.md`),
overwriting only that machine class's previous chart; the original AArch64
report was restored from Git history as `benchmarks/CURRENT_BENCHMARK_aarch64_linux.md`.
Treat each report as a separate machine-specific baseline rather than
comparing absolute times across machines.

### Intel baseline (Windows x86-64, MSVC, Python 3.15.1, NumPy 2.5.5)

A fresh `.venv` build passes all 6297 correctness tests. The full benchmark
baseline shows nvarray faster on 1474/1705 comparisons (median 2.15× faster),
versus 1694/1705 on AArch64. The largest losses are paths whose native fast
paths are compile-time disabled on this toolchain, not Intel-specific slowness:

- `NVARRAY_IEEE_BINARY64` evaluates to 0 under MSVC because MSVC does not
  define `__STDC_IEC_559__`, `__FLOAT_WORD_ORDER__`, or `__BYTE_ORDER__`.
  Every ordinary-value fast path gated on it falls back to the slow generic
  path (e.g., 512-element vector norm `ord=-1` is 1.63 ms vs NumPy's 5.0 us,
  325× slower; `ord=±2`, `ord=3` are ~111× slower).
- Many kernels are additionally gated on `__GNUC__ || __clang__` or on
  `__aarch64__ && __ARM_NEON`, so MSVC x86-64 gets neither the vector
  kernels nor the guarded native loops. Notable fallbacks: matrix norms
  (22-24× slower), `signbit`/`isinf`/`isfinite`/`isnan` (15-23×),
  `maximum`/`minimum` (~11×), float `divide` (~10.5×), reversed-row 2D
  addition (4-8×), `amin`/`amax` reductions (~3×), `fmin`/`fmax` (~3.4×),
  `floor`/`ceil`/`trunc`/`rint` (~3-4×).

First optimization lever on MSVC: extend the `NVARRAY_IEEE_BINARY64` detection
(for example, `_MSC_VER` with `_M_X64` implies IEEE binary64 little-endian) and
provide portable or SSE2/MSVC-intrinsic equivalents for the GCC/Clang-only and
NEON-only guards, re-measuring each change on this machine. The build uses
setuptools' default MSVC flags (no `-march=native` equivalent); distributed
wheels would see the same flags.

Extending `NVARRAY_IEEE_BINARY64` to MSVC x64/ARM64 (`_MSC_VER` with `_M_X64`
or `_M_ARM64`, keeping the `float.h` checks) re-enabled every portable
bit-pattern fast path at once; the NEON helpers' compiled fallbacks already
return "not handled" safely. All 6297 tests pass. Focused medians: 512-element
vector norm `ord=-1` fell from 1.63 ms to 2.1 us (NumPy 5.0 us), `ord=-2`/`3`
from 1.63 ms to ~12.5 us (NumPy ~15.7 us), 2×8×8 matrix norm `ord=2` from
640 us to parity, `signbit` from 16.8 us to 0.66 us, float `divide` from
11.9 us to parity. Still slow afterward: `maximum`/`minimum` (~4.3× slower,
NEON-only kernels) and `isnan` (~1.4×).
Note `linalg.norm` takes `ord` keyword-only: `norm(value, axis=None,
keepdims=False, *, ord=None)`; positional NumPy-style calls measure the
wrong path.

SSE2 ports of the NEON kernels (guarded by `NVARRAY_X64_SSE2`, defined for
x86-64 with IEEE binary64; `emmintrin.h` intrinsics are baseline on every
x86-64 toolchain) preserved scalar-path semantics exactly: NaN screening uses
quiet `_mm_cmpunord_pd`, selects are compare/and/or (not `maxpd`, whose
second-operand NaN and signed-zero behavior differs), signaling-NaN detection
masks the quiet bit with integer compares, and both-zero lanes resolve by
sign masks mirroring `_binary_special_float`. The fmax/fmin kernel bails via
MXCSR when flush-to-zero or denormals-are-zero would alter both-zero
handling. Focused 1,024-element medians: `maximum`/`minimum` fell from
3.7/3.8 us to 0.73 us (NumPy 0.88), `fmax`/`fmin` from 3.9/4.6 to 1.63
(NumPy 0.83, still behind), `amax`/`amin` from 4.8 to 0.42 (NumPy 1.76),
`argmin`/`argmax` from 5.9/3.9 to 0.46/0.43, `ptp` from 10.4 to 0.83.
A row-streaming `nvarray_axis0_extreme` kernel for contiguous columns
(accumulating column-wise min/max across rows, NaN chunks returning 2 for
the caller's general path, first-occurrence zero-sign fixup pass) took
48-by-64 axis-0 amax/amin from 4.3 us to 1.8 us versus NumPy's 4.3 us;
per-column strided reduction had only reached parity.
Rounding uses SSE4.1 `_mm_round_pd` behind a cached `__cpuid` runtime check
(MSVC-only; intrinsics need no /arch flag). Chunks containing NaN stop the
vector loop so the scalar tail preserves libm exception flags; `NO_EXC`
keeps `nearbyint`-style no-inexact semantics. `trunc`/`floor`/`ceil`/`rint`
fell from 2.4/2.5/2.0/2.2 us to 0.52-0.61 us (NumPy ~0.8). `_mm_sqrt_pd` and
`_mm_div_pd` ports (flag-identical to scalar) brought 1,024-element `sqrt`
to 0.97 us versus NumPy's 1.36.
A stale in-place `_core*.pyd` can silently mask rebuilds when a process
still holds the old file: `build_ext --inplace` may fail to copy while
reporting success. Verify the `.pyd` timestamp after rebuilding before
timing.

MSVC /O2 converts an inner fill loop (`for j in range(count): out[i * count
+ j] = v`) into an idiom with roughly 18 ns fixed startup per outer
iteration (`rep stos`-class), making 1,024-element `repeat` about 19 times
slower than the same C code under GCC. Writing through a running output
pointer with a pairwise-unrolled inner loop (`out[0] = v; out[1] = v;
out += 2` plus a single-element tail) defeats the idiom and runs at normal
speed for every count. A standalone `cl /O2` micro-benchmark reproduces
both behaviors; check for this pattern wherever a variable-count inner
loop fills values. The same fix applied to `_fill_index_grid`; 1,024-element
`repeat` fell from 18.4 to 1.35 us (NumPy 7.6) and 32×32 `indices` from 8.6
to 1.64 us (NumPy 4.4). A contiguous typed-pointer `cumsum` fast path
replaced per-element `_linear_offset`/`_read_double` calls: 13.9 to 1.3 us
(NumPy 4.5).

MSVC also fails to hoist a runtime `op` switch out of SSE2 compare loops:
`greater` ran 1.6× slower than `less` from the same kernel. Dispatching to
a `template <int op>` loop specialization restores uniform speed; prefer
compile-time op templates for any multi-op SSE2 kernel under MSVC.

Boolean-output kernels (float predicates, double comparisons, logical
and/or/xor) pack eight results at a time: accumulate four `_mm_movemask_pd`

## Portability notes (Linux/Windows/macOS; Intel/ARM)

The highest maintenance/porting complexity is concentrated in the platform-
conditional vector code (NEON vs SSE2/SSE4.1, plus toolchain and libc
differences). When extending or optimizing kernels, prefer keeping all
platform-specific code localized to `nvarray/_platform.pxi` and call it from
higher-level kernels.

- Treat generated files (`nvarray.cpp`, `nvarray/_core.cpp`) as build
  artifacts; make changes in the corresponding `.pyx`/`.pxi` sources.
- Require every fast path to have a safe scalar fallback.
- Prefer baseline, widely-available ISAs:
  - x86-64: SSE2 is universal; SSE4.1 must be runtime-detected.
  - AArch64: NEON is universal.
- Avoid hard dependencies on platform-specific vendor libraries.
  `libmvec` vector-libm acceleration is glibc-specific; it must remain an
  optional optimization that cleanly falls back on macOS and Windows.
bit pairs into one byte, broadcast it with `_mm_set1_epi8`, and expand to
0/1 bytes via `_mm_cmpeq_epi8` against per-byte bit selectors and a single
8-byte store. Truth tests use integer magnitude compares (DAZ-immune) and
NaN checks use quiet `_mm_cmpunord_pd`; comparison kernels keep CMPPD's
signaling predicates, which match the scalar operators' comisd behavior.
After the fextreme screened fast chunk (`_mm_cmpunord_pd(a, b)` plus a
both-zero screen via `cmpeq(or_pd(a, b), 0)`), focused 1,024-element
medians versus NumPy: fmax/fmin 0.75 us vs 0.94; clip 0.78 vs 3.16 (SSE2
max/min with nonzero bounds, zero bounds falling back for signed-zero
ties); isnan/signbit/isfinite 0.66-0.71× of NumPy's time; sign 1.63 vs
2.70; logical and/or/xor 0.57-0.86× of NumPy; comparisons roughly parity
(fixed dispatch overhead dominates).

Remaining Intel losses after this round (worst 1.8×): masked-broadcast
mixed-dtype arithmetic (`_masked_*_arithmetic` volatile scalar loops),
bool reversed-row 2D ops, sort/argsort/searchsorted, and transcendentals,
which would need a vector math library on Windows (no libmvec analog).

### Intel follow-up (2026-12-09)

The new full baseline contains 2,009 comparisons, with 1,747 meeting
target and a 2.45× median speedup. Mixed float/int broadcast output was
still using one kernel call per row on x64 because it shared the ARM-only
deferred-division guard. Column traversal needs a separate guard. For x64
simple arithmetic and comparisons, require masked MXCSR exceptions and
disjoint output rows. Keep row traversal for libm operations on x64 and
leave the existing deferred-division guard in place.

Reversing rows leaves each Boolean row contiguous. SSE2 can test byte
lanes for nonzero and store normalized 0/1 results, including when a
buffer supplies true bytes other than 1. Stable index sorting can select
dtype and order once outside the comparator, and sort directly into the
existing index buffer while preserving stable ties and NaN ordering.

The baseline suite exposed two platform-sensitive expectations. Hardware
division and software-generated invalid results need not use the same
NaN sign bit. NumPy's signed-zero ties in fmax/fmin vary by platform,
whereas nvarray's maximum selects positive zero and its minimum selects
negative zero on mixed-sign zero ties. The tests still check all non-NaN
division signs and use nvarray's zero tie rule in the overlap case.

Focused medians for the 512 × 3 mixed add, subtract, equal, not-equal
and divide cases improved from 7.8–12.7 µs to 2.5–3.3 µs, using
contiguous and strided outputs. Contiguous Boolean row add and less
improved from 6.89 and 4.52 µs to 1.42 and 1.18 µs. Stable sort and
argsort improved from 56.0 and 51.6 µs to 37.3 and 35.7 µs and still
missed the 1.2× target in the focused run.

For a finite scalar fmax/fmin bound, SSE2 min/max can implement the
signed-zero rule by selecting the second operand on ties. Put the bound
second for fmax with positive zero or fmin with negative zero. Before
applying min/max, subtract each lane's magnitude bits from the infinity
encoding with integer arithmetic. The sign marks NaNs and permits scalar
fallback before FP comparisons touch them. Use the scalar fallback in
unmasked exception modes or when DAZ or FTZ is active.

On the 512 × 3 zero-bound output fixtures, repeated medians were
4.95 → 0.82 µs for fmax and 4.48 → 0.83 µs for fmin (2.23× and
2.13× NumPy). Before/after checks matched output bytes, warnings, and UCRT
floating-point status in all four rounding modes for the sampled mixed
broadcast and scalar extrema cases, including signaling NaN inputs.

The final Windows run met 1,805/2,009 targets and won 1,905 comparisons,
up from 1,747 targets and 1,845 wins. The overall median ratio was 2.40×
versus 2.45× in the baseline. The full run showed len below parity, but
21 alternating focused batches measured 1.03× for three elements and
1.02× for 1,024 elements. The native length slot is unchanged.

The largest remaining in-scope gaps are mixed broadcast power and
transcendentals on scalar Windows libm, and batched trace output, which
still reduces a diagonal view into a temporary before copying it.
Product output likewise uses a temporary, and explicit product dtype
adds a conversion. The integer remainder fixture uses general signed
divisors and still executes scalar integer division. Stable sorting
still has index indirection and stable merge work. See the full Windows
chart and the target report for individual timings and near-threshold
cases. Final validation passed 10,407 tests with 893 skips.

### Second Windows Intel pass

Use typed contiguous last-axis loops for short reductions. A matching
disjoint output can be written directly. Keep the original per-row
floating-point order and the short-circuit behavior of all and any. Keep
the fallback for aliases, output casts, and nonstandard layouts. Counting
nonzero elements can write native counts directly without allocating a
Boolean array. Batched trace can sum each diagonal at its native stride
without allocating a diagonal view and a temporary result.

The scalar libm cache can reuse UCRT results for repeated arguments in
the screened ordinary range. Guard on default x64 MXCSR, including
masked traps and gradual underflow, and hash the exact input bits so
positive and negative zero keep their individual results. Evaluate
unusual values with the original scalar loop. Choose the scalar libm
operation before traversing the remainder of a contiguous array.

Use 32-bit hardware remainder for nonnegative operands that fit in
uint32 on MSVC x64. Keep signed 64-bit remainder and divisor-sign
adjustment for other operands.

For a repeated broadcast exponent row, cache UCRT pow results by exact
base bits in each column. Use a short repeat sample before activating
the cache. Exact small integer exponents and bounded bases keep cached
results free of domain and range errors. Evaluate exceptional pairs at
every occurrence and preserve row order. Check the MXCSR mode before
reusing any result.

For ordered floating-point search queries, check each input once for
NaNs and monotonic order, then merge with a plain comparison per element.
Reuse the order check when source and queries share the same contiguous
span. Keep the NaN-aware and binary-search paths for the other cases.

Scalar maximum and minimum can reuse the SSE2 magnitude-bit NaN
screen from fmax/fmin. For ordinary lanes keep the right operand on
ties, including opposite-signed zeros, and use the existing NaN
selection and invalid-flag handling from the first exceptional block.

Repeated focused timings on the i7-10710U, before and after this pass,
put 512-row trace output at 14.19 → 1.51 µs and product output at
13.27 → 1.27 µs. Mixed broadcast power was 28–34 → 4.8–5.3 µs.
The narrow integer remainder fixture was 10.55 → 4.58 µs. A separate
wide signed fixture was 12.23 → 11.60 µs and still trails NumPy.
Sampled before/after output bytes, warnings, floating-point status, and
UCRT errno matched across all four rounding modes for the changed
floating-point paths. The final test run passed 10,432 with 893 skips.

For forward scalar shifts, SSE2 can shift both int64
lanes by the same count. For signed right shift, XOR the sign mask
before and after a logical shift to sign-extend without a dedicated
packed arithmetic instruction. Clamp counts to match the scalar policy.

Focused searchsorted with 1,024 ordered queries took 20.41 → 4.15 µs.
Scalar maximum and minimum into reused outputs took about 0.73 µs
each, down from 1.67 and 1.78 µs. After a relink slowed scalar left
shift, the SSE2 path brought its reusable-output timing to 0.75 µs
versus NumPy's 1.68 µs. Reflected shifts use the variable-count scalar
path on this build.

Moving SSE2 predicate dispatch outside the loop was tried and reverted.
It improved isfinite output from 1.18 to 1.05 µs, but moved signbit
from 0.60 to 0.87–0.91 µs and isinf from 0.84 to 1.03 µs in
alternating runs. The original predicate implementation was restored.

The two final full runs on the unchanged build met 1,843 and 1,834 of
2,009 targets. Per-backend medians met 1,847 targets and won 1,948
comparisons, versus 1,805 targets and 1,905 wins in the starting
report. The overall median rose from 2.40× to 2.54×. Using the same
criteria, 83 rows newly met target and 41 moved below it. The 1,024-item
len case measured 0.990× in the repeat medians and the three-item case
1.004×. Both retain the parity target.

Remaining misses include x64 isfinite and logical output throughput,
the scalar quotient/remainder work in divmod, and reflected variable
shifts. The 512-row mixed-power gain applies to repeated inputs with
bounded integral exponents. Unique arctan inputs still take scalar UCRT
time. The current Windows chart holds the latest raw run.

Alternating focused runs also found slower reusable-output argmin
(5.1 → 5.7 µs) and invert (0.82 → 1.07–1.21 µs). Both still beat
NumPy in those focused timings.

### Confirmed misses in the next Windows pass

Classify an initial run of normal float64 values from their exponent bits
and fill its isfinite output bytes in one write. Use the established
comparisons from the first block with zeros, subnormals, infinities, or
NaNs. This keeps the existing floating-point flags and scalar tails.
For integer matrix multiplication, share each right-hand load across
three output rows while keeping modular arithmetic and signed strides.
Focused medians moved from 1.26 to 0.53 µs for isfinite with a reused
normal-float output and from 7.88 to 5.13 µs for the reflected integer
product. The alternating mixed-value isfinite allocation case still
trails NumPy and got about 0.1 µs slower. Before/after Windows checks
matched result bytes and flags across all four rounding modes.
Both focused cases cleared the 1.25× cutoff. The full Windows rerun had
1,818/2,009 cases meet their configured targets, versus 1,829 in the
previous snapshot. The overall median remained 2.47×. Correctness
validation passed 10,435 tests with 893 platform skips.

## Unmasked reduction output

When every slice is fully reduced, compute its mean denominator once from
the reduced dimensions. This avoids allocating and incrementing a counts
array. A same-dtype contiguous reduction output can serve as the accumulator
when its storage does not overlap the input.

For contiguous unary destinations, reuse the typed row loops with the
destination offset after checking for hazardous input overlap. For a float
reduction over a 3D input with a contiguous retained innermost axis, use
unit-stride loads and stores in the inner loop while preserving the
accumulation order.

On AArch64, alternating before/after measurements at 1,024 elements put
`negative(out=...)` at 4.88 µs before and 0.32 µs after, and
`logical_and(out=...)` at 4.93 µs before and 0.41 µs after. For float
reductions along axis 1 of a 1,024-by-4-by-3 array, `sum(out=...)`
went from 11.28 to 10.31 µs and `mean(out=...)` from 21.13 to 18.61 µs.
Across the focused 8- and 1,024-element cases without `out`, measured
changes fell between a 5% improvement and a 6% slowdown.

### Broadcast arithmetic and logical outputs

Reuse the typed broadcast row loops for writable strided destinations by
passing the element stride and deriving each row start from the output
layout. A 2D result has a constant row stride, so it needs no per-element
coordinate decoding. Keep overlap validation at dispatch and use a
temporary when direct writes could overwrite unread inputs.

For tall, narrow 2D results with a repeated row operand, try walking down
each column. This makes the broadcast operand's inner stride zero and cuts
the number of typed kernel calls from the row count to the column count.
Keep row traversal for floating-point modes where reordering could change
which element traps first.

In alternating focused AArch64 measurements, 67 of 72 broadcast output
cases on 512-by-3 inputs reached at least 1.2× NumPy speed, up from zero
before this pass. The median of the per-case speedups was 5.98×.
Mixed float/int strided addition went from 10.43 µs to 1.23 µs, and
less-than went from 11.64 µs to 1.20 µs. The five cases still below target
all use two integer operands: contiguous floor division and power, and
strided floor division, remainder, and power. On 8-by-3 inputs, 49 of 72
cases reached target, up from 36.

For a repeated integer divisor or exponent, check and select the kernel
once per column. Power-of-two remainders use an unsigned bit mask, with
a sign adjustment for negative divisors. Power uses unsigned products
for defined wraparound. Validate all repeated exponents before writing a
direct destination so a negative exponent leaves it unchanged.

The repeated-integer pass brought all 72 focused 512-by-3 broadcast output
cases to the 1.2× target on AArch64. Strided integer floor division fell from
4.47 to 1.45 µs, remainder from 4.02 to 0.95 µs, and power from 5.36 to
0.91 µs.

For small 2D arithmetic and comparison destinations, one matching operand
shape plus a broadcast check on the other establishes the exact result
shape without constructing a broadcast tuple. Dispatch directly to the
typed output kernel after validating dtype and overlap. This brought 67 of
72 focused 8-by-3 cases to the 1.2× target.

Passing the validated dimension directly to the 1D allocator instead of
reading it back from the shape tuple did not show a consistent gain in
warmed `empty` and `zeros` comparisons. The experiment was reverted.

## Performance experiments

For one-dimensional `unique` with index, inverse, or count options, reuse the
stable native index sort and build the requested arrays in native loops rather
than constructing Python sets and dictionaries. Focused 512-element medians
fell from roughly 53 to 6.8 us for indices and 62 to 8.7 us for all three
options. Counts alone fell from roughly 52 to 8.1 us, still slower than NumPy's
7.4 us in the first focused comparison. A counts-only path sorts copied values
directly instead of sorting indices; the next focused medians were 6.2 us
versus NumPy's 7.8 us. Floating-point signed zero still uses the first input
zero, because the value sort is not stable.
For 2D `unique(axis=0)`, a native stable lexicographic row-index sort avoids
constructing Python tuples, sets and dictionaries while preserving first
indices. The focused 512-by-2 cases fell from about 151-163 us to 15 us,
versus NumPy's 142-156 us.

For two-dimensional `nonzero` and one-argument `where`, fill the two output
coordinate arrays directly from the strided input instead of creating an
`argwhere` array and slicing its columns. Focused 8-by-2 and 512-by-2
medians fell from about 2.0/7.1 us to 0.34/1.75 us, versus NumPy's
0.50/4.38 us.

For unmasked `sin`/`sqrt` with a distinct, writable, contiguous float output,
write directly to that output and reuse the checked contiguous square-root
kernel; shared storage and exported buffers retain the temporary-output path.
Focused 512-element `sqrt(out=...)` fell from about 2.1 to 0.35 us versus
NumPy's 0.50 us; `sin(out=...)` fell from about 3.5 to 2.18 us but is still
below the 1.2x target against NumPy's 2.37 us.
For unmasked sine output, guarded 32-element chunks can reuse the existing
vector trigonometry kernel and fall back per chunk to scalar sine. The focused
512-element median fell to about 1.94 us versus NumPy's 2.37 us; as documented
for vector sine, results may differ slightly from scalar sine. An earlier
64-element chunk measured about 1.97 us against NumPy's 2.25 us.
The same direct-output strategy with an equal-shape contiguous Boolean mask
preserves unselected output elements and only evaluates selected inputs.
Focused 512-element masked `sqrt`/`sin` medians fell from about 3.9/5.0 us
to 0.55/1.66 us, versus NumPy's 1.96/2.97 us.
With no supplied output, use the same masked loop with a newly zeroed result;
focused 512-element `sqrt(where=...)`/`sin(where=...)` medians were
0.66/1.78 us versus NumPy's 2.05/3.08 us.

For scalar `linspace` options, avoid constructing endpoint and step arrays
when both endpoints are Python floats; retain the general conversion for other
scalar types and the original float-then-cast behavior. Focused 512-sample
`endpoint=False` and `retstep=True` medians fell from about 3.3/3.3 us to
0.73/0.91 us, versus NumPy's 3.06/3.31 us.

Ordinary finite float matrix norms can accumulate Frobenius values directly
with compensated summation and reuse the checked vector norm for row and
column sums. Preserve the existing fallback for exceptional magnitudes,
nondefault rounding and singular-value orders. Focused 2-by-8-by-8 matrix
norm medians fell from several microseconds to about 0.85-1.3 us, versus
NumPy's 1.9-2.4 us.

Moving the one-sided Jacobi singular-value rotations to native loops reduced
focused 3-by-3 matrix-norm medians from about 55 to 2.4 us and 8-by-8 medians
from about 560 to 28 us. The larger case is still slower than NumPy's 14 us;
repeated scalar `hypot` calls in the native loop were a cost. On guarded
ordinary magnitudes, summing squared scaled columns and taking one square
root per column brought the 8-by-8 medians to about 11.4-11.6 us. Exceptional,
ill-conditioned, unusually sized or nonconvergent cases use the earlier
implementation.

Nondefault vector norms build Python lists and, for general orders, call the
generic `power` dispatch once per element. The 512-element `ord=-1` case
measured about 1.10 ms versus NumPy's 2.28 us in repeated batches; avoiding
per-element Python dispatch is the first optimization target. For ordinary
float inputs, a checked native loop with compensated summation preserves the
prior result while avoiding those calls; exceptional values retain the old
path. Non-default rounding also falls back: a direct `ord=3` reciprocal
exponent was rounded differently under upward rounding. Repeated 512-element
`ord=-1` timings fell to about 1.17 us; `ord=-2`
and `ord=3` fell from about 1.1 ms to 4.1 us.
Specializing the nonnegative compensated sum for `ord=1` avoids repeated
absolute-value comparisons of the accumulator. The 512-element median fell
from about 1.34 to 1.23 us, but remained below the 1.2x target in the focused
comparison (NumPy approximately 1.37 us).
An AArch64 integer-SIMD magnitude guard reduced the same median further to
about 1.14 us without performing floating-point operations during validation;
NumPy measured about 1.36 us, still marginal relative to the 1.2x target.
Unrolling that SIMD guard by eight values showed no further improvement and
was reverted.
Dispatching an ordinary one-dimensional vector directly to the existing
checked norm helper avoids allocating a one-element result and preparing
generic axes. The focused 512-element `ord=1` median fell to 0.85 us versus
NumPy's 1.29 us.
Option-enabled sum and mean previously decoded each input coordinate several
times and performed Python tuple membership tests per dimension. Precompute
reduced-axis and broadcast-mask strides, then derive input, mask and output
offsets together. Repeated 512-by-4-by-3 tuple-axis sum/mean timings improved
from about 282/279 us to 39/40 us; the masked combined mean improved from
about 243 to 35 us.
Replacing that decoding with rolling coordinates was slower: the focused
tuple-axis sum increased from about 39 to 44 us and integer-dtype sum from
about 56 to 68 us. The experiment was reverted.
A separate generic nested-loop 3D unmasked reduction also did not improve
the tuple-axis or integer-dtype cases (about 39 and 55 us respectively), so
it too was reverted. Specializing those nested loops by storage type and
accessing typed input/output buffers did help: 512-by-4-by-3 sum with
float/int dtype fell to about 5.6/6.7 us and tuple-axis sum to about 21.5 us,
versus NumPy's 27.8/27.8/28.5 us in the focused comparison.
Applying typed 3D loops to broadcast masks as well reduced 512-by-4-by-3
masked sum from around 40-45 to 10 us and combined tuple-axis sum/mean to
around 15 us, versus NumPy's roughly 53/53/87 us.

Caching small integer divisors separately for each strided row did not improve
the 48-by-64 reversed reflected floor-division benchmark (about 3.9 us before
and 4.0 us after), so the experiment was reverted.
Specializing two-dimensional strided Boolean-mask assignment with row offsets
also showed no clear improvement on the 8-by-12 reversed benchmark and was
reverted.
For 2D axis-1 `take` with 1D integer indices in raise mode, validate the
original indices and pass them to the existing checked column gather. This
avoids allocating and normalizing an intermediate index array; focused
8-by-12 timings improved from roughly 1.4-1.5 us to 0.9-1.0 us.
For 2D strided Boolean-mask selection, iterate by row instead of decoding each
selected linear index. Focused 48-by-64 float and integer timings improved
from about 5.3 to 3.7 us reversed and 3.3 to 2.2 us transposed-strided.
Scalar Boolean-mask assignment does not need the selected-element count.
Skipping that pass and traversing strided 2D targets by row improved the
48-by-64 reversed cases from about 4.7-5.4 us to 3.3-3.4 us.
Equal-shape assignments do not need a broadcast-shape calculation; checking
equality first reduced 8-by-12 negative-stride assignment medians from about
0.8 us to 0.6-0.7 us.
Direct list and nvarray indices are already known to be advanced indices;
dispatching them without constructing a tuple and scanning it with a generator
reduced small mask selection and assignment medians from about 0.9 to 0.5-0.6 us.
Matching-type 2D comparisons can use the existing row comparison kernels
directly without constructing a general broadcast iterator; focused small
strided cases improved from roughly 1.1-1.2 us to 0.9-1.0 us.
The same row-dispatch approach also applies to matching integer/Boolean 2D
arithmetic; focused reversed Boolean addition improved from about 2.5 to
1.9 us for 48-by-64 inputs.
Replacing the square-root SIMD block's OR-and-verify exceptional-value check
with lane-wise unsigned comparisons was slower on the 48-by-64 benchmark, so
that experiment was reverted.
A specialized three-column tuple converter barely changed float timings and
improved integer medians only from about 54 to 51 us; it was reverted rather
than retaining a duplicate allocation loop.
For integer matrix products with unit-stride output columns, accumulating across
columns for each contracted element improves locality. Unsigned arithmetic
preserves int64 wraparound; focused reflected 3-by-48 times 48-by-64 products
improved from about 5.1 to 4.4 us contiguous and 5.0 to 3.8 us reversed.
Separating the true-division branch from the mixed integral division loop did
not improve the focused 512-by-3 masked float/int benchmark (about 6.4 us
both before and after), so it was reverted.
Scanning contiguous or fully reversed integral float inputs with integer SIMD
bit tests can avoid a scalar validation pass without changing floating-point
flags. The focused 512-by-3 reversed masked float/int true-division median
improved from about 6.4 to 4.7 us.
Using the existing ordered SIMD arithmetic kernel per 2D row did not improve
the 48-by-64 reversed addition benchmark and slowed the contiguous-row case
from about 2.1 to 2.3 us, so it was reverted.
Loading and reversing a contiguous SIMD pair for negative unit strides did
not improve the focused reversed 2D addition benchmark and was reverted.
When equal-shape float extrema inputs have already been checked as contiguous,
call the existing row kernel directly rather than repeating those checks.
Full-benchmark 1,024-element minimum/maximum medians decreased from about
489/466 ns to 469/451 ns; short timings are noisy.
Specializing the checked column gather for three indices showed no consistent
benefit on the 48-by-64 `take` cases, so the duplicate loops were reverted.
Precomputing a small divisor lookup per row for reflected integer floor
division was much slower (about 7.2-8.6 us versus 3.8-4.0 us), so it was
reverted.
Using four independent SIMD signaling-NaN accumulators in float logical AND
showed no reliable benefit for distinct 1,024-element arrays and was reverted.
Unrolling the SIMD array shift loop by eight elements slowed the focused
1,024-element right-shift case (roughly 545 to 680 ns), so it was reverted.
Specializing the shared float row kernel for two negative unit strides lets
the compiler optimize reversed traversal. The focused 48-by-64 reversed
addition median improved from about 3.0 to 2.4 us.
Caching up to 16 checked paired-index destinations on the stack showed no
consistent benefit in the small assignment benchmark and was reverted.
Dispatching contiguous, equal-shape nvarray comparisons before general operand
conversion reuses the same comparison kernels while reducing focused `less`
times from about 195 to 109 ns for three elements and 350 to 262 ns for 1,024.
The same early dispatch for matching strided 2D comparisons reuses the row
kernels and reduced focused small reversed/transposed cases from roughly
0.9 to 0.8 us.
Early dispatch for matching 2D integer and Boolean arithmetic likewise reuses
the row kernels; focused small addition medians fell from roughly 0.9-1.0 to
0.7-0.8 us. Boolean subtraction continues through its error path.
One full run reported 184 us for 1,024-by-3 float `tolist`, versus 93 us for
NumPy. Subsequent repeated `timeit` measurements were about 83-85 us versus
87-88 us; the isolated full-run slowdown did not reproduce, and its cause is
unknown.
For matching 2D sliced assignment from disjoint owned storage, normalize
builtin slice bounds and copy directly without constructing a temporary view.
Keep overlapping, broadcast, buffer-backed and custom-index cases on the
existing path. Repeated small float assignment timings fell from about
0.34 to 0.26 us, compared with about 0.26 us for NumPy.
Doubling the pairwise float minimum/maximum SIMD block from eight to sixteen
elements showed no reliable gain for 1,024 elements and was reverted.
Reusing the strided libm loop to hoist operation selection out of the
contiguous scalar fallback showed no reliable improvement in the finite-domain
benchmarks and was reverted.
The finite-domain inputs for several operations contain zero, which makes the
existing guarded libmvec path reject the entire contiguous input. On
AArch64/glibc 2.39, comparing the
same 320 nonzero values with and without an appended zero produced different
result bits for 32 `arcsin`, 128 `arcsinh`, 64 `arctan`, 32 `expm1`, and 160
`sinh` elements (up to two ULPs). Vectorizing otherwise eligible segments
therefore changes existing results for zero-containing inputs.
The benchmark's 48-by-64 inputs span -0.8 through 0.8, including zero (with
positive offsets for logarithms and square root). For its nonzero values,
the vector paths for sin, cos, tan, arccos, exp and the functions above also
differ from the existing scalar/NumPy results, by up to two ULPs. Although
log1p happened to match on those particular values, a 300,000-value probe over
varied finite ranges found 58,518 differing results, including within
[-0.5, 0.5]; matching the benchmark values alone is not sufficient evidence
for a generally bit-preserving vector path.
Zero is not the only blocker for log1p: the 48-by-64 fixture has 19 zero
elements and 583 values below the vector guard's -0.5 lower bound. The
8-by-12 fixture has one zero and 30 values below -0.5. The large fixture
repeats only 161 distinct values across 3,072 elements, so its distribution
should not be assumed representative of general finite inputs.
In an input-sensitivity experiment, replacing zeros (and, for log1p, values
below -0.5) with guard-eligible values changed the workload: it showed
potential from 1.05x for arctan to 2.83x for sin, not a measured optimization
of the original input. The existing scalar/vector numerical differences still
apply.
The sin/cos/arccos and tan vector guards originally scanned the complete
input before rejecting it. Checking the accumulated invalid-lane mask every
128 elements can stop early without evaluating any floating-point math.
On the original 48-by-64 inputs, medians of seven 4,000-call batches improved
from 12.43 to 11.60 us for sin, 11.80 to 11.09 us for cos, 12.42 to 11.65 us
for tan, and 14.33 to 13.88 us for arccos. Guard-eligible controls remained
similar (4.27-6.37 us before and 4.40-6.33 us after); these measurements vary
between runs. Late failures still require a full scan.
The user previously accepted small implementation-dependent trigonometric
differences for guarded vector math. Contiguous sin, cos, tan, arcsin, arccos
and arctan now use their existing vector implementations when the only guard
exceptions are signed zeros, evaluating each zero-containing pair with scalar
libm. Other guard exceptions, nondefault floating-point modes and traps still
use the original scalar path. On the original 48-by-64 fixture, repeated
medians measured 5.35, 5.82, 7.56, 5.83, 6.27 and 7.44 us respectively,
versus NumPy's 12.36, 11.69, 12.42, 12.34, 13.74 and 9.59 us. Nonzero
results can differ slightly from the old scalar fallback.
For fully reversed contiguous sin, cos, tan, arcsin, arccos and arctan inputs,
copying into the result buffer in logical order allows the same guarded vector
paths to operate in place; a rejected guard recomputes from the original input.
With default floating-point handling, the 48-by-64 fixture improved from
12.12/11.23/11.68/12.21/13.34/9.47 us to
5.88/6.35/7.97/6.29/6.54/7.80 us respectively. Signed zeros still use scalar
libm, and other floating-point modes and traps fall back.
Screening `arctan` eligibility in eight-element NEON blocks avoids the scalar
scan and a second scan for zero-containing arrays. It preserves the previous
domain decision and computes pairs containing zero with scalar libm. Repeated
8x12 contiguous timings improved from 452 to 367 ns versus NumPy's 495 ns;
the 1,024-element case improved from 3.00 to 2.42 us versus 3.56 us.

The full benchmark once reported 1,024-element `negative` at 643.5 ns versus
NumPy's 378.9 ns. Nine alternating 100,000-call batches on the same inputs
measured medians of 277.7 ns versus 369.4 ns, so the apparent 1.70x slowdown
did not reproduce. For three-element `asarray`, nine alternating 300,000-call
batches measured 72.8 ns versus 71.3 ns (1.02x slower), below the 1.05x
object-creation threshold. Repeat short benchmark rows before optimizing them.
The next full run reported 1,024-element `minimum` at 557.3 ns versus NumPy's
461.2 ns, but nine alternating 100,000-call batches measured medians of
394.0 ns versus 429.9 ns; that 1.21x slowdown also did not reproduce. A
second alternating `asarray` check remained 1.02x slower.
A two-pass extrema experiment scanned the entire left input for NaNs before a
simple SIMD compare/select pass, falling back when a NaN was found. It slowed
the 1,024-element finite `minimum` from about 376 ns to 510 ns, and also
regressed larger and NaN-containing inputs; it was reverted.
One full run reported 3- and 1,024-element `var` at 12.2 and 9.5 us,
respectively, slower than NumPy. Seven alternating 30,000-call batches
instead measured about 3.0/3.6 us versus NumPy's 5.0/5.8 us, so the apparent
slowdowns did not reproduce.
Returning an exact nvarray immediately from `asarray(value)` when dtype is
unspecified avoids the general instance and dtype checks. Direct identity-call
medians improved from about 38 ns to 35 ns; subtype and dtype-conversion cases
continue through the existing code.
Special-casing the default float dtype in the one-dimensional nvarray
constructor did not produce a reliable improvement for tiny allocations and
was reverted.
Dispatching distinct, matching contiguous 1D float arrays directly to the
existing extrema row kernel avoids scalar-operand and general-layout dispatch.
On the original 1,024-element finite fixture, repeated `minimum`/`maximum`
medians fell from about 376/380 ns to 299/310 ns; NaN-containing inputs also
improved. Other shapes, dtypes, strides and identical operands retain their
existing paths.
For contiguous `sinh` and `arcsinh`, the existing vector-domain guard can
screen IEEE binary64 magnitudes in eight-element NEON blocks under default
floating-point handling, with the original guard retained for other modes.
This only changes screening, not the chosen scalar/vector math or its domain.
On the 8-by-12 finite-domain input, repeated medians fell from roughly
895/908 ns to 828/861 ns, but this remains below the 1.2x NumPy target.
Allowing signed zeros in the default-mode hyperbolic guard and evaluating
zero-containing pairs with scalar libm lets the other pairs use the existing
vector formulas. The 8x12 zero-containing `sinh`/`arcsinh` medians fell to
about 379/547 ns versus NumPy's 770/841 ns. Other output elements may differ
slightly from the former scalar fallback. On repeated 48x64 inputs, `arcsinh`
retains the scalar-result cache when it applies: the vector formula measured
about 13.0 us on unique input, while the cache-backed repeated input measured
10.4 us; `sinh` vectorized the repeated fixture in about 8.0 us.
The same approach allows signed zeros in `exp`, `expm1`, and `log1p`, and
uses scalar pairs for `log1p` values below -0.5 but above -1. On the 8x12
fixture, `expm1` and `log1p` measured about 352 and 533 ns versus NumPy's
537 and 673 ns. The 48x64 `log1p` fixture was slower than its scalar cache
when vectorized, so that cache remains preferred when repeated values qualify.
The same vector paths can operate on a copy of fully reversed inputs, retaining
the original source for fallback. On the 8x12 reversed fixture, `exp`, `expm1`,
`log1p`, `sinh`, and `arcsinh` measured about 316, 333, 557, 397, and 552 ns
versus NumPy's 642, 707, 864, 995, and 1,075 ns. Repeated large reversed
`log1p` and `arcsinh` inputs keep their pre-existing scalar-cache path.
An additional full-input SIMD screen followed by a direct, exception-free
scalar hyperbolic loop did not help the small zero-containing fixture and
regressed the large fixture and vector-eligible controls; it was reverted.
After adding guard regression cases, the existing directed-round flag probe
twice reported an extra inexact flag in the full suite but passed in isolation.
Setting up warning capture before clearing flags and disabling automatic GC
during that probe made repeated full runs pass; the original source of the
extra flag was not established.
An experiment screening small contiguous 2D libm inputs for a provably safe
scalar fallback, then skipping floating-point error save/restore, did not
reliably help: for the 8-by-12 fixture, median `log1p` rose from 651 to 731 ns
and `sinh` from 866 to 924 ns. The extra scan outweighed the saved work, so
the experiment was reverted.
A standalone scalar-libm prototype memoizing repeated exact input bit patterns
in a 512-entry table measured 2.58-5.06x faster on the repeating 3,072-element
fixture for sin, log1p, sinh, asinh, and expm1. This is only a prototype on
one distribution, not an nvarray optimization: table saturation, ordinary
unique-valued inputs, floating-point traps and flags, errno, and NaN behavior
must be addressed before it could be used safely.
A bounded direct-mapped cache accelerates scalar `log1p`, `expm1`, `arcsinh`
and `sinh` fallbacks, and fully reversed scalar `log`, `log2` and `log10`,
for large inputs after sampling both ends for repeated input bits and checking
the complete input for ordinary finite domains. It
requires default floating-point handling with traps disabled; other inputs and
modes retain the existing scalar fallback. On the repeated 48-by-64 fixture,
alternating medians improved from about 11.6-22.1 us to 7.0-9.7 us. Distinct
3,072-element controls incurred small, variable overhead; inputs below 2,048
elements are not cached. Focused checks covered result bits, flags, errno,
warnings, rounding modes, collisions, exceptional inputs and enabled traps.
For the reversed logarithm fixture, repeated medians were 5.61/5.26/5.91 us
for log/log2/log10 versus NumPy's 11.65/11.25/17.44 us, with scalar result
bits retained.

Reflected integer floor division can similarly reuse exact quotients when a
scalar numerator meets repeated array divisors. Sampling eight divisors and
using a small collision-checked cache avoids repeated hardware division while
retaining zero and overflow warnings. For 48x64 arrays repeating divisors 1
through 5, alternating measurements improved contiguous/reversed execution
from roughly 3.33/3.62 us to 2.04/2.94 us. Unique-divisor and colliding
controls fall back to ordinary division; their relative NumPy timings stayed
near the previous results.

Typing the slice objects in the shared two-dimensional slice checks lets Cython
read their fields directly rather than performing repeated Python attribute
lookups. A float64 8x12 negative-stride assignment improved from approximately
216 ns to 127 ns in alternating measurements; NumPy measured 233-255 ns.
The same typed access for single-axis views reduced 2D row-reversal slicing
from about 217 ns to 119 ns. Including that slice, 8x12 addition improved
from 558/593 ns to 462/478 ns for operator/function forms respectively.
For matching-size contiguous operands, screening one complete operand for NaNs
before the row loop avoids repeated per-row screens while preserving the
two-NaN payload fallback. Reversed-row 48x64 float addition improved from
about 1.62-1.63 us to 1.46-1.48 us in repeated timings.
Fusing NaN screening with ordered SIMD row arithmetic improved the 8x12 case
but regressed the 48x64 case to about 1.68 us, so that experiment was reverted.

The 8x12 zero-containing `expm1` case remains slower than NumPy in repeated
measurements (about 616 ns versus 541 ns). Dispatching its scalar fallback
through an operation-specialized loop did not produce a reliable improvement.
The existing vector alternative changes nonzero result bits, so it was not
enabled for this input. Reducing the square-root SIMD unroll from 16 to 8
likewise did not measurably improve the 48x64 case and was reverted.
Moving the single zero in that same 96-value input from index 80 to index 0,
40, or 95 changed nvarray medians to 528, 561, 583, or 594 ns respectively,
with NumPy around 534-553 ns. This isolates a substantial vector-eligibility
scan cost even though every arrangement ultimately takes the scalar path.
Replacing the zero with 0.01 made nvarray take about 436 ns on the changed
workload, but five of the other 95 outputs then differed from the scalar
fallback by one ULP. On the original input, nvarray and NumPy both matched
scalar glibc `expm1` bit-for-bit in this probe.
Identical 96-element contiguous 1D and 8x12 inputs revealed a shared 2D
overhead: `expm1` measured 479 versus 573 ns, `arctan` 410 versus 490 ns,
and `sinh` 685 versus 795 ns. A separate `empty_like` probe measured 86 ns
for 1D versus 163 ns for 2D, while NumPy measured 178 versus 184 ns. The
2D allocation path builds contiguous strides and initializes layout through
the general multidimensional path; this is a shared optimization opportunity,
not evidence that the operations are inherently slow.
Specializing the common 2D result allocation to build cached dimensions,
strides, and checked element count directly reduced `empty_like` from about
163 to 106 ns. On the same finite-domain input, `expm1` fell from 573 to
512 ns, `arctan` from 490 to 433 ns, and `sinh` from 795 to 711 ns.
For eligible `exp`, `expm1`, and `log1p` inputs under default AArch64 FP
handling, NEON integer-bit domain screening replaces scalar screening while
retaining the same vector/scalar decision; subnormals and nondefault modes use
the previous screen. On the changed zero-free 8x12 `expm1` control, the
combined 2D allocation and screening changes reduced approximately 436 to
315 ns. This does not claim that result for the original zero-containing case.
One subsequent full run reported about 14 us for mixed-type masked logical
operations. Repeated alternating measurements of the same 512x3 logical-or
fixtures instead measured 5.34/5.42 us for contiguous/strided nvarray versus
7.56/7.44 us for NumPy; that chart outlier did not reproduce.
Dispatching a 2D assignment with two nvarray indices directly to the existing
scatter path avoids constructing and evaluating the generic advanced-index
generator. Three-pair assignments measured about 82-86 ns versus NumPy's
447-473 ns. A subsequent identical-harness comparison with preconstructed
index tuples and array values measured 68-69 ns versus 371-404 ns before the
change; NumPy measured 429-455 ns.
Specializing the existing 2D Python conversion loop by element kind and row
container moves those choices out of the per-element loop. For 1,024 float
rows of three, repeated `tolist`/`tolistoftuples` medians decreased from
about 86.8/68.5 us to 83.6/65.9 us; integer-row gains were not consistent.
A separate shared 1D conversion-helper experiment gave no reliable gain and
was reverted.
Specializing the row-conversion loop for three contiguous columns also gave
no reliable gain: seven alternating processes measured float/int list
85.51/72.49 us before and 85.59/71.18 us after, and tuple conversion
67.10/52.60 us before and 66.06/52.99 us after. It was reverted.
On 1,024 three-element float/int rows, directly applying `struct.iter_unpack`
to the nvarray buffer and converting the tuples to lists measured 130.51/115.32
us versus 85.52/72.48 us for `tolist`. Keeping the unpacked tuples measured
73.98/59.75 us versus 67.05/53.47 us for `tolistoftuples`; this alternative
did not improve the existing converters.
Native CPU sampling of 1,024x3 float conversions with GC disabled and each
result immediately discarded found about 3.8% of samples in the nvarray row
loop for `tolist` and 3.1% for `tolistoftuples`. CPython allocation,
construction, and deallocation functions accounted for much of the remaining
time. These are sampling estimates of this workload, including result disposal,
not a hard upper bound on achievable improvements.
Replacing the 1,024 three-float row construction with `Py_BuildValue`
increased list/tuple conversion medians from about 85.5/67.1 us to
110.6/93.1 us, so the experiment was reverted.
Revisiting operation-specialized scalar unary loops after the subsequent
allocation and dispatch changes initially showed lower 8x12 `sinh` and
`log1p` timings, but later measurements did not confirm a reliable gain. The
experiment and an early `log1p` rejection check were reverted.
Screening the hyperbolic domain from both ends in 16-element batches can
find an ineligible value near the end sooner, without changing the domain
decision. On the 8x12 zero-containing fixture, however, repeated `sinh` and
`arcsinh` timings were about 810 and 803 ns versus 818 and 812 ns for the
original scan; controls varied more than the small difference. The experiment
was reverted.
The existing exact-nvarray float `sqrt` fast dispatch can also handle
contiguous 2D inputs, reusing the allocated result's length and the same
square-root kernel. Repeated 8x12 timings fell from about 175 to 151 ns;
the 48x64 case measured about 1.22-1.27 us and remained below 1.2x NumPy.
Pre-screening large square-root inputs in a separate SIMD pass before an
unchecked vector loop regressed the 48x64 contiguous case from approximately
1.22 to 1.41 us and the reversed case from 1.36 to 1.42 us, so it was reverted.
Specializing the existing vector loop by forward/reversed stride likewise had
no reliable large-case benefit: alternating process medians were 1.179/1.288
us before and 1.183/1.297 us after, so that experiment was reverted.
A standalone NEON reciprocal-square-root estimate with three refinement steps
was slower than hardware square root on the 3,072-element fixture (1.44 versus
1.03 us for the kernel). It also returned values one ULP below the exact roots
of 1 and 4 and raised inexact for them, so it was not integrated.
The next full chart reported 32x32 determinant and 1,024x3 float `tolist`
at 11.55 and 104.28 us versus NumPy's 6.66 and 93.49 us. Nine alternating
repeats measured 4.68 and 90.04 us versus 6.84 and 93.42 us, respectively:
the reported slowdowns did not reproduce, though `tolist` remains below 1.2x.
The fully reversed 48-by-64 log, log2 and log10 cases miss the existing
contiguous vector path even though all their inputs pass its domain guard.
Repeated measurements with a reversed copy followed by the existing operation
indicate potential speedups of 1.24x, 1.23x and 2.18x, respectively, including
the copy. However, that approach changed 995, 1,070 and 1,221 result bits
respectively, by at most one ULP on these 3,072-element inputs. It is not a
bit-preserving replacement for the existing reversed scalar path.
Dispatch matching contiguous integer/Boolean bitwise arrays and integer shifts
before general operand conversion, reusing the existing kernels and fallback
for converted inputs. Repeated three-element timings fell from about 200 to
112-118 ns; 1,024-element cases fell from about 389-497 to 309-401 ns.
Early matching integer floor-division dispatch reuses the same checked kernel
and warning path; repeated three-element timings fell from about 196-203 to
121 ns, while 1,024-element timings remained approximately 1.1 us.
The full-chart `operator.floordiv` fixture uses two integer arrays, unlike the
float operands in its `add` and `multiply` rows. Its 1,024 positive divisors
repeat 3, 1, 2; the general array-divisor path still performs a scalar integer
division per element. Repeated timing was 1.06 us versus NumPy's 1.25 us.
An array filled with ones took about 1.10 us, while an integer scalar divisor
of one took 0.32 us via the existing power-of-two shortcut. Recognizing
repeated or power-of-two array divisors may be worth investigating, with
negative operands, overflow, zero divisors and general-input overhead checked.
The same early dispatch for matching contiguous float floor division preserves
the existing floating-point error path; repeated three-element timings fell
from about 245 to 153 ns.
For SIMD pairwise float extrema, OR the left operand bits for a block before
testing for NaNs, then verify individual lanes on a possible match. This avoids
most per-vector checks without missing NaNs; repeated 1,024-element timings
improved from roughly 407-419 ns to 377-409 ns on the tested inputs.
Moving contiguous 2D square-root dispatch earlier showed no meaningful
improvement for the 8-by-12 case (about 221 versus 220 ns) and was reverted.
Matching strided 2D float arithmetic can also reach the existing broadcast
kernel before general dispatch, retaining its NaN-payload checks and fallback.
Repeated 8-by-12 add/subtract/multiply timings fell from about 429/360/402 ns
to 397/333/379 ns.
Initializing the cached dimensions and strides directly for 2D views avoids
the general layout loop. Repeated reverse-view timings fell from about 222 to
195 ns and reverse-view addition from about 601 to 541 ns.
A separate first-axis view constructor showed no further reliable improvement
and was reverted.
Early matching contiguous logical-AND dispatch uses the existing typed kernels
without general conversion; repeated 1,024-element float timings decreased from
about 676 to 640 ns.
One full run measured strided masked int/float `divide` and `true_divide`
at 7.05 and 8.20 us. A focused rerun measured both at 4.9 us versus 7.6 us
for NumPy. The full-run slowdown did not reproduce; its cause is unknown.
Create `ones_like` directly from the existing array shape and reuse the `ones`
fill loop rather than converting the known shape again. Repeated timings fell
from about 149 to 85 ns for three elements and 352 to 282 ns for 1,024.

## Build and test

On the original machine, this directory is also the project virtual
environment:

```sh
./bin/python -m pip install -e '.[test]'
./bin/python -m pytest -q
OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 ./bin/python -m pytest -q tests/test_benchmark.py --benchmark-enable --benchmark-only
```

For a fresh clone, create a local environment with `python -m venv .venv`,
select it in VS Code, and use its Python executable in place of `./bin/python`.
Install the test dependencies with `python -m pip install -e '.[test]'`
after activating the environment.

By default, pytest collects from `tests/` and runs benchmark tests without
timing. Use `--benchmark-enable` to measure them.

For the full comparison chart, run:

```sh
./bin/python benchmarks/full_benchmark.py
```

This benchmarks the public functions and array methods on small and
1,024-element inputs, along with the existing vector and tuple comparisons.
The chart uses shorter per-case calibration than pytest-benchmark's default;
individual timings can vary between runs.
The `logical_or` case uses distinct arrays with mixed truth values.
It writes `benchmarks/CURRENT_BENCHMARK_<arch>_<platform>.md`, named
from lowercase `platform.machine()` and `platform.system()` and replacing that
machine class's previous chart. Rows are ranked by nvarray versus NumPy. The
header's median and
arithmetic mean summarize the NumPy-time / nvarray-time ratios across rows
with NumPy comparisons.

For the small-vector comparison with `tests/lin_math.py`, run:

```sh
./bin/python -m pytest -q tests/test_benchmark.py -k 'linear_math_comparison or linear_math_tuple_comparison' --benchmark-enable --benchmark-only
```

For row indexing on its own, run:

```sh
./bin/python -m pytest -q tests/test_benchmark.py -k row_index_comparison --benchmark-enable --benchmark-only
```

The row/row cases use pre-existing nvarray and NumPy row views. The row/tuple
cases measure both pre-existing rows and indexing a row inside the timed
operation; the indexed lin_math baseline indexes a tuple of rows too. Inputs
are prepared outside the timed operations, which return their normal nvarray,
NumPy array, scalar, or tuple results without conversion. The NumPy 2D cross
product uses its scalar formula because NumPy 2.5 no longer accepts 2D vectors
in `numpy.cross`. The squared-distance case uses nvarray's fused
`squared_distance` operation; NumPy uses subtraction followed by `dot`.
The separate row-index benchmark returns a shared nvarray or NumPy view, or
an existing tuple for lin_math; it does not include subsequent arithmetic.

The build requires a C++ compiler, Cython, and setuptools; tests and benchmarks additionally
require pytest, pytest-benchmark, NumPy, and Manifold. They are declared in `pyproject.toml`.
Distributed builds do not use `-march=native`, so they are not tied to the
build machine's CPU. For a local GCC/Clang build targeting the current machine,
set `CFLAGS="-march=native"` when building. Cython bounds and negative-index
wraparound checks are disabled in the generated code.

### Distribution packages

Install the packaging tools in the project environment and build a source
distribution and a wheel for the current Python and platform:

```sh
./bin/python -m pip install -e '.[packaging]'
make package
make check-package
```

The files are written to `dist/`. The source distribution includes the Cython
sources and can be built on a compatible Python with a C++ compiler. A local
Linux wheel is not automatically
a portable manylinux wheel. `make wheels` uses cibuildwheel to produce and
test distributable wheels in `dist/`. Linux requires Docker or Podman. The
GitHub Actions workflow runs when you push a version tag such as `v0.5.0`
or start it manually. It builds into `dist/` on each runner and uploads the
wheels and source archive as separate artifacts. With the GitHub CLI installed
and signed in, run `make download` to collect the packages from the latest
successful wheel build into your local `dist/` directory. Use
`make download RUN_ID=123456789` to choose a specific run. The download leaves
unrelated files in `dist/` in place, so check that you select only the files
for the release you intend to upload. Use `make check-package` to check package
metadata and install a compatible wheel in a test environment for manual checks.

Before publishing, choose a project license, set up a PyPI account, and
confirm ownership of the package name. To try an upload without publishing
to the production index, configure TestPyPI credentials and run:

```sh
./bin/python -m twine upload --repository testpypi dist/*
```

## Generating API documentation

The category modules re-export functions whose
docstrings live alongside their Cython implementations in `nvarray/*.pxi`.
`nvarray/_core.pyx` includes these fragments into one compiled extension.
Install the documentation extra, build, and generate the reference:

```sh
./bin/python -m pip install -e '.[docs]'
./bin/python setup.py build_ext --inplace
./bin/python -m pdoc --html --force --output-dir docs nvarray
```

Open [the generated reference](../docs/nvarray/index.html). pdoc3 may warn that
source-based variable docstrings are unavailable for the compiled array class.
The random and linear-algebra category pages document the bound methods of the
top-level `random` and `linalg` objects.

## Implementation and performance notes

### Reusable optimization patterns

These examples include patterns recovered from earlier work and later additions.
Available session history does not establish the exact order of the older
examples. Reuse the mechanism, not a fixture-specific assumption, and preserve
the noted guards.

1. Variable-count `repeat` and first-axis integer gathering: copy typed,
   strided rows natively after validating counts or indices.
2. `isclose` and `allclose`: reuse a native comparison loop; combine
   comparison and reduction when the intermediate array is unnecessary.
3. `minimum`/`maximum` and `logical_and`: use guarded NEON kernels with
   portable fallbacks and preserve NaN/signaling behavior.
4. `sin`/`cos` and `arccos`/`arctan2`: use vector libm only for guarded
   inputs and floating-point modes; retain scalar fallbacks.
5. Float division and `fmin`: defer exceptional-value checks only when
   traps and floating-point state permit a safe retry.
6. `min`/`max` and `argmin`/`argmax`: defer NaN checks where safe; preserve
   signed zeros, first-index ties, flags, and fallback behavior.
7. `dot` and `inner`: share native accumulation kernels, documenting any
   change in floating-point summation order.
8. Float-to-int casts and Boolean conversions: traverse typed strided rows
   natively and avoid zero-filling when every output is written.
9. `searchsorted` and `interp`: recognize sorted or uniform inputs before
   using a faster algorithm; retain general paths for other inputs.
10. `stack` and `hstack`: use direct copies for compatible types and layouts,
    while retaining safe general paths for mixed types and overlap.
11. Two-dimensional same-type concatenation copies rows directly, using a single
    strided copy for contiguous or fully reversed axis-0 blocks; Boolean copies normalize noncanonical bytes.
12. Paired integer assignment: validate every index before writing, then scatter
    directly for same-type, disjoint owned storage. Preserve assignment order
    for duplicate indices and use the general path for possible overlap.
13. Full or reversed first-axis 2D slices: construct the shared view directly
    instead of parsing a general index. This also reduces overhead in operations
    that first obtain a row-reversed operand.
14. Reflected integer shifts: broadcast the scalar into NEON lanes and load
    forward or reversed count vectors. Preserve out-of-range count semantics
    and use scalar loops for other strides or platforms.
15. Masked integer remainder and floor division: share a typed broadcast-row
    loop and skip masked elements before arithmetic. Accumulate warnings before
    merging the temporary result into the output, preserving overlap behavior.
16. Basic two-dimensional slice pairs: derive view dimensions and strides with
    the slice C API, avoiding general index parsing for common small steps while
    retaining the general path for other slice steps.
17. For homogeneous 2D concatenation, validate native arrays and shapes before
    constructing generic conversion lists; use separate forward and reversed
    Boolean loops so normalization does not require a variable-stride loop.
18. Matching-type masked comparisons can write broadcast rows directly to a
    compatible strided Boolean output when all input, mask and output storage
    is separately owned; use a temporary for possible overlap.
19. Matching-shape 2D `where` inputs can reuse typed row kernels directly,
    skipping generic broadcast-shape and iterator setup while retaining strided
    inputs and a freshly allocated output.
20. Mixed float/integer masked division, remainder, floor division and power can
    share typed broadcast-row loops, converting only unmasked operands and
    preserving floating-point error reporting before merging results into the
    output.
21. Strided transcendental functions can traverse typed inner rows rather than
    computing a multidimensional offset for every element; retain scalar libm
    and the existing floating-point warning and exception handling.
22. Masked integer power and true division reuse typed broadcast-row traversal,
    evaluating only active elements. Compute into a temporary before merging
    into `out` to preserve overlap and exception behavior; true division also
    retains floating-point flag and warning handling.
23. A contiguous SIMD kernel can also process reversed rows by loading each
    adjacent pair backward and swapping lanes. Retain the scalar fallback for
    exceptional inputs and unsupported platforms. When every non-singleton
    stride describes a fully reversed contiguous array, flatten its traversal.
24. Boolean concatenation can normalize noncanonical bytes in SIMD blocks,
    reversing the byte lanes for reversed inputs and keeping a scalar tail and
    a portable fallback.
25. Masked integer addition, subtraction and multiplication can write directly
    to compatible strided broadcast outputs using unsigned arithmetic for
    wrapping. Require writable, nonoverlapping owned storage; use the temporary
    path when those guards do not hold.
26. For masked integer power and division with a much smaller broadcast right
    operand, precheck that operand for exceptional exponents or divisors before
    writing directly. Retain the temporary path for potential exceptions,
    overlapping storage, and less favorable broadcast sizes.
27. For disjoint same-type 2D strided assignment, specialize byte copies by
    item width so the compiler can inline them. Copy bits rather than evaluating
    floating-point values, and retain the overlap and external-buffer fallback.
28. For short-row vector norms, reuse the fused contiguous row kernel after
    copying strided float inputs or applying the existing integer/Boolean cast.
    Preserve the cast's rounding behavior, and fall back for exceptional float
    inputs so intermediate warnings and floating-point flags remain unchanged.
29. For NaN-cleaning before reduction, traverse contiguous, 1D strided, or
    2D strided float data directly into the cleaned array; retain the same NaN
    test and reduction order, and use general indexing for other layouts.
30. For direct 2D masked broadcast output, compute each row's output offset
    from its row stride instead of repeatedly decoding a linear index. Retain
    general offset calculation for other dimensions or row groupings.
31. For masked logical operations on matching integer or Boolean inputs, use
    typed broadcast-row loops that write directly to separately owned outputs.
    Preserve Boolean truth normalization and retain the general float path.
32. Specialize one-argument integer `arange` when its length is exactly
    representable, avoiding Python arithmetic while retaining the general path
    for other argument types, strides, and large integer bounds.
33. For 2D typed casts, advance rows using the first-axis stride instead of
    decoding each linear row offset. Preserve the existing conversion order,
    range checks, floating-point state, and higher-dimensional fallback.
34. For direct masked integer equality and inequality, use a dedicated typed
    row loop to avoid per-element general comparison dispatch; retain the
    existing output-overlap and broadcast guards.
35. For strided integer-to-float casts, combine exact-representability checks
    with writes to the private result. If any value needs the general Python
    conversion, discard partial writes and use the original fallback; keep the
    faster separate scan and vectorizable conversion for contiguous inputs.
36. For 2D float sums and products along axis 0, SIMD lanes can accumulate
    adjacent columns independently while retaining each column's original
    operation order and identity.
    Keep the scalar path for incompatible strides, enabled traps, and other
    platforms, and preserve rounding modes and exceptional-value behavior.
37. Masked mixed float/integer remainder, floor division, and true division can
    use a shared direct-output path in either operand order when all values are
    integral within ±2**53 and broadcast divisors are nonzero. Use integer
    arithmetic for remainder and floor division, but perform floating division
    for true division and zero floor quotients to preserve flags and signed zero.
    Check float bit patterns before comparing or converting; retain the temporary
    path for traps, other inputs, or potentially overlapping output. This also
    pays off for small arrays with a much smaller divisor.
38. Contiguous float logical XOR can compare magnitude bits in SIMD lanes and
    pack the Boolean results, while detecting signaling NaNs by their bit
    patterns and raising the invalid flag as in the scalar path. Retain the
    scalar tail and non-SIMD fallback.
39. Float floor, ceil, and reversed truncation can use directed SIMD rounding
    on forward or reversed unit-stride rows. Reverse the loaded lanes for
    negative strides, retain scalar tails, and fall back when floating-point
    traps or nonstandard controls are enabled.
40. For an unknown-length iterator, allocate the initial storage only after
    retrieving its first item and use the iterator's C API to detect exhaustion.
    Allocate the empty result on exhaustion and propagate iteration errors.
41. For concatenating short two-dimensional numeric rows, copy up to four
    elements directly instead of dispatching a generic strided-copy helper for
    every row. Use bit-preserving copies and retain the general and Boolean paths.
42. Hoist scalar libm operation selection out of strided element loops. This
    avoids per-element dispatch while retaining the same libm calls, iteration
    order, exceptional values, and floating-point state.
43. Boolean `where` can select bytes in SIMD for matching unit-stride inputs.
    Convert condition bytes to lane masks but preserve the selected bytes,
    including noncanonical Boolean values; reverse lanes for negative strides.
44. Floating-point flag probes must isolate unrelated Python work: a garbage
    collection finalizer that performs floating-point arithmetic can set
    `FE_INEXACT` between clearing and reading flags. Set up warning capture
    before clearing flags and prevent automatic collection during comparisons.
    An intermittent axis-zero sum mismatch also disappeared after isolating its
    probe, but the original mismatch's cause has not been conclusively proven.
45. Two-dimensional integer and Boolean row sums can process each row in SIMD
    for either unit-stride direction. Accumulate integer lanes modulo 2**64 and
    count every nonzero Boolean byte as one; preserve the general strided path.
46. Contiguous float logical NOT can compare magnitude bits in SIMD and pack
    Boolean results while detecting signaling NaNs for the invalid flag.
47. Masked mixed integer/float powers can write directly to separate output
    after checking integral bases within ±2**53 and integral exponents from
    zero through four. Keep using `pow` to preserve results and inexact flags;
    retain the temporary path for unsafe inputs, overlap, and FP traps.
48. Masked integer true division can write to separate strided float output
    after checking the smaller broadcast divisor for zeros. Preserve the
    original integer-to-float conversions and division for rounding and flags;
    retain the temporary path for overlap, FP traps, and unsafe divisors.
49. Fully reversed contiguous unary inputs can be traversed as one descending
    linear sequence rather than recalculating each row offset. Continue using
    the same scalar libm calls in the same order, not vector libm.

The same patterns recur in the current int-to-float casts, axis products,
two-dimensional concatenation, inverse-index `unique`, masked output, and
`fmax` paths described below. Keep checks for masked writes, overlapping
storage, noncanonical Boolean bytes, and exception behavior when extending
them.

Repeat, tile, take, roll, dense coordinate grids, numeric predicates, selected
reductions, indexing conversions, nonzero indices, and one-dimensional sorting
have native paths for compatible layouts; other layouts retain their general
implementations. `searchsorted`
uses a linear merge when both float inputs are sorted and sufficiently large,
and otherwise uses binary search. `interp` recognizes sufficiently large,
uniformly spaced sample grids when queries jump between intervals. Contiguous
float vector `std` uses a guarded two-pass reduction for bounded values.
One-dimensional `repeat` also uses native copying for per-element counts,
including strided input views.
Two-dimensional first-axis integer gathering has a native path for
one-dimensional indices and strided input views. As with NumPy, callers must
synchronize concurrent mutation of shared arrays, including index buffers.
Integer-to-float casts use typed strided row loops when every value is within
the exactly representable range; other values retain Python's conversion
semantics and floating-point flags. Axis products also use typed row loops.
Two-dimensional same-type concatenation copies rows directly, and
one-dimensional `unique(return_inverse=True)` reuses stable index sorting.
Contiguous float vector `inner` shares the optimized dot-product kernel, which
may sum in a different order.
On compatible AArch64/glibc systems, selected elementary functions use
libmvec for guarded finite inputs; other inputs and platforms use scalar libm.
On AArch64, `bincount` uses vector integer range validation and `square`
uses vector multiplication for contiguous inputs.
The array `transpose` method uses built-in method binding; its bound signature
remains `(*axes)`.

Owned arrays of up to three elements store their values
inside their shared storage object, without a separate data allocation.
One-dimensional lists and tuples of Python floats have a direct construction path.
Native single-character typed-buffer formats and one-dimensional typed views
also have direct import paths. All buffer formats and layouts are validated.
Where supported by the runtime, Cython reuses a small number of released array
and storage objects; released external buffers are not retained.
Float addition, subtraction, and multiplication use a contiguous fast path
for matching array shapes or scalar operands. Contiguous float division also
uses a native path when the divisors are nonzero; matching-shape arrays use
NEON on AArch64. Nonzero checks for stride-two divisors also use NEON on
AArch64, with a portable fallback. Zero divisors and masked operations use
the general path unless a strided or output fast path described below applies.
Addition also has direct loops for matching contiguous float/integer or
float/Boolean arrays. Addition, subtraction, multiplication, comparisons, and
integer and Boolean bitwise operations have overlap-safe output paths
for compatible matching-type contiguous inputs; Boolean masks, including
broadcast and strided masks and operands, are also supported for these
operations. Matching contiguous float addition, subtraction, and multiplication,
and those operations with a numeric scalar (for at least four elements), can
write directly to a contiguous `out`. Matching contiguous integer and Boolean
bitwise operations, integer floor division, and scalar float division can also
write directly; hazardous overlaps use a temporary. One-dimensional strided
integer floor division and scalar float division also write directly when
their inputs and output have separate owned storage. Contiguous scalar integer
arithmetic, bitwise operations, and floor division, scalar float remainder and
power, and matching contiguous float power can write directly with compatible
contiguous outputs.
Guarded direct-output paths also cover scalar and broadcast comparisons,
mixed float/integer/Boolean arithmetic and comparisons, and mixed integer/Boolean
bitwise operations, including Boolean masks. They require a contiguous output
except for supported strided mixed-float outputs, and use the existing fallback
when the relevant storage may overlap. Masked logical operations and final
masked output copies also use guarded native row traversal for compatible
disjoint outputs.
Matching contiguous float division has a similar unmasked output path,
including zero divisors; on AArch64 it uses NEON with special handling for
zero and NaN numerators. It writes directly to `out` when overlap permits,
and uses a temporary for hazardous overlap. Masked float division can write
directly for matching or broadcast array inputs and float scalars. Matching
contiguous integer inputs can also divide directly into a separate contiguous
float output. Strided float scalar and matching-array arithmetic and division,
including zero divisors, use row-wise paths for selected layouts. These include
Boolean broadcast masks, strided outputs, and disjoint external-buffer inputs.
Unmasked broadcast float division also uses row-wise paths. Safe exact-view
aliases may be written directly; potentially hazardous overlaps and unsupported
layouts retain the general paths. A warning treated as an exception can leave a
direct output modified; hazardous overlaps use a temporary and may not be
copied back when a warning raises.
Power and remainder use direct loops for matching contiguous float64 or int64
arrays and for contiguous arrays with compatible Python scalars.
For scalar exponents `0`, `1`, `2`, `-1`, and `0.5`, float power uses the
corresponding constant, identity, multiplication, reciprocal, and square-root
operations as NumPy does. Results can differ from an array exponent.
`floor_divide` and `//` use direct loops for matching contiguous float64 or
int64 arrays, matching one-dimensional strided int64 arrays, and contiguous
arrays with compatible Python scalars. Integer division by a scalar power of
two uses shifts while retaining floor-division and overflow behavior.
`divmod` computes both results together, with direct loops for the same cases.
Matching float or integer arrays also use row loops for strided and broadcast
power, remainder, floor division, and `divmod`.
Strided integer arrays with compatible Python scalars also use row loops for true and
floor division, remainder, power, shifts, and `divmod`; strided float scalar
power and floor division use row loops as well.
Contiguous integer arrays use direct in-place loops for scalar power, bitwise
operations, and shifts.
Small matching contiguous float vectors also avoid general dispatch overhead.
Contiguous float transcendental functions and matching-array `hypot` and
`arctan2` avoid per-element indexing overhead. Matching one-dimensional float
views also use direct strided loops; other strided and broadcast inputs use
native row loops for float, integer, and Boolean types.
On AArch64 with glibc 2.39 or newer, `arctan2(a, a)` can fill a result for
contiguous positive normal float inputs. Contiguous `sin` and `cos` inputs
with magnitudes between 2**-10 and 1, matching `arctan2` inputs with
magnitudes between 2**-10 and 2, and `arccos` inputs with magnitudes between
2**-10 and 0.99 can use the system vector math library for arrays of at least
16 elements. Sin, cos and arccos arrays containing zeros can use vector math
for eligible pairs, with zero-containing pairs evaluated by scalar libm. This
path requires default floating-point handling and disabled traps. Its results can differ slightly
from scalar libm or NumPy, depending on array size and other elements.
Contiguous `tan` has a similar vector path under round-to-nearest; results can
differ from scalar C `tan` by several ULPs. Other inputs and platforms use the
scalar path. Tan, arcsin and arctan also use their existing vector routines
for eligible pairs in zero-containing arrays under default floating-point
handling; zero-containing pairs still use scalar libm. Fully reversed
contiguous sin, cos, tan, arcsin, arccos and arctan arrays can use the same
guarded paths after copying to the result buffer in logical order.

### AArch64 vector-math audit

The "internal" vector math used here is the system glibc `libmvec`, not a
private NumPy implementation. On AArch64 with glibc 2.39 or newer and IEEE
binary64, the current dispatch uses its two-lane functions for eligible
contiguous float64 `sin`, `cos`, `tan`, `arcsin`, `arccos`, `arctan`,
`arctan2`, `log`, `log2`, `log10`, `log1p`, `exp` and `expm1`.
`arcsinh` and `sinh` use guarded formulas involving vector `log1p` and
`expm1`, respectively. Under default floating-point handling, `exp`, `expm1`,
`log1p`, `sinh`, and `arcsinh` can vectorize zero-containing arrays, with
zero-containing pairs evaluated by scalar libm. `log1p` also evaluates pairs
containing values below -0.5 and above -1 with scalar libm. These operations
also support fully reversed contiguous inputs through a copy to the result;
large repeated `log1p` and `arcsinh` inputs may use the scalar cache instead.
Their vector results can differ slightly from scalar libm or NumPy.
Signed-zero pairs in the unary trigonometric paths use scalar libm;
`arctan2` still rejects zeros for the entire vector path.
Small inputs, unsupported layouts or dtypes, rejected domains and unavailable
vector symbols generally use scalar libm. Specific guards and FP-mode
requirements differ by operation; these fallbacks are intentional.

The installed glibc 2.39 AArch64 `libmvec` exposes no two-lane double
`pow`, `hypot`, `sinh` or `asinh` symbol. General float `power` and `hypot`
therefore use scalar libm; power has separate integer and common-exponent
specializations. `sqrt` and directed rounding have AArch64 NEON instruction
paths rather than libmvec calls, while scalar tails and unsupported cases use
libm. `fmod` remains scalar in remainder and floor-division algorithms;
changing it, or substituting vector approximations for other non-trigonometric
functions, requires separate numerical and floating-point-state validation.
Internal reductions and vector norms may also use scalar `sqrt` after their
reduction. `abs`, sign, comparisons and degree/radian conversion use simple
native operations rather than transcendental libmvec functions.
Strided unary math, angle conversion, negation, inversion, and logical NOT
also use native row loops when no output or mask is specified.
When paired with a nvarray, Python scalar
operands are handled directly in the elementwise arithmetic operators rather
than first converted to arrays. Integer scalar addition, subtraction, and
multiplication also use native row loops for multidimensional strided arrays
and compatible strided outputs; hazardous overlaps retain a temporary.
Float, integer, and Boolean scalar comparisons and matching-type
float, integer, and Boolean array comparisons use native loops, including
strided scalar and broadcast array comparisons where the types are compatible.
Integer and Boolean arrays use native loops for bitwise AND, OR, and XOR,
including mixed types and broadcast arrays, as well as Python scalars.
Broadcast loops advance outer offsets incrementally and specialize scalar rows.
Broadcast arithmetic, comparisons, extrema, logical operations, shifts, and
divmod also traverse rows; common type combinations use specialized inner loops.
Mixed float/integer and float/Boolean broadcast addition, subtraction,
multiplication, comparisons, extrema, and logical operations also use native
row loops.
Float arithmetic can dispatch directly when one input already has the broadcast
shape, including matching strided arrays, and checks reusable inputs for NaNs
or zero divisors. Subtracting a contiguous three-element float vector from a
contiguous three-column float matrix uses a specialized broadcast loop.
Matching contiguous integer arrays use NEON shifts on AArch64, with a portable
fallback on other platforms.
Strided operands of those types use specialized loops for the same operations.
Logical binary operations use native loops for contiguous arrays with Python
scalar operands; matching-shape contiguous arrays also use direct loops.
Matching-shape contiguous float arrays use direct `isclose` loops; `allclose`
can combine comparison and reduction without a temporary Boolean array.
Matching-shape contiguous float arrays use NEON for elementwise `minimum` and
`maximum` on AArch64, with a portable fallback. Float, integer, and Boolean
arrays paired with Python scalars use direct extrema loops, including mixed
types and multidimensional strided views. Float scalar comparisons use NEON
on AArch64 for larger rows.
`where` uses native row loops for strided and broadcast operands, including
mixed value types and Boolean, integer, or float conditions. Matching float
and integer values, mixed-type values, and Boolean values with numeric
conditions use AArch64 NEON for selected layouts; portable builds use scalar
loops. Selected float bits, including NaN payloads, are preserved. Min/max
reductions use native loops for contiguous and strided arrays, including
individual axes and multidimensional whole-array reductions. Integer and
Boolean extrema use row-wise reduction; Boolean extrema short-circuit.
Length-one axes copy their values without changing floating-point bits.
On AArch64, integer extrema and strided float axis extrema use NEON for larger
slices. Float slices containing NaNs retain sequential reduction semantics,
as do strided multidimensional whole-array float reductions.
`all` uses native short-circuiting loops for whole-array and axis reductions,
including multidimensional strided arrays. Whole-array and axis sums also use
native loops. Contiguous floating-point sums of 32 or more values use blocked
pairwise accumulation, so their rounding and exceptional results can differ
from sequential sums; shorter and strided sums accumulate sequentially.
Contiguous float vector dot products of 32 or more elements use multiple
accumulators, so rounding and exceptional results can differ from sequential
accumulation. On AArch64, vectors of 256 or more elements use NEON with a
different accumulation order; other platforms use the portable path. Shorter
and strided inputs retain the sequential path. This also applies to vector
`matmul`, `squared_length`, and the dot step in
`squared_distance` and `distance`.
On AArch64, contiguous float `logical_and` and min/max reductions use NEON
with portable fallbacks; logical AND also has a specialized self-operand path.
Contiguous `sqrt`, `round`, and `sign` use native loops. On AArch64, float
`round`, `sign`, and square roots of nonnegative floats use NEON; negative
square-root inputs (including negative zero) and NaNs use the scalar path.
For contiguous finite float inputs of magnitude at most `1e150`, whole-array
`linalg.norm` combines native squaring and summation without an intermediate
array; other inputs retain the general path.
Short float vectors within the same magnitude bound use a direct `degrees`
path. Short float-to-integer casts also use a direct path when their magnitudes
are below `2**63`; other values retain the general path.
Contiguous reshapes to two nonnegative integer dimensions use a direct view path.
Contiguous negation, bitwise inversion, absolute value, floor, and ceil also use
native loops; absolute value also handles strided inputs directly. On AArch64,
step-2 float absolute value uses NEON gathers, with a portable fallback elsewhere.
Unmasked positive copies the input, while masked operations retain the general paths.
Indexing the first axis with a Python integer uses a fast path, including for
strided views; individual two-dimensional rows reuse their known layout.
A two-dimensional row slice with a one-dimensional integer column list or
array also uses a direct copy path; other advanced indices use the general
indexing path. In-place addition,
subtraction, multiplication, and division also have direct paths for contiguous
float arrays with Python numeric scalars or matching contiguous float arrays.
Contiguous integer addition, subtraction, and multiplication and Boolean
addition and multiplication have direct paths for compatible scalars and arrays.
Overlapping operands and exceptional division use the general path when needed.
Cross products of individual 2D or 3D float vectors use a direct path for
finite inputs of magnitude at most `1e150`; other inputs retain the general
path and its floating-point warnings.
Matching-shape contiguous batches of 3D float vectors use a similar path,
with NEON on AArch64 and a portable fallback.
For 2D and 3D float vectors, elementwise arithmetic and the default vector
norm also use direct paths for finite values up to that magnitude. Division
additionally requires divisor magnitudes of at least `1e-150`. Arithmetic
accepts matching float vectors, tuples of floats, and float scalars; strided
vectors are supported. Other inputs and masked or output operations continue
through the general paths. Small-vector `normalize` uses the same guarded
native norm and division paths.
Negation and absolute value also have direct paths for small float vectors.
Dot products of one-dimensional arrays use a direct scalar-result path.
Two-dimensional contiguous float matrix products compute up to eight output
columns at a time while accumulating each output in input order.
Float matrix-vector products with inner dimension two or three and float
matrix products with three inner dimensions and three output columns also
have direct paths for strided inputs. Other two-dimensional mixed-type and
strided matrix products use native loops with sequential accumulation.
One-dimensional results use their known contiguous stride and size directly,
reducing allocation overhead for operations such as 3D cross products.
`stack` directly copies matching contiguous arrays of the same dtype for any
valid axis. Stacking two or three matching one-dimensional arrays as columns
also copies strided inputs directly, as does stacking matching strided arrays
on the first axis; other strided and mixed-dtype inputs retain the general path.
`hstack` copies same-dtype one-dimensional nvarray inputs directly, including
strided inputs, and also copies compatible multidimensional inputs
directly. Mixed dtypes and other layouts use the general path.
For 10,000 floats, separate benchmark runs measured array division at 85.1 µs
before and 6.7 µs after this path, versus 2.5 µs for NumPy. Array-by-scalar
division measured 44.7 µs before and 2.3 µs after, versus 2.4 µs for NumPy.
Same-dtype casts use direct copies except for float arrays containing NaNs;
Boolean conversions use native row loops. `astype(int)` converts float arrays
using native loops, including strided rows, with vectorized contiguous
conversion when supported by the compiler. It does not check each value for
NaN, infinity, or integer overflow: converting such values has undefined behavior.
When the hardware reports an invalid conversion, nvarray emits a `RuntimeWarning`.
`astype` allocates its result without zero-filling because every element is written
before the result is returned.

For 10,000 contiguous float64 values, one 30-round benchmark measured
`astype(int)` at 4.25 µs, versus 5.1 µs with separate range-check and conversion
passes, 349.5 µs before the native path, and 2.4 µs for NumPy. GCC reported
16-byte vectorization of the fused range-check and conversion loop.
In a subsequent 12-sample comparison of 3,000 casts per sample, removing result
zero-filling reduced the median from 4.03 µs to 3.34 µs; NumPy measured 2.10 µs.
Removing per-element range checks later measured 2.70 µs against NumPy's 2.30 µs
in a 30-round run. These figures are from separate runs.

Integer `arange` uses a native fill loop when its inputs and intermediate values
fit int64; other inputs use the general path. For 10,000 integers, a 30-round
benchmark measured 4.1 µs, versus 325.4 µs before this path and 3.7 µs for NumPy.
`ones` uses a native fill without first zeroing the result. For 10,000 float64
values, a 30-round benchmark measured 2.65 µs, versus 221.2 µs before the native
fill and 2.80 µs for NumPy. GCC vectorized the float and integer fill loops.
`argwhere` counts nonzero elements and writes coordinates directly into its
result; contiguous one-dimensional float arrays use a specialized native loop.
For 10,000 nonzero float64 values, a 30-round benchmark measured 7.55 µs,
versus approximately 1,482 µs before the native path and 24.04 µs for NumPy.
For 10,000 floats with half the values randomly nonzero, replacing the
conditional write with a branchless write reduced the median from 28.71 µs to
7.59 µs in separate runs.
`radians` and `degrees` use native angle conversion loops, with vectorized
contiguous paths for float, integer, and Boolean inputs. `deg2rad` and `rad2deg`
are aliases for `radians` and `degrees`, respectively. Results use float64;
when hardware reports overflow in `degrees`, it emits a `RuntimeWarning`.
For 10,000 float64 values,
30-round benchmarks measured a `radians` median of 2.60 µs, versus 677.50 µs
before the native path and 9.50 µs for NumPy. In a separate seven-sample
comparison, `degrees` measured 2.35 µs versus 9.56 µs for NumPy.
For flat `unique` without inverse indices, native loops handle Boolean and
already-sorted inputs; unsorted numeric inputs use C++ `sort` and `unique`.
Axis-based and inverse requests use the general path.
For 10,000 sorted distinct float64 values, 30-round
benchmarks measured a median of 17.4 µs, versus 3,504.9 µs before the native
path and 139.5 µs for NumPy. In separate measurements on 10,000 shuffled
distinct float64 values, a C++ prototype took 435.2 µs versus 460.9 µs with a
Python set and 156.1 µs for NumPy. For random integers, the prototype took
362.2 µs versus 523.1 µs with a Python set and 654.3 µs for NumPy.
`minimum` and `maximum` have native paths for matching contiguous float or
integer arrays and compatible scalar-shaped operands. For 10,000 floats,
separate alternating measurements of array operands took about 45.3 to 6.5 µs
for `maximum` and 41.1 to 6.4 µs for `minimum`; NumPy `maximum` took 3.2 µs.
Scalar float comparisons on 10,000 elements improved from about 46.1 to 1.7 µs;
NumPy measured 1.4 µs.

`clip` applies both bounds in one pass, with a direct path for contiguous float
arrays and scalar bounds. Strided float and integer inputs with scalar bounds,
and float inputs with broadcast array bounds, use native row loops. One-sided
bounds also use SIMD when possible. For
10,000 floats, separate measurements of a single bound improved from about
5.2–5.3 µs to 4.8 µs. Separate 30-round runs measured
8.9 µs with SIMD versus 10.1 µs for the previous scalar loop and 88.4 µs for
the previous two-pass implementation; NumPy measured 4.2 µs. On the IEEE
binary64 SIMD paths for `clip` and `minimum`/`maximum`, invalid exceptions
from signaling NaNs in the left input are raised after the loop, rather than at
the individual element. Built-in `float`, `int`, and `bool` `clip` bounds are
read directly without temporary arrays. In a separate alternating
25-round measurement with 10,000 floats and Python float bounds, `clip` took
6.18 µs versus 8.56 µs before removing the temporary arrays.

## pytest-benchmark

The benchmark suite compares both libraries for every currently exposed module
function, the array constructor, operators, methods, and selected Python
container operations. These are representative cases, not exhaustive
dtype, shape, layout, or argument coverage. Some constructor benchmarks differ
semantically: nvarray zero-initializes its result while NumPy's `ndarray`
constructor leaves it uninitialized.

On Linux WSL2 aarch64, Python 3.15.2 and NumPy 2.5.5, medians from
pytest-benchmark before and after the contiguous fast path were:

| Workload | Before | After |
|:---------|-------:|------:|
| nvarray contiguous float addition, 300,000 elements | 1.420 ms | 0.091 ms |
| nvarray strided float addition, 150,000 elements | 0.702 ms | 0.702 ms |
| nvarray box SDF, 100,000 points | 10.775 ms | 8.527 ms |
| NumPy contiguous float addition, 300,000 elements | 0.087 ms | 0.077 ms |
| NumPy box SDF, 100,000 points | 3.126 ms | 3.151 ms |

GCC reported vectorizing all nine contiguous arithmetic loops using 16-byte
vectors. Input construction is excluded, and results are checked against NumPy.
Timings are from one run of each build and may vary.
These historical timings predate the current scalar-returning indexing behavior.

For individual Python-level `a[i] *= 3` updates on 10,000 floats initialized to
`1, 2, ..., 10000`, pytest-benchmark measured these medians over 100 rounds:

| Backend | Before scalar fast path | After |
|:--------|-----------------------:|------:|
| NumPy | 1.178 ms | 1.188 ms |
| nvarray | 10.626 ms | 0.662 ms |

Each round starts with a fresh copy; copying is outside the timed section.
The timed loop includes Python iteration and multiplication as well as array
indexing, and NumPy and nvarray return different scalar types.

With the same inputs and methodology, runs compared individual updates with
the whole-array operation `a *= 3`, before and after the direct in-place path:

| Backend | Individual updates after | Whole-array before | Whole-array after |
|:--------|-------------------------:|-------------------:|------------------:|
| NumPy | 1,181.5 µs | 2.4 µs | 2.4 µs |
| nvarray | 668.5 µs | 252.8 µs | 2.2 µs |

Before the direct in-place path, nvarray copied a temporary result back through
the general assignment path. GCC reported vectorizing the new in-place loop
using 16-byte vectors. These timings do not isolate SIMD execution.

For the same inputs and 100-round methodology, separate runs compared
`a *= 3` with `a = a * 3`, which allocates a new array:

| Backend | In-place | Reassigned before scalar fast path | Reassigned after |
|:--------|---------:|-----------------------------------:|-----------------:|
| NumPy | 2.4 µs | 2.8 µs | 2.8 µs |
| nvarray | 2.2 µs | 4.5 µs | 3.2 µs |

### Operator and method benchmarks

The per-operation benchmarks use 10,000 elements, 30 rounds, and two warmups.
Results are checked against NumPy; input construction and, for mutations, a
fresh copy per round are outside the timed section. Binary operators use a
scalar operand, bitwise operations use integers, and `@` is a vector dot
product. Reflected operators put the scalar on the left and use values 1–4.
Methods operate on
float arrays; `astype` converts to integers. Slice assignment uses overlapping
views. These are medians in microseconds from one Linux WSL2 aarch64 run,
before the direct Python-scalar path above.

| Operation | NumPy µs | nvarray µs |
|:----------|---------:|-----------:|
| add | 2.60 | 4.20 |
| subtract | 2.60 | 4.40 |
| multiply | 2.60 | 4.10 |
| divide | 2.70 | 46.60 |
| modulo | 44.25 | 70.50 |
| power | 64.00 | 104.70 |
| less | 2.10 | 56.00 |
| less or equal | 2.00 | 51.90 |
| equal | 2.10 | 51.95 |
| not equal | 2.20 | 51.95 |
| greater | 2.10 | 46.10 |
| greater or equal | 2.00 | 46.20 |
| bitwise and | 2.60 | 44.10 |
| bitwise or | 2.60 | 44.10 |
| negative | 2.30 | 22.95 |
| absolute | 2.25 | 22.40 |
| invert | 2.30 | 42.70 |
| matrix multiply (`@`) | 5.30 | 82.90 |
| reflected add | 2.65 | 4.10 |
| reflected subtract | 2.70 | 4.20 |
| reflected multiply | 2.60 | 4.20 |
| reflected divide | 2.80 | 49.00 |
| reflected modulo | 46.10 | 72.85 |
| reflected power | 63.80 | 99.70 |
| reflected bitwise and | 2.60 | 44.40 |
| reflected bitwise or | 2.60 | 46.60 |
| scalar index read | 0.40 | 0.40 |
| slice read | 0.50 | 1.30 |
| overlapping slice assignment | 3.90 | 4.20 |
| in-place add, scalar | 2.20 | 2.10 |
| in-place add, array | 2.90 | 2.50 |
| in-place subtract, scalar | 2.20 | 2.00 |
| in-place subtract, array | 2.80 | 2.50 |
| in-place multiply, scalar | 2.20 | 2.10 |
| in-place multiply, array | 3.20 | 2.80 |
| in-place divide, scalar | 2.60 | 2.10 |
| in-place divide, array | 2.70 | 5.40 |
| copy | 2.20 | 27.80 |
| astype | 2.50 | 331.90 |
| reshape | 0.50 | 1.30 |
| ravel | 0.40 | 1.40 |
| transpose | 0.40 | 0.60 |
| sum | 2.40 | 25.80 |
| min | 1.90 | 27.40 |
| max | 1.70 | 27.30 |
| all | 2.50 | 24.35 |
| tolist | 72.50 | 4902.01 |
| tobytes | 2.10 | 30.00 |

Before optimization, nvarray's in-place add and subtract took approximately
253–254 µs, array multiply 252 µs, and divide 285–298 µs. Overlapping slice
assignment took 266 µs in the preceding run. Other slow operations above do not
necessarily have the same temporary-and-copy issue.

Additional in-place integer and Boolean benchmarks, from a later run:

| Operation | NumPy µs | nvarray µs |
|:----------|---------:|-----------:|
| integer add, scalar | 2.60 | 2.20 |
| integer add, array | 2.70 | 2.60 |
| integer subtract, scalar | 2.50 | 2.10 |
| integer subtract, array | 2.70 | 2.60 |
| integer multiply, scalar | 3.90 | 3.50 |
| integer multiply, array | 3.80 | 3.70 |
| Boolean add, scalar | 6.20 | 0.75 |
| Boolean add, array | 0.80 | 0.70 |
| Boolean multiply, scalar | 5.90 | 0.70 |
| Boolean multiply, array | 0.80 | 0.70 |

After optimizing assignment but before the direct integer and Boolean paths,
the nvarray timings in this table were approximately 45–49 µs per operation.
The earlier Boolean inputs were all true; the current benchmark alternates
true and false.

After removing temporary Python-scalar arrays from the general operator path,
representative 10,000-element medians were:

| Operation | Layout | NumPy µs | nvarray µs |
|:----------|:-------|---------:|-----------:|
| float multiply | contiguous | 2.70 | 3.00 |
| float multiply | strided | 4.60 | 42.40 |
| float divide | contiguous | 2.70 | 39.40 |
| float divide | strided | 4.65 | 44.50 |
| float less-than | contiguous | 2.00 | 44.05 |
| float less-than | strided | 5.60 | 47.50 |
| integer multiply | contiguous | 4.20 | 44.70 |
| integer multiply | strided | 5.50 | 45.35 |
| integer bitwise or | contiguous | 2.80 | 44.80 |
| integer bitwise or | strided | 5.50 | 45.30 |
| Boolean bitwise or | contiguous | 5.30 | 44.60 |
| Boolean bitwise or | strided | 5.30 | 44.80 |

These are from one run of 30 rounds. Except for contiguous float addition,
subtraction, and multiplication, these cases still use the general arithmetic
loop rather than a dedicated contiguous SIMD fast path.

### Python container operations

These medians are from one run, sorted by percentage difference relative to
NumPy. Iteration consumes 10,000 elements or 10,000 three-element rows into a
zero-length deque; row construction and validation are outside the timing.
Membership scans a 10,000-element float array. Length and iterator creation
use a 10,000-element array; truth testing uses a one-element array. Scalar
write repeatedly assigns the same value to an existing element.

| Operation | NumPy µs | nvarray µs | Difference |
|:----------|---------:|-----------:|-----------:|
| membership, last element | 2.800 | 2.000 | −29% |
| membership, absent | 2.800 | 2.000 | −29% |
| forward iteration, rows | 399.207 | 9,528.948 | +2,287% |
| reverse iteration, rows | 408.106 | 9,304.043 | +2,180% |
| truth | 0.057 | 0.139 | +145% |
| reverse iteration, strided | 210.303 | 284.205 | +35% |
| forward iteration, contiguous | 206.000 | 276.850 | +34% |
| forward iteration, strided | 216.750 | 284.949 | +31% |
| reverse iteration, contiguous | 205.453 | 269.955 | +31% |
| length | 0.057 | 0.058 | +1% |
| iterator creation | 0.071 | 0.071 | +1% |
| scalar write | 0.066 | 0.054 | −18% |

Positive differences mean nvarray is slower. The membership timings use a
vectorized native scan; without the native scan, Python's sequence fallback
constructed an array result for every inspected element and took roughly 3.6 ms.
Other timings are historical and predate the current scalar-returning indexing behavior.
Iteration includes Python iterator and scalar-object overhead, and NumPy and
nvarray yield different scalar types. Very short timings and percentages can
vary significantly between runs.

After an earlier change to scalar indexing, a single run measured
individual updates at 4.380 ms for nvarray versus 1.189 ms for NumPy, and
contiguous iteration at 518 µs versus 211 µs. Membership of a missing element
took 3.193 ms versus 2.900 µs. NumPy yields scalar objects in these workloads,
and these timings reflect the earlier nvarray implementation rather than its
current scalar-returning behavior.
With direct first-axis indexing, separate 30-round measurements of 10,000 rows
improved from 9.45 ms to 0.95 ms forward and 9.43 ms to 0.95 ms reverse;
NumPy measured 0.39 ms and 0.42 ms in the latter run. Rows remain views.

## Benchmark variability and reshape experiment

Two consecutive full reports measured the 1,024-element `maximum` at 1,219 ns
and 419 ns, respectively. Repeated isolated timings on the same inputs measured
377-392 ns for nvarray. The second report measured three-element `expm1` at
461 ns, while seven isolated batches measured 137-140 ns. The cause is
unknown; short supplemental cases use only five batches of 200 calls, and
individual layout cases use 20 single-call rounds. Confirm candidates and
changes with longer repeated measurements rather than relying on one report.

For the contiguous 8 × 12 float64 sqrt fixture, one report showed 500 ns for
both libraries, but 11 alternating batches of 100,000 calls measured medians
of 128 ns for nvarray and 211 ns for NumPy. In this environment, consecutive
clock readings were typically quantized in approximately 100 ns increments,
despite the clock's reported 1 ns resolution. Use longer batches when comparing
operations this short.

Alternating seven 20,000-call batches confirmed missing int64 fast paths:
at 1,024 elements, true division took about 6.39 us versus NumPy's 1.18 us,
operator absolute value 4.50 us versus 0.42 us, and vector matrix multiplication
4.49 us versus 1.36 us. The absolute-value operator uses a generic per-element
loop, while the module function already has a strided native kernel; integer
vector dot also reads each element through generic storage accessors.
Early matching 1D int64 dispatch, contiguous extrema, native int64 dot, and
the existing absolute-value kernel reduced the 1,024-element cases in the same
measurement harness: add/subtract/multiply about 608/608/744 to 441/269/469 ns,
true division 6.39 us to 633 ns, minimum/maximum 873/873 to 275/277 ns,
operator absolute 4.50 us to 254 ns, and vector matmul 4.49 us to 1.04 us.
The division path checks divisors and retains the existing zero/warning and
floating-point-state handling; dot uses unsigned arithmetic for defined wrap.
The compiler's initial integer-add loop remained near 441 ns for 1,024
elements. Explicit eight-element NEON addition reduced it to 222 ns, versus
438 ns for NumPy, without affecting the three-element case.
Special-casing integer exponents zero through three inside the power kernel
slowed 1,024-element repeated small-exponent inputs from 1.31 to 1.58 us,
and also slowed larger exponent controls; it was reverted.
Early matching 1D int64 dispatch to the existing power and remainder kernels
reduced three-element timings to 92 and 89 ns, and 1,024-element timings to
1.21 and 1.11 us, respectively, compared with about 1.31 and 1.23 us previously
at 1,024 elements. Negative-exponent and zero-divisor checks remain in the kernels.
Handling per-element floor divisors of one without hardware division reduced
the 1,024-element unit-rich case from about 1.13 to 0.98 us. Non-unit and
mixed-sign divisor controls did not regress in the same seven-batch comparison.
Applying the same per-element divisor-one shortcut to integer remainder
instead slowed the unit-rich case from about 1.18 to 1.63 us and also slowed
non-unit and mixed-sign controls; the remainder experiment was reverted.
For distinct contiguous float operands, logical AND checks signaling NaNs
while OR's corresponding path does not; the 1,024-element chart fixture
measured about 621 ns for AND, 412 ns for OR, 593 ns for XOR, and 731 ns for
NumPy AND in five longer batches. At 32,768 elements, AND measured about
17.0 us versus NumPy's 15.6 us. Preserve the existing operand-dependent
invalid-flag behavior when considering an ordinary-input fast path.
Screening each eight-element block using the OR of magnitude bits, then
switching permanently to the existing signaling-NaN kernel on a possible
exception, reduced AND to about 403 ns for the 1,024-element chart fixture
and 10.0 us for 32,768 elements. Mixed exceptional inputs remained about
616 ns and 16.8 us, respectively. A separate whole-array prescan was rejected:
late exceptional values required rescanning most of the input and slowed
32,768 elements to about 22 us.

Special-casing the one-dimensional contiguity check in two-dimensional
`reshape` showed no reliable gain in repeated CPU-pinned timings (roughly
143-149 ns both before and after), so it was reverted.

## Shared 1D concatenation experiment

Extracting the same-kind 1D `hstack` validation and copy path into a shared
helper avoided repeated validation in `concatenate`, but on short float arrays
improved `concatenate` only from about 220 ns to 211 ns while slowing `hstack`
from about 145 ns to 183 ns (best of five 100,000-call repeats). The change was
reverted; any future attempt should avoid adding overhead to `hstack`.

## Earlier fast-math experiment

On Linux WSL2 aarch64, Python 3.15.2 and NumPy 2.5.5, the box-distance
benchmark with 100,000 points gave these results:

| Backend | Time |
|:--------|-----:|
| NumPy | 3.15 ms |
| nvarray without fast-math | 10.78 ms |
| nvarray with fast-math | 9.91 ms |
| Python | 52.63 ms |

Each timing is the median of per-process medians of five runs: three processes
per nvarray build, alternated, and six for NumPy and Python. Both nvarray builds
used `-O3 -march=native`. The fast-math build was experimental and is no longer
the default: it produced incorrect NaN and signed-zero results. Input
construction is excluded; finite output values are checked against NumPy. This
is one workload on one machine, not a general performance claim.
Fourteen original upstream 3D primitive evaluators were also compared at 125
points against NumPy; complete mesh generation was not tested with nvarray.

Output-option expansion (2026-12-08)

Keep the existing exact-shape, exact-dtype output kernels as the fast path when
adding casting and expanded output broadcasting. Route only the extra cases
through an independent result followed by a checked destination assignment.
The independent result also protects shifted and reversed input/output aliases.
For sum and mean, perform the dtype mismatch fallback inside the shared option
handler so matching destinations continue using direct accumulation. Generic
new output paths still allocate temporaries and need separate optimization.

Descending argsort must reverse the comparator rather than reverse the final
index vector: reversing indices reverses equal-value groups and loses stability.
A comparator reversal preserves stable ties, including repeated NaNs.

When checking processor exception flags across a Python-visible operation,
disable cyclic GC only for the measured call and restore its prior state.
On this aarch64/CPython environment, clearing all flags and calling gc.collect()
reliably sets FE_INEXACT (16) through elapsed-time accounting. An allocation
inside an otherwise exact kernel can therefore make a full-suite flag check
fail even though isolated kernel checks pass. Keep the full flag assertion;
exclude the unrelated collection from its measurement.

When array() must both copy a native array and change dtype, call astype()
directly on the source. Copying first and then casting allocated and traversed
two full arrays; casting already provides independent writable storage.

Normalize newly supported non-tuple sequence indices once, before gather
fast-path dispatch. Passing range or memoryview through the general advanced
index descriptor walker measured 12x and 49x slower than NumPy on 512 rows.
Converting the index to a native array first lets the existing row-gather
kernel validate and copy rows in C. Compatible int64/Boolean memoryviews can
share their index buffer through asarray; narrower formats still convert,
and empty sequences retain NumPy's integer-index convention.

After the gather-dispatch change, the 512-row range case measured 7.94 µs
against NumPy's 18.09 µs; the memoryview case measured 3.915 µs against
4.630 µs. The previous native times were 205.27 and 216.53 µs respectively.
Small memoryview inputs still pay metadata overhead and remain a follow-up.

Performance pass, 2026-12-09: NaN-aware unique should use the existing native
stable index sort and typed grouping loops. The sort comparator already orders
NaNs after numbers and compares later columns for row sorting. Scalar groups
can explicitly merge adjacent NaNs when equal_nan=True, while row comparisons
must keep NaN-containing rows distinct. Python tuple/dictionary bookkeeping is
unnecessary for these cases. Flattened inputs can reshape only the inverse map;
axis-0 inputs can reuse the matrix implementation through a logical row view.

For fmax/fmin/copysign, iterate broadcast rows with native typed pointers for
all operations, rather than computing a multidimensional broadcast offset for
every element. Matching contiguous outputs can be the actual kernel destination;
keep independent temporaries for hazardous overlaps and conversion fallbacks.

Integer scalar shift outputs can flatten contiguous inputs of any supported
rank and reuse the existing contiguous shift kernel. The generic scalar-output
walker was paying multidimensional offset and scalar get/set overhead for every
value. Validate the destination shape/dtype first and retain a temporary only
for hazardous aliases; reflected shifts can use the same kernel's reverse flag.

NaN dispatch checks must also stay native for strided inputs. A Python
any(math.isnan(array._get(...))) scan dominated otherwise native unique-with-
inverse benchmarks on reversed vectors. Scan one-dimensional strided pointers
in C, and use the existing C linear-offset helper for higher ranks; contiguous
arrays can keep the existing vectorized NaN check.

Contiguous unary outputs should traverse the entire logical buffer in one
kernel call, rather than invoking a three-element row kernel hundreds of times.
The row version removed Python conversions but still left measurable call and
coordinate overhead on (N,3) inputs. Keep row traversal for strided inputs.

For short floating vecdot cores (up to four components), a fused typed kernel
can avoid both the product array and separate reduction, including axes and
keepdims variants. Preflight magnitudes by inspecting bits and retain the
existing path for nonfinite/extreme values. A volatile intermediate product
preserves multiplication rounding before summation, avoiding unintended FMA
changes. Match contiguous output destinations directly when overlap is safe.

Broadcast row kernels still pay unnecessary row setup for contiguous arrays
paired with a scalar. Flatten that case into a single typed traversal and
specialize the operation outside the loop (especially copysign, whose loop
becomes bitwise sign selection). Retain the general row kernel for genuine
multidimensional broadcasting.

Unique values/counts do not need a sorted index permutation when neither first
indices nor inverse indices is requested. Partition out NaNs, sort only the
finite native values, and append NaNs according to equal_nan. Preserve the
first signed zero and original NaN payload order. This avoids sorting hundreds
of distinct NaN indices just to produce count-one entries.

Short-axis stable sorting should avoid allocating std::vector and temporary
stable-sort storage for every row. A native insertion sort of the output index
buffer handles up to 16 elements without heap allocation, preserving tie order
and the existing NaN comparator in both ascending and descending modes.

Output dtype validation must not materialize scalar operands just to infer a
kind. Use native operand-kind tags for bool/int/float promotion instead of
result_type(), which converts Python scalars into temporary one-element arrays.
This is especially costly relative to tiny output kernels.

A matching contiguous float-array/scalar fmax/fmin/copysign output can bypass
scalar-array construction entirely: extract the Python float once, validate
shape/dtype/writability/overlap, and run the typed traversal into the supplied
destination. Other layouts, casts, and overlaps retain the general path.

Large scalar fmax/fmin loops retain NaN/zero policies that inhibit automatic
vectorization. For a finite scalar, process NaN-free eight-value NEON
blocks with maximumNumber/minimumNumber. Inspect NaN bits before any floating
operation and stop before the first exceptional block; the original scalar
kernel handles the remainder, retaining signaling-NaN and signed-zero behavior.
Non-ARM targets and exceptional scalar bounds keep the portable kernel.

For two-dimensional short-axis sorting, compute row bases directly and call a
small noexcept insertion-sort helper. This avoids general coordinate division,
C++ allocation-capable call boundaries, and per-value storage dispatch for the
common (N,3) case. Keep the general axis implementation for other layouts.

ARM maximumNumber/minimumNumber use the same signed-zero rules as these
scalar extrema kernels, so zero bounds can use that NEON path as well.

Membership in integer/Boolean arrays does not need a temporary comparison
array. Decode exact Python integer/Boolean queries once, reject out-of-range
integers, and scan native storage directly. Keep the existing generic comparison
path for mixed floating and custom-object semantics.

A row index followed by a full column slice can use the existing row-gather
kernel after normalizing its integer sequence. Preserve the general advanced
index machinery for masks, multidimensional indices, and other slices.

Pickle can serialize logical native bytes with explicit byte order instead of
creating a Python scalar list. Restore into one writable native allocation;
byte-swap wide values when reading the opposite byte order and normalize Boolean
bytes. Keep the old value-based reconstructor so earlier pickles remain readable.


Performance pass measured on aarch64 (2026-12-09):

| Case | Previous native ns | Current native ns | Improvement |
| --- | ---: | ---: | ---: |
| Arguments: unique equal nan (512 elements) | 330,515.2 | 2,730.0 | 121.1× |
| Output reuse: fmax (512 × 3, float64) | 30,380.0 | 470.0 | 64.6× |
| Arguments: sort descending (512 × 3, float64) | 26,535.0 | 4,370.0 | 6.1× |
| Array protocol: contains (1,024 int64 elements) | 4,590.2 | 208.5 | 22.0× |
| Array protocol: pickle (1,024 int64 elements) | 14,989.0 | 2,380.7 | 6.3× |

Full benchmark: 4,018 measurements, 2,009 NumPy comparisons; 1,874 native wins, median 1.86× faster. The complete suite passed 9,888 tests. Remaining small vecdot and generic output paths are tracked in TODO.md. Timings vary between runs; per-case results are more informative than small aggregate changes.

For unary output reuse, retain the existing libm implementation and feed it a
validated destination rather than recursively computing an allocating result.
Keep its vector fallback and floating exception handling intact; always use the
logical element count and destination offset, since the output can be a slice
of a larger allocation. Predicate and scalar logical kernels can share this
approach. Restrict the direct path to safe contiguous matching outputs and keep
conversion, expansion, and hazardous overlaps on the existing fallback.

Small last-axis reductions (notably CAD arrays with three components) should
traverse rows using native pointers rather than repeatedly deriving coordinates
from linear indices. Fuse short variance/std row work into stack scratch space
and preserve separate difference/product rounding. Shared row kernels can handle
sum/mean, arg extrema, NaN extrema, and NaN sums while leaving empty axes,
conversions, unusual layouts, and long summations on the established paths.

Stacking matching native arrays can copy blocks directly into the inserted axis
of the final destination. Iterate over inputs outside the native block loop,
validate shape/dtype/overlap first, and normalize Boolean values. This avoids
creating reshaped views, recursive calls, casts that do nothing, and a second
result allocation. Matching result-to-output copies can also bypass generic
assignment when the result and output are disjoint.

Logical two-dimensional Fortran byte serialization can write column order into
the byte buffer directly; no transposed array object or recursive call is
needed. Likewise, difference slices are known basic views: construct their
shape/offset directly rather than invoking the general indexing machinery.
Collapse reversed contiguous float-to-int casts into one native traversal.

Keep axis normalization in Cython when internal callers need it repeatedly.
Fast-path native integer axes, validate range before narrowing, and use a small
bit mask for duplicate axes. Preserve operator.index for custom index objects.
Last-axis cumulative and explicit-dtype accumulation similarly benefit from
native row loops after the established dtype conversion.

Direct libm output must be disjoint from input when vector error handling can
restart evaluation. Matching in-place layout alone is insufficient: a vector
pass may overwrite values that the scalar error fallback needs to reread.
Use the allocating path for overlapping libm outputs.

A generic native block copier can still regress short-axis stacking if it
converts each scalar's linear index into coordinates. Preserve the specialized
vector-column kernel, and use direct row/column strides for strided matrix
inputs. Difference kernels have the same opportunity: successive last-axis
subtractions can traverse typed rows without general broadcasting setup.

For matching native binary outputs, avoid repeated shape/dtype/writability
validation across a Python wrapper and the generic dispatcher. Route validated
arrays into the existing broadcast kernels. For float-array/Python-float
operations, keep the scalar on the C stack and process a contiguous traversal
instead of creating a scalar array and calling a short row kernel repeatedly.
Retain the operation's floating exception handling and integer edge checks.

Track the actual 1.2× target per benchmark, rather than counting only wins.
The full benchmark now also writes AI Files/BENCHMARK_TARGETS.md, with parity for
byte/list export and the 1.05× allowance only for named tiny constructors.

Copy-forcing reshape need not recurse through another Python method call or
create a second array header after copying. Reuse the new array's header for
the validated shape. Array(copy=False) can return a matching native input
without calling asarray again. A native __len__ slot can return its cached C
dimension directly, avoiding conversion from the Python shape tuple.

Short matrix multiplication outputs can use the existing typed row kernels in
the supplied disjoint destination. A three-component matrix-vector product
should keep the three right-hand coefficients outside the row loop.

Integer vector repr need not create a Python integer list and then format every
boxed value. Format native int64 values into one ASCII buffer, using digit pairs
and unsigned magnitude arithmetic for INT64_MIN. Preserve the full original
representation, including strided input and dtype suffix. This keeps the
existing untruncated behavior while removing the main formatting overhead.

A memoryview index need not be wrapped in another array/storage object for
row gathering. For a one-dimensional native int64 buffer, inspect its retained
Py_buffer, validate every index with memcpy (including unaligned or reversed
buffers), and gather rows directly. Keep Boolean masks, other formats, and
indirect buffers on the existing indexing path. Avoid generator frames in the
internal advanced-index detection predicate.

A dynamic-width memcpy in a scalar interleaving loop can remain an external
call per element. An explicit eight-byte copy lets the compiler inline a load
and store. Mixed-dtype concatenation should also convert directly into final
storage, rather than fall back to generic element assignments.

Native allocations owned by different storage objects cannot overlap. Apply
that existing invariant before computing strided address spans; keep full span
checks for shared storage and external buffers. This reduces repeated alias
validation overhead without weakening checks for buffer-backed views.

On ARM, numeric predicates can classify IEEE bits without any floating-point
comparison and narrow eight 64-bit masks to eight Boolean bytes with NEON.
This preserves signaling-NaN exception state and avoids scalar byte stores.
Select the operation outside the vector loop and retain scalar tails and the
portable fallback.

Unsafe float-array/scalar addition to integer output can fuse arithmetic and
conversion for a preflighted finite range. Values/scalars bounded by 1e15 cannot
produce an invalid int64 conversion or arithmetic overflow; exceptional or
larger inputs retain the existing calculation/cast warning path. This avoids
an intermediate array without reinterpreting destination storage as another
dtype.

Internal kernels repeatedly recomputed array sizes from Python shape tuples,
including overflow divisions for dimensions already validated on construction.
Use cached native dimensions for existing arrays. Keep checked _shape_size for
new/untrusted shapes. This removes tuple iteration, integer unboxing, and
redundant overflow checks from hot validation and short kernels without adding
another cached field to keep in sync.

Sparse meshgrid inputs are already contiguous vectors after normalization.
Reuse those vectors and create the final shaped view or independent copy
without an intermediate ravel header and reshape call. Preserve copying for
strided inputs and the existing singleton strides and writability behavior.

The guarded ordinary-matrix Jacobi path normalizes every correlation term by
the same two norms. Precompute their reciprocals once per column pair, keeping
the compensated summation and all existing magnitude/conditioning fallbacks.
The magnitude guards bound reciprocals well within the normal double range.
Validate randomized spectra and ill-conditioned fallback cases because the
rounding of reciprocal multiplication differs slightly from division.

Integer true division has a floating result even when both inputs use int64
storage. A native broadcast row kernel can convert operands to double at the
load and divide into the final floating destination, with the surrounding
floating exception handling retained. This avoids routing the case through
integer-operation dispatch and per-element generic reads.

Shape and stride tuples describe immutable layout metadata and may be shared.
Reuse constant tuples for common one-dimensional sizes 0–3 and matrix column
counts 1–3. Fill rank-three/four cached dimensions and strides directly using
checked native products, avoiding a temporary stride list and a second layout
scan. Keep overflow checks for each representable stride, even for empty arrays.

Stack dtype conversions can use the same native cast-to-final-storage helper
as concatenation. Validate all inputs and conversions before writing and retain
float-to-integer invalid-cast flag handling; unsupported strided conversions
continue through the established fallback.

When an API needs one axis, return the normalized native integer directly.
Creating an axes tuple and immediately indexing its first item adds allocation,
integer boxing, and repeated operator.index calls. Retain tuple normalization
for APIs that actually accept several axes.

Route matching real unary outputs through the existing direct kernels before
running the broader output fallback/validation chain. Keep full fallbacks for
casts, expanded outputs, scalar inputs, and aliases. Matching built-in dtype
astype(copy=False) can return immediately before dtype decoding and size work.

A broad new output fast path must retain established specializations. Reuse
the existing repeated-integer divisor/exponent kernels for large row-broadcast
outputs rather than running a hardware divide per element. Keep the simple
row path for small or non-repeated operands.

Three-component row argmin/argmax can deinterleave pairs of rows with NEON and
track the first winning index per lane. Inspect NaN bits before comparisons;
stop before exceptional rows and use the existing scalar kernel for the rest.
This preserves NaN-first and tie behavior while reducing repeated row setup.

A scalar argument can use the existing screened vector atan2 implementation
without allocating a full broadcast operand. Fill a fixed-size C stack block
with the scalar and process array blocks through the established vector helper.
Stop at the first unsupported block and evaluate the remainder with libc. This
retains the vector helper's platform, rounding-mode, magnitude, and exceptional
value guards without changing its interface or other callers.

The installed ARM libmvec exports vector atan2 but no `_ZGVnN2vv_pow` symbol
(verified with nm). A proposed guarded vector power path therefore cannot
improve this system and was removed. Keep libc power and record the remaining
power throughput misses rather than add dispatch for an unavailable backend.


The generic binary result was still zero-filled before kernels overwrote every
element. Allocate it uninitialized after confirming every path writes the full
result. For matching contiguous integer arrays, use plain native pointer loops
with unsigned arithmetic for defined modular overflow; avoid dynamic row strides
and broadcast setup. This also avoids zeroing an entire result allocation before
an integer add/subtract/multiply.

Cython's default binding creates Python-style method objects. Selected hot
conversion functions and array methods can instead use binding=False with
Clinic-format embedded signatures: CPython supplies builtin dispatch while
inspect.signature and the succinct __doc__ opening remain intact. Isolated
measurements showed roughly 5 ns less function-call overhead and 18 ns less
methodcaller overhead. Only use this for signatures with literal defaults;
Clinic metadata containing a type-valued default such as dtype=float is not
parseable by inspect.signature. Verify pdoc and every affected signature.

For reshape strides, reuse the already-boxed Python dimension from the shape
rather than converting the cached C integer back to a new Python integer.
Reuse the common (1,1), (2,1), and (3,1) stride tuples as immutable metadata.

The stable Jacobi rotation formula bounds abs(tangent) by one, so its cosine
normalizer does not need general-range hypot(1,tangent). Use sqrt(1+t*t) for
this guarded bounded case. Below 2**-26, hypot rounds to one in the required
nearest rounding mode; return that cosine directly to avoid underflow in t*t.
Keep the existing conditioning/magnitude fallback and randomized-spectrum tests.

For shape-matched strided two-dimensional float arithmetic, broadcast metadata
is unnecessary. Traverse typed row pointers directly with each source's row
and column strides, keeping operation selection outside the loops and retaining
the existing floating exception boundary. This removes broadcast iterator setup
and per-row kernel calls, including for transposed/strided inputs.

Array iteration can initialize its private iterator in a typed C factory rather
than calling the extension class's Python constructor. Cache iterator headers
with a bounded freelist and reuse empty child-layout tuples for vectors. Keep
parent layout references and the existing change detection, exhaustion, and
length-hint behavior. A builtin private length-hint descriptor also avoids
binding overhead when list(reversed(array)) preallocates its result.

Array.prod with no dtype/output options can call the same native reduction as
its module-level default directly, as Array.sum already does. Avoid a second
Python wrapper and keyword forwarding on the default method path; keep all
explicit dtype/output handling in the established module function.

Forward scalar shifts lacked an explicit NEON path even though reflected and
array-count shifts already had one. Duplicate the validated count into a vector
and shift eight contiguous values per block; preserve zero/sign-fill policies
for negative or oversized counts, including INT64_MIN, without negating an
invalid count. Keep scalar tails, strided inputs, and non-ARM fallbacks.

The sin/cos vector guard rejected ordinary finite magnitudes between one and
two, including much of the existing sin(out) fixture. Extend that screened
ordinary range to two while retaining FPCR, NaN/infinity, tiny-value, signed-zero,
and portable fallbacks. This deliberately expands the documented vector path:
normal results can differ slightly from the old scalar fallback. Compare broad
finite samples and verify exceptional and non-default rounding-mode behavior.

Reversed contiguous mask assignment can use `offset - logical_index` rather
than divide/modulo layout traversal. Recognize this layout once before the
loop; retain general strides and existing overlap copies for all other cases.
This also lets scalar fills use the dtype-specific flat loop rather than
branching on dtype inside the two-dimensional loop.

Flatten's independent contiguous copy can reuse its own header: replace its
shape/strides directly for rank > 1 rather than call ravel and create a second
view header. Rank-one copies already have the required layout. Exact native
copy=False conversion also returns directly before general copy validation,
without bypassing validation for other values, dtype conversions, or flags.

After complete axis normalization/validation, a rank-one transpose can reuse
its layout tuples and a rank-two transpose has only identity/reversal choices.
Return the existing typed view/T paths rather than build two Python lists and
two tuples for those common cases. Keep full validation before specialization.

For rank-two layout reversal, build two fixed tuples directly instead of
constructing reversed iterators. The explicit-axes function must construct
its view directly: delegating to an overridable T property would change
subclass behavior. The no-axes function retains that existing delegation.

Three unchanged-build full runs exposed a reversed int64 matrix product
regression. Its column-accumulating kernel accepts only +1/-1 column strides;
specialize those two inner loops to literal +j/-j addressing instead of a
dynamic multiply. This exposes consecutive loads independently of inlining.
Contiguous integer unary loops likewise use explicit NEON negation, absolute
value, and inversion blocks, keeping modular INT64_MIN behavior, safe alias
handling, scalar tails, and the portable kernel. Recheck whole-suite timings
after recompilation; compiler layout can change auto-vectorized performance.

Float absolute-value and negation outputs were still just below target.
Use explicit NEON integer AND/XOR on IEEE sign bits for contiguous blocks;
this preserves signed zeros and NaN payloads without performing floating
arithmetic. Reuse the same helper in allocated absolute-value results and
keep scalar tails/strided fallbacks. Existing bit/flag tests plus explicit
payload and offset/in-place checks protect this optimization.

Matching-dtype matrix concatenate outputs need no per-row dtype dispatcher.
After all existing shape/casting/writability/overlap validation, reuse the
native allocated-result copy kernel with the supplied destination. Its target
pointer must include the destination offset. Mixed dtypes retain cast loops;
Boolean inputs retain normalization, and hazardous overlaps retain temporaries.

Final ARM performance validation (2026-12-09)
-------------------------------------------

The final unchanged extension/benchmark build was measured in three full runs.
Each contains 4,018 measurements and 2,009 NumPy comparisons. Individual target
counts were 1,980, 1,990, and 1,984; per-backend medians meet 1,987/2,009 targets.
The latest raw report wins 2,003 comparisons with a 2.11x overall median and
3.10x arithmetic mean. This is not a claim that all individual targets pass.
All 11,283 tests pass; the 1,757-row public inventory matches; pdoc HTML was
regenerated. Useful techniques and failed experiments are recorded above.

The 22 repeat-median misses remain in AI Files/BENCHMARK_TARGET_REPEATS.md:
- No-op conversion/copy=False returns, len, and small iterator/view operations
  approach Python call, allocation, or array-header overhead. In particular,
  len already returns the cached native dimension through the sequence slot;
  both libraries still pay the builtin call and returned-integer costs.
- Zero-filled allocation remains near NumPy; further work needs allocator or
  storage-lifetime changes, rather than skipping required initialization.
- Large sqrt already uses hardware/vector sqrt. Earlier screening, unrolling,
  and reciprocal-sqrt experiments failed performance or exactness checks; keep
  the established flags, rounding, and numerical behavior.
- General power remains on libc pow. This ARM libmvec has no vector pow symbol;
  a meaningful next step requires a tested numerical backend or a new kernel.
- Partial divmod outputs still pay pair validation and allocation for the None
  entry. The isfinite and bitwise-xor output misses are close to 1.2x, but did
  not clear it in the repeat medians. These remain unresolved, not exceptions.

Do not weaken thresholds, change operands, or pick a fast run to erase misses.
Submicrosecond cases vary even across unchanged-build full runs. Preserve the
latest raw chart and the median target report as distinct measurements.

### Focused 48 × 64 square-root measurements

The finite-domain benchmark allocates its result and reverses both axes in
the reversed case. Both float64 layouts use the ARM vector square-root kernel.
In a focused run, nvarray took 1.131 µs contiguous and 1.245 µs reversed,
versus 1.244 µs and 1.437 µs for NumPy. The 1.10× and 1.15× speedups still
missed the 1.2× target. Reusing a contiguous output saved about 0.1 µs for
both libraries in a separate timing, so allocation alone does not explain
their small difference.

Reusing a contiguous output with a fully reversed input is a separate case.
In the same timing it took about 17.4 µs in nvarray versus 1.4 µs in NumPy.
The nvarray output path falls back to per-element offset calculation and
scalar square root. A path for disjoint, fully reversed float64 inputs and
contiguous outputs could reuse the existing vector kernel. Any implementation
must preserve the existing behavior for aliases and exceptional values.

### Reusing layout checks in output calls

When either divmod operand is scalar or both operand shapes match, reuse
the known result shape and avoid rebuilding a broadcast tuple. Allocate the
fallback output list only when the direct path does not apply. The existing
output validation, alias handling, and numeric kernel still run.

Predicate calls with a validated direct output already know the input is
a native contiguous array. Pass that guarantee into the shared predicate
kernel instead of converting the input and testing layout again.

Square root with fully reversed float64 input and a contiguous, disjoint
output can use the same stride-minus-one vector loop as allocating square
root. Check for overlap by address, including independent views of an
external buffer, before writing directly.

Use the existing array shape directly when broadcasting with a scalar. This
removes a list allocation and per-axis checks from scalar output operations,
including integer bitwise calls. For squeeze with a single leading singleton
on a rank-three array, slice the existing shape and stride tuples and create
the view directly. This retains offsets and reversed or strided layouts.

With the previous and rebuilt extensions timed in separate processes,
13 alternating batches of 12,000 calls measured reversed square root with
a reusable output at 17.76 → 1.23 µs, 8 × 3 partial-output divmod at
0.659 → 0.532 µs, 512 × 3 integer bitwise outputs at 0.542–0.543 →
0.416–0.443 µs, and leading-singleton squeeze at 0.192 → 0.104 µs.
Large isfinite output improved from 0.265 to 0.244 µs, but its comparison
ratio remained sensitive to the timing harness.

The same repeated measurements put allocating 48 × 64 square root at
1.11–1.14× NumPy, large float power at 1.12–1.17×, and three-element
list(reversed(array)) at 1.14×. The 512 × 3 partial-output divmod case
was 1.19× after the change and remains dominated by per-element floating
remainder and quotient work. Repeated timings cleared 1.2× for the small
log1p, transpose, astype(copy=False), negative-stride assignment, divide,
sign output and 8 × 8 singular-value norm cases. Those ratios can cross
the threshold between full runs. The reversed row sum measured 1.19×
and retains sequential float accumulation for that stride.

# Handoff 'phrase'

Read DEVELOPMENT_ISSUES.md and the machine's `benchmarks/CURRENT_BENCHMARK_<arch>_<platform>.md` before optimizing. Establish an Intel baseline; ARM timings may not apply.

# Development issues and notes

The package version is defined once as `nvarray.__version__`; setuptools
reads it from there for distribution metadata.

## Optimization targets

- Most benchmarks should be at least 1.2× faster than NumPy.
- On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and
  floating-point power operations should be at least 1.25× faster than NumPy.
- For known allocation-heavy exceptions, mainly calls that create empty or
  small arrays, allow up to 5% more time than NumPy.
- Aim for parity on `tobytes` and the `tolist*` family.

### Grouped triage below 2.0× NumPy

Use `python 'AI Files/tools/benchmark_targets.py' --triage` to group the
current chart by operation and layout. The initial Fluffy native chart
had 603 comparisons below 2.0×. The ignore list covered 122, leaving 481,
including 89 column-major, 82 broadcast, and 48 reversed-row elementwise
comparisons. Published benchmark targets are reported separately.

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), read aligned, native-endian
NumPy int64 repeat counts from their buffer and use stack storage for up
to 64 counts. The 8 × 12 variable Boolean repeat dropped from 1.18 to
0.40 µs in paired runs, and the 64 × 48 case from 6.75 to 3.22 µs.
Use the ordinary indexing path for other NumPy count formats.

For equal-stride two-dimensional numeric assignments on the same storage,
walk from the high end when the destination is above the source and from
the low end otherwise. The 128 × 31 stepped overlap dropped from 3.15 to
1.51 µs, and the 8 × 31 case from 0.41 to 0.27 µs. For row-major
`isfinite` output from dense column-major input, check the input in
physical order and fill the output if all entries are finite. The 128 × 256
case took 5.05 µs in the focused trial, versus 15.04 µs in the native
baseline and 24.88 µs for NumPy in the trial.

An alternate broadcast iterator and output-layout check showed a median
speedup of 1.001× over 24 paired probes, so they were reverted. Measure
broadcast output and reversed-row selection/elementwise fixtures in
batches of 128 calls. The previous single-call samples were quantized
in 100 ns increments on Fluffy.

The refreshed native chart has 371 cases to triage. With batched timing,
the broadcast group moved from 82 to 10 cases and the reversed-row group
from 48 to 6. The column-major group still has 89. Both Boolean repeat
cases, the 128 × 31 stepped overlap and the 128 × 256 row-major
`isfinite` case crossed 2.0×, reaching 2.56×, 2.40×, 2.24× and
4.89× NumPy in the full native run.
The common chart has 657 cases to triage. The same four cases reached
2.43×, 2.32×, 2.18× and 4.94×, respectively.

### Scalar libm audit

Skip scalar-default transcendental rows when choosing which benchmark
misses to optimize. This covers `sin`, `cos`, `tan`, `arcsin`, `arccos`,
`arctan`, `arctan2`, `sinh`, `arcsinh`, `exp`, `expm1`, `log`, `log1p`,
`log2`, `log10`, and floating-point `power` (including `pow`). Keep timing
them and reporting them against their targets.

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), two interleaved runs on
1,536 distinct packed float64 values with a preallocated output put all
16 scalar-default operations within 6% of direct scalar libm loops. The
scalar output matched the corresponding libm loop bit for bit across the
packed, allocating, and small fixtures. With vector math enabled, 11 of
the 16 packed output-reuse cases met the 2.0× target, and all 16 had
some differing output bits.

## Python list audit of vectorized paths

The audit covered list literals, comprehensions, constructors, append and
extend calls, sorted results, and CPython list APIs throughout the production
sources. Arithmetic, comparison, predicate, and transcendental inner loops
already use typed storage. The work below removes lists that held numeric
data or kernel setup metadata.

| Path | Previous list use | Replacement |
| --- | --- | --- |
| Output validation in `_operator_kernels.pxi` | Sorted stride pairs for uncommon layouts | Fixed-size native stride arrays and native sorting of offsets when the stride proof is inconclusive |
| Indexing and assignment in `_indexing_kernels.pxi` and `_array.pxi` | Boolean-mask coordinates and boxed cross-dtype assignment values | Native nonzero coordinates and direct access to typed source storage, with a typed snapshot for aliases |
| Norms in `_determinant.pxi` | Boxed vector values, nested matrix rows, and Jacobi rotation columns | Direct typed reads and a typed matrix workspace, with the existing compensated scalar reductions |
| Shape and stride setup in `_platform.pxi`, `_array.pxi`, `_shape.pxi`, and `_conversion.pxi` | Rank, stride, axis, shift, and split-index lists | Fixed-size native arrays, native storage for split indices, and direct construction of required shape tuples |
| Kernel setup in `_reductions.pxi`, `_vector.pxi`, `_creation.pxi`, `_assembly.pxi`, and `_search.pxi` | Reduction, dot, linspace, concatenation, stack, and index result dimensions | Native counters and final shape tuples |
| Repetition and result assembly in `_shape.pxi` and `_binary_math.pxi` | Per-element selector lists and a two-output list | Shared typed repeat walker and a direct two-output tuple |

The remaining lists manage Python input objects, index syntax, array handles,
formatted strings, and public list results. The two public array export
methods have no internal callers. Float-to-integer assignment still uses the
checked Python scalar conversion so it raises the same exceptions on
nonfinite or overflowing values.

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), nine interleaved
rounds produced the following medians. Assignment cases used a 64 × 48 × 8
array, and mixed Boolean indexing used a 64 × 48 mask. The singular norm
used a 24 × 18 matrix.

| Case | Previous (µs) | Updated (µs) | NumPy (µs) |
| --- | ---: | ---: | ---: |
| Mixed Boolean indexing | 92.35 | 12.26 | 15.18 |
| Multidimensional Boolean repeat | 31.22 | 15.80 | 7.17 |
| Strided mixed-dtype slice assignment | 1308.46 | 188.46 | 12.76 |
| Mixed-dtype scatter | 1628.03 | 291.52 | 6.10 |
| Vector norm with order 2.5 | 2267.86 | 1710.02 | 18.48 |
| General singular norm | 6529.17 | 3328.16 | 24.81 |

The first typed singular-norm trial contracted multiply-add expressions
and replaced the scalar squared ratios with multiplication. Both can
change low bits. Keeping the original power operation and separate rounding
for the rotation matched all 1,008 differential records across four
rounding modes. Matrix norms still evaluate the remaining line sums after
a NaN so exceptions from those sums stay observable in the floating-point
status. Another 548 layout checks covered views, axes, repeat, split, and
assignment.

### Mixed-dtype assignment and general norms

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), select the conversion once
for each unit-stride int64-to-float64 span. The portable implementation
screens for the exact integer range before using hardware conversion, and
retains ties-to-even software conversion for wider values. First-axis
row scatter validates and snapshots all destinations before converting
whole rows, including repeated indices and shared buffers. In focused
repeats, slice assignment changed from 192.87 to 12.69 µs and row scatter
from 291.83 to 8.44 µs. NumPy took 11.89 and 5.93 µs in the portable run.

For bounded finite inputs, use the scalar power provider with a compensated
sum in the general vector norm. Keep the existing dispatch for exceptional
values and when vector math is selected. Cache singular column norms until
their columns rotate. The portable trial took order-2.5 vector norm from
1709.50 to 142.16 µs and the 24 × 18 nuclear norm from 3323.77 to 2907.35 µs.

On ARM NEON with nearest rounding and the inexact trap masked, convert
each assignment span in a single pass and restore the incoming FPSR.
The same slice and scatter calls took 10.89 and 4.77 µs, compared with
12.02 and 5.97 µs for NumPy. The directed-rounding fallback remains exact
for large integers on every architecture. Native NaN screening brought
the order-2.5 norm down to 33.91 µs. Keeping the singular correlation's
rounding residuals in native scratch took the nuclear norm to 2188.12 µs.
NumPy took 17.28 and 25.06 µs for those norm fixtures.
The unchanged-build repeat put slice assignment at 11.47 µs versus
12.66 µs for NumPy and row scatter at 5.03 versus 6.39 µs.

For sufficiently many int64 searches, confirm an ascending, uniform grid
before computing insertion positions from its first value and spacing.
Use unsigned differences across the signed range and retain the normal
search on irregular or unsorted input. Strided integer search on 4,096
values with 1,024 queries fell from 12.68 to 3.08 µs (NumPy 10.83 µs).
All 1,048 differential records for norms and assignment matched the
prior build across four rounding modes.
The full native suite passed 12,242 tests with 65 skips. Its NaN flag probe
now disables automatic collection during the measurement, following the
existing isolation used by other floating-point tests. The chart includes
the assignment and norm fixtures and meets 2,165 of 2,287 targets.

### Native singular norms and Boolean repeat spans

For bounded float64 power norms over one axis of a 2D array, select the
exponent once and walk the vector origins directly. Screen magnitudes in
64-element blocks. For packed rows with masked traps, group four scalar
`pow` calls and feed their results into the compensated sum in input
order. This uses the same scalar provider in both builds. On Fluffy
(Linux ARM64, GCC 13.3, NumPy 2.5.5), the 32 × 64 order-2.5 case fell from
20.33 to 14.65 µs (NumPy 17.02 µs in the final focused run). The 4 × 8
case fell from 0.98 to 0.52 µs (NumPy 2.72 µs).

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the 24 × 18 nuclear norm
ran in 801.88 µs versus 23.22 µs for NumPy in nine paired repeats. It
exceeded the 16 × 16 workspace limit of the ordinary Jacobi kernel. A
portable 32 × 32 workspace with cached squared column norms and a
four-accumulator dot product cut it to 76.43 µs in the first build. The
8 × 6 case fell from 4.35 to 2.78 µs. A separate 32 × 64 order-2.5 test
took 31.88 µs versus 16.78 µs for NumPy. A direct compensated C loop
using scalar libm `pow` took 15.73 µs on the same input.

For well-conditioned bounded matrices with more than eight singular
values, form the Gram matrix, reduce it to tridiagonal form with
Householder reflectors and compute its eigenvalues by implicit QL.
Reject the result when the smallest eigenvalue is at most 1e-4 of the
largest, since forming the Gram matrix squares the condition number.
Keep the direct Jacobi kernels for the rejected and extreme cases.
The integrated trial measured 9.65 µs versus 24.71 µs for NumPy at 24 × 18.
For bounded float64 vector norms, check the magnitude through the buffer
and call a typed compensated scalar power loop. This keeps the per-element
work out of the generator's scope and retains the same operation order.
Order 2.5 took 19.73 µs at 32 × 64 (NumPy 17.73 µs) and 0.90 µs at 4 × 8
(NumPy 2.86 µs).

The native full run measured 9.68 µs for the 24 × 18 nuclear norm
(NumPy 23.51 µs) and 18.68 µs for the 32 × 64 order-2.5 norm
(NumPy 16.86 µs). The common run measured 9.08 µs (NumPy 22.46 µs)
and 18.65 µs (NumPy 16.76 µs), respectively. The large order-2.5 case
is the remaining norm target miss in both runs.

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the 24 × 18 nuclear norm
took 2162.66 µs, with NumPy at 24.61 µs. The Jacobi fallback still boxed
each column for repeated calls to Python hypot. Use power-of-two scaling,
separate product and sum residuals, and a square-root correction on bounded
vectors under nearest rounding. Keep the existing routine for wider
magnitudes and other rounding modes. The first portable trial reached
766.76 µs, with all 1,392 differential records matching the prior build.
The numerical sequence follows [CPython's compensated hypot](https://github.com/python/cpython/blob/v3.15.2/Modules/mathmodule.c).

For Boolean repetition along the innermost axis, fill each run in a typed
span and normalize truth bytes as they are read. The first portable
version took the reversed 64 × 48 variable-count fixture from 17.83 to
7.23 µs (NumPy 7.04 µs). Rechecking the earlier 512 × 3 log1p output reuse
row in eleven interleaved rounds gave 7.64 µs for nvarray and 7.83 µs for
NumPy.

Reuse each normalized column until a rotation changes it. Alternating
unchanged-build measurements at 24 × 18 gave 848–875 µs for the first
native trial and 792–814 µs with cached normalization and direct exponent
extraction. At 48 × 32 the range fell from 5456–5516 to 5110–5119 µs.

For short Boolean output rows with at least four input rows, build source
offsets once from the counts and reuse them on every row. The focused
64 × 48 case fell further to 6.48 µs (NumPy 7.05 µs). The native chart's
larger case reached 1.10× NumPy, and its 8 × 12 case stayed below parity.

All 1,392 result, warning, and floating-point status records matched in
the final build. The native suite passed 12,250 tests with 65 skips, and
the full chart met 2,158 of 2,289 targets.

## Column-major output benchmark audit

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), isolated C loops over the
32,768-element working set took 7.77 µs for add, 7.92 µs for integer XOR,
and 5.73 µs for less-than. The paired public column-major timings were
8.87/8.99 µs for add and 6.39/6.21 µs for less-than (NumPy/nvarray).

For small two-dimensional column-major allocations, reuse the canonical
shape and stride tuples. Exact dense output comparisons already prove
that destination elements are distinct. The first paired trial reduced
allocating add from 260.9 to 205.6 ns, less-than from 242.6 to 211.7 ns,
and square from 219.7 to 187.8 ns. The quiet vector add helper processes
eight values per iteration and must reject nonmultiples of eight.

For logical AND, first test the left operand, then mask its false lanes
in the right operand before a quiet zero comparison. This preserves the
short-circuit signaling-NaN behavior. The portable bitwise prototype
took 17.22 µs at 32,768 elements. The ARM NEON prototype took 6.46 µs.
The integrated allocating case fell from 9.80 to 6.88 µs with NumPy
at 15.66 µs in the same trial.

For packed and stride-two Boolean counts, use a 256-element accumulation
block with 16 byte lanes and let the compiler vectorize the regular
loads. The portable stride-two prototype took 0.46 µs at 16,384 values,
versus 3.47 µs for the old public squared-length implementation and
5.36 µs for NumPy. Count noncanonical nonzero bytes as true.

The finished Boolean kernel took stepped squared length from 3.60 to
0.64 µs (NumPy 5.45 µs) and packed count_nonzero from 0.49 to 0.36 µs
(NumPy 0.84 µs). In paired column-major repeats, the 30 small cases
improved by a median 1.19×, with allocating add at 210.4 ns and
less-than at 197.8 ns. Both remain below 2.0× NumPy. Ordered ARM
packed arithmetic preserves the previous NaN operand precedence.
All 1,392 comparisons against the previous build matched result bytes,
strides, warnings, errno, and flags across four rounding modes.
In the full runs, the 16,384-value stepped Boolean squared-length case
reached 8.30× NumPy native and 8.51× common. Packed Boolean count_nonzero
reached 2.36× in each build. Large allocating column-major logical AND
reached 2.24× native and took 1.14× NumPy's time in the common build.
Back-to-back native full runs pinned to CPU 5 had 372 triage cases on
the previous build and 401 on this build. The column-major group went
from 89 to 88, and the median of the per-case nvarray times was 0.7%
higher relative to the previous run. In that comparison, allocating
column-major logical AND fell from 9.81 to 6.83 µs, stepped Boolean
squared length from 3.31 to 0.59 µs, and packed Boolean count_nonzero
from 0.46 to 0.34 µs.

On Fluffy (Linux ARM64, NumPy 2.5.5), time identical float64 inputs and
validate result bits and byte strides before comparing column-major output
paths. In 13 interleaved rounds, allocating `square` on a 128 × 256
column-major matrix took 5.84 µs in NumPy and 5.65 µs in nvarray. With a
matching preallocated column-major output it took 5.66 and 58.27 µs.
Passing packed transpose views of the same input and output buffers to
nvarray's existing `square` took 5.48 µs. Only the allocation call used
the column-major fast path. The full benchmark now includes both cases
at both shapes.

Allow matching dense column-major layouts through the existing disjoint
output validator for float64 `square`, then run the same packed kernel
used by row-major output. On Fluffy (Linux ARM64, GCC 13.3), interleaved
runs took the 128 × 256 case from 59.79 to 5.53 µs (NumPy 5.72 µs) and
the 16 × 8 case from 0.70 to 0.10 µs (NumPy 0.23 µs). The portable
compiler-vectorized scan-and-square prototype took 15.87 µs at 128 × 256,
versus 5.96 µs for its packed square loop. The direct path follows the
existing rule for reusable destinations when warnings become exceptions.
Shifted overlaps still use a temporary. All 32 comparison records matched
for result bits, floating-point flags, warnings, and errno across four
rounding modes, including exceptional inputs.

The same bypass affected 23 more operation and dtype combinations in a
matched-output sweep on Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5).
Treat equal-shape, dense column-major operands and destinations as a
single physical span and reuse the packed elementwise kernels. Validate
writability and overlap first, and retain traversal order when floating-point
traps are enabled. At 128 × 256, interleaved medians fell from 139.45 to
8.11 µs for logical_not, 132.71 to 8.49 µs for integer bitwise_xor,
75.59 to 8.63 µs for divide, and 42.56 to 6.62 µs for less. The report
now pairs allocation and output reuse at both sizes for all 24
combinations in the sweep. An old-build comparison matched 904 records
of result bytes, warnings, errno, and floating-point status, with
exceptional inputs, shifted overlaps, and all four rounding modes.
Reusing the existing NEON arithmetic loop for the packed span reduced
float add from 12.30 to 10.92 µs and multiply from 12.30 to 11.51 µs.
NumPy took 8.47 and 9.27 µs in the same runs. All 904 records still matched.
The full native run met 20 of 48 column-major reuse targets. Small
integer bitwise cases were still 1.35–1.37× slower than NumPy. Large
float add and multiply were 1.25–1.26× slower, and every other large
column-major reuse case was within 2% of NumPy or faster.

### Short stepped and packed output reuse

The native report flagged 50 of 270 reuse rows. On Fluffy (Linux ARM64,
GCC 13.3, NumPy 2.5.5), the 128-element stepped unary cases spent much
of their time validating output strides through a Python list and sort.
Prove disjointness in reverse axis order with native integers before
falling back to the general check. On the original fixtures, reversed
float negative fell from 0.689 to 0.257 µs (NumPy 0.519 µs), integer
absolute from 0.649 to 0.271 µs (NumPy 0.573 µs), and stepped integer
sqrt from 0.619 to 0.232 µs (NumPy 0.578 µs). Large stepped integer
sine still spends most of its time in the scalar provider.

Dispatch matching packed Boolean and integer bitwise outputs before
broadcast and cast fallback checks. Reuse the packed writer and its
overlap handling. At 16 × 8, integer bitwise AND/OR/XOR took
0.235–0.239 µs, down from 0.481–0.504 µs (NumPy 0.359–0.363 µs).
The three 128 × 256 cases remained near NumPy parity.

On ARM NEON, packed add and multiply can use the same explicit operand
order as their scalar tail for each vector lane. This removes the
paired-NaN screening pass from the matching column-major output path
while preserving payload precedence. The portable trial measured 11.58
µs for each 128 × 256 case. The ordered packed loop took 8.20 and 8.22 µs
(NumPy 8.72 and 8.85 µs). All 904 differential records matched, and 231
layout checks covered stepped, permuted, overlapping and disjoint buffers.

Repeat the packed 512 × 3 scalar transcendental reuse calls with
interleaved timing. The largest reported NumPy wins in that group were
within a few percent on repeat, with log10 at 8.11 µs for NumPy and
8.08 µs for nvarray. The same audit reproduced the large public-call
gaps for fabs (3.43 versus 0.29 µs) and ptp (18.56 versus 0.96 µs).
In the refreshed native chart, NumPy wins 7 of the 270 reuse rows,
down from 27. Another 34 reach parity or better and miss the 1.2×
target. Large stepped sine is the slowest relative to NumPy at 1.09×.

For the 512 × 3 float64 `ptp` with `out=`, the scalar-default full report's
large speedup reproduced in the independent audit. NumPy took 19.56 µs
and nvarray took 0.79 µs on the linear fixture. Random finite inputs
gave 19.62 and 0.78 µs. NumPy's public `ptp` performs two general
reductions, allocates a minimum array, and subtracts. An equivalent NumPy
calculation specialized to three columns with reusable scratch took
1.86 µs. The native nvarray kernel fuses the extrema and subtraction for
three columns. At 512 × 64 the public-call gap narrowed to 24.03 versus
22.94 µs. The public API rows measure the whole call, including any
intermediate allocations.

### Paired output reuse at the 2.0× target

Apply the 2.0× NumPy target to output reuse. Time public output fixtures
and supplemental pairs in six alternating batches per backend, with
identical fixtures and output validation before timing.

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), focused interleaved
baseline runs put matching column-major `greater_equal` at 6.24 µs
versus NumPy at 6.46 µs. The previously slower 512 × 3 scalar libm
reuse calls were about 1.02–1.05× NumPy in these repeats. Stepped int64
sine still took 231.91 µs versus 223.98 µs for NumPy. The previous chart
had 136 output reuse comparisons below the new target.

For stepped integer sine with enough repeated values, cache exact scalar
libm results within the call. A bounded sample gates the cache, and wide
terms and noneligible floating-point controls keep the scalar traversal.
The 4 × 512 × 8 fixture went from 231.91 to 12.04 µs (NumPy 224.92 µs).
For equal-shape column-major comparisons, reuse the packed comparison
directly with the supplied destination. Small `greater_equal` fell from
0.280 to 0.250 µs. Combining the two input bit patterns before testing
for zero sped up the portable float logical OR from 9.63 to 7.30 µs
(NumPy 15.28 µs). The portable trial matched 128 sine and 904 packed
output differential records, including result bytes, flags, and warnings.

With standard ARM floating-point controls and traps masked, use a quiet
packed zero comparison after the existing logical-not prefix. This
preserves signed zeros, subnormal truth, and signaling-NaN invalid status.
Column-major logical not took 3.68 µs versus NumPy at 13.88 µs. In the
final focused repeats, stepped sine took 12.09 µs and logical OR took
7.47 µs. Unique stepped sine took 92.57 µs versus 104.69 µs before.
The regular integer-period control did not meet the cache's sampling
criterion and remained on the scalar loop.

With the same paired harness on both builds, the number of output reuse
cases meeting 2.0× went from 168 to 172 of 270. The previous chart, which
timed the backends in separate batches, put 134 of 270 above that cutoff.
The refreshed full chart also measures 172 at target. Its two NumPy wins
were `arcsinh` and column-major `bitwise_and`. A paired repeat put both
above parity, with column-major `invert` slightly below. The final build
matched all 1,032 differential records and passed 12,251 functional tests
with 65 skips.

## Scalar default and vector math opt-in

Select scalar platform routines for transcendental functions by default.
`NVARRAY_VECTOR_MATH=1` at import enables the existing native vector paths,
with their existing domain, layout, and floating-point checks. Gate vector
dispatch before any writes or provider calls so reversed views, tails, and
`out=` calls reuse the same scalar routines when the option is off. Scalar
period caches can still reuse results from the same platform routine.

`set_vector_math` changes the process default. The `vector_math` context
manager uses a Python context variable. Each affected public operation holds
its selected mode in a native thread-local scope, so nested dispatch and
output fallbacks keep the entry mode even if input conversion calls Python.
On Fluffy with GCC 13.3, alternating focused runs showed 12–20 ns additional
time on three-element `sin`, `exp`, `log10`, and `power` calls. At 1,024
elements, scalar `exp` took 2.28 µs before and 2.32 µs after, and vector
`exp` took 1.77 µs before and 1.82 µs after.

The consistency probe matched across layouts in default mode on Linux
ARM64 and x86-64, Windows ARM64 and x86-64, and macOS ARM64. Opt-in
reproduced the previous probe results on all five platforms. On Fluffy
(Linux ARM64, GCC 13.3, CPython 3.15.2, NumPy 2.5.5), the full benchmark's
1,024-element allocating cases moved from 397 to 3,678 ns for `sin`,
1,723 to 2,321 ns for `exp`, and 1,409 to 2,840 ns for `log` when changing
the default from vector dispatch to scalar. The three scalar cases ran at
1.06×, 1.37×, and 1.30× NumPy respectively. With the option enabled on the
same build, those cases took 394, 1,693, and 1,427 ns.

### Repeated scalar log10

On Fluffy (Linux ARM64, GCC 13.3), the scalar `log10` and `log1p` calls
on the official 1,024-element inputs measured 5.16 and 4.85 µs, versus
5.34 and 5.06 µs for NumPy, in 13 alternating batches per case. The
single-loop, four-call and eight-call portable prototypes did not vectorize
and unrolling did not reliably improve scalar libm throughput.

Allow the existing verified scalar-result cache on large contiguous
`log10` inputs in default mode, as on the reversed path. The repeated
48 × 64 fixture improved from 15.95 to 5.41 µs, compared with 16.59 µs
for NumPy. The unique 48 × 64 control took 14.97 before and 15.10 µs after,
and 1,024-element `log10` took 5.16 before and 5.22 µs after. Distinct
values still use scalar libm, and repeated `log1p` already uses the cache.
All 864 result, floating-point status, errno, and warning records in each
mode matched the previous build across four rounding modes and three
layouts, including output aliasing and exceptional inputs.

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

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), packed one-dimensional
float64 add with a reused destination was dispatching through the
arbitrary-stride NEON kernel. That path checks each group for pairs
of NaNs to preserve operand precedence. Dense vectors can use the
ordered packed kernel after the existing alias checks. The first trial
reduced 1,024 elements from 0.462 to 0.269 µs (NumPy 0.399 µs), and
32,768 elements from 10.75 to 8.47 µs (NumPy 9.17 µs).

In isolated native loops, compiler-vectorized and ordered NEON add both
took about 0.166 µs at 1,024 elements and 7.82 µs at 32,768 elements.
An explicit four-vector load/store took 0.198 µs and 7.78 µs at those
sizes, so it was discarded. When traps are masked, save and restore
the warning bits directly around the ordered packed kernel and leave
other sticky flags intact. Keep the original path for unusual
floating-point controls and shifted overlaps. The full chart now
includes reusable vector output at both sizes.

In the final paired runs, 128-element reuse fell from 183 to 88 ns
(NumPy 242 ns). The native full chart measured 246 ns versus 411 ns at
1,024 elements and 8.12 µs versus 8.28 µs at 32,768. The packed kernel
matched the previous build in 2,880 differential cases covering result
bytes, floating-point flags, warnings promoted to exceptions, and
overlapping outputs under four rounding modes.
The common build measured 550 ns at 1,024 elements (NumPy 408 ns)
and 19.03 µs at 32,768 (NumPy 8.80 µs). It still screens an operand
for NaNs before running the portable arithmetic loop.

The existing 512 × 3 output-reuse fixture adds the Python scalar 0.3.
The existing column-major fixtures add two dense matrices, so neither
uses the one-dimensional path. Fresh paired baselines on Fluffy were
0.341 µs for the scalar case (NumPy 0.554 µs), 0.272/0.243 µs for
16 × 8 float64/int64 column-major output, and 8.62/8.48 µs for the
128 × 256 column-major cases.

In isolated ARM64 scalar-add loops at 1,536 elements, compiler-vectorized
and ordered two-lane loops took 0.240 µs. Loading and storing four
vectors per iteration took 0.179 µs. The same grouping did not help
two-array addition, which keeps its existing loop. For common packed
two-array addition, a portable exponent-bit proof shortened the
screen-and-add prototype at 32,768 elements from 17.66 to 10.79 µs.
If the proof stops, check the remaining elements with the original
NaN scan before writing the destination.

The repeated native measurements on the existing fixtures put the
512 × 3 scalar add at 252–265 ns and the 16 × 8 float64/int64
column-major cases at 183–184/184–188 ns. The 128 × 256 column-major
cases stayed near their baselines. Packed overlap validation uses
physical address ranges once the layouts are known to match.
All 2,352 differential cases matched the previous build for result
bytes, warning behavior, errno, and floating-point flags.

The full native chart puts the 512 × 3 case at 253 ns (2.16× NumPy),
the 16 × 8 float64 case at 184 ns (1.88×), and the int64 case at
186 ns (1.83×). The common 128 × 256 float64 case fell from 18.00
to 11.17 µs (NumPy 8.63 µs), and the common packed 32,768-element
case fell from 19.03 to 11.03 µs (NumPy 8.27 µs).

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

For native x86-64 float `logical_not`, classify signed zeros and signaling
NaNs with integer SSE2 comparisons and pack eight Boolean results per
store. Accumulate signaling information for the caller after all writes.
Six alternating processes on Bill Windows with MSVC 14.51 put the
512 × 3 reused-output case at 1,720 → 1,288 ns (1.075× NumPy) and the
1,024-element allocating case at 1,110 → 851 ns (1.444×). The controls
with signed zeros, subnormal values and quiet or signaling NaNs each
improved. All 8,640 differential checks matched the earlier result bytes,
flags, warnings and errno across four rounding modes.

An AND and OR of exponent words can also prove that every magnitude
in a 64-value block is nonzero and finite. Fill the screened prefix
once and use the packed classifier for the rest. Alternating unchanged
Bill builds took the reused 512 × 3 case from 1,290 to 441 ns (3.14×
NumPy). Mixed zero, subnormal and NaN controls added 0.5–3.7% relative
to the first vector build, with all four still faster than the original
scalar path. All 8,640 differential outcomes matched again.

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

### Binary64 detection with Clang on Linux x86-64

Clang 21.1.8 on Bill WSL omits `__FLOAT_WORD_ORDER__`. Extend the
existing Clang ABI fallback to little-endian x86-64, with the same
double-width, precision, exponent and IEC 559 checks. The preprocessed
guard now sets `NVARRAY_IEEE_BINARY64=1`, which enables the portable
bit-based kernels and makes the native x86-64 kernels eligible.

In the earlier shared-transcendental qualification on Bill WSL with
Clang 21.1.8, correcting this guard reduced the common 512-element
`linalg.norm(ord=-1, axis=0)` case from 1.966 ms to 1.54 µs. That
comparison used the experimental backend. The guard itself applies
independently of which transcendental backend is compiled.

### Portable square root with Clang

Share the existing compiler-vectorized binary64 square root with common
builds. Screen 128 values using their bits before calling Clang's
elementwise square root. Negative values, negative zero, and NaNs
use the scalar libm path, which preserves errno and exceptions.

On Bill WSL with Clang 21.1.8 and NumPy 2.5.5, the common 1,024-element
allocating call fell from 1.88 to 1.33 µs, and the 512 × 3 reused-output
call fell from 2.54 to 1.71 µs. The 48 × 64 allocating and reversed cases
fell from 4.86 to 3.33 µs and 4.67 to 3.52 µs. All 23 focused tests
passed. A GCC 13.3 ARM64 probe for a screened loop using
`no-math-errno` generated scalar square roots and slowed from 0.61 to
0.97 ns per element. Declaring the GCC builtin for the screened domain
lets GCC 13.3 generate packed square roots with function-local
`no-math-errno`. On Fluffy the screened loop then took 0.50 ns per
element. In the common extension the 1,024-element allocating call
fell from 776 to 558 ns, and 48 × 64 allocation fell from 2.14 to
1.57 µs. The 23 focused square-root tests passed. The scalar tail and
invalid-domain path still call libm.

With MSVC, the same block screen passed focused square-root tests on
both Windows hosts but slowed the public common calls. The 512 × 3
reused-output case moved from 1.03 to 1.21 µs on Fred and from 2.37 to
2.62 µs on Bill. The isolated C++ loop improved against direct scalar
UCRT calls. The unscreened version disagreed with UCRT for negative
inputs and signaling NaNs. Keep the existing Windows common loop.

### x86-64 directed rounding with glibc

Reuse the existing SSE4.1 rounding loop on Linux x86-64 when glibc is
available, the CPU supports SSE4.1, and MXCSR has masked traps and no
flush-to-zero or denormals-are-zero mode. NaNs still fall through to
libm. A probe checked 63,962,464 input and rounding-mode combinations
against glibc's `trunc`, `floor`, `ceil`, and `nearbyint`, including
NaN bits, zeros, subnormals, exception flags and errno. All matched.
GCC 11.4 on George2 compiled some directed-rounding calls with different
inexact flags from glibc and left a signaling NaN unquieted in one
`floor` layout. Call the actual glibc entry points from every GCC
x86-64 scalar layout, including vector tails. With that change, the
SSE4.1 loop passed all 48 focused tests on George2. Allocating 1,024
`floor` values fell from 1.67 to 0.42 µs and reached 1.58× NumPy.
The reused 512 × 3 `trunc` call improved from 2.11 to 0.64 µs and
measured 1.07× NumPy in the focused run.

Bill WSL with Clang 21.1.8 measured the 1,024-element allocating calls
at 0.38–0.48 µs versus 1.74–1.81 µs previously, or 1.42–1.79× NumPy.
Reused 512 × 3 outputs fell from 2.31–2.72 µs to 0.46–0.57 µs and met
1.2× in all four cases. Reversed `rint` still uses the scalar path.
A portable integer-mask loop was slower than the library calls on
both the tested ARM64 GCC and x86-64 Clang builds.

### Portable floor and ceil on normal fractions

A common-kernel trial on Bill used integer exponent and sign summaries
for 64-value blocks. A normal fraction with magnitude below one has a
directed result of signed zero or signed one. Uniform-sign blocks can
share a fill, and mixed signs select a result with integer bits. The
original scalar loop handles exceptional exponents and other magnitudes.

On Bill Windows x86-64 with MSVC 14.51, the medians of six alternating
baseline and candidate processes moved the 512 × 3 reused-output
`floor` call from 3,195 to 780 ns and `ceil` from 2,962 to 932 ns.
NumPy took 822 and 779 ns respectively. Both cases missed the 1.2×
target. All 10,480 differential observations matched the baseline
in result bits, warnings, errno and floating-point flags across four
rounding modes. The probe included reversed input and overlapping output.

The first build also slowed the allocating, mixed-range 1,024-element
`ceil` fixture from 1,782 to 2,057 ns and 32,768-element wide-exponent
`ceil` from 59.5 to 66.4 µs. Both fixtures fall back on their first
block. Keep the MSVC block processor out of the caller's scalar loop
and screen the first input before dispatch.

Against the verified common build at 13c4706, six alternating Bill
processes per build put reused-output `floor` at 3,198 → 676 ns
(1.23× NumPy) and `ceil` at 3,044 → 970 ns (0.81×). Allocating
1,024-element `floor` stayed near 1,925 ns and `ceil` improved from
2,282 to 2,085 ns. The 32,768-element wide-exponent `ceil` control
remained near 61.8 µs. All four focused signed-zero and block-boundary
tests passed, and the 10,480 differential observations still matched.

### Apple Silicon binary64 detection

Apple Clang 21.0.0 omits the floating-word-order and IEC 559
preprocessor macros. Use the existing C++ binary64 check on ARM64
macOS to enable the bit-based portable kernels in both builds. On
Theburrow with NumPy 2.5.5, the common 512-element `linalg.norm` with
`ord=-1` fell from 906 µs to 1.09 µs, reaching 2.04× NumPy.
The native and common full-run totals rose from 1,714 to 1,866
and from 1,733 to 1,854, respectively, out of 1,997. The candidate
also contained the portable Clang square-root change. The same two
scalar-power warning tests failed with and without the binary64 change.

For common `fmin` and `fmax`, a binary64 block screen for NaNs and
subnormals with explicit signed-zero selection reduced Apple Clang
21.0.0's isolated 1,024-element loops from about 1.13 µs to 0.75–0.79 µs.
On Fluffy with GCC 13.3, the same loop increased from 0.57–0.60 µs to
0.73–0.77 µs. A sparse NaN also slowed both compilers. These variants
did not justify replacing the common loop.

### Scalar power warnings with Clang

Apple Clang 21 and Linux Clang 21.1.8 could raise divide-by-zero or
invalid for a strided floating-power call that selected another
exponent mode. Keep square, reciprocal and square-root loops behind
separate calls so the compiler cannot execute an unselected operation.
Preserve a unit-stride loop for each mode. An earlier experiment marking
all three loops with Clang's `maytrap` exception behavior passed the
warning tests but nearly doubled the 262,144-element square-root time
on Theburrow, from about 82 to 165 µs. Separate calls retained the
original large square-root throughput and passed all 25 focused tests.
On Bill WSL, one remaining warning came from a speculative comparison
in the floor-division branch of the shared strided row loop. Select
the existing power or floor-division row kernel before iterating.
Bill then passed all 25 focused tests, including both scalar orientations.

For portable `argmin` and `argmax`, a screened four-lane reduction
followed by an index lookup helped some 1,024-element Bill MSVC
cases, such as 1.80 → 1.05 µs for an increasing array's minimum.
It slowed the same fixture on Fred ARM64 MSVC from 0.61 to 1.42 µs.
Combining the screen and reduction with an integer ordering key also
slowed Fred, at 0.82 µs for that minimum. Neither loop replaced the
current common path.

### Portable floating-point sign

Preserve NaN payloads in the result and check for signaling NaNs only
in the 128-element blocks that produced NaNs. The second scan reads
the result so exact in-place output follows the same rules. In focused
common runs, deferring the signaling check reduced the 512 × 3 reused
output from 0.99 to 0.70 µs on Fluffy with GCC 13.3 and from 0.98 to
0.65 µs on Theburrow with Apple Clang 21.0.0. Both cleared 1.2× NumPy.
Deferring the check across the entire array slowed a sparse-NaN
262,144-element Fluffy case from 140 to 169 µs. Bounding the second
scan to one block reduced the isolated 1,536-element sparse-NaN loop
from about 0.80 to 0.60 µs on GCC and from 0.85 to 0.64 µs on
Apple Clang. macOS ARM64 uses the shared loop in its native build
as well.

With the block checks in the public common build on Fluffy, a single
NaN in 262,144 elements took 138.4 → 93.9 µs. With a quiet NaN in
every other lane, the same call took 138.7 → 145.0 µs. On Theburrow
the corresponding sparse case took 144.2 → 90.1 µs and the dense case
took 144.2 → 142.7 µs. The 512 × 3 reused-output benchmark reached
1.52× NumPy with common kernels and 1.53× with native kernels on
Theburrow.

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

### Follow-up common extrema and rounding probes

An exact 64-bit NaN-only screen helped the public common 1,024-element
`minimum` call on Fluffy (632 → 551 ns), Theburrow (623 → 485 ns),
Fred Windows (1.98 → 1.35 µs), and Bill Windows (3.37 → 2.62 µs).
It slowed George2 GCC 11.4 from 1.08 to 1.48 µs. A 32-bit exponent
screen, which also sends infinities through the existing scalar selection,
removed that regression in the next build (1.03 → 0.74 µs on George2).

For scalar-bound `fmin` and `fmax`, apply the same exponent screen
to the array and select the preferred operand before entering the
comparison loop. A zero bound also screens subnormals so the fallback
preserves flush-to-zero behavior. The portable C++ loop reduced the
512 × 3 reused-output `fmin` call from 1.48 to 0.53 µs on Theburrow
(1.55× NumPy), 1.06 to 0.57 µs on Fluffy (1.52×), and 1.90 to 0.78 µs
on George2 (1.80×). Bill Windows improved from 2.87 to 2.00 µs
and Fred Windows from 1.51 to 1.15 µs. Both Windows cases still miss 1.2×.

Screening one packed matrix before an axis-0 reduction helped isolated
loops. In the public API it was inconsistent across layouts and extrema,
including 3.39 → 3.67 µs for one 48 × 64 Fred Windows case. Keep the
row-by-row screening. An upper-word-first zero-divisor probe also
lost on Bill Windows, and its second scan added overhead when a zero
appeared on every tested compiler.

Reuse the scalar-bound loop for quiet minimum and maximum with the
original operand orientation. MSVC ARM64 can lower the comparison
against zero to a min/max instruction with different ties. Compare
sign and magnitude bits after screening the zero-bound block, and
select the exact original bits. For two varying operands, a separate
portable `fmin`/`fmax` loop stops at a block containing an exceptional
exponent or a possible zero tie. On 32,768 ordinary values, focused
`fmin` fell from 38.4 to 13.8 µs on Theburrow, 39.1 to 21.7 µs on
George2, and 22.2 to 13.4 µs on Fluffy. The paired loop slowed
the isolated Fred MSVC case, so use the established MSVC path.

The first signed-zero selector added a separate zero test to every lane.
Use a single unsigned range comparison for each tie rule. A magnitude
range check sends nonzero subnormals and exceptional exponents through
the existing scalar fallback. In the isolated 1,536-element `fmin`
probe, the change reduced the loop from 3.37 to 2.59 µs with GCC 11.4
on George2, 2.86 to 1.94 µs with x64 MSVC on Bill, 2.30 to 1.86 µs
with ARM64 MSVC on Fred, and 0.73 to 0.51 µs with Apple Clang.
A fused early-exit loop was quicker with MSVC but slower with Apple
Clang and Fluffy's GCC.

A fused integer-key reduction for 1,024 floats took 535 ns versus
377 ns for the separate NaN screen and floating-point reduction on
Fluffy. On George2 it took 1.54 µs versus 0.93 µs. A cheaper
exponent-only screen helped George2 in the isolated probe (469 ns),
but still needs the original NaN classification for special exponents.
The fused reduction stayed out of the shared path.

Two portable rounding probes matched the sampled results and exception
flags in all four rounding modes. Floating-point rounding with a
large constant and a saved environment took 5.05–15.23 µs for 1,536
values on Bill Windows, versus 2.10–2.97 µs for direct library calls.
Clamping shifts for the integer-bit algorithm took 2.63–3.75 µs on
Fred Windows, versus 1.36 µs for direct library calls. Some operations
improved in the Fluffy probe. Neither approach gave a consistent
improvement across the tested compilers.

### Float unique with inverse indices

Group repeated binary64 keys in a fixed-size table before sorting their
representatives. Keep the first signed zero and map both zero signs to the
same group. The stable sort still handles inputs with more than 64 unique
values and inputs with subnormals. The NaN path runs before this optimization.

For the contiguous 512-value repeated-fraction fixture, Apple Clang on
Theburrow went from 15.32 to 1.33 µs (8.4× NumPy). Fluffy with GCC 13.3
went from 6.18 to 1.34 µs (8.3×). The reversed case fell from 15.41 to
1.53 µs on Theburrow and 5.99 to 1.38 µs on Fluffy. At the same size,
distinct random values stayed near 16.5 µs on Theburrow and 6.1 µs
on Fluffy, using the previous sort after the bounded attempt.

### Portable bounded float sorting

The one-dimensional float counting sort and stable argsort use binary64
bits and integer counts. Enable the shared path on every binary64
build. Check the first and last values before allocating the
argsort buckets. Fractional values, negative zero, NaNs, and out-of-range
values still use the existing stable comparison sort.

On Fluffy with GCC 13.3, the isolated 1,024-element repeated-value
fixture took 1.64 µs for the bucket argsort and 1.65 µs for the bucket
sort, compared with 9.10 µs for stable index sorting.

Repeating the unchanged public benchmarks on Fluffy reduced sort
from 11.98 to 1.68 µs and argsort from 10.55 to 1.85 µs. On Theburrow,
sort fell from 16.38 to 1.33 µs and argsort from 15.91 to 1.67 µs.
The same Mac reruns put the two common zero-bound extrema at
1.15× NumPy, below 1.2×.

### Deferred x86-64 division checks

On George2, widening the isolated divide loop from SSE2 to AVX left the
1,024-element kernel near 0.50 µs. Checking the denominators first added
about 0.38 µs to either implementation. Reuse the existing SSE2
instructions, and defer the check when MXCSR masks traps and keeps
gradual underflow. Pending warning flags or new invalid, divide-by-zero,
or overflow flags use the established warning path. Inexact and
underflow from successful hardware division remain visible.

On George2 with GCC 11.4, two alternating public-call runs measured
1.35–1.37 µs before and 0.75–0.76 µs after for 1,024 elements.
The final range was 1.27–1.30× NumPy. The 32,768-element fixture fell
from about 31 to 17 µs and still missed 1.2×. Result bits, warning
messages, and floating-point flags matched the baseline for the
sampled exceptional values, all four rounding modes, and preset
flags. With divide-by-zero and invalid traps enabled, the zero
divisor still followed the software warning path.

Clang on Bill WSL reported an extra invalid warning and exception flag
on the original path for some signaling-NaN inputs. The initial
speculative fallback reached the ARM-style replay instead. Restrict
speculation to the no-warning path and enter the original x86 dispatch
when the speculation detects an exception. The corrected build matched
the original bits, warnings, and flags in the Windows and WSL probes
with clear and preset flags in all four rounding modes.

The final 1,024-element native divide and true-divide comparisons
reached 1.33× and 1.34× NumPy on George2, 1.38× and 1.35× on Bill
Windows, and 1.34× and 1.28× on Bill WSL.

### Common float predicates and flat extrema

For contiguous binary64 predicates, the bitwise OR of a block can prove
that every exponent is incomplete. Fill the output for the entire
confirmed finite prefix once. An ambiguous block resumes the existing
elementwise classifier. Reading the bits leaves signaling NaNs untouched.
In focused 512 × 3 output reuse, common `isfinite` went from 1.38 to
0.51 µs on Bill, 0.99 to 0.46 µs on George2, 0.34 to 0.24 µs on
Theburrow, 0.39 to 0.30 µs on Fluffy, and 1.00 to 0.36 µs on Fred.
Repeating the final Fred Windows build put `isfinite`, `isnan`, and
`isinf` at about 1.17× NumPy with a reused output. Mixed inputs still
spend most of their time in the exact classifier.

For flat float reductions, screen high exponent words on GCC and Clang
before classifying possible NaNs exactly. MSVC uses the exact scan.
Once the input is clear of NaNs, sixteen independent accumulators
shorten the dependency chain. Check the original order when the result
is zero so the first zero retains its sign. Keeping this loop out of
line mattered on GCC. For common 1,024-element `min`, George2 went from
1.10 to 0.53 µs, Fluffy from 0.87 to 0.47 µs, and Fred from 1.39
to 0.87 µs. The corresponding 32,768-element cases fell from 29.7
to 13.2 µs, 21.8 to 9.0 µs, and 40.2 to 23.4 µs. Bill Windows
scalar reductions are still below target. In the full reports, common
1,024-element min and max cleared 1.2× on George2 and Bill WSL.
A paired-extrema prototype using separate high and low integer ordering
keys was slower than the existing screened float comparison loop on
the tested compilers.
Shortening that loop's block from 128 to 64 elements moved
`fmin.different` at 1,024 elements from 514 to 530 ns on Theburrow
and from 803 to 891 ns on George2. Keep the 128-element block.

### Common square-root domain checks

The bitwise OR of a block proves every value is a nonnegative number
or positive infinity when it is at most the binary64 infinity bits.
Use exact lane checks from the first ambiguous block onward. The
compiler square-root loop, its scalar tail, and the library handling
for negative values and NaNs retain their original input domains.

For the reversed 48 × 64 fixture, Fluffy GCC fell from 1.88 to
1.12 µs and Bill WSL Clang from 3.62 to 2.78 µs. Both crossed
1.2× in focused timings. The same contiguous cases went from
1.51 to 1.35 µs and 3.32 to 2.91 µs. George2 GCC went from 4.54
to 2.92 µs contiguous and from 4.07 to 2.96 µs reversed, with both
remaining below target. Theburrow's Apple Clang timings stayed near
1.09 µs. Wide inputs can spend a small amount of time on the initial
OR check before resuming exact screening.

### Block checks for common divide and large paired extrema

An AND of binary64 divisor bits can prove that every magnitude in a
128-value block is nonzero. Ignore the sign bit in the final test. Check
ambiguous blocks by the original magnitude comparison, and resume the
original scan after two consecutive ambiguous blocks. The quotient loop,
exception flags, and warning logic are unchanged.

For paired `fmin` and `fmax` from 4,096 elements upward, an OR of the two
inputs' exponent words can rule out special exponents across a block. An
AND of those combined words proves that each input pair has at least one
nonzero exponent. Check two pairs first to avoid a full preliminary scan
when wide input exponents already make the proof inconclusive. The
original per-pair checks handle ambiguous blocks. A carry-based screen
lost on Fluffy and Theburrow. Applying the block proof at 1,024 elements
slowed several wide-range cases, so smaller inputs keep the prior scan.

In focused common Linux ARM64 runs, 4,096-element `fmin` fell from 1.85
to 1.49 µs for positive values and from 1.84 to 1.58 µs for wide data.
The 32,768-element positive case fell from 13.29 to 11.15 µs. In the
division probe, the 32,768-element positive fixture went from 18.99 to
14.52 µs on Fluffy, 47.43 to 41.26 µs on George2 GCC, 18.84 to 13.74 µs
on Theburrow Clang, 26.87 to 23.38 µs on Bill MSVC, and 17.86 to
13.53 µs on Fred MSVC. These cases still miss 1.2× NumPy. A differential
Linux ARM64 probe matched bits, warnings, and flags for 3,744 cases across
four rounding modes, with output reuse and exceptions at block boundaries.

Alternating unchanged Fred common builds on the full benchmark's
1,024-element divide fixture put nvarray at 670 → 520 ns and NumPy at
about 501 ns. On George2, alternating 32,768-element paired-extrema runs
with a NaN and infinity found a roughly 4% slowdown for allocating
`fmin` and `fmax`. The same fixtures improved by roughly 4–5% with a
reused output. Positive inputs had larger gains.

Bill Windows repeated the 1,024-element `true_divide` fixture at
1,124 → 937 ns, with NumPy at about 1,061 ns. The full benchmark's
1.30× reading settled to about 1.13× in the repeats. Bill WSL repeated
`divide` at 997 → 963 ns after an isolated slower full-run reading.

### Indexing and ndarray interchange across ranks

Basic indexing with exact integers and slices can read cached dimensions and
strides without building Python lists of selectors. Keep custom index objects
on the general selector. First-axis integer gathering copies selected trailing
blocks directly in 3D and 4D. Integer scatter validates and snapshots every
destination before storing, including when an imported index aliases its target.
Mixed advanced indexing builds the broadcast and placement metadata once
and walks the coordinates in native code. Exact-type scalar fill and indexed
assignment can write directly. The buffer overlap check preserves snapshots
when distinct nvarray objects refer to the same backing memory.

The first common builds on all five machines made contiguous 3D/4D scalar
reads roughly 8–13× faster than their old nvarray times. On Fluffy with GCC
13.3, the 4D contiguous scalar read took 969 → 79 ns, first-axis gather took
73.9 → 0.235 µs, and transposed first-axis scatter took 154 → 0.525 µs.
The slower mixed advanced cases still spend time validating the index and
computing the result layout. The dedicated benchmark covers indexing and
ndarray interchange across ranks 1–4.

An exact NumPy ndarray with a compatible buffer needs only a retained
Py_buffer for sharing. For an explicit copy, fill independent C-order
storage directly from the bytes. Preserve the requested read-only status
when sharing, canonicalize Boolean bytes when copying, and retain the
general conversion for dtype-changing copies and unsupported formats.
Subclasses keep their existing conversion hooks. On Fluffy the first direct
copy reduced the 4D contiguous float64 fixture from 36.1 µs to 0.333 µs.
PyBuffer_ToContiguous took 5.30 µs on the corresponding Fortran layout.
Walking strided rows directly reduced that to about 1.4 µs. The usual
NumPy zero-copy reference call returns the ndarray it receives. Measure
buffer-to-ndarray creation separately when comparing export overhead.

The final suite passed in native and common builds across seven environments
on Fluffy, George2, Bill, Fred, and Theburrow. The dedicated
`python -m benchmarks.indexing_interop` run used 370 matching cases per
environment. Common 4D first-axis gathers were 4.21–7.41× NumPy on the
contiguous fixture. Four-dimensional mixed gathers improved by 7.5–12.8×
over the prior implementation and still measured 0.40–0.61× NumPy.
Median basic slice views reached 0.41–0.58× NumPy. On the 4D contiguous
float64 fixture, copy import took 275–496 ns. Bill's 4D Fortran-layout
float64 import improved from 53.3 to 3.68 µs and remained at 0.51× NumPy.
Buffer-to-ndarray export measured 0.96–1.09× NumPy by platform median
when both runs constructed a memoryview and shared that buffer.

Independent before-and-after comparisons on Linux ARM64 matched 23,880
indexing cases and 3,024 ndarray conversions, including zero-length axes,
negative strides, invalid indices, nonnative byte order, NaN payloads,
and dtype-changing copies.

### Vectorized indexing and Fortran-order transfer

On Linux ARM64, the earlier scalar fill already compiled to packed
stores. The slice selector and zero-copy ndarray views construct layout
metadata. The bulk integer paths now validate and normalize contiguous
indices into temporary offsets. GCC 13.3 emitted packed comparisons,
adds, and stores for unit strides. Gather and scatter still consume
offsets in index order. Scatter validates the entire key before writing
and preserves the previous handling of aliased indices and duplicates.

For C-order copies of dense Fortran-order eight-byte elements, transpose
2 × 2 tiles from adjacent input words to adjacent output words. Fixed
two-word shuffles compile to `zip1` and `zip2` with GCC on ARM64. Compilers
without the shuffle builtin use the same tile with scalar words. Both
ndarray copy imports and nvarray's strided copy and byte export use
the helper. A 4 × 4 tile slowed the standalone ARM64 fixture.

In the first common public-call tests, the 4D float64 Fortran-order
copy reached 1.54–2.17× NumPy on the five primary environments. On Bill
Windows with MSVC, a 1,024-index scalar scatter fell from 13.6 to 1.74 µs
and 4D Fortran-order `tobytes` fell from 1.11 to 0.59 µs. Walking
strided mask rows without per-element division reduced the transposed
4D mask gather from 285 to 27 µs on the same machine. For 32,768
reversed-vector indices, gathering improved on all five machines and
remained slower than NumPy on that fixture.

The final 391-case common check on Fluffy moved the 4D Fortran float64
copy from 1,335 to 421 ns and its byte export from 1,570 to 252 ns.
The 1,024-index scalar scatter fell from 3,678 to 798 ns. On Bill
Windows, the same scatter fell from 13,130 to 1,845 ns and reached
approximately the NumPy time. An additional 3,276 checks on Linux ARM64 covered
odd tiles, empty and singleton axes, NaN payloads, large index blocks,
and late out-of-range indices.

### MSVC common square root

Call the compiler's contiguous square-root loop only for blocks whose
binary64 sign bits are clear. Clang and GCC already have their own
compiler-vectorized path. The first MSVC trial nearly halved contiguous
square-root times on Bill and Fred. On Bill, the unrestricted version
matched scalar result bits and exception flags but left `errno` unset
for negative inputs. The common loop now stops at the first block with
a sign bit and sends the remaining values through the CRT path. The
reversed-input trial showed no consistent gain. Enabling the existing
paired-extrema screen on MSVC slowed wide-input cases, so that variant
was dropped.

In the first full common reruns, 1,024-element square root measured 1.27×
NumPy on Bill Windows and 1.43× on Fred Windows. For each machine,
2,160 differential observations matched the old bits, floating-point
flags, errno, and warnings across four rounding modes and in-place output.
Alternating the unchanged 1,024-element fixtures on the final builds
measured 1,516 → 1,106 ns on Bill and 716 → 440 ns on Fred, at 1.28×
and 1.44× NumPy.

### Contiguous count and integer negation

The indexing build exposed timing changes in two common paths with
the same arithmetic source. Repeated 1,024-element calls put George2
GCC `count_nonzero` at 563 → 1,063 ns and Bill MSVC integer `negative`
at 432 → 618 ns. The existing native dispatch now has portable contiguous
loops for both operations. The count uses the original floating-point
comparison, and integer negation uses unsigned subtraction to preserve
the minimum signed value. The repair measured 564 ns on George2 and
298 ns on Bill. Counts and floating-point flags matched in differential
checks on both machines and Fluffy, including signaling NaNs and
subnormals under four rounding modes.

On George2 the count repair exposed a separate slowdown in the
1,024-element `nonzero` fixture, from 1.39 to 2.52 µs. For dense float
inputs, scan 32 exponent words together. When every lane is provably
normal, write consecutive indices in a separate loop. For other blocks,
use the original comparisons and keep the original coordinate order.
In an isolated George2 GCC probe, the exponent scan and stores took
298 ns for 1,024 elements with one zero, versus 727 ns using a
floating-point comparison before the stores. Fluffy's two isolated
variants were within about 4% on that fixture, and the exponent scan
was faster on mixed input.
The final public George2 repeats took 1.05 µs, compared with 1.39 µs
before the slowdown and 2.52 µs before adding the dense block path.

### Portable truncation on screened blocks

For truncation, reduce the exponent bits across 64 binary64 values.
A common nonzero exponent bit rules out subnormals and a missing bit
rules out special exponents. Normal values with magnitude below one
truncate to signed zero. If all signs are positive, zero the destination
block directly. With one shared exponent, clear the fractional bits
using a mask calculated once per block. Use scalar libm as soon as the
proof fails, and for tails.

On George2 (GCC 11.4), repeated common 512 × 3 output-reuse truncation
fell from 3.04 to 1.13 µs, reaching 0.76× NumPy. The 1,024-element
allocating case fell from 2.09 to 1.71 µs, and the 1,536-element
same-exponent case from 2.90 to 0.95 µs. All 5,240 differential
observations matched the previous results, flags, warnings and errno in
four rounding modes. The first trial on AArch64 GCC and Apple Clang
slowed the 512 × 3 case from 0.40 to 0.71 µs and 0.30 to 0.69 µs.
Keep the compiler's rounding loop for those AArch64 builds.

### Portable contiguous floating argmin and argmax

Screen complete 64-value blocks with a bitwise AND and OR of the
binary64 values. A shared exponent bit excludes exponent zero from
the block, and a missing exponent bit excludes infinities and NaNs.
Use the existing exact classifier on ambiguous blocks and the tail.
The existing 16-lane value reducer and an unrolled equality scan then
find the first index. A zero ties with either sign. Use the original
logical-order loop if the exact screen encounters a NaN or subnormal.

On Fred Windows ARM64 (MSVC 14.51), focused common-build repeats on the
1,024-element increasing fixture measured 4.04 to 0.57 µs for argmin and
3.41 to 0.74 µs for argmax, reaching 2.09× and 1.60× NumPy. For 1,024
random values, the corresponding times were 3.74 to 0.71 µs and 3.73
to 0.65 µs. For 32,768 random values, both fell from about 116 to
17–18 µs and remained near NumPy parity. A trailing NaN added about
0.27 µs to the earlier 1,024-element timings because the screen reaches
the final block before restarting with the original loop.

A one-NaN-check scalar loop reached only about 0.39× NumPy on the
1,024-element fixture and changed the floating-point observations.
The screened version matched 44,800 baseline index, exception-flag,
and errno observations on Fred across four rounding modes, including
both NaN classes, subnormals, signed zeros, ties, and block boundaries.

### Portable quotient scheduling

Run contiguous common quotient calculations in groups of eight so the
compiler can schedule independent divisions. Keep the zero-divisor
screen, warning logic, and scalar tail. On Fluffy (Linux ARM64, GCC
13.3), the 1,024-element divide fixture fell from 625 to 456 ns,
reaching 1.08× NumPy. The corresponding true_divide times were 594 and
436 ns. A 32,768-element mixed-sign input fell from 15.69 to 11.34 µs.
Zero-divisor timings were within 2% of the previous loop. All 4,480
differential observations matched result bits, flags, warnings and errno
across four rounding modes and overlapping outputs.

George2's full common 1,024-element divide improved from 1,576 to 1,081 ns.
On Bill MSVC the unchanged-build repeats moved from 957 to 1,467 ns,
and the Theburrow common full fixture moved from 478 to 638 ns on
Apple Clang. Keep the grouped loop on GCC and use the existing loop
on MSVC and Clang.

### Common nearest rounding below one

Reuse the binary64 normal-subunit block proof in round-to-nearest mode.
Return signed one above magnitude 0.5 and signed zero otherwise,
including exact half-way values. Keep the library for other rounding
modes, wide blocks, exceptional values, and tails. This block rounding
path runs with the glibc x86-64 and UCRT library paths.

On George2 (GCC 11.4), the reused 512 × 3 `rint` case fell from 2.91
to 1.31 µs, reaching 0.63× NumPy. The allocating 1,024-element fixture
stayed near 1.71 µs. All 5,240 differential observations matched across
four rounding modes, including signed zeros, subnormals, NaNs, result
bits, warnings, flags, errno, and output aliasing.

### Staged paired extrema on Apple Clang

Apple Clang 21.0.0 reduced an isolated 1,024-element loop from 396 to
331 ns when 16 pairs stayed in local storage through exponent screening
and `std::fmin`. The public common calls on Theburrow took 498 → 666 ns for `fmin.different`,
520 → 689 ns for `fmin`, and 520 → 688 ns for `fmax`.
A 32,640-case differential also exposed changed results when the
floating-point environment flushed subnormal inputs. The staged
candidate was discarded.

### Bounded integers with libc++ 22.1.6

Hoist the low-bit rejection mask out of the per-value loop for widths up
to 2^32. Keep the same MT19937 draws, including discarded draws. A
one-value range fills without drawing. On Theburrow, Apple Clang 21.0.0
with libc++ 220106 reduced common `randint(0, 100, size=1024)` from
14.66 to 8.11 µs, at 1.04× NumPy. Width 128 improved from 8.10 to
3.91 µs, at 1.24×. The 32,768-element width-100 case improved from
465.2 to 251.2 µs but remains below NumPy. A differential fingerprint
matched 7,653,825 results including signed limits, Boolean output,
and interleaved real draws after the bounded integers. The implementation
continues to use the standard distribution for wider ranges and other
library versions.

### Paired quiet extrema on Fred Windows

The trial used a 128-value block OR of both binary64 inputs to rule out
NaNs and infinities. With disjoint outputs, follow a clear block with
a compiler-vectorizable strict comparison loop. Otherwise preserve the
old row path, including exact aliases.

On Fred Windows ARM64 with MSVC, the common 1,024-element allocating
minimum improved from 1.342 µs to 0.490 µs, and maximum from 1.514 µs
to 0.487 µs. Both measured about 1.07× NumPy. The randomized reused
outputs fell from 1.54–1.55 µs to 0.54 µs (0.92–0.93× NumPy).
Wide-exponent inputs remained within about 0.05 µs of the baseline.
A trailing NaN fell from 1.68–1.69 µs to 0.84–0.86 µs because only
the final block reached the original path.

The 48,000-case bit, warning, errno and exception-flag differential
failed. An incomplete exponent alone does not exclude signed zeros
or subnormals. A later proof would need to include those cases or
select the exact original bits explicitly. No code from this trial
was retained.

### Frequent rejection in libc++ bounded integer draws

For bounded widths that reject at least about a sixteenth of masked
draws, advance the result pointer only after an accepted draw. A rejected
value writes the lower bound to the still-unused result slot. Keep the
loop with conditional rejection near a power-of-two width. On Theburrow
with Apple Clang 21.0.0, 1,024 width-100 draws fell from 8.04 to 5.26 µs
and reached 1.60× NumPy. Width 129 went from 18.86 to 8.04 µs (2.06×).
The 32,768-element width-100 case fell from 251.54 to 162.00 µs (1.26×).
The isolated unconditional branchless candidate lost on the width
2^32−1 case. Retaining conditional retry for rare rejections keeps that
1,024-element comparison at 1.24× NumPy. The updated masked-draw loop
matched 11,735,865 output values against the previous build.

### Early replay of Apple vector exp

Accelerate's vvexp can report underflow even for inputs within the approved
moderate range. With Apple Clang 21.0.0 on Theburrow, 1,965 of 4,001
constant-input vvexp probes set only inexact and 518 of those differed
bitwise from scalar exp. All probes preserved preset underflow. Keep
the vector path when eligible. For a multi-block call, underflow in the
first block already requires scalar replay, so return to the existing
saved-environment fallback immediately. The 48 × 64 native exp fixture
fell from 19.73 to 8.29 µs for contiguous input and from 19.99 to 8.48 µs
for reversed input, at about 0.99× NumPy. The 96-element cases still
take one vForce block. All 11,856 differential cases matched bits,
warnings, errno, and flags, including previously vectorized inputs and
underflow in a later block.

### Buffered MT19937 draws on GCC x86-64

Share the buffered MT19937 engine with the libstdc++ 11 build on
x86-64. Use standard C++ loops for the two independent recurrence
spans and the tempering pass. Match the standard engine's result type
and retain the library distributions, including for large integer
ranges. The order and count of consumed draws stay the same.

On George2 (GCC 11.4), the 1,024-element `rand` case went from 12.37
to 3.64 µs and `uniform` from 12.45 to 3.76 µs, reaching 1.70× and
2.09× NumPy. `randint` improved from 8.42 to 4.26 µs (2.79×).
The 32,768-element `rand` case went from 386 to 111 µs. All
5,275,440 seeded results matched across four rounding modes, including
interleaved real, integer, and Boolean draws and reseeds across the
624-word refill boundary.

### Native adjacent-stride where on Apple Clang

Attempt 1 reused the typed Cython loop already selected by Clang/Linux.
On Theburrow with Apple Clang 21.0.0, the 48 × 64 int64 fixture with
contiguous input and reversed row selection fell from 5.02 to 1.45 µs
and reached 1.64× NumPy. Reversing columns as well took 5.01 → 1.80 µs
at 1.64×. All 840 bit-exact checks passed for views, dtypes, condition
layouts and float payloads. Targeted tests passed 109 cases with one
skip. The float contiguous and Boolean paths kept their existing loops.

Attempt 2 shared the existing packed 64-bit selector with the
Apple adjacent-stride float and integer cases. Load adjacent pairs
directly and swap the lanes for a negative step. The 48 × 64 int64
fixture fell from 1.48 to 0.87 µs with contiguous columns and from 1.83
to 1.05 µs with reversed columns, reaching 2.77× and 3.13× NumPy.
Float reversed columns went from 1.84 to 1.11 µs (2.94×).
The transposed-strided int64 fixture remains at 0.93×. Contiguous
float cases were 3–4% slower in these repeats and stayed above 2.3×.
All 840 bit-exact checks and the 109 targeted tests passed again,
with one skip. The original row exceeded 2×, so no third attempt ran.

### Native small exp on Theburrow

Attempt 1 combined the exact bit screening and signed-zero substitution in
an ordinary C++ loop that Apple Clang can vectorize. The 8 × 12 native
contiguous exp fixture fell from 820 to 675 ns, reaching 0.71× NumPy.
The reversed case fell from 825 to 673 ns, reaching 1.00×. The larger
cases kept the earlier first-block replay and improved by about 2–3%.
All 11,856 bit, flag, warning, and errno cases matched. Targeted tests
passed 67 cases with 33 skips. The remaining time includes the vForce
attempt and scalar replay on inputs that raise underflow. Some inputs
return distinct valid vForce bits, so skipping the vector result solely
because the array is short would change behavior. `rand` ranked lower
than NumPy by a greater margin after this improvement.

### Native mixed logical XOR on Fred Windows

Reuse the three floating-point truth values when a single float64 row
broadcasts across a packed integer or Boolean array. Classify the row
once using the original binary64 bit tests, then write three independent
comparisons per row. Preserve the final invalid exception for signaling
NaNs. Other layouts keep the original dispatch.

On Windows ARM64 with MSVC, 11 alternating batches on the fixed native
512 × 3 int64/float64 output-reuse fixture measured 2,071.7 to 753.6 ns.
NumPy measured 1,921.0 and 1,957.6 ns in the same runs, giving 0.927×
before and 2.598× after. The small case and reversed inputs retain
their prior path. The 512 × 3 float64/int64 fixture remains at 1.29×.
The 12,096-case differential matched data, errno, and exception flags
in all rounding modes, including signed zeros, both NaN classes,
subnormals, in-place Boolean outputs, and strided layouts.

### Native AVX2 variable integer shifts

On George2 (x86-64, GCC 11.4), the portable clamped signed scalar
right-shift trial fell from 1,011 to 761 ns for 1,024 pairs in an
isolated kernel. The packed AVX2 kernel took 164 ns. Its logical
shift clears out-of-range lanes. XOR with the arithmetic sign mask
around a right shift restores sign extension. Share the kernel with
scalar-left calls and shuffle each count block for reversed views.
Use the established loop for the tail and when AVX2 is unavailable.

Repeated public native right shift fell from 1,779 to 401 ns for
1,024 elements, reaching 2.16× NumPy. Reflected 48 × 64 right shift
fell from 2.83 to 0.75 µs with contiguous counts and from 3.34 to
1.16 µs with reversed counts, at 2.36× and 2.89×. The corresponding
left shifts reached 1.88× and 3.03×. All 664 comparisons matched
NumPy for boundary counts, aliasing, and supported strides.

The third trial dispatched an exact Python integer and a contiguous
int64 shift array directly to the existing kernel. On George2 the
reflected 48 × 64 left-shift case fell from 732 to 679 ns and reached
2.36× NumPy. Retain the early dispatch for left shift. The corresponding
right-shift trial rose from 740 to 830 ns and remains on its existing
entry point. Both full differential outputs matched.

On MSVC x64, reuse the AVX2 loops after checking CPUID and the OS-enabled
YMM state. Keep the instructions in an out-of-line function and clear
upper lanes before returning. For Bill Windows, six alternating native
processes put the contiguous reflected 48 × 64 left shift at 3,998 → 820
ns (4.51× NumPy) and the reversed case at 3,837 → 1,843 ns (2.18×).
The two reflected right shifts reached 4.32× and 2.59×. All 320
differential results and warning observations matched, including negative
and wide counts, tails, and strided output.

### Native random.rand on Theburrow

Attempt 1 enabled the existing portable buffered MT19937 refill with
Apple Clang 21.0.0 and libc++ 220106. The standard real distributions
and exact libc++ bounded-integer mapping still consume the same
engine words. The 1,024-element native rand case fell from 5.80 to
1.69 µs, reaching 2.21× NumPy. Uniform improved 5.85 → 1.77 µs
(2.90×) and the optimized randint width-100 case improved
5.19 → 1.54 µs (5.38×). The 32,768-element rand fixture reached
2.15×. All 12,435,360 seeded results and recorded status matched across
four rounding modes with interleaved integer, Boolean, and real draws.
The 15 random API tests passed. The original row met 2× on the first attempt.

### Native random.rand on Bill

Use buffered MT19937 refills with the exact MSVC STL 202604L distribution
mapping on Windows x64. The buffered engine retains draw order as it
crosses a refill boundary. On Bill with MSVC 14.51, six alternating
processes put `rand(1024)` at 8,011 → 5,155 ns (1.47× NumPy),
`uniform` at 8,045 → 5,390 ns (1.78×) and `randint` at 7,876 →
3,498 ns (5.92×). All 6,553,280 seeded values and recorded floating-point
status matched across four rounding modes.

Packing the x64 twist and tempering steps with SSE2 moved `rand(1024)`
from 5,154 to 2,466 ns in the next six alternating repeats, reaching
3.10× NumPy. Use a signed conversion for the final 53-bit integer,
which always fits and converts exactly. The 32,768-element rand case
reached 2.91×, and the 1,024-element uniform and randint cases reached
3.56× and 9.20×. All 6,553,280 seeded values and recorded status
matched again.

### Native Windows x64 exp

Schedule four unit-stride UCRT calls to `exp` together, preserving
argument order and handling the tail with the same scalar function.
Six alternating Bill Windows processes moved the 512 × 3 reused-output
fixture from 7.93 to 7.07 µs, reaching 1.08× NumPy. Allocating 1,024
elements fell from 5.30 to 4.70 µs. The reversed control stayed near
5.3 µs. All 8,640 result-bit, flag, warning, and errno checks matched.
The remaining cost is repeated scalar library evaluation.

### Native Apple vForce unary screening

For the native cos row, attempt 1 extended the staged exp bit screen
to the other unary operations. The 48 × 64 contiguous cos fixture
fell from 11.27 to 7.42 µs at 0.99× NumPy. Reversed cos went from
11.35 to 7.55 µs at 1.00×. Contiguous sin fell from 11.02 to
7.19 µs at 1.04× and tan went from 11.27 to 7.40 µs at 1.23×.
The 48 × 64 exp change was under 1% compared with the previous focused
build. All 25,200 bit, flag, warning, and errno cases matched across
14 unary functions. Targeted tests passed 67 cases with 33 skips.

Cos attempt 2 isolated vForce block sizes from 64 through 3,072.
For the fixture, `vvcos` alone took 3.82 µs with the current
128-element blocks and 3.74 µs with one 3,072-element block. Output
bits and flags agreed across these sizes. NumPy took 7.37 µs,
so 2× requires under 3.69 µs including validation and allocation.
Larger blocks cannot clear the target with this vector provider.
No code change was retained from the second attempt.

### Native interpolation for consecutive identity intervals

Start with identical float64 sample points and values, default endpoints,
and a query in each successive sample interval. When adjacent positive
samples have a ratio of at most two, their difference and the query offset
are exact by Sterbenz's lemma. Exclude subnormal differences and handle a
leading positive zero separately. Return the query inside an interval and
the upper endpoint for a clamped final query. This leaves the existing
search, interpolation and floating-point side effects in all other cases.

On Fred WSL ARM64 with GCC, the 1,024-element native fixture fell from
2,458.7 to 633.0 ns in focused repeats, from 1.159× to 4.681× NumPy.
Ordinary nonidentity, shuffled and periodic controls use the earlier loop.
The differential matched 18,432 value-bit, errno and FP exception flag
observations across four rounding modes, including signed zero,
subnormals, both NaN classes, and boundaries.

An earlier clamp for arbitrary exact identity interpolation reached 2.57×
NumPy but skipped the inexact exception that the existing index conversion
raises for an irregular query order. Require consecutive intervals for the
accepted shortcut so that the skipped conversion would never be reached.

### Native transposed-strided where on Theburrow

Attempt 1 selects the input address before loading a value when both
64-bit input rows have the same nonunit stride and the condition row
is contiguous. In the 48 × 64 int64 fixture, elapsed time fell from
2.606 to 0.808 µs, reaching 2.94× NumPy. The float counterpart went
from 2.603 to 0.825 µs at 2.87×. The larger 512 × 64 int64 view
reached 2.59×. Existing packed unit-stride dispatch remains in use.
All 840 bit-exact view checks passed, and targeted tests passed 109
cases with one skip. Both transposed-strided rows met 2× on the first attempt.

### Native scalar comparisons with a reused output

Broadcast the scalar once in the packed x86-64 comparison kernel and
keep the existing store format. When MXCSR unmasks an exception, use
the existing sequential loop. On George2 (GCC 11.4), reused 512 × 3
`not_equal` fell from 1,243 to 309 ns, reaching 2.36× NumPy. `equal`
fell from 1,093 to 307 ns (2.35×). All six comparison operations
reached 2.04–2.36×. Short inputs stayed near their earlier times.
All 8,064 differential result and status observations matched across
four rounding modes, including both NaN classes, subnormals, signed
zeros, reversed views, and both operand orders.

### Bitwise arithmetic on fully reversed arrays

A fully reversed contiguous array can use one backwards unit-stride
loop. This avoids recalculating its offset for every row. On George2
(GCC 11.4), the native 48 × 64 reflected XOR fell from 4.14 to
1.60 µs, reaching 1.90× NumPy in the first trial. The 513 × 65 case
fell from 42.07 to 16.12 µs. Row-only reversal and stepped columns
kept their existing paths. Focused checks matched NumPy for integer
and Boolean arrays across ranks and scalar types.

The second trial used a packed x86-64 load and swapped the two
64-bit lanes before applying the scalar operation. The repeated
48 × 64 fully reversed call fell from 1.64 to 1.26 µs, reaching
2.33× NumPy. The 513 × 65 case fell from 16.20 to 13.27 µs.
All bitwise view checks matched the previous output.

### Identity calls and Python list export on Fluffy

Three native identity-conversion trials covered out-of-line conversion,
a direct builtin call, and a fixed one-dimensional contiguity check.
Calls stayed near parity. The 1,024-element asarray fixture measured
about 64 ns for NumPy. A minimal builtin identity control in the same
harness took 58–63 ns, against about 32 ns for a 2× target. The explicit
copy=False cases also stayed near parity. The trials did not justify
changing the existing API entry points.

For 1,024 rows of three float64 values, batching row allocations reduced
a focused contiguous export from 85.43 to 83.23 µs but slowed the
32,768-row reversed case. An explicit contiguous addressing loop took
84.35 µs. Boxing the same 3,072 unique float values into one flat tuple
alone took 46.69 µs, exceeding the roughly 44 µs target for the full
nested export. Keep the existing list conversion.

The length slot was already one field read. In a direct timing loop,
Fluffy measured about 14 ns for nvarray, NumPy, list, tuple, and range.
The contiguous 1,024-value `tobytes` copy primitive alone took 169 ns
against a 96 ns target. None of the three export variants helped enough
to retain. A direct int64 iterator path on the third reversed-iteration
trial reduced 1,024 values from 7.46 to 5.12 µs (4.30× NumPy). Three
values stayed near 0.2 µs and below 2×. The iterator still reads current
source dimensions and offsets when the array is reinitialized.

### Native glibc scalar remainder on bounded ratios

With finite, same-sign normal inputs and a magnitude ratio below four,
remove up to two exact multiples of the divisor using Sterbenz's lemma.
Select the subtrahend before subtracting and set the result sign from the
divisor, including exact zero. Keep scalar libm outside this screened
range. The path is enabled for native glibc builds, where the screened
scalar remainder leaves the same floating-point flags.

On George2 (GCC 11.4), 512 × 3 output-reuse remainder by 0.3 went from
14.81 to 2.61 µs (4.62× NumPy). The 32,768-element case went from 310.39
to 50.26 µs. Negative same-sign inputs gave comparable gains. The
wide-range fallback took about 2–3% longer. All 10,080 result, flag,
errno and warning observations matched across four rounding modes and
output aliasing in the differential probe.

On George2, the native SSE2 quotient loop reused this screening for
`divmod` and `floor_divide`. Match the original division, rounding and
signed-zero steps, and select signed-zero results only in the lanes that
use them. The first attempt failed negative-divisor parity because it
also copied the zero sign into neighboring nonzero quotient lanes. The
corrected loop and scalar odd tail matched 57,600 bit, flag, errno, and
warning observations. Reused 512 × 3 `divmod` by 0.3 fell from 18.83 to
5.04 µs (2.94× NumPy) and `floor_divide` from 16.35 to 4.51 µs (3.03×).
Both 32,769-element controls exceeded 3.1×. Wide-range controls remained
on the original scalar algorithm.

For native x86-64 contiguous integer `divmod`, a single unsigned 32-bit
division yields the quotient and remainder when both inputs fit and the
divisor is positive. Continue with the full signed path at the first
ineligible value. On George2 (GCC 11.4), allocating 1,024 values fell
from 13.87 to 3.04 µs (3.35× NumPy) and reused output from 13.99 to
3.22 µs (3.08×). The 3,000 differential observations cover large values,
mixed signs, integer overflow, zero divisors and output aliases.

Native x86-64 integer equality can pack both halves of an SSE2 word
comparison. AVX2 compares in full 64-bit lanes, then packs 16 outputs
with the detected feature and OS state already used for variable shifts.
On George2 (GCC 11.4), SSE2 first moved 1,024-value equality from about
666 to 421 ns. AVX2 reduced it to 283–285 ns, reaching 1.97–2.01× NumPy
for equality and 2.11–2.13× for inequality. The 32,768-element controls
improved from about 17.5 to 8.8–9.2 µs. Pairwise tests covered mismatches
in the low and high words, strided and reversed views, and block tails.
The third trial allocated known-size vector outputs directly. On George2
the 1,024-element `equal` and `not_equal` calls measured 277 and 278 ns,
reaching 2.13× and 2.16× NumPy.

### Stride-two slice assignment

Check short exact slice steps through the integer C API. For disjoint
same-dtype assignments, unroll four independent stores when the selected
destination columns have step two or minus two and the input columns are
contiguous. Keep the generic path for broadcast values, external backing,
overlapping storage, and unsupported strides. On Fluffy (GCC 13.3), the
48 × 64 reversed Boolean assignment fell from 397 to 227 ns (2.09×
NumPy), and the float64 case from 417 to 227 ns (2.23×). All six wide
dtype and layout controls reached 2.09–2.43×. The 8 × 12 fixed cases took
about 91 ns in repeated calls. All 2,100 slice and alias observations matched.

### Native ARM64 column extrema

Use the packed ARM64 minimum and maximum instructions in row order for
wide axis-0 float64 reductions. Screen the result for NaNs and restore
the incoming floating-point status before restarting with the scalar
path. If an extremum is zero, recover the sign of the first zero in its
column. The FPCR guard retains the existing kernel for unusual modes.

On Fluffy (GCC 13.3), 48 × 64 `amin` fell from 2,057 to 859 ns
(2.86× NumPy) and `amax` from 2,183 to 808 ns (2.81×). Both reversed
cases exceeded 3.1× and the 65-column controls improved. The 512 × 64
contiguous controls fell from about 20 to 6.3 µs and remained below 2×.
All 1,728 bit, flag, and warning observations matched, including signed
zero, subnormal, NaN, odd widths, and strided output.

The existing ARM64 integer axis-0 mean loop can also serve Linux and
macOS under the default FPCR. It converts int64 values and adds each
column in the original row order, avoiding a full float64 array copy.
On Fluffy (GCC 13.3), the 48 × 64 contiguous fixture fell from 3.36 to
0.82 µs (5.47× NumPy) and its reversed counterpart reached 5.51×. The
512 × 64 controls improved about 2.1× in nvarray runtime, with ratios of
1.20× contiguous and 1.52× reversed. The 1,024 differential observations
matched across mixed signs, extreme integers, rounding modes, and strides.

### Native integer power-of-two column divisors

For glibc x86-64 mixed float64/int64 floor division, resolve reused
positive power-of-two divisors once per broadcast column. Bound the
source so division by the largest supported power of two stays normal,
and use glibc floor on the exact product. Keep the original path for
any ineligible column or element. George2 with GCC 11.4 measured
20.56 → 5.44 µs (3.80× NumPy) for the 512 × 3 contiguous fixture and
20.12 → 5.69 µs (3.21×) for reversed input and strided output. All
13,440 bit, status, errno, and warning observations matched. The third
trial accepted the full upper range of finite inputs, recovering the
speedup on the wide control. Non-power-of-two controls took about 3–7%
longer and remain on the scalar kernel.

The same screened proof applies on Apple ARM64 under the default FPCR.
Move the fast-path entry outside the general mixed loop. On Theburrow
(Apple Clang), 512 × 3 floor divide fell from 7.56 to 2.19 µs (3.84×
NumPy) and the reversed strided-output case reached 3.86×. Moving the
entry point recovered a 6–8% nonbinary-divisor slowdown from the first
trial. All 12,000 exact observations and 589 targeted tests passed.

### Native ARM64 Linux trunc and arctan

For disjoint contiguous `trunc` outputs, use the existing FRINTZ loop
under the default ARM64 floating-point controls. Read FPSR directly and
restore it before falling back when a signaling NaN raises invalid. On
Fred WSL (GCC 13.3), a packed scan and fill regressed, then direct FPSR
verification reduced the reused 512 × 3 row from 227 to 189 ns. Direct
dispatch and an eight-value block reduced it again to 174 ns (1.80×
NumPy). Each accepted revision matched 6,864 differential observations.

For glibc vector `arctan`, bounded finite nonzero input guarantees
inexact in the selected range. The native range check avoids a second
pass for status in that case. The reused row fell from 2.909 to 2.639 µs
on Fred WSL (1.59× NumPy), with 4,368 bit and status observations
matching. The raw libmvec call took 2.318 µs against a 2.102 µs target
for the whole call.

The same screen proved safe for positive normal `log1p` inputs and
reduced the reused-output row from 3.784 to 3.238 µs on Fred WSL.
Two timing batches measured 2.04× and 2.00×. Early range checks recovered
the special-input control performance to within about 1.5% of baseline.
All 4,368 differential checks matched.

### Native Apple vecdot and binary-scale divmod

On Theburrow (Apple Clang), two lanes holding independent three-column
dot products preserve each row's multiply and add order. Keep the range
check and prohibit fused multiply-add so bits and flags stay the same.
The reused 512 × 3 row fell from 3.139 to 1.017 µs (3.12× NumPy), with
all 6,552 differential observations matching. The `axes` and `keepdims`
case reached 2.85×.

Reuse the existing exact ARM64 scale implementation on Darwin when the
scalar divisor is a supported power of two. Partial-output `divmod` by
two fell from 6.862 to 1.232 µs (6.17× NumPy). All 55,440 result-bit,
float-status, errno, and warning observations matched.

The native Apple screened scalar extrema reached 2.52–2.53× NumPy in
the full report. An incomplete combined exponent proves there are no
NaNs in a block. Route ambiguous blocks through the exact classification
loop and stop screening after repeated ambiguity. On Theburrow, the
512 × 3 `minimum` and `maximum` controls both fell from about 823 to
325 ns, with 51,840 matching bit, status, and warning observations. The
wide exponent controls remained about 4–5% slower.

Reversed Apple `log`, `log2`, and `log10` keep the scalar provider's bits.
Use an exact bit comparison to prove a repeated period before replaying
it, then use the existing scalar repeat cache when no period matches.
The new native 48 × 64 report measured 4.55×, 4.63×, and 4.98× NumPy.
The 7,200 differential observations matched, and distinct-input controls
were within 3%. The existing bounded mixed-power cache also applies on
Apple ARM64. The two 512 × 3 float64/int64 layouts reached 2.93× in the
full report. The opposite dtype order reached 3.31–3.79×.

### Native ARM64 bounded integer matrix multiplication

For a three-row left operand, pack both inputs to int16 after proving
each magnitude is at most 4,095. At a contraction length of up to 128,
every partial sum fits int32, so the native widening multiply-add can
produce the exact int64 output. Fall back to the existing modular path
at any unsupported shape, stride or value. The reflected 48 × 64
contiguous and reversed rows measured 3.36× NumPy on Fred WSL, 3.63× on
Fred Windows, and 4.38–4.56× on Theburrow in the full native reports.
Fred WSL matched 1,299 differential products, including negative strides
and out-of-bound values.

### Native x86-64 floating column sums and products

Use the compiler to vectorize across columns while preserving the row
order of each sum or product. With masked traps and independent output,
detect a NaN result and rerun the scalar fold to preserve NaN payload
selection. An initial unchecked packed trial changed results for columns
with several NaN payloads, and a full input scan reduced those gains.
The result-only scan matched all 6,528 expanded differential observations
on Bill (MSVC 14.51). The native 48 × 64 sum fell from 3.91 to 0.98 µs
(3.73× NumPy), and product reached 3.72×. Both-axis-reversed controls
remained essentially unchanged.

### Native Boolean sums from float inputs

For contiguous batches of three columns reduced over the middle axis,
convert each float to truth in the Boolean sum loop. Reuse the existing
guard for masked floating-point traps so reordering comparisons does not
change trap behavior. On Bill (MSVC 14.51), the 512 × 4 × 3 function
fell from 69.08 to 3.50 µs (20.39× NumPy), and the method reached 20.01×.
The dtype and layout controls stayed within 2%. All 14,400 exact parity
observations matched.

### Native reused-output math on Bill

For bounded same-sign divmod on Windows x64, confirm UCRT's scalar
division or remainder call sets inexact before taking the exact packed
two-subtraction path. An already-set inexact bit also permits the path.
On Bill (MSVC 14.51), reuse for 512 × 3 values divided by 0.3 fell from
22.77 to 4.04 µs (5.47× NumPy). Allocating positive and negative controls
reached 6.05× and 5.74×. All 14,000 differential observations matched.

Group contiguous UCRT arcsine, cosine, and arccosine evaluations without
changing evaluation order. On Bill, reused arcsine fell from 10.40 to
9.69 µs (1.04× NumPy), arccosine from 9.87 to 8.63 µs (1.12×), and
cosine from 5.33 to 3.96 µs (1.24× after two changes). Each 8,640-case
bit, warning, errno, and floating status comparison matched.

For reversed UCRT sine, cosine, tangent, and arccosine, prove a repeated
period before replaying scalar results. On Bill, 48 × 64 cosine fell
from 10.13 to 2.74 µs (3.84× NumPy). Sine, tangent, and arccosine reached
4.54×, 4.99×, and 6.91×. All 6,144 exact parity observations matched.
Distinct reversed cosine and tangent ran 4–5% slower when the period
test failed.

### Sparse meshgrid from two contiguous vectors

Create the two singleton-dimension views directly for `copy=False`,
using the source offset and its existing storage permissions. On Bill
(MSVC 14.51), the 8- and 2-element sparse fixture fell from 870 to 339 ns
(4.06× NumPy), and the larger case reached 3.98×. The strided and copying
controls stayed within 1%. All 1,872 observations matched, and focused
coverage includes offset, read-only, and empty vectors.

### Native ARM64 sign and Boolean indexing

For disjoint `sign` buffers, store the ordinary integer-bit results and
check each completed block for a possible NaN. Restart the original loop
at the first ambiguous block. The 512 × 3 row on Fluffy went from 738 to
429 ns (2.15× NumPy) and measured 2.00× in the full native run. The wide
512-row control took 704 → 780 ns. In-place and NaN cases were included
in 7,680 matching observations.

Use the existing NEON Boolean gather on Linux ARM64 as well as Windows.
On Fred WSL, 48 × 64 reversed int64 Boolean indexing fell from 2.73 to
1.00 µs (3.75× NumPy). Float64 and Boolean reached 3.77× and 4.54×.
The 1,872 exact raw-bit, view, and status observations matched.

### Native small integer histograms

Count up to 64 distinct bin indices in four independent local histograms
while validating the input. For a verified repeated input, count its first
period and the tail instead. Keep the existing path for weights and for
values outside the local histogram. On George2 (GCC 11.4), 1,024 repeated
values fell from 1.75 µs to 317 ns (4.19× NumPy), and random small-bin
values reached 1.97×. The 32,768-element controls reached 6.03× for the
repeated input and 2.27× for random small bins. All 12,150 differential
observations matched.

### Native ARM64 hypot and scalar remainder

On Windows ARM64, the screened UCRT `hypot` path rounds the left square,
fuses the right square, then takes the square root. Keep the original
provider for exceptional or out-of-range inputs. On Fred Windows, the
native reused 512 × 3 row measured 5.37× NumPy and all 11,616 exact
observations matched in focused runs.

The exact bounded scalar-remainder kernel also applies under the default
Apple FPCR. Theburrow's reused 512 × 3 row by 0.3 reached 6.30× NumPy
in the full report, with 23,040 exact focused observations. The mixed-sign
control stayed within 0.1% and wide controls within 1.6% of baseline.

### Validate broadcast output without a temporary shape

When a supplied output matches one operand, validate the other operand
against the cached dimensions. Keep the existing checked element count
and the full shape computation for other broadcasts. Read the dtype
from the two already-validated nvarrays. On Fluffy (GCC 13.3), reused
8 × 3 reversed int64 subtract fell from 309 to 154 ns (3.17× NumPy) in
focused repeats and reached 2.00× in the full native report. The
1,440 differential observations matched, including incompatible shapes,
wrapped outputs, and mixed dtypes. The oversized read-only broadcast
still raises the original overflow error.

### Native glibc mixed remainder by binary columns

Reuse the exact binary-scale check for positive power-of-two integer
divisors. Reconstruct the remainder from the exact scaled integer
quotient and recover positive zero. The native George2 full report
measured 2.50× for the 512 × 3 contiguous float64/int64 row and 2.35×
with reversed input and strided output. Odd-divisor controls retained
the scalar kernel. All 13,440 exact result and status observations matched.

### Native x86 scalar floating extrema

On George2 (Linux, GCC), enable the screened SSE2 scalar path under
default MXCSR and use AVX2 for larger contiguous arrays. An incomplete
bitwise OR of the exponent fields proves that a block has no NaNs or
infinities. When the proof fails, resume at that block with the SSE2 and
scalar rules for payloads, signaling NaNs, and signed-zero ties. SSE2
alone and a narrower block screen both missed the 2× target. The third
trial changed the reused 512 × 3 minimum and maximum from 1,620 and
1,576 ns to 454 and 418 ns (3.08× and 3.30× NumPy). The focused wide
controls reached 2.06× and 2.09×. Sparse-NaN rows remained below 2×.
All 28,224 focused result and status observations matched.

### Native ARM64 float subtraction into fresh storage

Keep the packed subtraction under default FPCR on Linux. Read FPSR after
the packed loop and restore it before retrying through the ordinary
warning path when invalid or overflow is raised. The speculative writes
go into the new result, so replay works even when the operands are views.
On Fluffy (GCC 13.3), adding the loop alone improved 1,024 finite values
from 478 to 259 ns. Moving the existing contiguous float arithmetic
dispatch earlier and allocating 1D results from the known length brought
that case to 206 ns (2.08× NumPy) in the second trial. The 1,024-element
quiet-NaN and reversed controls were both 1.92×. Large finite arrays
remained close to parity. The 3,024 exact observations matched, including
exceptional inputs and nondefault rounding.

### Bill native periodic unary and packed truth

On Bill (MSVC, UCRT), use the existing native unary provider for one
exact bitwise period, then copy its results. Repeated 1,024-element
arcsinh took 1.08 µs on the integrated build. Full-report arcsinh, log,
and exp use distinct inputs, and the repeated-control gains do not
apply to those rows. Reversed 48 × 64 trig uses repeated input and
reached 7–10× in the full report. Bounded UCRT paired divmod and power
reached 3.26× and 2.09×. Reuse the packed truth classification for scalar
logical XOR and invert its bytes for a true scalar. The focused 512 × 3
case took 0.42 µs versus 3.20 µs (7.91×), with 21,504 exact observations.

### Native short x86 glibc unary calls

For a complete vector batch with no scalar tail, let libmvec handle its
own FP state before the outer warning path. Keep the same symbols and
lane selection. On George2 (GCC, glibc 2.35), reused 8 × 3 exp and log
fell from 482 and 481 ns to 345 and 355 ns. Direct x87 and MXCSR
save/restore under default controls reduced those to 258 and 262 ns
(1.67× and 1.66× NumPy). Reused expm1 and log10 reached 2.02× and
2.17×. All 114,048 observations matched across the two trials, including
rounding modes, existing exception flags, exceptional inputs, and aliases.

### Native fixed-width stack and mirrored addition

Validate shape, dtype, and aliases once before copying the two
three-column inputs to an axis-1 stack result. Fixed-size copies on
Theburrow (Apple Clang) brought the reused 512 × 3 case from 4.88 to
1.12 µs in focus and 5.39× NumPy in the native chart. Walking the cached
physical strides brought the strided control from 8.72 to 0.98 µs
(5.45×). All 9,000 bitwise checks and 71 targeted tests passed for the
strided extension.

Fully mirrored float rows can share one sum per opposing pair under
default FPCR. Check for paired NaNs in the calculation and replay the
original operand order when their payloads could differ. In focus, the
48 × 64 case fell from 1.52 to 0.84 µs (1.88×), also with a late NaN.
The 192 × 512 control regressed before capping the path at 8,192 elements.
The native chart measured 1.56× for the forward function row and 2.78×
for the reversed layout; all 3,696 observations matched.

### Native packed reversed Boolean comparisons and logarithm bounds

On Fred WSL (GCC 13.3), reuse the ARM64 Boolean comparisons and reverse
the result bytes for two backwards unit-stride rows. The 48 × 64 less
function and operator reached 6.02× and 6.27× after keeping the transposed
control on the original loop. All 1,241 parity records and 72 targeted
tests passed. A packed range check preserves the same glibc logarithm
provider for positive inputs. The fixed 8 × 12 and 48 × 64 log2 cases
reached 2.17–2.27× and 2.50–2.53× in focused repeats. The large reversed
log/log10 scalar controls were 7–9% slower, and the 29,376 differential
records and 731 targeted tests passed.

### Native mixed glibc power, packed sign, and short column selection

On George2, the shared exact column power cache applies to the glibc
scalar provider under default x87 and SSE controls. It keeps the existing
evaluation order for exceptional pairs. The 512 × 3 repeated fixtures
fell from 28.4–29.0 µs to 4.62–6.33 µs (4.30–5.56× NumPy). Distinct
512-row controls took 0.6–1.0% more time. All 7,680 differential
observations matched, including output aliasing and nondefault rounding.

On Bill, combine the x64 ordinary exponent proof with sign stores and
revisit any exceptional block. Reused 512 × 3 sign moved from 1,285 to
616 ns (2.57×) with 8,192 exact observations and 2.19× in the full
report. The mixed-zero control took 48 ns longer.

For short axis-1 take into a disjoint output, validate every index before
writing and reuse the fixed-width column copy loop. On Theburrow the
list fixture went from 470 to 96 ns (9.89×), and extending the same
path to signed-stride native index arrays took an eight-row control
from 378 to 94 ns (8.89×). The latter trial matched 25,650 exact
observations and passed 166 targeted tests.

For Fluffy's short bounded log1p, keep the same scalar and vector pair
selection. A packed range check and short direct loop shortened the
8 × 12 allocating fixture from 514 to 476 ns in focus. The full
native chart reached 1.20× from 1.13×. Grouping four consecutive pairs
did not improve repeat timing. All 26,400 differential records matched
for each attempt.

### Counted integer conversion and native x64 vector dot

For an explicitly counted integer iterator, consume exact Python integers
with the usual iterator protocol and write through the native int64
pointer. Use the compact-integer accessor when available, with checked
conversion for wide values. Pass the first non-exact item through the
original conversion and resume from the same iterator position. Fluffy's
512- and 1,024-element range fixtures reached 3.77× NumPy in the full
report. Bill reached 3.12× and 3.37×, and Theburrow 3.64× and 3.78×.
All 294 focused checks matched, including early exhaustion, custom
conversion and iteration errors, overflow, and remaining iterator state.

For contiguous x64 float64 vecdot, multiply with separate rounding and
accumulate directly in the existing eight-lane pairwise sum tree. The
first stack-block product loop improved 1,024 elements to 1.06× and
slowed larger arrays. The AVX2 trial matched all 5,808 records, restored
MXCSR before replaying exceptional results, and reached 2.88× in the
George2 full report. The focused 16,384-element row improved from 9.74
to 3.58 µs and remained at 1.18× NumPy. The independent x64 three-column
path reached 6.94× in Bill's full reused-output row.

### Broadcast XOR and small native ARM64 masks

When a broadcast integer row has one truth value across its three
columns, apply the same packed scalar XOR test to the floating operand.
Use physical order for backwards float inputs and scatter to logical
order for a strided output. George2's full 512 × 3 float64/int64 rows
reached 2.62× contiguous and 2.28× reversed with strided output.
All 13,440 observations matched. Mixed-truth rows still use the ordinary
broadcast loop.

Use the existing packed ARM64 mask gather for smaller two-dimensional
strided views, retaining the mask snapshot and allocating the already
known vector length directly. Fluffy's transposed 8 × 12 source fell
from 171 to 117 ns in focus and reached 1.75× in the full report.
All 1,680 checks matched, including input ranks one through four and
imported noncanonical Boolean mask bytes.

### Native x64 bounded reflected integer matrix multiplication

For a three-row left operand, the existing signed 16-bit bounds also
permit AVX2 pairwise multiply-add into signed 32-bit column sums.
Widen the final columns to int64 and store in the requested order. Keep
the original modular multiplication for shapes and values outside the
packed domain. George2's 3 × 48 by 48 × 64 native cases reached 3.40×
contiguous and 3.39× reversed. All 1,728 parity observations matched,
including large magnitudes and signed strides.

### Zero-filled allocation trials on Fluffy

Explicit NEON zero stores took 176 ns for 1,024 float64 values versus
143 ns with the existing allocator and libc clear. A second trial used
64-byte aligned cache zeroing when the hardware ID reported a permitted
64-byte granule. Its 1,024 float64 result improved in some repeats,
but 512 floats took 204 versus 120 ns and the 1,024-element int64 case
also regressed. The third trial reused the existing storage descriptor
instead of recomputing it, with 149 versus 144 ns for 1,024 floats.
All trials passed zero fill of dirty cached storage, exported lifetime,
and rank-one through rank-four shape checks. The measured empty
allocation used about 95–100 ns, nearly the whole 2× budget for zeros.
[Arm cache-zero instruction](https://support.arm.com/documentation/ddi0601/2024-06/AArch64-Instructions/DC-ZVA--Data-Cache-Zero-by-VA?lang=en)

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

Bill Windows can use the same bounded power-of-two calculation with
SSE4.1 and the default MXCSR controls. Test the UCRT inexact flag before
replacing its remainder calls and preserve the divisor sign on zero.
Six alternating native processes with MSVC 14.51 put 512 × 3
partial-output `divmod` from 19.49 to 3.17 µs (5.78× NumPy).
Allocating `divmod` reached 6.58× and the corresponding power-of-two
`floor_divide` reached 9.88×. General scalar `floor_divide` by 0.3
rose from 22.03 to 23.09 µs while its paired `divmod` stayed near 24 µs.
All 5,760 result-bit, flag, warning, and errno observations matched.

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
The full extension still needs a macOS SDK build and a native run. Retain
Accelerate vForce for macOS transcendental calls and keep the scalar-library
division and power alternatives under their existing platform guards until
Darwin's numerical and exception behavior is measured.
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

For native x86-64 double comparisons, retain the existing packed predicates
and compact their masks in vector registers. Shuffle duplicate 32-bit
words before packing to Boolean bytes, avoiding a round trip through an
integer bitmask. Six alternating Bill Windows processes with MSVC 14.51
put allocating 1,024-element `not_equal` at 981 → 376 ns (2.055× NumPy).
`less_equal` reached 2.031×, and four other array comparisons reached
1.86–1.93×. The reused `not_equal` fixture improved from 930 to 420 ns
(1.62×). All 20,736 differential observations matched the baseline
across the six comparisons, four rounding modes, signed zeros, subnormal
values, NaNs, reversed input and strided output.

Native x86-64 `isinf` and `isfinite` can use the same vector-register
packing with their existing comparison predicates. Skip floating
comparisons for a screened normal prefix. On Bill with MSVC 14.51,
six alternating processes put 512 × 3 reused `isinf` at 802 → 421 ns
(1.70× NumPy), allocated 1,024 `isinf` at 535 → 285 ns (2.51×),
and allocated 1,024 `isfinite` at 685 → 380 ns (1.77×). All 17,280
parity observations matched, including subnormal inputs, NaNs, flags,
directed rounding, and strided outputs.

An AND and OR of 64 binary64 words can establish a shared exponent bit
and a missing exponent bit before the eight-element normal screen.
Repeats on Bill moved reused `isinf` from 422 to 376 ns (1.91× NumPy)
and reused `isfinite` from 402 to 366 ns (1.92×). No differential
observations changed.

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
    while retaining safe general paths when input arrays have different dtypes
    or overlap. Each input array has one storage dtype.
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

Reuse one stack row for the floating conversion and squared deviations of
contiguous 2D int64 `std` at the default correction. Keep the established
sum tree and separate difference rounding. For 17–128 columns, restricting
magnitudes to 2^45 makes the initial conversions and row sums exact. Use
the established path for other magnitudes, directed rounding and modes
with enabled traps.

On Bill with MSVC 14.51, the first broader trial reduced the 48 × 64
keepdims case from 14.16 to 4.50 µs, but 172 wide-input checks differed
in flags or result bits. The bounded nearest-rounding variant measured
14.14 → 6.00 µs in six alternating processes, at 3.76× NumPy. The
separate strided-output case improved from 15.27 to 7.01 µs. All 2,112
result, flag, warning, and errno observations matched, including values
at and outside the bound, reversed arrays, outputs, and directed modes.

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

For native x86-64 float axis-1 `prod`, interleave four independent rows
with a literal +1 or -1 stride in the C++ loop. Each row keeps its exact
multiplication order. Leave exception traps and other strides to the
original traversal. Six alternating Bill processes with MSVC 14.51 put
the reversed 48 × 64 fixture at 3,687 → 1,074 ns (4.62× NumPy). All four
forward/reversed and keepdims combinations reached 4.5–4.8×. The stride
-2 control stayed near 3.6 µs. All 3,264 differential observations matched
the previous build across four rounding modes, including underflow,
overflow, signed zeros, NaN payloads and overlapping output.

The same native x86-64 loop can interleave reversed unit-stride float
axis-1 sums while preserving the sequential order within each row.
Forward sums retain their original summation tree. On Bill with MSVC
14.51, six alternating processes put the 48 × 64 reversed case at
3,971 → 1,107 ns (3.46× NumPy), and the keepdims case reached 3.45×.
The forward-sum controls were about 5% slower and the product control
about 4% slower in that build. All 3,264 differential cases matched
the baseline in bits, flags, warnings, and errno across four modes.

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

### Native benchmark follow-up on Intel and ARM64

On George2 (Intel Linux, GCC 11.4), the short flat `take` path validates
integer indices while gathering. The `wrap` and `clip` cases handle
negative and out-of-range indices without making an intermediate index
array. The full runs measured 3.10× and 3.14× NumPy respectively after
4,704 differential checks, including large signed integers and output errors.
For 512 × 3 mixed float64/int64 floor division, integral power-of-two
columns can use exact exponent scaling with the existing IEEE behavior and
fall back for arbitrary divisors. The full native ratios were 3.81–4.11×.

For short float64-to-int64 conversions, the native cast can scan raw
magnitudes before converting when the input is contiguous, fully reversed,
or a single strided vector. The scan excludes magnitudes at or above 2^63,
including infinities and NaNs, which continue through invalid-state handling.
On George2, contiguous 8 × 3 `asarray` took 316 → 195 ns,
`ascontiguousarray` 343 → 188 ns, and `astype` 261 → 147 ns. Reversed
8 × 3 calls reached 2.12–2.33× NumPy. Strided 8 × 3 inputs retained the
fallback. The 10,800 comparison records matched for result bytes, warnings,
errno and floating-point flags over four rounding modes.

On Bill (Intel Windows, MSVC), shared AVX2 1D int64 floor division measured
3.53× and 48 × 64 axis-0 integer extrema 4.50–6.22× in full native runs.
For axis-0 integer mean, bounded partial sums are safe when every source
integer and intermediate sum is exactly representable in double. A focused
run measured 6.38× for contiguous and 6.32–6.42× for reversed layouts, with
5,376 parity records. Reusing known packed matrix layouts improved allocation
and copy about 17% at 8 × 3 and 10% at 512 × 3 on Bill. This applies to true
copies, while the labeled `copy=False` rows use identity conversion.

The first AVX2 integer invert trial improved allocation and slowed the
existing reusable direct-output path by 34%. The retained trial leaves
that path intact and packs allocations, improving the focused 1,024-element
case from 886 to 372 ns. Bill's native full report measured 2.69–2.87× for
integer invert and 2.65× for reused 512 × 3 output. All 4,224 parity records
matched. A large reused random control showed a 5.7% slower median across
overlapping timing runs, while allocation improved by 56%.

On Fred (ARM64 Windows and WSL, MSVC and GCC respectively), native ceil
and floor reuse packed rounding, with scalar handling for exceptional values.
Windows full ceil reached 2.21× and WSL full ceil 1.83×. Reusing verified
periods in ordinary integer remainder reached 2.75× on Windows and 3.39× on
WSL. A broadcast row with uniform truth values also permits a direct fill or
unary truth conversion. The focused Windows 512 × 3 mixed logical case took
1,636 → 248 ns, with 12,960 parity checks across inputs and output layouts.

On Theburrow (Apple ARM64, Clang), screening ordinary paired `atan2` inputs
in place allows the existing vForce call to process both complete vectors
without temporary staging. The 1,024-element allocating case took
5.215 → 3.197 µs in focus and measured 2.12× in the full benchmark. The focused
reuse case reached 2.08×, while the full 512 × 3 row was 1.01×. The candidate
matched 118,800 exact records and passed 125 focused tests. Paired arithmetic
for ordinary array remainder measured 5.07× in the full benchmark. For
products starting with signed zero, a bit scan accumulates signs across
finite normal and zero inputs and restarts scalar multiplication at an
exceptional block. The full Mac product measured 4.59× at module level and
3.46× as a method. On Fluffy (Linux ARM64, GCC 13.3), the same method reached
3.42×.

On Fluffy, direct views for rank-one shape identity and rank-two shapes
with an inferred singleton reduced focused call times from 512 to 90 ns
and from 628 to 120 ns, respectively. The original two-explicit-dimension
method benchmark remained around 120 ns in focus. An additional multiply
check made the ordinary row slower and was dropped. Exact one-dimensional
transpose axes reuse the same typed view. On Theburrow, `transpose(0)` took
108 → 45 ns and `transpose(-1)` took 111 → 46 ns. The default call was
35 → 34 ns, near the cost of a distinct view. Explicit axis errors, read-only
views, mutation and metadata matched across 3,888 records.

### Packed native counting, integer arithmetic, and indexing

On George2 (Intel Linux, GCC 11.4), use quiet ordered packed comparisons
for counting nonzero float64 values. Floating comparisons retain denormal
handling and count NaNs as nonzero, with the existing status behavior.
The 1,024-value case fell from 1,064 to 122 ns in focus and reached 4.83×
NumPy in the full report. All 3,120 checks matched results, errno, and
floating-point flags. Reversed and non-unit strides keep the scalar count.
The native x64 packed integer absolute value uses sign selection and
unsigned wrap for `INT64_MIN`. On George2, focused 1,024-value `abs` took
447 → 264 ns, operator `abs` took 432 → 246 ns, and wide input reached
2.30×. The 1,024-value reused output remained at 1.79× and reversed at
1.96×. All 880 exact comparisons matched.

On Fred Windows (MSVC ARM64), the `add` module call and `+` operator can
allocate an exact matching integer vector directly and enter the existing
unsigned arithmetic. Focused 1,024-value times went from 379 to 220 ns and
347 to 197 ns. The full report yielded 2.19× and 2.33×. All 448 exact
observations and 180 targeted tests passed. For negation, MSVC's generated
unsigned loop ran faster than the existing handwritten nested NEON calls.
Use this selection on MSVC ARM64. The same change increased the focused
GCC ARM64 run from 145 to 214 ns, so the explicit GNU and Clang loop stays
in use. The Windows 1,024-value `negative` and unary `-` cases reached
2.15× and 2.52× in focus, with 248 parity records.

On Fluffy (Linux ARM64, GCC 13.3), the existing packed Boolean operations
can consume reversed input lanes and write forward output. For 48 × 64
reversed rows, focused add took 2,083 → 490 ns and multiply 1,996 → 503 ns.
The native full addition ratios were 3.62× for `add` and 3.75× for `+`,
with 6,480 exact byte, layout and output-alias records. Scope reversed
vector dispatch to adjacent columns and a contiguous destination. An
initial broader dispatch slowed transposed controls.

Directly reading the fields of exact CPython slice objects avoids
intermediate references and iteration for basic two-dimensional indexing.
Preserve the original slice-index conversion, unusual-index fallback and
alias handling. Focused Fluffy 8 × 12 negative-stride assignments improved
9–22% across float64, int64 and Boolean cases. The full rows measured
1.25–1.50× and remain below 2.0×. All 3,456 result, error, alias and view
checks matched.

On Theburrow, sharing the interleaved ordered ARM64 product kernel across
rows reached 3.82–4.00× NumPy for the 48 × 64 float64 axis-1 cases. Narrow
axis-0 blocks keep four column-pair accumulators and preserve each column's
reduction order, including reversed storage. The native report measured
4.50–6.08× for sum and 3.93–5.11× for product. Using eight column pairs on
wider axes improved focused 192 × 512 forward product and sum to 1.64–1.65×
and both reversed cases to 3.74×. All 213,760 exact comparisons and 485
targeted tests passed after changing the tile size.

On Bill, preserve UCRT's incoming denormal-operand status when applying
packed reversed rint. A first packed trial matched standard exception
flags and outputs but added the denormal bit. The retained trial matched
all 9,568 observations and cut the focused reversed 48 × 64 time from
6.71 to 1.11 µs. The separate full 512 × 3 reused row stayed at 1.87×.
Packed x64 zero-product checks improved 1,024-element product from 1,101 to
410 ns in focus. The full method reached 3.10×. The early-NaN control was
8.9% slower and all 12,960 differential observations matched. Direct writes
through the uniform truth-row proof can also use strided destinations after
validating the source and destination relationship. On Bill, 512 × 3
reversed integer rows reached 3.33× for OR and 2.32× for AND in the report.
All 3,600 comparisons matched including partial alias and repeated rows.

### Native paired extrema, ordered uniqueness, shifts, and byte export

On George2 (Intel Linux, GCC 11.4), four-lane `minimum` and `maximum`
use the native right-operand selection on a tie or right NaN. A block
with a left NaN goes through the original handling. Guard the fast path
on the same MXCSR mode and leave the scalar tail unchanged. A first
trial screened both operands' magnitudes and reached 1.94× and 1.76× on
ordinary 1,024-value inputs. The saved trial took 722 → 296 ns for
`minimum` and 582 → 295 ns for `maximum`. Full native ratios were 2.53× and
2.57×, and all 11,080 value, payload, alias, warning and status
observations matched. The vectorized integer magnitude path measured
2.39–2.64× across the same-length absolute-value calls.

A contiguous vector of strictly increasing finite float64 values can
produce the default `unique` result with one scan and a copy. Use raw
binary64 order keys and collapse both zeros to an equal key. This leaves
duplicates, subnormals and exceptional values to the existing implementation.
Checking both ends prevented the first candidate's 37% penalty on a vector
with its two last values swapped. The repository's focused 1,024-value
fixture took 3,906 → 2,710 ns and reached 4.38× NumPy. The two measured
late-inversion controls in the retained candidate still took about 2–6%
longer. All 15,840 result, shape, option and floating-state records matched.

On Bill (Intel Windows, MSVC), native float axis-0 folds can process
adjacent physical columns when the logical columns are reversed. Ordered
sum and product reached 4.25–4.57× in the full report. Minimum and maximum
reached 2.84–3.93×. Per-column order and the exact-state fallback preserve
NaN selection and aliased outputs, with two independent 6,528-record
parity checks. Bounded int64 axis-1 mean fuses the ordered row arithmetic
and retains wide-input double conversion. The full 48 × 64 results were
5.11–5.28× across both layouts. One 8 × 12 control increased 3.2%.

On Fred WSL (Linux ARM64, GCC and glibc), replaying a proven bitwise
`atan` period must preserve each vector lane's partner and the scalar tail.
The full 48 × 64 ratios reached 3.27× reversed and 4.28× contiguous.
The distinct reversed timing control was 1.9% slower. All 50,760 bit,
status, warning and output-alias observations matched. On Fred Windows,
allocating int64 shifts can reuse native variable-count lanes directly.
The focused left/right module ratios were 2.02×/1.95× and operator ratios
2.27×/2.18×. The third inlining attempt did not help. The right module case
remains below the session target. All 480 exact comparisons and 488
focused tests passed.

On Theburrow (Apple ARM64, Clang), Fortran-order byte export can copy
physically dense views directly and use the existing tiled copier when
transposing dense C-order bytes. The 512 × 3 dense Fortran case took
1.186 → 0.220 µs and the 48 × 64 C-to-Fortran case took 2.148 → 0.479 µs
(2.94×). Preserve the short three-column copier ahead of the new tests.
All 8,741 checks passed, including nonpacked and reversed views. The Apple
scalar-right `atan2` output fixture still takes roughly 10 µs in the native
provider alone. Calculating `atan` of the quotient changed 261 of the
1,536 result values, so the scalar path was retained. The lazy reverse
iterator trial saved about 3 ns of setup and left the scored short
`list(reversed(array))` within timing variance.

### Verification of native norm, predicates, indexing, and residue paths

On George2 (Intel Linux, GCC 11.4), the default contiguous float64 norm
can use the existing native x64 rounded-product sum tree after a packed
proof of the original 1e150 magnitude bound. The 1,024-value report row
reached 3.84× NumPy, with focused time 1,154 → 301 ns. All 11,880 warning,
errno, status and value records matched. Reversed arrays and inputs outside
the range preserve their original fallback. Contiguous 16,384- and
262,144-value controls improved and remain below NumPy's speed.

For reversed glibc `log`, `log10` and `log2`, a fully verified bitwise
period of positive normal inputs permits replaying each result from the
same scalar provider under default MXCSR. The focused 48 × 64 rows took
18.49 → 2.31 µs for `log`, 27.49 → 2.85 µs for `log10`, and
20.07 → 2.56 µs for `log2`. Distinct or late-period mismatches keep their
original arithmetic. All 33,000 value, payload, errno, warning and status
records matched. The separate sorted `unique` probe was a different
fixture from the repeated-value `unique` full row, which stayed at 1.07×.

On Fluffy (Linux ARM64, GCC 13.3), cache a column's existing ordered norm
until a Jacobi rotation writes that column. For the batched 8 × 8
fixture, focused largest, smallest and nuclear norms improved from
10.51 to 9.31 µs, 10.39 to 9.48 µs, and 10.22 to 9.66 µs, respectively.
All 7,200 exact records matched. Staging the pair products separately
helped larger matrices and regressed 8 × 8 random controls. Caching
inverses with simplified normalization changed the raw parity digest.
The three ranked 8 × 8 rows remain below 2.0× after these trials.

For reused unary outputs, verify packed 2D layout from already validated
native dimensions and steps. On ARM64, the existing compiler-vectorized
bit union calculates the same finite prefix with less overhead than
handwritten grouped NEON loads. Fluffy's 512 × 3 focused times were
248 → 194 ns for `isfinite`, 241 → 191 ns for `isnan` and 239 → 188 ns for
`isinf`. All 19,440 exact cases matched, including mixed IEEE bit patterns
and aliasing across externally backed buffers. The focused larger cases
remain below 2.0× after three attempts.

On Bill (Intel Windows, MSVC), put exact rank-three and rank-four integer
tuple indexing inside the existing basic parser, after the lower-rank
call sites. Numeric reads improved 12–16% and writes 13–16%. The final
trial left 2D float controls within 1%, and all 92,452 values and error
records matched. A packed bitwise sign extraction improved the focused
512 × 3 reused `signbit` case from 489 to 445 ns. Full reuse was 1.54×.
A separate uniform-sign screen gave inconsistent additional gains.

On Fred WSL, the bounded ARM64 float remainder calculation reuses the
same subtraction and fallback as the existing exact platform path.
The 1,024-value full `mod` and `remainder` rows reached 3.60× and 3.61×.
Reused output reached 2.53× in focus. All 80,352 value and floating-state
checks matched, with small functions about 1–2% slower and rejected wide
controls 0.5–4.0% slower. On Fred Windows, explicit groups of native
integer `abs` instructions were faster than the compiler-vectorized
unsigned formula. The 1,024-value focused function took 326 → 191 ns and
the operator 305 → 171 ns. Reused output remained at 1.47×. All 248 exact
values and overlaps matched.

On Theburrow, short verified divisor periods permit reuse in reflected
int64 `divmod` and floor division for contiguous or fully reversed
matrices. Screen an input suffix before the full comparison so a late
period mismatch stays close to the original loop cost. The full 48 × 64
`divmod` rows reached 2.97× and 3.14×, with 9,072 exact comparisons.
For float64 `vecdot`, reuse the original product sum tree with separate
rounded multiply and addition. Screen input endpoints for common early
or late exceptions, and restore FPSR before replay if the packed path
encounters an exceptional result. The full 1,024-value row reached 3.38×.
The 16,384-value distinct control reached 1.06× in focus. All 46,080 exact
observations and 162 focused tests passed.

### Repeated native operands and validation controls

On George2, the actual 1,024-value `unique` full fixture is made of
repeated values. A bitwise proof of the float64 period permits the
existing sort and deduplication to process just the first period. Validate
that it contains finite normal values or zeros so NaNs, subnormals and
infinities still receive their established treatment. The signed zero
result still uses its first occurrence. The full row measured 17.51×
NumPy after matching all 26,400 observations. Reversed float64 `log`,
`log2` and `log10` reached 7.28×, 7.93× and 9.41× on 48 × 64, using the
unchanged scalar glibc function for each value of a proven period.

The 512-value weighted `bincount` ranked case improved from 731 to 346 ns
with register-accumulated sums for unique repeated bins and matched all
23,760 exact observations. Reversed-order, unchanged-build repeats showed
21–41% regressions for nonperiodic controls. The first two trials had used
a Windows-only floating-state helper, so they did not exercise the packed
path on Intel Linux. The third enabled it under the actual glibc guard.
The optimization was dropped due to the nonperiodic regressions.

On Fluffy, exact nonnegative integer `arange(stop)` can allocate a typed
vector and copy a read-only prepared range for lengths from 32 to 1,024.
The 1,024-value full ratio reached 3.00×, down from 478 to 208 ns in focus.
All 972 checks matched. Larger ranges and explicit start and step continue
through their ordinary loops. Reversed glibc sine and cosine can use one
even block of a proven period, keeping each value in its original vector
lane and paired with the same operand, including zeros. The 48 × 64 full
cases reached 6.61× for sine and 6.32× for cosine, with 26,400 exact checks.
Direct ARM64 scalar integer in-place modulo uses the existing exact loop.
Focused 1,024-element modulo by two fell 1,312 → 261 ns across the fixed
fixture and reached 7.56× on a wide-integer control. All 1,296 results and
exception records matched.

On Theburrow, the same prevalidated product tree can serve default
contiguous float64 `norm`. A suffix check avoids the extra full scan on
late nonfinite inputs. Full 1,024-value norm measured 2.62× on Theburrow,
3.80× on Fluffy, and 3.77× on Fred WSL. The Mac focused implementation
matched all 28,616 exact records and 314 tests. MSVC required the vecdot
lambda to capture the vectorized exponent mask explicitly. The repaired
Windows checkout passed both full native stages. Reusing typed rank-two
views in `squeeze` reduced the Mac 1 × 3 row from 193 to 67 ns in the full
benchmark (2.90×). All 4,590 view, dtype, mutation and error records
matched. Packed portable axis-0 integer extrema reached 4.38–5.20× across
the eight 48 × 64 Mac rows and retained AVX2 dispatch where available.
The 192 × 512 forward control reached 1.87×.

On Bill, the native AVX2 `vecdot` forward change was 3.41× in the full
benchmark. The isolated first implementation slowed reversed controls
12–16%. Reusing the same sum tree with reversed loads cut the 1,024-value
focused call from 2,009 to 342 ns (5.32×), with 9,720 exact comparisons.
Native float64 floor division on bounded repeated operands reached
2.39× in the full 1,024-value case. The mixed strided XOR path and the
integer-only subsequent path use the existing truth masks. Full 512 × 3
integer broadcast XOR reached 3.10× contiguous and 2.93× reversed with
strided output. The reused UCRT log1p eight-call unrolling trial matched
12,960 exact records and left the 512 × 3 timing near 1.05×, so the
previous loop was kept.

On Fred WSL, record selected offsets for short Boolean mask assignments
into compact arrays before validating count and writing the destination.
Focused 8 × 12 float64 and int64 assignments improved 20–24%, with all
2,236 parity observations matching. The full assignments remain below
2.0×. For integer-output Boolean axis-0 product, stop at the first false
value in a column. The four full 48 × 64 cases reached 3.18–4.18×. The
all-true focused control stayed near its original cost, 1.46–1.48 µs.
All 10,944 observations and 318 targeted tests matched.

### Native optimization follow-up

On George2 (Intel Linux, GCC 11.4), proving both integer operand periods
before calculating the remainder lets contiguous outputs reuse the joint
period. The 1,024-value exact fixture fell from 13.70 to 0.67 µs in the
focused run, with 12,000 matching result, floating-state and warning
observations in the combined division probe. The floating divmod
experiment went from 11.08 to 6.18 µs on the same fixture. Its first trial
stayed below 2.0×, and a separate follow-up is testing the floating path.
Reusing the native scalar power provider after proving full input periods
gave 2.16× for both `pow` and `power` in the full report. A fused AVX2
bound check and float-to-int64 conversion for reused unsafe addition
improved the 512 × 3 focus from 2,426 to 525 ns. The full report measured
4.47× at 512 × 3 and 5.70× at 8 × 3. All 25,344 checked records matched.

On Bill (Intel Windows, MSVC), a dedicated flat AVX2 concatenation cast
kept the generic and astype paths separate. The 512 × 3 focused call fell
from 1,948 to 1,194 ns and all 33,120 exact observations matched. Both
full sizes reached 2.44×. The abandoned generic cast slowed astype and
strided controls, and the intermediate call path still slowed strided
concatenation. Native SSE2 copysign uses bit masks without floating
operations. Focused 1,024-value allocation fell 2,292 → 737 ns, and reused
512 × 3 output fell 2,483 → 625 ns. All 7,680 bit, state and alias records
matched. The three-value call remained 1.78× and reversed controls showed
no material change.

On Fluffy (Linux ARM64, GCC 13.3), the ARM64 integer in-place paths can
dispatch to the positive power-of-two quotient loop without making a
temporary and enter the rank-one square directly. The focused 1,024-value
quotient fell from 539–545 ns to 314–328 ns. The full quotient reached
3.17× at 1,024 values and 2.00× at three. The full 1,024-value square
went from 1.80× to 1.90× and reached its three-attempt cap. All 1,944
focused result and exception observations matched.

On Theburrow (macOS ARM64), checked packed destinations and a native
nonzero block screen reduced Boolean output reuse overhead. The full
`logical_not` rows reached 2.32× at 8 × 3 and 3.12× at 512 × 3.
All 17,064 result and state checks matched and 1,869 targeted tests passed.

On Fred WSL (Linux ARM64), unsigned modular mirrored integer sums can
share the native operator entry for strided rows. For the transposed and
strided 48 × 64 focus the operator reached 2.96× and the module call
reached 2.55×. All 1,664 exact observations and 852 targeted tests
passed. A short Boolean slice assignment repeat already reached 2.84×.
The proposed duplicate step check removal was discarded after changing
the error order when both row and column steps were invalid.

On George2, the second and third periodic floating divmod candidates
reduced the repeated 1,024-value focus from about 9.8 to 3.1 µs and
matched 12,000 exact records. The repeated distinct controls slowed by
12–22%, so the float patch was discarded after the third attempt. The
integer remainder change independently reached 12.89–13.16× in the full
report. For default `frombuffer` of exact immutable bytes, bypass the
Python buffer storage object and keep the exporter in the existing native
pin. The first exact bytes getter made no meaningful difference. The
second took about 147 ns, and the native pin took 112–121 ns versus
163–165 ns, reaching 2.05–2.29× in focus. All 15,876 value, read-only,
mutation and error observations matched. The pin continues to retain the
exporter after deleting or reinitializing the source.

On Fluffy, the last direct rank-one in-place integer square entry slowed
the 65,536-value arbitrary-width control by 9–11% over interleaved runs.
Restoring the original square dispatch recovered 14.98 µs and preserved
the earlier narrow-vector kernel. The focused direct floor divide by a
positive power of two remained 5.13× and matched all 1,944 observations.
The final full floor divide ratio was 3.00×. Reusing the short glibc
arctan bounded proof produced 1.47× at 8 × 12 and 2.10× at 8 × 3 in
focus. The 8 × 12 full row remains 1.33× at the three-attempt cap.
The packed proof matched 26,400 arctan and 26,400 log1p checks.

On Theburrow (Apple Clang), the native absolute norm guard can avoid
compensation comparisons after bounding the input magnitudes. The first
trial changed the input-denormal flag on all-zero input with flushing
enabled. The saved packed exponent guard matched 60,768 checks and the
new flush-mode regression test. Focused 512-element time went from 824 to
682 ns, and the full ratio was 1.62×. Native compact int64 minimum and
maximum now allocate and reuse output through the same packed compare.
Focused 1,024-element allocation fell 327 → 203 ns and reused output
fell 617 → 209 ns. Full ratios were 2.21× and 2.22×. All 1,084 parity
observations and 1,894 targeted tests passed, including shifted aliases.

On Bill, packed SSE2 copysign reached 3.60× for 1,024-value allocation
and 6.13× for 512 × 3 reused output in round40. Direct traversal for tiny
float vectors reached 2.39× in the next full report. Reusing the scalar
output loop for allocation reduced the three-value case from about
1,660 to 134–137 ns and the 1,024-value case from about 2,040 to
407–418 ns. All 31,680 scalar parity observations matched. Native x64
packed where masks reached 4.92× for Boolean reversed 48 × 64, 4.00× for
int64 and 3.82× for float64, with 2,772 exact checks. The third packed
directed-rounding trial matched 30,912 observations, but the forward
rint control repeatedly slowed by 10–14%, so it was discarded.

On Fred WSL, a compact two-dimensional destination with both axes
reversed can copy independent contiguous sources through one flat reverse
loop. Focused 48 × 64 assignment was 4.27× Boolean, 2.21× int64 and
2.20× float64. All 7,848 observations and 1,755 targeted tests matched.
Sparse slicing has a separate fixture and dispatch. Reusing a verified
joint integer period for 1,024-value modular exponentiation matched
1,440 observations, including wraparound, negative exponent errors and
aliases. Full allocating integer power rows reached 2.58–2.71× on Fred
Windows and 2.78–3.66× on Fred WSL. Reused WSL output remains around 1.40×
in focus.

Native x64 integer multiplication can compute the low 64 bits with
packed low-word products and cross terms. The upper partial product
does not affect the result. On George2 the first version's 1,024-value
fixture took 565 → 319 ns for the module call and 537 → 295 ns for the
operator. Full ratios were 2.09× and 2.28×. All 1,056 exact records
matched, including signed overflow, negative strides and empty inputs.
The wide allocating control improved less, and reused output needs its
own path.

On Bill, reuse the validated destination for scalar integer bitwise
operations and preserve overflow validation before checking a read-only
destination. The first trial changed this exception order. The saved
second trial matched 11,268 checks and reached 4.05–4.59× in the full
512 × 3 rows. A separate native strided trial reached 4.11–4.21× for
reversed 1,024-value input and 2.39–2.84× at steps two and three, with
14,436 exact observations. Native compact int64 axis-0 sum uses blocked
modular row accumulation. Bill's full 48 × 64 rows reached 4.27–4.64×,
and Fluffy's reached 3.05–4.00×, across both layouts and keepdims. All
7,392 focused comparisons matched, including overflow and alias cases.

On Theburrow, use the existing direct float output route when round
normalizes to zero decimals. Full reused 8 × 3 reached 5.28× and
512 × 3 reached 3.12×. The change passed 51,658 exact records and 1,898
targeted tests. The packed mirrored int64 row sums preserve unsigned
modular arithmetic and alias handling. The 48 × 64 full contiguous
source rows reached 2.41× module and 2.56× operator, with all 5,628
focused parity observations matching. Transposed large views still
use the existing fallback.

On Fluffy, a disjoint speculative float min/max pass can defer checking
the invalid flag. The third isolated attempt used the actual fast
entry and reduced ordinary 1,024-element calls from 321–322 ns to
221–233 ns. Recomputing after a late NaN nearly doubled the 16,384
control, so the patch was discarded after the three attempts. All
11,080 exact observations matched.

On Fred WSL, the validated repeated truth-row implementation reached
2.23–2.75× across the full 512 × 3 reversed-strided integer logical
rows. The third short-row experiment improved direct 8 × 3 medians to
90–94 ns with 6,966 exact checks. The matched 20-round fixture measured
1.57–1.83×, so the short rows reached the three-attempt cap. On Fred
Windows, two finite-domain sqrt period methods matched all 77,184 FP
observations and gave no durable gain. The raw 3,072-value packed sqrt
loop took about 949 ns against a 718 ns target budget before API work.

On George2 (Intel Linux, GCC 11.4), three-value allocating float
remainder can copy the left input when both operands are same-sign finite
normals and each dividend has a smaller magnitude than its divisor. The
fresh output retains independent storage. The public call went from
333 to 142 ns in focus and reached 2.68× NumPy in the full run, with
13,500 exact result, exception and warning observations.

On Fluffy (Linux ARM64, GCC 13.3), dtype-changing NumPy import can
consume its native contiguous buffer directly. For a 512 × 3 array,
integer-to-float went from 78.0 to 1.04 µs, integer-to-Boolean from 73.8 to
0.409 µs, Boolean-to-integer from 50.3 to 0.351 µs, and float-to-integer
from 78.6 to 1.05 µs. The integer-to-float path checks that conversion is
exact, and float-to-integer keeps the Python error path for nonfinite or
out-of-range values. All 9,216 focused records matched, including checks
under nondefault rounding. NumPy remains ahead for several cast sizes.

On Fred Windows (ARM64, MSVC), the validated joint operand period lets
integer divmod compute the original scalar results once per period,
then copy the two separate outputs. Allocating 1,024-value divmod went
from 1,432 to 740 ns in focus, with 2,520 exact records and 200 targeted
tests. The full case reached 2.54× on Windows and 3.68× on Fred WSL.
On Theburrow (Apple Clang), applying the proof to allocating integer
floor division reached 2.33–2.35× in the official focused rows. A wider
suffix check reduced a tested late-defect penalty from 23% to 0.6%.
All 924 focused observations matched.

On Fred WSL (ARM64, GCC 13.3), four independent unsigned accumulators
remove the carried dependence in the large int64 dot product used by
operator matmul. The 1,024-value call took 868 to 354 ns (3.27× NumPy).
The offset and signed varied controls reached 3.26–3.33× and all 1,520
exact observations matched. Short and strided dot products retain their
existing accumulation.

On Theburrow (Apple Clang), contiguous float degrees can reuse the native
ARM FP status handling used by square, tracking overflow alone.
Computing the runtime factor directly for an exact nonzero Python float
preserves alternate math.pi handling. The reused 8 × 3 full case went
from 183 to 150 ns (1.79×). The reused 512 × 3 case went from 325 to 288 ns
(6.15×). All 41,760 value and status observations and 80 alternate
factor observations matched.

On George2 (Intel Linux, GCC 11.4), normal same-sign array remainder
with a magnitude ratio below eight can use three bounded, exact packed
subtractions. Restrict the AVX2 dispatch to fresh contiguous outputs.
The first placement in the shared scalar helper slowed reversed and
late-NaN controls by up to 27%. The isolated placement took 7,077 to
1,183 ns at 1,024 elements with 28,800 exact records. Full remainder
reached 6.81× and mod 6.07×. Reversed and reused controls stayed within
2%, and the short late-NaN control within 4%.

On Fluffy (Linux ARM64, GCC 13.3), the same checked ndarray conversion
can use existing raw copies to compact strided float64 input before
casting to int64. With one shared conversion call, 512 × 3 Fortran
went from 74.6 to 1.85 µs and the fully reversed case from 74.2 to
3.33 µs. The contiguous 65,536-value control took 36.61 and 37.05 µs.
The full functional suite passed and all 9,216 focused observations
matched. Several case ratios still favor NumPy.

On Bill (Intel Windows, MSVC 14.51), use the packed reverse copy for
concatenating 2D inputs with both axes reversed. Bill's full 512 × 3
plus 256 × 3 cases measured 2.30× for float64 and int64 and 4.40× for
Boolean. The 4,536 focused result and alias observations matched, while
broadening the path to exports caused a rank-three Boolean regression.

On Fred WSL (ARM64, GCC 13.3), pack forward short-column concatenate
with fixed widths while preserving the existing generic path. The
official 512-row focus improved from 2.00 to 1.40 µs, and full reached
2.64× on WSL and 3.60× on Windows. The 8-row WSL full remained 1.25×.
All 5,760 focused results and 109 targeted tests matched.

On Theburrow (Apple Clang), guarded packed float XOR produced
1,024 allocating values in 301 ns, down from 644 ns in the official
focus. Full reached 3.21×, and all 24,672 focused FP and result
observations matched. Single-argument rank promotion can skip the
temporary result list, including for a rank-preserving identity.
Theburrow's full atleast_1d rows reached 2.30–2.36× and atleast_2d
2.58–2.60×, including the length-three and length-1,024 fixtures.

On Fred Windows (ARM64, MSVC), a full-suite log(1.0) status check
sometimes observed a Python collection's inexact flag. Both exact
builds passed the isolated case and the 100-case status sweep. Pausing
collection within the status measurement preserved every assertion,
and the corrected full suite passed 10,930 tests and all 3,504 timed
cases.

On Bill (Intel Windows, MSVC 14.51), fuse decimal scaling, the existing
rounding operation, and unscaling for bounded contiguous float64 input.
The 512 × 3 decimals=2 fixture took 2,688 to 1,355 ns in official focus,
while all 10,264 result and FP observations matched. Full reached 3.00×
on Bill and 2.62× on George2. The three-column F-order byte export reached
1.93× on Bill with the unrolled SSE2 transpose. It matched all 8,016
focused observations and improved the wider controls by 19–25%.

On George2 (Intel Linux, GCC 11.4), use the existing native direct
integer scalar remainder loop for contiguous in-place exact int operands.
The 1,024-value case went from 8,198 to 239 ns in focus and reached
26.35× in the full benchmark. The three-value full result reached 6.54×.
All 1,656 result and exception observations matched. Extending the
existing screened short float power dispatch to glibc preserved all
25,920 value and FP records. Full three-value power and pow reached
2.39× and 2.40×.

On Fluffy (Linux ARM64, GCC 13.3), reuse already decoded short slice
steps and retain the normal bounds logic for user-defined index objects.
Disjoint same-dtype 8 × 12 negative slice assignment took 79–83 to 66–67 ns
in direct focus, with all 3,456 exact observations and 204 targeted tests
matching. Full rows remained around 1.50×. In the native square status
path, use the existing unrolled packed ARM64 multiplication loop.
Reused 512 × 3 square went from 395 to 280 ns in full (1.80×).
All 17,248 focused observations matched. A wide structure-load and
structure-store trial was slower, and the separate default-casting
shortcut gave no durable gain in the official benchmark.

On Bill (Intel Windows, MSVC 14.51), reuse packed mirrored float row
sums and preserve the original operation order for unfinished exceptional
rows. Full 48 × 64 forward add reached 2.19× public and 2.60× operator,
and reversed reached 3.53–3.86×. All 5,616 focused observations matched.
Hoist the sample placement and arithmetic case out of the linspace
sample loop when endpoint is exactly Boolean. The 512-sample array
endpoints axis-1 case took 18.48 to 1.69 µs in focus and reached 14.84×
in full. The integer dtype and retstep row reached 8.84×. All 23,760
focused observations matched.

On Fred Windows (ARM64, MSVC), validate rank-one contiguous float
divide directly for lengths 32–2,048 and replay warning-producing
cases through the original path. The 1,024-value focused operator
took 323 to 222 ns, with all 194,880 value, mode and status observations
matching. Both named full 1,024 rows reached 1.97×. Keeping the ordinary
wide dispatcher avoided the observed 4,096-element regression.

On Theburrow (Apple Clang), preserve the existing Apple vector
provider and substitute scalar calls only at screened exact log lanes.
The full 48 × 64 contiguous log2 reached 1.57× and log10 1.80×,
with 87,120 focused result and FP observations matching. On the same
machine, a pinned bytearray export shortened the default writable
frombuffer full case to about 80 ns (1.75×). The 773 focused checks
covered resizing, shared mutation and export lifetime.

On Bill (Intel Windows, MSVC 14.51), scalar prepend and append can enter
the native first-order diff loop directly and keep the existing later
passes. The 512 × 3 order-two case took 14.406 to 4.135 µs in focus and
reached 6.71× in full, with 20,491 exact observations. Use one bounded
integer row pass for variance and standard deviation, falling back for
wide values. All 38,916 differential observations matched. At 48 × 64,
the full axis-one cases reached 4.47–5.18× for variance and 4.53–4.99×
for standard deviation. Explicit contiguous vector norms of order one
and two reached 2.69× and 2.01× at 512 values. The retained fast paths
preserved 14,364 focused observations. A shared norm helper had slowed
the order-two control by 22% and was discarded.

On George2 (Intel Linux, GCC 11.4), use a screened contiguous AVX2
addition before general broadcasting. The 1,024-value fixture took
670 to 275 ns in alternating measurements and reached 2.52× in full.
The original inline placement changed an odd-length NaN payload;
isolating the fast dispatch matched all 38,400 observations and
shortened the late-NaN case. The reversed path measured about 6%
slower in focus. For fmin and fmax, preserve the original lane
selection for NaNs and signed zeros. Full 1,024-value fmin and fmax
reached 2.06× and 2.07×, with 76,800 combined observations matching.

On George2 (Intel Linux, GCC 11.4), native x87 and SSE status handling
removed the general floating-environment calls on the same short
libmvec path at 96 values. A short contiguous AVX2 range check shortened
exp from roughly 534 to 511 ns after the first change, and log from
548 to 515 ns. The two allocating rows remain near 1.7× in focused
repeats. Both log2 and log10 retained the existing provider and lane
handling. A separate full-array preflight reduced the cost of late
rejection and slowed the regular log case by 19 ns, so it was dropped.
All 105,600 observations of bits, status, errno, and warnings matched
each trial.

On Fred WSL (ARM64, GCC 13.3), evaluate a verified doubled period for
long expm1 arrays so adjacent glibc libmvec lane partners and zero-pair
scalar choices stay the same. The full 48 × 64 rows reached 5.32×
contiguous and 4.64× reversed. All 25,344 focused observations and 361
targeted tests passed. The separate 8 × 12 expm1 case remains below
2× after three attempts.

On Fred Windows (ARM64, MSVC), use packed native minimum and maximum
with a replay for signed-zero and invalid lanes. The 1,024-element
focus took 340 to 251 ns for minimum and 339 to 250 ns for maximum,
with 48,000 exact observations and 155 targeted tests passing.
A late-NaN control improved and the three-element control was
7–8 ns slower. Full reached 1.97× for minimum and 2.00× for maximum.

On Fluffy (Linux ARM64, GCC 13.3), native checked packed truncation
shortened contiguous float64-to-int64 astype at 1,024 values
from 268 to 178 ns and reached 2.08× in full. All 19,656 result and
FP observations matched. Two further Cython entry shortcuts failed
to improve the 512 × 3 asarray conversion. Fusing the existing
checked float64 scalar add and unsafe output truncation took 966
to 447 ns and reached 2.36× at 512 × 3 and 3.77× at 8 × 3 in full,
with 9,408 results and flags matching. Packed decimal scaling and
rounding took 1,482 to 965 ns in 512 × 3 focus and reached 2.18×
in full. All 10,264 exact observations matched, and alternating
zero-decimal controls stayed within 221–228 ns.

On Theburrow (Apple Clang), validated reuse for scalar-right paired
divmod reached 2.30× at 8 × 3 and 2.95× at 512 × 3 with 88,384
exact observations. Direct rank-two explicit transpose axes
reached 2.22× at both benchmark sizes and matched 2,376 layout,
lifetime, and error observations. The isolated portable repeat-by-two
loop reached 3.80× at 1,024 values, with all 38,880 focused observations
matching. Keeping the loop out of line restored the general repeat
counts that slowed with the first implementation.

On Bill (Intel Windows, MSVC 14.51), snapshot flat numeric and Boolean
selection masks as packed bits and copy selected raw lanes in order.
The first reversed-only dispatch slowed forward controls and the
wide fallback. The retained bidirectional kernel matched all 17,138
focused observations through four ranks, including shared inputs and
noncanonical Boolean bytes. Full 48 × 64 mask selection reached 4.67×
Boolean and 5.36× numeric reversed, and 7.15–7.20× contiguous.
Direct dispatch of short paired fmin and fmax reached 2.58× in
full with all 9,232 exact observations matching.

On Theburrow (Apple Clang), allocate the missing scalar divmod member
inside the existing paired operation. In the full report the 8 × 3
partial-output case reached 2.08× and 512 × 3 reached 6.89×. All
78,408 exact observations and 558 targeted cases passed, including
checks for overlapping partial outputs. An attempt to lower the
binary scaling cutoff dropped FE_INEXACT for 48 wide-ratio cases
and was discarded. The saved paired-output control remained above 2×.

On Fluffy (Linux ARM64, CPython 3.15), direct construction of
1,024 three-item int64 lists took 69.61 µs when interleaving box
creation with row creation, and 70.70 µs when allocating rows first.
The existing path took 69.84 µs. Building rows through Py_BuildValue
took 93.52 µs. Allocating the nested lists with None leaves alone
took 37.13 µs, against 37.76 µs for the entire call at 2×.
No conversion change was retained for those rows.

On Fluffy (Linux ARM64, GCC 13.3), interleave two three-column
stack inputs in packed word pairs when adding the last axis, with
independent handling for reversed rows. The 512 × 3 reported case
went from about 3.15 to 0.86 µs in alternating focus and reached
5.19× in full. The first version slowed adjacent stack axes.
Isolating the retained default dispatch restored those controls.
All 19,224 focused observations and 50 targeted tests matched.

On George2 (Intel Linux, GCC 11.4), use AVX2 quiet compares for sign
on long packed vectors. The 1,024-element mixed-zero case took
1,047 to 403 ns and reached 2.95× in full. All 21,120 result and
floating-point observations matched, including payloads, signed
zeros, and subnormals. The 512 × 3 reused full case reached 3.07×.

On Fred WSL (ARM64, GCC 13.3), extend the verified doubled native
glibc periods from expm1 to exp for long arrays. The 48 × 64 focused
contiguous case went from 5.03 to 1.43 µs, and the full contiguous
and reversed cases reached 4.49× and 3.89×. All 26,928 exact checks
and 572 targeted tests passed. The separate short exp allocation
reached 1.29× in official focus and 1.12× in full.

On Bill (Intel Windows, MSVC 14.51), include transposed-strided
48 × 64 mask selection in the packed snapshot loop, preserving
row order and retaining the existing loop for rows shorter than
a complete mask block. Full reached 5.00× float64, 5.06× int64,
and 5.43× Boolean. All 34,700 checks matched. Also skip zeros
before the first set bit on wider masks. The 8,192-value all-false
focus took 752–792 to 370–376 ns and the ordinary wide controls
stayed within 2.4%. All 48,560 observations matched.

On Fred Windows (ARM64, MSVC), load signed columns in physical
order when both column strides are minus one, and reverse the
packed Boolean result bytes. Focused 48 × 64 reversed int64 less-than
went from 2,454 to 830 ns by function, and 2,403 to 797 ns by operator.
Full reached 3.89× and 4.11×. Nonreversed controls stayed within
1.2%, all 92,160 exact observations and 337 targeted tests passed.

On Fluffy (ARM64 Linux, GCC 13.3), reuse both parts of the existing
packed power logarithm when the base array has a verified period.
Calculate the logarithm on first use in the existing vector path,
keeping scalar pairs, scalar tails, and their FP flags. In alternating
1,024-value focus the charted operands took about 4.2 to 3.0 µs.
All 15,360 exact checks and 244 targeted tests passed. Checking
the proved period and leaving scalar-heavy blocks on the existing
path restored the exact-power control timing.

On George2 (Intel Linux, GCC 11.4), reuse the packed AVX2
float64-to-int64 conversion prefix under the original astype
FP status handling. The 1,024-value method took about 740 to
490 ns in focus and reached 1.69× in full, with 26,880 exact
observations. Early state avoidance lowered focused calls to
367–383 ns, and wide valid int64 values slowed 17–21% against
the first change. Both follow-ups were dropped. The 512 × 3
asarray cast measured 1.53× in full.

On Theburrow (Apple Clang), the packed binary-scale divmod
and floor-division loop must preserve the scalar rounding
increment's inexact status on large integral quotients.
The compiler evaluates that increment before selecting the scalar
result. Including the same packed increment produced zero mismatches
in 12,800 exact checks compared with 940 before, including preservation
of pre-set flags. Official 512 × 3 partial divmod measured 1.179 µs
up from 1.138 µs, a 6.66× focused ratio. A broader guard substantially
slowed ordinary and tiny-divisor cases and was discarded.

On Bill (Intel Windows, MSVC 14.51), collect the short coordinates
directly in condition-only where, preserving the ordinary nonzero
entry points. The eight-value and 8 × 2 focus cases took 231 to 181 ns
and 374 to 302 ns, with 4,476 checks matching. Full reached 2.26× and
2.42×. The public wide nonzero and flatnonzero controls remained
within 1.9%. Reuse the two opposing rows for transposed-strided
Boolean comparisons. Focused 48 × 64 less-than by function took
2,488 to 1,269 ns and by operator 2,436 to 1,187 ns. All 22,338
observations matched and existing unit-stride controls were within 2%.

On Fred WSL (ARM64, GCC 13.3), keep the native glibc tan lane pairs
and scalar zero handling when replaying a verified doubled period.
The 48 × 64 case took 6.282 to 1.351 µs in focus. Full reached
5.31× contiguous and 4.81× reversed, with 25,344 exact and 418
targeted checks passing. The separate 8 × 12 case reached 1.33×
in full after three attempts, including the retained one-pass range
screen, whose 63,360 focused observations matched.

On Fluffy (Linux ARM64, GCC 13.3), snapshot short Boolean masks
before assignment, validate the selected count, and preserve the
existing alias handling for array values. In alternating direct
8 × 12 timings native contiguous and reversed calls took roughly
106–113 to 75–80 ns. All 2,236 focused observations and 263 targeted
cases matched across ranks and raw Boolean bytes. Full reversed
rows reached 1.75×, forward integer and Boolean 1.88× and
forward float64 2.00×.

On George2 (Intel Linux, GCC 11.4), pack native multiplication
after reserving the existing contiguous output. The 1,024-value
function focus took roughly 570 to 358 ns, and the full row
reached 2.54×. Checking the end blocks before attempting the
kernel restored the late paired-NaN case to baseline. Speculative
early allocation and full preflight trials had both substantially
slowed that control. All 33,600 exact observations and 185
targeted tests matched the retained variant.

On Fred Windows (ARM64, MSVC), load full reverse-copy blocks
through adjacent paired loads before storing the output. The
512 × 3 plus 256 × 3 focus took 1,158 to 660 ns int64 and 1,124
to 592 ns float64. Both reached 2.29× in full, with 1,728 exact
result and alias checks and 248 targeted tests passing. The
same WSL rows reached 1.70× and 1.75× respectively by float
and integer dtype. The short sinh WSL range check kept
the existing glibc provider, lowered the 8 × 12 focus from
314 to 282 ns, and reached 1.50× in full. All 63,360
observations and 442 targeted tests matched.

On Theburrow (Apple Clang), use the existing bytearray
buffer pin with a validated explicit count and offset.
Full reached 2.22× for count eight and 2.17× for count 512,
with 4,803 exact observations and 35 targeted tests matching.
Default and other buffer controls stayed within about 1 ns.
The existing ARM64 quiet truncation path can run on Darwin
with signaling-NaN replay. Reused 8 × 3 trunc reached 2.52×
in full, and reused 512 × 3 reached 1.77×. All 46,624
observations and 180 focused tests matched. Two new tests
cover the signaling-NaN replay.

On George2 (Intel Linux, GCC 11.4), use packed binary scaling
for contiguous scalar-right divmod when the divisor is an exact
power of two and the input range proves representable scaling.
The 512 × 3 partial-output case went from about 15.2 to 1.5 µs
and reached 12.13× in full. The 8 × 3 row reached 2.44×.
All 42,240 exact result, alias, warning, and FP observations
matched. Late out-of-range and non-power-of-two inputs retained
the ordinary evaluation. The separate reversed control remained
near 44 µs.

On Bill (Intel Windows, MSVC 14.51), reuse the four-accumulator
int64 extrema kernel across unit-stride physical rows, including
reversed traversal. The eight full axis-one 48 × 64 cases reached
2.24–3.08× and 13,552 exact observations matched. For mirrored
int64 ordering, isolate the allocating entry from the prior
Boolean kernel. Full reversed less-than was 3.12× and the
transposed-strided function/operator values were 2.88× and 3.22×.
The first two placements slowed Boolean controls. The retained
placement stayed within 3.9% and matched all 18,978 exact checks.

On Fluffy (ARM64 Linux, GCC 13.3), use the existing ARM64
packed equality-to-zero count after checking the FP control mode.
The 1,024-value case took 350–357 to 125 ns in alternating focus
and reached 3.17× in full. All 18,720 exact result and flag
observations matched, including signaling NaNs and directed
rounding. The reversed control stayed on the existing loop.

On Theburrow (Apple Clang), screen packed sign blocks with a
running magnitude bound to reject actual NaNs. The allocating
1,024-value full row reached 2.62×, and reused 512 × 3 reached
1.96×. Positive, signed, and late-NaN controls improved with
the final bound. All 74,464 observations and 198 focused
tests matched, including the persistent late NaN regression.

### Ordered variance and native packed arithmetic checks

On Theburrow (Apple Clang), compute default float64 variance and
standard deviation from ordered leaf sums held on the stack. Keep
the previous arithmetic order and use the existing wide path when
the stack capacity would be exceeded. The first heap-scratch trial
slowed the 65,536-value control by 70%. The retained stack variant
matched 146,880 exact observations and passed 438 targeted checks
plus three persistent summation-order cases. Full variance reached
46.72× at three values and 8.17× at 1,024. Standard deviation
reached 37.45× and 8.18× at those sizes.

On Fluffy (ARM64 Linux, GCC 13.3), share the checked packed float64
minimum and maximum loop and process 512 values per FP status
check. Across three attempts, 1,024-value focus moved from about
280–300 to 197–203 ns. Full minimum reached 2.04× and maximum
1.99×. All 26,880 exact observations and 149 targeted cases matched
in each trial, including two NaNs with different payloads, signed
zero, and mixed signs.

On George2 (Intel Linux, GCC 11.4), a one-source packed square
keeps the existing status guard and reads the input only once.
Combining it with direct allocating dispatch reached 200–229 ns
from 311 ns in the last focused comparison, and 256.7 ns (2.55×
NumPy) in the full 1,024-value row. Reused 512 × 3 reached 2.29×
in full. The three-value and reused 8 × 3 rows remain below 2×.
All 26,400 exact observations and 23 targeted checks matched.

On Bill (Intel Windows, MSVC 14.51), route typed rank-one float64
division through the checked vector entry and preserve the existing
SSE2 loop. Focus at three values moved from 212 to 130 ns and the
full row reached 2.89×. The full 1,024-value row reached 1.79×
after three attempts. The AVX2 experiment was slower. Wide and
reused controls stayed within 1.1% and all 9,456 exact observations
matched the retained variant.

On Fred WSL (ARM64 Linux, GCC 13.3), reuse proven doubled periods
for forward sine and cosine while preserving native lane alignment
and zero handling. Focused 48 × 64 cosine took 4.88 to 1.24 µs
and sine took 4.59 to 1.22 µs. Reversed controls stayed near
baseline and all 26,928 exact and 643 targeted checks matched.
Full NumPy timings for both forward rows more than doubled between
builds, so the alternating focus measurements are the better
estimate of the changes' effect.

On Theburrow (Apple Clang), the two opposing float64 comparison
rows can share packed loads for their paired results. Keep the
existing Boolean helper separate. The first placement slowed its
transposed control by 12.5%. With the isolated placement, Boolean
focused controls stayed within 2%, the 48 × 64 reversed float64
comparison reached 2.53× in full, and transposed-strided reached
2.88×. All 53,760 exact checks and 79 focused tests passed, and
two persistent cases cover an odd row count with signaling NaNs.

On George2 (Intel Linux, GCC 11.4), pack 16 `isnan` bytes per AVX2
iteration with the existing unordered comparison's FP behavior.
The integer-mask trial produced the same bytes and suppressed the
invalid flag for signaling NaNs. The retained comparison reduced
the 1,024-value focus from 397 to 245–247 ns, and 512 × 3 reuse
from 480–481 to 266–268 ns. Reversed and wide controls stayed
on their existing loops. All 10,240 exact observations and 71
focused tests passed.

On Bill (Intel Windows, MSVC 14.51), reuse the existing row-order
float64 recurrence for default axis-zero variance and standard
deviation when an integer input is exactly convertible. The first
bound check slowed a late-ineligible standard deviation by 14.9%.
Checking the packed endpoints first kept late and interior controls
within 0.7%. The retained variant matched 41,228 exact observations,
including inputs around ±2^53. Eight full 48 × 64 integer layouts
reached 4.62–4.85×. The 256 × 128 controls improved 37–42%
and stayed below 2×.

On Fred Windows (ARM64, MSVC), allocate matching float predicate
vectors directly and pack their Boolean bytes with the existing ARM64
unzip pattern. Exact period detection slowed a middle-defect control
by about 29% and was discarded. The retained packing moved the
1,024-value `isinf` focus from 306 to 240 ns and `isnan` from 309
to 239 ns, with 8,640 exact observations and 366 focused tests.
Full `isfinite` and `signbit` reached 2.02× and 2.11×. Full
`isnan` and `isinf` finished at 1.75× and 1.78× after three trials.
Use numeric narrowing for the sign-bit lane on hosts without a
known little-endian byte order.

On Fluffy (ARM64 Linux, GCC 13.3), use a rank-one float64 add
entry with a separate packed kernel and fresh output. Preserve
the existing GCC operand order for two quiet NaNs. Restore FPSR
and fall back through the existing dispatch if invalid or overflow
is raised. The first joint add/multiply trial changed a paired
NaN payload in multiplication. The second multi-register trial
slowed both paths and changed the fallback assembly's NaN order.
The isolated add variant took 272–287 to 199–203 ns in focus and
reached 1.94× at 1,024 values in full, up from 1.49×. All 23,040
exact results, warnings and flags matched on the integrated build
and 259 targeted tests passed. Enable the operand-ordered
kernel only on the tested GCC ARM64 compiler path.

On Theburrow (Apple Clang), the 512 × 3 reused sign case slowed
after the mirrored comparison change even though the normalized
instructions matched. The hot loop had crossed a 16 KiB instruction
page boundary. Isolating and aligning the Darwin loop moved the
official focused control from 662.5 to 529.2 ns (1.96×). The
1,024-value allocating control moved from 465.8 to 376.3 ns
(2.60×). The small reused case stayed 116.7 to 116.6 ns. All
74,464 observations and 198 focused tests passed.

On Fluffy (ARM64 Linux, GCC 13.3), the direct int64 add entry can
reuse the existing explicit packed loop for medium vectors. The
unbounded trial raised the 65,536-value timing along with systemwide
timing drift. Keeping the existing wide loop moved the 1,024-value
allocating check from 243–254 to 201–213 ns in alternating focus.
The full function and operator reached 2.27× and 2.32×. The
integrated build matched 759,566 exact values and the candidate
passed 422 focused tests including modular overflow and reversed
and aliased inputs.

The final George2 `isnan` trial uses two AVX2 narrowing stages
and one byte shuffle instead of assembling a mask through scalar
registers. The exact existing 1,024-value fixture took 228 to
186–187 ns in alternating runs. Full allocating 1,024 and reused
512 × 3 both reached 2.37×. All 10,240 exact observations and
71 targeted tests matched. The same revision reached 2.79×
allocating and 2.29× reused on Bill.

The native x64 mixed-float `logical_not` classifies zero and
signaling NaNs with integer operations, keeping the deferred invalid
flag. On Bill (MSVC 14.51) the 1,024-value focus took 867 to
455 ns and matched all 9,480 value, flag, warning, and alias records.
The full row reached 2.57× on Bill and 3.09× on George2 (GCC 11.4).
Bill's 8,192-value focus reached 2.03× and its existing reuse controls
stayed within 2.7%.

On George2 (Intel Linux, GCC 11.4), square in-place unsigned
integer blocks with AVX2 only while each value fits its low
32 bits. A wide value ends the prefix before any of that block
is written, and the existing scalar loop handles the rest.
Reusing the general packed multiply improved the benchmark
fixture and slowed arbitrary-width controls by up to 16%.
The retained prefix took 591–592 to 425–428 ns at 1,024 values
in focus, and 32.7 to 23.6–23.7 µs at 65,536 small values.
Full reached 3.43× at 1,024. All 3,584 exact state, value, and
alias checks matched, and 207 targeted tests passed.

On Fluffy (ARM64 Linux, GCC 13.3), the fully reversed 8 × 12
Boolean selection can pack mask bytes once and reuse the same
snapshot to allocate and gather. The pack also serves the
existing short scatter. Keeping the fast entry on fully reversed
2D values avoided the transpose overhead of the general trial.
Reversed focused cases improved 23–26%, and the integrated
alternating repeat confirmed the gain. All 3,330 exact cases
across ranks one through four, including imported noncanonical
Boolean masks, and 274 targeted tests passed. All three reversed
full rows reached 1.75× on an unchanged-build repeat.

On Fred Windows (ARM64, MSVC), reuse the existing hardware
status handling for degrees scaling while preserving the existing
square entry. The 8 × 3 reused focus took 135 to 105 ns and
all 17,280 exact observations matched. Full reached 1.66× at
8 × 3 and 3.95× at 512 × 3. A simpler layout handoff did not
improve the small case, and the third bounded range proof slowed
small reuse and wide controls.

On Fred Windows (ARM64, MSVC), paired mirrored Boolean arithmetic
also shares loads when transposed columns have nonunit stride.
Keep the existing packed unit-stride dispatch and evaluate the
odd middle row once. The 48 × 64 source focus took 1,404 to
690 ns for the function and 1,369 to 635 ns for the operator.
Full reached 2.88× and 3.29×. All 16,896 exact observations
and 411 targeted tests passed, including noncanonical Boolean
bytes in transposed views.

On Theburrow (Apple Clang), pack 16 Boolean NaN/infinity results
per iteration through the existing integer classifier. The
1,024-value focus moved from 228–229 to 215–216 ns. Early-special
and mixed inputs improved about 8%, wide mixed by 7–9%, and
finite, reversed, and late-special controls stayed within about
1%. All 36,576 exact observations and 155 targeted tests passed.
The alternate split-word load slowed the official case to 255 ns.
The table narrowing trial showed no gain independent of timing
drift. Full 1,024 `isnan` and `isinf` both reached 1.83×.
Reused 512 × 3 `isnan` reached 2.04×.

On George2 (Intel Linux, GCC 11.4), verify the bounded periods
of two matching contiguous float64 inputs, evaluate one joint
period with the existing floor loop, and copy the period's results.
Apply the proof at the fresh-output entry to preserve the existing
contiguous and reused kernels. The first two placements slowed
late-defect or distinct inputs by 6–13%. The narrower third trial
moved 1,024 known values from 7.87–7.88 to 4.10–4.17 µs and
the signed-period control from 8.06 to about 1.00 µs. Reversed,
late-defect, distinct, and reused controls stayed close. All
7,000 exact results and FP observations and 174 focused tests
matched, including shared output, NaNs, infinities, and rounding.

On Fluffy (ARM64 Linux, GCC 13.3), reuse the packed matrix
layout when allocating a short C-order float64 arcsinh result.
Use the existing bounded provider and retain the ordinary reused
entry. The direct range-only trial added little, and grouping
provider calls slowed near-boundary controls. The retained
allocating variant moved the 8 × 12 focus from 520–529 to
456–464 ns and reached 1.47× in full, up from 1.29×.
All 33,600 exact results and FP observations matched on the
integrated build. The focused suite had 445 passing cases.

On Fred WSL (ARM64 Linux, GCC 13.3), share the existing bounded
ARM64 scalar-right float64 divmod kernel. Keep the usual glibc
loop for inputs outside the checked same-sign domain. The first
placement slowed the late out-of-domain control by 13–15%.
Check the suffix first to keep that control within 1.7%.
The 512 × 3 reused full row reached 2.71×, up from 1.52×.
All 85,680 exact result, alias, warning, and FP status checks
and 260 targeted tests matched, including odd tails and partial
outputs.

On Fred Windows (ARM64, MSVC), contiguous 1,024 × 3 tolist
float64 and int64 rows took 48.97 and 45.19 µs, against 2×
budgets of 27.68 and 25.26 µs respectively. Flat float boxing
alone took 28.79–29.30 µs. Flat integer boxing left less than
0.8 µs for building 1,024 independent Python list rows. No
additional packing or row-layout variant was retained.

On George2 (Intel Linux, GCC 11.4), allocate matching rank-one
int64 extrema output directly and use the packed signed comparison
for the disjoint destination. The first placement inside the shared
kernel slowed a reused opposing-stride minimum from about 633
to 879 ns. Isolating the allocating entry restored that control
to 632–637 ns. The 1,024-value fresh-output focus moved from
563–567 to 345–371 ns. Full minimum and maximum reached 2.73×
and 2.80×. All 3,809,840 exact values matched, with 144 focused
tests passing.

For 48 × 64 Boolean axis-zero all, validate the axis once before
using the typed column fold. Bill (MSVC 14.51) forward focused
keepdims variants moved from 1,951–1,980 to 298–335 ns.
The four full forward and reversed cases reached 8.25–13.00×
on Bill and 8.17–14.55× on Theburrow. All 37,572 focused checks
matched across signed strides and Boolean truth bytes. Bill's
axis-one, any, integer and float controls stayed within 2%.
Wide all-true kept the existing full scan in the typed entry at 17.6 µs.

On Fluffy (ARM64 Linux, GCC 13.3), read the two input axis items
directly for an exact list and construct the already known short
vecdot keepdims shape without slicing and concatenating temporary
tuples. Keep custom list and axis handling on the existing path.
The 8 × 3 fixture took 388–437 to 278–280 ns in alternating
focus and reached 1.83× in full. The 512 × 3 row reached 2.29×.
All 11,664 exact result, shape, alias and FP observations matched
on the integrated build.

On Theburrow (Apple Clang), reuse validated C-order layout for
short allocating trig inputs. Compact cosine allocation moved
the 8 × 12 official focused case from 333 to 292 ns and direct
focus from 280.1 to 264.7 ns. The provider-only and redundant
check variants produced no further gain. All 25,920 exact checks,
623 targeted tests and 56 timed fixtures passed. Full contiguous
8 × 12 cosine reached 1.47× after three attempts. Preserve
vForce zero staging and the existing math dispatch.

On George2 (Intel Linux, GCC 11.4), the direct three-value glibc
floor-divide call uses the existing checked bounded arithmetic. Preserve
the float exception scope for signed zero, warnings and nondefault modes.
Focused fresh output moved from 317–319 to 147–150 ns, all 7,000 exact
checks matched, and 174 focused tests passed. The full row reached 2.76×.

On Bill (Intel Windows, MSVC 14.51), a stable three-key float row sort
preserves ties and NaN order while writing either values or indices.
Descending sort and argsort focused timings moved from 7.68 to 2.13 µs
and from 7.72 to 2.08 µs. All 26,232 exact checks matched. The full rows
reached 6.44× and 6.21× NumPy.

Bill also uses the existing typed stack interleave for validated three-column
inputs on x64. Return empty outputs before mapping source offsets. An empty
strided input previously reached a zero-sized divisor. The allocating 512 × 3
opposed-row, new-last-axis stack moved from 4.36 to 1.39 µs in focus.
Its full axis row reached 4.36×. All 22,512 exact checks matched, including
casting, bound output and empty-layout controls.

On Fluffy (ARM64 Linux, GCC 13.3), pack two reversed pairs for equal-row
numeric column concatenation with widths three and two. Copy the remaining
value intact and preserve signed row strides. Two shared-loop attempts
affected adjacent layouts. The isolated ARM64 entry moved reversed eight-row
float64 from 244–267 to 217–227 ns and int64 from 257–258 to 204–219 ns.
All 14,700 exact checks and 269 focused tests passed. The full eight-row
cases reached 1.60× and 1.80×. At 512 rows both reached 4.33× from 2.44×.

On Theburrow (Apple Clang), construct the fresh two-dimensional libm output
from the validated packed layout. Focused 8 × 12 natural log moved from
307 to 290 ns. Log2 and log10 saved 18 ns each, with reused and reversed
controls holding. All 57,120 exact checks and 362 focused tests passed.
Full log, log2, log10 and expm1 reached 1.62×. The two subsequent provider
proofs did not improve the official row. The approximate proof slowed the
near-one control by 13.7%.

On Fluffy (ARM64 Linux, GCC 13.3), extend the existing verified period
copy to disjoint-output native glibc arcsin. Process an even multiple of
the input period so the same values share provider lanes. Focused allocating
1,024-value calls moved from 2.67–2.97 µs to 430–439 ns and reused calls
from 2.68–2.85 µs to 420–421 ns. All 9,100 exact checks passed, with 62
focused tests passing and three skipped. The parity suite covers signed
zero, invalid domains, subnormals, odd sizes, aliases and rounding modes.
The 1,024-value full benchmark uses a nonrepeating linspace. It measured
1.43× and does not exercise the saved repeated-input path.

On Fred WSL (ARM64 Linux, GCC 13.3), reuse the checked binary-scale
floor-divide kernel for mixed int64/float64 inputs. The 512 × 3 focus with
divisors 1, 2 and 4 moved from 5.91–6.36 to 1.45–1.48 µs for contiguous
output and 5.82–6.39 to 1.22–1.24 µs for the reversed and strided case.
All 14,900 exact observations and 113 focused tests passed. The full
medium cases reached 4.34× and 5.00×. The eight-row cases were 1.62× and
1.50×.

On the same Fred WSL build, copy the verified consecutive prefix of a
flat `take` gather, then gather the remaining indices. Repeating the work
on the verified prefix had slowed a near-end defect by 12–15%.
With the prefix copied once, focused consecutive 1,024-value calls moved
from 802–813 to 400–422 ns. An irregular near-end index moved from
798–846 to 393–407 ns. All 23,580 exact checks and 63 tests passed.
The full 1,024-value call reached 3.01×.

On Bill (Intel Windows, MSVC 14.51), reuse the existing AVX2 float64 extrema
loop after the same default-MXCSR check. The 1,024-value allocating
minimum and maximum gained 18–21% in focus and reached 1.76–1.80× NumPy.
All 15,360 exact checks matched, including NaNs and signed zero. Widening
the typed dispatcher slowed scalar and integer controls. A final allocator
trial reached 2.07× for float but slowed allocating integer minimum from
360 to 537 ns and scalar minimum by 9–15%. Retain the shared AVX2 entry.

On George2 (Intel Linux, GCC 11.4), pack the bounded non-FMA glibc 2.35
hypot correction with AVX2. The runtime guard checks the loaded symbol,
the rounding environment and both correction cases. Preserve scalar
evaluation for mixed correction groups, unsupported inputs, and other
providers. The focused reused 512 × 3 call moved from 8.99–9.02 to
2.07 µs and the full comparison rose from 1.03× to 5.38×. Allocating
1,024 pairs went from 6.52 to 3.14 µs in full, reaching 2.90×. All 9,660
exact calls, 898,880 stress values and 19 focused tests matched.
[glibc 2.35 hypot implementation](https://raw.githubusercontent.com/bminor/glibc/release/2.35/master/sysdeps/ieee754/dbl-64/e_hypot.c)

On Fluffy (ARM64 Linux, GCC 13.3), screen nonzero arcsin input in packed
groups and unroll the same glibc provider calls. Positive and negative
finite inputs retain their existing lane order. Zeros use the existing
scalar-pair choices and inputs outside the range retain the fallback.
The official nonrepeating 1,024-value fixture moved from 2.80 to
1.82–1.85 µs in focus. Its full comparison rose from 1.43× to 2.25×.
All 9,800 exact checks and 62 focused tests passed, with three skipped.

On Bill (Intel Windows, MSVC 14.51), count raw Boolean truth bytes in
validated unit-stride rows through the public sum entry. Two placements
inside the shared reduction path slowed axis-zero and transposed controls.
The typed public entry kept those controls within 2% in focus. All 37,572
exact checks matched. The full 48 × 64 reversed and contiguous sum rows
reached 3.59× and 3.71×. The same count supports default Boolean means
without changing division or explicit accumulator and output handling.
The mean focus measured 4.09–4.54× NumPy, with 159,584 exact observations.

On Theburrow (Apple Clang), group independent ARM64 loads and stores for
float sign-bit operations. Focused 512 × 3 reused abs moved from 267 to
250 ns and negative from 263 to 238 ns. The full medium cases reached
1.84× and 1.81×, and the short cases reached 2.43× and 2.39×. All 107,072
exact checks and 226 focused tests passed. A four-register structure load
was slower in raw timing. The short inline output variant had no consistent
gain after rechecking the adjacent square control.

On Fred Windows (ARM64, MSVC 14.51), reuse the compensated positive-term
loop for cubic vector norms with the same UCRT scalar power calls. Repeated
512-value focus moved from 4.144 to 3.933–3.942 µs. All 16,128 exact checks
and 95 focused tests passed. The isolated UCRT calls took 3.203 µs against
a 2.88 µs target for the entire call.

On George2 (Intel Linux, GCC 11.4), call the same scalar glibc truncation
directly for a fresh one-dimensional output of up to three finite values.
Nonfinite inputs retain the existing warning path. The official focused
three-value fixture moved from 313–324 to 157–160 ns. All 3,360 exact
checks passed across rounding modes, sticky flags, signed zero and special
values. The full three-value row reached 2.42×.

On George2 (Intel Linux, GCC 11.4), read exact integer `minlength` directly
and use the known vector length for the weighted bincount result. The
eight-value focus moved from 216–235 to 164 ns, with 23,760 exact checks
and six focused tests. The full eight-value row reached 2.18×. At 512
values the full row reached 1.38×. The 941 ns short measurement from
an earlier full run did not repeat on the unchanged kernel.

On Fluffy (ARM64 Linux, GCC 13.3), the exact two-dimensional reflected
matrix method can call normal dot dispatch before generic input conversion.
Focused 8 × 12 int64 input with a 3 × 8 left operand moved from 387–388
to 321–333 ns contiguous and from 396–397 to 335–345 ns reversed.
All 6,340 exact checks and 167 focused tests passed. The full rows reached
1.75× and 1.67×. Two more aggressive entries regressed the forward or
reversed float controls.

On Bill (Intel Windows, MSVC 14.51), use the packed sign extension for
scalar right shifts under the existing SSE2 preconditions. Reused 512 × 3
int64 shifted from 1,134 to 718 ns in focus and reached 2.53× in full.
The short reused row reached 4.32×. All 12,036 exact checks matched.

On Theburrow (Apple Clang), gather the sign bytes of little-endian binary64
lanes into the packed Boolean output. Reused 512 × 3 signbit moved from
212.5 to 183.4 ns, and the full comparison reached 2.03×. The full
1,024-value allocation reached 2.40×. All 36,576 exact checks and 155
focused tests passed.

On Fred WSL (ARM64 Linux, GCC 13.3), keep int64 true divide in the
existing FP warning scope and use one pass of packed conversion and
division. Period matching and a separate nonzero preflight slowed irregular
or zero-divisor controls. The saved single pass improved the focused
1,024-value call from 521–625 to 215–236 ns. All 11,200 exact records
and 230 focused tests matched. The full call reached 4.03× on Fred WSL
and 3.31× on Fred Windows. The same 11,200 observations matched on Windows.

On Fred WSL, share the validated axis-one take entry with Boolean inputs
and copy the raw bytes without changing the output or alias path.
All 19,440 exact checks and 63 targeted tests passed. At 48 × 64, the
full row reached 1.63× contiguous, 2.12× transposed-strided and 3.00×
reversed. Fred Windows reached 3.67× contiguous and 7.67× reversed.

On Fluffy (ARM64 Linux, GCC 13.3), reuse the checked glibc ARM64 quotient
path when scalar floor divide supplies only a quotient destination.
Focused reused 512 × 3 with divisor 0.3 moved from 4.72–4.86 to
2.61–2.81 µs. All 12,460 exact checks and 175 focused tests passed, with
26 skipped. The full medium row reached 2.64×. The eight-row case
remained near 2.0× and uses the original short route.

On Fluffy (ARM64 Linux, GCC 13.3), pack the two bounded FMA cases of
the glibc 2.39 hypot provider. Select the squared difference only when
the input magnitudes are close and preserve the other lane's arithmetic.
The initial provider signature test was constant-folded by GCC and left
the scalar fallback active. An indirect volatile call checks the actual
loaded function in both ranges on ARM64 and x64. The full reused 512 × 3
row reached 3.54× and the allocating 1,024-value row reached 4.82×.
All 9,660 exact calls, 898,880 stress values and 19 focused tests matched.
[glibc binary64 hypot source](https://codebrowser.dev/glibc/glibc/sysdeps/ieee754/dbl-64/e_hypot.c.html)

On George2 (Intel Linux, GCC 11.4), run the packed x64 invert operation
for validated forward reused int64 outputs. Extending only the earlier
SSE2 path helped distinct values but gave inconsistent official results.
The AVX2 entry moved the official focus from 430–431 to 310–319 ns.
All 110,496 exact values and 63 focused tests passed. The medium full row
reached 2.20× on George2 and 3.40× on Bill.

On Bill (Intel Windows, MSVC 14.51), isolate the Boolean axis-zero any
entry and reuse the typed truth fold. The first shared dispatch slowed
the float control. The isolated entry held the float and integer any
and Boolean all controls within 1% on repeat. All 68,356 exact checks
matched. Full 48 × 64 contiguous and reversed cases reached 8.50–16.25×.

On Theburrow (Apple Clang), gather the 16-bit exponent words to classify
dense isfinite input. The existing finite-prefix path stays available.
Focused 1,024 values moved from 208 to 158 ns, all 36,576 exact checks
and 155 focused tests passed, and the full row reached 2.41×.
Copy and flatten also reuse the validated vector length and final rank-one
allocation. Focused rank-three flatten moved from 215 to 182 ns forward,
300 to 266 ns reversed, and 370 to 334 ns strided. Ownership, read-only,
reinitialization, and exported buffer lifetime checks were included in
2,250 exact records. The full rank-one copy and flatten rows were 1.69×
and 1.71×.

On George2 (Intel Linux, GCC 11.4), use the direct native x87 and SSE
status scope for complete 96-element inverse trig and complementary
libmvec groups. Preserve the existing provider, domain screening and
fallback. Focused 8 × 12 arcsin and arctan moved from about 615 ns to
413–426 ns and 400–402 ns. The full contiguous and reversed rows reached
2.10–2.18×. Focused log1p moved from 693–706 to 473–487 ns, and expm1
from 611–617 to 393–395 ns. Those full rows reached 2.22–2.33×.
Both focused checks matched 25,200 exact records, including FP state.

On Bill (Intel Windows, MSVC 14.51), share typed Boolean column truth
reductions with min/max for nonempty columns with more than one row.
A single row preserves the original selected Boolean storage bytes.
All 75,844 exact parity cases and two singleton byte regressions passed.
The eight full 48 × 64 column variants reached 9.00–16.00×. A separate
typed row entry for all/any kept the column cases steady. Its eight
48 × 64 cases reached 6.00–7.75× with 75,844 exact comparisons.

On Bill, a short strided mask gather can snapshot the selected words in
one pass. Focused transposed 8 × 12-source float moved from 267 to 233 ns.
The full row reached 2.33× with 62,396 exact checks, including noncanonical
mask truth and raw NaN values.

On Fluffy (ARM64 Linux, GCC 13.3), use overlapping in-bounds eight-byte
vector stores for a short Boolean where row. The one-pass tail avoids
duplicating dispatch for wider rows. Focused reversed 8 × 12 moved from
372–382 to 288–305 ns. All 663,978 result bytes and 145 targeted tests
matched. The full reversed row reached 1.67× and contiguous 1.57× after
three attempts. Wider controls held on repeat.

On Fred Windows (ARM64, MSVC 14.51), select fmin or fmax before entering
the native vector loop and reuse the existing NaN and signed-zero rules.
The 1,024 focused allocating rows moved from 296 to 207–209 ns.
The full rows reached 2.05× and 2.06×. All 25,920 exact and 166 focused
checks passed. A variant that checked FPSR on every call was slower.
Sharing the transposed-strided same-storage Boolean where traversal moved
the 48 × 64 focus from 1,555 to 664 ns. The full row reached 3.38×.
All 1,890 exact checks and 117 focused tests passed, with one skipped.

On George2 (Intel Linux, GCC 11.4), scale short disjoint reused degree
arrays directly after validating both input and multiplier magnitude.
The scoped exception path handles values that could overflow. Focused
8 × 3 moved from 254–269 to 138–146 ns, with 23,520 exact status,
result, warning and alias records. The full row moved from 1.26× to
1.98×. Three unchanged official repeats remained at 1.92–1.99×.

On Bill (Intel Windows, MSVC 14.51), validate reused two-dimensional
dot and matmul output with cached dimensions. Focused 512 × 3 dot
moved from 734 to 604 ns, with 32,400 exact observations. The full
row reached 1.85×. Interleaving up to four independent float row sums
reduces strided traversal overhead while adding terms in each row in
the original order. Focused 48 × 64 transposed-strided sum moved from
2,282 to 713 ns, all 17,640 raw observations matched, and the full
row reached 4.50×. The exact Bill suite passed 10,824 tests.

On Fred Windows (ARM64, MSVC 14.51), reuse the existing mirrored
transposed-strided where traversal for same-dtype int64 and float64
operands. Focused 48 × 64 cases moved from 1,569–1,615 to 663–669 ns,
with 1,970 exact records and 117 targeted tests. The full cases both
reached 3.69×. Reuse the packed Boolean row after validating a fixed
mixed numeric broadcast operand. The official 512 × 3 int64/float64
AND moved from 1,199 to 548 ns in focus and reached 3.42× in the full
report. Full reversed-input, strided-output mixed AND and OR reached
5.50× and 3.50×. All 12,960 raw result, FP state, warning and output
storage observations matched. The exact Fred Windows suite passed
10,973 tests.

On Fred WSL (ARM64 Linux, GCC), validate the indices for a three-column
Boolean take together and retain the existing general index path. The
full 8 × 12 reversed row reached 2.29× and the 48 × 64 transposed-strided
row reached 3.33×. The 48 × 64 contiguous row ended at 1.63× after three
attempts. Full medium transposed-strided Boolean where reached 2.40×.

On Theburrow (ARM64 macOS, Apple Clang), group independent native rint
loads with the existing FRINTI instruction, retaining the prior loop
when traps are enabled. Focused reused 512 × 3 moved from 245.9 to
235.5 ns, with 67,552 exact value, status, errno, rounding, flush and
alias checks. The full reused row reached 1.82×. Allocate compact fresh
rint outputs directly using the cached shape and steps. Focused 1,024
values moved from 205.0 to 196.3 ns and three values from 105.0 to
94.8 ns. The full allocating rows reached 2.15× and 2.53×. All 68,160
fresh-output checks matched, including singleton strides. Both changes
passed 324 targeted tests each and the full native suite.

On Fred Windows (ARM64, MSVC 14.51), keep the direct NEON load, invert,
and store sequence for forward integer inversion. MSVC placed the eight
grouped vectors from `944aad4` in a 128-byte stack array and reloaded
each vector for inversion and again for output. With the prior loop
restored in an otherwise identical build, the official allocating
1,024-value `invert` moved from 885 to 184 ns, the `~` operator moved
from 907 to 170 ns, and reused 512 × 3 `invert` moved from 1,388 to
235 ns. Reversed and strided controls were stable, and the isolated
restored build passed 10,973 functional tests. The fix selects direct
pair processing specifically for Windows ARM64 builds using MSVC.

For exact NumPy ndarray inputs, convert narrow native and byte-swapped
numeric buffers directly into typed C-order storage. Reuse the buffer
already acquired by `asarray` when conversion is required. This avoids
materializing a nested Python list for supported numeric formats and
lets the compiler vectorize the contiguous conversion loops. Across
George2, Bill, Fred Windows, Theburrow, and Fluffy, an allocating 64 × 64
float32-to-float64 import fell from about 98–126 µs to 0.7–2.5 µs.
Float64-to-Boolean import fell from about 140–201 µs to 0.7–3.3 µs.
The first pass matched 11,025 shape, layout, dtype, alias, error and raw
value observations on Fluffy. GCC 13.3 emitted 128-bit vectors for the
portable import loop. Identity calls return the original object before
the import path and have no element loop to vectorize.

Extend the numeric-buffer cast to safe float32/float64 truncation. Check
IEEE magnitudes before conversion, use the existing packed truncation
prefixes on suitable native layouts, and flatten fully reversed numeric
buffers when that helps the cast. The unspecialized strided loop remains
for reversed Boolean output, where the packed reverse experiment took
about 2.00 µs versus 1.20 µs on Fluffy. The retained version restores that
case to about 1.14 µs. On the same host 64 × 64 float64-to-int64 import
moved from about 2.78 to 1.46 µs, and reversed int32-to-int64 moved from
about 89 µs to 0.78 µs. For byte-swapped float64 copies, preserve the
original invalid flag and raw signaling NaN payload. Wide integer-to-double
conversion rounds the integer magnitude to even before the exact floating
scale, preserving Python rounding under all tested modes. On Fluffy the
11,025 differential records and 872 floating-point mode, status, error
and bit observations matched the original checkout.

When the portable compiler leaves a contiguous import loop scalar, reuse
packed SSE2 comparison against zero for float64-to-Boolean on Intel and
widen four float32 values per NEON load on MSVC ARM64. The 64 × 64 Boolean
cast moved from 3.25 to 1.12 µs on George2 and 3.10 to 1.17 µs on Bill.
Fred’s float32 widening moved from 1.15 to 0.95 µs in the broad probe and
about 1.08 to 0.80 µs in alternating 4,096-value repeats. Each platform
matched its 11,025 conversion records and passed the native suite and
benchmark. Fred and George2 also matched 126 focused result-byte and
floating-point-status observations apiece for these packed changes.

### Fault report for internal Python list export calls

The earlier `asarray` audit stopped at selected typed NumPy import paths.
It did not account for the generic `array` fallback, `repeat` counts,
representation, or the portable pickle fallback. The resulting report
incorrectly implied broader coverage. The generic array fallback could
export an entire shaped input as boxed Python values, flatten that result
again, then convert each value to the destination dtype. The declared
shape already provided the allocation size. The test of a custom
NumPy subclass also encoded the unwanted import behavior by requiring
values returned by an export method instead of the stored array data.

Array import now uses the buffer or reads a shaped source directly into
its final allocation. It no longer treats Python export methods as an
input protocol. Repetition reads counts into sized native storage.
Representation formats the elements directly. The non-binary64 pickle
fallback serializes a flat tuple with the shape, and ordinary pickle
continues to use bytes. Public Python export methods remain available.
Benchmark setup imports typed data directly, and the dedicated export
benchmarks explicitly exercise the public methods. The production-source
audit checks all references to both public export names, including
attribute access that does not call the method immediately.

Fluffy WSL (ARM64 Linux, GCC 13.3) passed 11,770 functional tests and the
full native benchmark. Alternating 4,096-value copies reduced float32
memoryview import from 116–120 µs to 0.70–0.76 µs and float16 ndarray
import from about 115 µs to 3.70–3.89 µs. All 63,488 finite binary16 bit
patterns matched NumPy in forward, reversed and byte-swapped views. Direct
integer reads returned the 512-element variable-count repeat fixtures to
3.5–3.6 µs. The 64 × 64 boxed integer sequence fixture took 136–137 µs,
compared with 125–129 µs previously, while avoiding the flattened list.

### Deferred square-root checks for fully reversed binary64 input

On Fluffy WSL (ARM64 Linux, GCC 13.3, glibc 2.39), extend the existing
NEON square-root loop with deferred exception checks to fully reversed
input. Replay a batch through the existing checked path if it raises
invalid. The fast path requires a disjoint output and the default
floating-point mode. The regression cases exercise an invalid value
inside the first and second batches, with both fresh and reused output.

The reversed 48 × 64 fixture moved from 1.285–1.299 µs to 1.117–1.120 µs
in two focused trials using the full report fixtures, about 1.30× NumPy.
Direct tests of unroll widths, grouped loads and stores, and scalar
hardware square root showed the contiguous packed kernel alone took about
1.01 µs for 3,072 values. A packed output allocator did not reliably
improve the contiguous public call. Inlining the rank-one transpose view,
deferring iterator layout references, and splitting the `asarray`
conversion body did not give repeatable gains.

A private native call probe for exact-array `copy=False` reduced the
`array` call from 112 to 108 ns and `asarray` from 114 to 108 ns. The
equivalent NumPy calls took 126–127 ns, so both probes fell short of
1.2×. Identity probes also fell short at 28–29 ns versus 29–30 ns for
NumPy. These controls bypassed general argument parsing and, for
`ascontiguousarray`, the layout check.

The final full native report measured 1.116 µs for the reversed case
(1.28× NumPy) and 1.065 µs for the contiguous case (1.18×).
The functional suite passed 11,774 tests with 61 skipped. The full
report's additional misses were the 1,024-element constructor,
8 × 3 `astype(copy=False)`, and 1,024-element method reshape. Alternating
focused runs on the baseline and final builds did not reproduce a
consistent slowdown for those cases.

### Reuse validated layout when allocating packed square-root output

For fresh packed float64 matrix square roots, reuse the source's validated
shape and stride tuples and cached dimensions when allocating independent
output storage. The SIMD loop stays the same. On Fluffy WSL (ARM64 Linux,
GCC 13.3), alternating trials with the report fixtures reduced the
8 × 12 contiguous case from 123 to 96 ns and the 48 × 64 case from
1.090 to 1.061 µs. Reuse and reversed controls stayed near baseline.
The broader dispatch trial slowed scalar and Python sequence controls.
The final full report measured 2.19× NumPy for the 8 × 12 contiguous
fixture and 1.25× for 48 × 64. The functional suite passed 11,774 tests
with 61 skipped.


### Portable direct-output range for three-column float64 rows

Use the existing short-row dispatch and output validation for contiguous
three-column `ptp` on binary64 builds. The portable C++ loop screens the
entire input before it writes the output, then calculates both extrema
together per row. Nonfinite, very small, and large inputs retain the general
path, as do overlapping output buffers. The existing ARM64 kernel keeps its
instruction selection. The tests cover a reused output that shares a NumPy
buffer with the input.

In alternating focused runs, Bill (Windows x86-64, MSVC) moved from
14.06 to 2.00 µs for the 512 × 3 reused-output fixture and from 1.22 to
0.30 µs for 8 × 3. George2 (Linux x86-64, GCC 11.4) matched 1,056
differential observations across rounding modes, existing exception flags,
NaN payloads, signed zeros, extreme magnitudes, and fresh and reused output.

George2's 512 × 3 reused-output fixture moved from 5.80 to 2.53 µs in
the paired runs. The full native measurements for that row were 1.88 µs
on Bill (16.64× NumPy), 2.49 µs on George2 (14.74×), and 0.81 µs on
Fluffy WSL (20.07×). The full functional suites passed on all three
systems.

### Direct Boolean column counts and repeated coordinate grids

Count nonzero Boolean bytes in adjacent columns with portable 64-column
tiles. Accumulate up to 255 rows in byte counters before widening to
int64. This avoids per-element coordinate calculations and, for reductions
with a dtype or output argument, avoids widening the entire input array.
Reverse the output once when the physical column stride is -1. Use the
existing overlap check before writing to a supplied destination.

Dense `indices` can generate one complete period of a coordinate plane
and repeat the written prefix with nonoverlapping copies. Share that
routine with `tile`. Keep the ordinary fill loop for small outputs and
planes that have no repeated period.

In alternating runs on Fluffy WSL, 48 × 64 Boolean column sums fell from
1.78 to 0.32 µs with a fresh output and from 1.04 to 0.35 µs with a reused
output. On Bill, the same cases moved from 3.37 to 0.61 µs and from 4.09
to 0.64 µs. Dense 32 × 32 `indices` fell from 1.55 to 0.54 µs on Fluffy
and from 1.57 to 0.70 µs on Bill. The 6 × 9 Boolean and 32-value
`tile` controls stayed near their baseline times.

On George2, the 48 × 64 Boolean column sum moved from 2.56 to 0.46 µs
with a fresh output and from 1.78 to 0.50 µs with a reused output. The
32 × 32 coordinate grid moved from 2.02 to 0.71 µs. Regression tests
cover overlapping output, noncanonical Boolean bytes, more than 255 rows,
reversed and stepped views, subclass casts, and three-dimensional grids.

### Typed tiling and direct Boolean row counts

Tile one typed source span at a time, then fill the repeated portion of
each axis by copying the prefix already written. This removes per-element
coordinate division and Python scalar boxing. The same span copier
handles the existing one-dimensional path. Numeric spans preserve their
stored bits, and Boolean spans normalize nonzero bytes. Tests and a
9,000-case differential check cover empty and padded axes, four dimensions,
broadcast and reversed views, and Boolean, integer, and float results.

The paired 48 × 64 matrix `tile` with repetitions (2, 3) moved from 399 to
3.79 µs on Fluffy WSL and from 1,234 to 4.59 µs on Bill. The reversed
matrix took 3.92 and 5.73 µs respectively. The one-dimensional controls
remained near their baseline times.

Reuse the typed Boolean row sum when a two-dimensional sum requests
an int64 dtype or a reusable output. This avoids widening the source to
int64. The existing output validation still detects shared storage and
stages a result when necessary. Paired 512 × 64 reused output moved from
7.39 to 3.04 µs on Fluffy and from 33.37 to 14.87 µs on Bill.
The full runner now includes both matrix tiling and reused Boolean row
sums.

George2's paired matrix tile moved from 1,099 to 4.43 µs, and its
reused Boolean row sum moved from 18.38 to 7.60 µs. The full functional
suites passed on Fluffy WSL, George2, and Bill.

### Typed roll spans and ordered NaN-aware summation

Copy logical spans for explicit-axis and strided flat `roll`. An
unchanged contiguous suffix can move as a unit, and the last axis
needs at most two typed copies. This removes element boxing and avoids
calculating flat coordinates for every result value. Boolean spans
still normalize nonzero bytes and numeric spans retain their exact
stored bits. The full runner now includes two-axis matrix rolls.

For contiguous binary64 `nansum` with default dtype and no selected
axis, replace NaNs with zero in the same accumulator tree used by
ordinary `sum`. The existing screening still selects the ordinary
sum for finite inputs. Arrays with NaNs on this path require no
sanitized full-size copy.

Alternating Fluffy WSL trials moved the 48 × 64 two-axis roll from
63.98 to 1.16 µs, and the strided flattened roll from 24.47 to 1.05 µs.
For 1,024 values containing NaNs, `nansum` moved from 519 to 327 ns.
The ordinary sum and finite-only `nansum` controls stayed near their
baseline times. All 2,250 roll comparisons and 240 ordinary and
NaN-aware sum comparisons matched, including exact result bits and
floating-point status across the tested rounding modes.

On Bill, the final paired matrix roll fell from 156 to 1.71 µs and the
1,024-value mixed-NaN sum from 1.39 to 0.95 µs. The first trial moved
ordinary sum to the same C++ helper and slowed the 1,024-value x86
control. Keeping the established ordinary sum implementation restored
that control to its baseline range.

In the final paired runs, George2 moved from 164.47 to 1.60 µs for
the matrix roll and from 837 to 513 ns for the mixed-NaN sum. Its
ordinary 1,024-value sum control moved from 241 to 259 ns despite
identical accumulator instructions apart from relocation. Fluffy and
Bill ordinary-sum controls were within 5 ns of baseline. The final
functional and native benchmark suites passed on all three systems.

### Typed repeat slabs and wide NaN extrema

After validating the repeat counts, copy each numeric source slab into its
final position and replicate the written bytes for that count. The typed
path handles all supported ranks and strided views. Keep the established
multidimensional Boolean assignment because it can preserve noncanonical
bytes on some layouts. Single-dimensional repeats retain their existing
loops.

Extend the direct last-axis `nanmin` and `nanmax` reduction to wider
contiguous rows. This removes the sanitized input, NaN mask, and final
selection pass. For a reused output with NaNs in the input, stage only
the reduced result so an all-NaN warning raised as an exception leaves
the destination intact.

Bill's first paired trials moved 48 × 64 numeric repeats along axis zero
from 444 to 1.54 µs and along axis one from 454 to 18.76 µs. For the
512 × 64 mixed-NaN reused-output fixture, `nanmin` moved from 791 to
50.5 µs and `nanmax` from 787 to 42.8 µs. The full runner now measures
matrix repeats and the wider reused-output extrema.

On Fluffy WSL, the 48 × 64 axis-zero repeat moved from 167 to 1.19 µs.
The wider NaN extrema moved from 82.7 to 23.0 µs for minimum and from
79.9 to 36.8 µs for maximum. The first two-dimensional reports exposed
remaining gaps to NumPy for the 48 × 64 axis-one repeat and the wider
ARM64 extrema. Fluffy matched 480 repeat cases against NumPy values
and matched the baseline Boolean bytes, extrema bits, and warnings.

George2's 48 × 64 axis-zero repeat moved from 384 to 1.52 µs and its
512 × 64 reused `nanmin` from about 600 to 30.1 µs. Bill's final
reused `nanmin` measured 58.2 µs in the focused run. The wider
reduction and repeat results are recorded separately from the original
short-row and vector cases.

### Duplicate the packed last axis and reduce wide ARM64 NaN extrema

When the last axis has one uniform repeat count of two, reuse the
portable typed duplicate loop already used for vectors. One call handles
the full packed input. A strided input uses one call per logical row.
Both routes preserve the numeric payload bits. The 48 × 64 packed
repeat went from 11.94 to 1.34 µs on Fluffy WSL with GCC 13.3. The
reversed, stepped view went from 6.76 to 1.00 µs. Uniform repeats of
three remain on the generic path.

The ARM64 wide last-axis reduction uses four independent NEON
minimum-number or maximum-number accumulators. These instructions skip
quiet NaNs. Recover the first zero's sign when the result is zero and
reuse the ordered scalar reduction if signaling NaNs raise the invalid
flag or the floating-point mode requires it. Reused output retains the
warning-before-copy behavior. In alternating Fluffy WSL trials with
GCC 13.3, 512 × 64 mixed-NaN reused-output `nanmin` went from 23.18 to
7.05 µs and `nanmax` from 36.97 to 7.15 µs. The corresponding
NumPy medians were 12.16 and 12.36 µs on the candidate runs. Finite-only
and signed-zero inputs also improved. The packed and baseline outputs,
warnings, and floating-point flags matched in 2,592 comparisons across
widths 31–257, four row counts, and the tested rounding modes.

The 48 × 64 packed repeat also went from 17.95 to 1.67 µs on George2
with GCC 11.4 and from 18.78 to 2.50 µs on Bill with MSVC 14.51.
Those sessions used alternating runs against the parent checkout.
The ARM64 packed kernel does not affect the x86-64 NaN extrema.

Fred Windows exposed a missed signaling-NaN fallback with the inlined
MSVC loop. Keep the packed loop out of line under MSVC and use the
existing FPSR accessors to enclose it. The standalone ARM64 smoke
tests passed on Fred with MSVC and on theburrow with Apple Clang 21.
On Bill, the unchanged x86 wide-`nanmin` fixture reached 1.19× in the
full report and 1.22× in a focused repeat, close to the 1.2× target.

### Reuse reverse-copy spans and uniform numeric repeat loops

The five native reports grouped recurring misses into identity/copy=False
dispatch, view and iteration overhead, platform math, and isolated arithmetic
or counting cases. The copy and layout audit also found gaps outside the
miss list. Fully reversed matrices still traversed rows in copy, export,
NumPy import, flat roll, and parts of stack. Uniform numeric repeat counts
other than two still used per-element copying. The older Fred Windows
report's five invert aliases predate the measured direct NEON fix.

The first Fluffy WSL trial with GCC 13.3 routed fully reversed copies through
the existing reverse-copy helper, preserving the separate Boolean
normalization rules. Reversed 512 × 3 copy moved from 2.05 to 0.18 µs
and NumPy import from 2.20 to 0.35 µs. The 48 × 64 packed three-copy
repeat moved from 17.28 to 1.38 µs. An additional trial skipped the NaN
scan and boxing pass in binary64 same-dtype `astype`. The result bytes
matched, but the trial dropped FE_INVALID on signaling NaNs. Keep the
existing cast behavior while sharing the faster copy.

Apply span copies in the first stack dispatch as well as its fallback.
For same-dtype numeric inputs, axis zero copies each reversed input into
its final slab. When a stack row follows one source axis, use that axis's
stride instead of resolving a logical offset for each element. Respect
the existing disjoint-output check and normalize Boolean rows as before.

Uniform numeric repeats of one use the ordinary copy, and two, three,
and four use fixed-size typed stores. Larger uniform counts use the same
typed loop with a runtime count. A scalar or singleton count no longer
requires temporary array storage. Variable counts retain their
existing validation and ordering.

On Bill with MSVC 14.51, the alternating 48 × 64 packed times moved from
14.43 to 0.98 µs for one copy, 29.72 to 3.37 µs for three and 30.79 to
2.96 µs for four. Fully reversed 512 × 3 copies moved from 2.23 to
0.36 µs, NumPy input copies from 6.56 to 0.63 µs and stacking two
matrices from 74.41 to 1.61 µs.

Final paired Fluffy timings for 48 × 64 packed repeats were 8.22 to
0.52 µs for one copy, 17.74 to 1.35 µs for three and 18.89 to 2.27 µs
for four. Fully reversed 512 × 3 stack moved from 10.59 to 0.84 µs and
fully reversed 48 × 64 flat roll moved from 1.19 to 0.76 µs. On George2
with GCC 11.4, reversed 512 × 3 stack moved from 49.99 to 1.15 µs and
packed 48 × 64 triple repeat from 27.30 to 3.62 µs. The Fluffy checks
matched 161,832 copy, repeat, import and related layout cases, 31,680
stack cases, and same-dtype cast results and floating-point status across
four rounding modes. Full functional suites passed on all three hosts.

Bill's first final build also moved the inlined SSE4.1 rounding loops.
The observed inner-loop instructions matched the parent build after
relocation, but pinned timings reproduced a roughly 100–130 ns cost
increase on the 512 × 3 reused ceil and floor fixtures. Keeping the
shared SSE4.1 rounding loop out of line recovered most of that time,
but the full report's reused trunc slipped from 1.26× to 1.11× NumPy.

The retained adjustment uses an out-of-line wrapper only for MSVC x64
ceil and floor. Bill's pinned focused calls took 681 and 675 ns. The
final report measured 1.28× and 1.31× NumPy respectively, with reused
trunc at 1.33× and rint at 1.90×. The adjustment only compiles into
the MSVC x64 native build. The broader out-of-line trial was discarded.

### Direct NaN reductions on strided and non-last axes

Audit the NaN reducers by layout and output mode. Packed whole-array
`nansum` and packed last-axis extrema already have direct kernels.
Column, transposed, and general-stride extrema still made a sanitized
copy, a NaN mask, and a selection result. Wide row `nansum` cleaned an
entire matrix before applying the ordinary sum tree. Keep explicit
dtype casts and tuple-axis sum handling on their validated paths.

The first portable pass on Fluffy WSL with GCC 13.3 brought 512 × 64
reused column `nanmin` from about 76 to 26 µs and reused transposed
last-axis `nanmin` from about 173 to 26 µs. Wide reused row `nansum`
went from about 11.0 to 4.7 µs. The 43,776 differential records matched
values, warnings, and sticky exception flags. The remaining contiguous
column gap led to a tiled portable loop that accumulates neighboring
columns while preserving reduction order within each slice.

The portable column tile brought Fluffy's reused column `nanmin` to
16.7 µs. A standalone comparison of fixed tile widths 2, 4, 8, 16,
and 32 did not close the remaining NumPy gap. The native ARM64 route
reuses the packed minimum-number and maximum-number operations across
neighboring physical columns. It restores the sign of the first zero
when necessary and falls back on signaling NaNs. Paired 512 × 64
column timings reached 4.90 µs for `nanmin` and 4.89 µs for `nanmax`.
Transposed axis-zero `nanmin` reused the existing packed row kernel and
fell from 170.14 to 3.54 µs. Wide reused `nansum` along the last axis
reached 4.91 µs. Non-unit-stride extrema still use the ordered scalar
kernel. Standalone ARM64 column checks also passed on macOS and Fred
Windows.

On George2 with GCC 11.4, the shared SSE2 route screens NaNs before
comparing adjacent columns and keeps the earlier operand on ties.
Focused 512 × 64 reused column `nanmin` went from 586 µs in the parent
to 36.1 µs with the portable tile and 19.2 µs with SSE2. The MSVC x64
SSE2 trial changed the invalid flag on signaling-NaN extrema, including
small scalar cases, so it was dropped from that build. Pinned Bill
trials also showed that direct column `nansum` took about 33 µs versus
29 µs after cleaning, so the MSVC x64 build uses the existing column
sum route. The reused row sum still fell from about 40 to 19 µs.

The final builds matched all 43,776 differential records on each of
Fluffy WSL, George2, and Bill. The full reports now include mixed-NaN
column extrema and wide row sums with reused outputs. At 512 × 64 the
full column min/max ratios were 2.51× and 2.46× on Fluffy and 2.17× for
both on George2. Bill retained the portable column extrema. They took
50.6 and 35.5 µs, respectively, against NumPy's 30.5 and 30.4 µs in
that report. The full functional suites passed on all three hosts.

### Share typed scans across cumulative layouts and destinations

Audit `cumsum` and `cumprod` together. Packed vectors and last-axis rows
already used typed loops. Other axes walked slices with generic
element reads and writes, and a flattened strided view calculated
coordinates for every value. Both functions also allocated a full
result before copying to `out`. Dtype conversion, Boolean normalization,
and overlap detection remain in the existing array machinery.

The first portable Fluffy WSL trial with GCC 13.3 brought 512 × 32
fully reversed flattened `cumsum` with reused output from 63.9 to
15.3 µs, and `cumprod` from 62.5 to 20.8 µs. Stepped last-axis
`cumsum` moved from 8.3 to 2.1 µs. A separate packed-column probe
showed that traversing neighboring independent slices together can
improve locality and compiler vectorization while preserving each
slice's accumulation order.

Grouped column scans stream through packed adjacent slices. For a
unit-stride axis in an otherwise strided layout, keep a small group of
slice totals and write neighboring outputs together. The nonpacked
float route scans for NaNs before grouping, since the MSVC x64 grouped
trial selected different NaN payloads. On GCC x86-64 the original
flattened strided float loop gives the incoming NaN payload priority,
unlike the selected-axis and packed loops. Preserve that operand order
on the typed flattened path. Boolean products can scan for the first
zero and fill the rest of the slice with zero, retaining normalized
truth values and avoiding a dependent loop after that point.

Bill with MSVC 14.51 reduced reused 512 × 32 reversed flat `cumsum`
from 382.3 to 16.0 µs, reused transposed axis-zero `cumsum` from
43.8 to 18.9 µs, and packed axis-zero reused `cumprod` from 37.4 to
4.9 µs. Packed flattened Boolean `cumprod` moved from 8.0 to 2.5 µs.
On George2 with GCC 11.4, the same cases moved from 274.5 to 16.6 µs,
157.3 to 17.8 µs, and 49.9 to 6.0 µs. Packed Boolean `cumprod` moved
from 11.9 to 2.7 µs. On Fluffy WSL, final focused timings for the same
four cases were 15.6, 8.2, 4.2, and 1.3 µs.

On each of the three machines, 45,150 focused results matched the prior
build, including strided and overlapping views, dtype conversion,
Boolean normalization, signed zero, NaN payloads, and floating-point
flags under four rounding modes. The new full fixtures time the three
matrix layouts at both sizes.

The full functional suites passed on Fluffy WSL, George2, and Bill.
All 20 cumulative comparisons in each native full report met target.
The slowest cumulative comparisons reached 3.32×, 2.03×, and 1.97×
NumPy respectively. Across all operations, the native reports had 13,
17, and 40 comparisons below target respectively. The common benchmark
was omitted by request.

### Read each truth-query input using its storage dtype

Audit the generic scalar readers in search, reductions, indexing,
predicates, arithmetic, and vector operations before changing kernels.
One nvarray has one storage dtype. Different operand dtypes can require
promotion, and an explicit `dtype` or `out` can require conversion. The
zero tests in `argwhere` and the general `any` reduction were using a
generic reader and converting integers to float64 even though the
answer depends only on whether the original value is zero. Higher-rank
`nonzero` and condition-only `where` inherit the coordinate traversal.
`all` already uses typed scans. Other remaining callers include the
strided extrema, order and index searches, and generic binary fallbacks.

Use typed spans for coordinates and truth reductions. Count Boolean
values with the existing sum kernel, which normalizes noncanonical
bytes. Elide the Boolean temporary for simple numeric `count_nonzero`
reductions and count packed columns in groups. Keep scalar float
short-circuiting in `any` and validate invalid or unusual axis inputs
through the existing count path. Construct views of the shared coordinate
buffer directly for higher-rank `nonzero`.

The direct strided `flatnonzero` trial was slower than packing and using
the vector scan on dense transposed input, up to 67.3 µs versus 8.3 µs
on Fluffy WSL, so keep the existing path. The direct packed int64 count
trial also regressed from about 2.7 to 3.7 µs for 12,288 items. GCC 13.3
vectorized a separate portable 16-accumulator probe, bringing the same
length from 3.70 to 0.92 µs in the isolated kernel. Use the block loop
for forward packed int64 spans and retain the scalar tail.

Final Fluffy WSL medians for the 8 × 32 × 32 stepped float fixtures
went from 42.7 to 6.7 µs for `argwhere`, 42.4 to 6.6 µs for `nonzero`,
13.8 to 4.4 µs for axis-zero `count_nonzero`, and 30.8 to 3.3 µs for
all-zero `any`. The packed 128 × 96 int64 count went from 2.73 to 1.00 µs.
Using 32-bit column accumulators behind a row-count bound brought the
512 × 64 packed float count from 5.28 µs in the parent and 6.61 µs in the
first packed-column implementation to 4.21–4.28 µs on two final repeats.

The full functional suite passed. All 64,512 differential observations
matched values, and floating-point flags matched on float inputs.
Removing integer conversion to float64 eliminated the inexact flag in
1,592 observations. The checks include all supported ranks, empty axes,
noncanonical Boolean bytes, NaNs, signed zeros, and four rounding modes.

All ten new truth-query comparisons met the 1.2× target in the Fluffy
WSL native full report, ranging from 1.51× to 11.73× NumPy. Across all
operations, 15 of 2,033 comparisons fell below target. The common
benchmark was omitted by request.

### Dispatch order queries once per input dtype

The next audit checked order searches, extrema, gather and scatter,
and generic arithmetic. The largest confirmed costs in this pass were
`searchsorted` and the general `argmin` and `argmax` scans. Each source
or query has one storage dtype. `searchsorted` used to redispatch both
arrays for each comparison, reload the query, and compare the Python
`side` option inside the search. Use typed inputs and advance the query
layout by rows. Integral inputs compare exactly as int64, interpreting
noncanonical Boolean bytes as truth values. Two different input arrays
still follow the existing promotion rules when one is float64.

On Fluffy WSL with GCC 13.3, strided `searchsorted` with 4,096 int64
values and 1,024 queries went from 86.3 to 46.2 µs in the first typed
trial. A portable eight-query prototype processed independent searches
in 6.2 µs in isolation, versus 46.4 µs for a branch-per-comparison loop.
Verify source ordering before using the batched interval search. Float
batches also screen the source and query block by bits. Blocks with special
values and searches on unsorted sources use the original probe order to
preserve results and flags.

Use typed spans for the index reducers and track each slice's base
offset. The first typed trial brought 256 × 128 reversed float64
`argmin` from 107.6 to 19.7 µs. For contiguous spans, reuse the existing
screened float extrema helpers and the packed integer value reducer,
searching in logical order for the first tie. A Boolean scan can stop
at the first true value for `argmax` or the first false value for `argmin`.
In adjacent Boolean rows, a byte search can locate the first zero on
forward rows or locate the first reversed block containing a zero.
Strided float fallback scans preserve the original NaN comparisons.

The first float batch was gated by the existing ordered-merge mode helper,
which disables that path on Fluffy WSL. Bit screening makes the additional
gate unnecessary for the batch. With it removed, the 4,096-value strided
float search moved from 95.7 to 16.4–21.4 µs in two focused repeats. The
same int64 search moved from 86.6 to 12.6 µs, with NumPy around 11.0 µs.
For 256 × 128 float64 inputs, reversed `argmin` moved from 109.7 to
10.0–10.2 µs and packed last-axis `argmax` went from 27.9 to 6.7–7.8 µs.
The full functional suite passed. All 38,656 differential observations
matched the previous build, including indices, error messages and
floating-point flags in four rounding modes.

Seven of the eight new native comparisons met target. The remaining
strided int64 search reached 0.894× NumPy. Focused wide int64 extrema along
rows also remain below target. Across all operations, 14 of 2,041 native
comparisons missed target. The common benchmark was omitted by request.

### Use typed traversal for predicates and scalar membership

Audit the remaining generic reads in predicates, scalar membership,
unique and sorting, index normalization, and arithmetic before editing.
The six numeric predicates shared a loop that redispatched on storage
dtype for each element in a strided view. For integer and Boolean inputs,
all outcomes are constant except integer `signbit`. Fill constant Boolean
outputs directly and compare int64 signs without a float conversion.
Float predicates classify bits with the existing packed entry and a
typed portable remainder. Preserve the C-order result layout.

For stepped float and signed integer input, advance by rows. For transposed
matrices, classify adjacent input values into a tile and write the tile in
logical order. For fully reversed float spans, classify packed blocks in
physical order and reverse their Boolean bytes during the copy. On Fluffy
WSL with GCC 13.3, the initial typed pass reduced stepped 256 × 128 float
`isnan` from 19.5 to 2.3 µs. Transposed int64 `isfinite` fell from 79.7 to
0.43 µs. The first transpose tile reduced float `isfinite` from 92.1 to
13.7 µs. Direct backward classification still took 12.6 µs for reversed
float `signbit`, motivating reuse of the packed classifier.

Scalar membership dispatches the input dtype once and advances by spans.
Preserve the float short-circuit order because it determines whether later
signaling NaNs are examined. Integer and Boolean membership can scan a
Fortran-contiguous buffer in physical order, normalizing Boolean bytes
as they are compared.

In final Fluffy WSL fixture repeats, the fully reversed 256 × 128 float
`signbit` improved from 70.8 to 4.24–4.34 µs. Stepped 4 × 32 × 32
float `isnan` fell from 10.7 to 1.68 µs, integer `isfinite` from 11.4 to
0.16 µs, integer `signbit` from 10.4 to 1.19 µs, and absent float
membership from 9.04 to 1.72–1.77 µs. Absent transposed int64 membership
in the 256 × 128 layout sweep moved from 70.8 to 4.90 µs. Transposed
128 × 256 float `isfinite` improved from 93.0 to 14.6–15.0 µs and
remains below the NumPy target.

The full functional suite passed. All 31,360 differential observations
matched the previous build, including exact values, exceptions, and
floating-point flags across four rounding modes. The checks include
partial transpose tiles, reversed blocks, empty axes, signaling NaNs,
and Boolean output buffers.

Ten of the 12 new Fluffy WSL native comparisons met the 1.2× target.
The two misses were the small and large transposed float `isfinite`
cases. Across all operations, 14 of 2,053 comparisons missed target.
The common benchmark was omitted by request.

### Preserve column-major storage for predicate allocations on request

NumPy's default predicate allocation keeps column-major layout for a
transposed packed input. On Fluffy WSL, forcing NumPy to allocate a
row-major Boolean result increased the 128 × 256 transposed `isfinite`
timing from about 3.8 to 26 µs. The prototype `isfinite(a.T).T` reused the
packed predicate and returned a view in about 3.8 µs.

The six numeric predicates now support `order="K"` for column-major
contiguous inputs. Allocate the Boolean buffer in physical order and
return a column-major view of it. The default is `order="C"`, which
also supplies the allocation layout for other inputs when using `K`.
A supplied output buffer determines the result layout. Compare NumPy
and nvarray with the same output order in the transposed benchmark rows.

On Fluffy WSL the 128 × 256 `isfinite` full benchmark took 5.12 µs
with `K` and 13.57 µs with `C`. NumPy took 4.96 and 24.82 µs for the
matching layouts. On three focused repeats of the full column-major
fixtures, `isnan` and `isinf` took 6.5–6.8 µs versus about 5.1 µs for
NumPy, and `signbit` took 4.1 µs versus 5.0 µs. Other finite data reached
about 3.8 µs for `isfinite` on both libraries.

The full functional suite passed 11,945 tests. Values and ARM64 flags
matched between `C` and `K` for all six predicates across four rounding
modes. Eight of the 12 new column-major benchmark cases met target.
Across all operations, 18 of 2,065 native comparisons missed target.
The common benchmark was omitted by request.

### Reuse packed operations for column-major elementwise output

Extend the opt-in predicate layout to the basic arithmetic, comparison,
logical, and bitwise calls and the measured unary operations. Use packed
views for matching column-major contiguous operands or for a compatible
array paired with a Python scalar. Reverse the result axes as a shared
view. Use the existing `asarray` route for an exact NumPy ndarray so a
column-major input reaches the layout check without a row-major copy.
Default allocation, broadcasting fallbacks, and caller-provided outputs
keep their existing semantics.

The initial native trials showed that output layout removes most of the
gap but leaves some operations near NumPy parity. On Fluffy WSL, the
256 × 128 float add went from about 42.2 to 8.35 µs against NumPy's
8.89 µs for the same output layout. Float logical AND moved from about
43.9 to 10.2 µs against NumPy's 16.1 µs. On George2 with GCC 11.4, the
same layout brought float less-than from about 90.6 to 11.4 µs, with
NumPy at about 9.4 µs in that trial.

The ARM64 functional suite exposed a compiler-sensitive comparison on
the middle row of mirrored float inputs. Both operands refer to the
same value. An actual ordered comparison has to execute so that quiet
and signaling NaNs raise invalid. Use independent volatile reads for
that row. The packed layout tests exercise the existing warning and
floating-point semantics across both layout choices.

The initial view-based path left all 24 new small Fluffy WSL comparisons
below target. Allocate directly in column-major order for same-dtype
comparisons, integer arithmetic and bitwise operations, small float
add/subtract/multiply, and logical NOT. Reuse the typed kernels and avoid
the temporary input and output views on those paths. In the final full
benchmark, small float add reached 272 ns versus NumPy's 369 ns and
small less-than reached 244 ns versus 360 ns. Fourteen of 24 small cases
met target. For large cases, logical AND took about 10 µs versus 16 µs
and float addition took 8.67 µs versus 9.21 µs. George2 large float
less-than took 11.22 µs versus NumPy's 9.17 µs.

Both full functional suites passed. All 12,736 compiled comparisons on
each host matched results, exceptions, warnings, and floating-point flags
under four rounding modes. Both native full runs reached target on 18 of
the 48 new column-major comparisons. Across all operations, Fluffy WSL
had 51 and George2 had 56 of 2,113 comparisons below target. The common
benchmarks were omitted by request.

### Read index and repeat-count buffers by their storage dtype

Each nvarray has one storage dtype. Dispatch once for integer or
Boolean index and count buffers in the vector `take`, column gather, and
native `repeat` paths. Normalize Boolean indices and counts to 0 or 1.
Copy the selected data bytes unchanged on the existing general gather
path, including noncanonical Boolean bytes from a borrowed buffer.
Column gathers validate and convert indices to source offsets in one
pass. The default `take` axis reads a one-dimensional base array at its
original stride, avoiding a copy of the entire source. Strided
`unravel_index` compacts its input and reuses the packed
arithmetic loop for both C and Fortran order.

The audit also found generic reads in broadcast `ravel_multi_index`,
weighted `bincount`, and sort/search fallbacks. Those paths have separate
broadcasting, accumulation, or ordering constraints. A separate Fluffy
WSL trial of 4-, 8-, 16-, and 32-element tiles for transposed column
gathers showed no speedup over the existing copy loop.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, gathering 32 values from
a reversed 65,536-element source went from 21.17 to 0.16 µs
(NumPy 21.06 µs). With 2,048 indices, strided `unravel_index` went
from 216.87 to 6.26 µs in C order (NumPy 6.95 µs) and from
182.63 to 6.93 µs in Fortran order (NumPy 6.83 µs). Reversed-vector
`take` went from 31.94 to 6.24 µs with 2,048 stepped integer indices
(NumPy 6.63 µs), and from 24.03 to 1.44 µs with 2,048 Boolean indices
(NumPy 4.97 µs using equivalent integer indices). Wrapped vector take
with 2,048 stepped indices still took 10.78 µs against NumPy's 6.07 µs.
With 8,192 stepped native repeat counts the time went from 27.47 to
21.98 µs (NumPy 39.50 µs).

The full functional suite passed 12,010 tests with 65 skipped.
10,584 before-and-after comparisons matched values, raw bytes, strides,
and exceptions. Eleven of the twelve new cases met the 1.2× target.
The 1,024-index strided `unravel_index` case reached 1.12× in the full
run and again across three repeats of the same fixture (3.51 µs versus
3.92 µs). The native run met its per-case target in 2,079 of 2,125
comparisons. The common benchmark was omitted by request.

### Read homogeneous coordinate and bounds arrays through typed row kernels

Audit the remaining generic storage reads before changing a kernel.
The candidates include coordinate conversion, histogram accumulation,
broadcast bounds and selection, sorting and uniqueness, query and
interpolation fallbacks, arithmetic promotion, and strided reductions.
Some calls read a scalar once or combine separately typed operands.
Benchmark the generic row and strided paths independently of the previously
measured packed paths.

Reuse the broadcast row cursor for `ravel_multi_index` and dispatch once
per coordinate array. Accumulate each axis into the packed result with
native bounds checks, wrapping, or clipping. Keep the existing packed
paths and the fallback for objects with custom mode comparisons. Reuse
the typed bounds kernel for broadcast int64 `clip`, including combinations
of array, scalar, and absent bounds. Let `bincount` use its native int64
indices and float64 weights at their original strides, preserving the
order of additions to each bin. A trial changed which NaN payload
survived when several weights contributed to one bin. Use the existing
strided accumulation for arrays containing NaNs and retain the packed
weighted loop.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, broadcast
`ravel_multi_index` with per-axis modes and 4,096 outputs fell from
687.95 to 10.74 µs (NumPy 19.08 µs). Broadcast int64 `clip` with
4,096 outputs fell from 28.58 to 3.51 µs (NumPy 7.93 µs). Weighted
`bincount` with 8,192 stepped indices and weights fell from 20.44 to
12.51 µs (NumPy 15.78 µs). The measured axis-0 sort still trailed
NumPy. Its stable ordering loop is a separate candidate from typed
broadcast and histogram traversal.

All 2,788 before-and-after comparisons matched raw output bytes, shape,
strides, warnings, and exceptions, including the NaN payload cases.
The full functional suite passed 12,014 tests with 65 skips.
All six new comparisons met the 1.2× target in both full benchmarks.
The smaller `ravel_multi_index` case reached 1.43× in the full native run
and 1.42× across three repeats of the same fixture. The full native and
common runs met their per-case targets in 2,081 and 1,969 of 2,131
comparisons, respectively.

### Sort integral slices using their storage dtype

Before changing ordering kernels, measure both `sort` and `argsort`
over Boolean, narrow-range integer, wide-range integer, and float64
inputs. Include negative strides, axis zero, transposed last axes, and
reversed vectors. On Fluffy WSL, the strided `unique`, `cumprod`,
`cumsum`, `argmin`, `prod`, `where`, and wrapped `take` fixtures
already beat NumPy. The clearest remaining gaps were Boolean sorting
and 64-element integer slices that missed the existing 128-element
bucket threshold.

Reuse the bounded integer bucket scan for value sorting and stable index
sorting. Use local bucket storage for short index sorts and apply the
bucket path to slices with at least 32 values. Wider-range value sorting
packs one slice into the output or a reusable scratch buffer and sorts
the int64 values directly. Equal integer values have identical bytes.
Boolean values can be counted and written directly, while Boolean
`argsort` preserves input order within the false and true groups. Other
sorts retain their comparison order and gather selected bytes through
typed storage.

A standalone wide-integer trial found that packing comparison keys for
stable index sorting gave little benefit at 32 or 64 elements. Packing
values for direct sorting reduced the larger part of the value-sort cost.
Stable byte-wise radix sorting took about 250 µs on the 256-element
strided slices versus 544 µs for indirect comparison sorting. At 64
elements the radix prototype took about 92 µs versus 63 µs, so use it
from 256 elements after the narrow-range check. Keep its scratch buffers
across slices in one call. If the workspace allocation fails, use the
comparison sort.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, sorting 64 Boolean values
per strided column fell from 40.95 to 3.68 µs (NumPy 25.56 µs).
Narrow-range int64 `argsort` on 64 values per column fell from 73.62
to 12.71 µs (NumPy 53.43 µs). Wide-range int64 `sort` on 256 values
per column fell from 592.93 to 258.03 µs (NumPy 349.89 µs), and
`argsort` fell from 572.39 to 249.43 µs (NumPy 380.33 µs). The
256-element strided float64 comparisons still trailed NumPy.

All 10,240 before-and-after comparisons matched raw output bytes,
indices, shapes, strides, warnings, and exceptions across ranks one
through four. The full functional suite passed 12,020 tests with 65
skips.

All 12 new cases met the 1.2× target in the full native and common runs.
Three repeats on the same native build put the small and large wide
integer `sort` cases at 1.33× and 1.37×, and small narrow integer
`argsort` at 1.35×. Across the full reports, the native and common
builds met their targets in 2,093 and 1,978 of 2,143 comparisons.

### Reuse radix ordering for float64 and short-circuit Boolean contractions

Audit the remaining generic reads in ordering, interpolation, selection,
and reductions before changing a loop. On Fluffy WSL, strided
`nansum`, axis-zero `argmin`, and `unique` already beat NumPy in the
measured cases. Strided row `nanmin` and `nanmax` and multidimensional
`interp` still trailed. The largest gaps in this pass were long float64
sorting slices and Boolean `dot` and `inner` loops that evaluated every
pair with a shared true value already present.

Reuse the stable radix pass for long float64 slices on IEEE binary64
builds. Encode numeric order once per value and retain the original index.
Both zero signs receive the same key. The existing comparator handles
slices with NaNs or subnormals, preserving its floating-point behavior.

Use a typed Boolean conjunction shared by `dot`, `inner`, and vector
`vecdot`. The first eight positions use a scalar early exit. For the
remaining positions, a standalone test found 32-value groups fastest
for packed vectors and eight-value groups better for stepped vectors
with no common true element. Each byte is compared with zero so borrowed
Boolean buffers with different true bytes produce the same result.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, `sort` over 256 normal
float64 values per strided column fell from 677.16 to 338.63 µs
(NumPy 467.48 µs). The corresponding `argsort` fell from 683.22 to
321.86 µs (NumPy 500.84 µs). Stepped Boolean `dot` with 65,536 values
and an early true pair fell from 31.34 to 0.05 µs (NumPy 0.46 µs).
Boolean `inner` over two sets of 32 vectors of length 2,048 fell from
3,101.26 to 7.86 µs (NumPy 5.94 µs). The measured NaN-containing
float64 sorting slices still trail NumPy.

On the 16-value float slices, the native run still missed the
`argsort` target. A short-slice trial that selected the dtype and
direction before insertion sort, and a second trial that packed numeric
keys first, both ran slower than the existing comparison loop.

All 4,968 before-and-after comparisons matched results, types, strides,
warnings, and exceptions, including float payload bytes and stable ties.
The full functional suite passed 12,025 tests with 65 skips.
The full benchmarks met the target on 11 of 12 new native cases and
all 12 new common cases. Three repeats on the same native build put
the small float64 `argsort` case at 1.18× NumPy. The full native and
common reports met their targets in 2,103 and 1,999 of 2,155
comparisons respectively.

### Traverse typed comparison and interpolation rows directly

Audit the remaining generic dtype reads before changing the loops.
On Fluffy WSL, the measured packed row `nanmin` and `nanmax` cases
already beat NumPy. Large unsorted float64 `unique` still spends
time sorting its values. Broadcast `isclose` and multidimensional
`interp` both traversed the shape again for each output element.

For `isclose` with matching operand dtypes, dispatch before the loop
and use the existing broadcast row cursor. Keep the contiguous float
path and the generic route for arrays of different dtypes or custom
`equal_nan` objects. `allclose` uses the same comparison path for broadcast inputs.
For `interp`, dispatch on the query dtype once and carry the interval
search state across strided rows in logical order. The existing
interpolation formulas and floating-point exception handling still apply.

The longer interpolation fixture also spends time in interval search.
A standalone trial over 128 ascending sample points reduced search
time from 482 to 77 µs with a fixed number of probes. Updating only
the original search bounds with a mask reduced isolated search time
to 178 µs, but slowed the small complete fixture. Use the fixed-step
loop only for a verified strictly increasing finite table, with the
existing binary search for other inputs. Reuse the bitwise order
check so validating a table does not introduce floating-point
operations.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, broadcast float64
`isclose` at 128 × 128 fell from 318.13 to 26.86 µs (NumPy 48.70 µs).
The same int64 fixture fell from 371.20 to 33.57 µs (NumPy 48.17 µs).
Strided interpolation with 16,384 queries and 128 samples fell from
629.58 to 296.51 µs (NumPy 503.97 µs). The smaller 128-sample case
still missed the 1.2× target in the full benchmarks and reached
1.17× on three native repeats. The full native and common runs met
their per-case targets in 2,116 and 2,001 of 2,165 comparisons.
All 3,132 before-and-after checks matched. The full suite passed
12,032 tests with 65 skips.

#### Measured potential for row nanmin and nanmax

On the same machine, a 512 × 64 packed float64 input with NaNs took
7.37 µs for native `nanmin(..., out=...)` and 3.33 µs when returning
a fresh result. The corresponding `nanmax` times were 7.38 and
3.36 µs. The packed `out` path scans the input for any NaN before
deciding whether to stage the reduction and copy its result. The
fresh-result timing bounds the opportunity to remove that scan while
retaining warning-before-write behavior.

Stepped `nanmin` with 512 rows and NaNs took 32.06 µs at 64 values per
row and 89.66 µs at 256 values per row with `out`. NumPy took 18.22
and 35.70 µs. A standalone ARM64 pair-gather prototype took 6.10 and
24.15 µs for its reduction loop at those sizes, before API and output
overhead. These are measurements of the candidate kernel. It still
needs production checks for signaling NaNs, floating-point flags,
all-NaN warnings, and strided or overlapping outputs.

A portable four-lane integer-rank prototype took 29.89 µs compared
with 45.63 µs for its scalar packed 512 × 64 reduction, and 40.22 µs
versus 45.15 µs for stepped rows. On wider stepped rows it lost that
advantage. The measurements favor investigating output staging and
the strided native kernel before replacing the portable comparison loop.

#### Stage wide outputs and vectorize strided row extrema

For wide packed rows above 512 input values, stage the result before
writing to `out`. This removes the input-wide NaN scan and preserves
the destination when an all-NaN warning raises. At 512 values, staging
and direct output had similar costs. At 17 finite values, staging
added about 55 ns, so small inputs retain the existing scan. Empty
outputs retain the supplied view. The shared fallback uses the typed
min or max loop with the operation selected before scanning each row.

The ARM64 row kernel now also reads a pair of elements at a time from
reversed and step-two inputs. Each load stays within the logical row.
The zero-sign correction follows logical order. The existing
floating-point mode check and signaling-NaN retry also apply to the
new layouts. The full benchmark measures reversed and step-two rows
with reused output at both standard sizes.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, the native full report
put packed `nanmin` and `nanmax` at 3.55 and 3.51 µs for 512 × 64,
down from 7.39 and 7.38 µs in the previous report. Reversed rows took
6.91 and 5.13 µs. Step-two rows took 6.74 and 6.64 µs. The four
strided cases were 2.29–3.20× as fast as NumPy. In a separate focused
test of 512 × 256 step-two rows, `nanmin` fell from 66.66 to 24.31 µs
and `nanmax` from 129.76 to 25.39 µs. NumPy took 36.13 and 36.47 µs
in that same run.

In the finite-only check, the 17-value calls were back to 129–139 ns
with the staging cutoff. The 3 × 33 finite `nanmax` case took 268 ns,
up from 239 ns. The 8 × 33 finite `nanmax` case stayed at 183–186 ns.

All 8,640 before-and-after checks matched result bytes, strides,
warnings, exceptions, and floating-point flags. The functional suite
passed 12,040 tests with 65 skips.

The common build reduced the packed 512 × 64 times from 29.27 to
14.96 µs for `nanmin` and from 43.04 to 35.30 µs for `nanmax`. Its six
512 × 64 row cases still took 1.04–2.97× as long as NumPy. The six
8 × 33 common cases and all 12 native row cases met the 1.2× target.
The full native report met 2,121 of 2,173 targets, with 52 misses. The
full common report met 2,011, with 162 misses.

### Dispatch strided gathers, unary outputs, and Boolean lengths by storage dtype

The audit covered generic storage reads, dtype checks inside loops, and
Python scalar extraction in indexing and assignment, sorting and search,
reductions and linear algebra, unary operations, binary operations and
predicates, and creation and conversion. Some hits dispatch once per
row, access a scalar, or promote two operands with different storage
dtypes. For the selected single-input paths, the existing dtype is
sufficient to select the typed loop before traversal.

Multidimensional `take` now normalizes the typed index buffer once and
copies directly from the selected axis in result order. Packed suffixes
copy as blocks, and strided suffixes use the existing typed span copy.
The optimized vector and matrix-column paths and custom indexing
behavior remain available. Strided `sin` and `sqrt` with `out=` use
typed row traversal and retain the existing alias checks. Boolean
`squared_length` uses the contiguous count kernel for either direction
and direct byte reads for other strides. All Boolean reads in these
computations interpret any nonzero byte as true.

GCC on Fluffy WSL folded the legacy Boolean sine calls for zero and
one. A first typed loop passed variable arguments to libm and raised
FE_INEXACT for true values. The typed branch uses the two constant
arguments to match the prior behavior.

Direct Boolean byte reads alone left the large packed count around
1.33 µs. In a standalone GCC 13.3 trial at 16,384 elements, widening
every byte during accumulation took 1.32 µs, eight-byte integer
grouping took 0.49 µs, and 16 byte accumulators widened after each
1,024-element block took 0.34 µs. The last version gives the compiler
a short byte loop it can vectorize and keeps every lane at or below 64.
Share it across packed `squared_length`, `count_nonzero`, and
Boolean `sum`. Short and nonunit-stride inputs keep their typed loops.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, the focused times for
the full-report fixtures at their larger sizes were 25.54 to 6.09 µs
for 1,024 multidimensional `take` indices, 417.89 to 241.67 µs for
strided integer `sin` with `out=`, and 79.04 to 15.37 µs for
the corresponding `sqrt`. The NumPy times were 2.62, 231.01, and
11.48 µs respectively. At 32 indices `take` fell from 2.01 to 0.44 µs
against NumPy's 0.94 µs. At 16,384 packed Boolean values,
`squared_length` fell from 1.33 to 0.38 µs against 0.82 µs for
NumPy's equivalent `count_nonzero`.

At the same packed Boolean size, `count_nonzero` fell from 1.40 to
0.48 µs (NumPy 0.86 µs) and `sum` from 1.45 to 0.43 µs (NumPy
7.98 µs). Nine of the 14 added cases met their target in each full
report. The larger `take` case and both sizes of each strided
transcendental output still missed in both reports. The native full
run met 2,132 of 2,187 targets, with 55 misses. The common run met
2,018, with 169 misses.

The full native snapshot showed 6.73 µs for the 512 × 3 float64
`mean(..., out=...)` case. Repeating that same fixture gave medians
of 1.66 µs in the previous build and 1.75 µs in the final build
(NumPy 6.41 µs in the latter comparison).

The 2,718 before-and-after checks matched result bytes, strides,
warnings, exceptions, and floating-point flags. The full functional
suite passed 12,052 tests with 65 skips.

### Reuse typed traversal for general reductions and contractions

The remaining generic dtype reads include the general reduction and
contraction loops, determinant packing, some sorting and search
fallbacks, scalar expansion during creation, and promotion between
independently typed operands. The general `sum` and `mean` loops
recalculated their input and result positions for each element. Compute
the effective result strides once, setting the reduced strides to zero.
Advance the existing row cursor in logical order and dispatch the
accumulation by storage dtype before scanning. The specialized
three-dimensional and packed paths are still available.

For `dot` and `inner`, read same-dtype operands directly. Keep the
existing Boolean conjunction and integer wraparound behavior. The first
typed trial let GCC fuse multiplication and addition where the batched
`inner` fallback previously rounded each product. It also changed
which NaN payload survived a packed sum. Verify these separately from
throughput when evaluating the kernels.

Use a scalar floating accumulator for the general reduction. In the
batched `inner` path, round each product before adding it. The
Boolean-left floating path evaluates the multiplication even for a
true left operand, so a signaling NaN on the right is quieted at the
same point as before. The 16,586 before-and-after checks matched raw
result bytes, strides, warnings, exceptions, and floating-point flags
under all four rounding modes on Fluffy WSL.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, strided 4D `sum`
with 8,192 values fell from 56.49 to 6.01 µs for float64, from 54.14
to 6.14 µs for int64, and from 54.41 to 7.36 µs for Boolean output.
Float64 `mean` fell from 58.56 to 6.85 µs. Batched float64 `dot`
over 2,048 strided contractions of length 128 fell from 988.45 to
217.69 µs. Float64 `inner` fell from 417.67 to 183.11 µs.

The native full report placed all eight new four-dimensional reduction
cases at 2.25–4.16× NumPy. Its eight contraction cases all remained
below 1.2×. The largest float64 `inner` case reached 1.12× in that run.
The common report placed its eight reduction cases at 2.16–4.13×,
and the contraction cases remained below 1.2×. Three repeats per
backend put the smaller and larger float64 `inner` fixtures at 1.17×
and 1.14× for native, and at 1.11× and 1.14× for common.

The full functional suite passed 12,063 tests with 65 skips.
The full native run met 2,144 of 2,203 targets, with 59 misses.
The common run met 2,018 targets, with 185 misses.

### Share input loads across batched dot and inner outputs

In the strided batched paths, each output originally traversed both
contraction inputs independently. A portable C++ trial on Fluffy WSL
with GCC 13.3 used 128 left vectors, 16 right vectors, and 128 values
per vector. Float64 `dot` took 183.01 µs in the scalar prototype,
37.64 µs grouping eight outputs with direct reads, and 34.21 µs
grouping eight outputs with the right values packed by contraction
position. For int64, the scalar, direct, and packed times were 166.55,
44.21, and 46.72 µs. Keep right-hand packing for float64 and direct
reads for int64.

Each grouped accumulator retains the original order over the contracted
axis. Use the separate-rounding compiler controls for `inner` and the
ordinary multiply-add expression for `dot`. An explicit volatile
product in each packed float64 lane took 65.91 µs versus 28.24 µs with
contraction disabled at compilation. Keep the scalar paths for
exceptional floats, trapping floating-point modes, and sizes outside
the range measured for the tile. The full benchmarks reuse the
existing strided fixtures and comparison thresholds.

The floating-point mode check is independent of the native kernel
macros so the common build can use the same grouped loop. The
bounded-domain check reads input bits before any floating-point
operations. Out-of-domain inputs use the original paths. The final
partial tile repeats in-range right-vector addresses and copies only
the requested outputs.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, the unchanged
2,048-output fixtures improved from 206.09 to 49.27 µs for float64
`dot`, 182.24 to 39.53 µs for float64 `inner`, 199.60 to 49.36 µs
for int64 `dot`, and 186.71 to 47.97 µs for int64 `inner`.
The 2,883 before-and-after checks matched result bytes, strides,
warnings, aliased outputs, and floating-point flags under all four
rounding modes in both the native and common builds. The functional
suite passed 12,066 tests with 65 skips.

All eight strided contraction cases reached the 1.2× target in both
full runs. Native ratios were 3.74–5.50× NumPy and common ratios
were 3.75–5.57×. Across the full benchmarks, native met 2,148 of
2,203 targets, with 55 misses. Common met 2,033, with 170 misses.

### Gather single-axis indices directly and rank adjacent float extrema

The audit covered typed index normalization and copying, the adjacent
extrema loops, remaining generic reads in uniqueness and search,
matrix packing, and unary output fallbacks. In the measured
multidimensional `take` case, the source stores only one vector.
Validate and gather each int64 index directly into the fresh result
instead of allocating and rereading a normalized index array. The
general axis path can still reuse normalized indices across multiple
source slices. Trim trailing singleton index dimensions before choosing
the inner span so a shaped index vector can visit several adjacent
logical values per row. The selected path handles the usual
bounds-checked mode and copies the original eight-byte values.

For the common float64 arg extrema path, combine exceptional-value
classification with the scan for the extreme. Compare monotonic bit
keys in eight independent lanes. After the scan, search for the first
equal value in logical order. The equality search treats both zero
signs as a tie. NaNs and subnormals go through the original scalar
comparisons to retain the platform's floating-point behavior.

On Fluffy WSL with GCC 13.3, a standalone argmax over 256 × 128
float64 values took 34.87 µs with a separate validity pass and
21.09 µs with eight ranked lanes. At 1,024 stepped indices, the
standalone gather took 1.10 µs with a temporary normalized array,
0.85 µs with branchless safe-address selection, and 0.63 µs with
an inline bounds check. Use the inline bounds check before reading
the selected element. The full benchmarks use the existing fixtures.

With GCC 13.3 and NumPy 2.5.5, the 1,024-index multidimensional
`take` case fell from 6.01 to 0.87 µs in the native build and
from 6.07 to 0.98 µs in the common build. The native 1,024-index
stepped vector case fell from 2.97 to 1.50 µs. The common
256 × 128 row `argmax` fell from 41.93 to 23.07 µs (NumPy
12.57 µs), and the reversed `argmin` from 24.08 to 19.46 µs
(NumPy 21.26 µs).

All 3,700 before-and-after checks matched in each build, including
raw data, aliased output, bounds errors, first ties, and
floating-point flags under four rounding modes.

The full multidimensional `take` result reached 2.65× NumPy in
native and 2.79× in common. The stepped vector case reached 3.53×
and 3.52× respectively. The common reversed `argmin` case reached
1.16× in the full run and 1.16× across three repeats on the same
build, below the 1.2× target. Common row `argmax` still trailed
NumPy. The functional suite passed 12,069 tests with 65 skips.
Across the full reports, native met 2,151 of 2,203 targets with
52 misses, and common met 2,039 with 164 misses.

### Keep broadcast assignment and multidimensional uniqueness in typed storage

The audit found that the general same-dtype assignment fallback
boxed every source element to take a snapshot, even for disjoint
broadcasts. Use the existing broadcast row cursor and copy from the
source buffer when disjoint. For overlap, copy the logical source
once and reuse its typed snapshot for all broadcasts. Advance the
outer cursor once per block when source and destination both have
packed rows. Retain Boolean byte normalization where the previous
fallback normalized it.

The first typed assignment trial preserved signaling-NaN bytes but
omitted the invalid flag from the Python float conversion's comparison
against its error sentinel. Check source bits for signaling NaNs
before writing. For that input, keep the comparison at each element
in logical assignment order while copying the original bytes.

Multidimensional `unique` options used Python tuples and dictionaries
for ordinary data. Reuse the typed vector grouping path for flattened
inputs and the typed row sorter for axis-zero inputs. The row path
also handles NaN-containing data. Record group boundaries once and
emit values, first indices, inverse indices, and counts directly
from typed buffers. Preserve the inverse index shape and the first
representations of ties such as signed zero.

On Fluffy WSL with GCC 13.3 and NumPy 2.5.5, the focused large
overlapping assignment fell from 103.08 to 3.43 µs (NumPy 5.20 µs).
The four-dimensional broadcast assignment fell from 872.36 to 26.11 µs
(NumPy 52.61 µs). With 4,096 strided int64 elements, flattened
`unique` with all options fell from 569.57 to 25.47 µs (NumPy
115.82 µs). Axis-zero `unique` fell from 314.27 to 9.51 µs (NumPy
122.27 µs). All 2,880 before-and-after checks matched result bytes,
shapes, strides, exceptions, warnings, and floating-point flags.
The functional suite passed 12,074 tests with 65 skips.

Six of the eight added cases met target in both full reports.
Overlapping stepped assignment reached NumPy parity across three
isolated repeats on each unchanged build. Native met 2,152 of 2,211
targets, with 59 misses. Common met 2,035, with 176 misses.
The common full snapshot put three 512 × 3 standard-deviation
fixtures at 12.90–13.61 µs. Isolated repeats with the same common
extension and fixtures gave 4.72–4.99 µs.

### Typed strided unary output and column-major elementwise results

An nvarray has one storage dtype. Audit typed reads, writes, and stride
calculations separately from promotion between operands or conversion at
the import boundary. This pass covered the generic readers in elementwise
arithmetic and predicates, packing and creation, indexing, and search.
The unary output fallback still switched on storage
dtype and recomputed source and destination offsets for every element.
Dispatch once and walk both layouts with the existing row iterator.
Keep the overlap checks in front of the loop, since writing a shifted or
reversed alias can overwrite values that have yet to be read. The older
strided-source path that writes to a packed destination already uses typed
span kernels and checks dtype once per span.

For matching packed column-major inputs with default casting and no supplied
destination, allocate in column-major order and invoke the regular packed
unary, logical, or floating divide kernels directly. Keep the existing
dispatch for conversions and unsupported layouts. Predicates can use the
same direct allocator. Removing the intermediate transpose views mainly
improves short calls. At 128 × 256, elapsed time is dominated by the kernels
and buffer traffic, and the large sign, square, sqrt, floor, and divide
cases in the focused native run remained near NumPy parity.

On Fluffy WSL (Linux ARM64, GCC 13.3, CPython 3.15.2, NumPy 2.5.5), the
focused native medians for 16 × 8 column-major calls went from 0.390–0.403
to 0.217–0.239 µs for absolute, negative, invert, square, sqrt, and floor.
Logical and/or/xor went from 0.538–0.583 to 0.260–0.277 µs, and divide
went from 0.630 to 0.245 µs. With a reversed 4 × 512 × 8 source and
stepped output, the native medians changed as follows.

| Operation | Before (µs) | After (µs) | NumPy (µs) |
| --- | ---: | ---: | ---: |
| negative, float64 | 69.620 | 7.975 | 11.710 |
| absolute, int64 | 71.568 | 12.558 | 15.520 |
| invert, int64 | 67.465 | 8.561 | 13.298 |
| invert, bool | 73.999 | 7.915 | 10.936 |
| positive, float64 | 67.057 | 7.356 | 12.592 |

The smaller 4 × 4 × 8 strided-output cases improved from 1.056–1.134 µs
to 0.612–0.669 µs and still trail NumPy. The native differential against
the old extension matched output bytes, strides, warnings, and
floating-point flags across 928 cases, including NaNs, signed zero,
subnormals, integer minimum, overlap, and all four rounding modes.
The new common extension matched the same reference in those checks.

In the full reports, the ten 16 × 8 column-major cases reached
1.47–1.66× NumPy in native and 1.26–1.55× in common. Four of the five
large strided-output cases met target in both full runs. The large
int64 absolute result was 1.18× native and 1.16× common. Repeating the
identical fixture on the unchanged builds gave 1.25× native and 1.23×
common, so this case remains borderline. Large column-major divide
repeated at 0.99× native and 0.77× common. The full reports show
2,168 of 2,221 targets met in native and 2,055 in common, with 53
and 166 misses respectively. The full functional suite passed 12,079
tests with 65 skips on each build.

### Vectorization review of float predicates and wide NaN extrema

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), coalesce adjacent inner
dimensions whose strides describe a single linear span, even when that
span steps over elements. This also reduces row setup for integer
signbit and scalar membership. The portable pass reduced large stepped
`isnan` from 1.60 to 1.36 µs and large stepped membership from 1.75 to
1.35 µs. Deinterleaved ARM64 loads brought large stepped `isnan` to
1.07 µs (NumPy 2.19 µs) and its small case from 299 to 160 ns (NumPy
475 ns). A valid trailing value keeps the deinterleaved loads inside the
source extent. The constant-stride portable fallback also handles
negative steps.

Packed 32-bit mask classification and repeated finite block screening
did not consistently beat the existing large dense predicate paths in
isolated trials. On these fixtures, the existing dense cases stay close
to NumPy. All 3,180 differential records for predicates and norms matched
the previous build, including result bytes, flags, errno, and warnings
under four rounding modes.

The full native run had eight strided predicate rows below 2.0× NumPy,
down from eleven. The common run had ten, also down from eleven.
Large stepped membership reached 2.39× native and 2.40× common.
The 32 × 64 order-2.5 norm took 14.62 µs native and 14.93 µs common,
or 1.14× and 1.15× NumPy, respectively.

Reviewed kernel families against the native and common reports. The
highest-confidence issues were output shuffles in fully reversed float
predicates and the sequential common loops for wide NaN extrema. The
packed and stepped arithmetic, comparisons, selection and transport,
sorted queries, contractions, and platform vector math have different
limits. In particular, common division reads the divisor buffer before
the quotient loop, the strided integer-input sqrt path must convert and
scatter, and the common arg-extrema ranking pass rescans for the first
tie. These were identified separately from the changes below.

The six predicate fixtures labeled as transposed with column-major
output were actually reversing both axes. Use a real transpose for
the column-major fixture and retain fully reversed fixtures with
their own labels. Check thresholds against the matching layout.

For ARM64 float predicates, read each reversed block from its low
address, reverse the packed Boolean output in registers, and store
directly. For signed infinity tests, compare the whole bit pattern
instead of combining a magnitude test with a separate sign test.
Both builds can fill a confirmed finite prefix without a temporary.
In common, taking negative-stride loads directly took 12.6–15.0 µs
for 32,768 elements, compared with 4.2–7.6 µs using the old block
copy for signbit, isnan, isinf, and isfinite. Load in physical order
and write the output in reverse so GCC can vectorize the loop.
Finiteness needs only the high 16 bits of each binary64 value.
On George2, standalone reverse-load/store comparisons for 32,768
values also favored the forward-load loop with reverse stores.
GCC 11.4 took 20.4–24.1 µs compared with 24.7–38.3 µs for blocked
classification and copying. Clang 14 took 12.9–14.7 µs compared with
17.8–19.9 µs.

For wide common NaN extrema, standard C++ `fmin` and `fmax` with
independent accumulators are a better fit for GCC on AArch64 than
ranking binary64 values as integers. On Fluffy WSL with GCC 13.3,
the integer-key prototypes took about 30–41 µs for 512 × 64 rows.
The compiler-min/max prototype took about 7.5–10.3 µs, without
API or output staging costs. Keep the faster existing native NEON
extrema kernel. Enable the compiler path where this lowering was
verified, preserve the first zero in logical order, and use the
ordered path for signaling NaNs and non-default denormal or NaN
modes.
With flush-to-zero enabled, discarding the speculative floating-point
environment lost the input-denormal status bit. The guarded kernel
uses the original traversal in that mode.

On George2 (Linux x86-64), GCC 11.4 emitted calls to scalar libm
for the same grouped row prototype. It took 72.5–73.2 µs versus
29.9–30.5 µs for the ordered loop. Clang 14 took 17.3–17.4 µs
grouped versus 22.2–22.6 µs ordered. These were standalone kernel
comparisons with the same 512 × 64 geometry and NaN positions.
The x86 builds retain the ordered code pending full-case verification.
An argmax prototype on George2 tracked the winning position in each
lane to avoid the tie-search pass. For 256 × 128 normal values, it
increased the GCC time from 57.8 to 63.9 µs and the Clang time from
45.5 to 53.2 µs. On Fluffy GCC, the same design increased the
256 × 128 time from 21.1 to 32.4 µs. Keep the existing rank-and-search
implementation.

The final Fluffy WSL builds matched their respective old extensions
in 3,096 differential cases per build for bytes, layout, warnings,
and floating-point flags. The common build also matched 252 checks
of ARM floating-point control and status, including flush-to-zero and
default-NaN modes. Each functional suite passed 12,085 tests, with
65 skipped.

Focused unchanged fixtures on Fluffy WSL (ARM64, GCC 13.3,
CPython 3.15.2, NumPy 2.5.5) measured the following medians.

| Operation and layout | Build | Before (µs) | After (µs) |
| --- | --- | ---: | ---: |
| nanmin, packed rows | Common | 16.17 | 4.22 |
| nanmax, packed rows | Common | 35.11 | 4.02 |
| nanmin, reversed rows | Common | 34.12 | 4.17 |
| nanmax, reversed rows | Common | 16.09 | 4.21 |
| nanmin, step-two rows | Common | 16.06 | 6.43 |
| nanmax, step-two rows | Common | 34.20 | 6.44 |
| nanmin, axis 0 | Common | 13.37 | 6.29 |
| nanmax, axis 0 | Common | 28.03 | 6.32 |
| isnan, fully reversed | Native | 6.48 | 4.05 |
| isinf, fully reversed | Native | 6.52 | 4.06 |
| isneginf, fully reversed | Native | 10.15 | 3.62 |
| isposinf, fully reversed | Native | 10.09 | 3.88 |
| isnan, fully reversed | Common | 7.55 | 5.13 |
| isinf, fully reversed | Common | 7.52 | 5.38 |
| isfinite, fully reversed | Common | 7.56 | 3.65 |
| isfinite, column-major | Common | 4.93 | 3.50 |

The large common NaN extrema cases reached 1.75–3.53× NumPy in
the full run. The six large reversed predicate cases reached
1.24–3.49× in native and 0.99–3.22× in common. Large transposed
`isnan` and `isinf` still trail NumPy in both builds. The new full
reports have 2,231 comparisons each. Native met 2,183 targets,
with 48 misses. Common met 2,070, with 161 misses.
Three unchanged-build repeats put the common reversed `isnan` and
`isinf` cases near NumPy parity. The narrow-exponent reversed
`isfinite` case took about 3.88 µs with the direct prefix fill,
compared with 4.48 µs before.

### Follow-up on row arg extrema, stepped sqrt, and packed float loops

On Fluffy WSL (GCC 13.3, AArch64), the unchanged common build took
22.07 µs for argmax over 256 × 128 float64 rows. A standalone grouped
min/max prototype took 9.7–10.8 µs when NaN detection ran alongside
the reduction and 22.9 µs with a separate special-value pass. The
grouped path still searches in logical order for the first tie. It
restores the floating-point environment and retries the original
traversal for NaNs, including signaling NaNs. Non-default denormal
or NaN modes retain the original traversal.

For stepped int64 sqrt, grouping scalar conversions and using
the compiler sqrt builtin took about 11 µs in short standalone
rows, similar to the scalar loop. Coalescing pitched spans and
using NEON conversion and square root on exactly the selected
input lanes gave 8.19 µs in the full-size focused native fixture,
compared with approximately 14–15 µs before. A negative input
stops the vector prefix before the affected block, and the
original scalar call retains the platform's negative-domain
behavior. Coalescing only crosses an axis if both buffers keep
the same pitch.

A portable divide probe interleaving divisor checks and quotient
blocks took 13.0–13.4 µs, compared with 14.5 µs for its two-pass
reference. The packed allocation path on common AArch64 can
instead try the quotient loop without a divisor pass and replay
through the existing checked path if hardware reports invalid,
divide-by-zero or overflow. This is limited to fresh output and
floating-point modes where a speculative operation cannot trap.

The standalone predicate prototypes did not improve on the
existing 64-bit magnitude comparison by shifting away the sign
or separately testing the high and low words. On George2
(GCC 11.4) an exact exponent screen and a constant output fill
took 9.72 µs on 32,768 finite values with varied magnitudes,
compared with 18.89 µs when packing every result. Screening every
block in the NaN-heavy case took 24.70 µs versus 16.39 µs for
direct classification. Screen just the confirmed finite prefix
and fall through to full comparison after an ambiguous block.

In the first integrated common run, grouped row argmax took
9.69 µs versus 22.07 µs before, and reversed argmin took 6.47 µs
versus 18.46 µs. Large column-major divide took 8.51 µs versus
11.53 µs, and coalescing the stepped integer sqrt spans reduced
the common result from 14.57 µs to 10.75 µs. Native stepped sqrt
fell from 16.04 µs to 8.19 µs. The exact finite prefix reduced the
common column-major isinf median from 4.98 µs to 3.99 µs, with
matching times on the tested NaN-heavy input. The ARM table-based
Boolean packing prototype failed to improve the existing isnan
loop on varied data, so the NaN classifier is unchanged.

An initial fmin/fmax trial used a grouped numeric result and
fixed the quiet-NaN payload after the fact. It matched result
bytes but a wider floating-point status check found that GCC's
original common loop sets invalid for some quiet-NaN lanes.
The location of the NaN in the full vector or scalar tail
matters. Scan in blocks and replay from the first block containing a
NaN, preserving the completed finite prefix and retaining the original
traversal's flags and payloads.
For the 32,768-element positive fixture, common fmax fell from
12.54 to 8.51 µs. With quiet NaNs every 71 elements, it held at
about 22.2 µs. The 1,024-element NaN-heavy fmax fixture took 0.86
µs versus 0.82 µs before, reflecting the cost of replaying the
first block.

The final common repeats used medians over three unchanged-build
runs. Common row argmax took 9.17 µs (NumPy 12.58 µs), reversed
argmin 6.85 µs (NumPy 21.82 µs), and fmax/fmin on 1,024 values
0.389/0.390 µs (NumPy 0.466/0.471 µs). The corresponding old
fmax/fmin times were 0.557/0.559 µs. Column-major divide took
8.54 µs (NumPy 9.32 µs), and stepped integer sqrt took 11.44 µs
(NumPy 11.49 µs). The finite column-major isinf fixture took
4.24 µs (NumPy 3.83 µs). Those last three common cases remain
below 1.2×. The full native stepped sqrt fixture reached 1.41×.

The final native and common builds each passed 12,088 tests
with 65 skips. Each matched its prior build in 3,168 comparisons
of bytes, layout, warnings, and flags. The common build also
matched 210 floating-point control and status comparisons and
648 quiet-NaN comparisons across operand positions and tails.
The final full reports met 2,178 native targets and 2,087 common
targets out of 2,231. The native full report's small column-major
square outlier repeated at 0.227 µs (NumPy 0.355 µs).

### Reuse packed outputs for the remaining scalar arithmetic

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the unchanged
512 × 3 float64 output fixture took 330 ns for scalar subtract, 335 ns
for multiply, and 336 ns for divide. The existing portable loop was
already auto-vectorized. Reusing the four-vector ARM loop and selecting
the scalar or array path at entry brought the trial subtract and multiply
timings to 248 and 247 ns. Scalar divide remained near 332 ns.
Dispatch matching column-major subtract directly to the packed kernel.
For disjoint matching column-major divide, use the existing checked
packed divider before setting up the generic output iterator. The
16 × 8 trials improved from 267 to 183 ns for subtract and 239 to 190 ns
for divide. The 128 × 256 cases stayed near the respective NumPy timings.

In the common build, use the existing magnitude proof for same-sign
normal inputs below four times the scalar divisor. After the proof, the
remainder needs at most two exact subtractions. For floor division,
quotients one and two need no division. Keep the divide that supplies
the signed zero and its flags for quotients below one. For quotients
near three, keep the scalar quotient reconstruction because three times
the divisor may round. In a GCC 13.3 standalone test of the same
1,536 inputs, the portable remainder took 2.81 µs versus 4.51 µs for
the scalar fmod loop. The bounded floor quotient took 2.57 µs versus
4.64 µs. A version that reconstructed every quotient took 3.60 µs.

The native full run put 512 × 3 subtract and multiply at 249 ns
each (2.18× NumPy) and divide at 309 ns (1.98×). The three 128 × 256
column-major reused outputs took 8.20–8.22 µs. A standalone GCC loop
with two disjoint float64 input buffers and one output buffer, with no
Python dispatch, took 8.31–8.89 µs on 32,768 values. That probe did
not expose enough dispatch time to close the large-case gap.

The first common run exposed a regression in large column-major
subtract. Subtraction fixes operand order, so it can skip the NaN
precheck needed for commutative operations. Removing the check brought
128 × 256 common subtract from 11.35 to 8.22 µs, versus 8.70 µs for
NumPy. Common multiply on that layout still takes 11.33 µs versus
8.95 µs for NumPy. In the final common full run, 512 × 3 floor divide
fell from 4.65 to 1.79 µs (3.98× NumPy) and remainder fell from 4.37 to
2.07 µs (3.39× NumPy).

The first native chart's 512 × 3 add outlier did not repeat. Nine
repeats of the unchanged output-reuse harness measured 266 ns, compared
with 267 ns on the previous build and 581 ns for NumPy on the new
build. The same repeats measured subtract at 263 ns versus 350 ns,
multiply at 263 ns versus 350 ns, and divide at 325 ns versus 354 ns.

The final native build matched all 15,552 differential observations
against the preceding checkout. Before and after removing the
subtraction precheck, the common builds matched another 15,552. The
comparisons checked result bytes, warnings, flags, and overlap across
four rounding modes. The final common bounded quotient and remainder
also matched the scalar path in 1,200 comparisons.

With both final benchmark runs pinned to CPU 5, 512 × 3 native output
reuse reached 2.21× for subtract, 2.20× for multiply, and 2.02× for
divide. Add reached 2.17×. Native 16 × 8 column-major subtract and
divide took 184 and 182 ns respectively. The full functional suites
passed 12,330 native tests and 12,326 common tests. The full reports
met 2,110 native targets and 2,033 common targets out of 2,291.

### Share allocation and packed arithmetic for column-major results

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the column-major
allocation cases originally had 43 of 48 rows below 2.0×. Matching
16 × 8 matrices can be validated using native dimensions and strides.
Float add, subtract and multiply can allocate a column-major result
directly at larger sizes as well. Share the packed ARM arithmetic
for fresh row- and column-major results and collect warning bits
directly when the floating-point controls permit it. Keep the
same fallback for the other modes.

Across three unchanged-build probes of the existing fixtures, the
first allocation trial moved 16 × 8 add from 223 to 204 ns and multiply
from 224 to 201 ns. Large multiply went from 9.14 to 8.37 µs. For a
standalone less-than kernel on 32,768 float64 pairs, the compiler's
portable loop took 5.79 µs versus 6.08 µs for the existing NEON packing
pattern. Keep the compiler-vectorized comparison on this host.

The first build also moved the compiler's unchanged int64 add loop
across a 4 KiB instruction boundary. Large column-major add rose from
8.06 to 10.15 µs, with the same slowdown when reusing an output.
Placing the same instructions on either side of that boundary in a
standalone probe gave 8.58 µs inside a page and 10.31 µs across it.
The existing eight-element NEON loop took 8.62 µs. Reuse that loop
for packed native integer addition, with the portable loop for the
remaining values and other builds.

The first common trial changed which input supplied the NaN payload in
648 add and multiply records. Extracting the portable loops into a
shared row call let GCC swap instruction operands. Keep the established
portable allocation loops and the large column-major route into them for
these two operations. Subtraction has fixed operand order and can still
allocate large column-major results directly on the common build.

The final native report put 16 × 8 float64 add at 205 ns (from
225 ns), float64 multiply at 215 ns (from 223 ns), and int64 add at
197 ns (from 219 ns). Large float64 add took 8.19 µs. In 17 paired
repeats, large native subtract, multiply, and int64 add took 8.16,
8.32, and 8.34 µs versus 8.70, 8.72, and 8.63 µs for NumPy. The
large native int64 allocation finished near the original time
after the instruction-boundary fix.

The native full chart still has 43 of 48 column-major allocations
below 2.0×. The common chart has 47. The only short native row that
crossed 2.0× in the final full run, int64 bitwise OR, measured 1.81×
in the focused repeat. The previous short logical NOT result was
also borderline and measured 1.92× in the repeat.

The final native functional suite passed 12,338 tests with 65 skips.
The prior and final builds matched all 32,256 differential
observations on each build type, including NaN payloads, warning
behavior, strides, and floating-point flags in four rounding modes.
The full charts met 2,104 native targets and 2,044 common targets
out of 2,291.

### Direct writes to matching column-major Boolean outputs

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), six small
column-major comparison output calls took 239–262 ns in the
first focused baseline. They reached 178–180 ns in the first
direct-write build. Logical binary output calls went from
231–238 ns to 179–198 ns. Validate exact dense shapes using
native dimensions and strides, then run the existing packed
Boolean kernels. Borrowed storage can overlap another descriptor,
so check its address range using both item widths. Keep the
ordinary overlap behavior for aliases and the comparison fallback
for floating-point traps.

The final comparison entry checks exact arrays before entering the
general dispatcher. On 19 paired timing rounds with the same 16 × 8
fixtures, the comparison range fell from 222–225 ns on the baseline
to 190 ns with the initial direct write, then to 169–172 ns when
the packed case bypassed the larger dispatcher frame. The final
ratios were 2.00–2.12×. The three logical binary outputs took
182–190 ns, or 2.06–2.24× NumPy. The 128 × 256 comparisons stayed
near parity. Their median times were determined mostly by reading
the two operand buffers and packing the results.

The full native suite passed 12,348 tests with 65 skips. Both build
types matched the preceding build in 7,776 output comparisons,
including borrowed buffers, overlapping outputs, read-only errors,
noncanonical Boolean bytes, NaNs, and four rounding modes. The
native allocation checks also matched all 32,256 observations.

The native full chart reduced column-major cases below 2.0× from
87 to 80. Five of six small comparison output rows and all three
logical binary output rows met 2.0×. Small equality was 1.99× in
the full chart and 2.06× in the 19-round focused timing. The final
full reports met 2,112 native and 2,039 common targets out of 2,291.

### Short dispatch for packed elementwise operands

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), enter the existing
packed integer loops directly for exact contiguous vector pairs.
The same entry point handles numeric operators and public functions.
For exact reflected Python integers and packed int64 matrices, reuse
the matrix layout metadata and call the existing XOR or shift loop.
Keep the general path for wide scalars because its integer-to-double
conversion can raise inexact even when the result is integer.

In the first paired timing, 1,024-element integer subtract fell
from 270 to 219 ns, multiply from 349 to 301 ns, and the three
bitwise functions from about 260 to 220 ns. Small reflected
right shift fell from 133 to 67 ns and the 48 × 64 fixture
from 599 to 530 ns. For the medium float vectors, routing through
the established packed ARM arithmetic reduced subtract from 198
to 183 ns and multiply from 243 to 226 ns.

The short remainder shortcut verifies that all operands are
same-sign normal doubles and each dividend has smaller magnitude
than its divisor. The exact result is an independent copy of the
left data. The three-value fixture fell from 125 to 60 ns.
The existing bounded, bitwise-verified period check can shorten
the native allocating float floor-division loop. The 1,024-element
repeated fixture fell from 3.19 to 1.74 µs in the first trial.

In 19 paired repeats, allocating float floor division took 3.11 → 1.80 µs
for the repeated pair. Aperiodic positive and mixed-sign controls took
3.40 → 3.47 µs and 3.25 → 3.27 µs. The 3,072-value square-root controls
stayed around 1.1 µs.

A common GCC ARM64 build changed which input supplied the NaN
payload in the odd scalar tail of packed add and multiply. The
first 224 differences were confined to result bytes. The previous
vector prefix selected the right operand with paired NaNs and the
tail selected the left. Finish the odd tail with the scalar
instruction in that operand order and leave the packed prefix
compiler-vectorized.

The final native and common builds matched 15,552 observations each
against the preceding builds, including bytes, warnings, errno, and
floating-point flags under four rounding modes. The final native
suite passed 12,351 tests with 65 skips. In the final focused repeats,
the 1,024-element floor divide took 1.79 µs, small remainder took
67 ns, and the 1,024-element integer multiply and XOR operators
took 298 and 224 ns respectively.

With the triage ignore list applied, the native Other elementwise and
scalar operations group fell from 73 to 60 cases below 2.0×. The full
chart measured 2.69× for the 1,024-element float floor divide and
2.66× for three-element remainder. The 1,024-element integer multiply
and XOR operators reached 2.06× and 2.03× in focused repeats and 1.87×
and 1.88× in the full chart. The full reports met 2,120 native and
2,032 common targets out of 2,291.

### Large packed column-major elementwise calls

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the packed single-core
loops for 32,768 values took about 8.3 µs for float add and divide,
6.3 µs for less-than, 5.6 µs for negate, and 10.9 µs for square root.
In a standalone test using the same typed buffers and NEON operations,
four workers plus the calling thread reduced those times to about
2.8, 2.8, 1.9, 2.1, and 3.1 µs respectively. Pinning individual workers
on this WSL system raised steady-state latency. Letting workers sleep
before all participants had retired a job also produced wake-ups of
roughly 118 µs. Starting the idle timeout after retirement prevented
that behavior. Calls following an idle period use the serial kernel
while the workers wake.

The native implementation uses this path for large, disjoint packed
column-major operands on Linux ARM64 with at least five allowed CPUs.
It reruns exceptional floating-point cases through the existing
serial path to preserve results, warning behavior, and floating-point
state. The common build uses the portable kernels. A bounded
per-thread spare allocation permits reuse of the owned result buffer
for successive large allocating calls.

For the 16 × 8 calls, reuse the existing NEON comparison loop for
packed column-major doubles when the floating-point mode permits it.
In 11 paired repeats, allocating float less-than fell from 202 to
186 ns, equality from 208 to 188 ns, and greater-than from 214 to
187 ns. The same build preserved the 3,888 native differential
observations, including NaN payloads, floating-point flags, errno,
warnings, and destination bytes.

The full native run reduced misses at 2.0× from 79 to 40 out of 96
column-major cases. The 128 × 256 cases accounted for 33 of the 39
fewer misses. On that chart, large float add with output reuse fell
from 8.50 to 3.97 µs, less-than from 6.05 to 2.56 µs, and square
root from 10.44 to 3.63 µs. The final native suite passed 12,352 tests
with 65 skips. A separate process verified worker activation, idle
wake-up, fork, and subsequent reuse by the parent.

The final native and common builds each matched 3,888 observations
against their preceding builds. The full runs met 2,158 native and
2,038 common targets out of 2,291. In two focused repeats of the final
build, the 128 × 256 output-reuse cases ranged from 2.16 to 2.43× for
float add and 2.49 to 2.93× for square root. Large allocating float
add ranged from 0.99 to 2.20×.

The second full native run had 44 column-major misses. Combining
the per-backend medians of the two full runs left 46 below 2.0×.
Large output-reuse bitwise AND measured 0.75× and 0.98× in the full
runs and 2.37× and 2.39× in focused repeats. Large output-reuse invert
measured 0.76× and 2.03× in the full runs. The common chart had 90
column-major misses at 2.0×.

### Small calls and packed integer elementwise kernels

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the raw exact
square-root loop on preallocated aligned buffers took 162 ns for 512
values, 328 ns for 1,024 values, and 978 ns for 3,072 values. Four
grouped vector loads and stores changed these times to 160, 319, and
1,005 ns. The compiler-vectorized loop took 161, 324, and 1,027 ns.
The contiguous 3,072-value fixture measured 1,212 ns in NumPy, for
a 606 ns budget at 2.0×. The raw loops already exceeded that budget
with no Python call or result allocation.

For 1,024 integer products, the portable scalar loop in a standalone
test took about 332 ns. Deinterleaved NEON loads with a checked
32-bit lane path took 245 ns on narrow values and 367 ns on full-width
values. Computing both cross terms took about 280 ns in both domains.
The integer XOR test took 171–174 ns with compiler vectorization
and 165 ns with grouped vector loads and stores.

In the first paired public-call run, direct integer matrix dispatch
reduced the 3 × 8 by 8 × 12 reflected product from 334 to 240 ns and
the reversed version from 338 to 243 ns. Three-value integer power
went from 115 to 70 ns, float division from 110 to 68 ns, floor
division from 124 to 73 ns, and truncation from 145 to 108 ns.
The compiler-vectorized integer AND path reduced the 1,024-value
operator case from 378 to 232 ns. The first build matched all
37,548 native differential observations.

Grouped NEON bitwise loads reduced the 3,072-value reflected XOR
from 543 to 444 ns and the 1,024-value public OR from 230 to 223 ns.
The one-dimensional destination check reduced 512-value square
root with output reuse from 240 to 227 ns. Direct dispatch reduced
1,024-value truncation from 226 to 205 ns. The packed integer
multiply trial, grouped integer extrema, and grouped float multiply
were slower through the public calls, so those loops were reverted.

A separate scalar product test compared unroll widths of 1, 4, 8, 16,
and 32. For 1,024 narrow-value products the existing width of four
took 288 ns. Widths 8 and 16 took 315 and 292 ns. Width 16 was faster
on full-width inputs in that test, with 237 ns against 273 ns for
width four. The narrow-value benchmark gave no reason to replace
the existing loop.

The first full native chart for the final build had 37 misses
out of 384 eligible rows in this group, down from 41. Sixteen
of the prior misses cleared 2.0× and 12 other rows fell below it.
In the paired run on the original 41 rows, 26 reached 2.0×,
up from 10. Individual call timings on this WSL host cluster
in 100 ns clock steps. Batching the same fixtures distinguishes
changes below one clock step without changing the benchmark chart.

The second full native run had 47 misses. Combining per-backend
medians from two full runs reduced this group from 49 misses on
the preceding build to 42 on the final build. The same calculation
on two focused runs for the original 41 cases gave 16 at 2.0×
before and 31 after. Eight of the 12 apparent new misses cleared
2.0× in the focused check and the other four were already below
2.0× in the focused baseline. Large contiguous square root was
1.17× in the focused repeats, integer multiply was 1.94×, and
truncation was 1.95×.

The final native and common builds each matched 37,548 observations
against their preceding builds. The native suite passed 12,352 tests
with 65 skips. The native and common charts met 2,158 and 2,033 targets
out of 2,291 respectively.

### Conversion and array protocol

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), calling the existing
cast directly for an exact native array reduced the 8 × 3
`asarray(dtype=...)` fixture from 144 to 114 ns and the reversed
`ascontiguousarray(dtype=...)` fixture from 142 to 113 ns. The first
focused run reduced `fromiter` from 251 to 211 ns for three integers
and from 309 to 253 ns for eight. For a counted integer import from
the exact builtin range iterator, the native fill loop uses its
iterator slot and retains the usual conversion for other iterators.
The first build matched all 21,828 native differential observations.

A minimal C function returning its argument measured 26 ns in a
direct-call probe, against 34 ns for NumPy identity conversion and
36–37 ns for the public nvarray calls. The required budget for 2.0×
in that probe was about 17 ns. In a separate export probe, allocating,
boxing, and releasing 1,024 three-item Python integer lists took
about 74.6 µs with the current Python allocation APIs. Switching
integer constructors changed that result by less than 1 µs.

Writing dtype names in native pickle payloads lets the existing
reader reconstruct arrays without resolving the builtin dtype class.
In a probe using the same reconstruction function, this reduced
three-element unpickle from 1.49 to 1.09 µs and 1,024-element
unpickle from 1.84 to 1.42 µs.

The integrated pickle change reduced measured unpickle from 1.59
to 1.10 µs for three integers and from 2.01 to 1.49 µs for 1,024.
The preceding and updated builds each read all 72 payloads written
by the other, covering protocols 0–5 and three dtypes.
Calling the exact bytearray type's buffer slot reduced the
writable import cases from 96–97 to 84 ns. Exports continue to
hold the same buffer and prevent resizing while a view is live.

In a separate C loop, allocating and copying an 8 KiB bytes object
with `PyBytes_FromStringAndSize` and then releasing it took 135 ns.
The NumPy export of the same size took 178 ns in the paired baseline,
giving an 89 ns budget at 2.0×. The three-element builtin tuple reverse
iterator followed by `list` took 169 ns, against a 130 ns budget
for the NumPy reversed fixture.

On the same timed call form with a module attribute lookup, a
minimal C identity callable took 58 ns, against 110 ns for
NumPy `iterable` and 65 ns for nvarray. The scalar `float64`
constructor is the public Python `float` type alias.

In the first paired run of the final build, 16 of the previous
37 flagged rows reached 2.0×, up from four. The remaining 21
were native identity and no-copy calls, Python list, tuple and
bytes exports, three-value reverse iteration, `float64` scalar
construction, and `iterable`. The large unpickle case reached
2.03× with the short pickle shape decoder. The first full native
chart left 30 of 82 eligible group comparisons below 2.0×.

The second full native chart left 26 below 2.0×. Combining the
per-backend medians of the two full runs reduced the group from
39 misses on the preceding build to 27 on the final build. The
common chart reduced misses from 37 to 29. Across two focused
runs of the original 37 cases, the number reaching 2.0× rose
from five to 15. The 1,024-element unpickle median improved
from 1.95 to 1.44 µs and reached 1.98×. The two newly flagged
large dtype-conversion cases reached 2.49× and 2.33× in focused
repeats.

The final native suite passed 12,356 tests with 65 skips. Each
build matched 21,828 differential observations against its prior
build. Both final native versions read all 72 pickle payloads
written by the other. The full charts met 2,156 native and 2,043
common targets out of 2,291.

### Assembly and shape

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), paired focused
timings of the 30 initially flagged rows put 14 at or above 2.0×.
For 48 × 64 float64 row repeats, directly copying the original row
into each repeated destination took about 539 ns in a standalone
typed-buffer loop, against 549 ns when copying from the first output.
For the same matrix tiled by (2, 3), writing both output blocks from
the original rows took 2.33 µs, against 2.62 µs for building one
block and copying it to the second. The corresponding NumPy public
calls in the baseline took 1.75 and 6.38 µs. The small-row tile probe
was faster with one completed output block, so the direct multi-block
copy is selected for longer rows.

The first integrated portable row-copy paths reduced the paired
public repeat and tile times from 1.21 µs to 830 ns and from
3.95 µs to 2.57 µs, reaching 2.08× and 2.43× NumPy,
respectively. Direct two-input shape validation removed a Python
iteration from concatenate. The first build matched all 139,520
differential observations of the preceding build, including
strides, offsets, aliasing, errors and floating-point status.

A trial of the existing explicit NEON float-to-int conversion
prefix increased the 512 × 3 repeated-input concatenate time
from 642 ns to 794 ns. The specialization was removed. The
portable follow-up validates a repeated dense input once, casts
its span once, and duplicates the converted bytes.

For metadata-only calls, a portable CPython C extension probe
measured the benchmark call forms with minimal native methods.
The 1,024-element ravel fixture took 42 ns to return an existing
object and 57 ns to allocate and return an empty native object
without layout or storage metadata. NumPy took 82 ns and
nvarray 60 ns. Reshape (1, 1024) took 58 ns for identity,
82 ns for allocation, 138 ns for NumPy, and 117 ns for
nvarray. The supplemental transpose fixture including its
dynamic method lookup took 141 ns for identity, 194 ns for
allocation, 226 ns for NumPy, and 181 ns for nvarray.
The 2× budgets (41, 69 and 113 ns) are below even the
measured empty-object allocation call. Actual views need
independent descriptors to preserve sharing and reinitialization
behavior.

Across all 108 eligible Assembly and shape comparisons, the
second portable build left 12 below 2.0× in paired runs;
the matching baseline run left 19. A repeated dense cast at
8 × 3 went from 259 to 208 ns, and at 512 × 3 from 660 to
596 ns. The direct contiguous copies reduced the 1,024-element
concatenate from 418 to 381 ns. A second raw typed-buffer
experiment, including saving, clearing, and restoring FE_INVALID,
measured a 1,536-element float-to-int conversion and second copy
at 365 ns. Writing each converted value to both destinations
took 254 ns with compiler auto-vectorization. Explicit NEON took
247 ns for both destinations. At 4,096 elements the direct
portable double-destination loop took 1,262 ns against 1,020 ns
for converting one span and copying it. Use the portable
double-destination loop for the smaller spans and the
single-convert-and-copy path for larger spans.

A raw copy probe pinned to CPU 0 measured approximately 90 ns
for a contiguous 8 KiB memcpy and 180 ns for two independent
8 KiB copies into a single destination, before Python calls,
allocation, or layout construction. A 12 KiB memcpy took
133 ns. The corresponding flatten and concatenate public
calls have 2.0× budgets around 150 and 375 ns on this machine.

The third build's small-span portable double-destination cast
reduced the 512 × 3 repeated-input concatenate further to
492 ns, reaching 2.36× NumPy. The smaller 8 × 3 case reached
2.28×. All 139,520 differential observations again matched the
preceding build. In the focused run, 99 of 108 eligible rows
reached 2.0×, with view methods accounting for six of the nine
remaining misses. The full native functional suite passed
12,356 tests with 65 skips.

The unequal-shape concatenate benchmark used one iteration
per timed round. Full reports on Fluffy rounded individual
submicrosecond nvarray calls to approximately 500 ns, whereas
repeated identical calls measured approximately 190–220 ns.
Increase the benchmark to 200 iterations per round, preserving
the arrays, arguments, rounds, warmup, and target. Using the
updated pytest-benchmark call form, the isolated baseline
extension reached 2.0× for 21 of the 24 unequal-shape cases,
and the optimized extension reached it for 23. The remaining
large float64 axis-zero case measured 1.88× in that run.

The final native chart leaves 15 Assembly and shape rows
below the 2.0× triage cutoff, down from 30 on the initial
chart. The per-backend medians of two full runs leave 17,
down from 29 across the preceding two full runs. The final
common chart leaves 12, down from 33. These full-chart
comparisons include the corrected concatenate timing
granularity. The final native functional suite passed
12,356 tests with 65 skips, and the native and common
extensions each matched all 139,520 differential observations
against their respective baseline extensions. The full charts
met 2,158 native and 2,051 common benchmark targets out of
2,291.

The per-backend medians of two focused paired runs across all
108 eligible group comparisons put 98 at or above 2.0×, up
from 92 on the original extension. The 48 × 64 repeat
improved from 1.14 to 0.80 µs (2.11×), tile from 3.96 to
2.61 µs (2.40×), and 512 × 3 dtype-converting concatenate
from 643 to 498 ns (2.30×). The 8 × 3 dtype-converting
concatenate improved from 245 to 206 ns (2.33×).
The direct packed reshape-copy allocation was inconclusive
at 299 ns before and 305 ns after; its focused ratio was
1.98×. The full-chart and focused timing methods include
different per-call overhead.

The ten focused comparisons still below 2.0× are:

| Operation | Inputs | NumPy (ns) | nvarray (ns) | Ratio |
| --- | --- | ---: | ---: | ---: |
| Array method: reshape | 1,024 elements | 133.9 | 117.0 | 1.144× |
| Array method: transpose | 1,024 elements | 184.6 | 157.9 | 1.169× |
| Array method: transpose | 3 elements | 185.1 | 156.2 | 1.185× |
| Array method: ravel | 1,024 elements | 79.5 | 58.5 | 1.359× |
| Array method: ravel | 3 elements | 81.5 | 58.5 | 1.393× |
| Array method: reshape | 3 elements | 133.8 | 95.3 | 1.403× |
| Array method: flatten | 1,024 elements | 294.8 | 157.6 | 1.871× |
| concatenate | 1,024 elements | 746.8 | 394.9 | 1.891× |
| Arguments: method reshape copy | 512 × 3, float64 | 604.4 | 305.3 | 1.980× |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 805.8 | 403.3 | 1.998× |

The six metadata-only view calls are beyond the measured 2×
budget of the minimal C allocation-only probe. The remaining
copies are near their raw memory-transfer and allocation
budgets. Keep every comparison in the triage report.

### Predicates and comparisons

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the original
native extension left 33 of 106 eligible group comparisons
below 2.0× in a focused paired run. The portable first build
reduced that to 27. Reusing the existing transposed 8-value
tile for shorter matrices reduced the 16 × 8 row-major
isfinite from 407 to 141 ns. Combining evenly stepped spans
and screening all-zero words using integer bit operations
reduced the stepped any scan from 3.42 to 2.40 µs, reaching
2.11×. The scan still uses ordered floating comparisons on
the first potentially nonzero block, preserving the early
exit and floating-point flags. Computing the broadcast row's
tolerance once, when needed, reduced the 128 × 128 strided
isclose and allclose calls from 26.09 and 26.64 µs to 13.90
and 14.07 µs respectively. The first build matched 30,480
differential observations against the original, including
four rounding modes, exceptional values and status flags.

A standalone packed less-than comparison of 1,024 elements
on preallocated buffers took 147 ns using the compiler's
portable loop for either float64 or int64. Explicit NEON
classification of sixteen values per iteration with
ordinary loads took 119 ns for float64 and 115 ns for int64.
Grouped four-vector loads took 139 ns for both types. The
32,768-element versions were all approximately 6.1 µs,
so the sixteen-value packing addresses the smaller packed
calls. For a separate 32,768-value finite input classification
probe, exact per-block exponent screening took 5.51 µs
with compiler vectorization compared with 5.00 µs directly.
Explicit NEON screening took 4.14 µs on finite values but
6.11 µs when NaNs were sparse. This did not improve on
the existing native predicate kernel, so that screen was
not integrated.

The second build applies the sixteen-value NEON comparison
packing to contiguous integer and float vectors. The
floating path retains the existing floating-point control
guard. Exact one-dimensional comparisons take the
validated vector dispatch directly for both public calls
and comparison operators. On the standard multi-CPU
affinity, the focused comparison rows that previously
missed 2.0× reached approximately 2.08–2.53×. Reusing the
portable tiled truth-count loop for step-two contiguous
columns and reversed outer axes reduced the large
count-nonzero case from 4.50 to 2.65 µs (3.21×).

The existing bounded worker team can process independent
packed predicate blocks in either direction. Classification
uses integer bits and does not alter floating-point status.
The fully reversed 32,768-value isnan and isinf cases fell
from 4.12 and 4.08 µs to 2.15 and 2.30 µs, reaching 2.46×
and 2.32×. Column-major isfinite and signbit fell from
3.54 and 3.39 µs to 1.64 and 1.60 µs, reaching 2.34×
and 2.41×. The column-major isnan and isinf cases remained
just below 2.0× at about 2 µs. Across all 106 comparisons
the second multi-CPU paired run left four below 2.0×,
down from 32 on the matching baseline. The second build
matched 41,040 differential observations on a single CPU
and 480 repeated large predicate observations across the
worker team.

A raw high-word finite screen using the existing NEON table
load and high-word classification was faster than checking
all bits for each value. In a 6,528-value buffer, screening
and filling finite 128-value blocks took 439 ns, versus
938 ns for direct compiler-vectorized classification; with
NaNs localized in every seventh row it took 558 ns versus
941 ns. For dense NaNs, stopping screening after two
consecutive exceptional blocks kept the time to 954 ns
versus 942 ns for direct classification. This screen
uses exact exponent classification for broad exponent
ranges that defeat the conservative OR prefix.

The third multi-CPU run with exact finite-block screening
reduced column-major isinf from 1.96 to 1.73 µs (2.23×)
and isnan from 1.99 to 1.82 µs (2.07×). Only the two
1,024-element isnan and isinf cases remained below 2.0×.
A trial of an additional short public predicate dispatch
gave no consistent improvement and was removed.

For the smaller classification kernels, a raw ARM64 probe
saved FPSR, used explicit FCMEQ against the same operand
for NaN or FACGE against infinity for absolute infinity,
packed the masks, and restored FPSR. It measured 76 ns
for 1,024 NaN classifications and 82 ns for infinity,
against 122 and 118 ns for the bitwise mask loops. This
depends only on ARM64 instructions with inline assembly
support. The native kernel checks the FPCR exception trap
mask before using floating comparisons, leaves short
spans and trapping environments on the bitwise path, and
restores the entire FPSR, including cumulative flags.

The fourth build put every eligible comparison in the group
at or above 2.0× in the focused multi-CPU run and in the
per-backend medians of two focused runs. The two 1,024-element
classification cases reached 2.23× for isnan and 2.18× for
isinf. The native suite passed 12,358 tests with 65 skips,
including new reversed-chunk and floating-point flag
regression coverage. In addition to the prior comparisons,
120 direct FPCR/FPSR observations matched the baseline
across rounding, flush, default-NaN and sticky-flag
configurations. The test captures the actual initial
exception flags because raising overflow can also raise
inexact.

The fourth build still had six below the triage cutoff in
the full chart, including the 1,024-element public not-equal
comparisons. In the raw typed-buffer test, inverting every
64-bit mask individually took 145 ns for float64 and 155 ns
for int64. Inverting once after packing the masks to bytes
took 116 ns for both. The fifth build uses the existing
packed inversion for the NEON not-equal cases.

The fifth build reduced the focused public 1,024-element
float and integer not-equal medians to 181 and 175 ns,
reaching 2.41× and 2.43× NumPy respectively. Across the
per-backend medians of two focused runs, all 106 eligible
group comparisons meet 2.0×, up from 74 on the matching
baseline. The lowest focused ratio is 2.021×. The
column-major 128 × 256 isinf and isnan medians improved
from 4.00 and 4.00 µs to 1.88 and 1.77 µs, reaching
2.04× and 2.15×. The stepped truth count reached 3.09×
and the strided isclose and allclose reached 3.46× and
3.57× respectively.

The original six 200-call supplemental timing rounds gave
variable results for the worker-backed packed predicates,
including a 6.00 µs measurement for transposed isnan.
Increase the large predicate-layout cases to 13 paired
rounds of 1,200 calls, matching the focused fixture
measurements. The fixtures and thresholds are unchanged.
The final full native chart has seven group comparisons
below 2.0×, down from 33; all seven are between 1.978×
and 1.996×. Per-backend medians from the two final full
runs leave nine below 2.0×, down from 33 across the two
preceding full reports. All nine are 1,024-element array
comparisons and range from 1.905× to just below 2.0×.
The focused measurements for those same cases meet the
target. The full pytest-benchmark array comparisons
include additional call-wrapper overhead.

The final native functional suite passed 12,358 tests
with 65 skips. The native extension matched all 41,040
general predicate observations, 480 repeated large
predicate observations with multiple CPUs, 120 direct
FPCR/FPSR observations, and 3,888 preceding column-major
observations. The final native chart met 2,163 of 2,291
repository benchmark targets. The common benchmark was
left at the previous session's results in accordance
with the native-only benchmark workflow.

### Indexing and assignment

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the original
native build left 11 of 130 eligible indexing and assignment
comparisons below 2.0× in paired fixture timings. Several
small mask and negative-slice assignment rows in the full
chart already cleared 2.0× when timed in batches.

Raw typed-buffer probes isolated several opportunities.
For a 64 × 48 × 8 integer-to-double assignment reversing
the middle axis, a portable row loop with dynamic width
took 6.69 µs and a fixed-width-eight loop took 4.12 µs.
At 4 × 4 × 8 they took 37 and 13 ns. The existing assignment
conversion object can process a whole block of rows under
its existing floating-point control and status handling.
For a 4 × 8 × 32 × 2 broadcast, copying dynamic-width
16-byte rows took 1.62 µs; fixed-width memcpy took 342 ns.
At the larger size the corresponding figures were 26.01
and 6.84 µs. For an overlapping 8 × 31 step-two copy,
reading four typed values before the four writes in
the existing safe traversal direction took 43 ns,
compared with 84 ns for one read/write at a time.

For variable repeats with 1,024 random native counts
between zero and three, the original two-word copy loop
took 1.50 µs. Writing up to three words at once inside
the remaining result extent, then advancing by the
validated count, took 0.93 µs. Every extra store is
overwritten by a later selected value; the last region
uses exact-count writes. Directly reading the native
count buffer also avoids a temporary typed allocation.
For rank-three unraveling with two runtime divisors,
a raw direct 1,024-index loop took 1.29 µs and a
corrected reciprocal loop took 1.15 µs. The portable
first implementation uses the simpler two-division
loop and visits the original strided index buffer.

The first build reduced the focused misses from eleven
to two. The large mixed slice assignment fell from
11.16 to 4.36 µs (2.81× NumPy). Small stepped broadcast
assignment fell from 1.95 to 0.81 µs (4.26×), and
overlapping stepped copy from 261 to 192 ns (2.22×).
The 1,024-value variable repeat reached 2.57× and
the rank-three strided unravel reached 2.39×. Broadcasting
a scalar coordinate once per row and a repeated row once
per matrix, combined with short-range wrap normalization,
reduced the large ravel-multi-index time from 13.69 to
6.10 µs (3.75×). Specializing the three-column byte
copy reduced the large clipped take from 927 to 511 ns
(3.55×). All 27,768 differential observations matched.

The remaining small 4 × 4 × 8 reversed-middle-axis mixed
assignment took 272 ns against NumPy's 316 ns. Full
built-in slices that reverse or retain complete axes can
be applied without allocating an intermediate view.
Check storage overlap first, including borrowed buffers,
and use the existing conversion object and signed plane
and row strides. The large row scatter still took
4.71 µs against NumPy's 5.94 µs. A raw 64 × 384
conversion loop took 4.36 µs with compiler vectorization
and 3.78 µs with grouped ARM64 loads and stores.
The single-core transfer budget remains tight. The
existing bounded worker team can convert independent
rows in parallel for sufficiently large monotonic
integer-index selections. Validate all indices first,
verify that their destinations are strictly increasing
or decreasing, and retain serial order for other
selections and repeated indices. The hardware
conversion requires nearest rounding with the inexact
trap masked, and restores the caller's incoming
floating-point flags.

The second build brought all 130 eligible comparisons
to 2.0× in the focused run. Per-backend medians from two
paired focused runs confirmed all 130, up from 119 on
the baseline. The lowest focused ratio was 2.108×.

| Case | Baseline native (ns) | Final native (ns) | Final NumPy / nvarray |
| --- | ---: | ---: | ---: |
| Small mixed reversed-middle slice assignment | 336.9 | 69.4 | 4.433× |
| Large mixed reversed-middle slice assignment | 11,220.2 | 4,005.5 | 3.087× |
| Large reversed row scatter | 4,785.6 | 2,401.9 | 2.563× |
| Small stepped broadcast assignment | 1,995.2 | 811.0 | 4.213× |
| Small overlapping stepped assignment | 256.0 | 206.6 | 2.108× |
| Large variable-count repeat | 2,067.9 | 1,533.3 | 2.478× |
| Large stepped unravel index | 3,389.5 | 1,592.0 | 2.373× |
| Small stepped unravel index | 431.1 | 297.4 | 2.455× |
| Large broadcast ravel multi-index | 13,662.4 | 6,228.4 | 3.717× |
| Small broadcast ravel multi-index | 1,400.2 | 959.0 | 2.137× |
| Large take clip | 930.5 | 547.4 | 3.375× |

The small multidimensional assignment benchmark was
timing a single submicrosecond call per round, where the
host's clock granularity affected the ratios. Prepare
64 independent copies outside each timed round, perform
the same assignment once on each, and divide the
recorded batch median by 64 in the chart. All 18 cases
met 2.0× on both original and optimized extensions with
the corrected fixture timing. Large mixed assignment
supplemental cases use the same longer paired batches as
the worker-backed predicates.

The final full native chart has no Indexing and assignment
comparisons below 2.0×, down from 22. The lowest ratio is
2.093×. One of the 130 cases fell below target in the
second full run (reversed-vector take with Boolean
indices), but the per-backend medians of the two full
runs put all 130 at or above target, compared with
24 misses across the two earlier full runs. The
final median for that take fixture was 2.009×.

All 27,768 general differential observations, 192 repeated
row-scatter observations with wide integers, aliases,
duplicate indices and rounding modes, and 192 full-slice
observations matched the baseline. The worker-backed
predicate and column-major regression checks also
matched all 480 and 3,888 observations respectively.
The functional suite passed 12,360 tests with 65 skips.
The final native chart met 2,164 of the 2,291 repository
targets. The benchmark sampling changes retain all
fixtures and thresholds, and the triage ignore list is
unchanged. Common timing was left at the preceding
report per the native-only benchmark workflow.

### Reusable output

On Fluffy (Linux ARM64, GCC 13.3, NumPy 2.5.5), the original
native build left 25 of 190 eligible reusable-output
comparisons below 2.0× in focused paired measurements.
For the reversed step-two input and step-two output layouts
the raw typed loop on 2,048 eight-element rows took
approximately 5.2 µs for float negation and integer
absolute/invert, and 2.7 µs for normalized Boolean invert.
The existing public calls took 7.6–12.0 µs. Dispatch the
operation once and process a whole block of rows using
the shared portable typed traversal, preserving the
existing output and overlap validation.

A raw packed float64 add on the 1,024-element fixture
took approximately 160 ns (ordinary loads and ordered
NEON arithmetic); grouped four-vector loads took
192 ns. At 32,768 elements the corresponding times were
8.17 and 8.20 µs. Use the existing bounded worker team
for large disjoint vector add outputs and the established
ordered scalar/packed arithmetic for exact aliases.
The 1,536-element exact packed sqrt loop took 504–506 ns,
before any call or validation overhead, versus an
approximately 357 ns target budget. The step-two integer
sqrt loop for 16,384 elements took 7.45 µs and changing
to deinterleaved loads alone took 7.43 µs.

The first build reduced focused misses from 25 to 13.
Packed 32,768-element add reached 2.54×, normal scalar
maximum and minimum reached 2.40×, and direct disjoint
scalar clip reached 2.31× using the existing normal-value
range proof and output validation. All 18,016 differential
observations matched the baseline. The generic block-row
unary traversal reduced times but did not eliminate all
step-two misses. A more representative runtime-width raw
probe, with the same sign distribution, took 6.38 µs
for float negation, 9.74 µs for integer absolute, and
6.72 µs for Boolean invert. Making the common eight-value
inner width explicit reduced the respective times to
5.23, 5.32, and 2.74 µs. The integer absolute loop uses
unsigned sign-mask arithmetic, including for INT64_MIN.

For 1,024 ordinary packed float additions, the two-lane
ordered loop took 164 ns, grouped four-vector loads took
193 ns, and an eight-element unroll using separate
ordinary loads and stores took 122 ns. At the larger
size the unrolled versions were near the same memory
transfer budget. For the finite 1,536-value predicate
input, the conservative OR screen and byte fill took
143 ns, versus 105 ns using the exact high-word
finite-block screen. The short initial OR proof
still avoids another screen for dense exceptional
inputs. These measurements support the second build's
small packed and fixed-width strided changes. The
large integer sqrt case uses the established worker
team across disjoint stepped spans, restoring the
incoming state and replaying the serial math kernel
on an exceptional result.

The second build left only two of the 190 comparisons
below 2.0× across two focused runs' per-backend medians.
Large reversed integer absolute fell to 5.52 µs
(2.77× in the first repeat). Large stepped Boolean invert
fell to 3.15 µs (3.60×). The 1,024-element packed add
fell to 192 ns (2.21×). The high-word screen reduced
the 1,536-value isfinite, isinf and isnan calls to
174, 164 and 164 ns (2.18×, 2.39×, 2.41×).
The parallel stepped integer sqrt fell to 3.39 µs
(3.39×). The scanned existing scalar divmod kernel
was also effective at 24 elements (357 ns, 2.11×).
The second build matched the 18,016 base differential
observations and another 416 repeated large and short
arithmetic observations, including aliased outputs,
negative roots, signed zeros, rounding modes,
exceptions, warnings, and errno.

The remaining packed sqrt and square cases reproduced
at 1.362× and 1.918× across the two focused runs.
For 1,536 squares, a standalone loop loading and
multiplying four separate vectors before storing took
117 ns, against 124 ns with consecutive pairwise
load/multiply/store and 176 ns with the grouped
four-vector load/store. The final candidate combines
the ordinary-load unroll with the existing default
direct output call, avoiding another round of public
argument dispatch. The exact sqrt hardware timing
remains approximately 505 ns compared with the
389 ns target budget from the repeated NumPy calls.

Final checkout verification on Fluffy (Linux aarch64, GCC 13.3,
NumPy 2.5.5): all 190 eligible Reusable output rows were
measured in both complete native runs and in two longer paired
focused runs. The median of the two full runs meets the 2.0×
target in 189/190 cases, with packed 1,536-element sqrt at
736.8 ns NumPy and 537.5 ns nvarray (1.371×). The first full
run additionally measured trunc at 1.994×; the repeat measured
fmin at 1.955× and divmod at 1.979×. All three meet the target
when the per-backend medians of the full runs are compared.

The longer paired focused medians reduced the 24 initial misses
to five. The packed sqrt remained at 1.364× (755.2 ns NumPy,
553.6 ns nvarray). Four short, borderline packed cases varied
across the cutoff: abs at 1.943×, trunc at 1.947×, add of
1,024 values at 1.958×, and floor at 1.963×. Their two-full-run
medians meet the target. Square improved from 211.9 to 196.7 ns
(1.744× to 2.048× in the focused medians). The large packed add
improved from 8.32 to 3.45 µs (1.045× to 2.601×), stepped int64
absolute from 11.83 to 5.71 µs (1.270× to 2.679×), Boolean
invert from 7.61 to 3.08 µs (1.476× to 3.689×), and stepped
int64 sqrt from 7.54 to 3.60 µs (1.495× to 3.153×).

The exact sqrt microkernel took about 505 ns on this processor,
above the approximately 368 ns full-run target budget. Keep
that case in triage. No accuracy or floating-point exception
semantics were relaxed. For the large add and stepped sqrt
worker cases, the full benchmark now uses the same longer
paired batches as the other worker cases. Inputs, expected
outputs and thresholds are preserved.

The final build passed 12,361 functional tests (65 skipped),
and matched 22,992 differential observations from the original
output, large and short arithmetic, column-major, predicate,
and assignment checks. Both full native benchmarks completed;
the current chart and target/triage reports were regenerated
from the first run. Common-kernel benchmark retained as an
earlier report under the native-only optimization workflow.

### Sorting, search and interpolation

On Fluffy (Linux aarch64, GCC 13.3, NumPy 2.5.5), the
current group contains 68 eligible cases. The two focused
baseline medians found 16 below 2.0×. The larger column sorts
remain especially expensive despite typed stable radix ordering.
Small 16 × 64 column sorts also spend several microseconds
sorting each column independently. A portable packed insertion
prototype and an all-pairs rank prototype over 2–16 adjacent
columns did not improve on the existing small sort; the rank
prototype took approximately 4.9–10.4 µs for wide integer and
float64 columns. A fixed 16-input bitonic network using scalar
integer ranks took roughly 2.7–3.0 µs including ctypes dispatch.
A two-column NEON version took 2.1–2.6 µs with the same dispatch.
The tested decorated keys retained four low rank bits for the
source index. The production version checks for truncated-key
collisions and falls back to exact stable ordering. Floating-point
value sorting uses reversible integer ranks only for nonzero
normal values and infinities, so zeros, NaNs and subnormals use
the existing stable comparisons. Integer value sorts need no
decorated keys.

For wider column sorts, reuse the portable typed radix, bucket,
and stable sorting kernels over independent column ranges. The
existing worker team can dispatch those ranges on supported
native builds; each range owns its scratch and output columns.
Small bounded integer column sorts can use the existing bucket
path at 16 values. The same packed small-bin count kernel can
serve unique(return_counts=True). Weighted bincount validates
bounds with unsigned typed maxima and retains sequential addition
order for every bin. Interpolation reuses slopes once they have
been evaluated, specializes an ordered two-sample table, and
unrolls the existing ordered interval search at 128 points.

The first integrated build matched all 5,768 differential
observations. Short float64 sort/argsort reached 5.33× and
4.06×, and wide-int64 sort/argsort reached 4.58× and 4.08×.
Large worker-dispatched column sorting regressed to 353–434 µs
from 247–316 µs, and worker-dispatched row argmax gave little
benefit. Remove that range extension to the worker team.

A standalone portable most-significant-digit radix partition
prototype skips the common high prefix, partitions on the
highest differing bits, and insertion-sorts short buckets.
On the actual 256 × 64 fixtures it took 148/161 µs for wide
integer sort/argsort and 212/221 µs for float64 sort/argsort,
including ctypes call overhead. The corresponding packed
comparison-sort trial took 353–357 µs. Use eight-bit partitions
for integer ranks and six-bit partitions for float ranks, retaining
direct bucket sorting for bounded integers and the original
full-key stable sort when compressed rank keys collide. The
16-input network also handles exact decorated integer keys when
their entire signed range fits after reserving the index bits.

For stepped weighted histograms, a four-contribution bounded
accumulator with a seen-bin mask took 3.91 µs including ctypes
dispatch, compared with 6.38 µs for the two-pass scalar prototype.
It validates each group and accumulates weights in input order.
The private 64-bin result discards floating-point flags when it
has to retry and applies the captured flags after allocating the
final output. Packed weighted bins are faster with the original
loop and a cheap OR-reduction proof when the supplied minlength
already covers every index.

For the verified 128-sample ordered interpolation table, an
integer fixed-point coordinate provides an approximate interval
without adding floating-point operations. Check the candidate
against the actual interval boundaries and use the original fixed
binary search when a correction of one interval is insufficient.
Choose the approximate path when the grid samples are reasonably
uniform; retain the existing adjacent-interval checks until several
nonlocal queries have occurred. The native row-argmax candidate
uses the existing speculative NEON extreme scan and tests for the
first matching value in logical order under the existing saved
floating-point environment.

The second build matched 6,720 differential observations,
including directed rounding and exceptional histogram and grid
inputs. Focused results reached 3.43× for narrow integer
column argsort, 2.28× for large wide integer argsort, 2.84×
for stepped weighted bincount, 7.77× for large stepped
128-sample interp, and 2.43× for the small 128-sample interp.
The large float columns still took 262/275 µs for sort/argsort.
A standalone equal-width numeric bucket prototype over these
float slices took 121/124 µs including ctypes dispatch, compared
with 178/178 µs using integer fixed-point bucket coordinates.
Floating bucket assignment is only an estimate, evaluated under
a saved floating-point environment. Complete ranking and final
stable index validation use the original integer ranks, with a
full radix retry if adjacent bucket boundaries do not order.

For packed periodic weighted bins, verify the entire period and
that the period covers distinct bin indices. Accumulate each
bin in its original order through independent typed accumulators.
The standalone seven-bin, 512-value loop fell from 889 to 745 ns
including ctypes dispatch and period verification. Keep the
original serial updates when the speculative sums contain NaNs.
A 32-value block extreme prototype for the 256 × 128 argmax
fixture took 3.89 µs, compared with 4.71 µs for the full-row
extreme followed by a scan and 5.76 µs for tracking vector indices
throughout the original scan. Scan only the earliest winning block.
For strided integral float64 search grids, validate every source
value against the exact integer grid, and use the existing generic
search for fractional or exceptional queries. Integer conversion
and verification use bits so they introduce no floating-point flags.

With the native row-argmax dispatch guard corrected, both focused
runs reached 2.0× in all 68 eligible cases. The complete native
reports still measured eight-element weighted bincount at 1.841×
across their two medians. A direct packed-input validation path
reduced the identical repeated keyword-call median from 185.8 to
173.9 ns. NumPy took 352.4 ns in the latter run (2.027×).
The full report uses the original public-argument benchmark's
20 rounds of only ten calls. Its two medians after the dispatch
change were 400 and 205 ns (1.951×). Those samples are too short
near the cutoff, with 10 ns granularity in the reported values.
Use 200 iterations for all eight-element public-argument cases,
retaining the same callable, arguments, rounds, expected result,
and threshold. This matches the usual paired-benchmark batch
size and reduces fixed timing overhead for the short fixtures.

Final verification on the unchanged build used three complete
native reports because the eight-element weighted bincount case
straddled the cutoff in the first two longer-batch charts. It
measured 1.928×, 2.073× and 2.061×. Its per-backend medians
were 360.5 ns NumPy and 177.0 ns nvarray (2.037×). Separate
long keyword-call loops were variable (1.83–1.93× in the final
three repeats); the focused paired-call medians and the latest
full chart meet the cutoff. Preserve the 2.0× threshold. Across
all 68 eligible cases, the previous two-full-run native median
met 51 targets and the final three-full-run native median met
all 68. The latest complete chart also meets all 68; the two
final focused passes meet the cutoff in all 68 by their medians.

Representative full-run median changes (NumPy / nvarray) were
16 × 64 float64 column sort 1.112× to 5.451× (6.197 to
1.361 µs native), large 128-sample strided interpolation 1.737×
to 7.424× (288.385 to 67.871 µs), strided integral float64
searchsorted 2.414× to 8.421× (19.930 to 5.008 µs), packed row
argmax 1.912× to 3.350× (6.398 to 3.735 µs), stepped weighted
bincount 1.362× to 2.611× (6.035 to 3.159 µs), and 512-element
weighted bincount 1.725× to 3.000× (545 to 320 ns).
The eight-element public arguments now use longer timing batches;
all benchmark fixtures and per-case thresholds are preserved.

The full functional suite passed 12,377 tests with 65 skips.
The final checkout matched 11,616 differential observations for
sorting, search, interpolation, bin counts and row extrema, plus
18,432 observations from the preceding reusable-output group.
The latest native report met 2,178 of 2,291 repository targets,
with 113 remaining target misses elsewhere in the complete report.
The current triage report contains no Sorting, search and
interpolation rows. Common-kernel benchmarks were omitted under
the native-only optimization workflow.

### Reductions and linear algebra

On Fluffy (Linux aarch64, GCC 13.3, NumPy 2.5.5), the
current triage group contains 618 eligible comparisons, with
13 misses below 2.0× in the medians of two focused baseline
runs. The slow cases include contiguous/reversed integer row
mean, Boolean inner contractions, explicit vector norms and
matrix Frobenius options, and the nondefault short-row std
arguments. The large 32 × 64 ord=2.5 norm measured 15.21 µs
native (17.55 µs NumPy).

A portable eight-accumulator row mean prototype over 48 × 64
int64 took 992 ns including ctypes dispatch, compared with
1,250 ns for integer bounds plus integer accumulation. The
existing float conversion and addition tree is preserved,
with straight typed loops compiled on other platforms after
checking floating-point mode. A three-column portable std
prototype took 1,794 ns including ctypes dispatch versus
1,344 ns with explicit NEON; the portable fixed-width loop
has ample room below the applicable target. A 512-value
compensated norm prototype with pipelined eight-term error
calculation improved approximately 1,146 to 1,106 ns including
ctypes dispatch. The normal-domain high-word screening can
also omit zero-specific work on the strict normal range and
fall through to the existing check at a boundary.

Isolated scalar pow calls on 512 values took 3.61–3.62 µs
including dispatch, before compensated accumulation, and
2,048 general-order terms took 12.78 µs. This leaves little
or no serial timing budget at the 2.0× cutoff. The candidate
worker dispatch evaluates the same scalar powers on bounded
inputs and either retains the logical order of their compensated
sum on the caller or processes whole independent norm rows.
No approximate powers or relaxed transcendental semantics are
introduced. Unsupported modes and cold calls retain serial
execution. Small Boolean inner contractions use typed prefix
truth masks for each input row and the existing short-circuit
tail traversal for any row pair lacking a prefix match.

The first integrated focused measurements reached 7.77–8.05×
for contiguous int64 row mean, 6.04–6.33× reversed, 3.35–3.74×
for Boolean inner, 5.50–5.74× for the three nondefault std
arguments, 3.16× for swapped-axis matrix Frobenius norm, 2.31×
for the large general-order norm, and 2.24×/2.10× for the
512-element order -2/3 norms. Norm order one reached 1.964×.
The exact before/after audit found 298 variance/std result-byte
changes with the initial fixed-width C++ implementation, and
8 square-norm result-byte changes at odd row widths, despite
matching exception flags. Explicitly retain separate rounded
squared deviations in the variance loop, disable contraction
in the norm sum, and retain the prior odd-length squared path.
The bounded ARM64 order-one and order-two vector shortcut can
also enter directly from the existing public norm dispatch.

The corrected second build matched all 8,428 differential
observations. The medians of both full focused passes left only
512-element explicit order-one norm below 2.0× (1.940×).
For narrow-exponent, normal binary64 magnitudes, the exact sum
can be calculated by aligning integer significands to the
smallest common binary quantum. Over at most 2,048 positive
terms with the screened exponent spread, every Fast2Sum error
and the sum of its absolute errors fit in 53 significant bits
in units of that quantum. Thus the existing Neumaier correction
is exact, and its final rounded result equals the rounded exact
integer sum. Eight unsigned partial sums are bounded before
accumulating into a wider integer. The final conversion rounds
ties to even using bits. If the exact sum is representable,
prove an inexact addition from a later term below the lower
bound on the partial sum's ulp, or prove all additions exact
from the bound on the largest ulp. Use the existing compensated
loop when neither proof applies. The only possible exception
flag on this finite domain is inexact; retain it on the proved
inexact cases and disallow the fast path in trapping modes.

In the standalone 512-value trial the existing compensated
loop took about 1,106 ns and the portable exact integer prototype
756 ns, including ctypes dispatch. An explicit NEON version
reached 718 ns, a small additional gain; use the portable loop.
Restrict the optimized squared norm to aligned lengths and
keep the original tail path for odd lengths. Correct the x86
norm helper's reference to the shared positive compensated sum.

The final exact-significand norm path matched 1,870 additional
result and status observations over ordinary, exact, adjacent,
zero and linspace-valued inputs, widely varied base exponents,
and all four rounding modes. The earlier 8,428 checks also
remain byte-for-byte identical. The 512-value order-one norm
fell to 392.1 ns (3.222× NumPy) across the two final focused
runs. The same medians put large general-order norm at 7.41 µs
(2.356×), order -2 and 3 at 2.80 and 2.90 µs (2.158× and
2.104×), small typed Boolean inner at 231 ns (3.700×),
contiguous integer row mean at 500 ns (8.293×), and short
nondefault std at 2.32–2.41 µs (6.45–6.52×). All 618 eligible
comparisons meet the 2.0× target in the final focused medians.
Use the existing longer paired batches for the general-order
matrix norm worker fixture and longer 512-value vector norm
batches to reduce scheduling variability; the original inputs
and thresholds are unchanged.

The functional suite passed 12,388 tests (65 skipped). The
final build also matched 24,200 observations from the preceding
sorting and reusable-output checks, in addition to the 10,298
new reduction/norm observations. Both initial complete native
runs met 2.0× on all 618 eligible comparisons in their medians.
The first individually missed reversed row amax at 1.941×;
the repeat individually missed the order -2 vector norm at
1.899×. Those cases reached 2.000× and 2.136× in the respective
per-backend medians (the unchanged focused medians were above
the cutoff), leading to a third native run on the same build.

The third (latest) native run and the medians of three complete
native runs both meet 2.0× on all 618 eligible Reductions and
linear algebra comparisons. The preceding three-native-run
baseline had 13 misses in this group. Latest and median triage
reports contain no rows for the group. Contiguous and reversed
float64 row amax without keepdims are exactly at the 2.000×
cutoff in the three-run medians; the longer focused timings
meet the cutoff in both cases.

Representative three-run native medians (NumPy / nvarray)
improved contiguous integer row mean from 1.516× to 5.556×
(3,100 to 900 ns native), Boolean inner from 1.525× to
3.685× (586 to 234 ns), explicit order-one vector norm from
1.743× to 2.895× (740 to 439 ns), general-order matrix norm
from 1.131× to 2.187× (15.04 to 8.12 µs), order -2 and 3
vector norms from 1.583× to 2.343× and 2.459×, and swapped-axis
Frobenius norm from 1.879× to 3.103×. The three nondefault std
cases exceed 6× in the longer focused medians. The latest
native run meets 2,178 of 2,291 repository targets (113 misses
elsewhere in the complete report). All 12,388 functional tests
passed, with 65 skipped. All 34,498 new and preceding-group
differential observations matched on the final checkout.
Common-kernel benchmarks were omitted under the native-only
workflow.

### Creation and copy measurements on Fluffy (2026-12-17)

On AArch64 Linux, GCC 13.3, CPython 3.15.2, NumPy 2.5.5, paired
13-round timings of the 63 eligible creation and copy comparisons showed 13
below 2×. The two `array(copy=False)` identity fixtures took approximately
56.5 ns for nvarray and 68 ns for NumPy. A private CPython FASTCALL test
returning its first argument with only `Py_NewRef` took 49 ns with the same
keyword call. The 34 ns budget is below even that call's measured cost.

The small zero-filled allocation took approximately 59 ns versus NumPy's 95
ns. An independent empty-allocation measurement was approximately 62 ns.
For 1024 doubles, empty allocation took 76 ns and zero-filled allocation
127 ns versus NumPy's 170 ns. Separate aligned native memory tests measured
roughly 76–80 ns for NEON zero stores, 84–99 ns for an 8192-byte memcpy,
and 82–87 ns for explicit NEON copying. A new allocation must initialize
its storage for zeros, including when memory has been reused; prior
zero-store and descriptor-cache experiments described above also apply.

For libstdc++ 13's 32-bit MT19937, a standalone native prototype measured
approximately 3169 ns for 1024 default uniform samples, 2471 ns with a
portable buffered engine and bulk canonical conversion, and 1879 ns with
the AArch64 NEON implementation. The two MT19937 words are assembled into
a 64-bit integer before conversion and exact binary scaling, preserving
libstdc++ 13's canonical mapping. The existing buffered seed-state cache
also avoids regenerating the same seed's state on repeated calls. The
portable intermediate was measured separately before adding the NEON
conversion.

The first integrated build reproduced all 7,977 differential observations,
covering interleaved integer, Boolean and real random draws through block
boundaries and repeated seeds, the four rounding modes and floating-point
flags, construction, copies, and truth reductions. Paired medians after the
first build put seed at about 100 ns (15.8×), rand(1024) at 1152 ns (3.45×),
and uniform(1024) at 1509 ns (3.62×). The small float sequence path checks
exact Python floats and collects them directly into a typed stack buffer
before allocating; array(3) improved from about 105 ns to 82 ns.
Packed method all checks blocks of IEEE binary64 magnitudes and falls back
to ordered scalar comparisons for zero, subnormal or NaN magnitudes, so
early exits and floating-point exceptions retain their original semantics.

Standalone copy trials compared libc, portable fixed-size memcpy loops and
explicit NEON. In a repeat at 8192 bytes, libc took 102 ns, 64-byte portable
memcpy took 94 ns, and the four-vector NEON loop took 83 ns. A 128-byte NEON
loop took 87 ns and a portable 128-byte loop 90 ns. At 16384 bytes, the
64-byte loop took 158 ns, versus 180–183 ns for libc and the portable
64-byte loop. The aligned NEON copy is limited to 4–32 KiB. Tiny copies use
constant memcpy widths with a portable fallback for arbitrary byte counts.

Separating small PyMem allocation from the large aligned allocation avoids
the reusable-buffer calculations for small storage. The small array
construction medians reached approximately 78 ns; small zeros remained
about 59 ns. A separate fused allocation-and-copy trial added a vector
layout helper and copied inside the native allocator, but method copy
medians were 77 ns and 164 ns for 3 and 1024 doubles, versus 72 ns and
159 ns before fusion. The fused path was removed. The raw copy bandwidth,
allocator timings, and repeated method measurements explain the remaining
gap near 2×; benchmark results for those cases remain visible.

Final verification used the original zeros Python signature (the builtin
wrapper experiment broke introspection of the default float dtype). The
functional suite passed 12,391 tests with 65 skips and all 7,977 baseline
differential observations matched. Three sequential full native benchmarks
met 2,186 of 2,291 repository targets by per-backend medians. The median
native timing across all 2,291 comparisons was unchanged from the preceding
three-run median. The 63 eligible creation/copy cases went from 12 full-chart
misses of the 2× triage cutoff to eight, and from 13 to seven misses in the
focused paired measurements. Full-chart median ratios for seed, rand(1024),
uniform(1024), method all(1024), and module copy(1024) were 14.899×, 3.018×,
3.398×, 2.769×, and 2.655× respectively.

The remaining full-chart cases are the two identity array(copy=False)
calls (1.077–1.115×), zeros(1024) (1.227×), zeros(3) (1.543×),
method copy(3) (1.719×), method copy(1024) (1.846×), array(3) (1.948×),
and empty_like(3) (1.996×). In the focused repeats, those ratios were
1.177× for both identity calls, 1.366×, 1.630×, 1.878×, 1.934×,
2.391×, and 1.991× respectively. Allocating and filling or copying the
output remains the dominant cost in the zero and copy cases. The small
array constructor clears 2× on the focused calls; the full benchmark's
invocation overhead makes that short case borderline. Keep every row and
the existing thresholds visible, including the identity call measurements.

### Cross-platform checkpoint: Boolean counting (2026-12-17)

The 6b29843 checkpoint was built on the other seven environments. Native
Windows ARM64 (MSVC 14.51.36231, CPython 3.15.2) stalled in the small
Boolean `count_nonzero` call used by advanced indexing on both Fluffy and
Fred. The same isolated three-element mask completed when the Boolean
dispatch was moved into a native function with an out-of-line call
boundary on MSVC ARM64. This also lets the vector path reuse the same
Boolean counting implementation across the indexing and reduction entry
points.

Standalone 16,384-byte counting on iMac (Apple Clang) took 2354 ns for
the original compiler-lane loop, 1241 ns for portable word counting,
and 259 ns for four native NEON accumulators. George2 (GCC 11)
measured 496, 1382, and 364 ns with SSE2; Fluffy WSL (GCC 13)
measured 306, 917, and 169 ns with NEON. The portable lane loop remains
the common fallback, with widening before any byte accumulator can
overflow. The native implementation counts noncanonical Boolean bytes
and handles reversed and step-two spans without reading past their
storage. On Bill Windows, the full 16,384-byte count improved from
5669.7 to 284.2 ns (2.94× NumPy); iMac improved from 2460.6 to 312.4 ns
(2.37×). Fluffy and Fred Windows passed their full suites, each with
11,597 passes and 859 skips, after the previously stalled mask test
completed. The full 16,384-byte count reached 3.35× on both.

Darwin's quiet-NaN ordered comparison raises no invalid flag for the
mirrored odd-row fixture. Both 6b29843 and the independently built
ef1f9ab extension returned that same status, and both mirrored and
independent inputs matched. The test now expects the established Darwin
status while continuing to check the Linux ARM64 result and signaling
NaNs.

### Cross-platform packed worker dispatch

The checkpoint's Linux ARM64 worker implementation is shared across
Darwin ARM64, native Windows ARM64, and x86-64 Linux/Windows when the
native binary64 kernels and C++17 are available. CPU availability and
fork/exit handling use the corresponding operating-system facilities.
The worker loop retains the existing NEON path, reuses the x86 AVX2
add/multiply and SSE2 comparisons, and preserves the caller's
floating-point control and sticky status. A speculative arithmetic
chunk which cannot preserve NaN precedence requests the original serial
path, including warning handling. Speculative output is used only
where the inputs and destination are disjoint. The x86-64 scalar power
norm retains its serial implementation pending verification of its
worker-local scalar libm status behavior.

On Bill Windows (MSVC 14.51, x86-64), the first parallel trial lowered
large column-major output-reuse add from 18.58 to 4.29 µs, multiply from
19.14 to 4.37 µs, comparison from 9.83 to 3.25 µs, and scattered int64
to float64 rows from 20.70 to 3.79 µs. The x86-64 C++ floor loop initially
introduced the inexact flag on Bill Windows and George2 Linux. Reusing
the checked directed-rounding kernel avoids that change; the longer
Bill full run measured floor at 3.60 µs (2.74× NumPy), down from 11.67 µs.
The Apple Clang default was C++14, which had left the worker disabled.
Building with C++17 enabled it and improved iMac row scatter from 8.20
to 3.75 µs (2.86×), with 22 fewer misses of the 2× cutoff in that full
report. All benchmark fixtures and thresholds remain the same; the
large column-major comparisons now use the longer existing paired
measurement schedule.

The first four-worker Windows ARM64 trial had markedly different
scheduling on the two hosts. Fred X Elite (12 logical cores) sometimes
took hundreds of microseconds to retire a worker job, while Fluffy X
Plus (8 logical cores) often gained substantially. A per-operation
serial timing calibration caused regressions on Fluffy and was removed.
In the three-worker-plus-caller trial on Fred, the focused medians for
large output reuse add, less-than, absolute, and row scatter went from
13.69, 6.77, 8.89 and 29.28 µs to 5.97, 2.74, 2.70 and 4.89 µs.
On Fluffy, the corresponding add and multiply medians moved from 7.46
and 7.10 µs with four workers to 4.67 and 4.56 µs with three, also
using the integrated NaN check rather than a separate result scan.
Fred's integer and multiply calls and general-order norm still show
considerable scheduling variation. Keep the measured three-worker
configuration on Windows ARM64 and retain a short dispatch cooldown
after unusually long waits on the desktop schedulers. The other
platforms retain four workers plus the caller.

Final checks on the eight environments used the project's existing
Python environments and the same source files (verified by SHA-256 for
all nine changed source, build, benchmark and test files). The full
functional suites passed on each: 12,395 tests on each ARM64 WSL system,
11,601 on each Windows ARM64 system, 11,452 on Bill Windows, 11,496 on
each x86-64 Linux system, and 11,511 on iMac. Each environment matched
2,448 repeated pre-worker observations of floating results, layout,
warnings and exception flags, and passed 384 additional directed-rounding
comparisons. The POSIX worker tests also exercised fork and subsequent
parent reuse. The new directed-rounding regression test checks repeated
large column-major floor calls against the original serial result and
flags.

The refreshed native reports are consolidated in Fluffy WSL. Where two
unchanged-build full runs were taken, the target and triage reports use
the median for each backend. Bill Windows uses the isolated full rerun
(the first run overlapped a WSL prototype); Bill WSL uses its independent
full run and the focused paired repeats. The 2× triage ignore list is
unchanged.

| Environment | Suite passes | Repository targets met (of 2291) | Eligible cases below 2× |
| --- | ---: | ---: | ---: |
| Fluffy WSL ARM64 | 12395 | 2192 | 154 |
| Fred WSL ARM64 | 12395 | 2180 | 200 |
| Bill Windows x86-64 | 11452 | 2204 | 160 |
| iMac ARM64 | 11511 | 2171 | 143 |
| Fluffy Windows ARM64 | 11601 | 2137 | 252 |
| Fred Windows ARM64 | 11601 | 2147 | 234 |
| Bill WSL x86-64 | 11496 | 2152 | 221 |
| George2 Linux x86-64 | 11496 | 2126 | 235 |

In particular, Bill Windows' isolated repeat measured 3.47× for large
column-major add reuse, 2.60× for floor reuse, and 2.82× for large
Boolean counting. Fred Windows' median row scatter reached 3.81×
and iMac's reached 2.87×. Large Windows ARM64 column-major arithmetic
still varies substantially with scheduling; Fred's large float add
reuse remains near parity and its 2.5-order matrix norm remains below
2× in the two full-run medians. The remaining eligible cases are
retained in the per-host triage reports.

### Windows x86-64 vector transcendental backend

Bill (Intel Core i7-10710U, MSVC 14.51, UCRT, CPython 3.15.1,
NumPy 2.5.5) previously had scalar UCRT and exact-result caches in both
math modes. The dedicated distinct-input benchmark showed a 1.00× geometric
mean on 1,024-element reused outputs. The shared Arm-derived binary64
range reductions, coefficient tables, domain guards, and scalar tails
can also run with two-lane SSE4.2/FMA operations. Screen CPUID, the OS's
AVX state and default MXCSR before entering the vector code. Keep the
scalar default and common build using their existing scalar routines.

The initial native vector build passed all 31 switch tests and 128
layout checks. Its 1,024-element reused-output geometric mean was 2.12×
versus scalar, including exp 5.205 to 1.879 µs, log2 8.153 to 1.902 µs,
arcsinh 20.834 to 4.232 µs, and general pow 17.746 to 7.030 µs. The
period-32 pow fixture regressed from 1.882 to 7.196 µs because the vector
calculation displaced a much faster existing scalar-period cache. Check
verified scalar periods before attempting vector math on Windows x64.

The final guarded build on Bill measured a 2.09× geometric mean for those
same 16 distinct-input cases. Exp measured 4.723 to 1.750 µs, log2 8.070
to 1.981 µs, and distinct power 19.547 to 7.716 µs. Period-32 power was
2.012 to 1.975 µs after restoring scalar cache priority. All 100 paired
cases agreed numerically within the benchmark tolerance with a maximum
of three ULPs and stable repeated evaluation. A separate sweep used
16,385 inputs, five domain/exceptional fixtures and four rounding modes
for all 16 operations. Its 320 comparisons matched flags, errno, warnings,
scalar fallback bits (including tiny lanes), and the checked numerical
accuracy. The final full functional suite passed 11,457 tests with 1,008
skips, and the scalar-default full benchmark met 2,197 of 2,291 targets.

### Apple Silicon vector transcendental backend

On Theburrow (Apple Clang 21.0.0, CPython 3.15.2, NumPy 2.5.5),
Accelerate's existing guarded vector paths had a geometric mean of 1.64×
versus scalar on the 16 distinct-input, 1,024-element reused-output cases.
The shared ARM64 unary and fractional-power kernels, with disjoint input
guards and existing scalar periodic pow first, raised this to 2.26×.
Vector exp fell from 2.731 to 1.010 µs, arcsinh from 5.461 to 1.668 µs,
log from 1.945 to 1.099 µs, log10 from 1.945 to 1.097 µs, and distinct
power from 8.181 to 4.253 µs. The periodic pow fixture stayed at 1.19 µs.
The 320 broad numerical and floating-point state comparisons passed.
The opt-in exact log2 test found an extra inexact flag for powers of two
because the shared kernel includes a correction for UCRT. On Darwin,
keep pairs containing exact powers of two on scalar log2.

The existing trig polynomials also improved native Apple sine, cosine,
acos, atan and atan2. At 1,024 distinct inputs the vector tan candidate
regressed from 1.590 to 1.804 µs, so prefer vForce for its screened tangent
domain and use the shared kernel if vForce declines. An isolated C++ test
of Accelerate vvpow measured 4.072 µs for 1,024 inputs versus 3.892 µs for
the shared checked power kernel. At 32,768 the times were 130.291 and
127.228 µs, respectively, both within one ULP of scalar. Keep the shared
power kernel. Apple's scalar pow(16.0, 0.25) returns exactly 2.0 without
inexact, unlike the candidate computation. Send positive binary-power
base lanes through scalar pow, including the scalar-left case.

The final Burrow run measured a 2.40× geometric mean scalar/vector speed
ratio. Reused exp took 2.487 to 1.008 µs, arcsinh 7.046 to 1.672 µs,
log10 3.253 to 1.095 µs, atan2 6.342 to 2.435 µs, and distinct power
8.318 to 4.283 µs. The period-32 power path retained its 1.190 µs timing.
All 320 broad and 265 exact-value reference checks passed, including
flags, errno, warnings and non-default rounding modes in the broad sweep.
The 34 opt-in status tests and the 11,518-test full functional suite
passed. The 949 skips are platform-specific tests.
The scalar-default native full benchmark met 2,173 of 2,291 targets,
with 2,282 NumPy comparisons above parity and 212 of 272 output-reuse
cases at or above 2.0× NumPy.

### Linux x86-64 vector power coverage

The complete per-operation audit found distinct-input power was still
scalar in both Linux x86-64 builds with vector math enabled. Bill WSL
(glibc 2.43) and George2 (glibc 2.35) both export `_ZGVdN4vv_pow`.
On George2 an isolated GCC 11.4 test of 1,024 varying positive bases and
fractional exponents took 16.270 µs scalar, 10.621 µs libmvec, and 6.850 µs
with the existing shared x86 SIMD power kernel. On Bill WSL the same
cases took 14.406, 4.445 and 5.782 µs. At 32,768 elements the shared
kernel took 217.645 µs on George2 and 185.967 µs on Bill WSL, versus
512.606 and 399.713 µs scalar. All raw results matched scalar within one
ULP and preserved flags and errno in the ordinary-domain fixtures.
Use the broad shared x86 kernel for power on both operating systems, with
GCC/Clang-targeted functions, AVX state and CPU screening, the existing
periodic scalar cache, and scalar fallback for exact binary-power bases.
The integrated 1,024-element distinct-power reuse fixture reached 2.08×
scalar on Bill WSL and 2.23× on George2. The 32,768-element cases reached
2.14× and 2.34×, respectively. Each host passed the 20 broad and 93
exact-value power comparisons, including floating-point flags, errno,
rounding modes, exceptional values, scalar operands and exact binary powers.
Both full functional suites passed 11,501 tests with 966 skips before the
activation regression matrix was expanded. The final expanded vector-math
suite passed on all eight environments, and every one of the 128 packed
operation/environment pairs produced different bits in opt-in mode. The
scalar-default native full benchmark met 2,150 of 2,291 targets on Bill WSL
and 2,125 on George2. The combined report records layout-specific coverage
so future complete operation gaps are visible alongside intended scalar
fallbacks.

## Native comparisons slower than NumPy by more than 6%

The eight current charts contained 48 such rows across 30 fixtures. Fifteen
alternating paired batches using each original fixture reproduced 34 of the
misses. All six scalar-default transcendental misses disappeared, as did
Fred WSL's small sin and bitwise-and timings and the large Fred Windows add,
square, signbit and Boolean-sum misses. The original 4.10× slower reversed
sin on Fluffy Windows was 0.963× NumPy's time in the repeat. Do not select a
kernel change from those single-run outliers.

The existing stable 16-input column sorting network was gated by the GNU
ARM macros and `__cplusplus`, excluding MSVC ARM64, and x86-64 had no
network implementation. Retain the shared rank ordering, index decoration
and collision fallback, using the ARM two-lane network or the AVX2
four-lane compare-exchanges. On Fluffy/Fred Windows, 16 × 64 strided wide
integer argsort fell from about 10.54 µs to about 1.9 µs and float
sort/argsort from 9.31–10.38 µs to about 1.6–1.9 µs. Bill Windows wide
integer argsort moved from 16.03 µs to roughly 1.9 µs. George2's 16-row
wide and finite-float argsort and float sort all reached over 4× NumPy.

The portable eight-output floating contraction tile was inefficient on x86
and the MSVC inner loop used volatile scalar products. On AVX2 keep two
four-output registers, evaluating separate products and sums in the
original per-output order. Bill Windows' stepped 4 × 4 × 128 inner fell
from 1.65× slower to 0.63× NumPy's time and the larger 32-row fixture to
0.50×. George2 reached 0.58–0.82× NumPy's time for all four stepped cases.
The vectorized row arg-extrema scan reduces 32-element blocks then finds
the first matching lane; reject NaNs and restore flags before scalar replay.
George2's 256 × 128 argmax went from 1.28× slower to 0.58× NumPy's time.

For the strided integer broadcast-column isclose fixture, perform the
existing double conversions and precompute the finite scalar tolerance
lazily once per row. The integer path needs no NaN/infinity checks on the
converted inputs. Fluffy and Fred Windows moved from 1.57/1.60× slower to
0.34/0.33× NumPy's time. Bill's speculative column NaN extrema now screen
signaling NaNs and denormals in AVX2 integer registers before entering
the existing SSE2 comparisons, retaining a scalar replay when needed.
The mixed-NaN min/max moved from 1.19/1.51× slower to 0.74/0.73× NumPy's
time. All first-wave Windows full suites passed. The AVX2 bitwise special
screen also improved the two reused clip cases to 0.75× NumPy's time on
Bill and 0.34× on George2.

### Repeat audit of all 48 flagged comparisons

Timings below are nvarray time divided by NumPy time. Values above 1.06
exceed the requested slowdown cutoff. The corrected Fred Windows case
uses per-backend medians across three unchanged-build repeats.

| Environment | Operation and inputs | Old chart | Baseline repeat | Final repeat |
| --- | --- | ---: | ---: | ---: |
| Bill Windows | argsort, 16 × 64, int64, wide range, strided axis 0 | 1.788× | 1.788× | 0.216× |
| Bill Windows | inner, 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.696× | 1.647× | 0.630× |
| Bill Windows | inner, 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.642× | 1.579× | 0.492× |
| Bill Windows | Output reuse: nanmax along axis 0, 512 × 64, float64, finite/NaN | 1.562× | 1.514× | 0.743× |
| Bill Windows | sort, 16 × 64, finite float64, strided axis 0 | 1.473× | 1.508× | 0.167× |
| Bill Windows | argsort, 16 × 64, finite float64, strided axis 0 | 1.288× | 1.283× | 0.162× |
| Bill Windows | Output reuse: nanmin along axis 0, 512 × 64, float64, finite/NaN | 1.205× | 1.187× | 0.738× |
| Bill Windows | Output reuse: clip, 512 × 3, float64 | 1.087× | 1.090× | 0.759× |
| Bill WSL | Order queries: argmax, 256 × 128 float64, axis 1 | 1.267× | 1.273× | 0.591× |
| Bill WSL | random.rand, 1,024 elements | 1.091× | 1.091× | 0.667× |
| Bill WSL | Slice assignment, 64 × 48 × 8, int64 to float64, reversed middle axis | 1.084× | 1.081× | 0.431× |
| Fluffy Windows | 2D sin finite-domain, 48 × 64, float64, reversed | 4.096× | 0.963× | 0.960× |
| Fluffy Windows | argsort, 16 × 64, int64, wide range, strided axis 0 | 2.097× | 2.048× | 0.367× |
| Fluffy Windows | sort, 16 × 64, finite float64, strided axis 0 | 1.889× | 1.884× | 0.334× |
| Fluffy Windows | 2D sin finite-domain, 8 × 12, float64, reversed | 1.750× | 0.554× | 0.552× |
| Fluffy Windows | argsort, 16 × 64, finite float64, strided axis 0 | 1.744× | 1.901× | 0.364× |
| Fluffy Windows | isclose, 128 × 128, strided int64, broadcast column | 1.617× | 1.566× | 0.319× |
| Fluffy Windows | Output reuse: sum Boolean rows, 512 × 64, bool | 1.197× | 0.954× | 0.960× |
| Fluffy Windows | Output reuse: arctan, 512 × 3, float64 | 1.089× | 0.990× | 0.983× |
| Fluffy Windows | asarray, 3 elements | 1.069× | 1.077× | 1.065× |
| Fluffy Windows | asarray, 1,024 elements | 1.069× | 1.079× | 1.070× |
| Fred Windows | argsort, 16 × 64, int64, wide range, strided axis 0 | 1.994× | 2.027× | 0.359× |
| Fred Windows | sort, 16 × 64, finite float64, strided axis 0 | 1.853× | 1.878× | 0.328× |
| Fred Windows | argsort, 16 × 64, finite float64, strided axis 0 | 1.810× | 1.898× | 0.362× |
| Fred Windows | isclose, 128 × 128, strided int64, broadcast column | 1.597× | 1.603× | 0.334× |
| Fred Windows | Output reuse: sum Boolean rows, 512 × 64, bool | 1.237× | 0.931× | 0.953× |
| Fred Windows | Strided predicates: isinf, 128 × 256, float64, transposed, column-major output | 1.236× | 1.193× | 1.057× |
| Fred Windows | Output reuse: add, 32,768 elements, packed float64 | 1.224× | 0.449× | 0.637× |
| Fred Windows | Output reuse: square, 128 × 256, float64, column-major input and output | 1.099× | 0.643× | 0.681× |
| Fred Windows | Strided predicates: signbit, 128 × 256, float64, transposed, column-major output | 1.092× | 0.409× | 0.429× |
| Fred Windows | asarray, 3 elements | 1.065× | 1.047× | 1.062× |
| Fred WSL | sin, 3 elements | 2.841× | 0.512× | 0.502× |
| Fred WSL | bitwise and, 1,024 elements | 1.254× | 0.494× | 0.491× |
| Fred WSL | 2D arctan finite-domain, 48 × 64, float64, reversed | 1.116× | 0.965× | 0.951× |
| Fred WSL | asarray, 1,024 elements | 1.114× | 1.021× | 1.026× |
| Fred WSL | 2D sin finite-domain, 48 × 64, float64, contiguous | 1.112× | 0.969× | 0.946× |
| George2 | dot, 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.702× | 1.691× | 0.737× |
| George2 | inner, 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.655× | 1.630× | 0.718× |
| George2 | argsort, 16 × 64, int64, wide range, strided axis 0 | 1.617× | 1.595× | 0.202× |
| George2 | dot, 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.506× | 1.504× | 0.517× |
| George2 | inner, 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.491× | 1.487× | 0.514× |
| George2 | Order queries: argmax, 256 × 128 float64, axis 1 | 1.288× | 1.277× | 0.480× |
| George2 | Strided predicates: isnan, 256 × 128, float64, fully reversed | 1.258× | 1.092× | 0.564× |
| George2 | argsort, 16 × 64, finite float64, strided axis 0 | 1.249× | 1.264× | 0.238× |
| George2 | Slice assignment, 64 × 48 × 8, int64 to float64, reversed middle axis | 1.202× | 1.210× | 0.387× |
| George2 | Output reuse: clip, 512 × 3, float64 | 1.185× | 1.163× | 0.351× |
| George2 | Strided predicates: isfinite, 256 × 128, float64, fully reversed | 1.184× | 1.077× | 0.830× |
| George2 | sort, 16 × 64, finite float64, strided axis 0 | 1.133× | 1.104× | 0.195× |

45 of the 48 original cases meet the 1.06× cutoff in focused repeats.
The three remaining identity asarray calls differ from NumPy by about
5 ns. Bill WSL integer assignment reached 2.60× NumPy and George2
2.36×. Bill WSL rand reached 1.56× NumPy with identical seeded
results across the recorded RNG sequence hash in four rounding modes.
The existing 32-column arg-extrema fallback on Bill Windows produces
an invalid flag for signaling NaN on packed input and no invalid flag
on stepped input. The 64+ column accelerated kernel restores the
incoming flags and uses the existing packed fallback for exceptional
values, retaining that behavior. The differential probe found eight
such layout flag differences on Bill Windows and none on George2 or
Fred Windows, with identical result bytes in every case. The current
native functional suites and all 128 packed vector-math activation
checks passed across the eight environments.

The first fresh eight-environment rerun revealed a separate Bill Windows
row-reduction regression following the column-extrema change. The MSVC
portable fallback did not sustain its earlier speed on the 512 × 64
strided NaN rows. The shared x86-64 AVX2 row reduction masks NaNs and
subnormals by integer classification before floating-point extrema,
retains the first signed-zero tie, and replays exceptional input using
the existing fallback. Ragged widths and unsupported strides retain the
portable implementation. The 64- and 65-wide regression fixtures exercise
packed and strided ties, signaling NaNs, all-NaN warnings and output aliasing.
The full Bill Windows rerun measured the following times with MSVC 14.51.

| Fixture | Initial fresh NumPy / nvarray (µs) | Corrected NumPy / nvarray (µs) | Corrected speedup |
| --- | ---: | ---: | ---: |
| nanmax, step 2 | 80.98 / 91.40 | 85.18 / 21.67 | 3.93× |
| nanmax, step -1 | 89.76 / 99.50 | 93.22 / 17.73 | 5.26× |
| nanmin, step 2 | 84.89 / 91.92 | 88.29 / 21.69 | 4.07× |
| nanmin, step -1 | 89.59 / 80.30 | 93.82 / 18.11 | 5.18× |

The final eight native charts contain 18,328 comparisons. The raw
charts retain their measured times. All 18 rows greater than 1.06×
slower were remeasured on their unchanged native builds in 15 alternating
paired batches, using the same fixtures. The ratios below are nvarray
time divided by NumPy time.

| Host | Fixture | Full chart | Paired repeat | NumPy (ns) | nvarray (ns) |
| --- | --- | ---: | ---: | ---: | ---: |
| bill-win | Arguments: array copy, 8 × 3, float64 | 1.351× | 0.791× | 110.8 | 87.6 |
| bill-win | asarray, 1,024 elements | 1.324× | 1.013× | 96.3 | 97.5 |
| bill-win | log1p, 1,024 elements | 1.144× | 0.923× | 7,594.2 | 7,006.6 |
| fluffy-win | asarray, 3 elements | 1.087× | 1.062× | 78.6 | 83.5 |
| fluffy-win | asarray, 1,024 elements | 1.079× | 1.071× | 77.9 | 83.5 |
| fluffy-win | log10, 1,024 elements | 1.065× | 1.020× | 4,835.5 | 4,931.2 |
| fred-win | asarray, 3 elements | 1.062× | 0.995× | 69.5 | 69.2 |
| fred-wsl | 2D true divide with broadcast output, 8 × 3, int64/int64, reversed inputs, strided output | 1.644× | 0.276× | 652.5 | 180.2 |
| fred-wsl | 2D operator addition with reversed rows, 48 × 64 source, int64, transposed-strided | 1.529× | 0.314× | 1,886.9 | 593.3 |
| fred-wsl | 2D operator less-than with reversed rows, 48 × 64 source, float64, transposed-strided | 1.504× | 0.300× | 1,906.2 | 572.0 |
| fred-wsl | 2D tan finite-domain, 48 × 64, float64, contiguous | 1.126× | 0.961× | 11,594.0 | 11,139.3 |
| george2 | 2D sinh finite-domain, 48 × 64, float64, contiguous | 2.528× | 0.992× | 40,777.6 | 40,433.8 |
| george2 | 2D sinh finite-domain, 48 × 64, float64, reversed | 2.319× | 0.988× | 41,098.4 | 40,594.0 |
| george2 | 2D sinh finite-domain, 8 × 12, float64, contiguous | 2.166× | 0.939× | 1,584.8 | 1,488.2 |
| george2 | 2D sinh finite-domain, 8 × 12, float64, reversed | 1.640× | 0.838× | 1,883.7 | 1,578.6 |
| george2 | 2D arcsin finite-domain, 48 × 64, float64, contiguous | 1.411× | 0.923× | 18,822.5 | 17,366.1 |
| george2 | 2D arcsin finite-domain, 48 × 64, float64, reversed | 1.393× | 0.937× | 18,592.8 | 17,416.7 |
| george2 | 2D arcsin finite-domain, 8 × 12, float64, contiguous | 1.178× | 0.914× | 836.3 | 764.7 |

Only the two Fluffy Windows identity asarray calls remained above
1.06× in this final repeat. Their absolute differences are about 5 ns.
Fred Windows identity timings also varied around the cutoff in earlier
paired repeats. The native source hash for all eight final vector-math
reports is `02bbf502b577ea1d3011cf5a78c63351f9638e8c555108530c7db17bfb3a7fa4`.

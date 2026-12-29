# Building and testing nvarray on five machines

*Notes for a Linux Users Group · December 22, 2026*

How do you get a green test suite, a benchmark that beats NumPy by a factor
of three, and a perfectly ordinary call that takes **33 times as long** as
NumPy?

Change one keyword.

```python
import nvarray as nv

a = nv.arange(576)
b = nv.arange(576, dtype=float)
```

Both arrays contain the values 0 through 575. On our ARM64 Linux machine
the first call took 141 ns. The second took **16,481 ns**. Both returned
the right answer.

The old benchmark timed the integer form at lengths 3 and 1,024.
A historical inventory labelled a 10,000-element integer case as floating
point. The public API checklist even cited a
`linspace` test as evidence for `arange`. The slow loop really had executed
under a coverage tool. That made the coverage report look better.

That experience changed the question we ask about an optimization.
**For this particular call, which loop did the work, how much did it do,
and what test would fail if we broke it?**

For a short talk, start with the [live demo](#a-one-minute-demonstration),
show the [five machines](#why-five-machines) and [test counts](#how-many-tests),
then return to [the 576-element mystery](#four-ways-to-fool-a-green-test-suite).
The [Linux commands](#try-it-on-linux) are at the end.

## What we are building

[nvarray](README.md) is a Python array library for programs that alternate
between bulk arithmetic and ordinary Python decisions. Think of applying
a filter to a million measurements, then walking a few irregular gaps to
repair them. A scalar fetched from an array is a Python `float`, `int` or
`bool`. The underlying storage holds doubles, signed 64-bit integers or
one-byte Booleans. Arrays have at most four dimensions.

That small set of types makes it practical to follow an operation all the
way down to the machine code. The [surface repair example](examples/repair_surface.md)
also shows why sharing storage with NumPy and SciPy matters. A computation
can cross the library boundary several times without moving the data.

### A one-minute demonstration

Try this with a built checkout. Before running the last three lines,
predict the contents of `storage`.

```python
import numpy as np
import nvarray as nv

storage = np.arange(18, dtype=np.float64)
a = nv.asarray(storage, copy=False)
src, dst = a[:-1], a[1:]
before = storage.copy()
assert np.shares_memory(storage, np.asarray(a))
assert type(a[0]) is float

assert nv.add(src, 10.0, out=dst) is dst
np.testing.assert_array_equal(storage[1:], before[:-1] + 10.0)
print(storage[:6])  # [ 0. 10. 11. 12. 13. 14.]
```

The input and output start eight bytes apart. A naive forward loop stores
10 over the 1 it needs next, then produces 20, 30, 40. A safe implementation
can traverse in the other direction or save the endangered input. The
test checks the arithmetic against a snapshot, the identity of the returned
object and the change visible through the original NumPy buffer. A test
with independent input and output allocations misses the entire problem.

## From Python to a shared object

```text
Python code                  nv.add(src, 10.0, out=dst)
       |
Cython entry point           bind arguments, inspect dtype, shape and strides
       |
Dispatch                     check overlap, broadcasting, layout and length
       |
Selected loop                portable C++ or a specialized kernel, plus any tail
       |
Storage                      write the destination and return it to Python
```

The [Cython entry file](nvarray/_core.pyx) includes the implementation
pieces, including [array storage](nvarray/_array.pxi) and
[two-operand calculation](nvarray/_calculate.pxi). Cython generates
`_core.cpp`. [The build](setup.py) compiles that file and the separate
[C++17 kernels](nvarray/_kernels/) and links one extension. Linux loads a
`.so`. Windows loads a `.pyd`, a DLL with a Python module entry point.

Incremental builds follow local header dependencies and record the build
configuration. Changing a compiler flag can invalidate an object even
when the source timestamp hasn't changed. Independent translation units
can compile concurrently on Linux. A forced build regenerates the Cython
output as well.

There is also a tool-building side to the project. The maintainer added
Cython support to a version of Black, so the same formatter can handle
the Python tests and the `.pyx` and `.pxi` implementation files. The
[Makefile](Makefile) runs that formatter and `actionlint` in its early
checks. The short build recipe below goes straight to compilation.

One useful Linux trick is to open the generated C++. Cython leaves the
original filename and line number in comments. A loop that looks like
arithmetic in a `.pxi` file can be boxing integers, calling Python number
operations and converting each answer back to a double. Search for
`PyNumber_`, `__Pyx_PyObject_` and the source location together. Then
measure how often the suspected operation runs. One call per axis and
one call per element have very different costs.

## Why five machines?

The development setup starts on Fluffy, Ubuntu under WSL2 on ARM64.
For a coordinated run we send the same source snapshot over SSH, unpack it
in separate working directories and build with each machine's own Python
environment and compiler. The machines can work concurrently. Each times
its own installation of NumPy against its own build of nvarray.

| Machine | OS and CPU | Native compiler | Compiler coverage |
|---|---|---|---|
| Fluffy | Ubuntu 24.04 under WSL2, ARM64 | GCC | gcov |
| George2 | Ubuntu 22.04, x86-64 | GCC | gcov |
| The Burrow (iMac) | macOS, ARM64 | Apple Clang | LLVM source coverage |
| Fred | Windows, ARM64 | MSVC | Profile counters and pgomgr |
| Bill | Windows, x86-64 | MSVC | Profile counters and pgomgr |

Read the table in two directions. Fluffy, Fred and the Mac all execute
AArch64 instructions. They use different compilers, C libraries and
floating-point environments. George2 and Bill offer a second comparison
on x86-64. Linux and Windows each give us a way to vary the instruction
set while keeping the OS family fixed. These are clues for isolating a
failure. CPU models, clocks and compiler versions also vary.

For example, the [ARM guards](nvarray/_kernels/platform.h) allow NEON
code in suitable builds. The [x86 feature check](nvarray/_kernels/avx2.h)
can ask at runtime whether the machine supports AVX2. One wheel may
therefore run different loops on two Linux x86-64 machines.

Start with the shared loop and see what the optimizer can vectorize. If
an ARM instruction helps, try sharing it across the ARM machines. If an
OS library helps, test it on that OS. A special case for just one square
of the matrix needs a measurement that explains why the broader version
falls short. [The project rules](AGENTS.md) spell out that decision.

### Two separate switches

* **Native versus common kernels.** The normal build can select specialized
  routines. A second build defines `NVARRAY_COMMON_KERNELS` to exercise the
  portable alternatives. The compiler can still autovectorize those loops.
* **Release versus diagnostic builds.** Regular optimized binaries supply
  the timings. In isolated copies we add counters to the source and collect
  compiler profiles. Instrumentation can change inlining, register allocation
  and even floating-point results. We rerun the correctness tests on those
  binaries too.

This gives five hosts times two kernel configurations before counting
diagnostic variants. A [build record](benchmarks/audit_build.py) identifies
the loaded extension, its SHA-256 digest, sources, interpreter, Cython,
NumPy, build options and math mode. The [run manifest](AI%20Files/tools/path_manifest.py)
connects the separate binaries and their evidence. This catches a surprisingly
easy mistake in Python development, importing yesterday's installed extension
while looking at today's source.

One subtlety shows up in the [broadcast iterator counts](AI%20Files/PATH_COVERAGE_RESULTS.md).
There are 56 places that initialize an iterator. All five native builds
and both Linux portable builds have passing tests that reach 53 of them.
The Windows and Mac portable builds reach 52. With specialized kernels
turned off, Linux can still ask glibc whether floating-point exceptions
are masked. The [portable fallback](nvarray/_platform.pxi#L8942-L8954)
on the other three machines conservatively disables reordering. A
division routine then
returns before initializing its iterator. We check which preprocessor
branch the compiler selected and keep the original count of zero.
Three other calls lie after earlier returns on all ten builds.

## How many tests?

The December 22 verification used CPython 3.15, Cython 3.3.2 and NumPy
2.5.5. Pytest collected **33,820 parameterized cases in 51 modules** per
machine. Each combination of parameters has its own test ID. The following
groups partition that collection by file, so each case appears once.

| What the files exercise | Test modules under [tests/](tests/) | Cases |
|---|---|---:|
| Optimized loops, aliases, layouts, data types and exceptional values | `test_perf_kernels` | 4,744 |
| Array behavior, arithmetic, indexing, views and floating-point state | `test_array` | 4,536 |
| Native dispatch boundaries and independent numerical references | `test_vectorization_audit` | 3,835 |
| Benchmark fixtures executed with timing disabled in the functional run | `test_benchmark`, `test_full_benchmark` | 4,216 |
| Public calls, signatures, options and argument interactions | `test_public_paths`, `test_public_api`, `test_public_arguments`, `test_todo_api`, `test_argument_paths`, `test_axis_paths` | 3,584 |
| Uncommon implementation routes and casting combinations | `test_remaining_paths` | 1,558 |
| Supplied output arrays, overlap and rejection rules | `test_output_api` | 958 |
| Range construction and execution path contracts | `test_arange`, `test_path_contracts` | 811 |
| Selecting scalar and vector math modes | `test_vector_math_mode` | 49 |
| Bulk norms, assembly, shapes, options, stepped scalar paths and metadata | `test_bulk_paths`, `test_shape_paths`, `test_option_paths`, `test_scalar_layout_paths`, `test_stack_paths`, `test_metadata_paths` | 1,821 |
| Named unary and binary input paths across types, layouts and storage ownership | `test_binary_input_paths`, `test_unary_input_paths` | 2,706 |
| Named reductions, comparisons, norms, conditional selection, sorting and borrowed/zero-stride storage | `test_arg_column_paths`, `test_borrowed_overlap_paths`, `test_comparison_input_paths`, `test_noncanonical_bool_inputs`, `test_norm_input_paths`, `test_reduction_input_paths`, `test_sort_column_paths`, `test_where_input_paths`, `test_zero_stride_paths` | 2,738 |
| New arrays, scalar ranges, grids, diagonal operations and metadata | `test_creation_inputs`, `test_linspace_input_paths`, `test_diagonal_grid_inputs`, `test_metadata_input_paths`, `test_array_descriptor_inputs` | 458 |
| Copies, views, indexing, selection and assembly | `test_copy_shape_inputs`, `test_view_input_paths`, `test_index_input_paths`, `test_take_input_paths`, `test_selection_input_paths`, `test_assembly_input_paths` | 472 |
| Operators, products, geometry, clipping and other numeric inputs | `test_operator_input_paths`, `test_product_input_paths`, `test_geometry_inputs`, `test_clip_input_paths`, `test_remaining_numeric_inputs`, `test_random_setting_inputs` | 1,142 |
| Final worker blocks, floating-point flags and output reuse | `test_packed_tails` | 192 |
| **Total** | **51 modules** | **33,820** |

| Normal release build | Passed | Skipped | Failed |
|---|---:|---:|---:|
| Fluffy | 33,747 | 73 | 0 |
| George2 | 32,845 | 975 | 0 |
| The Burrow | 32,827 | 993 | 0 |
| Fred | 32,913 | 907 | 0 |
| Bill | 32,764 | 1,056 | 0 |
| **Executions across five hosts** | **165,096** | **4,004** | **0** |

### Did any tests skip everywhere?

An AArch64 test that inspects glibc's floating-point environment has a
good reason to skip on Windows. To find the less obvious skips, line up
the parameterized IDs from the [five native diagnostic runs](AI%20Files/vectorization-audit/path-coverage/review/native-test-summary.csv).
Their pass and skip counts match the release runs on each host.

* **32,764** passed on all five machines.
* **1,045** passed on at least one and fewer than five.
* **11** skipped on all five. Two Windows square-root tests and a Windows
  ARM64 Boolean count test ran in the [common builds](AI%20Files/vectorization-audit/path-coverage/review/common-test-summary.csv).

That leaves **eight**. Six requested Boolean subtraction or bitwise
operations on doubles. Two requested a distinct column-major layout for
a one-dimensional vector. We ran [separate checks](AI%20Files/tools/path_skips.py)
on all five machines. NumPy and nvarray both rejected the unsupported
operations. Transposing the two vectors gave the original shapes, strides
and values. The ordinary one-dimensional tests ran. The eight original
cases remain recorded as skips.

### The checks outside that total

These counts have different units. Many probes reuse a fixture to answer
a second question. Adding them to the pytest count would double-count work.

| Check | Scale | What it can catch |
|---|---:|---|
| [Public API inventory](AI%20Files/PUBLIC_API_COVERAGE.md) | 1,802 entries and argument rows | A missing method, a changed signature or a stale test reference |
| [NumPy comparison](AI%20Files/NUMPY_CONTRACT_AUDIT.md) | 308,215 paired calls per release | Differences in values, layout, writes, sharing, or which arguments are accepted |
| [Guarded destinations](AI%20Files/numpy-contract/out.csv) | 3,312 calls per release | A write that missed its slot, changed a neighboring byte or returned a different array |
| [Ties between signed zeros](AI%20Files/NUMPY_CONTRACT_AUDIT.md#a-tied-zero-can-change-sign-on-the-same-machine) | 1,960 cases per environment | A change in the sign of a minimum or maximum that passes ordinary equality checks |
| [Call forms](AI%20Files/tools/path_forms.py) | 2,104 cases per diagnostic configuration | Differences between omitted, positional and keyword arguments |
| [Argument omission](AI%20Files/tools/path_effects.py) | 1,942 trials covering 773 optional argument pairs | A function that accepts a keyword and silently ignores it |
| [Length and stride boundaries](AI%20Files/tools/path_boundaries.py) | 10,173 probes per configuration | An empty input, a short vector, a scalar remainder or a reversed view that takes the wrong path |
| [Seeded differential tests](benchmarks/vectorization_audit.py) | 512 cases per host | Disagreement with NumPy on generated inputs that can be replayed with the same seed |
| [Conversion probes](AI%20Files/tools/path_cast.py) | 228 cases per host | Wrong bytes or warnings for representable conversions |
| [Quiet NaN probes](AI%20Files/tools/path_payload.py) | 2,268 cases per host | Wrong operand bits, output identity or overwritten padding |
| [Dispatch probes](AI%20Files/tools/path_dispatch.py) | 268 cases per configuration | Whether input layout, overlap or scalar form changes the selected path |
| [Worker probes](AI%20Files/tools/path_packed.py) | 44 packed jobs and 36 [predicate trials](AI%20Files/tools/path_workers.py) per native host | Work that starts in parallel and quietly repeats on the caller |
| [Fallback probes](AI%20Files/tools/path_fallbacks.py) | 2,165 cases per configuration | A type check that bypasses a generic loop, a missing vector block or a copy that should have been avoided |
| [Storage probes](AI%20Files/tools/path_storage.py) | 536 cases per configuration | A writable export of a read-only array, a missed stride check or a destructive overlapping copy |
| [Randomized layout checks](AI%20Files/vectorization-audit/path-coverage/next-controls/layout/check_edges.py) | 20,800 cases per native release | Wrong result strides, a write outside a supplied output, changed truth bytes or a false assumption that a divisor repeats |
| [Full timing chart](benchmarks/full_benchmark.py) | 5,045 rows, 5,042 paired with NumPy | A regression in one operation, size or layout |
| [Additional sweeps](AI%20Files/tools/path_replay.py) | 5,604 fixtures per configuration | Abrupt changes with width, shape, broadcasting or output layout |

The argument check is a small experiment in testing the tests. Run a case
normally. Then intercept the call and drop one explicit option. If the
assertion still passes, the fixture may have made the default and the
requested behavior indistinguishable. For example, a one-dimensional
array can satisfy both C and Fortran memory order. Use a nonsquare matrix
and check strides. Another useful test is a request that must be rejected
with the option present and succeeds when it disappears.

The first pass left **245 of 773** callable and optional-argument pairs
without a distinguishing check. We now have at least one for each pair.
Individual trials can still survive. On Fluffy, 470 did. A discriminating
test for one option says little about its interaction with every other
option. All 1,802 public entries and argument rows now have a reviewed
link to evidence. A separate ledger tracks guards and loops that those
calls never reached or exercised in only one direction.

### Four ways to fool a green test suite

**1. Right answer, expensive route.** In the opening example, asking for
`float` sent a common input through Python arithmetic for every element.
The [repair](nvarray/_creation.pxi) uses typed fills. For this particular
unit-step range, it copies the first 576 doubles from a table generated
at compile time. Other lengths and steps have their own paths.

| Fluffy, 576 elements | NumPy | nvarray | NumPy time / nvarray time |
|---|---:|---:|---:|
| Integer stop, before | 471 ns | 141 ns | 3.33× |
| Explicit float, before | 495 ns | 16,481 ns | 0.030× |
| Explicit float, after | 520 ns | 179 ns | 2.90× |

The repaired float call ran **92× as fast as the original nvarray
implementation**. Against NumPy the repaired call was 2.90×
as fast. The [before](AI%20Files/vectorization-audit/path-coverage/fluffy-before.csv)
and [after](AI%20Files/vectorization-audit/path-coverage/fluffy-after.csv)
CSVs keep the two comparisons straight.

The [diagnostic run](AI%20Files/vectorization-audit/path-coverage/fluffy-native/range-work.json)
records one 4,608-byte allocation, 576 copied elements and zero Python
element operations. A deliberately forced slow path returns the same
values and counts 576 Python elements. That last check proves the counter
can detect a recurrence.

We also instrumented the [generated C++](AI%20Files/tools/path_loop_calls.py)
on Fluffy. The scanner identified 715 helper expressions at 362 source
locations in loops. Passing test bodies reached 588 of those expressions.
The [single-call probes](AI%20Files/tools/path_loop_probe.py) measured 46
fixtures at 8, 576 and 4,097 elements. With 576 values, `fromiter`
asked its Python iterator for the next item 577 times, including the
final end-of-iteration check. The three ordinary `arange` variants hit
none of the monitored helpers. A macro that reads a tuple field and a
call that constructs a Python object each count as one expression here.
Their costs can differ dramatically.

**2. Right operation, wrong loop.** For floating-point division we test
the public call and the underlying contiguous kernel separately. At 17
elements the direct native probe reports 16 processed in full blocks and
one in the scalar tail. Those are elements processed, independent of the
hardware register width. Test 7, 8, 9, 15, 16 and 17 and you exercise
rather different combinations of setup, body and tail.

A [source marker](AI%20Files/tools/path_trace.py) can show that a branch
was entered. Work counters say how much the selected loop completed.
Compiler coverage shows which emitted code ran. To establish a particular
SIMD instruction, inspect the compiled function and connect it to that
call. A function hit alone leaves all three questions about dispatch,
amount of work and instructions unresolved.

**3. Right kind of number, wrong bits.** Two quiet NaNs can carry different
payloads. A check that both answers are NaN misses a swapped operand. Our
existing packed-arithmetic fixture also included a *signaling* NaN. That
forced a fallback and bypassed the very fast path under investigation.

The [new test](tests/test_vectorization_audit.py) views two distinct
64-bit patterns as doubles, runs addition and multiplication in both
operand orders, then reads the results back as unsigned integers.
It checks allocated and supplied outputs at 11 sizes with and without a
singleton operand. That produces 44 pytest cases with several assertions
inside each. The wider five-machine probe found **26 failures in 11,340
release cases** before the repair and zero afterward.

NumPy is our default reference when the intended behavior is unclear.
In this experiment even NumPy's choice of payload varied by build and
lane. The nvarray rule for this pair is to preserve the left quiet NaN.
The reference is the original input bits. The [engineering notes](AI%20Files/DEVELOPMENT_ISSUES.md#paired-quiet-nans-in-short-singleton-and-packed-arithmetic-december-22)
include a broader proposed fix that made a Windows benchmark slower and
the measurements that led us to narrow it.

**4. The caller repeated the workers’ calculation.** On both
x86-64 machines, `floor` and `sqrt` dispatched large transposed arrays to
worker threads. Every chart fixture ended on a full vector block.
Changing the shape from 128 × 256 to 99 × 331 adds just one element.
On Bill, `floor` went from 5.28 to 24.06 µs and `sqrt` from 6.53 to
32.50 µs. The last worker returned a short count. The caller discarded
the parallel result and repeated the entire computation serially.

A correct array and a positive hit count in the worker both missed this.
The [probe](AI%20Files/tools/path_packed.py) now checks completed chunks,
the dispatcher's return value and the serial fallback. Running in a
fresh interpreter keeps earlier work on the thread pool from changing
the decision. The fix covers the
remainder with one final vector ending at the chunk boundary. This is
safe here because the input and output are disjoint. On Bill the same
odd-size cases took 4.36 and 6.80 µs in the isolated trial.

The [regression tests](tests/test_packed_tails.py) vary the last block,
the output arrangement and the last value. A signaling NaN in that last
lane can require a fallback. Ordinary finite data should complete in
the workers. Both the answer and floating-point flags matter.

## What happens when the measuring tool changes the program?

On Linux, run gcov on a diagnostic copy. On the Mac, collect Clang's
coverage mapping and merge the raw profiles. On Windows we use MSVC's
compiler-generated profile counters and inspect the merged results with
`pgomgr`. A compiler may inline several helpers into one caller or emit
several instances of the same template. Counts from different toolchains
can therefore have different denominators.

We also found a bug in our own coverage tool. For each of 104 C++
source positions it assigned two counters to the same branch or loop
body. The instrumented program incremented the first one. Our report
looked up the second. Across ten builds, [432 combinations of position
and build](AI%20Files/vectorization-audit/path-coverage/next-controls/layout/before-counters.csv.gz)
had passing tests that the report missed. We fixed the generator,
made the reader reject duplicate counters and collected fresh traces.
The counter for evaluating a condition still has a separate job from
the one that counts how often the condition was true.

Windows supplied a useful control in the earlier profiling run. Fred's ordinary
common-kernel build passed 20,527 tests. With MSVC profile instrumentation
enabled, 22 tests failed on paired quiet NaNs with a singleton operand.
Bill's profiled common build failed the same 22 cases on x86-64.
With specialized kernels enabled, the two profiled builds each failed
74 tests. We preserved the failing test IDs and excluded those four
profiles from claims about correct execution. The paired-NaN selection
corrections and the floating-state test isolation passed all four
MSVC profiling suites in the latest collection. The
[current results](AI%20Files/PATH_COVERAGE_RESULTS.md) include those
profiles alongside the six Linux and Mac profiles.

George2 produced a Linux mystery. Both gcov builds reported
`FE_INEXACT` on just one side of a `floor` comparison. We cleared the
flags and tried three short experiments on the same machine.

| Action between clearing and reading the flags | Trials reporting inexact per build |
|---|---:|
| Floor a contiguous array | 0 of 100 |
| Floor its transpose | 0 of 100 |
| Ask CPython to collect generation zero with `gc.collect(0)` | 100 of 100 |

The release binary and both gcov binaries gave the same pattern.
Both diagnostic suites passed when we collected garbage before the
affected tests and paused cyclic collection during them. The
[experiment](AI%20Files/vectorization-audit/path-coverage/next-controls/george2-flagprobe.py)
shows that Python activity alone can set the flag. We did not capture
the exact event during the original failure.

There are separate checks for memory safety and packaging. On Fluffy,
AddressSanitizer and a separate UndefinedBehaviorSanitizer build each
passed 33,747 tests with 73 skips. Leak detection was disabled in the
ASan run. The UBSan run excluded floating-to-integer overflow, which
remains unchecked by project choice. A locally built wheel installed
outside the source tree passed 8,717 tests with 30 skips in three
modules covering arrays, vectorization and `arange`. That last run
checks the package a user would import.

## Does any of this speed up a real program?

The ratio in our charts is **NumPy time divided by nvarray time**.
Higher is better for nvarray. We compare medians for each backend on the
same machine, keep the fixtures fixed and rerun close results. The usual
target is 1.2×, rising to 2× for output reuse. The
[target checker](AI%20Files/tools/benchmark_targets.py) applies exceptions
and groups results below 2× for investigation. An entire group of slow
column-major operations can point to one shared iterator.

Each native chart has 5,042 paired comparisons and three unpaired
settings rows. We keep the individual measurements so we can compare
unchanged cases separately when the set of fixtures grows.

| Native benchmark chart | Met target | Below target |
|---|---:|---:|
| [Fluffy](benchmarks/CURRENT_BENCHMARK_aarch64_linux_fluffy.md) | 3,945 | 1,097 |
| [George2](benchmarks/CURRENT_BENCHMARK_x86_64_linux_george2.md) | 4,032 | 1,010 |
| [The Burrow](benchmarks/CURRENT_BENCHMARK_arm64_darwin_imac.local.md) | 3,973 | 1,069 |
| [Fluffy, Windows](benchmarks/CURRENT_BENCHMARK_arm64_windows_fluffy.md) | 3,985 | 1,057 |
| [Bill](benchmarks/CURRENT_BENCHMARK_amd64_windows_bill.md) | 3,966 | 1,076 |

A result 10% faster than NumPy still misses a 1.2× target. These columns
measure engineering goals. The pass and fail columns above measure behavior.

### When two correct answers take different amounts of work

Suppose you have two column-major arrays, each shaped `(4097, 3, 5)`.
Stacking them on axis zero makes an array shaped `(2, 4097, 3, 5)`.
NumPy can put the two blocks next to each other. An earlier version
of nvarray rearranged both blocks into row-major order. A test that
compared every value passed. A test that also compared the byte strides
exposed the difference.

On Fluffy, that earlier version took 37.98 µs against NumPy's 24.61 µs
for float64. When both libraries allocated a new row-major destination
inside the timer, the times were 36.63 µs and 95.92 µs respectively.
We kept the default benchmark and changed how nvarray chooses the order
of a new result. The [separate control](AI%20Files/vectorization-audit/path-coverage/next-controls/layout/stack_order.py)
also measures writing to a destination the caller already owns.
Once both default calls returned the same strides, Fluffy took 25.26 µs
with NumPy and 23.35 µs with nvarray. Reusing an existing row-major
destination took 95.64 µs and 37.54 µs, respectively. The destination
changes what has to move through memory.

We kept the old binary long enough to test the test itself. All 7,901
selected tests passed on it. Running those same tests with a second
[comparison](AI%20Files/NUMPY_CONTRACT_AUDIT.md) caught 1,998 stride
differences across two public spellings of `stack` and eight more in
`cross`, which calls `stack`. All 2,006 disappeared on the next build.
Replaying both libraries' benchmark calls still found 120 rows per host
with different strides on axes that contain multiple elements. Consult
the [flagged comparisons](AI%20Files/numpy-contract/flagged-timings.csv)
before attributing a speed ratio to a faster inner loop.

An independent scalar check also earns its keep. On all five machines
we filled 32 Boolean elements with true and asked NumPy 2.5.5 to report
which of 16 zeros were NaNs, writing to every other element. Fourteen
of those 16 slots still read true. nvarray cleared all 16. The
[small reproducer](AI%20Files/NUMPY_CONTRACT_AUDIT.md#reproducing-the-numpy-predicate-problem)
runs with NumPy alone.

### Real applications

On Fluffy, the Weave signed-distance-field example generated the same
mesh vertices in **17.881 s with NumPy and 5.210 s with nvarray**, a
3.43× speedup. In a separate experiment we kept SciPy in control and
changed only the mean callback.

| Complete SciPy call on the same input suite | Cases | NumPy callback | nvarray callback | Ratio |
|---|---:|---:|---:|---:|
| `ndimage.generic_filter` | 90 | 275.32 ms | 61.14 ms | 4.50× |
| `ndimage.vectorized_filter` | 120 | 8.88 ms | 11.25 ms | 0.79× |

The generic filter calls Python once per output point. The vectorized
filter batches windows. The **fastest total time here is the vectorized
filter with NumPy**. Another 60 vectorized cases required five or six
dimensions in the callback, beyond nvarray's limit. The
[filter driver](AI%20Files/tools/path_scipy_filter.py) includes the SciPy
call and the callback in the clock and checks results outside it.
The [SciPy measurements](AI%20Files/benchmarks/SCIPY_2026-12-22_fluffy.md)
also show what happened when we replaced just one NumPy operation inside
a distance calculation, a morphological filter or a sparse matrix lookup.

## Working with an AI coding agent

The maintainer decides the scope, intentional differences from NumPy
and acceptable tradeoffs. The coding agent can inspect generated C++,
write tests, dispatch builds over SSH, compare thousands of CSV rows and
bring a suspicious group back for review. One question from the maintainer
changed the direction of the audit. How could three rounds of checking
have missed an ordinary `arange` call?

The uncomfortable answer was that the checklist, the fixture and the
benchmark could all repeat the same assumption. We now derive the
required cases separately, record the arguments actually seen, and
challenge the tests with deliberate faults. Examples include changing a
dtype, corrupting a tail, shifting an overlapping write and allocating an
unwanted temporary. A useful test passes on a clean control and fails
for the expected reason when the fault is active.

The [handoff](AI%20Files/HANDOFF.md), [development notes](AI%20Files/DEVELOPMENT_ISSUES.md)
and [audit plan](AI%20Files/PATH_COVERAGE_PLAN.md) keep the evidence
available across sessions. The next person can start with the failing
case, the source and the measurements that informed the decision.

## Try it on Linux

From a clean checkout with a C++17 compiler, Python development headers
and a supported CPython interpreter (3.12 or newer), build locally.
The Makefile accepts an explicit interpreter so every step uses the
same environment.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install 'setuptools>=75' 'Cython>=3.1' \
    pytest pytest-benchmark numpy 'manifold3d==3.5.5'
make PYTHON=.venv/bin/python -j4 build
.venv/bin/python -c 'import nvarray as nv; print(nv._core.__file__)'
```

For a short demonstration, run the two regression families and then
try the shared-buffer example above.

```sh
.venv/bin/python -m pytest -q tests/test_arange.py tests/test_vectorization_audit.py \
    -k 'arange or quiet_nan_operand_priority'
```

For a longer session, run the checks in layers.

```sh
.venv/bin/python -m pytest -q
make PYTHON=.venv/bin/python test
make PYTHON=.venv/bin/python audit_tests
make PYTHON=.venv/bin/python audit_numpy
.venv/bin/python -m benchmarks.vectorization_audit --differential-only
.venv/bin/python -m benchmarks.full_benchmark --common --verify-common
.venv/bin/python -m benchmarks.full_benchmark
.venv/bin/python 'AI Files/tools/benchmark_targets.py' --triage
make PYTHON=.venv/bin/python audit_coverage
```

The first command reproduces the functional collection. `make test`
runs it again with six additional checks for the argument-omission
experiment. The 157 cases in `audit_tests` test the audit machinery
itself, including whether a missing sample or a stale source hash gets
through the checks. `audit_numpy` replays the public operations against
the local NumPy installation and compares the results with earlier
observations. It writes its output under `build/numpy-contract`.
The full benchmark commands take longer and write reports. The last
command checks the saved five-host evidence. It
doesn't launch the other machines. It deliberately exits nonzero for
stale data or open coverage requirements. A green local run and an open
cross-platform audit can both be accurate.

For distribution, the [wheel workflow](.github/workflows/wheels.yml)
and [cibuildwheel configuration](pyproject.toml) target CPython 3.12 through
3.15 on five OS and CPU combinations. The installed-wheel checks are a
separate, smaller collection.

### Are the loops still vectors?

**If the compiler silently replaced your fastest loop with a correct
scalar fallback tomorrow, which test would tell you?** These two would.
Both compile the C++ kernels by themselves, with whatever compiler built
your Python, and take about a minute.

```sh
.venv/bin/python -m pytest -q tests/test_vectorized_loops.py tests/test_vector_speed.py
```

`test_vectorized_loops` asks the compiler which loops it made vectors of
and compares the list with the one in `tests/vectorized_loops/`.
`test_vector_speed` builds the kernels with vectors and without, times both,
and compares the gain with the one in `tests/vector_speed/`. A miss counts
only if a second timing agrees. Run it on a quiet machine.

There is a record for each compiler and CPU. A compiler without one is
skipped. After changing a loop on purpose, read the report and write
new records with `--update`.

```sh
.venv/bin/python tests/test_vectorized_loops.py --update
.venv/bin/python tests/test_vector_speed.py --update
```

The worker threads mentioned above are in `nvarray/_kernels/threads.cpp`.
They are off. They make single large calls faster, but the small calls in
between slower, and a mesh calculation took up to a third longer with them.
Build with `-DNVARRAY_LEAST_PROCESSORS=1` in CXXFLAGS to test them. They then
take parts of packed runs of 32,768 elements or more, and run the same shared
loop as the caller.

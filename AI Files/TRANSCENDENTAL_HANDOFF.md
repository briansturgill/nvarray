# Intel and macOS transcendental qualification

[prompt](../prompt) is the short handoff for a Codex session on the target
machine. Check out `integration/shared-transcendentals` for the candidate.
The branch includes the ARM64-tested source and the full benchmark suite.
The [validation directory](transcendental_validation/README.md) holds the
reference inputs, runners, and ARM64 reports. A checkout of the branch
contains the qualification files.

## Portable common checklist

- [x] Build the common implementation with CORE-MATH and run the functional and reference suites on Linux ARM64, macOS ARM64, Windows ARM64, Linux x86-64, and Windows x86-64.
- [x] Apply the 1.2× NumPy math target on all platforms, including Windows x86-64.
- [x] Improve portable wide-range logarithms and reach all 32 common logarithm targets on the three ARM64 environments tested.
- [x] Improve the shared `exp` and `expm1` loops on compilers without fast FMA.
- [x] Rescore the Windows charts and repeat borderline exponential cases on unchanged builds.
- [x] Run both full benchmark modes and the functional and reference suites for the exponential change on Linux x86-64, Windows x86-64, and Linux ARM64.
- [x] Measure the shared correction for six more functions on Bill-WSL, George2, and Linux ARM64. George2 stayed at 92 of 138 common math targets.
- [x] Recover the George2 48 × 64 `arctan` regression and verify the shared correction on both x86-64 compilers.
- [x] Reduce the x86-64 cost of `power` on ordinary floating-point arrays and verify the wide-range accuracy.
- [x] Recover the George2 common `log2` regression. All eight cases meet 1.2× NumPy in the full portable run.
- [x] Recheck common trig after the portable math changes. All 26 sin, cos, and tan cases meet target on George2 and Bill-WSL.
- [x] Qualify the updated shared loops on Linux x86-64 with GCC and Clang, Linux ARM64, Windows x86-64, and Fred on Windows ARM64. Both benchmark modes and both correctness suites completed on each environment.
- [x] Reach all 138 common math targets in the Linux ARM64 full run and unchanged-build repeats.
- [x] Finish the comparison with clean `main` and publish the full Markdown charts and individual remaining misses for all five reachable environments.
- [ ] Close the remaining `power` throughput misses. Check scalar exponents and float64 array pairs separately.
- [ ] Close the remaining common exponential, logarithm, and inverse-trig gaps on x86-64.
- [ ] Verify the current candidate on macOS ARM64. SSH to `theburrow` returned `No route to host` on December 15.

### Running the next batch

Use George2 with GCC and Bill-WSL with Clang for the x86-64 comparisons.
Keep the same benchmark fixtures, NumPy version, and compiler flags within
each baseline and candidate pair. Screen related changes together with the
relevant public fixtures and CORE-MATH checks. Batch the changes that survive
that screening into the full functional and benchmark runs.

Report the full result for all 138 math cases, the runtime changes for the
affected fixtures, and the remaining threshold misses. Keep the Markdown
scorecard under `build/portable-benchmark-reports/` current. Use repeated
same-build timings to distinguish regressions from noise, and carry any
confirmed regression into the next batch. If one host is unavailable,
continue with the hosts that can still answer the current question.

## Hardware and baseline

| Target | Build with | Benchmark target for transcendental cases |
| --- | --- | --- |
| Windows on Intel x86-64 | Native x64 CPython and the x64 Visual Studio Developer shell with the Windows SDK. The candidate uses MSVC for the extension and Zig 0.17.1 for the C objects. | 1.2× NumPy |
| Linux on Intel x86-64 | Native x86-64 CPython and GCC or Clang | 1.2× NumPy |
| macOS on Apple Silicon | Native arm64 CPython and Apple Clang with an installed macOS SDK | 1.2× NumPy |
| macOS on Intel | Native x86-64 CPython and Apple Clang with an installed macOS SDK | 1.2× NumPy |

Measure throughput on the physical target. Record the CPU model and
instruction-set support, OS version, compiler and SDK, Python, NumPy, and
benchmark source revision. On macOS record the Xcode or Command Line Tools
version and deployment target. Confirm that the interpreter and extension
match the hardware architecture. The Windows x86-64 emulation results in the
development notes are scalar C correctness checks.

Run the baseline in a separate checkout of the preceding implementation
before installing the candidate. The source baseline for the ARM64 comparison
is `e832edc`. Record the actual revision if your baseline differs. Use separate
environments for the two checkouts with matching dependency versions. The
ARM64 runs used NumPy 2.5.5.
Pin that version with `python -m pip install 'numpy==2.5.5'` where available.
Otherwise pin the same available stable version in both environments and
record it in both reports. Set `PIP_ONLY_FINAL=numpy` for the install, using
`$env:PIP_ONLY_FINAL = 'numpy'` in PowerShell.

```sh
python -m pip install -e '.[test]'
python -c "import platform, sys, numpy; from nvarray import _core; print(platform.platform(), platform.machine(), sys.version, numpy.__version__, _core.__file__)"
python -m pytest -q -rs
python -m benchmarks.full_benchmark
```

Save the benchmark chart and `AI Files/BENCHMARK_TARGETS.md` before rerunning.
Repeat these commands from the root of the integration branch checkout with
its own environment. Confirm that `_core.__file__` is inside the checkout
being tested.
After an isolated run, publish the latest Markdown chart at its usual
`benchmarks/` path. Identify the source checkout in the chart if it
was measured from a different worktree.
The chart suffix comes from Python's reported machine and OS. Typical suffixes
are `amd64_windows`, `x86_64_linux`, `arm64_darwin`, and `x86_64_darwin`.

## Bit agreement and wide-range timings

From the root of the integration branch checkout, compile the rounding
helper with the native toolchain. It reads the platform's rounding constants
from `<fenv.h>`. Build outputs go under Git-ignored `build/`.

- Linux x86-64

  ```sh
  mkdir -p build/transcendental-validation
  cc -O2 -shared -fPIC 'AI Files/transcendental_validation/rounding.c' -lm -o build/transcendental-validation/rounding.so
  ```

- macOS

  ```sh
  mkdir -p build/transcendental-validation
  xcrun clang -O2 -dynamiclib 'AI Files/transcendental_validation/rounding.c' -o build/transcendental-validation/rounding.dylib
  ```

- Windows x86-64 Developer PowerShell

  ```powershell
  New-Item -ItemType Directory -Force build\transcendental-validation | Out-Null
  cl /nologo /O2 /fp:strict /LD /MD /Fobuild\transcendental-validation\rounding.obj 'AI Files\transcendental_validation\rounding.c' /link /OUT:build\transcendental-validation\rounding.dll /IMPLIB:build\transcendental-validation\rounding.lib
  ```

```sh
python 'AI Files/transcendental_validation/verify_reference.py'
python 'AI Files/transcendental_validation/measure_ranges.py' > wide-native.json
```

The checked-in reference tests cover the 16 floating-point functions through
the public API in all four rounding modes. They include out-of-place and
reused outputs, reversed and strided inputs, aliased outputs, and floating
`**`. Record result-bit mismatches on the ordinary and finite-domain reference
inputs with the operation, input, rounding mode, and layout. Evaluate zeros,
subnormals, infinities, NaNs, domain warnings, and relevant exception flags
against the same-machine baseline. Exceptional values can use the platform
fallback. For trig the verifier counts those differences separately.

Keep the full benchmark fixtures fixed. Run the range probe separately with
its 262,144-element reused-output fixtures. Inspect `exp` over −600 to 600 and
`power` with bases from `exp(-30)` to `exp(30)` and exponents from 0.04 to 2.
The full suite also includes the narrow 48 × 64 `exp` layouts. Repeat borderline
timings on the same unchanged build and use a median for each backend.

## Common build

Run `python -m benchmarks.full_benchmark --common` for the portable
benchmark. To keep a common checkout for the reference and wide-range
checks, use the staging helper below. Both entry points set
`NVARRAY_COMMON_KERNELS=1` for the C and C++ build. The flag disables
handwritten architecture kernels and system vector math dispatch while
leaving compiler auto-vectorization and the shared math backend enabled.
The existing qualification reports used the earlier common transcendental
profile, which retained other x86-64 kernels.

Install the build dependencies in the candidate environment before using the
helper. On Windows install the pinned Zig package there as well. Invoke the
same environment's Python after entering the new directory.

```sh
python -m pip install 'setuptools>=75' 'Cython>=3.1'
python 'AI Files/transcendental_validation/build_common.py' ../nvarray-transcendental-common
cd ../nvarray-transcendental-common
```

Compile the rounding helper in this checkout with the same platform command
as above, then run the checks.

```sh
python -m pytest -q -rs
python 'AI Files/transcendental_validation/verify_reference.py'
python -c "from benchmarks.full_benchmark import COMMON_REPORT, run_benchmark; run_benchmark(COMMON_REPORT, common=True)"
python 'AI Files/transcendental_validation/measure_ranges.py' > wide-common.json
```

On Windows run `python -m pip install 'ziglang==0.17.1'` before building.
The C objects retain their strict rounding and contraction settings.
Use a fresh checkout or pass `--force` to `setup.py build_ext --inplace`
if switching build modes in place. Keep the native and common build logs.
If a build is blocked, record the command and specific error.

## Findings to return

- Report baseline, native, and common transcendental results with the machine
  and build details. Record ordinary bit agreement, edge behavior, full suite
  results, and focused wide-range timings.
- Keep the shared backend as the preferred implementation. Work through the
  selection order in [AGENTS.md](../AGENTS.md) and use the targets in
  [benchmark_targets.py](tools/benchmark_targets.py). Use the empty allocation allowance at all sizes. Report performance misses explicitly.
- Use Windows system math, Linux libmvec, and macOS Accelerate vForce as
  same-machine baseline comparisons. Any faster candidate path should retain
  the reference result bits and relevant floating-point behavior.
- Record verified changes and remaining blockers in
  [DEVELOPMENT_ISSUES.md](DEVELOPMENT_ISSUES.md). The [ARM64 results](transcendental_validation/reports/summary.txt)
  provide case-by-case context for interpreting the new timings.

To summarize repeated charts with the existing target checker, pass the
saved reports from the unchanged build.

```sh
python 'AI Files/tools/benchmark_targets.py' --reports native-1.md native-2.md native-3.md --output native-targets.md
```

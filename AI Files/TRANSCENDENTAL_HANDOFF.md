# Intel and macOS transcendental qualification

[prompt](../prompt) is the short handoff for a Codex session on the target
machine. Check out `integration/shared-transcendentals` for the candidate.
The branch includes the ARM64-tested source and the full benchmark suite.
The [validation directory](transcendental_validation/README.md) holds the
reference inputs, runners, and ARM64 reports. A checkout of the branch
contains the qualification files.

## Hardware and baseline

| Target | Build with | Benchmark target for transcendental cases |
| --- | --- | --- |
| Windows on Intel x86-64 | Native x64 CPython and the x64 Visual Studio Developer shell with the Windows SDK. The candidate uses MSVC for the extension and Zig 0.17.1 for the C objects. | 1.25× NumPy for operations covered by the target checker |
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

## Common transcendental build

The repository's `--common` command currently supports Linux ARM64 and
Windows ARM64. The checked-in helper stages a fresh copy, turns off the candidate's
handwritten ARM math path and the host vForce or libmvec dispatch, then builds
the extension in place. Other x86-64 kernels and compiler auto-vectorization
remain enabled, so label the result **common transcendental profile**.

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

On Windows run `python -m pip install 'ziglang==0.17.1'` before building this
profile. The helper passes the common flag to MSVC and the candidate's C
compiler. On Linux and macOS it preserves the usual Python compiler flags,
undefines the handwritten NEON selector, and uses the candidate's strict
rounding and contraction settings for the C objects. Keep the native and
common build logs. If a common build is blocked, report the build command
and specific error alongside the native measurements.

## Findings to return

- Report baseline, native, and common transcendental results with the machine
  and build details. Record ordinary bit agreement, edge behavior, full suite
  results, and focused wide-range timings.
- Keep the shared backend as the preferred implementation. Work through the
  selection order in [AGENTS.md](../AGENTS.md) and use the targets in
  [benchmark_targets.py](tools/benchmark_targets.py). Include non-small empty
  allocation at 1.2×. Report performance misses explicitly.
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

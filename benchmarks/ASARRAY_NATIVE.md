# Native `asarray` across five platforms

This report records the earlier five-platform run. The subsequent Fluffy WSL
audit removed the remaining internal Python list-export calls. See the
[fault report](../AI%20Files/DEVELOPMENT_ISSUES.md#fault-report-for-internal-python-list-export-calls)
and [later native report](CURRENT_BENCHMARK_aarch64_linux.md).

These timings use exact NumPy inputs with 4,096 contiguous values. Each cell
shows the original and current `nvarray` times in microseconds, followed by the
current NumPy speed ratio. The focused run covered 170 input and operation pairs
on each platform, including ranks one through four and reversed, Fortran-order,
and stepped views.

| Platform | Float32 → float64 | Int32 → int64 | Float64 → Boolean | Float64 → int64 |
| --- | ---: | ---: | ---: | ---: |
| George2 · Intel Linux | 126.17 → 1.25 (1.29×) | 120.00 → 1.22 (1.24×) | 201.00 → 1.12 (1.35×) | 5.82 → 4.36 (0.58×) |
| Bill · Intel Windows | 122.71 → 1.83 (1.58×) | 106.18 → 1.28 (1.79×) | 186.26 → 1.17 (3.28×) | 5.68 → 4.55 (0.83×) |
| Fred · ARM64 Windows | 98.32 → 0.95 (1.08×) | 85.24 → 0.79 (1.16×) | 150.52 → 1.15 (1.85×) | 3.42 → 3.41 (0.58×) |
| Theburrow · ARM64 macOS | 99.30 → 0.74 (1.23×) | 89.67 → 0.74 (1.24×) | 140.26 → 0.67 (2.59×) | 2.56 → 1.86 (1.05×) |
| Fluffy · ARM64 Linux | 117.34 → 0.70 (1.24×) | 94.96 → 0.70 (1.19×) | 176.26 → 0.80 (1.11×) | 2.78 → 1.43 (0.79×) |

## Identity and verification

| Platform | Identity ns, NumPy / nvarray | Functional tests passed | Source revision | Native report |
| --- | ---: | ---: | --- | --- |
| George2 · Intel Linux | 45.7 / 49.5 | 10,870 | `02fe354` | [Markdown](CURRENT_BENCHMARK_x86_64_linux.md) |
| Bill · Intel Windows | 55.6 / 55.9 | 10,831 | `02fe354` | [Markdown](CURRENT_BENCHMARK_amd64_windows.md) |
| Fred · ARM64 Windows | 42.8 / 47.2 | 10,980 | `02fe354` | [Markdown](BENCHMARK_arm64_windows_no_output_reuse.md) |
| Theburrow · ARM64 macOS | 37.2 / 39.2 | 10,855 | `4c02980` | [Markdown](CURRENT_BENCHMARK_arm64_darwin.md) |
| Fluffy · ARM64 Linux | 37.1 / 39.8 | 11,760 | `4c02980` | [Markdown](CURRENT_BENCHMARK_aarch64_linux.md) |

Matching `nvarray` inputs return the existing object. This path has no data loop.
Compatible NumPy arrays can share a buffer. Supported typed imports copy or
cast the data in compiled code without materializing Python lists. The six
profiled identity, sharing and conversion cases produced zero Python frames
on each platform. Object arrays, Python-defined conversion hooks, uncommon
buffer formats and exceptional casts use the compatibility path.

The five builds matched 11,025 differential observations per platform.
Fluffy also matched 872 rounding-mode, result-bit, warning, exception-status
and error observations, including byte-swapped signaling NaNs.

Compiler assembly showed packed float and integer widening on GCC and Apple
Clang. MSVC emitted packed float widening on Intel and packed integer widening
on ARM64. The packed float64-to-Boolean comparison is used on Intel and the
packed float32 widening is used on MSVC ARM64. Existing packed truncation
helpers handle suitable float64-to-int64 inputs.

Fred’s timed full report excludes calls with caller-provided `out=` buffers.

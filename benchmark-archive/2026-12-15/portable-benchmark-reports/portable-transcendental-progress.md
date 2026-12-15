# Portable transcendental progress

Measured December 15, 2026 on `integration/shared-transcendentals`. The preceding build includes the distinct-input inverse loops and the narrow `log1p` update. Each full benchmark covers 1,997 cases, including 138 math cases with a target of 1.2× NumPy.

[Previous checkpoint and full charts](before-packed-atan2-scalar-power/portable-transcendental-progress.md).

- [x] Recover the George2 portable `log2` regression and improve wide `log1p` and `power`.
- [x] Improve common tangent on x86-64 and repeated-input trigonometric and unary arrays.
- [x] Speed up the distinct-input inverse functions and recover the Bill-WSL narrow `log1p` regression.
- [x] Improve array-pair `arctan2` and scalar-operand ARM64 `power`.
- [x] Pass the functional and reference suites in native and common builds on all five benchmark environments.
- [x] Finish both full benchmarks on all five environments.
- [x] Repeat the math fixtures and review the remaining misses.
- [x] Compare both build modes with clean `main`.

| Host and compiler | Common math | Native math | Common all | Native all |
| --- | ---: | ---: | ---: | ---: |
| George2, GCC 11.4 | 113 → 113 / 138 | 113 → 122 / 138 | 1803 → 1787 / 1997 | 1851 → 1859 / 1997 |
| Bill-WSL, Clang 21.1.8 | 108 → 103 / 138 | 108 → 111 / 138 | 1844 → 1838 / 1997 | 1887 → 1886 / 1997 |
| Linux ARM64, GCC 13.3 | 135 → 138 / 138 | 138 → 137 / 138 | 1920 → 1927 / 1997 | 1980 → 1978 / 1997 |
| Bill Windows x86-64, MSVC and Zig 0.17.1 | 114 → 110 / 138 | 119 → 119 / 138 | 1818 → 1819 / 1997 | 1906 → 1910 / 1997 |
| Fred Windows ARM64, MSVC and Zig 0.17.1 | 130 → 128 / 138 | 136 → 136 / 138 | 1804 → 1802 / 1997 | 1972 → 1976 / 1997 |

## Common results by function

| Function | George2 | Bill-WSL | Linux ARM64 | Bill Windows x86-64 | Fred Windows ARM64 |
| --- | ---: | ---: | ---: | ---: | ---: |
| `sin` | 10 → 10 / 10 | 10 → 10 / 10 | 10 → 10 / 10 | 9 → 7 / 10 | 10 → 10 / 10 |
| `cos` | 8 → 8 / 8 | 8 → 7 / 8 | 8 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `tan` | 8 → 8 / 8 | 8 → 8 / 8 | 7 → 8 / 8 | 6 → 6 / 8 | 7 → 6 / 8 |
| `log` | 4 → 4 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log2` | 8 → 8 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `log10` | 8 → 8 / 8 | 7 → 7 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log1p` | 5 → 4 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `exp` | 6 → 6 / 8 | 5 → 4 / 8 | 7 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `expm1` | 8 → 8 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 8 → 6 / 8 | 8 → 8 / 8 |
| `arcsin` | 5 → 5 / 8 | 5 → 6 / 8 | 8 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `arccos` | 6 → 6 / 8 | 7 → 7 / 8 | 8 → 8 / 8 | 7 → 7 / 8 | 8 → 6 / 8 |
| `arctan` | 4 → 4 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `arctan2` | 2 → 3 / 4 | 2 → 3 / 4 | 4 → 4 / 4 | 2 → 3 / 4 | 4 → 4 / 4 |
| `sinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 7 / 8 | 8 → 8 / 8 |
| `arcsinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `power` | 15 → 15 / 20 | 15 → 15 / 20 | 19 → 20 / 20 | 19 → 19 / 20 | 13 → 14 / 20 |

## Comparison with main

The clean `main` checkout was `e832edc`. Both sets use the current per-case targets.

| Host | Common math | Native math | Baseline |
| --- | ---: | ---: | --- |
| George2 | 55 → 113 / 138 | 115 → 122 / 138 | December 15 repeat · [common](before-packed-atan2-scalar-power/george2/main.common.md) · [native](before-packed-atan2-scalar-power/george2/main.native.md) |
| Bill-WSL | 56 → 103 / 138 | 48 → 111 / 138 | December 15 repeat · [common](before-packed-atan2-scalar-power/bill-wsl/main.common.md) · [native](before-packed-atan2-scalar-power/bill-wsl/main.native.md) |
| Linux ARM64 | 74 → 138 / 138 | 136 → 137 / 138 | Saved December 14 run · [common](before-packed-atan2-scalar-power/arm/main.common.md) · [native](before-packed-atan2-scalar-power/arm/main.native.md) |
| Bill Windows x86-64 | 68 → 110 / 138 | 94 → 119 / 138 | Saved December 14 run · [common](before-packed-atan2-scalar-power/bill-windows/main.common.md) · [native](before-packed-atan2-scalar-power/bill-windows/main.native.md) |
| Fred Windows ARM64 | 67 → 128 / 138 | 138 → 136 / 138 | December 15 repeat · [common](before-packed-atan2-scalar-power/fred-windows/main.common.md) · [native](before-packed-atan2-scalar-power/fred-windows/main.native.md) |

## Full Markdown charts

- George2. [Common](linux-x86-64-common.md) · [Common target misses](linux-x86-64-common-targets.md) · [Previous common](before-packed-atan2-scalar-power/george2/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](linux-x86-64-native.md) · [Native target misses](linux-x86-64-native-targets.md) · [Previous native](before-packed-atan2-scalar-power/george2/CURRENT_BENCHMARK_x86_64_linux.md)
- Bill-WSL. [Common](clang-21.1.8/bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Common target misses](clang-21.1.8/bill-wsl/COMMON_BENCHMARK_TARGETS.md) · [Previous common](before-packed-atan2-scalar-power/bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](clang-21.1.8/bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md) · [Native target misses](clang-21.1.8/bill-wsl/NATIVE_BENCHMARK_TARGETS.md) · [Previous native](before-packed-atan2-scalar-power/bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md)
- Linux ARM64. [Common](linux-arm64-common.md) · [Common target misses](linux-arm64-common-targets.md) · [Previous common](before-packed-atan2-scalar-power/arm/COMMMON_FULL_BENCHMARK_aarch64_linux.md) · [Native](linux-arm64-native.md) · [Native target misses](linux-arm64-native-targets.md) · [Previous native](before-packed-atan2-scalar-power/arm/CURRENT_BENCHMARK_aarch64_linux.md)
- Bill Windows x86-64. [Common](windows-x86-64-common.md) · [Common target misses](windows-x86-64-common-targets.md) · [Previous common](before-packed-atan2-scalar-power/bill-windows/COMMMON_FULL_BENCHMARK_amd64_windows.md) · [Native](windows-x86-64-native.md) · [Native target misses](windows-x86-64-native-targets.md) · [Previous native](before-packed-atan2-scalar-power/bill-windows/CURRENT_BENCHMARK_amd64_windows.md)
- Fred Windows ARM64. [Common](windows-arm64-common.md) · [Common target misses](windows-arm64-common-targets.md) · [Previous common](before-packed-atan2-scalar-power/fred-windows/COMMMON_FULL_BENCHMARK_arm64_windows.md) · [Native](windows-arm64-native.md) · [Native target misses](windows-arm64-native-targets.md) · [Previous native](before-packed-atan2-scalar-power/fred-windows/CURRENT_BENCHMARK_arm64_windows.md)

## Same-build math repeats

Two repeats of the unchanged build and benchmark fixtures. The ratios use each backend's median time.

| Host | Common math | Native math |
| --- | ---: | ---: |
| George2 | [109 / 138](math-repeats/george2/common-targets.md) | [112 / 138](math-repeats/george2/native-targets.md) |
| Bill-WSL | [104 / 138](math-repeats/bill-wsl/common-targets.md) | — |
| Linux ARM64 | [138 / 138](math-repeats/arm/common-targets.md) | — |
| Bill Windows x86-64 | [113 / 138](math-repeats/bill-windows/common-targets.md) | — |
| Fred Windows ARM64 | [128 / 138](math-repeats/fred-windows/common-targets.md) | [135 / 138](math-repeats/fred-windows/native-targets.md) |

## Slowest remaining common math cases

### George2

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| arcsin | 1,024 elements | 6.206 µs | 7.463 µs | 0.832× | 1.20× |
| Output reuse: arctan2 | 512 × 3, float64 | 22.809 µs | 26.759 µs | 0.852× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.455 µs | 10.531 µs | 0.898× | 1.20× |
| arctan | 1,024 elements | 6.250 µs | 6.697 µs | 0.933× | 1.20× |
| Output reuse: arctan | 512 × 3, float64 | 8.921 µs | 8.970 µs | 0.995× | 1.20× |
| Output reuse: arccos | 512 × 3, float64 | 9.610 µs | 9.563 µs | 1.005× | 1.20× |

### Bill-WSL

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: log2 | 512 × 3, float64 | 7.680 µs | 9.140 µs | 0.840× | 1.20× |
| log | 1,024 elements | 5.484 µs | 6.523 µs | 0.841× | 1.20× |
| Output reuse: log | 512 × 3, float64 | 7.370 µs | 8.555 µs | 0.861× | 1.20× |
| Output reuse: power | 512 × 3, float64 | 21.455 µs | 24.820 µs | 0.864× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.090 µs | 10.400 µs | 0.874× | 1.20× |
| Output reuse: arctan2 | 512 × 3, float64 | 20.870 µs | 23.815 µs | 0.876× | 1.20× |

### Linux ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |

### Bill Windows x86-64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: arctan | 512 × 3, float64 | 7.850 µs | 13.735 µs | 0.572× | 1.20× |
| Output reuse: log | 512 × 3, float64 | 7.670 µs | 11.635 µs | 0.659× | 1.20× |
| Output reuse: cos | 512 × 3, float64 | 4.550 µs | 6.530 µs | 0.697× | 1.20× |
| Output reuse: arccos | 512 × 3, float64 | 9.245 µs | 13.020 µs | 0.710× | 1.20× |
| Output reuse: expm1 | 512 × 3, float64 | 9.330 µs | 12.825 µs | 0.727× | 1.20× |
| Output reuse: sin | 512 × 3, float64 | 4.860 µs | 6.620 µs | 0.734× | 1.20× |

### Fred Windows ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.600 µs | 0.700 µs | 0.857× | 1.20× |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9.200 µs | 9.700 µs | 0.948× | 1.20× |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9.200 µs | 9.300 µs | 0.989× | 1.20× |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.500 µs | 0.500 µs | 1.000× | 1.20× |
| Output reuse: tan | 512 × 3, float64 | 4.580 µs | 4.470 µs | 1.025× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9.900 µs | 9.500 µs | 1.042× | 1.20× |

See the [development notes](../../AI%20Files/DEVELOPMENT_ISSUES.md#two-lane-atan2-and-scalar-power-in-common-builds) for the focused timings and correctness checks.

## Checks on the last batch

On Bill-WSL, the preceding common build met 97 of 138 targets in two unchanged-build repeats. The final common build met 104. The 1,024-element `arctan2` moved from 12.478 to 10.059 µs and from 1.181× to 1.527× NumPy. [Preceding repeat 1](math-repeats/bill-wsl/preceding-build/previous.common.math-repeat-2.md) · [Preceding repeat 2](math-repeats/bill-wsl/preceding-build/previous.common.math-repeat-3.md)

On Fred, the paired common measurements put reused-output `power` at 10.306 → 6.821 µs. The 8 × 12 contiguous `arccos` measured 0.365 → 0.362 µs and `tan` measured 0.408 → 0.409 µs.

The final macOS build and benchmark remain unverified. SSH to `theburrow` returned `No route to host`.

# Portable transcendental progress

Measured December 15, 2026 on `integration/shared-transcendentals`. The preceding build includes the tangent and repeated-input cache updates. Each full benchmark covers 1,997 cases, including 138 math cases with a target of 1.2× NumPy.

[Previous checkpoint and full charts](../before-packed-inverse-log1p/portable-transcendental-progress.md).

- [x] Recover the George2 portable `log2` regression and improve wide `log1p` and `power`.
- [x] Improve common tangent on x86-64 and repeated-input trigonometric and unary arrays.
- [x] Speed up the distinct-input inverse functions and recover the Bill-WSL narrow `log1p` regression.
- [x] Pass the functional and reference suites in native and common builds on all five benchmark environments.
- [x] Finish both full benchmarks on all five environments.
- [ ] Repeat borderline timings and finish the remaining-miss review.
- [ ] Finish the comparison with the clean `main` checkout.

| Host and compiler | Common math | Native math | Common all | Native all |
| --- | ---: | ---: | ---: | ---: |
| George2, GCC 11.4 | 112 → 113 / 138 | 110 → 113 / 138 | 1795 → 1803 / 1997 | 1837 → 1851 / 1997 |
| Bill-WSL, Clang 21.1.8 | 102 → 108 / 138 | 99 → 108 / 138 | 1838 → 1844 / 1997 | 1875 → 1887 / 1997 |
| Linux ARM64, GCC 13.3 | 134 → 135 / 138 | 137 → 138 / 138 | 1920 → 1920 / 1997 | 1982 → 1980 / 1997 |
| Bill Windows x86-64, MSVC and Zig 0.17.1 | 111 → 114 / 138 | 115 → 119 / 138 | 1816 → 1818 / 1997 | 1905 → 1906 / 1997 |
| Fred Windows ARM64, MSVC and Zig 0.17.1 | 127 → 130 / 138 | 132 → 136 / 138 | 1803 → 1804 / 1997 | 1972 → 1972 / 1997 |

## Common results by function

| Function | George2 | Bill-WSL | Linux ARM64 | Bill Windows x86-64 | Fred Windows ARM64 |
| --- | ---: | ---: | ---: | ---: | ---: |
| `sin` | 10 → 10 / 10 | 10 → 10 / 10 | 10 → 10 / 10 | 8 → 9 / 10 | 10 → 10 / 10 |
| `cos` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `tan` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 7 / 8 | 6 → 6 / 8 | 7 → 7 / 8 |
| `log` | 4 → 4 / 8 | 4 → 5 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log2` | 7 → 8 / 8 | 4 → 5 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `log10` | 8 → 8 / 8 | 8 → 7 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log1p` | 5 → 5 / 8 | 4 → 5 / 8 | 7 → 8 / 8 | 4 → 5 / 8 | 5 → 8 / 8 |
| `exp` | 6 → 6 / 8 | 4 → 5 / 8 | 8 → 7 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `expm1` | 8 → 8 / 8 | 4 → 5 / 8 | 8 → 8 / 8 | 7 → 8 / 8 | 8 → 8 / 8 |
| `arcsin` | 5 → 5 / 8 | 5 → 5 / 8 | 8 → 8 / 8 | 5 → 6 / 8 | 8 → 8 / 8 |
| `arccos` | 6 → 6 / 8 | 6 → 7 / 8 | 8 → 8 / 8 | 7 → 7 / 8 | 8 → 8 / 8 |
| `arctan` | 4 → 4 / 8 | 4 → 5 / 8 | 8 → 8 / 8 | 6 → 6 / 8 | 8 → 8 / 8 |
| `arctan2` | 2 → 2 / 4 | 2 → 2 / 4 | 4 → 4 / 4 | 2 → 2 / 4 | 4 → 4 / 4 |
| `sinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `arcsinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `power` | 15 → 15 / 20 | 15 → 15 / 20 | 17 → 19 / 20 | 20 → 19 / 20 | 13 → 13 / 20 |

## Comparison with main

The clean `main` checkout was `e832edc`. Both sets use the current per-case targets.

| Host | Common math | Native math | Baseline |
| --- | ---: | ---: | --- |
| George2 | 55 → 113 / 138 | 115 → 113 / 138 | December 15 repeat · [common](../before-packed-inverse-log1p/george2/main.common.md) · [native](../before-packed-inverse-log1p/george2/main.native.md) |
| Bill-WSL | 56 → 108 / 138 | 48 → 108 / 138 | December 15 repeat · [common](../before-packed-inverse-log1p/bill-wsl/main.common.md) · [native](../before-packed-inverse-log1p/bill-wsl/main.native.md) |
| Linux ARM64 | 74 → 135 / 138 | 136 → 138 / 138 | Saved December 14 run · [common](../before-packed-inverse-log1p/arm/main.common.md) · [native](../before-packed-inverse-log1p/arm/main.native.md) |
| Bill Windows x86-64 | 68 → 114 / 138 | 94 → 119 / 138 | Saved December 14 run · [common](../before-packed-inverse-log1p/bill-windows/main.common.md) · [native](../before-packed-inverse-log1p/bill-windows/main.native.md) |
| Fred Windows ARM64 | 67 → 130 / 138 | 138 → 136 / 138 | December 15 repeat · [common](../before-packed-inverse-log1p/fred-windows/main.common.md) · [native](../before-packed-inverse-log1p/fred-windows/main.native.md) |

## Full Markdown charts

- George2. [Common](george2/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Common target misses](george2/previous-common-targets.md) · [Previous common](../before-packed-inverse-log1p/george2/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](george2/CURRENT_BENCHMARK_x86_64_linux.md) · [Native target misses](george2/previous-native-targets.md) · [Previous native](../before-packed-inverse-log1p/george2/CURRENT_BENCHMARK_x86_64_linux.md)
- Bill-WSL. [Common](bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Common target misses](bill-wsl/previous-common-targets.md) · [Previous common](../before-packed-inverse-log1p/bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md) · [Native target misses](bill-wsl/previous-native-targets.md) · [Previous native](../before-packed-inverse-log1p/bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md)
- Linux ARM64. [Common](arm/COMMMON_FULL_BENCHMARK_aarch64_linux.md) · [Common target misses](arm/previous-common-targets.md) · [Previous common](../before-packed-inverse-log1p/arm/COMMMON_FULL_BENCHMARK_aarch64_linux.md) · [Native](arm/CURRENT_BENCHMARK_aarch64_linux.md) · [Native target misses](arm/previous-native-targets.md) · [Previous native](../before-packed-inverse-log1p/arm/CURRENT_BENCHMARK_aarch64_linux.md)
- Bill Windows x86-64. [Common](bill-windows/COMMMON_FULL_BENCHMARK_amd64_windows.md) · [Common target misses](bill-windows/previous-common-targets.md) · [Previous common](../before-packed-inverse-log1p/bill-windows/COMMMON_FULL_BENCHMARK_amd64_windows.md) · [Native](bill-windows/CURRENT_BENCHMARK_amd64_windows.md) · [Native target misses](bill-windows/previous-native-targets.md) · [Previous native](../before-packed-inverse-log1p/bill-windows/CURRENT_BENCHMARK_amd64_windows.md)
- Fred Windows ARM64. [Common](fred-windows/COMMMON_FULL_BENCHMARK_arm64_windows.md) · [Common target misses](fred-windows/previous-common-targets.md) · [Previous common](../before-packed-inverse-log1p/fred-windows/COMMMON_FULL_BENCHMARK_arm64_windows.md) · [Native](fred-windows/CURRENT_BENCHMARK_arm64_windows.md) · [Native target misses](fred-windows/previous-native-targets.md) · [Previous native](../before-packed-inverse-log1p/fred-windows/CURRENT_BENCHMARK_arm64_windows.md)

## Slowest remaining common math cases

### George2

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| arcsin | 1,024 elements | 6.213 µs | 7.505 µs | 0.828× | 1.20× |
| Output reuse: arctan2 | 512 × 3, float64 | 22.665 µs | 25.764 µs | 0.880× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.260 µs | 10.245 µs | 0.904× | 1.20× |
| arctan | 1,024 elements | 6.224 µs | 6.741 µs | 0.923× | 1.20× |
| Output reuse: arctan | 512 × 3, float64 | 8.944 µs | 8.979 µs | 0.996× | 1.20× |
| Output reuse: power | 512 × 3, float64 | 25.096 µs | 24.521 µs | 1.023× | 1.20× |

### Bill-WSL

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: log | 512 × 3, float64 | 7.615 µs | 8.730 µs | 0.872× | 1.20× |
| log | 1,024 elements | 5.484 µs | 6.264 µs | 0.875× | 1.20× |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 1.000 µs | 0.900× | 1.20× |
| log1p | 1,024 elements | 7.149 µs | 7.918 µs | 0.903× | 1.20× |
| Output reuse: power | 512 × 3, float64 | 21.590 µs | 23.880 µs | 0.904× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.315 µs | 10.130 µs | 0.920× | 1.20× |

### Linux ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: power | 512 × 3, float64 | 10.130 µs | 9.690 µs | 1.045× | 1.20× |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.800 µs | 1.125× | 1.20× |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 0.800 µs | 0.700 µs | 1.143× | 1.20× |

### Bill Windows x86-64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: cos | 512 × 3, float64 | 4.530 µs | 6.550 µs | 0.692× | 1.20× |
| Output reuse: sin | 512 × 3, float64 | 4.950 µs | 6.660 µs | 0.743× | 1.20× |
| Output reuse: tan | 512 × 3, float64 | 6.250 µs | 6.825 µs | 0.916× | 1.20× |
| Output reuse: arctan2 | 512 × 3, float64 | 19.365 µs | 20.860 µs | 0.928× | 1.20× |
| log | 1,024 elements | 5.887 µs | 6.257 µs | 0.941× | 1.20× |
| Output reuse: log10 | 512 × 3, float64 | 8.070 µs | 8.340 µs | 0.968× | 1.20× |

### Fred Windows ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9.200 µs | 9.700 µs | 0.948× | 1.20× |
| Output reuse: power | 512 × 3, float64 | 10.140 µs | 10.390 µs | 0.976× | 1.20× |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9.200 µs | 9.300 µs | 0.989× | 1.20× |
| Output reuse: tan | 512 × 3, float64 | 4.580 µs | 4.460 µs | 1.027× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9.900 µs | 9.500 µs | 1.042× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9.700 µs | 9.200 µs | 1.054× | 1.20× |

See the [development notes](../../../AI%20Files/DEVELOPMENT_ISSUES.md#distinct-inputs-in-the-common-inverse-trig-and-logarithm-loops) for the focused timings and correctness checks.

# Portable transcendental progress

Measured December 15, 2026 on `integration/shared-transcendentals`. The preceding build already includes the wide `log1p` and `power` updates. Each full benchmark covers 1,997 cases, including 138 math cases with a target of 1.2× NumPy.

- [x] Recover the George2 portable `log2` regression and improve wide `log1p` and `power`.
- [x] Improve common tangent on x86-64 and repeated-input trigonometric and unary arrays.
- [x] Pass the functional and reference suites in native and common builds on all five benchmark environments.
- [x] Finish both full benchmarks on all five environments.
- [ ] Repeat borderline timings and improve the remaining distinct-input x86-64 cases.
- [ ] Qualify the final candidate against `main`.

| Host and compiler | Common math | Native math | Common all | Native all |
| --- | ---: | ---: | ---: | ---: |
| George2, GCC 11.4 | 101 → 112 / 138 | 104 → 110 / 138 | 1790 → 1795 / 1997 | 1826 → 1837 / 1997 |
| Bill-WSL, Clang 21.1.8 | 95 → 102 / 138 | 94 → 99 / 138 | 1844 → 1838 / 1997 | 1872 → 1875 / 1997 |
| Linux ARM64, GCC 13.3 | 134 → 134 / 138 | 136 → 137 / 138 | 1920 → 1920 / 1997 | 1978 → 1982 / 1997 |
| Bill Windows x86-64, MSVC and Zig 0.17.1 | 93 → 111 / 138 | 103 → 115 / 138 | 1802 → 1816 / 1997 | 1894 → 1905 / 1997 |
| Fred Windows ARM64, MSVC and Zig 0.17.1 | 119 → 127 / 138 | 132 / 138 | 1796 → 1803 / 1997 | 1972 / 1997 |

## Common results by function

| Function | George2 | Bill-WSL | Linux ARM64 | Bill Windows x86-64 | Fred Windows ARM64 |
| --- | ---: | ---: | ---: | ---: | ---: |
| `sin` | 10 → 10 / 10 | 8 → 10 / 10 | 10 → 10 / 10 | 4 → 8 / 10 | 10 → 10 / 10 |
| `cos` | 8 → 8 / 8 | 5 → 8 / 8 | 8 → 8 / 8 | 3 → 6 / 8 | 8 → 8 / 8 |
| `tan` | 5 → 8 / 8 | 5 → 8 / 8 | 6 → 8 / 8 | 4 → 6 / 8 | 5 → 7 / 8 |
| `log` | 4 → 4 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log2` | 8 → 7 / 8 | 5 → 4 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `log10` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 5 → 5 / 8 | 8 → 8 / 8 |
| `log1p` | 4 → 5 / 8 | 5 → 4 / 8 | 8 → 7 / 8 | 5 → 4 / 8 | 5 → 5 / 8 |
| `exp` | 5 → 6 / 8 | 4 → 4 / 8 | 7 → 8 / 8 | 5 → 6 / 8 | 6 → 8 / 8 |
| `expm1` | 8 → 8 / 8 | 3 → 4 / 8 | 8 → 8 / 8 | 6 → 7 / 8 | 8 → 8 / 8 |
| `arcsin` | 2 → 5 / 8 | 3 → 5 / 8 | 8 → 8 / 8 | 3 → 5 / 8 | 7 → 8 / 8 |
| `arccos` | 4 → 6 / 8 | 5 → 6 / 8 | 8 → 8 / 8 | 5 → 7 / 8 | 5 → 8 / 8 |
| `arctan` | 2 → 4 / 8 | 3 → 4 / 8 | 8 → 8 / 8 | 4 → 6 / 8 | 8 → 8 / 8 |
| `arctan2` | 2 → 2 / 4 | 3 → 2 / 4 | 4 → 4 / 4 | 2 → 2 / 4 | 4 → 4 / 4 |
| `sinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 7 → 8 / 8 | 8 → 8 / 8 |
| `arcsinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `power` | 15 → 15 / 20 | 17 → 15 / 20 | 19 → 17 / 20 | 19 → 20 / 20 | 13 → 13 / 20 |

## Comparison with saved main reports

The saved December 14 `main` checkout was `e832edc`. Both sets use the current per-case targets.

| Host | Common math | Native math |
| --- | ---: | ---: |
| George2 | 54 → 112 / 138 | 115 → 110 / 138 |
| Linux ARM64 | 74 → 134 / 138 | 136 → 137 / 138 |
| Bill Windows x86-64 | 68 → 111 / 138 | 94 → 115 / 138 |

## Full Markdown charts

- George2. [Common](george2/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Common target misses](george2/previous-common-targets.md) · [Previous common](../before-portable-trig/george2/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](george2/CURRENT_BENCHMARK_x86_64_linux.md) · [Native target misses](george2/previous-native-targets.md) · [Previous native](../before-portable-trig/george2/CURRENT_BENCHMARK_x86_64_linux.md)
- Bill-WSL. [Common](bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Common target misses](bill-wsl/previous-common-targets.md) · [Previous common](../before-portable-trig/bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md) · [Native target misses](bill-wsl/previous-native-targets.md) · [Previous native](../before-portable-trig/bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md)
- Linux ARM64. [Common](arm/COMMMON_FULL_BENCHMARK_aarch64_linux.md) · [Common target misses](arm/previous-common-targets.md) · [Previous common](../before-portable-trig/arm/COMMMON_FULL_BENCHMARK_aarch64_linux.md) · [Native](arm/CURRENT_BENCHMARK_aarch64_linux.md) · [Native target misses](arm/previous-native-targets.md) · [Previous native](../before-portable-trig/arm/CURRENT_BENCHMARK_aarch64_linux.md)
- Bill Windows x86-64. [Common](bill-windows/COMMMON_FULL_BENCHMARK_amd64_windows.md) · [Common target misses](bill-windows/previous-common-targets.md) · [Previous common](../before-portable-trig/bill-windows/COMMMON_FULL_BENCHMARK_amd64_windows.md) · [Native](bill-windows/CURRENT_BENCHMARK_amd64_windows.md) · [Native target misses](bill-windows/previous-native-targets.md) · [Previous native](../before-portable-trig/bill-windows/CURRENT_BENCHMARK_amd64_windows.md)
- Fred Windows ARM64. [Common](fred-windows/COMMMON_FULL_BENCHMARK_arm64_windows.md) · [Common target misses](fred-windows/previous-common-targets.md) · [Previous common](../before-portable-trig/fred-windows/COMMMON_FULL_BENCHMARK_arm64_windows.md) · [Native](fred-windows/CURRENT_BENCHMARK_arm64_windows.md) · [Native target misses](fred-windows/previous-native-targets.md)

## Slowest remaining common math cases

### George2

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: arcsin | 512 × 3, float64 | 9.439 µs | 12.467 µs | 0.757× | 1.20× |
| arcsin | 1,024 elements | 6.231 µs | 8.165 µs | 0.763× | 1.20× |
| arctan | 1,024 elements | 6.215 µs | 7.938 µs | 0.783× | 1.20× |
| Output reuse: arctan | 512 × 3, float64 | 8.885 µs | 10.877 µs | 0.817× | 1.20× |
| Output reuse: arctan2 | 512 × 3, float64 | 22.666 µs | 25.807 µs | 0.878× | 1.20× |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.940 µs | 1.023 µs | 0.918× | 1.20× |

### Bill-WSL

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| log1p | 1,024 elements | 7.054 µs | 9.483 µs | 0.744× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.350 µs | 12.305 µs | 0.760× | 1.20× |
| Output reuse: log1p | 512 × 3, float64 | 10.435 µs | 13.410 µs | 0.778× | 1.20× |
| arcsin | 1,024 elements | 6.563 µs | 7.842 µs | 0.837× | 1.20× |
| Output reuse: log | 512 × 3, float64 | 7.490 µs | 8.760 µs | 0.855× | 1.20× |
| arctan | 1,024 elements | 6.524 µs | 7.621 µs | 0.856× | 1.20× |

### Linux ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: power | 512 × 3, float64 | 10.130 µs | 9.680 µs | 1.046× | 1.20× |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.900 µs | 0.800 µs | 1.125× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11.900 µs | 10.100 µs | 1.178× | 1.20× |
| power | 1,024 elements | 6.812 µs | 5.707 µs | 1.194× | 1.20× |

### Bill Windows x86-64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| Output reuse: cos | 512 × 3, float64 | 4.745 µs | 6.480 µs | 0.732× | 1.20× |
| Output reuse: sin | 512 × 3, float64 | 5.250 µs | 6.750 µs | 0.778× | 1.20× |
| log1p | 1,024 elements | 7.442 µs | 8.986 µs | 0.828× | 1.20× |
| Output reuse: log1p | 512 × 3, float64 | 10.610 µs | 12.770 µs | 0.831× | 1.20× |
| Output reuse: arcsin | 512 × 3, float64 | 9.970 µs | 11.890 µs | 0.839× | 1.20× |
| Output reuse: arctan | 512 × 3, float64 | 8.540 µs | 9.965 µs | 0.857× | 1.20× |

### Fred Windows ARM64

| Case | Layout | NumPy | nvarray | Speedup | Target |
| --- | --- | ---: | ---: | ---: | ---: |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9.200 µs | 9.700 µs | 0.948× | 1.20× |
| Output reuse: power | 512 × 3, float64 | 10.140 µs | 10.385 µs | 0.976× | 1.20× |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9.100 µs | 9.300 µs | 0.978× | 1.20× |
| Output reuse: tan | 512 × 3, float64 | 4.575 µs | 4.490 µs | 1.019× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 9.900 µs | 9.600 µs | 1.031× | 1.20× |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9.700 µs | 9.200 µs | 1.054× | 1.20× |

See the [development notes](../../../AI%20Files/DEVELOPMENT_ISSUES.md#shared-cache-for-trigonometric-and-unary-array-calls) for the focused timings and correctness checks.

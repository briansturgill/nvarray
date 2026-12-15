# Portable transcendental progress

Measured December 15, 2026 on `integration/shared-transcendentals`.
The baseline is the preceding build with the portable logarithm loop and cache update. Coverage includes 138 cases across all 16 transcendental functions and aliases. Math targets require at least 1.2× NumPy. Counts below come from the full runs.

- [x] Recover the George2 portable log2 regression with the shared logarithm cache.
- [x] Improve wide log1p and scalar base, scalar exponent, and array pair power.
- [x] Run full functional and benchmark suites on all four reachable environments.
- [ ] Improve the remaining portable trig and inverse-trig cases.
- [ ] Qualify the final candidate against main.

| Host and compiler | Common math | Native math | Common all | Native all |
| --- | ---: | ---: | ---: | ---: |
| Bill-WSL, Clang 21.1.8 | 84 → 95 / 138 | 93 → 94 / 138 | 1825 → 1844 / 1997 | 1874 → 1872 / 1997 |
| George2, GCC 11.4 | 102 → 101 / 138 | 105 → 104 / 138 | 1784 → 1790 / 1997 | 1829 → 1826 / 1997 |
| Linux ARM64, GCC 13.3 | 132 → 134 / 138 | 138 → 136 / 138 | 1920 → 1920 / 1997 | 1978 → 1978 / 1997 |
| Windows x86-64, MSVC and Zig 0.17.1 | 91 → 93 / 138 | 103 → 103 / 138 | 1793 → 1802 / 1997 | 1888 → 1894 / 1997 |

## Common results by function

| Function | Bill-WSL | George2 | Linux ARM64 | Windows x86-64 |
| --- | ---: | ---: | ---: | ---: |
| `sin` | 8 → 8 / 10 | 10 → 10 / 10 | 10 → 10 / 10 | 4 → 4 / 10 |
| `cos` | 5 → 5 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 3 → 3 / 8 |
| `tan` | 5 → 5 / 8 | 5 → 5 / 8 | 7 → 6 / 8 | 3 → 4 / 8 |
| `log` | 4 → 5 / 8 | 4 → 4 / 8 | 8 → 8 / 8 | 5 → 5 / 8 |
| `log2` | 4 → 5 / 8 | 8 → 8 / 8 | 7 → 8 / 8 | 8 → 8 / 8 |
| `log10` | 7 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 5 → 5 / 8 |
| `log1p` | 4 → 5 / 8 | 5 → 4 / 8 | 7 → 8 / 8 | 6 → 5 / 8 |
| `exp` | 4 → 4 / 8 | 5 → 5 / 8 | 7 → 7 / 8 | 4 → 5 / 8 |
| `expm1` | 2 → 3 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 6 → 6 / 8 |
| `arcsin` | 2 → 3 / 8 | 2 → 2 / 8 | 8 → 8 / 8 | 4 → 3 / 8 |
| `arccos` | 4 → 5 / 8 | 4 → 4 / 8 | 8 → 8 / 8 | 5 → 5 / 8 |
| `arctan` | 2 → 3 / 8 | 2 → 2 / 8 | 7 → 8 / 8 | 3 → 4 / 8 |
| `arctan2` | 2 → 3 / 4 | 2 → 2 / 4 | 4 → 4 / 4 | 2 → 2 / 4 |
| `sinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 7 / 8 |
| `arcsinh` | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 | 8 → 8 / 8 |
| `power` | 15 → 17 / 20 | 15 → 15 / 20 | 19 → 19 / 20 | 17 → 19 / 20 |

## Comparison with saved main reports

The December 14 `main` checkout was `e832edc`. The same per-case targets rescore both sets of reports.

| Host | Common math | Native math |
| --- | ---: | ---: |
| George2 | 54 → 101 / 138 | 115 → 104 / 138 |
| Linux ARM64 | 74 → 134 / 138 | 136 → 136 / 138 |
| Windows x86-64 | 68 → 93 / 138 | 94 → 103 / 138 |

## Full reports

- Bill-WSL, Clang 21.1.8. [Common](clang-21.1.8/bill-wsl/COMMMON_FULL_BENCHMARK_x86_64_linux.md) · [Native](clang-21.1.8/bill-wsl/CURRENT_BENCHMARK_x86_64_linux.md)
- George2, GCC 11.4. [Common](linux-x86-64-common.md) · [Native](linux-x86-64-native.md)
- Linux ARM64, GCC 13.3. [Common](linux-arm64-common.md) · [Native](linux-arm64-native.md)
- Windows x86-64, MSVC and Zig 0.17.1. [Common](windows-x86-64-common.md) · [Native](windows-x86-64-native.md)

The [development notes](../../AI%20Files/DEVELOPMENT_ISSUES.md#wide-log1p-and-scalar-exponent-power-trials) record the focused timings and checks.

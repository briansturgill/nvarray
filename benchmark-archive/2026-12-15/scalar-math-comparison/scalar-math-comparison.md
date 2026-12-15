# Scalar math speed on Windows and Linux

[Speedup chart](scalar-math-speedups.png)

Each measurement calls a single double-precision function per input. Nvarray refers to the shared scalar entry points from the experimental `integration/shared-transcendentals` checkout. The probe links its portable build objects on Windows and compiles the same source with the portable flag on Linux. The transcendental source has SHA-256 prefix `18961406eed7`.

Each column uses the median of two runs with 12 alternating samples per run, pinned to one permitted logical processor on Windows and Linux. The macOS runs were unpinned. Every case uses the same 262,144 inputs across hosts. Ordinary arguments range from 0.05 to 0.9. Power exponents range from 0.3 to 1.8. Huge trig inputs range from −1e100 to 1e100. Wide log inputs span binary exponents −850 through 849.

| Environment | System scalar implementation | Probe toolchain |
| --- | --- | --- |
| Bill · Windows x86-64 | UCRT | Core objects built with Zig 0.17.1 |
| Bill · Linux x86-64 (WSL) | glibc 2.43 | GCC 15.2 |
| Fred · Windows ARM64 | UCRT | Core objects built with Zig 0.17.1 |
| Fred · Linux ARM64 (WSL) | glibc 2.39 | GCC 13.3 |
| Theburrow · macOS ARM64 | Apple libSystem | Apple clang 21.0 |

## Speedup with nvarray as the 1.0× reference

A higher ratio means faster calls. Ratios divide the nvarray time by the measured implementation's time on the same host.

| Function | Range | Bill Windows UCRT | Bill Windows CORE-MATH | Bill Linux glibc | Bill Linux CORE-MATH | Fred Windows UCRT | Fred Windows CORE-MATH | Fred Linux glibc | Fred Linux CORE-MATH | macOS libSystem | macOS CORE-MATH |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
|`sin` | ordinary | 2.25× | 0.56× | 1.18× | 0.58× | 0.99× | 0.77× | 0.80× | 0.73× | 1.40× | 0.81× |
|`cos` | ordinary | 2.09× | 0.57× | 1.38× | 0.57× | 1.15× | 0.76× | 0.94× | 0.74× | 1.33× | 0.82× |
|`tan` | ordinary | 1.38× | 0.17× | 0.99× | 0.15× | 0.84× | 0.37× | 0.73× | 0.33× | 1.14× | 0.35× |
|`asin` | ordinary | 1.17× | 0.58× | 1.02× | 0.70× | 0.55× | 0.45× | 0.41× | 0.46× | 0.57× | 0.49× |
|`atan` | ordinary | 1.17× | 0.52× | 2.05× | 0.60× | 0.51× | 0.33× | 1.22× | 0.31× | 0.46× | 0.32× |
|`log` | ordinary | 1.70× | 0.57× | 2.38× | 0.68× | 1.45× | 1.05× | 1.63× | 1.00× | 1.17× | 0.89× |
|`log2` | ordinary | 0.97× | 0.87× | 2.38× | 1.08× | 1.45× | 1.03× | 1.47× | 0.98× | 1.15× | 0.91× |
|`exp` | ordinary | 1.41× | 0.66× | 1.85× | 1.06× | 2.05× | 0.96× | 1.69× | 0.99× | 1.62× | 0.77× |
|`expm1` | ordinary | 0.91× | 0.57× | 1.24× | 0.82× | 0.64× | 0.67× | 0.54× | 0.62× | 1.53× | 0.59× |
|`pow` | ordinary | 1.67× | 0.55× | 2.07× | 0.51× | 1.56× | 0.44× | 1.76× | 0.48× | 1.32× | 0.51× |
|`sin` | huge | 0.96× | 1.12× | 0.32× | 1.08× | 0.17× | 1.21× | 0.12× | 1.09× | 0.70× | 1.17× |
|`cos` | huge | 0.96× | 1.12× | 0.31× | 1.06× | 0.18× | 1.26× | 0.12× | 1.17× | 0.69× | 1.18× |
|`tan` | huge | 2.97× | 1.04× | 1.16× | 1.03× | 0.66× | 1.06× | 0.46× | 1.02× | 5.72× | 1.04× |
|`log` | wide | 2.46× | 0.83× | 2.28× | 0.66× | 1.82× | 1.31× | 1.64× | 0.98× | 2.38× | 1.25× |

## CORE-MATH speedup with the system library as the 1.0× reference

| Function | Range | Bill Windows | Bill Linux | Fred Windows | Fred Linux | macOS |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
|`sin` | ordinary | 0.25× | 0.49× | 0.78× | 0.91× | 0.58× |
|`cos` | ordinary | 0.27× | 0.42× | 0.66× | 0.79× | 0.62× |
|`tan` | ordinary | 0.13× | 0.15× | 0.44× | 0.46× | 0.30× |
|`asin` | ordinary | 0.50× | 0.69× | 0.82× | 1.12× | 0.86× |
|`atan` | ordinary | 0.44× | 0.29× | 0.65× | 0.25× | 0.68× |
|`log` | ordinary | 0.34× | 0.29× | 0.73× | 0.62× | 0.76× |
|`log2` | ordinary | 0.90× | 0.46× | 0.71× | 0.67× | 0.79× |
|`exp` | ordinary | 0.47× | 0.58× | 0.47× | 0.58× | 0.47× |
|`expm1` | ordinary | 0.63× | 0.66× | 1.04× | 1.15× | 0.38× |
|`pow` | ordinary | 0.33× | 0.25× | 0.28× | 0.27× | 0.39× |
|`sin` | huge | 1.17× | 3.37× | 7.25× | 9.11× | 1.66× |
|`cos` | huge | 1.17× | 3.44× | 6.94× | 9.65× | 1.70× |
|`tan` | huge | 0.35× | 0.89× | 1.62× | 2.20× | 0.18× |
|`log` | wide | 0.34× | 0.29× | 0.72× | 0.60× | 0.52× |

## Median nanoseconds per value

### Bill · Windows x86-64

| Function | Range | UCRT | CORE-MATH | Nvarray |
| --- | --- | ---: | ---: | ---: |
|`sin` | ordinary | 3.43 | 13.75 | 7.74 |
|`cos` | ordinary | 3.70 | 13.68 | 7.74 |
|`tan` | ordinary | 5.95 | 47.06 | 8.23 |
|`asin` | ordinary | 8.52 | 17.03 | 9.94 |
|`atan` | ordinary | 7.45 | 16.79 | 8.72 |
|`log` | ordinary | 4.39 | 13.00 | 7.46 |
|`log2` | ordinary | 7.57 | 8.44 | 7.34 |
|`exp` | ordinary | 4.23 | 9.10 | 5.98 |
|`expm1` | ordinary | 7.66 | 12.14 | 6.95 |
|`pow` | ordinary | 16.00 | 49.12 | 26.80 |
|`sin` | huge | 19.75 | 16.89 | 18.96 |
|`cos` | huge | 19.97 | 17.11 | 19.23 |
|`tan` | huge | 22.33 | 63.44 | 66.24 |
|`log` | wide | 4.48 | 13.25 | 11.03 |

### Bill · Linux x86-64 (WSL)

| Function | Range | glibc 2.43 | CORE-MATH | Nvarray |
| --- | --- | ---: | ---: | ---: |
|`sin` | ordinary | 6.49 | 13.21 | 7.68 |
|`cos` | ordinary | 5.32 | 12.77 | 7.34 |
|`tan` | ordinary | 7.90 | 51.68 | 7.81 |
|`asin` | ordinary | 10.66 | 15.40 | 10.83 |
|`atan` | ordinary | 5.02 | 17.11 | 10.28 |
|`log` | ordinary | 3.87 | 13.42 | 9.19 |
|`log2` | ordinary | 3.95 | 8.67 | 9.39 |
|`exp` | ordinary | 4.83 | 8.40 | 8.92 |
|`expm1` | ordinary | 7.16 | 10.80 | 8.87 |
|`pow` | ordinary | 12.55 | 50.62 | 25.93 |
|`sin` | huge | 52.96 | 15.72 | 16.93 |
|`cos` | huge | 52.66 | 15.33 | 16.29 |
|`tan` | huge | 58.61 | 66.03 | 67.75 |
|`log` | wide | 3.82 | 13.12 | 8.70 |

### Fred · Windows ARM64

| Function | Range | UCRT | CORE-MATH | Nvarray |
| --- | --- | ---: | ---: | ---: |
|`sin` | ordinary | 3.85 | 4.91 | 3.81 |
|`cos` | ordinary | 3.20 | 4.85 | 3.66 |
|`tan` | ordinary | 4.89 | 11.20 | 4.11 |
|`asin` | ordinary | 6.86 | 8.39 | 3.77 |
|`atan` | ordinary | 6.83 | 10.57 | 3.45 |
|`log` | ordinary | 2.78 | 3.84 | 4.03 |
|`log2` | ordinary | 2.76 | 3.89 | 3.99 |
|`exp` | ordinary | 1.76 | 3.75 | 3.62 |
|`expm1` | ordinary | 6.11 | 5.89 | 3.94 |
|`pow` | ordinary | 6.52 | 23.33 | 10.19 |
|`sin` | huge | 46.56 | 6.42 | 7.75 |
|`cos` | huge | 44.48 | 6.41 | 8.09 |
|`tan` | huge | 47.60 | 29.42 | 31.24 |
|`log` | wide | 2.80 | 3.87 | 5.08 |

### Fred · Linux ARM64 (WSL)

| Function | Range | glibc 2.39 | CORE-MATH | Nvarray |
| --- | --- | ---: | ---: | ---: |
|`sin` | ordinary | 4.45 | 4.91 | 3.57 |
|`cos` | ordinary | 3.44 | 4.36 | 3.25 |
|`tan` | ordinary | 4.25 | 9.33 | 3.09 |
|`asin` | ordinary | 7.79 | 6.96 | 3.23 |
|`atan` | ordinary | 2.59 | 10.21 | 3.14 |
|`log` | ordinary | 2.04 | 3.32 | 3.33 |
|`log2` | ordinary | 2.46 | 3.69 | 3.62 |
|`exp` | ordinary | 2.10 | 3.58 | 3.55 |
|`expm1` | ordinary | 6.44 | 5.60 | 3.46 |
|`pow` | ordinary | 4.98 | 18.17 | 8.79 |
|`sin` | huge | 49.32 | 5.41 | 5.91 |
|`cos` | huge | 48.84 | 5.06 | 5.90 |
|`tan` | huge | 50.12 | 22.74 | 23.12 |
|`log` | wide | 2.03 | 3.39 | 3.33 |

### Theburrow · macOS ARM64

| Function | Range | Apple libSystem | CORE-MATH | Nvarray |
| --- | --- | ---: | ---: | ---: |
|`sin` | ordinary | 3.01 | 5.18 | 4.21 |
|`cos` | ordinary | 3.07 | 4.95 | 4.08 |
|`tan` | ordinary | 3.87 | 12.73 | 4.41 |
|`asin` | ordinary | 7.19 | 8.36 | 4.13 |
|`atan` | ordinary | 7.91 | 11.61 | 3.67 |
|`log` | ordinary | 3.71 | 4.86 | 4.34 |
|`log2` | ordinary | 3.76 | 4.76 | 4.32 |
|`exp` | ordinary | 2.22 | 4.69 | 3.59 |
|`expm1` | ordinary | 2.56 | 6.67 | 3.92 |
|`pow` | ordinary | 7.48 | 19.28 | 9.90 |
|`sin` | huge | 11.77 | 7.09 | 8.27 |
|`cos` | huge | 11.90 | 6.99 | 8.26 |
|`tan` | huge | 5.98 | 32.76 | 34.18 |
|`log` | wide | 2.54 | 4.84 | 6.04 |

The vector libraries glibc libmvec and Apple Accelerate vForce use a different call interface and are measured in the nvarray array benchmarks.

The separate macOS probe compares scalar libm against Accelerate vForce for single values and blocks of 128. [Mac scalar and vector report](macos-scalar-vforce.md)

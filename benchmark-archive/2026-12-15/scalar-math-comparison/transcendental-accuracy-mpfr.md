# Transcendental accuracy against MPFR

Each case uses 32,768 bit-identical binary64 inputs across all backends. MPFR 4.2.1 computed the correctly rounded binary64 answer in round-to-nearest mode. Each cell gives the maximum distance from that answer in representable double steps and the percentage of exact matches.

- **Apple M1** on Theburrow, macOS 27.0.1, scalar libSystem and Accelerate vForce in 128-element blocks.
- **Linux ARM64** on Fluffy, glibc 2.39, scalar libm and the 2-lane Advanced SIMD libmvec routines.
- **Bill WSL** on x86-64, glibc 2.43, scalar libm and the 4-lane AVX2 libmvec routines.

Ordinary inputs span 0.05 to 0.9. For atan2, the second argument spans 0.3 to 1.8. Huge trig inputs span −1e100 to 1e100. Wide log inputs span binary exponents −850 to 849. The table covers the sampled finite inputs in these ranges. The dash marks an unavailable symbol.

| Case | Apple scalar | Apple vForce | glibc ARM64 scalar | glibc ARM64 libmvec | glibc x86-64 scalar | glibc x86-64 libmvec |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `sin` ordinary | 1 / 95.96% | 2 / 40.46% | 1 / 99.77% | 2 / 24.69% | 1 / 99.77% | 2 / 40.50% |
| `cos` ordinary | 1 / 95.05% | 3 / 27.39% | 1 / 99.91% | 3 / 27.62% | 1 / 99.91% | 3 / 26.69% |
| `tan` ordinary | 2 / 63.96% | 2 / 64.37% | 1 / 99.75% | 2 / 63.61% | 1 / 99.75% | 2 / 64.37% |
| `asin` ordinary | 1 / 94.70% | 2 / 74.07% | 1 / 99.84% | 2 / 71.09% | 1 / 99.84% | 2 / 72.72% |
| `acos` ordinary | 1 / 85.70% | 1 / 74.51% | 1 / 99.94% | 1 / 72.56% | 1 / 99.94% | 2 / 70.65% |
| `atan` ordinary | 1 / 96.40% | 1 / 89.43% | 1 / 99.73% | 1 / 94.49% | 1 / 99.73% | 2 / 75.23% |
| `atan2` ordinary | 1 / 97.36% | 1 / 74.27% | 1 / 99.75% | 2 / 73.61% | 1 / 99.75% | 2 / 65.92% |
| `log` ordinary | 1 / 99.91% | 2 / 64.53% | 1 / 99.91% | 2 / 69.62% | 1 / 99.91% | 1 / 75.29% |
| `log2` ordinary | 1 / 99.91% | 2 / 84.48% | 1 / 99.87% | 2 / 69.86% | 1 / 99.87% | 1 / 86.32% |
| `log10` ordinary | 1 / 99.90% | 2 / 68.69% | 2 / 79.92% | 1 / 71.10% | 2 / 79.92% | 1 / 80.96% |
| `log1p` ordinary | 1 / 99.96% | 2 / 64.98% | 1 / 90.75% | 2 / 68.99% | 1 / 90.75% | 1 / 71.31% |
| `exp` ordinary | 1 / 99.83% | 1 / 74.44% | 1 / 99.93% | 2 / 51.13% | 1 / 99.93% | 3 / 58.03% |
| `expm1` ordinary | 1 / 99.48% | 2 / 71.26% | 1 / 90.44% | 2 / 85.82% | 1 / 90.44% | 1 / 74.83% |
| `sinh` ordinary | 1 / 99.74% | 2 / 70.94% | 2 / 71.39% | — | 2 / 71.39% | 2 / 70.94% |
| `asinh` ordinary | 1 / 77.40% | 3 / 60.20% | 2 / 76.17% | — | 0 / 100.00% | 2 / 67.06% |
| `sin` huge | 1 / 95.94% | 3 / 56.99% | 1 / 99.86% | 1 / 99.86% | 1 / 99.86% | 1 / 99.86% |
| `cos` huge | 1 / 95.79% | 2 / 57.03% | 1 / 99.84% | 1 / 99.84% | 1 / 99.84% | 1 / 99.84% |
| `tan` huge | 3 / 58.32% | 3 / 53.32% | 1 / 99.74% | 1 / 99.74% | 1 / 99.74% | 3 / 59.76% |
| `log` wide | 0 / 100.00% | 1 / 68.67% | 0 / 100.00% | 1 / 69.57% | 0 / 100.00% | 1 / 78.02% |
| `log2` wide | 0 / 100.00% | 1 / 99.89% | 0 / 100.00% | 1 / 74.70% | 0 / 100.00% | 1 / 99.90% |
| `log10` wide | 1 / 100.00% | 1 / 72.77% | 1 / 99.76% | 1 / 74.85% | 1 / 99.76% | 1 / 73.36% |
| `log1p` wide | 1 / 99.98% | 2 / 68.72% | 1 / 99.92% | 2 / 82.29% | 1 / 99.92% | 1 / 84.60% |

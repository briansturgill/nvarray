# Native scalar math on five environments

The accuracy probe called the installed scalar system library directly for 32,768 bit-identical binary64 inputs per case, or 753,664 results on each environment. MPFR 4.2.1 supplied the correctly rounded binary64 result in round-to-nearest mode.

Ordinary first arguments are in [0.05, 0.9], and the second argument of atan2 and pow is in [0.3, 1.8]. Huge trig inputs are in ±1e100. Wide log inputs span binary exponents −850 to 849. Totals weight the sampled cases equally. The observed maxima cover these finite fixtures.

## Accuracy summary

| Environment and scalar library | Exact results | Exact percentage | Maximum double steps from reference |
| --- | ---: | ---: | ---: |
| Bill Windows · UCRT x86-64 | 705,991 of 753,664 | 93.675% | 2 |
| Bill WSL · glibc 2.43 x86-64 | 730,715 of 753,664 | 96.955% | 2 |
| Fred Windows · UCRT ARM64 | 706,166 of 753,664 | 93.698% | 2 |
| Fred WSL · glibc 2.39 ARM64 | 722,905 of 753,664 | 95.919% | 2 |
| Theburrow macOS 27.0.1 · Apple libSystem ARM64 | 706,191 of 753,664 | 93.701% | 3 |

## Accuracy by function

Each cell gives the maximum distance in representable double steps and the percentage that matched MPFR exactly.

| Case | Bill Windows | Bill WSL | Fred Windows | Fred WSL | macOS |
| --- | ---: | ---: | ---: | ---: | ---: |
| `sin` ordinary | 1 / 96.292% | 1 / 99.771% | 1 / 96.292% | 1 / 99.771% | 1 / 95.963% |
| `cos` ordinary | 1 / 95.157% | 1 / 99.915% | 1 / 95.828% | 1 / 99.915% | 1 / 95.050% |
| `tan` ordinary | 1 / 95.609% | 1 / 99.750% | 1 / 95.108% | 1 / 99.750% | 2 / 63.965% |
| `asin` ordinary | 1 / 94.510% | 1 / 99.841% | 1 / 94.510% | 1 / 99.841% | 1 / 94.699% |
| `acos` ordinary | 1 / 93.607% | 1 / 99.939% | 1 / 93.607% | 1 / 99.939% | 1 / 85.699% |
| `atan` ordinary | 1 / 95.160% | 1 / 99.725% | 1 / 95.160% | 1 / 99.725% | 1 / 96.402% |
| `atan2` ordinary | 1 / 99.805% | 1 / 99.753% | 1 / 99.805% | 1 / 99.753% | 1 / 97.357% |
| `log` ordinary | 1 / 99.884% | 1 / 99.911% | 1 / 99.905% | 1 / 99.911% | 1 / 99.908% |
| `log2` ordinary | 1 / 99.649% | 1 / 99.875% | 1 / 99.808% | 1 / 99.875% | 1 / 99.905% |
| `log10` ordinary | 1 / 99.905% | 2 / 79.919% | 1 / 99.588% | 2 / 79.919% | 1 / 99.896% |
| `log1p` ordinary | 1 / 77.847% | 1 / 90.753% | 1 / 77.878% | 1 / 90.753% | 1 / 99.963% |
| `exp` ordinary | 1 / 99.530% | 1 / 99.933% | 1 / 99.979% | 1 / 99.933% | 1 / 99.829% |
| `expm1` ordinary | 2 / 53.497% | 1 / 90.436% | 2 / 53.592% | 1 / 90.436% | 1 / 99.484% |
| `sinh` ordinary | 1 / 96.738% | 2 / 71.387% | 1 / 96.738% | 2 / 71.387% | 1 / 99.738% |
| `asinh` ordinary | 2 / 69.043% | 0 / 100.000% | 2 / 69.049% | 2 / 76.166% | 1 / 77.399% |
| `pow` ordinary | 1 / 99.954% | 1 / 99.936% | 1 / 99.957% | 1 / 99.936% | 1 / 99.841% |
| `sin` huge | 1 / 96.826% | 1 / 99.863% | 1 / 96.823% | 1 / 99.863% | 1 / 95.935% |
| `cos` huge | 1 / 96.823% | 1 / 99.844% | 1 / 96.808% | 1 / 99.844% | 1 / 95.786% |
| `tan` huge | 1 / 95.612% | 1 / 99.738% | 1 / 95.551% | 1 / 99.738% | 3 / 58.322% |
| `log` wide | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% |
| `log2` wide | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% | 0 / 100.000% |
| `log10` wide | 1 / 99.997% | 1 / 99.756% | 1 / 99.991% | 1 / 99.756% | 1 / 99.997% |
| `log1p` wide | 1 / 99.069% | 1 / 99.921% | 1 / 99.072% | 1 / 99.921% | 1 / 99.985% |

## Agreement between scalar libraries

| First environment | Second environment | Identical results | Maximum double steps between results |
| --- | --- | ---: | ---: |
| Bill Windows | Bill WSL | 91.830% | 2 |
| Bill Windows | Fred Windows | 99.425% | 3 |
| Bill Windows | Fred WSL | 92.268% | 2 |
| Bill Windows | macOS | 90.186% | 3 |
| Bill WSL | Fred Windows | 91.880% | 2 |
| Bill WSL | Fred WSL | 98.964% | 2 |
| Bill WSL | macOS | 90.777% | 3 |
| Fred Windows | Fred WSL | 92.315% | 2 |
| Fred Windows | macOS | 90.093% | 3 |
| Fred WSL | macOS | 91.126% | 3 |

## Scalar call time

Median nanoseconds per value from the earlier standalone speed probe on these hosts. This timing series uses 262,144 inputs per case. The macOS timings were unpinned. Comparisons across machines include hardware and operating environment differences. [Timing methodology and CORE-MATH comparison](scalar-math-comparison.md)

| Case | Bill Windows | Bill WSL | Fred Windows | Fred WSL | macOS |
| --- | ---: | ---: | ---: | ---: | ---: |
| `sin` ordinary | 3.43 | 6.49 | 3.85 | 4.45 | 3.01 |
| `cos` ordinary | 3.70 | 5.32 | 3.20 | 3.44 | 3.07 |
| `tan` ordinary | 5.95 | 7.90 | 4.89 | 4.25 | 3.87 |
| `asin` ordinary | 8.52 | 10.66 | 6.86 | 7.79 | 7.19 |
| `atan` ordinary | 7.45 | 5.02 | 6.83 | 2.59 | 7.91 |
| `log` ordinary | 4.39 | 3.87 | 2.78 | 2.04 | 3.71 |
| `log2` ordinary | 7.57 | 3.95 | 2.76 | 2.46 | 3.76 |
| `exp` ordinary | 4.23 | 4.83 | 1.76 | 2.10 | 2.22 |
| `expm1` ordinary | 7.66 | 7.16 | 6.11 | 6.44 | 2.56 |
| `pow` ordinary | 16.00 | 12.55 | 6.52 | 4.98 | 7.48 |
| `sin` huge | 19.75 | 52.96 | 46.56 | 49.32 | 11.77 |
| `cos` huge | 19.97 | 52.66 | 44.48 | 48.84 | 11.90 |
| `tan` huge | 22.33 | 58.61 | 47.60 | 50.12 | 5.98 |
| `log` wide | 4.48 | 3.82 | 2.80 | 2.03 | 2.54 |

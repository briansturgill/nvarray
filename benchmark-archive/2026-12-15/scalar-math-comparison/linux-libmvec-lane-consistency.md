# Linux libmvec consistency across vector lanes

The standalone C probe called the same libmvec symbol with the same binary64 argument in every lane position. It compared a full vector of sampled inputs with a vector containing one sampled input and 0.5 in every unused lane. It then filled the other lanes with one of six values and checked whether that changed the sampled input's result.

Each case covered 4,096 inputs from the [MPFR comparison fixtures](transcendental-accuracy-mpfr.md). Runs used round-to-nearest. They measured output bits. Floating-point flags, errno, and speed were outside this probe.

| Host | glibc and entry point | Padded single value vs full vector | Effect of other lanes |
| --- | --- | --- | --- |
| Bill WSL, x86-64 | 2.43, four-lane AVX2 | 0 differences across 22 cases | 0 differences across 22 cases |
| Fluffy, Linux ARM64 | 2.39, two-lane Advanced SIMD | 0 differences across 20 cases | Ordinary tan changed for 1,497 of 4,096 inputs. The other 19 cases matched. |

For ARM64 tan, each of NaN, positive infinity, positive 1e100, and negative 1e100 in the other lane changed the result for 1,497 ordinary inputs. Negative zero and a positive subnormal in the other lane caused zero differences for this fixture.

## Fluffy and Fred WSL

Fluffy and Fred WSL produced the same bits for all 720,896 scalar results across 22 fixtures and all 655,360 results across the 20 available two-lane libmvec fixtures. The full binary dumps matched byte for byte, including the inputs and the markers for unavailable symbols. Fluffy used Ubuntu glibc 2.39-0ubuntu8.13 and Fred WSL used 2.39-0ubuntu8.12.

Fred WSL also reproduced Fluffy's lane test exactly, including all 1,497 ordinary tan inputs affected by an exceptional neighbor. GCC 13.3 on both hosts emitted the same two-lane libmvec calls for the sin, cos, log, and exp loops with fast math enabled. This comparison measured results and code generation. It did not measure speed.

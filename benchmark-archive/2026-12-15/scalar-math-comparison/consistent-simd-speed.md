# Cost of using the same vector math for one value and a full array

This standalone C++ probe timed direct glibc libm and libmvec calls on one logical CPU per host. It used round-to-nearest, reused output buffers, and sampled ordinary float64 arguments in [0.05, 0.9] with a second atan2 argument in [0.3, 1.8]. Each timing combines two runs of ten alternating samples. The table reports nanoseconds per value.

Both guarded modes use the same per-value range screening on full vectors. An out-of-range lane is replaced with 0.5 in the SIMD call and gets its own scalar result. The guarded padded mode uses that same rule in the tail and fills unused lanes with 0.5. The other guarded mode calls scalar libm for the tail. The unguarded modes isolate the direct vector call overhead on these ordinary inputs.

The probe verified that the guarded padded mode returned the same bits in each tested full array as the one-value path, including selected trials with an out-of-range neighbor. These are kernel measurements. Python dispatch, allocation, a production floating-point environment check, exception-heavy throughput, and Windows are outside this timing probe.

## Bill WSL x86-64, glibc 2.43

| Function | Size | Scalar libm | SIMD, scalar tail | SIMD, padded tail | Guarded SIMD, padded tail | Guarded SIMD, scalar tail |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `sin` | 1 | 7.93 | 9.56 | 23.78 | 23.31 | 9.74 |
| `sin` | 17 | 5.38 | 1.53 | 2.54 | 2.90 | 2.12 |
| `sin` | 1,025 | 5.82 | 1.07 | 1.29 | 1.59 | 1.56 |
| `sin` | 65,537 | 6.42 | 1.05 | 1.33 | 1.59 | 1.50 |
| `tan` | 1 | 9.28 | 11.00 | 22.86 | 23.30 | 11.45 |
| `tan` | 17 | 6.48 | 1.70 | 2.47 | 2.89 | 2.16 |
| `tan` | 1,025 | 7.26 | 1.13 | 1.13 | 1.66 | 1.64 |
| `tan` | 65,537 | 7.87 | 1.17 | 1.15 | 1.68 | 1.64 |
| `log` | 1 | 5.69 | 7.02 | 22.75 | 22.33 | 6.91 |
| `log` | 17 | 4.11 | 1.62 | 2.43 | 3.02 | 2.14 |
| `log` | 1,025 | 4.11 | 1.25 | 1.21 | 1.78 | 1.74 |
| `log` | 65,537 | 4.12 | 1.27 | 1.24 | 1.80 | 1.74 |
| `exp` | 1 | 5.95 | 7.55 | 18.32 | 17.59 | 7.26 |
| `exp` | 17 | 4.86 | 1.30 | 1.91 | 2.42 | 1.77 |
| `exp` | 1,025 | 4.51 | 0.90 | 0.88 | 1.41 | 1.41 |
| `exp` | 65,537 | 4.47 | 0.91 | 0.90 | 1.41 | 1.40 |
| `atan2` | 1 | 15.38 | 16.78 | 28.26 | 28.06 | 17.22 |
| `atan2` | 17 | 13.07 | 2.79 | 3.48 | 4.26 | 3.55 |
| `atan2` | 1,025 | 13.59 | 1.97 | 1.99 | 2.75 | 2.77 |
| `atan2` | 65,537 | 13.75 | 1.94 | 1.97 | 2.75 | 2.78 |

## Fluffy WSL ARM64, glibc 2.39

| Function | Size | Scalar libm | SIMD, scalar tail | SIMD, padded tail | Guarded SIMD, padded tail | Guarded SIMD, scalar tail |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `sin` | 1 | 5.11 | 5.79 | 5.67 | 7.26 | 5.76 |
| `sin` | 17 | 3.42 | 1.29 | 1.32 | 1.74 | 1.73 |
| `sin` | 1,025 | 3.88 | 1.17 | 1.16 | 1.58 | 1.53 |
| `sin` | 65,537 | 4.70 | 1.13 | 1.13 | 1.52 | 1.52 |
| `tan` | 1 | 5.70 | 6.18 | 9.00 | 8.63 | 6.17 |
| `tan` | 17 | 3.76 | 1.95 | 2.40 | 2.45 | 2.14 |
| `tan` | 1,025 | 4.34 | 1.80 | 1.80 | 2.02 | 1.97 |
| `tan` | 65,537 | 4.85 | 1.77 | 1.77 | 1.93 | 1.95 |
| `log` | 1 | 3.86 | 4.24 | 7.35 | 7.22 | 4.29 |
| `log` | 17 | 2.59 | 1.35 | 1.55 | 1.91 | 1.83 |
| `log` | 1,025 | 2.42 | 1.14 | 1.17 | 1.62 | 1.65 |
| `log` | 65,537 | 2.48 | 1.17 | 1.18 | 1.67 | 1.67 |
| `exp` | 1 | 3.22 | 3.60 | 5.59 | 5.98 | 3.56 |
| `exp` | 17 | 2.02 | 1.18 | 1.30 | 1.74 | 1.64 |
| `exp` | 1,025 | 2.15 | 1.10 | 1.13 | 1.49 | 1.47 |
| `exp` | 65,537 | 2.25 | 1.16 | 1.17 | 1.49 | 1.49 |
| `atan2` | 1 | 9.33 | 9.70 | 8.33 | 9.75 | 9.67 |
| `atan2` | 17 | 7.67 | 3.00 | 2.84 | 3.43 | 3.58 |
| `atan2` | 1,025 | 8.25 | 2.46 | 2.45 | 3.11 | 3.27 |
| `atan2` | 65,537 | 8.46 | 2.45 | 2.45 | 3.11 | 3.26 |

## Fred WSL ARM64, glibc 2.39

| Function | Size | Scalar libm | SIMD, scalar tail | SIMD, padded tail | Guarded SIMD, padded tail | Guarded SIMD, scalar tail |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `sin` | 1 | 4.57 | 5.18 | 5.35 | 6.45 | 5.12 |
| `sin` | 17 | 3.19 | 1.17 | 1.24 | 1.62 | 1.59 |
| `sin` | 1,025 | 3.71 | 1.10 | 1.11 | 1.48 | 1.50 |
| `sin` | 65,537 | 4.51 | 1.09 | 1.08 | 1.45 | 1.50 |
| `tan` | 1 | 5.55 | 6.11 | 8.25 | 8.52 | 6.07 |
| `tan` | 17 | 3.44 | 1.77 | 2.24 | 2.41 | 1.95 |
| `tan` | 1,025 | 3.98 | 1.62 | 1.67 | 1.81 | 1.80 |
| `tan` | 65,537 | 4.57 | 1.63 | 1.64 | 1.80 | 1.80 |
| `log` | 1 | 3.38 | 3.77 | 6.27 | 6.13 | 3.68 |
| `log` | 17 | 2.16 | 1.13 | 1.28 | 1.57 | 1.53 |
| `log` | 1,025 | 2.06 | 0.98 | 0.98 | 1.39 | 1.39 |
| `log` | 65,537 | 2.24 | 1.06 | 1.06 | 1.51 | 1.50 |
| `exp` | 1 | 2.67 | 3.03 | 4.74 | 5.12 | 3.03 |
| `exp` | 17 | 1.85 | 1.07 | 1.16 | 1.58 | 1.49 |
| `exp` | 1,025 | 2.03 | 1.02 | 1.02 | 1.38 | 1.36 |
| `exp` | 65,537 | 2.07 | 1.06 | 1.06 | 1.37 | 1.37 |
| `atan2` | 1 | 8.41 | 8.88 | 12.74 | 9.32 | 8.82 |
| `atan2` | 17 | 7.10 | 2.79 | 2.65 | 3.57 | 3.44 |
| `atan2` | 1,025 | 7.65 | 2.26 | 2.26 | 3.33 | 3.00 |
| `atan2` | 65,537 | 7.05 | 2.07 | 2.07 | 3.01 | 2.77 |

The independent Apple M1 direct-call results are in the [macOS scalar and vForce report](macos-scalar-vforce.md).

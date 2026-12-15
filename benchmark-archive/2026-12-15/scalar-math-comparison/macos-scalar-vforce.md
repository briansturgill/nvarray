# Apple M1 scalar libm and Accelerate vForce

Measured on `theburrow` (macOS 27.0.1, Apple clang 21). The standalone C probe loaded scalar calls from `libsystem_m.dylib` and vForce calls from Accelerate. Each row compares 262,144 identical inputs in round-to-nearest mode. Ordinary inputs were 0.05 to 0.9, and huge inputs were in ±1e100.

Calls to vForce at lengths 1, 128, and 262,144 produced identical bits on all measured finite inputs. The length-1 and length-128 calls also matched each other on the mixed edge fixtures. The scalar system library differed on ordinary inputs for every measured function.

Timing columns are nanoseconds per value, using two run medians of nine alternating samples. The block timing uses 128-element blocks like nvarray's current macOS path. Timings cover direct library calls with reused output buffers. Nvarray's array dispatch and screening are outside the probe.

| Function | Range | Scalar/vForce bit differences | Max difference (double steps) | Scalar | vForce 128 | vForce full | vForce 1 |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `sin` | ordinary | 156,428 (59.7%) | 2 | 3.01 | 1.22 | 1.13 | 9.83 |
| `sin` | huge | 114,532 (43.7%) | 3 | 11.80 | 6.92 | 6.50 | 51.62 |
| `cos` | ordinary | 190,798 (72.8%) | 3 | 3.06 | 1.31 | 1.20 | 10.47 |
| `cos` | huge | 114,873 (43.8%) | 3 | 11.91 | 6.96 | 6.51 | 51.46 |
| `tan` | ordinary | 114,621 (43.7%) | 3 | 3.87 | 1.30 | 1.20 | 10.45 |
| `tan` | huge | 146,725 (56.0%) | 5 | 5.99 | 6.76 | 6.36 | 51.10 |
| `asin` | ordinary | 65,079 (24.8%) | 2 | 7.20 | 1.39 | 1.24 | 6.26 |
| `acos` | ordinary | 42,152 (16.1%) | 1 | 8.85 | 1.82 | 1.67 | 7.12 |
| `atan` | ordinary | 29,264 (11.2%) | 1 | 7.90 | 1.63 | 1.46 | 7.07 |
| `atan2` | ordinary | 68,273 (26.0%) | 2 | 17.39 | 2.58 | 2.53 | 9.82 |
| `log` | ordinary | 92,141 (35.1%) | 2 | 3.69 | 1.63 | 1.45 | 7.18 |
| `log2` | ordinary | 40,195 (15.3%) | 2 | 3.72 | 1.56 | 1.39 | 6.88 |
| `log10` | ordinary | 82,092 (31.3%) | 2 | 4.00 | 1.63 | 1.46 | 7.20 |
| `log1p` | ordinary | 92,744 (35.4%) | 2 | 7.15 | 1.80 | 1.63 | 7.47 |
| `exp` | ordinary | 66,479 (25.4%) | 1 | 2.20 | 1.60 | 1.46 | 5.79 |
| `expm1` | ordinary | 75,664 (28.9%) | 2 | 2.56 | 1.34 | 1.23 | 5.76 |
| `sinh` | ordinary | 76,011 (29.0%) | 2 | 6.01 | 1.50 | 1.35 | 6.70 |
| `asinh` | ordinary | 101,782 (38.8%) | 3 | 16.32 | 5.33 | 4.95 | 19.54 |

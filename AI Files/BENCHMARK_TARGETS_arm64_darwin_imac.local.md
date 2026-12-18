# Benchmark target status

2173/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 08:34 MST on **imac.local**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arctan2 | 512 × 3, float64 | 1.006× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.014× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.023× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.025× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.027× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.052× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.072× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.076× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.084× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.085× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.090× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.104× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.122× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.205× | ≥2.0× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.240× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.316× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.338× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.387× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 1.409× | ≥2.0× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.411× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.411× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.414× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.425× | ≥2.0× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.429× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.438× | ≥2.0× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.444× | ≥2.0× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.447× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.450× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.461× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.466× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.468× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.469× | ≥2.0× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.469× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.471× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.546× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.549× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.561× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.569× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.591× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.592× | ≥2.0× faster |
| asarray | 1,024 elements | 0.969× | ≥1.2× faster |
| pow | 1,024 elements | 0.988× | ≥1.2× faster |
| power | 1,024 elements | 0.988× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.004× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.007× | ≥1.2× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.682× | ≥2.0× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.013× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.013× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.014× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.018× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.024× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.708× | ≥2.0× faster |
| arcsin | 1,024 elements | 1.027× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.028× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.028× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.030× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.035× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.038× | ≥1.2× faster |
| log1p | 1,024 elements | 1.040× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.041× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.042× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.743× | ≥2.0× faster |
| sinh | 1,024 elements | 1.047× | ≥1.2× faster |
| arccos | 1,024 elements | 1.050× | ≥1.2× faster |
| tan | 1,024 elements | 1.056× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.763× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.060× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.060× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.061× | ≥1.2× faster |
| arctan | 1,024 elements | 1.069× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.071× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.079× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.086× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.090× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.819× | ≥2.0× faster |
| log10 | 1,024 elements | 1.093× | ≥1.2× faster |
| exp | 1,024 elements | 1.094× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| log2 | 1,024 elements | 1.101× | ≥1.2× faster |
| log | 1,024 elements | 1.104× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.108× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.111× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.874× | ≥2.0× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.133× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 1.140× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.147× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.914× | ≥2.0× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.153× | ≥1.2× faster |
| sin | 1,024 elements | 1.154× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.156× | ≥1.2× faster |
| cos | 1,024 elements | 1.160× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.935× | ≥2.0× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.937× | ≥2.0× faster |
| Output reuse: sin | 8 × 3, float64 | 1.940× | ≥2.0× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.166× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.166× | ≥1.2× faster |
| sin out | 512 elements | 1.169× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.950× | ≥2.0× faster |
| Output reuse: square | 512 × 3, float64 | 1.952× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.952× | ≥2.0× faster |
| Output reuse: tan | 8 × 3, float64 | 1.961× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.963× | ≥2.0× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.181× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.182× | ≥1.2× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.971× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.185× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.186× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.191× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.192× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 1.987× | ≥2.0× faster |
| Output reuse: fmax | 512 × 3, float64 | 1.993× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.198× | ≥1.2× faster |

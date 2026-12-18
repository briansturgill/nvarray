# Benchmark target status

2180/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:24 MST on **imac.local**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arctan2 | 512 × 3, float64 | 1.007× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.015× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.022× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.038× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.053× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.073× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.077× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.085× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.086× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.091× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.105× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.124× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.207× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.336× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.340× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.381× | ≥2.0× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.392× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.402× | ≥2.0× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.422× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.427× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.430× | ≥2.0× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.432× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 1.433× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.437× | ≥2.0× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.447× | ≥2.0× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.447× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.453× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.460× | ≥2.0× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.468× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.480× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.483× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.490× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.517× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.553× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.616× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.632× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.635× | ≥2.0× faster |
| pow | 1,024 elements | 0.986× | ≥1.2× faster |
| power | 1,024 elements | 0.986× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.995× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.659× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.997× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.665× | ≥2.0× faster |
| asarray | 1,024 elements | 1.002× | ≥1.2× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.678× | ≥2.0× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.010× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.012× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.014× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.016× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.017× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.019× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.023× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.028× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.028× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.033× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.038× | ≥1.2× faster |
| log1p | 1,024 elements | 1.040× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.042× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.044× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.045× | ≥1.2× faster |
| arccos | 1,024 elements | 1.048× | ≥1.2× faster |
| tan | 1,024 elements | 1.053× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.053× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.058× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.061× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.770× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.066× | ≥1.2× faster |
| sinh | 1,024 elements | 1.069× | ≥1.2× faster |
| arctan | 1,024 elements | 1.071× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.789× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.793× | ≥2.0× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.085× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.089× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.090× | ≥1.2× faster |
| log10 | 1,024 elements | 1.096× | ≥1.2× faster |
| exp | 1,024 elements | 1.098× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.101× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.103× | ≥1.2× faster |
| log2 | 1,024 elements | 1.104× | ≥1.2× faster |
| log | 1,024 elements | 1.106× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.114× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.116× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.862× | ≥2.0× faster |
| vector norm: ord=3, axis=0 | 512 elements | 1.120× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.877× | ≥2.0× faster |
| sin | 1,024 elements | 1.145× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.914× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.153× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.154× | ≥1.2× faster |
| cos | 1,024 elements | 1.157× | ≥1.2× faster |
| sin out | 512 elements | 1.158× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.931× | ≥2.0× faster |
| Output reuse: abs | 512 × 3, float64 | 1.933× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.940× | ≥2.0× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.164× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.948× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.967× | ≥2.0× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.967× | ≥2.0× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.181× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.182× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.189× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.190× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 1.987× | ≥2.0× faster |
| Output reuse: fmin | 512 × 3, float64 | 1.989× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.200× | ≥1.2× faster |

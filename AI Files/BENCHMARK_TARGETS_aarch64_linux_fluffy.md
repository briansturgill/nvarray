# Benchmark target status

2196/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:25 MST on **fluffy**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arccos | 512 × 3, float64 | 1.017× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.023× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.030× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.033× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.034× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.034× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.041× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.050× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.054× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.057× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.201× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.207× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.242× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.283× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.308× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.340× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.364× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.377× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.404× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.413× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.448× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.463× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.549× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.612× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.617× | ≥2.0× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.983× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.639× | ≥2.0× faster |
| cos | 1,024 elements | 0.985× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.666× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.018× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.697× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.020× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.701× | ≥2.0× faster |
| arcsinh | 1,024 elements | 1.022× | ≥1.2× faster |
| log10 | 1,024 elements | 1.022× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.026× | ≥1.2× faster |
| sinh | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.035× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.037× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.038× | ≥1.2× faster |
| sin out | 512 elements | 1.039× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.040× | ≥1.2× faster |
| log1p | 1,024 elements | 1.042× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.043× | ≥1.2× faster |
| arctan | 1,024 elements | 1.044× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.046× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.747× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.051× | ≥1.2× faster |
| arccos | 1,024 elements | 1.052× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.054× | ≥1.2× faster |
| tan | 1,024 elements | 1.056× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.059× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.062× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.773× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.071× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.794× | ≥2.0× faster |
| sin | 1,024 elements | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.869× | ≥2.0× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.133× | ≥1.2× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.892× | ≥2.0× faster |
| pow | 1,024 elements | 1.139× | ≥1.2× faster |
| power | 1,024 elements | 1.141× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.911× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.919× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.152× | ≥1.2× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.923× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.154× | ≥1.2× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.928× | ≥2.0× faster |
| Array method: transpose | 1,024 elements | 1.158× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.935× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.951× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.957× | ≥2.0× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.958× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 1.182× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.185× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.187× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.985× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.986× | ≥2.0× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.193× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.994× | ≥2.0× faster |
| Array protocol: len | 3 int64 elements | 0.998× | parity |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.997× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.999× | ≥2.0× faster |

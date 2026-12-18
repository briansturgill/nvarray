# Benchmark target status

2152/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-17 20:46 MST on **bill**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sin | 512 × 3, float64 | 0.954× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.964× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.985× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.995× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.005× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.005× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.012× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.013× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.024× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.026× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.030× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.039× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.065× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.078× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.117× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.152× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.171× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.184× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.210× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.218× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.223× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.238× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.265× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.269× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.298× | ≥2.0× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 0.808× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.364× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.396× | ≥2.0× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.405× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.409× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.411× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.452× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.456× | ≥2.0× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 0.878× | ≥1.2× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.489× | ≥2.0× faster |
| Arguments: asarray copy | 512 × 3, float64 | 0.900× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.517× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.536× | ≥2.0× faster |
| random.rand | 1,024 elements | 0.931× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 0.934× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.570× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.572× | ≥2.0× faster |
| Arguments: array copy | 512 × 3, float64 | 0.950× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 0.966× | ≥1.2× faster |
| asarray | 1,024 elements | 0.974× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.980× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 0.987× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 0.987× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 0.997× | ≥1.2× faster |
| divmod | 1,024 elements | 0.997× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.671× | ≥2.0× faster |
| Output reuse: tan | 8 × 3, float64 | 1.672× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.012× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.689× | ≥2.0× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.013× | ≥1.2× faster |
| sin out | 512 elements | 1.019× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.020× | ≥1.2× faster |
| sinh | 1,024 elements | 1.021× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.021× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| log10 | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.027× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.032× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.032× | ≥1.2× faster |
| exp | 1,024 elements | 1.032× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.034× | ≥1.2× faster |
| pow | 1,024 elements | 1.034× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.039× | ≥1.2× faster |
| power | 1,024 elements | 1.041× | ≥1.2× faster |
| log1p | 1,024 elements | 1.045× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.049× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.050× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.051× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.051× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.052× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.053× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.054× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.055× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.056× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.059× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.766× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.061× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.063× | ≥1.2× faster |
| Output reuse: remainder | 8 × 3, float64 | 1.774× | ≥2.0× faster |
| Output reuse: subtract | 512 × 3, float64 | 1.777× | ≥2.0× faster |
| log | 1,024 elements | 1.067× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.069× | ≥1.2× faster |
| Output reuse: add | 512 × 3, float64 | 1.791× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.792× | ≥2.0× faster |
| sin | 1,024 elements | 1.076× | ≥1.2× faster |
| arctan | 1,024 elements | 1.076× | ≥1.2× faster |
| arccos | 1,024 elements | 1.080× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.082× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.805× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.083× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 1.088× | ≥1.2× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.090× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.822× | ≥2.0× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.837× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.840× | ≥2.0× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.105× | ≥1.2× faster |
| Output reuse: multiply | 512 × 3, float64 | 1.845× | ≥2.0× faster |
| tan | 1,024 elements | 1.108× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.108× | ≥1.2× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.109× | ≥1.2× faster |
| Array method: tobytes | 1,024 elements | 0.924× | parity |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.850× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.112× | ≥1.2× faster |
| cos | 1,024 elements | 1.114× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.115× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.120× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.130× | ≥1.2× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 1.136× | ≥1.2× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 1.899× | ≥2.0× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.142× | ≥1.2× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.904× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.914× | ≥2.0× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.916× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.921× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.924× | ≥2.0× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.161× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.161× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.941× | ≥2.0× faster |
| argsort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 1.167× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.945× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.171× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.171× | ≥1.2× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.176× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.984× | parity |

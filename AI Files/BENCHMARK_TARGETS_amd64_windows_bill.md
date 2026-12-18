# Benchmark target status

2204/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-17 20:48 Mountain Standard Time on **bill**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and floating-point power operations must reach at least 1.25× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 0.621× | ≥2.0× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 0.805× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 0.943× | ≥2.0× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 0.569× | ≥1.2× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.602× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.027× | ≥2.0× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.621× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.040× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.051× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.055× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.070× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.078× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.079× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.082× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.085× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.089× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.097× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.108× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.123× | ≥2.0× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 0.687× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.162× | ≥2.0× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 1.184× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.235× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.252× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.294× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.310× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.318× | ≥2.0× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.796× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.330× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.384× | ≥2.0× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 1.462× | ≥2.0× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 1.476× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.530× | ≥2.0× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 1.530× | ≥2.0× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 1.555× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.572× | ≥2.0× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.580× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.597× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.602× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.603× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.639× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.640× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.990× | ≥1.2× faster |
| asarray | 1,024 elements | 0.991× | ≥1.2× faster |
| isclose | 128 × 128, strided int64, broadcast column | 0.997× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.014× | ≥1.2× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.694× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.702× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.703× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.706× | ≥2.0× faster |
| arcsinh | 1,024 elements | 1.076× | ≥1.25× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.037× | ≥1.2× faster |
| log1p | 1,024 elements | 1.085× | ≥1.25× faster |
| log2 | 1,024 elements | 1.092× | ≥1.25× faster |
| Output reuse: power | 8 × 3, float64 | 1.763× | ≥2.0× faster |
| log10 | 1,024 elements | 1.103× | ≥1.25× faster |
| expm1 | 1,024 elements | 1.117× | ≥1.25× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.128× | ≥1.25× faster |
| sinh | 1,024 elements | 1.131× | ≥1.25× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.814× | ≥2.0× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.095× | ≥1.2× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.826× | ≥2.0× faster |
| log | 1,024 elements | 1.141× | ≥1.25× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.830× | ≥2.0× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.833× | ≥2.0× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 1.838× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.842× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.850× | ≥2.0× faster |
| sin out | 512 elements | 1.162× | ≥1.25× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1.864× | ≥2.0× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 1.122× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 1.905× | ≥2.0× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 1.919× | ≥2.0× faster |
| exp | 1,024 elements | 1.203× | ≥1.25× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.927× | ≥2.0× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.928× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.931× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.935× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.936× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.939× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.970× | ≥2.0× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.235× | ≥1.25× faster |
| Array protocol: len | 1,024 int64 elements | 0.990× | parity |
| negative | 1,024 elements | 1.189× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.189× | ≥1.2× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.989× | ≥2.0× faster |

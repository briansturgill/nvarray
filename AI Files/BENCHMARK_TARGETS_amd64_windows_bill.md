# Benchmark target status

2197/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 08:20 Mountain Standard Time on **bill**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and floating-point power operations must reach at least 1.25× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 0.640× | ≥2.0× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 0.830× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 0.920× | ≥2.0× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 0.559× | ≥1.2× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.590× | ≥1.2× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.609× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.024× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.040× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.047× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.058× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.067× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.069× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.070× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.073× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.078× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.079× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.082× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.099× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.121× | ≥2.0× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 0.679× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.138× | ≥2.0× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 1.215× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.238× | ≥2.0× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.776× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.310× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.322× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.323× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.331× | ≥2.0× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 1.345× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.361× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.366× | ≥2.0× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 1.458× | ≥2.0× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 1.482× | ≥2.0× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 1.510× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.529× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.568× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.596× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.596× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.610× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.612× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.622× | ≥2.0× faster |
| asarray | 1,024 elements | 0.976× | ≥1.2× faster |
| Output reuse: divide | 512 × 3, float64 | 1.647× | ≥2.0× faster |
| Array method: transpose | 3 elements | 0.990× | ≥1.2× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.660× | ≥2.0× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.670× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.689× | ≥2.0× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 1.700× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.703× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.710× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.714× | ≥2.0× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.031× | ≥1.2× faster |
| isclose | 128 × 128, strided int64, broadcast column | 1.035× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.088× | ≥1.25× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.047× | ≥1.2× faster |
| log2 | 1,024 elements | 1.093× | ≥1.25× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.769× | ≥2.0× faster |
| expm1 | 1,024 elements | 1.106× | ≥1.25× faster |
| sin out | 512 elements | 1.108× | ≥1.25× faster |
| Output reuse: power | 8 × 3, float64 | 1.783× | ≥2.0× faster |
| sinh | 1,024 elements | 1.116× | ≥1.25× faster |
| log10 | 1,024 elements | 1.121× | ≥1.25× faster |
| log1p | 1,024 elements | 1.126× | ≥1.25× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.804× | ≥2.0× faster |
| arcsin | 1,024 elements | 1.136× | ≥1.25× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.092× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.826× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.836× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.838× | ≥2.0× faster |
| log | 1,024 elements | 1.160× | ≥1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.25× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 1.132× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.911× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.918× | ≥2.0× faster |
| Output reuse: remainder | 512 × 3, float64 | 1.918× | ≥2.0× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.200× | ≥1.25× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.921× | ≥2.0× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Output reuse: nanmin across strided rows | 512 × 64, float64, step 2 | 1.929× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.935× | ≥2.0× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1.939× | ≥2.0× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 1.941× | ≥2.0× faster |
| arctan | 1,024 elements | 1.219× | ≥1.25× faster |
| Array protocol: reversed | 3 int64 elements | 1.171× | ≥1.2× faster |
| negative | 1,024 elements | 1.171× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.172× | ≥1.2× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.980× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.983× | ≥2.0× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.190× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.992× | parity |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 1.995× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.995× | ≥2.0× faster |

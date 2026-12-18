# Benchmark target status

2205/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:23 Mountain Standard Time on **bill**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and floating-point power operations must reach at least 1.25× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: log1p | 512 × 3, float64 | 1.047× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.055× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.065× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.072× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.088× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.090× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.091× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.094× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.095× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.097× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.111× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.162× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.174× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.175× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.216× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 0.740× | ≥1.2× faster |
| asarray | 1,024 elements | 0.755× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.284× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.294× | ≥2.0× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 1.305× | ≥2.0× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 1.310× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.314× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.321× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.348× | ≥2.0× faster |
| Output reuse: logical or | 128 × 256, float64, column-major input and output | 1.349× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.354× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.385× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.392× | ≥2.0× faster |
| log1p | 1,024 elements | 0.874× | ≥1.25× faster |
| Output reuse: logical not | 128 × 256, float64, column-major input and output | 1.482× | ≥2.0× faster |
| Output reuse: logical and | 128 × 256, float64, column-major input and output | 1.530× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.531× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.550× | ≥2.0× faster |
| Output reuse: logical xor | 128 × 256, float64, column-major input and output | 1.566× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.624× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.624× | ≥2.0× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.644× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.648× | ≥2.0× faster |
| arcsinh | 1,024 elements | 1.035× | ≥1.25× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.684× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.695× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.698× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.701× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.716× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.718× | ≥2.0× faster |
| log2 | 1,024 elements | 1.090× | ≥1.25× faster |
| Output reuse: power | 8 × 3, float64 | 1.748× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.751× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.763× | ≥2.0× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.088× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.815× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.824× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.827× | ≥2.0× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.25× faster |
| Output reuse: remainder | 512 × 3, float64 | 1.833× | ≥2.0× faster |
| arcsin | 1,024 elements | 1.153× | ≥1.25× faster |
| expm1 | 1,024 elements | 1.158× | ≥1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.25× faster |
| log10 | 1,024 elements | 1.168× | ≥1.25× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1.885× | ≥2.0× faster |
| sinh | 1,024 elements | 1.179× | ≥1.25× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.890× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.896× | ≥2.0× faster |
| sin out | 512 elements | 1.185× | ≥1.25× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 1.142× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.906× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.912× | ≥2.0× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.200× | ≥1.25× faster |
| Array protocol: len | 1,024 int64 elements | 0.966× | parity |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.934× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.953× | ≥2.0× faster |
| arctan | 1,024 elements | 1.223× | ≥1.25× faster |
| Output reuse: abs | 512 × 3, float64 | 1.963× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.964× | ≥2.0× faster |
| Array protocol: len | 3 int64 elements | 0.985× | parity |
| Output reuse: tan | 8 × 3, float64 | 1.970× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.972× | ≥2.0× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.973× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.189× | ≥1.2× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.984× | ≥2.0× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.989× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.991× | ≥2.0× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 1.197× | ≥1.2× faster |
| exp | 1,024 elements | 1.249× | ≥1.25× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 1.998× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.200× | ≥1.2× faster |

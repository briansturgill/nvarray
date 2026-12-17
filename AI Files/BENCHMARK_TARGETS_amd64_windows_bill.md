# Benchmark target status

2049/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:32 Mountain Standard Time on **bill**

Normal target: at least 1.2× NumPy. On Windows Intel, trigonometric, hyperbolic, exponential, logarithmic, and floating-point power operations must reach at least 1.25× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sinh | 512 × 3, float64 | 0.483× | ≥1.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.507× | ≥1.25× faster |
| Output reuse: nanmax along axis 0 | 512 × 64, float64, finite/NaN | 0.625× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.642× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.652× | ≥1.2× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.681× | ≥1.25× faster |
| Output reuse: floor | 512 × 3, float64 | 0.662× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.730× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.747× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 0.753× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.772× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.774× | ≥1.2× faster |
| Output reuse: nanmin along axis 0 | 512 × 64, float64, finite/NaN | 0.780× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.783× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.792× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.793× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.806× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.810× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 0.811× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.839× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 0.840× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 0.845× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.851× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 0.855× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.859× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, row-major output | 0.883× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 0.884× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 0.884× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 0.898× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.949× | ≥1.25× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.921× | ≥1.2× faster |
| asarray | 1,024 elements | 0.944× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.953× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.969× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.021× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.072× | ≥1.25× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 1.038× | ≥1.2× faster |
| log10 | 1,024 elements | 1.092× | ≥1.25× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 1.055× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.105× | ≥1.25× faster |
| arcsinh | 1,024 elements | 1.115× | ≥1.25× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.116× | ≥1.25× faster |
| expm1 | 1,024 elements | 1.128× | ≥1.25× faster |
| log2 | 1,024 elements | 1.130× | ≥1.25× faster |
| sinh | 1,024 elements | 1.138× | ≥1.25× faster |
| Output reuse: log | 512 × 3, float64 | 1.138× | ≥1.25× faster |
| Column-major output: logical and | 128 × 256, float64, transposed | 1.093× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.146× | ≥1.25× faster |
| log1p | 1,024 elements | 1.154× | ≥1.25× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 1.109× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.161× | ≥1.25× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.165× | ≥1.25× faster |
| sin out | 512 elements | 1.166× | ≥1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.25× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.185× | ≥1.25× faster |
| log | 1,024 elements | 1.185× | ≥1.25× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.146× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.198× | ≥1.25× faster |
| Array protocol: reversed | 3 int64 elements | 1.151× | ≥1.2× faster |
| exp | 1,024 elements | 1.200× | ≥1.25× faster |
| Output reuse: tan | 512 × 3, float64 | 1.200× | ≥1.25× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.203× | ≥1.25× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 1.156× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.161× | ≥1.2× faster |
| arctan | 1,024 elements | 1.213× | ≥1.25× faster |
| Array method: tobytes | 1,024 elements | 0.970× | parity |
| Column-major output: floor | 16 × 8, float64, transposed | 1.164× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.975× | parity |
| Column-major output: square | 16 × 8, float64, transposed | 1.171× | ≥1.2× faster |

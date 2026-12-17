# Benchmark target status

2076/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:30 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.648× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.746× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.759× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.765× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.779× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.789× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.851× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.851× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.885× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.889× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.898× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.935× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.958× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.973× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.976× | ≥1.2× faster |
| asarray | 1,024 elements | 0.986× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.995× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.000× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.012× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.021× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.026× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.030× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.038× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.041× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.048× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.049× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.054× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.063× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.065× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.104× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.105× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.129× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.142× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| isnan | 3 elements | 1.170× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.182× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.988× | parity |

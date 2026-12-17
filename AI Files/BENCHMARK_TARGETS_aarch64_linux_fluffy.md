# Benchmark target status

2103/2155 comparisons meet their target in the current full run.

**Run started** 2026-12-16 18:18 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.582× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.710× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.728× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.746× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.752× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.799× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.810× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.813× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.818× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.835× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.850× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.884× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.963× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.972× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.978× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.978× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.988× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 0.994× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.997× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.013× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.014× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.031× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.039× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.046× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.049× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.075× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.103× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.107× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.119× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.127× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.952× | parity |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.155× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.170× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.186× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.191× | ≥1.2× faster |
| zeros | 1,024 elements | 1.199× | ≥1.2× faster |

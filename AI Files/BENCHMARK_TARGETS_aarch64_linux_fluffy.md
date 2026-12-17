# Benchmark target status

2116/2165 comparisons meet their target in the current full run.

**Run started** 2026-12-16 18:37 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.598× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.698× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.742× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.753× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.771× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.772× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.810× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.820× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.829× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.832× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.869× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.908× | ≥1.2× faster |
| asarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.979× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.982× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.986× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.994× | ≥1.2× faster |
| nvarray | 1,024 elements | 0.994× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.997× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.012× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.015× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.024× | ≥1.2× faster |
| Output reuse: add | 512 × 3, float64 | 1.030× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.031× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.042× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.043× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.049× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.052× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.055× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.058× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.076× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.107× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.110× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.111× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.115× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.132× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.149× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.175× | ≥1.2× faster |
| Array method: ravel | 1,024 elements | 1.193× | ≥1.2× faster |

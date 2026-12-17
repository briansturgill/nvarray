# Benchmark target status

2068/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:36 MST on **bill**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 0.548× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.647× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.693× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.773× | ≥1.2× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 0.780× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.799× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.817× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 0.818× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.819× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.826× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.827× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 0.833× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.834× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.839× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.843× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 0.850× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.856× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 0.871× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 0.872× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.877× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 0.880× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 0.888× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.916× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.935× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.939× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.945× | ≥1.2× faster |
| asarray | 1,024 elements | 0.946× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.946× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.949× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.956× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 0.983× | ≥1.2× faster |
| divmod | 1,024 elements | 0.985× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 0.994× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 0.997× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.004× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.007× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.029× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 1.061× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.075× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.080× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.086× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.088× | ≥1.2× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 1.091× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.095× | ≥1.2× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 1.116× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Column-major output: add | 16 × 8, float64, transposed | 1.167× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.176× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.185× | ≥1.2× faster |
| asarray | 3 elements | 0.942× | small creation: ≤1.05× slower |
| Array protocol: len | 1,024 int64 elements | 0.991× | parity |
| ascontiguousarray | 3 elements | 0.949× | small creation: ≤1.05× slower |
| random.uniform | 1,024 elements | 1.198× | ≥1.2× faster |

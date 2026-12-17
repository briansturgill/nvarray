# Benchmark target status

2081/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:33 MST on **imac.local**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.778× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.850× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.856× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.872× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.910× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.934× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.976× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 0.979× | ≥1.2× faster |
| exp | 1,024 elements | 0.982× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.984× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.987× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.987× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.994× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.994× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 0.997× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.003× | ≥1.2× faster |
| asarray | 1,024 elements | 1.007× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.007× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.020× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.020× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.021× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.024× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1.028× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.035× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.047× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 1.067× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 1.067× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 1.077× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 1.078× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.088× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.089× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 1.108× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 1.115× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.982× | parity |
| Arguments: asarray copy | 512 × 3, float64 | 1.182× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.183× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.188× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.191× | ≥1.2× faster |

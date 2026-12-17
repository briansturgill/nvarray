# Benchmark target status

2071/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:32 Mountain Standard Time on **fred**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.300× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.301× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.310× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 0.340× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 0.343× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 0.575× | ≥1.2× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 0.622× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.674× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.720× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.727× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.781× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.788× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 0.809× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.837× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.901× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 0.909× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.915× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.927× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.929× | ≥1.2× faster |
| asarray | 1,024 elements | 0.939× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.939× | ≥1.2× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 0.943× | ≥1.2× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 0.944× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.962× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.973× | ≥1.2× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 0.994× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.995× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.999× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.000× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.005× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.014× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.018× | ≥1.2× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 1.034× | ≥1.2× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.049× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 1.054× | ≥1.2× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.108× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.150× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.151× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.161× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.161× | ≥1.2× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 1.167× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.180× | ≥1.2× faster |
| Typed indices: unravel index | 32 indices, strided int64 matrix, C order | 1.189× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.994× | parity |
| Array protocol: len | 3 int64 elements | 0.996× | parity |

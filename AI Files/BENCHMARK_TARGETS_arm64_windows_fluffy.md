# Benchmark target status

2071/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:34 Mountain Standard Time on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.305× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.316× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.317× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 0.342× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 0.344× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 0.604× | ≥1.2× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 0.622× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.706× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.710× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.720× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 0.766× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.776× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.779× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.856× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 0.866× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.908× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.912× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.924× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.937× | ≥1.2× faster |
| asarray | 1,024 elements | 0.940× | ≥1.2× faster |
| Output reuse: nanmax across rows | 512 × 64, float64 | 0.945× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.964× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.969× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.976× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.977× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.979× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.982× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.983× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 0.984× | ≥1.2× faster |
| Strided predicates: signbit | 4 × 32 × 32, int64, reversed batches, stepped last axis | 0.992× | ≥1.2× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 0.997× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.013× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.014× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: logical not | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.038× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.046× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 1.050× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.108× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.119× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.130× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.156× | ≥1.2× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 1.160× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.983× | parity |
| Array method: transpose | 1,024 elements | 1.182× | ≥1.2× faster |
| asarray | 3 elements | 0.940× | small creation: ≤1.05× slower |
| Strided predicates: isnan | 4 × 8 × 4, float64, reversed batches, stepped last axis | 1.197× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.951× | small creation: ≤1.05× slower |

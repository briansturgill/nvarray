# Benchmark target status

2121/2173 comparisons meet their target in the current full run.

**Run started** 2026-12-16 18:55 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.607× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.701× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.737× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.750× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.761× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.795× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.813× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.816× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.834× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.846× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.878× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.882× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.894× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.936× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.967× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.978× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 0.982× | ≥1.2× faster |
| asarray | 1,024 elements | 0.985× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 0.987× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.988× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.990× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.995× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 0.996× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.018× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 1.040× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.045× | ≥1.2× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 1.064× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.065× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.084× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.103× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.120× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.125× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.127× | ≥1.2× faster |
| sort | 16 × 64, int64, 13 distinct keys, strided axis 0 | 1.142× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.149× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.151× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.156× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.157× | ≥1.2× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 0.990× | parity |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

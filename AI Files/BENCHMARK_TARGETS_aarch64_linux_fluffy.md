# Benchmark target status

2144/2203 comparisons meet their target in the current full run.

**Run started** 2026-12-16 19:27 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 0.421× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.622× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.704× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.743× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.744× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.764× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.765× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.781× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.820× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.830× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.845× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.852× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.853× | ≥1.2× faster |
| dot | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 0.875× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.893× | ≥1.2× faster |
| dot | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 0.903× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.921× | ≥1.2× faster |
| inner | 32 × 4 × 128 and 16 vectors, int64, stepped inputs | 0.961× | ≥1.2× faster |
| asarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.968× | ≥1.2× faster |
| inner | 4 × 4 × 128 and 16 vectors, int64, stepped inputs | 0.971× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.982× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.985× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.992× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.999× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.000× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.016× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.021× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.025× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.027× | ≥1.2× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.027× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.028× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.043× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.045× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.062× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.120× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.136× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.137× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.147× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.149× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.150× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 1.179× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.180× | ≥1.2× faster |

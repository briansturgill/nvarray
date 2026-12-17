# Benchmark target status

2081/2131 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:52 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.640× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.708× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.736× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.773× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.776× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.806× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.827× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.847× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.851× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.869× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.871× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.889× | ≥1.2× faster |
| asarray | 1,024 elements | 0.950× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.963× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.968× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.982× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.998× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.999× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.006× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.007× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.008× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.020× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.020× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.026× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.041× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.042× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.042× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.043× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.044× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.046× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.103× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.112× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.123× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.159× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.165× | ≥1.2× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 1.165× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.179× | ≥1.2× faster |
| Array method: ravel | 3 elements | 1.182× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

# Benchmark target status

2062/2113 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.613× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.702× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.728× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.744× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.774× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.784× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.815× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.830× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.846× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.849× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.852× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.909× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.943× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.943× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 0.963× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.982× | ≥1.2× faster |
| asarray | 1,024 elements | 0.986× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.986× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.997× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.997× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.997× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.000× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.022× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.025× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.026× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.026× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.036× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.036× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.044× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.045× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.047× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.047× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.048× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.062× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.112× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.115× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.115× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.136× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.952× | parity |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.170× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.172× | ≥1.2× faster |
| remainder | 3 elements | 1.178× | ≥1.2× faster |
| zeros | 1,024 elements | 1.185× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.998× | parity |
| Array method: ravel | 1,024 elements | 1.198× | ≥1.2× faster |

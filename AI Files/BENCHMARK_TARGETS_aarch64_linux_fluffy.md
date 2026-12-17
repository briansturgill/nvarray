# Benchmark target status

2148/2203 comparisons meet their target in the current full run.

**Run started** 2026-12-16 19:39 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 0.402× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.608× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.723× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.742× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.743× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.759× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.766× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.773× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.789× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.812× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.828× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.839× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.840× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.853× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.906× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.922× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.958× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.963× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.964× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.966× | ≥1.2× faster |
| asarray | 1,024 elements | 0.986× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.994× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.003× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.005× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.005× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.008× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.020× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.027× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.034× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.036× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.039× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.046× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.068× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.074× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.115× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.135× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.141× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.156× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.164× | ≥1.2× faster |
| zeros | 1,024 elements | 1.175× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.178× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.192× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.193× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.994× | parity |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 1.196× | ≥1.2× faster |

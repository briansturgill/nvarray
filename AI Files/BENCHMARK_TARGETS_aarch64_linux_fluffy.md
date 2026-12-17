# Benchmark target status

2132/2187 comparisons meet their target in the current full run.

**Run started** 2026-12-16 19:13 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Typed indices: take | 1,024 indices, int64 matrix, reversed 3D int64 indices | 0.394× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.611× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.724× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.732× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.749× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.750× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.769× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.774× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.780× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.788× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.836× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.841× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.841× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.857× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.905× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.944× | ≥1.2× faster |
| Output reuse: mean | 512 × 3, float64 | 0.952× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.963× | ≥1.2× faster |
| asarray | 1,024 elements | 0.965× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.976× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.976× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.977× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.995× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.999× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.017× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 1.023× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.036× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.049× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.065× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.074× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.081× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.083× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.107× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.141× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.147× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.962× | parity |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.171× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.174× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.175× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.179× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.180× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.197× | ≥1.2× faster |

# Benchmark target status

2183/2231 comparisons meet their target in the current full run.

**Run started** 2026-12-16 21:13 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.715× | ≥1.2× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 0.755× | ≥1.2× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 0.788× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.809× | ≥1.2× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 0.816× | ≥1.2× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 0.818× | ≥1.2× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 0.822× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.928× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.933× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.939× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.947× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 0.952× | ≥1.2× faster |
| asarray | 1,024 elements | 0.963× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.973× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.991× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 0.992× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.993× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.994× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.021× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.021× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.022× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.025× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.034× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.038× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.041× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.046× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 1.055× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.059× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 1.106× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.114× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 1.159× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.161× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.175× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.178× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.185× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

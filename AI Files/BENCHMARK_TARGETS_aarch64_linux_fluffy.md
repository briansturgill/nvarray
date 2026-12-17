# Benchmark target status

2178/2231 comparisons meet their target in the current full run.

**Run started** 2026-12-16 21:36 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: square | 16 × 8, float64, transposed | 0.464× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 0.606× | ≥1.2× faster |
| Output reuse: negative | 4 × 4 × 8, reversed float64 input and stepped output | 0.754× | ≥1.2× faster |
| Output reuse: absolute | 4 × 4 × 8, reversed int64 input and stepped output | 0.802× | ≥1.2× faster |
| Output reuse: positive | 4 × 4 × 8, reversed float64 input and stepped output | 0.816× | ≥1.2× faster |
| Output reuse: invert | 4 × 4 × 8, reversed bool input and stepped output | 0.821× | ≥1.2× faster |
| Output reuse: invert | 4 × 4 × 8, reversed int64 input and stepped output | 0.830× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.889× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.928× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.931× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 0.932× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.949× | ≥1.2× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 0.950× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.966× | ≥1.2× faster |
| asarray | 1,024 elements | 0.966× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.967× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.974× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.986× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.986× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.988× | ≥1.2× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 0.990× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 0.990× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.007× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.011× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.012× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.025× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.032× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.036× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.036× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 1.036× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.074× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.077× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.101× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.115× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.954× | parity |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.160× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.161× | ≥1.2× faster |
| Array method: tolist | 1,024 elements | 0.975× | parity |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.178× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.183× | ≥1.2× faster |
| sort | 16 × 64, int64, wide range, strided axis 0 | 1.185× | ≥1.2× faster |
| Output reuse: absolute | 4 × 512 × 8, reversed int64 input and stepped output | 1.187× | ≥1.2× faster |

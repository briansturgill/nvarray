# Benchmark target status

2152/2211 comparisons meet their target in the current full run.

**Run started** 2026-12-16 20:19 MST on **fluffy**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.615× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.706× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.742× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 0.743× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.747× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.756× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.771× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.785× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.808× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.810× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 4 × 8, stepped int64 input and float64 output | 0.814× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.837× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.842× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 0.891× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.912× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.946× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.946× | ≥1.2× faster |
| Overlapping slice assignment | 8 × 31, stepped int64 | 0.964× | ≥1.2× faster |
| Output reuse: sin | 4 × 512 × 8, stepped int64 input and float64 output | 0.966× | ≥1.2× faster |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Overlapping slice assignment | 128 × 31, stepped int64 | 0.972× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.985× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 0.992× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.001× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.002× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.005× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.006× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 1.007× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 1.012× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.013× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.014× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.014× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.026× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.034× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.034× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.035× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.039× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.040× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.041× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.126× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.129× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.130× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.146× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| zeros | 1,024 elements | 1.155× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.964× | parity |
| Array method: transpose | 3 elements | 1.162× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.165× | ≥1.2× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 1.170× | ≥1.2× faster |
| interp | 16 × 16, strided float64 queries, 128 samples | 1.178× | ≥1.2× faster |
| Array method: ravel | 3 elements | 1.191× | ≥1.2× faster |
| Array method: ravel | 1,024 elements | 1.198× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 1.199× | ≥1.2× faster |

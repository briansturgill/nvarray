# Benchmark target status

2083/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:36 MST on **fred**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Column-major output: divide | 16 × 8, float64, transposed | 0.618× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.704× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.762× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.763× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.785× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.804× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.834× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.848× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.851× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.852× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 0.899× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.952× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.966× | ≥1.2× faster |
| asarray | 1,024 elements | 0.967× | ≥1.2× faster |
| Column-major output: subtract | 128 × 256, float64, transposed | 0.975× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.976× | ≥1.2× faster |
| Column-major output: multiply | 128 × 256, float64, transposed | 0.983× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.994× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.004× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.010× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 1.013× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 1.019× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 1.022× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 1.033× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 1.037× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.039× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 1.045× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.048× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.051× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.060× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.072× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.089× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 1.101× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.126× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.140× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.145× | ≥1.2× faster |
| Typed indices: unravel index | 1,024 indices, strided int64 matrix, C order | 1.149× | ≥1.2× faster |
| in-place power | 3 elements | 1.166× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.981× | parity |

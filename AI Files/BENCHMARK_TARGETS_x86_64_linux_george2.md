# Benchmark target status

2068/2125 comparisons meet their target in the current full run.

**Run started** 2026-12-16 17:33 MST on **george2**

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 0.500× | ≥1.2× faster |
| Column-major output: divide | 16 × 8, float64, transposed | 0.682× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.763× | ≥1.2× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 0.767× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 0.822× | ≥1.2× faster |
| Column-major output: floor | 128 × 256, float64, transposed | 0.826× | ≥1.2× faster |
| Column-major output: logical xor | 16 × 8, float64, transposed | 0.826× | ≥1.2× faster |
| Column-major output: equal | 128 × 256, float64, transposed | 0.835× | ≥1.2× faster |
| Column-major output: not equal | 128 × 256, float64, transposed | 0.836× | ≥1.2× faster |
| Column-major output: greater | 128 × 256, float64, transposed | 0.838× | ≥1.2× faster |
| Column-major output: greater equal | 128 × 256, float64, transposed | 0.839× | ≥1.2× faster |
| Column-major output: less equal | 128 × 256, float64, transposed | 0.844× | ≥1.2× faster |
| Column-major output: less | 128 × 256, float64, transposed | 0.856× | ≥1.2× faster |
| Column-major output: logical or | 16 × 8, float64, transposed | 0.873× | ≥1.2× faster |
| Column-major output: floor | 16 × 8, float64, transposed | 0.885× | ≥1.2× faster |
| Column-major output: invert | 16 × 8, int64, transposed | 0.894× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.905× | ≥1.2× faster |
| Column-major output: absolute | 16 × 8, float64, transposed | 0.908× | ≥1.2× faster |
| Column-major output: negative | 128 × 256, float64, transposed | 0.928× | ≥1.2× faster |
| Column-major output: logical and | 16 × 8, float64, transposed | 0.933× | ≥1.2× faster |
| Column-major output: negative | 16 × 8, float64, transposed | 0.946× | ≥1.2× faster |
| asarray | 1,024 elements | 0.951× | ≥1.2× faster |
| Column-major output: absolute | 128 × 256, float64, transposed | 0.961× | ≥1.2× faster |
| Column-major output: square | 16 × 8, float64, transposed | 0.967× | ≥1.2× faster |
| Column-major output: add | 128 × 256, int64, transposed | 0.973× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.973× | ≥1.2× faster |
| Column-major output: square | 128 × 256, float64, transposed | 0.979× | ≥1.2× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 0.983× | ≥1.2× faster |
| Column-major output: invert | 128 × 256, int64, transposed | 0.988× | ≥1.2× faster |
| divmod | 1,024 elements | 1.002× | ≥1.2× faster |
| Column-major output: sqrt | 16 × 8, float64, transposed | 1.005× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.007× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.008× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.009× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.025× | ≥1.2× faster |
| Column-major output: bitwise xor | 128 × 256, int64, transposed | 1.027× | ≥1.2× faster |
| Column-major output: bitwise or | 128 × 256, int64, transposed | 1.028× | ≥1.2× faster |
| Column-major output: bitwise and | 128 × 256, int64, transposed | 1.030× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.052× | ≥1.2× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 1.072× | ≥1.2× faster |
| Column-major output: add | 16 × 8, float64, transposed | 1.072× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.082× | ≥1.2× faster |
| Strided predicates: signbit | 128 × 256, float64, transposed, column-major output | 1.101× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.123× | ≥1.2× faster |
| Strided predicates: isposinf | 128 × 256, float64, transposed, column-major output | 1.126× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.129× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.130× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.130× | ≥1.2× faster |
| Typed indices: repeat | 1,024 indices, int64 vector, strided int64 counts | 1.136× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.138× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.138× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.156× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.179× | ≥1.2× faster |
| Column-major output: multiply | 16 × 8, float64, transposed | 1.181× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.185× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |
| Output reuse: sqrt | 512 × 3, float64 | 1.199× | ≥1.2× faster |

# Benchmark target status

2039/2053 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Strided predicates: isfinite | 128 × 256, float64, transposed | 0.300× | ≥1.2× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 0.866× | ≥1.2× faster |
| asarray | 1,024 elements | 0.964× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Strided predicates: isfinite | 16 × 8, float64, transposed | 0.980× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.950× | parity |
| Arguments: astype copy | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.175× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.177× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.182× | ≥1.2× faster |
| zeros | 1,024 elements | 1.199× | ≥1.2× faster |

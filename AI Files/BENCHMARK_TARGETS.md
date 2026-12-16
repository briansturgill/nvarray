# Benchmark target status

2047/2065 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 0.770× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 0.775× | ≥1.2× faster |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 0.896× | ≥1.2× faster |
| asarray | 1,024 elements | 0.964× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 0.968× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.101× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.135× | ≥1.2× faster |
| Strided predicates: isneginf | 128 × 256, float64, transposed, column-major output | 1.139× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.158× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.173× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.179× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.185× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.989× | parity |

# Benchmark target status

2027/2041 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Order queries: searchsorted | 4,096 int64 values, 32 × 32 queries, strided | 0.894× | ≥1.2× faster |
| asarray | 1,024 elements | 0.964× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.105× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.107× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.119× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.122× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.159× | ≥1.2× faster |
| Array method: ravel | 1,024 elements | 1.168× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.171× | ≥1.2× faster |
| zeros | 1,024 elements | 1.189× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.192× | ≥1.2× faster |

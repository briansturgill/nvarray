# Benchmark target status

1978/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.953× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.966× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.068× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.105× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.131× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.154× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.178× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.181× | ≥1.2× faster |
| zeros | 1,024 elements | 1.183× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.190× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.190× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.946× | small creation: ≤1.05× slower |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.192× | ≥1.2× faster |

# Benchmark target status

2018/2033 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.965× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.062× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.096× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.105× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.122× | ≥1.2× faster |
| Array method: tolist | 3 elements | 0.960× | parity |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.179× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.191× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.993× | parity |
| Arguments: asarray copy | 8 × 3, float64 | 1.192× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.951× | small creation: ≤1.05× slower |

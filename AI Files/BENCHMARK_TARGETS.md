# Benchmark target status

1983/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.949× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.120× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.143× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.143× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.166× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.173× | ≥1.2× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 0.984× | parity |
| Array method: ravel | 3 elements | 1.192× | ≥1.2× faster |
| zeros | 1,024 elements | 1.198× | ≥1.2× faster |

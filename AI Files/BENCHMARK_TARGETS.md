# Benchmark target status

1977/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.957× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.957× | ≥1.2× faster |
| zeros | 1,024 elements | 1.011× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.022× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.111× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.129× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.136× | ≥1.2× faster |
| power | 1,024 elements | 1.137× | ≥1.2× faster |
| pow | 1,024 elements | 1.142× | ≥1.2× faster |
| nvarray | 1,024 elements | 1.150× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.153× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.160× | ≥1.2× faster |
| concatenate | 3 elements | 1.187× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.950× | small creation: ≤1.05× slower |

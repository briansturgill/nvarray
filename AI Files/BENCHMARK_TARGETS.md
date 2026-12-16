# Benchmark target status

1998/2011 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.986× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.993× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.083× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.950× | parity |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.168× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.180× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.189× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.993× | parity |

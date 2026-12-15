# Benchmark target status

1980/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.971× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.086× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.120× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.148× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.160× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.162× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| interp | 1,024 elements | 1.174× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.184× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.186× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

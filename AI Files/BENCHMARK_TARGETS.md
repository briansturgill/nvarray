# Benchmark target status

1994/2011 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: nanmax across rows | 512 × 64, float64 | 0.324× | ≥1.2× faster |
| 2D repeat, axis 1 | 48 × 64, count 2 | 0.396× | ≥1.2× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 0.480× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.957× | ≥1.2× faster |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| log | 3 elements | 1.045× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D repeat, axis 1 | 8 × 12, count 2 | 1.086× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.113× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.959× | parity |
| Array method: reshape | 1,024 elements | 1.160× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.174× | ≥1.2× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 0.999× | parity |

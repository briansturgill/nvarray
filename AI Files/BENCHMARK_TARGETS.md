# Benchmark target status

1983/2009 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether the 1.2× target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.971× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| zeros | 1,024 elements | 1.048× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.109× | ≥1.2× faster |
| power | 1,024 elements | 1.118× | ≥1.2× faster |
| pow | 1,024 elements | 1.119× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.133× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.140× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 0.958× | parity |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.156× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.162× | ≥1.2× faster |
| nvarray | 1,024 elements | 1.167× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.169× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 1.181× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 1.183× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.190× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.195× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.996× | parity |
| Array protocol: len | 3 int64 elements | 0.998× | parity |

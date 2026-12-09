# Benchmark target status

1987/2009 comparisons meet their target across 3 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Byte/list export target: parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether the 1.2× target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.950× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.954× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 1.002× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.037× | ≥1.2× faster |
| zeros | 1,024 elements | 1.045× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.078× | ≥1.2× faster |
| power | 1,024 elements | 1.107× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| pow | 1,024 elements | 1.117× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.117× | ≥1.2× faster |
| nvarray | 1,024 elements | 1.118× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.126× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.162× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.164× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.177× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.177× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.187× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.194× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1.197× | ≥1.2× faster |

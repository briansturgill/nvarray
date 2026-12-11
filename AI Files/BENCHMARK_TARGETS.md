# Benchmark target status

1978/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.929× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.957× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.959× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| fabs | 3 elements | 1.065× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.091× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.104× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1.167× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.167× | ≥1.2× faster |
| asarray | 3 elements | 0.929× | small creation: ≤1.05× slower |
| Array method: transpose | 1,024 elements | 1.181× | ≥1.2× faster |
| ceil | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1.184× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.199× | ≥1.2× faster |

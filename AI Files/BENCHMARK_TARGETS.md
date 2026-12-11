# Benchmark target status

1976/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| flip | 1,024 elements | 0.777× | ≥1.2× faster |
| asarray | 1,024 elements | 0.956× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| zeros | 1,024 elements | 1.012× | ≥1.2× faster |
| fromiter | 3 elements | 1.018× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.037× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.079× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.104× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.141× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.145× | ≥1.2× faster |
| nvarray | 1,024 elements | 1.150× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.160× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.167× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.186× | ≥1.2× faster |
| fromiter | 1,024 elements | 1.194× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.950× | small creation: ≤1.05× slower |
| Array protocol: len | 3 int64 elements | 0.998× | parity |

# Benchmark target status

1984/2009 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.940× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.952× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.021× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.103× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| zeros | 1,024 elements | 1.120× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.125× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.128× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.130× | ≥1.2× faster |
| hypot | 1,024 elements | 1.142× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.158× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.164× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 1.165× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 1.168× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.175× | ≥1.2× faster |
| asarray | 3 elements | 0.934× | small creation: ≤1.05× slower |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.178× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 1.194× | ≥1.2× faster |
| Array method: tobytes | 1,024 elements | 0.997× | parity |
| ascontiguousarray | 3 elements | 0.952× | small creation: ≤1.05× slower |

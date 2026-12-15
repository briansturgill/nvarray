# Benchmark target status

1972/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.939× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.952× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 0.955× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.957× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.000× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.083× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1.091× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| exp | 1,024 elements | 1.114× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.119× | ≥1.2× faster |
| log1p | 1,024 elements | 1.121× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.136× | ≥1.2× faster |
| left shift | 1,024 elements | 1.157× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.176× | ≥1.2× faster |
| asarray | 3 elements | 0.945× | small creation: ≤1.05× slower |
| integer remainder | 1,024 elements, int64 | 1.198× | ≥1.2× faster |

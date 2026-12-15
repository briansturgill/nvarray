# Benchmark target status

1972/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.927× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.968× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.979× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.053× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.075× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1.091× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.091× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.136× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.136× | ≥1.2× faster |
| exp | 1,024 elements | 1.143× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1.150× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.175× | ≥1.2× faster |
| asarray | 3 elements | 0.933× | small creation: ≤1.05× slower |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1.176× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 1.182× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.193× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.996× | parity |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 1.197× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

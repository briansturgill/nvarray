# Benchmark target status

1927/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| fmin.different | 1,024 elements | 0.531× | ≥1.2× faster |
| fmin | 1,024 elements | 0.554× | ≥1.2× faster |
| fmax | 1,024 elements | 0.562× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.594× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.615× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.620× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.702× | ≥1.2× faster |
| minimum | 1,024 elements | 0.708× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.709× | ≥1.2× faster |
| true divide | 1,024 elements | 0.712× | ≥1.2× faster |
| maximum | 1,024 elements | 0.741× | ≥1.2× faster |
| divide | 1,024 elements | 0.752× | ≥1.2× faster |
| ptp | 1,024 elements | 0.772× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.801× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.849× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.853× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.861× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.912× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.964× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.010× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.020× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.021× | ≥1.2× faster |
| sqrt out | 512 elements | 1.043× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.067× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 1.070× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.079× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.090× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.090× | ≥1.2× faster |
| zeros | 1,024 elements | 1.105× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.119× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.125× | ≥1.2× faster |
| bincount | 1,024 elements | 1.128× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.138× | ≥1.2× faster |
| sign | 1,024 elements | 1.141× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 1.145× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.149× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.149× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 1.151× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.155× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.155× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 1.155× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.160× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.160× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.160× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.160× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.160× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 1.165× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 1.174× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 1.178× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.183× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.184× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| Array method: prod | 1,024 elements | 1.188× | ≥1.2× faster |
| Output reuse: negative | 512 × 3, float64 | 1.190× | ≥1.2× faster |
| interp | 1,024 elements | 1.191× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.192× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.192× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.197× | ≥1.2× faster |
| logical and | 1,024 elements | 1.200× | ≥1.2× faster |

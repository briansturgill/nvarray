# Benchmark target status

1920/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| fmin.different | 1,024 elements | 0.536× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.544× | ≥1.2× faster |
| fmin | 1,024 elements | 0.546× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.552× | ≥1.2× faster |
| fmax | 1,024 elements | 0.561× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.576× | ≥1.2× faster |
| maximum | 1,024 elements | 0.648× | ≥1.2× faster |
| minimum | 1,024 elements | 0.673× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.678× | ≥1.2× faster |
| divide | 1,024 elements | 0.712× | ≥1.2× faster |
| true divide | 1,024 elements | 0.732× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.734× | ≥1.2× faster |
| ptp | 1,024 elements | 0.762× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.798× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.806× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.815× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.843× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.848× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| sqrt out | 512 elements | 1.022× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.031× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 1.031× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.043× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.046× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 1.066× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.082× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.100× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.106× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 1.111× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.111× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.118× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.119× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.120× | ≥1.2× faster |
| bincount | 1,024 elements | 1.121× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.125× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 1.128× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 1.131× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 1.134× | ≥1.2× faster |
| zeros | 1,024 elements | 1.144× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.145× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.145× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.146× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.149× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.152× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.153× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.154× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.154× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.154× | ≥1.2× faster |
| logical and | 1,024 elements | 1.160× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.167× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| interp | 1,024 elements | 1.167× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.173× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.176× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.178× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.178× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.178× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.179× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.183× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| sign | 1,024 elements | 1.189× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1.192× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1.192× | ≥1.2× faster |
| power | 1,024 elements | 1.194× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.996× | parity |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.196× | ≥1.2× faster |

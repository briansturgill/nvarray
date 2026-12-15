# Benchmark target status

1920/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| fmin.different | 1,024 elements | 0.537× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.538× | ≥1.2× faster |
| fmin | 1,024 elements | 0.552× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.552× | ≥1.2× faster |
| fmax | 1,024 elements | 0.602× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.604× | ≥1.2× faster |
| divide | 1,024 elements | 0.677× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.682× | ≥1.2× faster |
| maximum | 1,024 elements | 0.690× | ≥1.2× faster |
| minimum | 1,024 elements | 0.699× | ≥1.2× faster |
| true divide | 1,024 elements | 0.717× | ≥1.2× faster |
| ptp | 1,024 elements | 0.765× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.785× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.787× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.824× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.832× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.833× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.868× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.932× | ≥1.2× faster |
| asarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.005× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.020× | ≥1.2× faster |
| sqrt out | 512 elements | 1.020× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.032× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 1.042× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.045× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.854× | small creation: ≤1.05× slower |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 1.078× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.090× | ≥1.2× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 1.100× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.101× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.102× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 1.103× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.112× | ≥1.2× faster |
| sign | 1,024 elements | 1.115× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.119× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.119× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.120× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.120× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.120× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.124× | ≥1.2× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.125× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.128× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| bincount | 1,024 elements | 1.146× | ≥1.2× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 1.147× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.148× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.148× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 1.148× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.151× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.161× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.161× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.162× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 1.169× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.170× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.172× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.172× | ≥1.2× faster |
| Array method: prod | 1,024 elements | 1.173× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| logical and | 1,024 elements | 1.178× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.178× | ≥1.2× faster |
| Array method: tolist | 3 elements | 0.986× | parity |
| interp | 1,024 elements | 1.184× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.187× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.190× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.190× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1.192× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.197× | ≥1.2× faster |

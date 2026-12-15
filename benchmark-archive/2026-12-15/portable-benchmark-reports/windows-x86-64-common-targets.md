# Benchmark target status

1819/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.236× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.246× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.253× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.263× | ≥1.2× faster |
| minimum | 1,024 elements | 0.265× | ≥1.2× faster |
| maximum | 1,024 elements | 0.279× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.279× | ≥1.2× faster |
| argmin | 1,024 elements | 0.282× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.287× | ≥1.2× faster |
| ceil | 1,024 elements | 0.317× | ≥1.2× faster |
| argmax | 1,024 elements | 0.349× | ≥1.2× faster |
| floor | 1,024 elements | 0.398× | ≥1.2× faster |
| fmax | 1,024 elements | 0.398× | ≥1.2× faster |
| rint | 1,024 elements | 0.410× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.422× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.430× | ≥1.2× faster |
| fmin | 1,024 elements | 0.445× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.452× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.455× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.458× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.493× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.500× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.505× | ≥1.2× faster |
| trunc | 1,024 elements | 0.507× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.511× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.513× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.561× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.572× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.603× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.613× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.656× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.659× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.660× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.667× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.676× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.681× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.697× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.710× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.717× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.719× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.727× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.727× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 0.734× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.741× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.755× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.762× | ≥1.2× faster |
| sign | 1,024 elements | 0.773× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.797× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.797× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.800× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.802× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.827× | ≥1.2× faster |
| equal | 1,024 elements | 0.828× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.831× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.831× | ≥1.2× faster |
| not equal | 1,024 elements | 0.831× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.831× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.840× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.845× | ≥1.2× faster |
| around | 1,024 elements | 0.847× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.857× | ≥1.2× faster |
| round | 1,024 elements | 0.867× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.871× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.876× | ≥1.2× faster |
| logical or | 1,024 elements | 0.879× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.881× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.882× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.888× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.890× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.895× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.896× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.908× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.909× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.911× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.918× | ≥1.2× faster |
| divide | 1,024 elements | 0.922× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.925× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 0.925× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.926× | ≥1.2× faster |
| logical and | 1,024 elements | 0.927× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.929× | ≥1.2× faster |
| true divide | 1,024 elements | 0.931× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 0.940× | ≥1.2× faster |
| sqrt out | 512 elements | 0.941× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.949× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.956× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.956× | ≥1.2× faster |
| log10 | 1,024 elements | 0.958× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 0.958× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.958× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.960× | ≥1.2× faster |
| log | 1,024 elements | 0.963× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.969× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.971× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.974× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.975× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.976× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.977× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.978× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.978× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.978× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 0.979× | ≥1.2× faster |
| asarray | 1,024 elements | 0.979× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.984× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.987× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 0.989× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.990× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.992× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.993× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| arctan | 1,024 elements | 1.009× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.010× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.010× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.012× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.016× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.018× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.022× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.023× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 1.023× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.026× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 1.030× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.031× | ≥1.2× faster |
| log1p | 1,024 elements | 1.041× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.046× | ≥1.2× faster |
| divmod | 1,024 elements | 1.048× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.054× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.061× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| ptp | 1,024 elements | 1.079× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.080× | ≥1.2× faster |
| isnan | 1,024 elements | 1.081× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.083× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.083× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.083× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.084× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.086× | ≥1.2× faster |
| hypot | 1,024 elements | 1.095× | ≥1.2× faster |
| less | 1,024 elements | 1.097× | ≥1.2× faster |
| greater | 1,024 elements | 1.098× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.100× | ≥1.2× faster |
| logical not | 1,024 elements | 1.101× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 1.112× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.115× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.120× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.122× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.124× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.125× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.126× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.127× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.129× | ≥1.2× faster |
| exp | 1,024 elements | 1.136× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.136× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.137× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.153× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 1.157× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1.162× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.162× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.163× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.169× | ≥1.2× faster |
| sin out | 512 elements | 1.172× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 1.182× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.188× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.191× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.192× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.194× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.194× | ≥1.2× faster |
| left shift | 1,024 elements | 1.195× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.197× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 1.199× | ≥1.2× faster |

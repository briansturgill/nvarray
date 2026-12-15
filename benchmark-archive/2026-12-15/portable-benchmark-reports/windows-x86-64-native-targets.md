# Benchmark target status

1910/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: logical not | 512 × 3, float64 | 0.784× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.804× | ≥1.2× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.816× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.822× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.875× | ≥1.2× faster |
| less equal | 1,024 elements | 0.906× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.921× | ≥1.2× faster |
| not equal | 1,024 elements | 0.925× | ≥1.2× faster |
| log | 1,024 elements | 0.926× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.930× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.932× | ≥1.2× faster |
| equal | 1,024 elements | 0.933× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.937× | ≥1.2× faster |
| divide | 1,024 elements | 0.937× | ≥1.2× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 0.950× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.959× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.961× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 0.971× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.972× | ≥1.2× faster |
| less | 1,024 elements | 0.974× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.974× | ≥1.2× faster |
| true divide | 1,024 elements | 0.974× | ≥1.2× faster |
| greater | 1,024 elements | 0.975× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.977× | ≥1.2× faster |
| log10 | 1,024 elements | 0.977× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.978× | ≥1.2× faster |
| asarray | 1,024 elements | 0.979× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.979× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.984× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.986× | ≥1.2× faster |
| greater equal | 1,024 elements | 0.989× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.000× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.000× | ≥1.2× faster |
| random.rand | 1,024 elements | 1.000× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.014× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.019× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.020× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.023× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.028× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.031× | ≥1.2× faster |
| arctan | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.035× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.038× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.041× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.046× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.053× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.060× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.062× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.064× | ≥1.2× faster |
| log1p | 1,024 elements | 1.068× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.073× | ≥1.2× faster |
| divmod | 1,024 elements | 1.074× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.075× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.081× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.086× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.088× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.090× | ≥1.2× faster |
| hypot | 1,024 elements | 1.101× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.119× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.120× | ≥1.2× faster |
| interp | 1,024 elements | 1.127× | ≥1.2× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1.133× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.135× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.135× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.137× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.152× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.157× | ≥1.2× faster |
| logical not | 1,024 elements | 1.171× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.176× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.181× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.182× | ≥1.2× faster |
| exp | 1,024 elements | 1.183× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 1.189× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.191× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.194× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.195× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.198× | ≥1.2× faster |

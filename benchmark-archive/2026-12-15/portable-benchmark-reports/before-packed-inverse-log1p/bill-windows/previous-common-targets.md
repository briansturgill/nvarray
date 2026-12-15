# Benchmark target status

1816/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| argmin | 1,024 elements | 0.269× | ≥1.2× faster |
| minimum | 1,024 elements | 0.274× | ≥1.2× faster |
| maximum | 1,024 elements | 0.294× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.312× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.321× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.322× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.325× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.334× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.341× | ≥1.2× faster |
| floor | 1,024 elements | 0.351× | ≥1.2× faster |
| argmax | 1,024 elements | 0.354× | ≥1.2× faster |
| ceil | 1,024 elements | 0.397× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.405× | ≥1.2× faster |
| trunc | 1,024 elements | 0.417× | ≥1.2× faster |
| fmax | 1,024 elements | 0.433× | ≥1.2× faster |
| fmin | 1,024 elements | 0.442× | ≥1.2× faster |
| rint | 1,024 elements | 0.474× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.505× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.505× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.512× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.516× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.532× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.538× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.550× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.579× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.593× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.611× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.616× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.636× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.657× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.672× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.684× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.689× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.727× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.732× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.733× | ≥1.2× faster |
| logical and | 1,024 elements | 0.753× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.755× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.765× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 0.778× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.791× | ≥1.2× faster |
| equal | 1,024 elements | 0.792× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.794× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.801× | ≥1.2× faster |
| isinf | 1,024 elements | 0.801× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.810× | ≥1.2× faster |
| not equal | 1,024 elements | 0.814× | ≥1.2× faster |
| sign | 1,024 elements | 0.820× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.822× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.823× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.824× | ≥1.2× faster |
| log1p | 1,024 elements | 0.828× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.831× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.839× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.841× | ≥1.2× faster |
| logical or | 1,024 elements | 0.846× | ≥1.2× faster |
| isnan | 1,024 elements | 0.848× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.856× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.857× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.860× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.860× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.860× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.864× | ≥1.2× faster |
| true divide | 1,024 elements | 0.874× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.875× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.878× | ≥1.2× faster |
| arctan | 1,024 elements | 0.908× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| round | 1,024 elements | 0.915× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.917× | ≥1.2× faster |
| divide | 1,024 elements | 0.922× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.923× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 0.925× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| sqrt out | 512 elements | 0.929× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.930× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.932× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.933× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.940× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.941× | ≥1.2× faster |
| log | 1,024 elements | 0.941× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.946× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.949× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.955× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.956× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.956× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.956× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.957× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.960× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.961× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 0.966× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.966× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.968× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.971× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.976× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.977× | ≥1.2× faster |
| asarray | 1,024 elements | 0.979× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 0.979× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.982× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.984× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.987× | ≥1.2× faster |
| divmod | 1,024 elements | 0.991× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.993× | ≥1.2× faster |
| around | 1,024 elements | 0.999× | ≥1.2× faster |
| log10 | 1,024 elements | 0.999× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.000× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.000× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.000× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.006× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 1.009× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.014× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.020× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.021× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.026× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.026× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.028× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.031× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.031× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.041× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.044× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1.045× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.046× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.046× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.051× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.051× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 1.052× | ≥1.2× faster |
| signbit | 1,024 elements | 1.061× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.077× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.077× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.077× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.079× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.082× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.084× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.086× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.086× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.087× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.090× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 1.094× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.097× | ≥1.2× faster |
| ptp | 1,024 elements | 1.098× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.099× | ≥1.2× faster |
| greater | 1,024 elements | 1.101× | ≥1.2× faster |
| hypot | 1,024 elements | 1.101× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.102× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.102× | ≥1.2× faster |
| less | 1,024 elements | 1.104× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.109× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.111× | ≥1.2× faster |
| bincount | 1,024 elements | 1.114× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.114× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.118× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.124× | ≥1.2× faster |
| logical not | 1,024 elements | 1.124× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.127× | ≥1.2× faster |
| exp | 1,024 elements | 1.127× | ≥1.2× faster |
| interp | 1,024 elements | 1.131× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.137× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.147× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.149× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.169× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.170× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.170× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.178× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.188× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.193× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.193× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.996× | parity |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1.197× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.197× | ≥1.2× faster |

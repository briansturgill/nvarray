# Benchmark target status

1805/2009 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether the 1.2× target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 0.529× | ≥1.2× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 0.562× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.571× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 0.583× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.630× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.645× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.647× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.657× | ≥1.2× faster |
| Output reuse: prod | 512 × 3, float64 | 0.661× | ≥1.2× faster |
| Arguments: prod dtype | 512 × 3, float64 | 0.695× | ≥1.2× faster |
| Output reuse: all | 512 × 3, float64 | 0.696× | ≥1.2× faster |
| arctan | 1,024 elements | 0.706× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 0.714× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.717× | ≥1.2× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 0.740× | ≥1.2× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 0.745× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.749× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.764× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.771× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.774× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.774× | ≥1.2× faster |
| greater | 1,024 elements | 0.786× | ≥1.2× faster |
| Output reuse: any | 512 × 3, float64 | 0.788× | ≥1.2× faster |
| Output reuse: ptp | 512 × 3, float64 | 0.802× | ≥1.2× faster |
| Output reuse: amin | 512 × 3, float64 | 0.804× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.810× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.819× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.827× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.830× | ≥1.2× faster |
| bincount | 1,024 elements | 0.831× | ≥1.2× faster |
| Output reuse: amax | 512 × 3, float64 | 0.842× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.842× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.842× | ≥1.2× faster |
| greater equal | 1,024 elements | 0.843× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.846× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.847× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.850× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 0.850× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 0.861× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.861× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.863× | ≥1.2× faster |
| less | 1,024 elements | 0.867× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.870× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 0.872× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.875× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.729× | parity |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.875× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.876× | ≥1.2× faster |
| equal | 1,024 elements | 0.877× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.878× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.880× | ≥1.2× faster |
| divide | 1,024 elements | 0.886× | ≥1.2× faster |
| divmod | 1,024 elements | 0.891× | ≥1.2× faster |
| not equal | 1,024 elements | 0.891× | ≥1.2× faster |
| sinh | 1,024 elements | 0.895× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.899× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.906× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 0.911× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.911× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.911× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.912× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.912× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.912× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.913× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.916× | ≥1.2× faster |
| true divide | 1,024 elements | 0.919× | ≥1.2× faster |
| less equal | 1,024 elements | 0.920× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.923× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.926× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.929× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.938× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.940× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 0.940× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 0.946× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.949× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 0.957× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 0.958× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.960× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.960× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 0.963× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 0.963× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.964× | ≥1.2× faster |
| asarray | 1,024 elements | 0.965× | ≥1.2× faster |
| arcsinh | 1,024 elements | 0.970× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 0.970× | ≥1.2× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 0.972× | ≥1.2× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 0.979× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.984× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.987× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.987× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 0.988× | ≥1.2× faster |
| sin out | 512 elements | 0.988× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.990× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 0.991× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 0.991× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.995× | ≥1.2× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.995× | ≥1.2× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 1.000× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.000× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.003× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 1.004× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.006× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.006× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.009× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.009× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.011× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 1.012× | ≥1.2× faster |
| log1p | 1,024 elements | 1.012× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 1.014× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.015× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.017× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.018× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.022× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.022× | ≥1.2× faster |
| exp | 1,024 elements | 1.026× | ≥1.2× faster |
| tan | 1,024 elements | 1.029× | ≥1.2× faster |
| logical not | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.033× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.035× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.038× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.038× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.041× | ≥1.2× faster |
| hypot | 1,024 elements | 1.042× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.048× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.052× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.056× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.060× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.062× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.064× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.065× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.067× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.071× | ≥1.2× faster |
| pow | 1,024 elements | 1.076× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.078× | ≥1.2× faster |
| power | 1,024 elements | 1.079× | ≥1.2× faster |
| log10 | 3 elements | 1.082× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.092× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.092× | ≥1.2× faster |
| interp | 1,024 elements | 1.093× | ≥1.2× faster |
| arccos | 1,024 elements | 1.095× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.095× | ≥1.2× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 1.098× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 1.100× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.102× | ≥1.2× faster |
| cos | 1,024 elements | 1.104× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.109× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 1.109× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.110× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.111× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.112× | ≥1.2× faster |
| log2 | 1,024 elements | 1.112× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.115× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.116× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.117× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.119× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 1.122× | ≥1.2× faster |
| isinf | 1,024 elements | 1.122× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.123× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 1.125× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.130× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.130× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.132× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.133× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.135× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.137× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.137× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.138× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 1.140× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1.140× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.141× | ≥1.2× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1.143× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.145× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1.150× | ≥1.2× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.154× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.156× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.161× | ≥1.2× faster |
| logical and | 1,024 elements | 1.161× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.968× | parity |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.164× | ≥1.2× faster |
| integer multiply | 1,024 elements, int64 | 1.166× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.167× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.169× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.169× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 1.174× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.183× | ≥1.2× faster |
| integer minimum | 1,024 elements, int64 | 1.185× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1.186× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.188× | ≥1.2× faster |
| fmin | 1,024 elements | 1.190× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.191× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.194× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.196× | ≥1.2× faster |
| Array method: prod | 1,024 elements | 1.197× | ≥1.2× faster |
| Array method: tobytes | 3 elements | 0.998× | parity |
| sin | 1,024 elements | 1.200× | ≥1.2× faster |

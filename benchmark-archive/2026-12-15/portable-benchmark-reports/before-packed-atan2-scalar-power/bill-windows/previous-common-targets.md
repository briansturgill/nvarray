# Benchmark target status

1818/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| argmin | 1,024 elements | 0.258× | ≥1.2× faster |
| minimum | 1,024 elements | 0.271× | ≥1.2× faster |
| maximum | 1,024 elements | 0.277× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.299× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.306× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.323× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.335× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.345× | ≥1.2× faster |
| argmax | 1,024 elements | 0.347× | ≥1.2× faster |
| ceil | 1,024 elements | 0.355× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.357× | ≥1.2× faster |
| rint | 1,024 elements | 0.398× | ≥1.2× faster |
| floor | 1,024 elements | 0.406× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.418× | ≥1.2× faster |
| fmax | 1,024 elements | 0.434× | ≥1.2× faster |
| fmin | 1,024 elements | 0.441× | ≥1.2× faster |
| trunc | 1,024 elements | 0.446× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.500× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.500× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.503× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.507× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.520× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.527× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.538× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.554× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.555× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.568× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.595× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.618× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.646× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.647× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.660× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.680× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.682× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.688× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.692× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.705× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 0.743× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.751× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.756× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.759× | ≥1.2× faster |
| logical and | 1,024 elements | 0.760× | ≥1.2× faster |
| sign | 1,024 elements | 0.761× | ≥1.2× faster |
| true divide | 1,024 elements | 0.763× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.788× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.790× | ≥1.2× faster |
| equal | 1,024 elements | 0.797× | ≥1.2× faster |
| not equal | 1,024 elements | 0.802× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.813× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.819× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.824× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.827× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.832× | ≥1.2× faster |
| logical or | 1,024 elements | 0.837× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.841× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.846× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.849× | ≥1.2× faster |
| round | 1,024 elements | 0.860× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.865× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.868× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.868× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.870× | ≥1.2× faster |
| around | 1,024 elements | 0.871× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.889× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.902× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 0.916× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.921× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.924× | ≥1.2× faster |
| divide | 1,024 elements | 0.928× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.931× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.932× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.935× | ≥1.2× faster |
| sqrt out | 512 elements | 0.940× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.940× | ≥1.2× faster |
| log | 1,024 elements | 0.941× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.948× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.951× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.955× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.955× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 0.963× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.968× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.968× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 0.969× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.969× | ≥1.2× faster |
| log10 | 1,024 elements | 0.971× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 0.973× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.977× | ≥1.2× faster |
| asarray | 1,024 elements | 0.984× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.985× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.985× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.989× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 0.997× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.000× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.000× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.000× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 1.011× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.012× | ≥1.2× faster |
| random.rand | 1,024 elements | 1.013× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.015× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.017× | ≥1.2× faster |
| arctan | 1,024 elements | 1.018× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.019× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 1.024× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.029× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.029× | ≥1.2× faster |
| divmod | 1,024 elements | 1.030× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.031× | ≥1.2× faster |
| bincount | 1,024 elements | 1.040× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.041× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.043× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.043× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.043× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.044× | ≥1.2× faster |
| log1p | 1,024 elements | 1.051× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.054× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.054× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.055× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.056× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.057× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1.058× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.059× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.061× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.067× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.074× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.075× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.081× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.083× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.085× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 1.086× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 1.086× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.088× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.091× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.093× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.095× | ≥1.2× faster |
| isinf | 1,024 elements | 1.096× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.099× | ≥1.2× faster |
| isnan | 1,024 elements | 1.101× | ≥1.2× faster |
| Array method: tobytes | 1,024 elements | 0.918× | parity |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.104× | ≥1.2× faster |
| exp | 1,024 elements | 1.105× | ≥1.2× faster |
| greater | 1,024 elements | 1.105× | ≥1.2× faster |
| logical not | 1,024 elements | 1.106× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1.106× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.107× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.108× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.109× | ≥1.2× faster |
| less | 1,024 elements | 1.110× | ≥1.2× faster |
| hypot | 1,024 elements | 1.110× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.122× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.123× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.130× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| interp | 1,024 elements | 1.136× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.137× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 1.140× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.146× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.158× | ≥1.2× faster |
| amin | 1,024 elements | 1.169× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.170× | ≥1.2× faster |
| amax | 1,024 elements | 1.170× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.171× | ≥1.2× faster |
| ptp | 1,024 elements | 1.186× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.186× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.190× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.194× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 1.196× | ≥1.2× faster |

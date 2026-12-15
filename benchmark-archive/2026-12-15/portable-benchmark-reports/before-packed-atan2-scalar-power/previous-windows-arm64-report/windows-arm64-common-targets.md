# Benchmark target status

1804/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| minimum | 1,024 elements | 0.242× | ≥1.2× faster |
| maximum | 1,024 elements | 0.265× | ≥1.2× faster |
| argmin | 1,024 elements | 0.297× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.305× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.309× | ≥1.2× faster |
| argmax | 1,024 elements | 0.349× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.367× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.373× | ≥1.2× faster |
| fmax | 1,024 elements | 0.389× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.410× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.415× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.417× | ≥1.2× faster |
| trunc | 1,024 elements | 0.426× | ≥1.2× faster |
| rint | 1,024 elements | 0.429× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.433× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.451× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.458× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.459× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.471× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.478× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.489× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.492× | ≥1.2× faster |
| fmin | 1,024 elements | 0.494× | ≥1.2× faster |
| right shift | 1,024 elements | 0.502× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.524× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.524× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.528× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.529× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.538× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.540× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.546× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.554× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.558× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.578× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.580× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.586× | ≥1.2× faster |
| ptp | 1,024 elements | 0.588× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.598× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.609× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.614× | ≥1.2× faster |
| isinf | 1,024 elements | 0.624× | ≥1.2× faster |
| isnan | 1,024 elements | 0.627× | ≥1.2× faster |
| Output reuse: copysign | 512 × 3, float64 | 0.640× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.650× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.659× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.671× | ≥1.2× faster |
| copysign | 1,024 elements | 0.671× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.672× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.673× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.674× | ≥1.2× faster |
| left shift | 1,024 elements | 0.697× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.699× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.715× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.716× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.727× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.731× | ≥1.2× faster |
| amax | 1,024 elements | 0.734× | ≥1.2× faster |
| divmod | 1,024 elements | 0.736× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.741× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.741× | ≥1.2× faster |
| logical and | 1,024 elements | 0.742× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.743× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.743× | ≥1.2× faster |
| amin | 1,024 elements | 0.746× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.758× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.765× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.767× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.769× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.772× | ≥1.2× faster |
| true divide | 1,024 elements | 0.773× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.775× | ≥1.2× faster |
| divide | 1,024 elements | 0.775× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.779× | ≥1.2× faster |
| sign | 1,024 elements | 0.787× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.788× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.799× | ≥1.2× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 0.807× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.808× | ≥1.2× faster |
| signbit | 1,024 elements | 0.809× | ≥1.2× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 0.817× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.817× | ≥1.2× faster |
| integer floor divide | 1,024 elements, int64 | 0.820× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 0.821× | ≥1.2× faster |
| logical not | 1,024 elements | 0.828× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.829× | ≥1.2× faster |
| round | 1,024 elements | 0.829× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 0.834× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.836× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.840× | ≥1.2× faster |
| around | 1,024 elements | 0.845× | ≥1.2× faster |
| operator.floordiv | 1,024 elements | 0.846× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.850× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 0.857× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.863× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.870× | ≥1.2× faster |
| in-place right shift | 1,024 elements | 0.875× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.882× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.882× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.886× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.889× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.896× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.899× | ≥1.2× faster |
| bitwise or | 1,024 elements | 0.904× | ≥1.2× faster |
| bitwise xor | 1,024 elements | 0.916× | ≥1.2× faster |
| bitwise and | 1,024 elements | 0.919× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 0.933× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.939× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.939× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.942× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.943× | ≥1.2× faster |
| asarray | 1,024 elements | 0.945× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.946× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.948× | ≥1.2× faster |
| invert | 1,024 elements | 0.953× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.955× | ≥1.2× faster |
| bitwise not | 1,024 elements | 0.957× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.962× | ≥1.2× faster |
| bitwise invert | 1,024 elements | 0.963× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.969× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.971× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 0.973× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.976× | ≥1.2× faster |
| logical or | 1,024 elements | 0.979× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.984× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.986× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.989× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.989× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 0.993× | ≥1.2× faster |
| operator.xor | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.993× | ≥1.2× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 0.995× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.000× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1.002× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.003× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.014× | ≥1.2× faster |
| integer operator.invert | 1,024 elements, int64 | 1.019× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.020× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.020× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.027× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.033× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.038× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.042× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.042× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 1.053× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.054× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.059× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.068× | ≥1.2× faster |
| sqrt out | 512 elements | 1.070× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.083× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.083× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.087× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.092× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.096× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.097× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.103× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.106× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 1.114× | ≥1.2× faster |
| count nonzero | 1,024 elements | 1.124× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.125× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1.130× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.133× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 1.147× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.149× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1.150× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1.150× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.152× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.161× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.170× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.171× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 1.176× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1.176× | ≥1.2× faster |
| pow | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 1.182× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1.183× | ≥1.2× faster |
| power | 1,024 elements | 1.184× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 1.186× | ≥1.2× faster |
| asarray | 3 elements | 0.945× | small creation: ≤1.05× slower |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 1.190× | ≥1.2× faster |

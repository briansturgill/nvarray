# Benchmark target status

1802/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| minimum | 1,024 elements | 0.241× | ≥1.2× faster |
| maximum | 1,024 elements | 0.261× | ≥1.2× faster |
| argmin | 1,024 elements | 0.295× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.305× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.309× | ≥1.2× faster |
| argmax | 1,024 elements | 0.350× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.369× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.378× | ≥1.2× faster |
| fmax | 1,024 elements | 0.385× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.415× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.415× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.417× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.421× | ≥1.2× faster |
| trunc | 1,024 elements | 0.424× | ≥1.2× faster |
| rint | 1,024 elements | 0.430× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.439× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.449× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.449× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.457× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.466× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.488× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.489× | ≥1.2× faster |
| fmin | 1,024 elements | 0.497× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.500× | ≥1.2× faster |
| right shift | 1,024 elements | 0.503× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.524× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.533× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.533× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.536× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.543× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.549× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.573× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.579× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.580× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.581× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| ptp | 1,024 elements | 0.584× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.588× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.593× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.600× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.600× | ≥1.2× faster |
| isnan | 1,024 elements | 0.617× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.628× | ≥1.2× faster |
| isinf | 1,024 elements | 0.629× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.631× | ≥1.2× faster |
| Output reuse: copysign | 512 × 3, float64 | 0.640× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.651× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.651× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.671× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.673× | ≥1.2× faster |
| copysign | 1,024 elements | 0.684× | ≥1.2× faster |
| left shift | 1,024 elements | 0.700× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.702× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.706× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.711× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.714× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.718× | ≥1.2× faster |
| amax | 1,024 elements | 0.731× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.736× | ≥1.2× faster |
| divmod | 1,024 elements | 0.736× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.737× | ≥1.2× faster |
| amin | 1,024 elements | 0.741× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.743× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.744× | ≥1.2× faster |
| logical and | 1,024 elements | 0.748× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.759× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.763× | ≥1.2× faster |
| true divide | 1,024 elements | 0.764× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.764× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.765× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.768× | ≥1.2× faster |
| divide | 1,024 elements | 0.768× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.769× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.780× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.783× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.783× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.784× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 0.786× | ≥1.2× faster |
| sign | 1,024 elements | 0.789× | ≥1.2× faster |
| integer floor divide | 1,024 elements, int64 | 0.811× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.827× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.828× | ≥1.2× faster |
| signbit | 1,024 elements | 0.829× | ≥1.2× faster |
| operator.floordiv | 1,024 elements | 0.830× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 0.830× | ≥1.2× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 0.831× | ≥1.2× faster |
| round | 1,024 elements | 0.834× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 0.835× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.837× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.839× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.840× | ≥1.2× faster |
| logical not | 1,024 elements | 0.846× | ≥1.2× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 0.847× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.850× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.857× | ≥1.2× faster |
| around | 1,024 elements | 0.860× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.870× | ≥1.2× faster |
| in-place right shift | 1,024 elements | 0.875× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.882× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.882× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.883× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.886× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.893× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.899× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.899× | ≥1.2× faster |
| bitwise and | 1,024 elements | 0.911× | ≥1.2× faster |
| bitwise xor | 1,024 elements | 0.914× | ≥1.2× faster |
| bitwise or | 1,024 elements | 0.918× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 0.936× | ≥1.2× faster |
| asarray | 1,024 elements | 0.939× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.939× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.939× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.946× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.946× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.948× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.954× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.955× | ≥1.2× faster |
| invert | 1,024 elements | 0.960× | ≥1.2× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 0.962× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.962× | ≥1.2× faster |
| bitwise invert | 1,024 elements | 0.962× | ≥1.2× faster |
| operator.xor | 1,024 elements | 0.963× | ≥1.2× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 0.964× | ≥1.2× faster |
| bitwise not | 1,024 elements | 0.966× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.977× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.977× | ≥1.2× faster |
| logical or | 1,024 elements | 0.979× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.980× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.980× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 0.982× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.986× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.989× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.993× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.993× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.993× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.000× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.000× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.002× | ≥1.2× faster |
| integer operator.invert | 1,024 elements, int64 | 1.010× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.020× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.025× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.040× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.042× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.048× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.049× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.051× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 1.053× | ≥1.2× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 0.881× | parity |
| integer operator.equal | 1,024 elements, int64 | 1.059× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.060× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.064× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.067× | ≥1.2× faster |
| sqrt out | 512 elements | 1.070× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.071× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.083× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.084× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.085× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.087× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.096× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.109× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1.109× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.110× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 1.114× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.125× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.129× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.139× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1.143× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 1.147× | ≥1.2× faster |
| count nonzero | 1,024 elements | 1.150× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.162× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.162× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 1.164× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 1.165× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1.165× | ≥1.2× faster |
| asarray | 3 elements | 0.933× | small creation: ≤1.05× slower |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 1.176× | ≥1.2× faster |
| pow | 1,024 elements | 1.178× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1.186× | ≥1.2× faster |
| power | 1,024 elements | 1.187× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 1.190× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 1.190× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 1.191× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.994× | parity |
| Output reuse: vecdot | 512 × 3, float64 | 1.197× | ≥1.2× faster |

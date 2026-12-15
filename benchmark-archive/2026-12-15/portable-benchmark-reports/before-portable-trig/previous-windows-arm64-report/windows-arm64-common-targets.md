# Benchmark target status

1807/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| maximum | 1,024 elements | 0.244× | ≥1.2× faster |
| minimum | 1,024 elements | 0.259× | ≥1.2× faster |
| argmin | 1,024 elements | 0.298× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.309× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.323× | ≥1.2× faster |
| argmax | 1,024 elements | 0.336× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.337× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.361× | ≥1.2× faster |
| fmax | 1,024 elements | 0.389× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.396× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.396× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.412× | ≥1.2× faster |
| trunc | 1,024 elements | 0.419× | ≥1.2× faster |
| rint | 1,024 elements | 0.425× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.437× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.440× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.447× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.458× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.465× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.471× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.472× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.478× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.488× | ≥1.2× faster |
| fmin | 1,024 elements | 0.492× | ≥1.2× faster |
| right shift | 1,024 elements | 0.503× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.524× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.526× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.527× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.538× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.545× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.547× | ≥1.2× faster |
| isnan | 1,024 elements | 0.568× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.574× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.574× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.578× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.578× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.578× | ≥1.2× faster |
| ptp | 1,024 elements | 0.578× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.583× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.598× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.600× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.600× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.603× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.619× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.623× | ≥1.2× faster |
| isinf | 1,024 elements | 0.626× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.644× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.657× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.667× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.667× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.667× | ≥1.2× faster |
| Output reuse: copysign | 512 × 3, float64 | 0.667× | ≥1.2× faster |
| copysign | 1,024 elements | 0.667× | ≥1.2× faster |
| left shift | 1,024 elements | 0.694× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.696× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.696× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.697× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.704× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.716× | ≥1.2× faster |
| amax | 1,024 elements | 0.719× | ≥1.2× faster |
| amin | 1,024 elements | 0.727× | ≥1.2× faster |
| divmod | 1,024 elements | 0.738× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.743× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.745× | ≥1.2× faster |
| logical and | 1,024 elements | 0.749× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.750× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.750× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.757× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.761× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.763× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.765× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.771× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.774× | ≥1.2× faster |
| divide | 1,024 elements | 0.775× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.778× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.780× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.780× | ≥1.2× faster |
| true divide | 1,024 elements | 0.782× | ≥1.2× faster |
| sign | 1,024 elements | 0.788× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.801× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.816× | ≥1.2× faster |
| integer floor divide | 1,024 elements, int64 | 0.816× | ≥1.2× faster |
| round | 1,024 elements | 0.817× | ≥1.2× faster |
| signbit | 1,024 elements | 0.820× | ≥1.2× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 0.826× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.826× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.836× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.837× | ≥1.2× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 0.837× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 0.837× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.838× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.841× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.842× | ≥1.2× faster |
| around | 1,024 elements | 0.843× | ≥1.2× faster |
| operator.floordiv | 1,024 elements | 0.848× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.850× | ≥1.2× faster |
| logical not | 1,024 elements | 0.852× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.857× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.865× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 0.867× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 0.870× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.877× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.889× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.892× | ≥1.2× faster |
| bitwise or | 1,024 elements | 0.901× | ≥1.2× faster |
| bitwise and | 1,024 elements | 0.903× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.904× | ≥1.2× faster |
| bitwise xor | 1,024 elements | 0.909× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.930× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.939× | ≥1.2× faster |
| asarray | 1,024 elements | 0.940× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.942× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.942× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.942× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.942× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.943× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.943× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.951× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.951× | ≥1.2× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 0.957× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.957× | ≥1.2× faster |
| bitwise invert | 1,024 elements | 0.960× | ≥1.2× faster |
| invert | 1,024 elements | 0.960× | ≥1.2× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 0.977× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.979× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.980× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.980× | ≥1.2× faster |
| bitwise not | 1,024 elements | 0.981× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.982× | ≥1.2× faster |
| logical or | 1,024 elements | 0.990× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.990× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.990× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.991× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.994× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.000× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.000× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 1.000× | ≥1.2× faster |
| in-place right shift | 1,024 elements | 1.000× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.003× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.008× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.016× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.017× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.025× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.030× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.031× | ≥1.2× faster |
| integer operator.invert | 1,024 elements, int64 | 1.035× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.037× | ≥1.2× faster |
| operator.xor | 1,024 elements | 1.043× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.048× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.058× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.066× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.068× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.069× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 1.077× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.078× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.084× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.088× | ≥1.2× faster |
| sqrt out | 512 elements | 1.089× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.092× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.101× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.102× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1.102× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.104× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.106× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.107× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.108× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 1.108× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.108× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.113× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1.122× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.125× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 1.135× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 1.147× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1.150× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.152× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.153× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1.157× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.160× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.162× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 1.169× | ≥1.2× faster |
| power | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.183× | ≥1.2× faster |
| Arguments: fromiter count | 512 Python integers | 1.196× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.200× | ≥1.2× faster |

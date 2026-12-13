# Benchmark target status

1803/1997 comparisons meet their target across 1 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Named array constructors, including empty allocation, may be up to 1.05× slower for at most three elements. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| minimum | 1,024 elements | 0.260× | ≥1.2× faster |
| maximum | 1,024 elements | 0.270× | ≥1.2× faster |
| argmin | 1,024 elements | 0.301× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.308× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.312× | ≥1.2× faster |
| argmax | 1,024 elements | 0.352× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.374× | ≥1.2× faster |
| fmax | 1,024 elements | 0.389× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.396× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.406× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.414× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.417× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.426× | ≥1.2× faster |
| rint | 1,024 elements | 0.427× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.439× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.447× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.451× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.458× | ≥1.2× faster |
| fmin | 1,024 elements | 0.491× | ≥1.2× faster |
| right shift | 1,024 elements | 0.493× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.500× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.500× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.509× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.523× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.533× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.534× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.542× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.549× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.571× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.575× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.577× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.582× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.583× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.589× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.596× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.600× | ≥1.2× faster |
| ptp | 1,024 elements | 0.627× | ≥1.2× faster |
| isnan | 1,024 elements | 0.629× | ≥1.2× faster |
| isinf | 1,024 elements | 0.631× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.637× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.637× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.659× | ≥1.2× faster |
| copysign | 1,024 elements | 0.662× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.665× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.667× | ≥1.2× faster |
| trunc | 1,024 elements | 0.667× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.674× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.674× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.678× | ≥1.2× faster |
| Output reuse: copysign | 512 × 3, float64 | 0.693× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.695× | ≥1.2× faster |
| left shift | 1,024 elements | 0.698× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.700× | ≥1.2× faster |
| logical and | 1,024 elements | 0.722× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.723× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.724× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.731× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.731× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.736× | ≥1.2× faster |
| divmod | 1,024 elements | 0.740× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.740× | ≥1.2× faster |
| amin | 1,024 elements | 0.762× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.763× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.765× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.765× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.769× | ≥1.2× faster |
| divide | 1,024 elements | 0.770× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.775× | ≥1.2× faster |
| amax | 1,024 elements | 0.781× | ≥1.2× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 0.785× | ≥1.2× faster |
| sign | 1,024 elements | 0.786× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.788× | ≥1.2× faster |
| true divide | 1,024 elements | 0.789× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.793× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.794× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 0.799× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.801× | ≥1.2× faster |
| operator.floordiv | 1,024 elements | 0.811× | ≥1.2× faster |
| integer floor divide | 1,024 elements, int64 | 0.812× | ≥1.2× faster |
| signbit | 1,024 elements | 0.818× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.818× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.825× | ≥1.2× faster |
| logical not | 1,024 elements | 0.825× | ≥1.2× faster |
| round | 1,024 elements | 0.826× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 0.835× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.836× | ≥1.2× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 0.837× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.843× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.844× | ≥1.2× faster |
| around | 1,024 elements | 0.859× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.864× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.884× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.885× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.886× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.886× | ≥1.2× faster |
| in-place right shift | 1,024 elements | 0.889× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.897× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.900× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.903× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.909× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.912× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.918× | ≥1.2× faster |
| bitwise or | 1,024 elements | 0.919× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.920× | ≥1.2× faster |
| invert | 1,024 elements | 0.921× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 0.929× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.935× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.939× | ≥1.2× faster |
| asarray | 1,024 elements | 0.940× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.941× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.946× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.946× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.951× | ≥1.2× faster |
| bitwise xor | 1,024 elements | 0.956× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.957× | ≥1.2× faster |
| bitwise and | 1,024 elements | 0.958× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.963× | ≥1.2× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 0.967× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.970× | ≥1.2× faster |
| bitwise invert | 1,024 elements | 0.971× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.974× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.980× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.983× | ≥1.2× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 0.985× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.986× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.987× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.987× | ≥1.2× faster |
| operator.xor | 1,024 elements | 0.991× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.993× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.000× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 1.000× | ≥1.2× faster |
| bitwise not | 1,024 elements | 1.001× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.007× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.008× | ≥1.2× faster |
| integer operator.invert | 1,024 elements, int64 | 1.014× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.021× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.024× | ≥1.2× faster |
| logical or | 1,024 elements | 1.036× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.039× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.040× | ≥1.2× faster |
| sqrt out | 512 elements | 1.043× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.049× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.050× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.057× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.059× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.064× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.067× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.069× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.077× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.077× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.077× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.078× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.082× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.084× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.086× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.088× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.092× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.095× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 1.103× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 1.103× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 1.104× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 1.114× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.129× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.130× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.133× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.139× | ≥1.2× faster |
| power | 1,024 elements | 1.148× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.152× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.152× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.153× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.961× | parity |
| integer operator.absolute | 1,024 elements, int64 | 1.157× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1.163× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 1.174× | ≥1.2× faster |
| pow | 1,024 elements | 1.177× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.178× | ≥1.2× faster |
| asarray | 3 elements | 0.940× | small creation: ≤1.05× slower |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 1.186× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.187× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.194× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1.198× | ≥1.2× faster |

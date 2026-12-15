# Benchmark target status

1803/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| minimum | 1,024 elements | 0.242× | ≥1.2× faster |
| maximum | 1,024 elements | 0.258× | ≥1.2× faster |
| argmin | 1,024 elements | 0.299× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.305× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.309× | ≥1.2× faster |
| argmax | 1,024 elements | 0.348× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.358× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.359× | ≥1.2× faster |
| fmax | 1,024 elements | 0.398× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.413× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.414× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 0.417× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 0.417× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.417× | ≥1.2× faster |
| trunc | 1,024 elements | 0.418× | ≥1.2× faster |
| rint | 1,024 elements | 0.432× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.433× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.439× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.443× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.471× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.488× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.489× | ≥1.2× faster |
| fmin | 1,024 elements | 0.494× | ≥1.2× faster |
| right shift | 1,024 elements | 0.497× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.516× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.524× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 0.524× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.529× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.530× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.535× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.546× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.558× | ≥1.2× faster |
| searchsorted | 1,024 elements | 0.569× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.570× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 0.581× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.581× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.591× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.592× | ≥1.2× faster |
| ptp | 1,024 elements | 0.596× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 0.599× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.600× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.618× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.627× | ≥1.2× faster |
| isnan | 1,024 elements | 0.632× | ≥1.2× faster |
| Output reuse: copysign | 512 × 3, float64 | 0.638× | ≥1.2× faster |
| isinf | 1,024 elements | 0.643× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.651× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 0.651× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.654× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.664× | ≥1.2× faster |
| copysign | 1,024 elements | 0.672× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 0.686× | ≥1.2× faster |
| left shift | 1,024 elements | 0.688× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.703× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.711× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.723× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.724× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.729× | ≥1.2× faster |
| amin | 1,024 elements | 0.732× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.736× | ≥1.2× faster |
| divmod | 1,024 elements | 0.736× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.737× | ≥1.2× faster |
| floor divide | 1,024 elements | 0.741× | ≥1.2× faster |
| amax | 1,024 elements | 0.741× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.743× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.743× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.743× | ≥1.2× faster |
| logical and | 1,024 elements | 0.747× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.750× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 0.761× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 0.762× | ≥1.2× faster |
| random.randint | 1,024 elements | 0.771× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.771× | ≥1.2× faster |
| true divide | 1,024 elements | 0.774× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 0.774× | ≥1.2× faster |
| divide | 1,024 elements | 0.775× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 0.786× | ≥1.2× faster |
| sign | 1,024 elements | 0.787× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.794× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.801× | ≥1.2× faster |
| integer floor divide | 1,024 elements, int64 | 0.805× | ≥1.2× faster |
| round | 1,024 elements | 0.817× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 0.821× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 0.823× | ≥1.2× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 0.823× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.823× | ≥1.2× faster |
| operator.floordiv | 1,024 elements | 0.825× | ≥1.2× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 0.829× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.832× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.835× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.840× | ≥1.2× faster |
| signbit | 1,024 elements | 0.841× | ≥1.2× faster |
| in-place mod | 1,024 elements | 0.850× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.851× | ≥1.2× faster |
| around | 1,024 elements | 0.863× | ≥1.2× faster |
| logical not | 1,024 elements | 0.866× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.870× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 0.875× | ≥1.2× faster |
| in-place right shift | 1,024 elements | 0.875× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.875× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.884× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.886× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.886× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.894× | ≥1.2× faster |
| bitwise or | 1,024 elements | 0.896× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 0.896× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.897× | ≥1.2× faster |
| bitwise xor | 1,024 elements | 0.904× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.912× | ≥1.2× faster |
| bitwise and | 1,024 elements | 0.913× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.927× | ≥1.2× faster |
| asarray | 1,024 elements | 0.927× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.929× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.939× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.942× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.946× | ≥1.2× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 0.946× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 0.948× | ≥1.2× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 0.951× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.955× | ≥1.2× faster |
| operator.xor | 1,024 elements | 0.956× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.956× | ≥1.2× faster |
| bitwise not | 1,024 elements | 0.957× | ≥1.2× faster |
| bitwise invert | 1,024 elements | 0.959× | ≥1.2× faster |
| invert | 1,024 elements | 0.966× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.970× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.975× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.976× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.978× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.978× | ≥1.2× faster |
| logical or | 1,024 elements | 0.981× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 0.983× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.984× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.985× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.986× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.993× | ≥1.2× faster |
| integer operator.invert | 1,024 elements, int64 | 0.997× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.011× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.019× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.019× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.020× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.021× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.021× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.027× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 1.031× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.032× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.037× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.038× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.041× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.042× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.043× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.043× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.046× | ≥1.2× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.054× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.061× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.069× | ≥1.2× faster |
| sqrt out | 512 elements | 1.070× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.074× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 1.081× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.083× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.092× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.105× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 1.114× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 1.114× | ≥1.2× faster |
| log1p | 1,024 elements | 1.120× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.125× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.129× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.129× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1.130× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1.130× | ≥1.2× faster |
| count nonzero | 1,024 elements | 1.145× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.152× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.155× | ≥1.2× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1.157× | ≥1.2× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 1.162× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| asarray | 3 elements | 0.928× | small creation: ≤1.05× slower |
| pow | 1,024 elements | 1.174× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1.175× | ≥1.2× faster |
| power | 1,024 elements | 1.175× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 1.182× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.184× | ≥1.2× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 1.190× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.992× | parity |
| Output reuse: vecdot | 512 × 3, float64 | 1.195× | ≥1.2× faster |

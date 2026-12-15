# Benchmark target status

1838/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.316× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.321× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.353× | ≥1.2× faster |
| ceil | 1,024 elements | 0.363× | ≥1.2× faster |
| trunc | 1,024 elements | 0.376× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.376× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.413× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.413× | ≥1.2× faster |
| rint | 1,024 elements | 0.428× | ≥1.2× faster |
| fmin | 1,024 elements | 0.437× | ≥1.2× faster |
| floor | 1,024 elements | 0.446× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.466× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.535× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.539× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.542× | ≥1.2× faster |
| minimum | 1,024 elements | 0.552× | ≥1.2× faster |
| maximum | 1,024 elements | 0.554× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.556× | ≥1.2× faster |
| fmax | 1,024 elements | 0.581× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.593× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.656× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.682× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.684× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.685× | ≥1.2× faster |
| isnan | 1,024 elements | 0.688× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.703× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.705× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.709× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.730× | ≥1.2× faster |
| log1p | 1,024 elements | 0.744× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.754× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.760× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.776× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.778× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.785× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.788× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.791× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.793× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.811× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.814× | ≥1.2× faster |
| right shift | 1,024 elements | 0.814× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.820× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.820× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.837× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.840× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.842× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.843× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.844× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.845× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.851× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.855× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.855× | ≥1.2× faster |
| arctan | 1,024 elements | 0.856× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.858× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.859× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.860× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.861× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.863× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.864× | ≥1.2× faster |
| log | 1,024 elements | 0.864× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.868× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.870× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.878× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.878× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.880× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.897× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.920× | ≥1.2× faster |
| argmax | 1,024 elements | 0.926× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.927× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.928× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.930× | ≥1.2× faster |
| argmin | 1,024 elements | 0.930× | ≥1.2× faster |
| log2 | 1,024 elements | 0.936× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.947× | ≥1.2× faster |
| divide | 1,024 elements | 0.949× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.949× | ≥1.2× faster |
| true divide | 1,024 elements | 0.953× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.957× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.960× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.961× | ≥1.2× faster |
| logical and | 1,024 elements | 0.975× | ≥1.2× faster |
| sqrt out | 512 elements | 0.976× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.980× | ≥1.2× faster |
| isinf | 1,024 elements | 0.981× | ≥1.2× faster |
| pow | 1,024 elements | 0.985× | ≥1.2× faster |
| left shift | 1,024 elements | 0.987× | ≥1.2× faster |
| power | 1,024 elements | 0.992× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.996× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.996× | ≥1.2× faster |
| sign | 1,024 elements | 0.997× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.999× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| asarray | 1,024 elements | 1.000× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.005× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.018× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.021× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.030× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.043× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.046× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.046× | ≥1.2× faster |
| less equal | 1,024 elements | 1.046× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.048× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.053× | ≥1.2× faster |
| bincount | 1,024 elements | 1.057× | ≥1.2× faster |
| less | 1,024 elements | 1.062× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.062× | ≥1.2× faster |
| greater | 1,024 elements | 1.064× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.065× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.065× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.065× | ≥1.2× faster |
| exp | 1,024 elements | 1.068× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.072× | ≥1.2× faster |
| power | 3 elements | 1.073× | ≥1.2× faster |
| not equal | 1,024 elements | 1.077× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| logical not | 1,024 elements | 1.078× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.080× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.081× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.081× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.085× | ≥1.2× faster |
| pow | 3 elements | 1.086× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.097× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.098× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.105× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.106× | ≥1.2× faster |
| equal | 1,024 elements | 1.106× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.120× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.120× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.122× | ≥1.2× faster |
| divmod | 1,024 elements | 1.124× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.128× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.897× | small creation: ≤1.05× slower |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.133× | ≥1.2× faster |
| mod | 1,024 elements | 1.134× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.137× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.140× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| round | 1,024 elements | 1.144× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.155× | ≥1.2× faster |
| remainder | 1,024 elements | 1.156× | ≥1.2× faster |
| remainder | 3 elements | 1.167× | ≥1.2× faster |
| interp | 1,024 elements | 1.168× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.170× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.170× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.982× | parity |
| Array method: transpose | 1,024 elements | 1.181× | ≥1.2× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 1.184× | ≥1.2× faster |
| around | 1,024 elements | 1.186× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.189× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.191× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.192× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.196× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.196× | ≥1.2× faster |

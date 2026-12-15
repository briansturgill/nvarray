# Benchmark target status

1815/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.316× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.346× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.354× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.366× | ≥1.2× faster |
| ceil | 1,024 elements | 0.371× | ≥1.2× faster |
| trunc | 1,024 elements | 0.387× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.396× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.397× | ≥1.2× faster |
| floor | 1,024 elements | 0.443× | ≥1.2× faster |
| rint | 1,024 elements | 0.451× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.463× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.469× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.474× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.511× | ≥1.2× faster |
| minimum | 1,024 elements | 0.551× | ≥1.2× faster |
| maximum | 1,024 elements | 0.552× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.556× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.564× | ≥1.2× faster |
| power | 1,024 elements | 0.568× | ≥1.2× faster |
| pow | 1,024 elements | 0.570× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.576× | ≥1.2× faster |
| fmin | 1,024 elements | 0.592× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.604× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.623× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.630× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.636× | ≥1.2× faster |
| fmax | 1,024 elements | 0.643× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.647× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.654× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.668× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.678× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.682× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.688× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.694× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.697× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.704× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.708× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.719× | ≥1.2× faster |
| arctan | 1,024 elements | 0.723× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.740× | ≥1.2× faster |
| isnan | 1,024 elements | 0.741× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.748× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.748× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.770× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.779× | ≥1.2× faster |
| arccos | 1,024 elements | 0.783× | ≥1.2× faster |
| log | 1,024 elements | 0.785× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.789× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.797× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.798× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.799× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.812× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.816× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.817× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.822× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.828× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.831× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.836× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.841× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.841× | ≥1.2× faster |
| log2 | 1,024 elements | 0.846× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.848× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.848× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.852× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.856× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.863× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.863× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.867× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.868× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.870× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.872× | ≥1.2× faster |
| right shift | 1,024 elements | 0.872× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.875× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.876× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.876× | ≥1.2× faster |
| argmin | 1,024 elements | 0.877× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.877× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.881× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.882× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.888× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.889× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.890× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.893× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.893× | ≥1.2× faster |
| log1p | 1,024 elements | 0.902× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.902× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.902× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.904× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| argmax | 1,024 elements | 0.921× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.936× | ≥1.2× faster |
| logical and | 1,024 elements | 0.944× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.945× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.947× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.954× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.955× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.969× | ≥1.2× faster |
| sqrt out | 512 elements | 0.976× | ≥1.2× faster |
| asarray | 1,024 elements | 0.977× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.977× | ≥1.2× faster |
| exp | 1,024 elements | 0.981× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.984× | ≥1.2× faster |
| true divide | 1,024 elements | 0.989× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.990× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.993× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.994× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.000× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.001× | ≥1.2× faster |
| divide | 1,024 elements | 1.010× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.011× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.012× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.018× | ≥1.2× faster |
| isinf | 1,024 elements | 1.018× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.027× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.034× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.041× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.044× | ≥1.2× faster |
| left shift | 1,024 elements | 1.045× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.052× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.052× | ≥1.2× faster |
| power | 3 elements | 1.055× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.059× | ≥1.2× faster |
| pow | 3 elements | 1.060× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.060× | ≥1.2× faster |
| sign | 1,024 elements | 1.061× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.065× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.067× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.081× | ≥1.2× faster |
| less equal | 1,024 elements | 1.083× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.088× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.088× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.093× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.096× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.097× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.101× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.101× | ≥1.2× faster |
| less | 1,024 elements | 1.102× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.108× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.110× | ≥1.2× faster |
| logical not | 1,024 elements | 1.114× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.117× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.121× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.123× | ≥1.2× faster |
| divmod | 1,024 elements | 1.125× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.125× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.125× | ≥1.2× faster |
| logical xor | 1,024 elements | 1.130× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.130× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.132× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.139× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.139× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| equal | 1,024 elements | 1.144× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.146× | ≥1.2× faster |
| greater | 1,024 elements | 1.148× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.153× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 1.155× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.158× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.159× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.167× | ≥1.2× faster |
| interp | 1,024 elements | 1.168× | ≥1.2× faster |
| remainder | 1,024 elements | 1.169× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.171× | ≥1.2× faster |
| not equal | 1,024 elements | 1.173× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.178× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.189× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.190× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.193× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.196× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.196× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.197× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.197× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.198× | ≥1.2× faster |

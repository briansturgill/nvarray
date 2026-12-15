# Benchmark target status

1818/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.312× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.332× | ≥1.2× faster |
| ceil | 1,024 elements | 0.348× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.361× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.377× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.383× | ≥1.2× faster |
| trunc | 1,024 elements | 0.390× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.432× | ≥1.2× faster |
| floor | 1,024 elements | 0.433× | ≥1.2× faster |
| fmin | 1,024 elements | 0.467× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.488× | ≥1.2× faster |
| rint | 1,024 elements | 0.492× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.494× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.504× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.530× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.550× | ≥1.2× faster |
| minimum | 1,024 elements | 0.558× | ≥1.2× faster |
| maximum | 1,024 elements | 0.565× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.575× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.577× | ≥1.2× faster |
| fmax | 1,024 elements | 0.586× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.620× | ≥1.2× faster |
| pow | 1,024 elements | 0.631× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.637× | ≥1.2× faster |
| power | 1,024 elements | 0.637× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.680× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.691× | ≥1.2× faster |
| isnan | 1,024 elements | 0.698× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.704× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.708× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.745× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.757× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.760× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.773× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.780× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.791× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.798× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.802× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.803× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.808× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.815× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.816× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.820× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.820× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.823× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.837× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.840× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.846× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.849× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.852× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.858× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.863× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.865× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.866× | ≥1.2× faster |
| right shift | 1,024 elements | 0.866× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.869× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.870× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.870× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.870× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.875× | ≥1.2× faster |
| log | 1,024 elements | 0.876× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.879× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.882× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.882× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.895× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 0.900× | ≥1.2× faster |
| square | 3 elements | 0.904× | ≥1.2× faster |
| arctan | 1,024 elements | 0.906× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.907× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.911× | ≥1.2× faster |
| argmax | 1,024 elements | 0.915× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.916× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.917× | ≥1.2× faster |
| log1p | 1,024 elements | 0.920× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.921× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.923× | ≥1.2× faster |
| argmin | 1,024 elements | 0.926× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.926× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 0.929× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.941× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.942× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.947× | ≥1.2× faster |
| sqrt out | 512 elements | 0.951× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.963× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.965× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.970× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.970× | ≥1.2× faster |
| divide | 1,024 elements | 0.971× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.972× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.972× | ≥1.2× faster |
| asarray | 1,024 elements | 0.976× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.978× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.980× | ≥1.2× faster |
| true divide | 1,024 elements | 0.983× | ≥1.2× faster |
| logical and | 1,024 elements | 0.983× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.985× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.987× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.995× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.997× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.999× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.000× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.005× | ≥1.2× faster |
| pow | 3 elements | 1.010× | ≥1.2× faster |
| power | 3 elements | 1.016× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.019× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.022× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.030× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.030× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.034× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.038× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.040× | ≥1.2× faster |
| sign | 1,024 elements | 1.042× | ≥1.2× faster |
| exp | 1,024 elements | 1.043× | ≥1.2× faster |
| left shift | 1,024 elements | 1.044× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.053× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.058× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.058× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.059× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.064× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.065× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.068× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.073× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1.077× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.082× | ≥1.2× faster |
| isinf | 1,024 elements | 1.083× | ≥1.2× faster |
| log2 | 1,024 elements | 1.084× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.092× | ≥1.2× faster |
| less equal | 1,024 elements | 1.093× | ≥1.2× faster |
| squeeze | 1 × 3 | 1.097× | ≥1.2× faster |
| logical not | 1,024 elements | 1.098× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.102× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.102× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.105× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.105× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.105× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.108× | ≥1.2× faster |
| less | 1,024 elements | 1.114× | ≥1.2× faster |
| divmod | 1,024 elements | 1.115× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.116× | ≥1.2× faster |
| greater | 1,024 elements | 1.117× | ≥1.2× faster |
| not equal | 1,024 elements | 1.121× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.123× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.125× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.125× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.128× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.129× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.133× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.136× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.136× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.137× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.141× | ≥1.2× faster |
| bincount | 1,024 elements | 1.145× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 1.146× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.150× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.157× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.161× | ≥1.2× faster |
| equal | 1,024 elements | 1.167× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.170× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.174× | ≥1.2× faster |
| interp | 1,024 elements | 1.174× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.174× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.180× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.184× | ≥1.2× faster |
| remainder | 1,024 elements | 1.185× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.185× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.189× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 1.190× | ≥1.2× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.196× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.197× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.200× | ≥1.2× faster |

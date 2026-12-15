# Benchmark target status

1844/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.320× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.335× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.354× | ≥1.2× faster |
| ceil | 1,024 elements | 0.368× | ≥1.2× faster |
| trunc | 1,024 elements | 0.371× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.376× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.408× | ≥1.2× faster |
| rint | 1,024 elements | 0.411× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.418× | ≥1.2× faster |
| floor | 1,024 elements | 0.458× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.484× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.496× | ≥1.2× faster |
| minimum | 1,024 elements | 0.529× | ≥1.2× faster |
| fmin | 1,024 elements | 0.534× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.549× | ≥1.2× faster |
| fmax | 1,024 elements | 0.549× | ≥1.2× faster |
| maximum | 1,024 elements | 0.550× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.554× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.556× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.599× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.669× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.672× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.673× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.673× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.680× | ≥1.2× faster |
| isnan | 1,024 elements | 0.686× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.707× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.717× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.786× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.801× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.810× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.819× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.823× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.824× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.828× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.843× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.847× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.849× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.850× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.860× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.862× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.865× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.867× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.871× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.872× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.873× | ≥1.2× faster |
| log | 1,024 elements | 0.875× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.877× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.879× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.880× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.882× | ≥1.2× faster |
| argmin | 1,024 elements | 0.887× | ≥1.2× faster |
| right shift | 1,024 elements | 0.887× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.887× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.890× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.892× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.898× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.898× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.900× | ≥1.2× faster |
| log1p | 1,024 elements | 0.903× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.904× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.907× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.920× | ≥1.2× faster |
| argmax | 1,024 elements | 0.924× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.925× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.928× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.933× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.941× | ≥1.2× faster |
| log2 | 1,024 elements | 0.945× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.950× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.950× | ≥1.2× faster |
| left shift | 1,024 elements | 0.953× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.958× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.962× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.962× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.964× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.964× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| sqrt out | 512 elements | 0.969× | ≥1.2× faster |
| asarray | 1,024 elements | 0.972× | ≥1.2× faster |
| divide | 1,024 elements | 0.979× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.979× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.981× | ≥1.2× faster |
| logical and | 1,024 elements | 0.983× | ≥1.2× faster |
| power | 1,024 elements | 0.986× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.994× | ≥1.2× faster |
| isinf | 1,024 elements | 0.994× | ≥1.2× faster |
| true divide | 1,024 elements | 0.997× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.998× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| pow | 1,024 elements | 1.000× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.001× | ≥1.2× faster |
| arctan | 1,024 elements | 1.012× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.020× | ≥1.2× faster |
| exp | 1,024 elements | 1.040× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.040× | ≥1.2× faster |
| sign | 1,024 elements | 1.047× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.049× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.052× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.053× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.079× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.086× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.095× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.099× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| interp | 1,024 elements | 1.109× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.120× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.120× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.120× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.127× | ≥1.2× faster |
| equal | 1,024 elements | 1.128× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.133× | ≥1.2× faster |
| logical not | 1,024 elements | 1.134× | ≥1.2× faster |
| power | 3 elements | 1.134× | ≥1.2× faster |
| remainder | 1,024 elements | 1.135× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.137× | ≥1.2× faster |
| pow | 3 elements | 1.139× | ≥1.2× faster |
| divmod | 1,024 elements | 1.139× | ≥1.2× faster |
| greater | 1,024 elements | 1.142× | ≥1.2× faster |
| not equal | 1,024 elements | 1.145× | ≥1.2× faster |
| square | 3 elements | 1.145× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.150× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.157× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.158× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.161× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.163× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.164× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.167× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.167× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.173× | ≥1.2× faster |
| bincount | 1,024 elements | 1.173× | ≥1.2× faster |
| round | 1,024 elements | 1.175× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.176× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.178× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.179× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.179× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.182× | ≥1.2× faster |
| around | 1,024 elements | 1.185× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.186× | ≥1.2× faster |
| trunc | 3 elements | 1.187× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.189× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.190× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.190× | ≥1.2× faster |
| less equal | 1,024 elements | 1.191× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.995× | parity |

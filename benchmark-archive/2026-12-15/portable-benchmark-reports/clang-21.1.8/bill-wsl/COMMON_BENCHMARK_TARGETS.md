# Benchmark target status

1838/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.290× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.313× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.332× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.338× | ≥1.2× faster |
| ceil | 1,024 elements | 0.349× | ≥1.2× faster |
| trunc | 1,024 elements | 0.365× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.369× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.371× | ≥1.2× faster |
| rint | 1,024 elements | 0.411× | ≥1.2× faster |
| floor | 1,024 elements | 0.443× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.487× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.496× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.500× | ≥1.2× faster |
| minimum | 1,024 elements | 0.526× | ≥1.2× faster |
| fmin | 1,024 elements | 0.543× | ≥1.2× faster |
| fmax | 1,024 elements | 0.545× | ≥1.2× faster |
| maximum | 1,024 elements | 0.545× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.575× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.585× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.597× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.629× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.640× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.642× | ≥1.2× faster |
| isnan | 1,024 elements | 0.668× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.681× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.686× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.690× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.706× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.715× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.735× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.765× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.767× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.777× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.801× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.809× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.812× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.817× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.817× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.827× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.833× | ≥1.2× faster |
| right shift | 1,024 elements | 0.837× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.840× | ≥1.2× faster |
| log | 1,024 elements | 0.841× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.847× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.849× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.852× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.852× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.859× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.861× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.862× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.862× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.863× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.864× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.866× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.867× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.871× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.873× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.874× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.876× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.878× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.888× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.890× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.892× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.897× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.905× | ≥1.2× faster |
| log1p | 1,024 elements | 0.907× | ≥1.2× faster |
| sqrt out | 512 elements | 0.909× | ≥1.2× faster |
| argmin | 1,024 elements | 0.924× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.927× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.930× | ≥1.2× faster |
| log2 | 1,024 elements | 0.951× | ≥1.2× faster |
| argmax | 1,024 elements | 0.953× | ≥1.2× faster |
| isinf | 1,024 elements | 0.958× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.959× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.960× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.962× | ≥1.2× faster |
| asarray | 1,024 elements | 0.966× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.969× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.970× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.974× | ≥1.2× faster |
| logical and | 1,024 elements | 0.980× | ≥1.2× faster |
| true divide | 1,024 elements | 0.987× | ≥1.2× faster |
| divide | 1,024 elements | 0.987× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.994× | ≥1.2× faster |
| power | 1,024 elements | 0.995× | ≥1.2× faster |
| pow | 1,024 elements | 0.996× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| arctan | 1,024 elements | 1.007× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.010× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.013× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.014× | ≥1.2× faster |
| int64 | scalar 3 | 1.018× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.020× | ≥1.2× faster |
| sign | 1,024 elements | 1.027× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.032× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.043× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.055× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.055× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.056× | ≥1.2× faster |
| exp | 1,024 elements | 1.057× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.057× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.061× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.064× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.065× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.067× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.067× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.072× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.073× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.083× | ≥1.2× faster |
| pow | 3 elements | 1.095× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.098× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.101× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.102× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.102× | ≥1.2× faster |
| left shift | 1,024 elements | 1.103× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.104× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.111× | ≥1.2× faster |
| power | 3 elements | 1.114× | ≥1.2× faster |
| around | 1,024 elements | 1.118× | ≥1.2× faster |
| interp | 1,024 elements | 1.118× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.122× | ≥1.2× faster |
| divmod | 1,024 elements | 1.126× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.137× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.137× | ≥1.2× faster |
| bincount | 1,024 elements | 1.139× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.141× | ≥1.2× faster |
| not equal | 1,024 elements | 1.142× | ≥1.2× faster |
| greater | 1,024 elements | 1.142× | ≥1.2× faster |
| logical not | 1,024 elements | 1.143× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.146× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.149× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.152× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.152× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.156× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.160× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.163× | ≥1.2× faster |
| equal | 1,024 elements | 1.165× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.167× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 1.167× | ≥1.2× faster |
| less equal | 1,024 elements | 1.167× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.175× | ≥1.2× faster |
| remainder | 1,024 elements | 1.176× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.179× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 1.189× | ≥1.2× faster |
| less | 1,024 elements | 1.192× | ≥1.2× faster |
| Output reuse: square | 8 × 3, float64 | 1.194× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.196× | ≥1.2× faster |
| round | 1,024 elements | 1.196× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.997× | parity |
| Array method: reshape | 1,024 elements | 1.198× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.198× | ≥1.2× faster |

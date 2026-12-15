# Benchmark target status

1787/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.267× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.269× | ≥1.2× faster |
| rint | 1,024 elements | 0.329× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.350× | ≥1.2× faster |
| floor | 1,024 elements | 0.377× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.381× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.412× | ≥1.2× faster |
| ceil | 1,024 elements | 0.430× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.453× | ≥1.2× faster |
| trunc | 1,024 elements | 0.455× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.462× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.494× | ≥1.2× faster |
| divide | 1,024 elements | 0.503× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.507× | ≥1.2× faster |
| true divide | 1,024 elements | 0.511× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.538× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.551× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.571× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.603× | ≥1.2× faster |
| fmax | 1,024 elements | 0.609× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.613× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.613× | ≥1.2× faster |
| fmin | 1,024 elements | 0.620× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.625× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.625× | ≥1.2× faster |
| sign | 1,024 elements | 0.644× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.646× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.647× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.653× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.655× | ≥1.2× faster |
| right shift | 1,024 elements | 0.657× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.662× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.663× | ≥1.2× faster |
| round | 1,024 elements | 0.663× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.664× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.669× | ≥1.2× faster |
| around | 1,024 elements | 0.682× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| not equal | 1,024 elements | 0.707× | ≥1.2× faster |
| maximum | 1,024 elements | 0.707× | ≥1.2× faster |
| minimum | 1,024 elements | 0.708× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.709× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.711× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.711× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.711× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 0.715× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.718× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.718× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.728× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.736× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.740× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.741× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.751× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.754× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.757× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.760× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.763× | ≥1.2× faster |
| equal | 1,024 elements | 0.769× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.776× | ≥1.2× faster |
| greater | 1,024 elements | 0.776× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.788× | ≥1.2× faster |
| bincount | 1,024 elements | 0.796× | ≥1.2× faster |
| less equal | 1,024 elements | 0.798× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.802× | ≥1.2× faster |
| isnan | 1,024 elements | 0.802× | ≥1.2× faster |
| argmax | 1,024 elements | 0.805× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 0.826× | ≥1.2× faster |
| less | 1,024 elements | 0.830× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.832× | ≥1.2× faster |
| logical or | 1,024 elements | 0.835× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.839× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 0.852× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.852× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.855× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 0.858× | ≥1.2× faster |
| sqrt out | 512 elements | 0.859× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 0.865× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.869× | ≥1.2× faster |
| isinf | 1,024 elements | 0.870× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.871× | ≥1.2× faster |
| greater equal | 1,024 elements | 0.875× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.875× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 0.884× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.886× | ≥1.2× faster |
| unique | 1,024 elements | 0.887× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.889× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 0.895× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.896× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.896× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.898× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.899× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.901× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.911× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.918× | ≥1.2× faster |
| left shift | 1,024 elements | 0.921× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 0.925× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.927× | ≥1.2× faster |
| arctan | 1,024 elements | 0.933× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.934× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.935× | ≥1.2× faster |
| logical not | 1,024 elements | 0.937× | ≥1.2× faster |
| logical and | 1,024 elements | 0.940× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 0.940× | ≥1.2× faster |
| integer minimum | 1,024 elements, int64 | 0.941× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.944× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.944× | ≥1.2× faster |
| argmin | 1,024 elements | 0.950× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 0.951× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 0.957× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 0.957× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.959× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.959× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.960× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.961× | ≥1.2× faster |
| asarray | 1,024 elements | 0.966× | ≥1.2× faster |
| remainder | 1,024 elements | 0.970× | ≥1.2× faster |
| mod | 1,024 elements | 0.972× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 0.974× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.979× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 0.985× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 0.986× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 0.987× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 0.990× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.994× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.995× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 0.995× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 0.997× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.005× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.006× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.010× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.012× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.014× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.014× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.020× | ≥1.2× faster |
| log | 1,024 elements | 1.023× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.029× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.029× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.031× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.031× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.033× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.042× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.048× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.049× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.050× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.056× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.063× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.066× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.070× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.071× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.071× | ≥1.2× faster |
| pow | 1,024 elements | 1.073× | ≥1.2× faster |
| power | 1,024 elements | 1.074× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.078× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.082× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 1.083× | ≥1.2× faster |
| pow | 3 elements | 1.086× | ≥1.2× faster |
| power | 3 elements | 1.086× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.089× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.090× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.090× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.101× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.102× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.102× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.104× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.106× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.110× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.113× | ≥1.2× faster |
| ptp | 1,024 elements | 1.115× | ≥1.2× faster |
| log1p | 1,024 elements | 1.115× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| normalize | 1,024 elements | 1.116× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.121× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.126× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.130× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| mod | 3 elements | 1.134× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.135× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.136× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.136× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.136× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.138× | ≥1.2× faster |
| remainder | 3 elements | 1.141× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.142× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.145× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.147× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.148× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.149× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.152× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.157× | ≥1.2× faster |
| exp | 1,024 elements | 1.160× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 1.168× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.168× | ≥1.2× faster |
| integer operator.multiply | 1,024 elements, int64 | 1.169× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.174× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.174× | ≥1.2× faster |
| divmod | 1,024 elements | 1.175× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.180× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.183× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.185× | ≥1.2× faster |
| Arguments: astype dtype | 8 × 3, float64 | 1.187× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 1.188× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.191× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.192× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.192× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.193× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.194× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.196× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |
| asarray | 3 elements | 0.950× | small creation: ≤1.05× slower |

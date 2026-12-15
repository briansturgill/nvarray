# Benchmark target status

1859/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.289× | ≥1.2× faster |
| rint | 1,024 elements | 0.321× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.375× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.377× | ≥1.2× faster |
| floor | 1,024 elements | 0.393× | ≥1.2× faster |
| ceil | 1,024 elements | 0.394× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.401× | ≥1.2× faster |
| trunc | 1,024 elements | 0.459× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.476× | ≥1.2× faster |
| right shift | 1,024 elements | 0.490× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.497× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.522× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.618× | ≥1.2× faster |
| divide | 1,024 elements | 0.683× | ≥1.2× faster |
| true divide | 1,024 elements | 0.697× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.707× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.708× | ≥1.2× faster |
| around | 1,024 elements | 0.720× | ≥1.2× faster |
| round | 1,024 elements | 0.744× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.773× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.776× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.792× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.792× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.813× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.818× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 0.839× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.842× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.856× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.862× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 0.878× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.883× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.883× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.884× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.886× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.889× | ≥1.2× faster |
| left shift | 1,024 elements | 0.891× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.895× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.900× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.900× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.904× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.904× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.917× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.924× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.927× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.927× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.928× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.929× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.929× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.931× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.937× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.939× | ≥1.2× faster |
| asarray | 1,024 elements | 0.942× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.959× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.960× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.960× | ≥1.2× faster |
| unique | 1,024 elements | 0.962× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.967× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.969× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 0.972× | ≥1.2× faster |
| remainder | 1,024 elements | 0.973× | ≥1.2× faster |
| mod | 1,024 elements | 0.974× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.975× | ≥1.2× faster |
| logical not | 1,024 elements | 0.975× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 0.988× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.989× | ≥1.2× faster |
| arctan | 1,024 elements | 0.989× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.998× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.000× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.003× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.005× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.012× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.014× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.020× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.024× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.025× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1.040× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.053× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1.053× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.055× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.058× | ≥1.2× faster |
| isinf | 1,024 elements | 1.059× | ≥1.2× faster |
| log | 1,024 elements | 1.063× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.065× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.066× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1.068× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.068× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.074× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.075× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.076× | ≥1.2× faster |
| pow | 1,024 elements | 1.087× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.090× | ≥1.2× faster |
| power | 1,024 elements | 1.093× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.103× | ≥1.2× faster |
| square | 1,024 elements | 1.105× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.105× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.105× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.115× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.117× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.120× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.120× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.126× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.127× | ≥1.2× faster |
| log1p | 1,024 elements | 1.131× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.143× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.144× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.144× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1.145× | ≥1.2× faster |
| bincount | 1,024 elements | 1.146× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.146× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.148× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.150× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.153× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.160× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.161× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.162× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.163× | ≥1.2× faster |
| signbit | 1,024 elements | 1.166× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1.168× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.170× | ≥1.2× faster |
| exp | 1,024 elements | 1.174× | ≥1.2× faster |
| normalize | 1,024 elements | 1.175× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.175× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.175× | ≥1.2× faster |
| trunc | 3 elements | 1.176× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 1.176× | ≥1.2× faster |
| logical and | 1,024 elements | 1.177× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 1.180× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1.181× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.182× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.182× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.187× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.193× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 1.194× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.195× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.196× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.196× | ≥1.2× faster |
| interp | 1,024 elements | 1.198× | ≥1.2× faster |

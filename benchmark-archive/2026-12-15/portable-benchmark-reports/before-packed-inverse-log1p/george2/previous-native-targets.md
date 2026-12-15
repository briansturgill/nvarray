# Benchmark target status

1837/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.271× | ≥1.2× faster |
| rint | 1,024 elements | 0.322× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.345× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.348× | ≥1.2× faster |
| floor | 1,024 elements | 0.363× | ≥1.2× faster |
| ceil | 1,024 elements | 0.364× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.374× | ≥1.2× faster |
| right shift | 1,024 elements | 0.423× | ≥1.2× faster |
| trunc | 1,024 elements | 0.444× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.457× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.462× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.501× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.625× | ≥1.2× faster |
| true divide | 1,024 elements | 0.643× | ≥1.2× faster |
| divide | 1,024 elements | 0.650× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.674× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.681× | ≥1.2× faster |
| around | 1,024 elements | 0.691× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.703× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.711× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.711× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.720× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.722× | ≥1.2× faster |
| round | 1,024 elements | 0.748× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.752× | ≥1.2× faster |
| arctan | 1,024 elements | 0.774× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.798× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 0.802× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 0.804× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.805× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.813× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.818× | ≥1.2× faster |
| left shift | 1,024 elements | 0.830× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.832× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.844× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.848× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.854× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.861× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.879× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.880× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.880× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.886× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 0.889× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.890× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.892× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.894× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.898× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.899× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.903× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.910× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.912× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.913× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.915× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.916× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.917× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.920× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.920× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.921× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.922× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.926× | ≥1.2× faster |
| unique | 1,024 elements | 0.929× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.936× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.940× | ≥1.2× faster |
| logical not | 1,024 elements | 0.944× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.958× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 0.960× | ≥1.2× faster |
| remainder | 1,024 elements | 0.965× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.967× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 0.968× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.968× | ≥1.2× faster |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 0.975× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.978× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.979× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.981× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.981× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.992× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 0.993× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 0.998× | ≥1.2× faster |
| mod | 1,024 elements | 1.010× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.014× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.015× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.022× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.031× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.034× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.039× | ≥1.2× faster |
| log | 1,024 elements | 1.043× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.044× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.051× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.054× | ≥1.2× faster |
| isinf | 1,024 elements | 1.054× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.060× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1.068× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.071× | ≥1.2× faster |
| pow | 1,024 elements | 1.072× | ≥1.2× faster |
| power | 1,024 elements | 1.074× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.076× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.085× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.088× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1.090× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.091× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.092× | ≥1.2× faster |
| pow | 3 elements | 1.096× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.098× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.099× | ≥1.2× faster |
| power | 3 elements | 1.105× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.105× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.106× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.110× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.111× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.113× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.115× | ≥1.2× faster |
| add | 1,024 elements | 1.116× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1.123× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.124× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.130× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.130× | ≥1.2× faster |
| log1p | 1,024 elements | 1.132× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.136× | ≥1.2× faster |
| normalize | 1,024 elements | 1.137× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.138× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.141× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.141× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.142× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1.142× | ≥1.2× faster |
| less equal | 1,024 elements | 1.144× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.149× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.150× | ≥1.2× faster |
| logical and | 1,024 elements | 1.150× | ≥1.2× faster |
| square | 1,024 elements | 1.151× | ≥1.2× faster |
| remainder | 3 elements | 1.157× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.157× | ≥1.2× faster |
| bincount | 1,024 elements | 1.158× | ≥1.2× faster |
| mod | 3 elements | 1.159× | ≥1.2× faster |
| not equal | 1,024 elements | 1.159× | ≥1.2× faster |
| exp | 1,024 elements | 1.161× | ≥1.2× faster |
| signbit | 1,024 elements | 1.174× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.176× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| maximum | 1,024 elements | 1.179× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 1.180× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.181× | ≥1.2× faster |
| less | 1,024 elements | 1.182× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.183× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.186× | ≥1.2× faster |
| divmod | 1,024 elements | 1.187× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.989× | parity |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.188× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1.192× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.947× | small creation: ≤1.05× slower |
| interp | 1,024 elements | 1.194× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.998× | parity |
| trunc | 3 elements | 1.199× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.199× | ≥1.2× faster |

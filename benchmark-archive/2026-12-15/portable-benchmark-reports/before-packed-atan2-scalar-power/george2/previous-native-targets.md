# Benchmark target status

1851/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.259× | ≥1.2× faster |
| rint | 1,024 elements | 0.337× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.363× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.364× | ≥1.2× faster |
| floor | 1,024 elements | 0.385× | ≥1.2× faster |
| ceil | 1,024 elements | 0.385× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.386× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.432× | ≥1.2× faster |
| right shift | 1,024 elements | 0.458× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.464× | ≥1.2× faster |
| trunc | 1,024 elements | 0.467× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.505× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.618× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.633× | ≥1.2× faster |
| divide | 1,024 elements | 0.670× | ≥1.2× faster |
| true divide | 1,024 elements | 0.674× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.682× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.694× | ≥1.2× faster |
| round | 1,024 elements | 0.706× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.713× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.756× | ≥1.2× faster |
| around | 1,024 elements | 0.764× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.809× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.815× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.820× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.825× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.832× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 0.833× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 0.833× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.836× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.844× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.845× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.845× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.847× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.857× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.866× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.867× | ≥1.2× faster |
| left shift | 1,024 elements | 0.870× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.871× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.875× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.883× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.892× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.895× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.899× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 0.909× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.912× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.913× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.916× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.916× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.920× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.922× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.925× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.927× | ≥1.2× faster |
| unique | 1,024 elements | 0.930× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.935× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.935× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.936× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.947× | ≥1.2× faster |
| arctan | 1,024 elements | 0.948× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 0.948× | ≥1.2× faster |
| logical not | 1,024 elements | 0.949× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 0.953× | ≥1.2× faster |
| asarray | 1,024 elements | 0.953× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.953× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.954× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.960× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.960× | ≥1.2× faster |
| remainder | 1,024 elements | 0.970× | ≥1.2× faster |
| mod | 1,024 elements | 0.972× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.980× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 0.993× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.001× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.005× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.008× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.009× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.010× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.013× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.013× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.015× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.016× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.034× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.034× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.037× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.044× | ≥1.2× faster |
| log | 1,024 elements | 1.048× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.049× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.053× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.062× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.065× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.067× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| pow | 1,024 elements | 1.077× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.077× | ≥1.2× faster |
| power | 1,024 elements | 1.077× | ≥1.2× faster |
| isinf | 1,024 elements | 1.078× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1.080× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.091× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1.094× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.097× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.105× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.106× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.106× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.106× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.111× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.111× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 1.112× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.114× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.115× | ≥1.2× faster |
| normalize | 1,024 elements | 1.117× | ≥1.2× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1.118× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.118× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.120× | ≥1.2× faster |
| log1p | 1,024 elements | 1.123× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.129× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.130× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.131× | ≥1.2× faster |
| bincount | 1,024 elements | 1.132× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.136× | ≥1.2× faster |
| pow | 3 elements | 1.137× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.139× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.139× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.139× | ≥1.2× faster |
| power | 3 elements | 1.141× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.152× | ≥1.2× faster |
| logical and | 1,024 elements | 1.153× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.154× | ≥1.2× faster |
| mod | 3 elements | 1.155× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.156× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.157× | ≥1.2× faster |
| remainder | 3 elements | 1.159× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.162× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.165× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.170× | ≥1.2× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 1.170× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| exp | 1,024 elements | 1.175× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.184× | ≥1.2× faster |
| asarray | 3 elements | 0.943× | small creation: ≤1.05× slower |
| Output reuse: sqrt | 512 × 3, float64 | 1.192× | ≥1.2× faster |
| trunc | 3 elements | 1.193× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.996× | parity |
| Output reuse: arcsin | 8 × 3, float64 | 1.199× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.952× | small creation: ≤1.05× slower |

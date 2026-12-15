# Benchmark target status

1795/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.261× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.268× | ≥1.2× faster |
| rint | 1,024 elements | 0.327× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.340× | ≥1.2× faster |
| floor | 1,024 elements | 0.362× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.378× | ≥1.2× faster |
| ceil | 1,024 elements | 0.402× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.410× | ≥1.2× faster |
| trunc | 1,024 elements | 0.463× | ≥1.2× faster |
| divide | 1,024 elements | 0.481× | ≥1.2× faster |
| true divide | 1,024 elements | 0.483× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.494× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.495× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.500× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.516× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.539× | ≥1.2× faster |
| fmin | 1,024 elements | 0.547× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.568× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.569× | ≥1.2× faster |
| fmax | 1,024 elements | 0.584× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.593× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.594× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.616× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.620× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.620× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.628× | ≥1.2× faster |
| right shift | 1,024 elements | 0.640× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.640× | ≥1.2× faster |
| sign | 1,024 elements | 0.640× | ≥1.2× faster |
| maximum | 1,024 elements | 0.648× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.651× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.655× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.660× | ≥1.2× faster |
| minimum | 1,024 elements | 0.662× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.667× | ≥1.2× faster |
| around | 1,024 elements | 0.675× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.675× | ≥1.2× faster |
| round | 1,024 elements | 0.684× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.686× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.696× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.708× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.711× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.716× | ≥1.2× faster |
| not equal | 1,024 elements | 0.719× | ≥1.2× faster |
| equal | 1,024 elements | 0.721× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.723× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.727× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.733× | ≥1.2× faster |
| bincount | 1,024 elements | 0.740× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.742× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.750× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.757× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.763× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.767× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.771× | ≥1.2× faster |
| greater | 1,024 elements | 0.773× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.778× | ≥1.2× faster |
| arctan | 1,024 elements | 0.783× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.783× | ≥1.2× faster |
| argmax | 1,024 elements | 0.789× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.790× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 0.798× | ≥1.2× faster |
| less | 1,024 elements | 0.799× | ≥1.2× faster |
| isnan | 1,024 elements | 0.801× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.811× | ≥1.2× faster |
| left shift | 1,024 elements | 0.816× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.817× | ≥1.2× faster |
| less equal | 1,024 elements | 0.818× | ≥1.2× faster |
| greater equal | 1,024 elements | 0.824× | ≥1.2× faster |
| logical or | 1,024 elements | 0.825× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.829× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.837× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 0.848× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.849× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.850× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.854× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 0.858× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.859× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.859× | ≥1.2× faster |
| sqrt out | 512 elements | 0.865× | ≥1.2× faster |
| unique | 1,024 elements | 0.871× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.873× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 0.873× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.878× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 0.879× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 0.887× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.891× | ≥1.2× faster |
| isinf | 1,024 elements | 0.891× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.891× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.898× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.903× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.903× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.905× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.909× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.911× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 0.911× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 0.914× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.918× | ≥1.2× faster |
| logical and | 1,024 elements | 0.922× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.926× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.928× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.934× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 0.937× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 0.937× | ≥1.2× faster |
| logical not | 1,024 elements | 0.943× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 0.948× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 0.951× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.951× | ≥1.2× faster |
| argmin | 1,024 elements | 0.952× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 0.953× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.957× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.959× | ≥1.2× faster |
| mod | 1,024 elements | 0.961× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.964× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.971× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.974× | ≥1.2× faster |
| asarray | 1,024 elements | 0.978× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.979× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.980× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.981× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.984× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 0.984× | ≥1.2× faster |
| remainder | 1,024 elements | 0.985× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 0.986× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.989× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 0.989× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 0.994× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.001× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.002× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.002× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.008× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 1.009× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.013× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.013× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 1.014× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.015× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1.016× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.018× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.018× | ≥1.2× faster |
| integer minimum | 1,024 elements, int64 | 1.020× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.024× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 1.027× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.039× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.045× | ≥1.2× faster |
| log | 1,024 elements | 1.045× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.047× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.047× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.050× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.052× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.062× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.068× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.069× | ≥1.2× faster |
| pow | 1,024 elements | 1.073× | ≥1.2× faster |
| power | 1,024 elements | 1.074× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.079× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.092× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.095× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.097× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 1.097× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.098× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.099× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.100× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.100× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.100× | ≥1.2× faster |
| ptp | 1,024 elements | 1.104× | ≥1.2× faster |
| pow | 3 elements | 1.107× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.109× | ≥1.2× faster |
| power | 3 elements | 1.109× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| log1p | 1,024 elements | 1.115× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.120× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.122× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.130× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.131× | ≥1.2× faster |
| integer multiply | 1,024 elements, int64 | 1.131× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.136× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.138× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.139× | ≥1.2× faster |
| mod | 3 elements | 1.146× | ≥1.2× faster |
| remainder | 3 elements | 1.146× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.147× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.149× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.150× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.152× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.155× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.155× | ≥1.2× faster |
| normalize | 1,024 elements | 1.157× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.158× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.164× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.166× | ≥1.2× faster |
| exp | 1,024 elements | 1.168× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.168× | ≥1.2× faster |
| divmod | 1,024 elements | 1.170× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1.180× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.182× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.187× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.992× | parity |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1.191× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.196× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.950× | small creation: ≤1.05× slower |

# Benchmark target status

1803/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.274× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.290× | ≥1.2× faster |
| rint | 1,024 elements | 0.315× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.378× | ≥1.2× faster |
| floor | 1,024 elements | 0.390× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.400× | ≥1.2× faster |
| ceil | 1,024 elements | 0.427× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.452× | ≥1.2× faster |
| trunc | 1,024 elements | 0.455× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.460× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.471× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.497× | ≥1.2× faster |
| true divide | 1,024 elements | 0.512× | ≥1.2× faster |
| divide | 1,024 elements | 0.513× | ≥1.2× faster |
| logical xor | 1,024 elements | 0.528× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.533× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.540× | ≥1.2× faster |
| fmax | 1,024 elements | 0.545× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.545× | ≥1.2× faster |
| fmin | 1,024 elements | 0.564× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.566× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.577× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.598× | ≥1.2× faster |
| random.uniform | 1,024 elements | 0.619× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.640× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.648× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.656× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.658× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.659× | ≥1.2× faster |
| around | 1,024 elements | 0.662× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.668× | ≥1.2× faster |
| sign | 1,024 elements | 0.668× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.670× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.695× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.708× | ≥1.2× faster |
| count nonzero | 1,024 elements | 0.710× | ≥1.2× faster |
| Array method: min | 1,024 elements | 0.716× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.718× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.719× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.722× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.731× | ≥1.2× faster |
| right shift | 1,024 elements | 0.731× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.737× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.738× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.738× | ≥1.2× faster |
| bincount | 1,024 elements | 0.739× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.745× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.747× | ≥1.2× faster |
| round | 1,024 elements | 0.748× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.749× | ≥1.2× faster |
| around.decimals | 1,024 elements | 0.749× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.752× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.757× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.758× | ≥1.2× faster |
| round.decimals | 1,024 elements | 0.761× | ≥1.2× faster |
| minimum | 1,024 elements | 0.761× | ≥1.2× faster |
| maximum | 1,024 elements | 0.763× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.769× | ≥1.2× faster |
| in-place left shift | 1,024 elements | 0.770× | ≥1.2× faster |
| argmax | 1,024 elements | 0.770× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.773× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.774× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.777× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.783× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.790× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.802× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.804× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.810× | ≥1.2× faster |
| isnan | 1,024 elements | 0.812× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 0.815× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.828× | ≥1.2× faster |
| Output reuse: clip | 512 × 3, float64 | 0.839× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 0.848× | ≥1.2× faster |
| not equal | 1,024 elements | 0.854× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.855× | ≥1.2× faster |
| isfinite | 1,024 elements | 0.856× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 0.858× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.859× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.859× | ≥1.2× faster |
| isinf | 1,024 elements | 0.864× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 0.867× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 0.872× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.872× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.880× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 0.882× | ≥1.2× faster |
| equal | 1,024 elements | 0.886× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.888× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.888× | ≥1.2× faster |
| logical or | 1,024 elements | 0.890× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.897× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 0.900× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.904× | ≥1.2× faster |
| sqrt out | 512 elements | 0.908× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.915× | ≥1.2× faster |
| unique | 1,024 elements | 0.918× | ≥1.2× faster |
| arctan | 1,024 elements | 0.923× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.924× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.929× | ≥1.2× faster |
| greater | 1,024 elements | 0.930× | ≥1.2× faster |
| argmin | 1,024 elements | 0.934× | ≥1.2× faster |
| less | 1,024 elements | 0.935× | ≥1.2× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 0.941× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.944× | ≥1.2× faster |
| less equal | 1,024 elements | 0.947× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 0.948× | ≥1.2× faster |
| greater equal | 1,024 elements | 0.954× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.956× | ≥1.2× faster |
| asarray | 1,024 elements | 0.973× | ≥1.2× faster |
| remainder | 1,024 elements | 0.976× | ≥1.2× faster |
| left shift | 1,024 elements | 0.978× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 0.978× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 0.978× | ≥1.2× faster |
| mod | 1,024 elements | 0.979× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 0.988× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 0.989× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 0.991× | ≥1.2× faster |
| logical not | 1,024 elements | 0.991× | ≥1.2× faster |
| logical and | 1,024 elements | 0.992× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.995× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.996× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 0.998× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.007× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.007× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.011× | ≥1.2× faster |
| integer absolute | 1,024 elements, int64 | 1.019× | ≥1.2× faster |
| integer abs | 1,024 elements, int64 | 1.022× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.023× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.027× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.030× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.030× | ≥1.2× faster |
| log | 1,024 elements | 1.032× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.040× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.048× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.051× | ≥1.2× faster |
| floor divide | 1,024 elements | 1.065× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.066× | ≥1.2× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1.067× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.070× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.076× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.084× | ≥1.2× faster |
| pow | 1,024 elements | 1.085× | ≥1.2× faster |
| power | 3 elements | 1.086× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.086× | ≥1.2× faster |
| power | 1,024 elements | 1.087× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.090× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.095× | ≥1.2× faster |
| Output reuse: logical and | 512 × 3, float64 | 1.095× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.097× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.099× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.102× | ≥1.2× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1.102× | ≥1.2× faster |
| mod | 3 elements | 1.109× | ≥1.2× faster |
| in-place mod | 1,024 elements | 1.110× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.111× | ≥1.2× faster |
| integer operator.remainder | 1,024 elements, int64 | 1.114× | ≥1.2× faster |
| integer mod | 1,024 elements, int64 | 1.114× | ≥1.2× faster |
| integer remainder | 1,024 elements, int64 | 1.114× | ≥1.2× faster |
| ptp | 1,024 elements | 1.119× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.121× | ≥1.2× faster |
| log1p | 1,024 elements | 1.122× | ≥1.2× faster |
| pow | 3 elements | 1.125× | ≥1.2× faster |
| normalize | 1,024 elements | 1.129× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.132× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.133× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.137× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.140× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.140× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.141× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1.144× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.146× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.149× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.155× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.157× | ≥1.2× faster |
| exp | 1,024 elements | 1.157× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.160× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.160× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.161× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.162× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.163× | ≥1.2× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 1.169× | ≥1.2× faster |
| Arguments: clip aliases | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.985× | parity |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.188× | ≥1.2× faster |
| divmod | 1,024 elements | 1.188× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 1.189× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.191× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.192× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.195× | ≥1.2× faster |
| remainder | 3 elements | 1.195× | ≥1.2× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 1.198× | ≥1.2× faster |
| linalg.norm | 1,024 elements | 1.199× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.199× | ≥1.2× faster |
| integer operator.absolute | 1,024 elements, int64 | 1.200× | ≥1.2× faster |

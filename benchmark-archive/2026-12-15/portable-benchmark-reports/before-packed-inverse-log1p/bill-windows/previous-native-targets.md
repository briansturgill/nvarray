# Benchmark target status

1905/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sqrt | 512 × 3, float64 | 0.502× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.798× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.842× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.864× | ≥1.2× faster |
| log1p | 1,024 elements | 0.867× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.868× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.879× | ≥1.2× faster |
| arctan | 1,024 elements | 0.883× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.895× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.902× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.909× | ≥1.2× faster |
| divide | 1,024 elements | 0.914× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.919× | ≥1.2× faster |
| true divide | 1,024 elements | 0.933× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.947× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.949× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.950× | ≥1.2× faster |
| log | 1,024 elements | 0.954× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 0.959× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.959× | ≥1.2× faster |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.973× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 0.973× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.984× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.988× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.992× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.000× | ≥1.2× faster |
| log10 | 1,024 elements | 1.001× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.017× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.018× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.024× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 1.027× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 1.031× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.034× | ≥1.2× faster |
| divmod | 1,024 elements | 1.034× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.037× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.047× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.048× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.051× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.053× | ≥1.2× faster |
| bincount | 1,024 elements | 1.055× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 1.057× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.062× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.068× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 1.069× | ≥1.2× faster |
| not equal | 1,024 elements | 1.075× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.076× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.080× | ≥1.2× faster |
| exp | 1,024 elements | 1.089× | ≥1.2× faster |
| equal | 1,024 elements | 1.089× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.091× | ≥1.2× faster |
| hypot | 1,024 elements | 1.092× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.096× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.098× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.101× | ≥1.2× faster |
| less equal | 1,024 elements | 1.101× | ≥1.2× faster |
| logical not | 1,024 elements | 1.102× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.111× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| less | 1,024 elements | 1.112× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.119× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.122× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.128× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.130× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.133× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.134× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.135× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.137× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.150× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 1.156× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.157× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.165× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.185× | ≥1.2× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 1.188× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 1.189× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.189× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.193× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.196× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 1.199× | ≥1.2× faster |

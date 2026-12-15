# Benchmark target status

1906/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: logical not | 512 × 3, float64 | 0.782× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.845× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.905× | ≥1.2× faster |
| log10 | 1,024 elements | 0.911× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.923× | ≥1.2× faster |
| divide | 1,024 elements | 0.924× | ≥1.2× faster |
| true divide | 1,024 elements | 0.929× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.931× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.939× | ≥1.2× faster |
| log | 1,024 elements | 0.940× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.946× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.952× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.958× | ≥1.2× faster |
| asarray | 1,024 elements | 0.960× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.965× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.965× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.985× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.985× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.986× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 0.990× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.992× | ≥1.2× faster |
| arctan | 1,024 elements | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.000× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.000× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 1.013× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.013× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 1.019× | ≥1.2× faster |
| log1p | 1,024 elements | 1.022× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 1.024× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.026× | ≥1.2× faster |
| less equal | 1,024 elements | 1.029× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.029× | ≥1.2× faster |
| divmod | 1,024 elements | 1.037× | ≥1.2× faster |
| equal | 1,024 elements | 1.037× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.038× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.041× | ≥1.2× faster |
| less | 1,024 elements | 1.045× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.046× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.049× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.058× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.066× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.073× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.078× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.080× | ≥1.2× faster |
| bincount | 1,024 elements | 1.082× | ≥1.2× faster |
| operator.divmod | 1,024 elements | 1.083× | ≥1.2× faster |
| logical not | 1,024 elements | 1.089× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.093× | ≥1.2× faster |
| greater | 1,024 elements | 1.096× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 1.096× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.103× | ≥1.2× faster |
| hypot | 1,024 elements | 1.105× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.108× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.109× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.114× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.115× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.116× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.117× | ≥1.2× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.121× | ≥1.2× faster |
| exp | 1,024 elements | 1.122× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.126× | ≥1.2× faster |
| not equal | 1,024 elements | 1.128× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.129× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.130× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.151× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.157× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.157× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.158× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 1.161× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.162× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.173× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.177× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.178× | ≥1.2× faster |
| logical and | 1,024 elements | 1.186× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.993× | parity |
| vector norm: ord=3, axis=0 | 512 elements | 1.194× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.194× | ≥1.2× faster |
| interp | 1,024 elements | 1.195× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.199× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.199× | ≥1.2× faster |

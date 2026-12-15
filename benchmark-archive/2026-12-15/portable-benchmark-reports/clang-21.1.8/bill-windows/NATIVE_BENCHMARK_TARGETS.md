# Benchmark target status

1921/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arctan | 512 × 3, float64 | 0.659× | ≥1.2× faster |
| arctan | 1,024 elements | 0.678× | ≥1.2× faster |
| power | 1,024 elements | 0.699× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.701× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.712× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.721× | ≥1.2× faster |
| pow | 1,024 elements | 0.721× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.722× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.727× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.748× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.760× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.780× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.785× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.788× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.830× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.841× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.846× | ≥1.2× faster |
| arccos | 1,024 elements | 0.848× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.856× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 0.874× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 0.874× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.878× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.890× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.900× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.906× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.923× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.932× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.937× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.943× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.953× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 0.958× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.960× | ≥1.2× faster |
| log10 | 1,024 elements | 0.962× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.971× | ≥1.2× faster |
| sinh | 1,024 elements | 0.979× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.980× | ≥1.2× faster |
| log | 1,024 elements | 0.981× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.987× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.001× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.009× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.021× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.032× | ≥1.2× faster |
| asarray | 1,024 elements | 1.034× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 1.034× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| random.rand | 1,024 elements | 1.066× | ≥1.2× faster |
| log1p | 1,024 elements | 1.070× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.071× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.081× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.084× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.087× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.092× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.092× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.093× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.096× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.128× | ≥1.2× faster |
| bincount | 1,024 elements | 1.129× | ≥1.2× faster |
| hypot | 1,024 elements | 1.135× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.149× | ≥1.2× faster |
| divide | 1,024 elements | 1.151× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.169× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.176× | ≥1.2× faster |
| true divide | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.183× | ≥1.2× faster |
| fmax | 1,024 elements | 1.186× | ≥1.2× faster |
| exp | 1,024 elements | 1.186× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.188× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.993× | parity |
| Array method: transpose | 3 elements | 1.200× | ≥1.2× faster |

# Benchmark target status

1978/1997 comparisons meet their target across 3 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Named array constructors, including empty allocation, may be up to 1.05× slower for at most three elements. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| asarray | 1,024 elements | 0.971× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.978× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.036× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.098× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.129× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.143× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.146× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.179× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.183× | ≥1.2× faster |
| interp | 1,024 elements | 1.194× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.194× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 1.198× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |
| Array protocol: len | 3 int64 elements | 0.998× | parity |

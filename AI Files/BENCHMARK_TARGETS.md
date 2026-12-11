# Benchmark target status

1995/2009 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| asarray | 1,024 elements | 0.986× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| zeros | 1,024 elements | 1.036× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.038× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.072× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1.107× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.118× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.951× | parity |
| Output reuse: sqrt | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.154× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.165× | ≥1.2× faster |
| ascontiguousarray | 3 elements | 0.950× | small creation: ≤1.05× slower |

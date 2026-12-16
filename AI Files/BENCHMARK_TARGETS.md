# Benchmark target status

2000/2011 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| ascontiguousarray | 1,024 elements | 0.958× | ≥1.2× faster |
| asarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.104× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.124× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.139× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.164× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.185× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.991× | parity |

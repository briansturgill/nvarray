# Benchmark target status

1972/1997 comparisons meet their target across 3 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Named array constructors, including empty allocation, may be up to 1.05× slower for at most three elements. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 0.913× | ≥1.2× faster |
| asarray | 1,024 elements | 0.935× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.969× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 0.979× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 0.986× | ≥1.2× faster |
| ceil | 1,024 elements | 1.032× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.049× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.080× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.097× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.136× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.136× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.141× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.145× | ≥1.2× faster |
| Output reuse: left shift | 512 × 3, int64 | 1.153× | ≥1.2× faster |
| Output reuse: vecdot | 512 × 3, float64 | 1.177× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.184× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.186× | ≥1.2× faster |
| asarray | 3 elements | 0.946× | small creation: ≤1.05× slower |
| integer minimum | 1,024 elements, int64 | 1.193× | ≥1.2× faster |

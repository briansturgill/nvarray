# Benchmark target status

1931/1997 comparisons meet their target across 1 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Named array constructors, including empty allocation, may be up to 1.05× slower for at most three elements. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Array method: min | 1,024 elements | 0.551× | ≥1.2× faster |
| Array method: max | 1,024 elements | 0.555× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.571× | ≥1.2× faster |
| fmin | 1,024 elements | 0.577× | ≥1.2× faster |
| fmax | 1,024 elements | 0.577× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.598× | ≥1.2× faster |
| minimum | 1,024 elements | 0.641× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.664× | ≥1.2× faster |
| maximum | 1,024 elements | 0.693× | ≥1.2× faster |
| divide | 1,024 elements | 0.699× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.725× | ≥1.2× faster |
| true divide | 1,024 elements | 0.735× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.778× | ≥1.2× faster |
| ptp | 1,024 elements | 0.794× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.796× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.824× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.825× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.829× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.856× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.918× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.952× | ≥1.2× faster |
| asarray | 1,024 elements | 0.958× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| sqrt out | 512 elements | 1.000× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.006× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 1.031× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.033× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.052× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.058× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.077× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.082× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.085× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.088× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.094× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.106× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 1.106× | ≥1.2× faster |
| bincount | 1,024 elements | 1.123× | ≥1.2× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 1.126× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 1.132× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.137× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.144× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 1.145× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.955× | parity |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 1.148× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 1.150× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.154× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.966× | parity |
| logical and | 1,024 elements | 1.161× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.163× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.163× | ≥1.2× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 1.164× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 1.167× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.167× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.169× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.169× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.175× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.185× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.192× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.192× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.195× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.195× | ≥1.2× faster |
| fromiter | 1,024 elements | 1.198× | ≥1.2× faster |

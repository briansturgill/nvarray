# Benchmark target status

1887/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.353× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.358× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.377× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.380× | ≥1.2× faster |
| ceil | 1,024 elements | 0.410× | ≥1.2× faster |
| floor | 1,024 elements | 0.415× | ≥1.2× faster |
| trunc | 1,024 elements | 0.420× | ≥1.2× faster |
| rint | 1,024 elements | 0.490× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.534× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.657× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.691× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.692× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.751× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.793× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.808× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.810× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.817× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.826× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.827× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.828× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.835× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.841× | ≥1.2× faster |
| log | 1,024 elements | 0.844× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.849× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.858× | ≥1.2× faster |
| right shift | 1,024 elements | 0.858× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.859× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.865× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.869× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.872× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.872× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.874× | ≥1.2× faster |
| log2 | 1,024 elements | 0.875× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.885× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.897× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.903× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.904× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.908× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.908× | ≥1.2× faster |
| log1p | 1,024 elements | 0.911× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.927× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.931× | ≥1.2× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 0.933× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.937× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.938× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.944× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.947× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.951× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.951× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.956× | ≥1.2× faster |
| asarray | 1,024 elements | 0.956× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.956× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.960× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.963× | ≥1.2× faster |
| true divide | 1,024 elements | 0.981× | ≥1.2× faster |
| pow | 1,024 elements | 0.981× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.988× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.988× | ≥1.2× faster |
| power | 1,024 elements | 0.989× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| divide | 1,024 elements | 1.002× | ≥1.2× faster |
| left shift | 1,024 elements | 1.004× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.006× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.026× | ≥1.2× faster |
| arctan | 1,024 elements | 1.031× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.035× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.036× | ≥1.2× faster |
| exp | 1,024 elements | 1.037× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.038× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.075× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.077× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.081× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.082× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.094× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.095× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.096× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.099× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.107× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.111× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.111× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.122× | ≥1.2× faster |
| fmin.different | 1,024 elements | 1.123× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.124× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| logical not | 1,024 elements | 1.128× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.132× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.133× | ≥1.2× faster |
| divmod | 1,024 elements | 1.138× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.139× | ≥1.2× faster |
| fmax | 1,024 elements | 1.139× | ≥1.2× faster |
| interp | 1,024 elements | 1.147× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.153× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 1.161× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.162× | ≥1.2× faster |
| fmin | 1,024 elements | 1.162× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.167× | ≥1.2× faster |
| bincount | 1,024 elements | 1.176× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.177× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.179× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.988× | parity |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.188× | ≥1.2× faster |
| Array method: tolist | 1,024 elements | 0.992× | parity |
| mod | 1,024 elements | 1.190× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.196× | ≥1.2× faster |

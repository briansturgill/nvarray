# Benchmark target status

1886/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.343× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.346× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.354× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.369× | ≥1.2× faster |
| ceil | 1,024 elements | 0.419× | ≥1.2× faster |
| trunc | 1,024 elements | 0.430× | ≥1.2× faster |
| floor | 1,024 elements | 0.467× | ≥1.2× faster |
| rint | 1,024 elements | 0.483× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.654× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.663× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.707× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.727× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.808× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.813× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.817× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.821× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.822× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.822× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.836× | ≥1.2× faster |
| right shift | 1,024 elements | 0.846× | ≥1.2× faster |
| log | 1,024 elements | 0.849× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.850× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.852× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.859× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.860× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.870× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.870× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.874× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.874× | ≥1.2× faster |
| log1p | 1,024 elements | 0.877× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.878× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.883× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.884× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.897× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.897× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.908× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.911× | ≥1.2× faster |
| log2 | 1,024 elements | 0.912× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.918× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.918× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.924× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.936× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.940× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.941× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.943× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.943× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.953× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.959× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.960× | ≥1.2× faster |
| asarray | 1,024 elements | 0.960× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.962× | ≥1.2× faster |
| true divide | 1,024 elements | 0.977× | ≥1.2× faster |
| divide | 1,024 elements | 0.977× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.977× | ≥1.2× faster |
| pow | 1,024 elements | 0.984× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.988× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.990× | ≥1.2× faster |
| left shift | 1,024 elements | 0.998× | ≥1.2× faster |
| power | 1,024 elements | 1.000× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.000× | ≥1.2× faster |
| vecdot | 1,024 elements | 1.007× | ≥1.2× faster |
| random.rand | 1,024 elements | 1.012× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.013× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.014× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.017× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.033× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.034× | ≥1.2× faster |
| exp | 1,024 elements | 1.040× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.041× | ≥1.2× faster |
| fmin.different | 1,024 elements | 1.045× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.059× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.060× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.067× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| arctan | 1,024 elements | 1.079× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.092× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.094× | ≥1.2× faster |
| fmin | 1,024 elements | 1.095× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.097× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.107× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.114× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.116× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| logical not | 1,024 elements | 1.125× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| fmax | 1,024 elements | 1.127× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.128× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.134× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.136× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.137× | ≥1.2× faster |
| divmod | 1,024 elements | 1.137× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.141× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.152× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.156× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.158× | ≥1.2× faster |
| bincount | 1,024 elements | 1.158× | ≥1.2× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1.167× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.169× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.169× | ≥1.2× faster |
| interp | 1,024 elements | 1.174× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.174× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.176× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.185× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.195× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.996× | parity |
| Output reuse: log2 | 8 × 3, float64 | 1.196× | ≥1.2× faster |

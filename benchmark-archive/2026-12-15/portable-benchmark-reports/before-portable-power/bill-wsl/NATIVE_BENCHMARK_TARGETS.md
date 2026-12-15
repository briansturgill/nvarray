# Benchmark target status

1869/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: rint | 512 × 3, float64 | 0.359× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.370× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.373× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.395× | ≥1.2× faster |
| ceil | 1,024 elements | 0.408× | ≥1.2× faster |
| floor | 1,024 elements | 0.418× | ≥1.2× faster |
| trunc | 1,024 elements | 0.431× | ≥1.2× faster |
| rint | 1,024 elements | 0.469× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.557× | ≥1.2× faster |
| pow | 1,024 elements | 0.563× | ≥1.2× faster |
| power | 1,024 elements | 0.563× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.673× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.692× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.701× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.743× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.751× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.760× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.764× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.786× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.788× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.800× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.801× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.805× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.806× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.814× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.821× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.826× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.828× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.828× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.841× | ≥1.2× faster |
| right shift | 1,024 elements | 0.844× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.845× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.857× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.857× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.861× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.861× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.862× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.863× | ≥1.2× faster |
| asarray | 1,024 elements | 0.863× | ≥1.2× faster |
| log | 1,024 elements | 0.865× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.868× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.874× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.876× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.883× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.887× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.888× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.896× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.897× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.898× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.910× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.911× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.911× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.912× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.917× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.923× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.927× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.931× | ≥1.2× faster |
| arctan | 1,024 elements | 0.931× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.943× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.945× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.946× | ≥1.2× faster |
| true divide | 1,024 elements | 0.956× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.956× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.957× | ≥1.2× faster |
| log10 | 1,024 elements | 0.959× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.966× | ≥1.2× faster |
| divide | 1,024 elements | 0.967× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.972× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.985× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.987× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| isinf | 1,024 elements | 1.003× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.012× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.016× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.016× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.022× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.024× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.026× | ≥1.2× faster |
| log1p | 1,024 elements | 1.030× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.034× | ≥1.2× faster |
| exp | 1,024 elements | 1.034× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.041× | ≥1.2× faster |
| fmin.different | 1,024 elements | 1.043× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.044× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.046× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.055× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.056× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.056× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.063× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.066× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.069× | ≥1.2× faster |
| logical not | 1,024 elements | 1.069× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.070× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.083× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.087× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.094× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.095× | ≥1.2× faster |
| power | 3 elements | 1.099× | ≥1.2× faster |
| fmax | 1,024 elements | 1.099× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| fmin | 1,024 elements | 1.102× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.104× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.106× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.109× | ≥1.2× faster |
| pow | 3 elements | 1.116× | ≥1.2× faster |
| left shift | 1,024 elements | 1.116× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| bincount | 1,024 elements | 1.120× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.122× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.143× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.146× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.150× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.154× | ≥1.2× faster |
| interp | 1,024 elements | 1.154× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.155× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.158× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.171× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.182× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.188× | ≥1.2× faster |
| divmod | 1,024 elements | 1.195× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.197× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.999× | parity |

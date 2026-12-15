# Benchmark target status

1875/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.216× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.242× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.273× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.345× | ≥1.2× faster |
| trunc | 1,024 elements | 0.404× | ≥1.2× faster |
| ceil | 1,024 elements | 0.409× | ≥1.2× faster |
| floor | 1,024 elements | 0.412× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.461× | ≥1.2× faster |
| rint | 1,024 elements | 0.483× | ≥1.2× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 0.524× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.547× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.670× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.703× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.708× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.710× | ≥1.2× faster |
| log1p | 1,024 elements | 0.717× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.760× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.773× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.808× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.810× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.817× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.821× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.823× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.829× | ≥1.2× faster |
| log | 1,024 elements | 0.829× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.830× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.831× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.832× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.838× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.840× | ≥1.2× faster |
| right shift | 1,024 elements | 0.841× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.852× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.854× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.868× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.868× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.872× | ≥1.2× faster |
| log2 | 1,024 elements | 0.873× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.873× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.873× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.879× | ≥1.2× faster |
| arctan | 1,024 elements | 0.884× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.889× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.896× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.899× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 0.902× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.902× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.904× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.906× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.909× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.912× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.918× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.918× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.918× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.931× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 0.944× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.945× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.949× | ≥1.2× faster |
| Output reuse: square | 8 × 3, float64 | 0.956× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.963× | ≥1.2× faster |
| expm1 | 1,024 elements | 0.963× | ≥1.2× faster |
| asarray | 1,024 elements | 0.968× | ≥1.2× faster |
| pow | 1,024 elements | 0.968× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 0.973× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 0.973× | ≥1.2× faster |
| exp | 1,024 elements | 0.975× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 0.978× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 0.982× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.983× | ≥1.2× faster |
| divide | 1,024 elements | 0.983× | ≥1.2× faster |
| true divide | 1,024 elements | 0.984× | ≥1.2× faster |
| power | 1,024 elements | 0.986× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.999× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.004× | ≥1.2× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.012× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.016× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.019× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.020× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.029× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.029× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.045× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.053× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.056× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.059× | ≥1.2× faster |
| fmin.different | 1,024 elements | 1.060× | ≥1.2× faster |
| Output reuse: add | 512 × 3, float64 | 1.061× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.061× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.063× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.070× | ≥1.2× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.073× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.075× | ≥1.2× faster |
| left shift | 1,024 elements | 1.077× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.087× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.108× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.108× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.111× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.119× | ≥1.2× faster |
| logical not | 1,024 elements | 1.120× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.122× | ≥1.2× faster |
| fmax | 1,024 elements | 1.125× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.126× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.130× | ≥1.2× faster |
| power | 3 elements | 1.131× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.137× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.137× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.139× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.140× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.148× | ≥1.2× faster |
| pow | 3 elements | 1.153× | ≥1.2× faster |
| interp | 1,024 elements | 1.158× | ≥1.2× faster |
| fmin | 1,024 elements | 1.166× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.175× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.176× | ≥1.2× faster |
| Array protocol: len | 3 int64 elements | 0.987× | parity |
| mod | 1,024 elements | 1.192× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.193× | ≥1.2× faster |
| remainder | 1,024 elements | 1.195× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.196× | ≥1.2× faster |

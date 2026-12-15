# Benchmark target status

1863/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: floor | 512 × 3, float64 | 0.356× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.357× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.361× | ≥1.2× faster |
| ceil | 1,024 elements | 0.370× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.371× | ≥1.2× faster |
| floor | 1,024 elements | 0.412× | ≥1.2× faster |
| trunc | 1,024 elements | 0.423× | ≥1.2× faster |
| rint | 1,024 elements | 0.468× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.682× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.686× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.709× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.720× | ≥1.2× faster |
| pow | 1,024 elements | 0.730× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.735× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.783× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.814× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.817× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.828× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.829× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.831× | ≥1.2× faster |
| right shift | 1,024 elements | 0.838× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.840× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.840× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.845× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.849× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.856× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.858× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.865× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.865× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.868× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.868× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.868× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.870× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.871× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.873× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.877× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.878× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.879× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.883× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.886× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.888× | ≥1.2× faster |
| log | 1,024 elements | 0.889× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.897× | ≥1.2× faster |
| log1p | 1,024 elements | 0.899× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.900× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.905× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.908× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.915× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.918× | ≥1.2× faster |
| log2 | 1,024 elements | 0.921× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.922× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.930× | ≥1.2× faster |
| arctan | 1,024 elements | 0.935× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.935× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.935× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.936× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.939× | ≥1.2× faster |
| power | 1,024 elements | 0.942× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.942× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 0.946× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.946× | ≥1.2× faster |
| asarray | 1,024 elements | 0.956× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.960× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.964× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.967× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.970× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.971× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.971× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.974× | ≥1.2× faster |
| true divide | 1,024 elements | 0.977× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.978× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.978× | ≥1.2× faster |
| divide | 1,024 elements | 0.979× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.982× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 0.988× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| fmax | 1,024 elements | 1.009× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.014× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.025× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.026× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.028× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.030× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.041× | ≥1.2× faster |
| fmin | 1,024 elements | 1.049× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.052× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.056× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.056× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.059× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.059× | ≥1.2× faster |
| integer minimum | 1,024 elements, int64 | 1.059× | ≥1.2× faster |
| left shift | 1,024 elements | 1.064× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.072× | ≥1.2× faster |
| integer maximum | 1,024 elements, int64 | 1.076× | ≥1.2× faster |
| exp | 1,024 elements | 1.083× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.086× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.087× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.099× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 1.103× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.108× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| logical not | 1,024 elements | 1.111× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.112× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.128× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.130× | ≥1.2× faster |
| bincount | 1,024 elements | 1.130× | ≥1.2× faster |
| pow | 3 elements | 1.132× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.133× | ≥1.2× faster |
| power | 3 elements | 1.133× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.139× | ≥1.2× faster |
| Arguments: bincount weights | 512 elements | 1.143× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.144× | ≥1.2× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1.148× | ≥1.2× faster |
| divmod | 1,024 elements | 1.149× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.149× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.163× | ≥1.2× faster |
| interp | 1,024 elements | 1.164× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.168× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.174× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.175× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.983× | parity |
| Array protocol: reversed | 3 int64 elements | 1.181× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.182× | ≥1.2× faster |
| mod | 1,024 elements | 1.185× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.188× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.190× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.190× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.191× | ≥1.2× faster |

# Benchmark target status

1869/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: trunc | 512 × 3, float64 | 0.350× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.358× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 0.361× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.374× | ≥1.2× faster |
| floor | 1,024 elements | 0.396× | ≥1.2× faster |
| ceil | 1,024 elements | 0.417× | ≥1.2× faster |
| trunc | 1,024 elements | 0.443× | ≥1.2× faster |
| rint | 1,024 elements | 0.460× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.531× | ≥1.2× faster |
| power | 1,024 elements | 0.549× | ≥1.2× faster |
| pow | 1,024 elements | 0.554× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.638× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.677× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.677× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.678× | ≥1.2× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.686× | ≥1.2× faster |
| Output reuse: floor divide | 512 × 3, float64 | 0.690× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.703× | ≥1.2× faster |
| Output reuse: remainder | 512 × 3, float64 | 0.707× | ≥1.2× faster |
| arctan | 1,024 elements | 0.715× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.719× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.729× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.729× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.736× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.750× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.784× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 0.790× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.795× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.798× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.798× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 0.804× | ≥1.2× faster |
| asarray | 1,024 elements | 0.812× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.814× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.816× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.827× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.829× | ≥1.2× faster |
| log | 1,024 elements | 0.832× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.839× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.841× | ≥1.2× faster |
| arccos | 1,024 elements | 0.845× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.846× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 0.846× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.847× | ≥1.2× faster |
| operator.right shift | 1,024 elements | 0.849× | ≥1.2× faster |
| right shift | 1,024 elements | 0.850× | ≥1.2× faster |
| log1p | 1,024 elements | 0.852× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.855× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.864× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.865× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.867× | ≥1.2× faster |
| log2 | 1,024 elements | 0.868× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 0.869× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 0.875× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.883× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.884× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 0.884× | ≥1.2× faster |
| Output reuse: log2 | 512 × 3, float64 | 0.886× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 0.887× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 0.890× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.899× | ≥1.2× faster |
| vecdot | 1,024 elements | 0.901× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.907× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.909× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 0.912× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 0.915× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 0.917× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.917× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 0.917× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 0.917× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 0.930× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.934× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.935× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 0.944× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 0.944× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.960× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.969× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.000× | ≥1.2× faster |
| isfinite | 1,024 elements | 1.004× | ≥1.2× faster |
| divide | 1,024 elements | 1.006× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.011× | ≥1.2× faster |
| true divide | 1,024 elements | 1.012× | ≥1.2× faster |
| asarray | 3 elements | 0.812× | small creation: ≤1.05× slower |
| Output reuse: arcsin | 8 × 3, float64 | 1.027× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.028× | ≥1.2× faster |
| random.uniform | 1,024 elements | 1.034× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 1.037× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.037× | ≥1.2× faster |
| exp | 1,024 elements | 1.051× | ≥1.2× faster |
| integer not equal | 1,024 elements, int64 | 1.062× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.063× | ≥1.2× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.068× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.070× | ≥1.2× faster |
| fmin.different | 1,024 elements | 1.071× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.074× | ≥1.2× faster |
| power | 3 elements | 1.077× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.080× | ≥1.2× faster |
| Arguments: stack axis | 512 × 3, float64 | 1.084× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.087× | ≥1.2× faster |
| logical not | 1,024 elements | 1.087× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.088× | ≥1.2× faster |
| left shift | 1,024 elements | 1.090× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.091× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.091× | ≥1.2× faster |
| integer operator.equal | 1,024 elements, int64 | 1.094× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.098× | ≥1.2× faster |
| fmax | 1,024 elements | 1.099× | ≥1.2× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1.103× | ≥1.2× faster |
| pow | 3 elements | 1.110× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| interp | 1,024 elements | 1.122× | ≥1.2× faster |
| fmin | 1,024 elements | 1.135× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.138× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.143× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.149× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.150× | ≥1.2× faster |
| integer operator.not equal | 1,024 elements, int64 | 1.152× | ≥1.2× faster |
| bincount | 1,024 elements | 1.162× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.163× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.170× | ≥1.2× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.176× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.177× | ≥1.2× faster |
| mod | 1,024 elements | 1.187× | ≥1.2× faster |

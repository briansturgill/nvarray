# Benchmark target status

1870/1997 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: ceil | 512 × 3, float64 | 0.225× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 0.280× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 0.313× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 0.318× | ≥1.2× faster |
| ceil | 1,024 elements | 0.349× | ≥1.2× faster |
| floor | 1,024 elements | 0.390× | ≥1.2× faster |
| trunc | 1,024 elements | 0.404× | ≥1.2× faster |
| rint | 1,024 elements | 0.405× | ≥1.2× faster |
| Output reuse: minimum | 512 × 3, float64 | 0.415× | ≥1.2× faster |
| Output reuse: maximum | 512 × 3, float64 | 0.435× | ≥1.2× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 0.506× | ≥1.2× faster |
| Output reuse: round | 512 × 3, float64 | 0.514× | ≥1.2× faster |
| fmin.different | 1,024 elements | 0.516× | ≥1.2× faster |
| fmin | 1,024 elements | 0.520× | ≥1.2× faster |
| fmax | 1,024 elements | 0.529× | ≥1.2× faster |
| Output reuse: isnan | 512 × 3, float64 | 0.535× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.557× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.558× | ≥1.2× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 0.576× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 0.596× | ≥1.2× faster |
| maximum | 1,024 elements | 0.598× | ≥1.2× faster |
| minimum | 1,024 elements | 0.613× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 0.614× | ≥1.2× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.624× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.626× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 0.636× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 0.640× | ≥1.2× faster |
| Output reuse: fmin | 512 × 3, float64 | 0.665× | ≥1.2× faster |
| Output reuse: sin | 512 × 3, float64 | 0.670× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 0.675× | ≥1.2× faster |
| arctan | 1,024 elements | 0.676× | ≥1.2× faster |
| pow | 1,024 elements | 0.693× | ≥1.2× faster |
| power | 1,024 elements | 0.701× | ≥1.2× faster |
| Output reuse: sqrt | 512 × 3, float64 | 0.704× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.711× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 0.712× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 0.732× | ≥1.2× faster |
| arcsin | 1,024 elements | 0.734× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.734× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.741× | ≥1.2× faster |
| argmax | 1,024 elements | 0.748× | ≥1.2× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 0.752× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.752× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 0.754× | ≥1.2× faster |
| cos | 1,024 elements | 0.757× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 0.765× | ≥1.2× faster |
| argmin | 1,024 elements | 0.766× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.779× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 0.786× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.797× | ≥1.2× faster |
| sqrt | 1,024 elements | 0.826× | ≥1.2× faster |
| Output reuse: isinf | 512 × 3, float64 | 0.837× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 0.845× | ≥1.2× faster |
| arccos | 1,024 elements | 0.848× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.852× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 0.852× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.857× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.858× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 0.859× | ≥1.2× faster |
| sin | 1,024 elements | 0.861× | ≥1.2× faster |
| arctan2 | 1,024 elements | 0.874× | ≥1.2× faster |
| around | 1,024 elements | 0.884× | ≥1.2× faster |
| round | 1,024 elements | 0.888× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 0.889× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 0.898× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 0.917× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 0.922× | ≥1.2× faster |
| Arguments: round decimals | 512 × 3, float64 | 0.924× | ≥1.2× faster |
| logical and | 1,024 elements | 0.925× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 0.925× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.936× | ≥1.2× faster |
| integer less | 1,024 elements, int64 | 0.937× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.938× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 0.938× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.946× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 0.950× | ≥1.2× faster |
| sqrt out | 512 elements | 0.952× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.965× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 0.970× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.977× | ≥1.2× faster |
| log | 1,024 elements | 0.982× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 0.984× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.986× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 0.996× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| sinh | 1,024 elements | 1.008× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.013× | ≥1.2× faster |
| log10 | 1,024 elements | 1.020× | ≥1.2× faster |
| asarray | 1,024 elements | 1.022× | ≥1.2× faster |
| Array method: min | 1,024 elements | 1.023× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.023× | ≥1.2× faster |
| isnan | 1,024 elements | 1.024× | ≥1.2× faster |
| Array method: max | 1,024 elements | 1.026× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 1.027× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.030× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.031× | ≥1.2× faster |
| integer operator.less equal | 1,024 elements, int64 | 1.042× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.054× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.056× | ≥1.2× faster |
| integer operator.greater equal | 1,024 elements, int64 | 1.057× | ≥1.2× faster |
| round.decimals | 1,024 elements | 1.060× | ≥1.2× faster |
| around.decimals | 1,024 elements | 1.062× | ≥1.2× faster |
| sin out | 512 elements | 1.080× | ≥1.2× faster |
| log1p | 1,024 elements | 1.081× | ≥1.2× faster |
| random.rand | 1,024 elements | 1.083× | ≥1.2× faster |
| integer operator.greater | 1,024 elements, int64 | 1.086× | ≥1.2× faster |
| sort | 1,024 elements, non-monotonic, repeated | 1.086× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.090× | ≥1.2× faster |
| hypot | 1,024 elements | 1.097× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.109× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.112× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| divide | 1,024 elements | 1.131× | ≥1.2× faster |
| bincount | 1,024 elements | 1.139× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.142× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.151× | ≥1.2× faster |
| true divide | 1,024 elements | 1.159× | ≥1.2× faster |
| exp | 1,024 elements | 1.166× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 1.170× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.185× | ≥1.2× faster |
| integer equal | 1,024 elements, int64 | 1.188× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.189× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 1.196× | ≥1.2× faster |
| vector norm: ord=3, axis=0 | 512 elements | 1.196× | ≥1.2× faster |

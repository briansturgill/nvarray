# Benchmark target status

2147/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sum Boolean rows | 512 × 64, bool | 0.807× | ≥2.0× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 0.489× | ≥1.2× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.524× | ≥1.2× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 0.906× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.958× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.975× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 0.977× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.998× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.008× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.010× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 0.607× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.019× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.034× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.035× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.038× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.039× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.039× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.043× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.063× | ≥2.0× faster |
| isclose | 128 × 128, strided int64, broadcast column | 0.638× | ≥1.2× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.122× | ≥2.0× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.208× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.229× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.264× | ≥2.0× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.275× | ≥2.0× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.276× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.311× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.320× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.331× | ≥2.0× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.339× | ≥2.0× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.346× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.361× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.362× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.371× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.374× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.380× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.400× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.408× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.445× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.445× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.447× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.453× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.482× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.483× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.525× | ≥2.0× faster |
| asarray | 1,024 elements | 0.944× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.964× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.618× | ≥2.0× faster |
| log10 | 1,024 elements | 0.977× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.639× | ≥2.0× faster |
| arcsinh | 1,024 elements | 0.985× | ≥1.2× faster |
| power | 1,024 elements | 0.987× | ≥1.2× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.647× | ≥2.0× faster |
| pow | 1,024 elements | 0.988× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.992× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.672× | ≥2.0× faster |
| Output reuse: sin | 8 × 3, float64 | 1.676× | ≥2.0× faster |
| sinh | 1,024 elements | 1.012× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.688× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.690× | ≥2.0× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.019× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.020× | ≥1.2× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 1.701× | ≥2.0× faster |
| arctan2 | 1,024 elements | 1.023× | ≥1.2× faster |
| log1p | 1,024 elements | 1.023× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.027× | ≥1.2× faster |
| arctan | 1,024 elements | 1.027× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.028× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.028× | ≥1.2× faster |
| log | 1,024 elements | 1.028× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.029× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.715× | ≥2.0× faster |
| Column-major output: add | 128 × 256, int64, transposed | 1.030× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.030× | ≥1.2× faster |
| log2 | 1,024 elements | 1.033× | ≥1.2× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.724× | ≥2.0× faster |
| arccos | 1,024 elements | 1.035× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.727× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.040× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.045× | ≥1.2× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.747× | ≥2.0× faster |
| Arguments: array copy | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.052× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.052× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.053× | ≥1.2× faster |
| exp | 1,024 elements | 1.053× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.053× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.059× | ≥1.2× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.765× | ≥2.0× faster |
| Output reuse: amax | 512 × 3, float64 | 1.766× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.766× | ≥2.0× faster |
| sin | 1,024 elements | 1.060× | ≥1.2× faster |
| tan | 1,024 elements | 1.065× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.065× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.781× | ≥2.0× faster |
| sin out | 512 elements | 1.072× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.800× | ≥2.0× faster |
| cos | 1,024 elements | 1.081× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.803× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.819× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.822× | ≥2.0× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.100× | ≥1.2× faster |
| Output reuse: square | 8 × 3, float64 | 1.843× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.845× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.114× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.857× | ≥2.0× faster |
| Output reuse: amin | 512 × 3, float64 | 1.873× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.873× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.873× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.127× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.128× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.131× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.890× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.896× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.905× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.906× | ≥2.0× faster |
| Output reuse: abs | 512 × 3, float64 | 1.911× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.918× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.920× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 1.153× | ≥1.2× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.925× | ≥2.0× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.926× | ≥2.0× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 1.157× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.164× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.169× | ≥1.2× faster |
| Strided predicates: isinf | 128 × 256, float64, transposed, column-major output | 1.177× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.966× | ≥2.0× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.966× | ≥2.0× faster |
| asarray | 3 elements | 0.937× | small creation: ≤1.05× slower |
| Array method: reshape | 1,024 elements | 1.181× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.182× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.969× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.970× | ≥2.0× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.976× | ≥2.0× faster |
| Array protocol: reversed | 3 int64 elements | 1.187× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 1.985× | ≥2.0× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.987× | ≥2.0× faster |

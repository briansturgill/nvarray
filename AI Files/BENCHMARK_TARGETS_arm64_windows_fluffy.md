# Benchmark target status

2155/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:27 Mountain Standard Time on **fluffy**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: log10 | 512 × 3, float64 | 0.962× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.984× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 0.991× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.002× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.002× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.004× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.010× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.016× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.017× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.019× | ≥2.0× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.020× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.023× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.026× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.029× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.043× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.055× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.056× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.062× | ≥2.0× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.122× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.125× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.273× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.276× | ≥2.0× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.321× | ≥2.0× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.322× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.334× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.334× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.358× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.361× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.363× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.366× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.388× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.396× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.397× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.425× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.450× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.450× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.456× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.461× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.487× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.499× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.505× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 1.533× | ≥2.0× faster |
| asarray | 1,024 elements | 0.927× | ≥1.2× faster |
| log10 | 1,024 elements | 0.939× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.952× | ≥1.2× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.596× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.611× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.614× | ≥2.0× faster |
| arctan2 | 1,024 elements | 0.975× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.628× | ≥2.0× faster |
| arcsinh | 1,024 elements | 0.979× | ≥1.2× faster |
| pow | 1,024 elements | 0.986× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.644× | ≥2.0× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.647× | ≥2.0× faster |
| power | 1,024 elements | 0.989× | ≥1.2× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 1.657× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.658× | ≥2.0× faster |
| Output reuse: tan | 8 × 3, float64 | 1.662× | ≥2.0× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.672× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.675× | ≥2.0× faster |
| sinh | 1,024 elements | 1.009× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| log1p | 1,024 elements | 1.017× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.018× | ≥1.2× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.704× | ≥2.0× faster |
| Output reuse: square | 512 × 3, float64 | 1.705× | ≥2.0× faster |
| arcsin | 1,024 elements | 1.025× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.714× | ≥2.0× faster |
| arctan | 1,024 elements | 1.029× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.716× | ≥2.0× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.030× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.032× | ≥1.2× faster |
| log2 | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.036× | ≥1.2× faster |
| log | 1,024 elements | 1.036× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.041× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.043× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.044× | ≥1.2× faster |
| exp | 1,024 elements | 1.048× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.050× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.056× | ≥1.2× faster |
| sin | 1,024 elements | 1.056× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.059× | ≥1.2× faster |
| Output reuse: amax | 512 × 3, float64 | 1.769× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.770× | ≥2.0× faster |
| cos | 1,024 elements | 1.063× | ≥1.2× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.774× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.065× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.775× | ≥2.0× faster |
| Column-major output: square | 128 × 256, float64, transposed | 1.068× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.068× | ≥1.2× faster |
| sin out | 512 elements | 1.070× | ≥1.2× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 1.790× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.800× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.812× | ≥2.0× faster |
| tan | 1,024 elements | 1.088× | ≥1.2× faster |
| arccos | 1,024 elements | 1.096× | ≥1.2× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.827× | ≥2.0× faster |
| Arguments: array copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.100× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.842× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.847× | ≥2.0× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.851× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.855× | ≥2.0× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.116× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.118× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.121× | ≥1.2× faster |
| Output reuse: divide | 512 × 3, float64 | 1.871× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 1.123× | ≥1.2× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.873× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.124× | ≥1.2× faster |
| Output reuse: amin | 512 × 3, float64 | 1.877× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.880× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.891× | ≥2.0× faster |
| Output reuse: abs | 512 × 3, float64 | 1.894× | ≥2.0× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.909× | ≥2.0× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.917× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.929× | ≥2.0× faster |
| Output reuse: greater | 512 × 3, float64 | 1.931× | ≥2.0× faster |
| asarray | 3 elements | 0.920× | small creation: ≤1.05× slower |
| Output reuse: isfinite | 512 × 3, float64 | 1.942× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.167× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.945× | ≥2.0× faster |
| Array protocol: reversed | 3 int64 elements | 1.171× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.952× | ≥2.0× faster |
| Output reuse: equal | 512 × 3, float64 | 1.958× | ≥2.0× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.958× | ≥2.0× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 1.958× | ≥2.0× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.962× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.963× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.967× | ≥2.0× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.971× | ≥2.0× faster |
| ascontiguousarray | 3 elements | 0.947× | small creation: ≤1.05× slower |
| Array method: reshape | 1,024 elements | 1.195× | ≥1.2× faster |

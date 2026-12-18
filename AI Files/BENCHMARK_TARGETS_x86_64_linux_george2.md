# Benchmark target status

2126/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: log | 512 × 3, float64 | 0.948× | ≥2.0× faster |
| inner | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.598× | ≥1.2× faster |
| dot | 4 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.600× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.007× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.008× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.010× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.012× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.013× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.015× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.026× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.035× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.039× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.045× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.057× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.059× | ≥2.0× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 0.637× | ≥1.2× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.067× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.086× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.105× | ≥2.0× faster |
| dot | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.668× | ≥1.2× faster |
| inner | 32 × 4 × 128 and 16 vectors, float64, stepped inputs | 0.668× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.115× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.120× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.124× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.127× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.147× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.148× | ≥2.0× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.695× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.162× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.164× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.228× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.272× | ≥2.0× faster |
| Order queries: argmax | 256 × 128 float64, axis 1 | 0.768× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.292× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.307× | ≥2.0× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 0.802× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.358× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.364× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.375× | ≥2.0× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.395× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.402× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.417× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.440× | ≥2.0× faster |
| Strided predicates: isfinite | 256 × 128, float64, fully reversed | 0.864× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 0.873× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.491× | ≥2.0× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.499× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.511× | ≥2.0× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 1.564× | ≥2.0× faster |
| asarray | 1,024 elements | 0.942× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 0.944× | ≥1.2× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 1.577× | ≥2.0× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.580× | ≥2.0× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 1.581× | ≥2.0× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 1.589× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.959× | ≥1.2× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 1.599× | ≥2.0× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 1.600× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.606× | ≥2.0× faster |
| Strided predicates: isnan | 256 × 128, float64, fully reversed | 0.970× | ≥1.2× faster |
| log | 1,024 elements | 0.973× | ≥1.2× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.624× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.630× | ≥2.0× faster |
| Output reuse: nanmin across rows | 512 × 64, float64 | 1.634× | ≥2.0× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 1.648× | ≥2.0× faster |
| Output reuse: tan | 8 × 3, float64 | 1.656× | ≥2.0× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.674× | ≥2.0× faster |
| Output reuse: remainder | 8 × 3, float64 | 1.678× | ≥2.0× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.009× | ≥1.2× faster |
| power | 1,024 elements | 1.010× | ≥1.2× faster |
| pow | 1,024 elements | 1.011× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.014× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.016× | ≥1.2× faster |
| sinh | 1,024 elements | 1.017× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.017× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.017× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.018× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.021× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.026× | ≥1.2× faster |
| log10 | 1,024 elements | 1.028× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.029× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.029× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.029× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.717× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.030× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.032× | ≥1.2× faster |
| log1p | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.032× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.032× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.033× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.035× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.038× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.039× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.039× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.041× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.735× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.042× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.737× | ≥2.0× faster |
| arctan | 1,024 elements | 1.043× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.043× | ≥1.2× faster |
| arccos | 1,024 elements | 1.045× | ≥1.2× faster |
| tan | 1,024 elements | 1.046× | ≥1.2× faster |
| sin | 1,024 elements | 1.047× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.047× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.047× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.049× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.050× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.050× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.051× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.056× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.060× | ≥1.2× faster |
| Output reuse: add | 512 × 3, float64 | 1.774× | ≥2.0× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.065× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.066× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.067× | ≥1.2× faster |
| log2 | 1,024 elements | 1.074× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.792× | ≥2.0× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.076× | ≥1.2× faster |
| exp | 1,024 elements | 1.077× | ≥1.2× faster |
| Output reuse: subtract | 512 × 3, float64 | 1.800× | ≥2.0× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.801× | ≥2.0× faster |
| Output reuse: multiply | 512 × 3, float64 | 1.805× | ≥2.0× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.084× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.087× | ≥1.2× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.815× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.095× | ≥1.2× faster |
| sin out | 512 elements | 1.095× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.095× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.835× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.844× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.846× | ≥2.0× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1.109× | ≥1.2× faster |
| cos | 1,024 elements | 1.112× | ≥1.2× faster |
| Output reuse: nanmax across strided rows | 512 × 64, float64, step -1 | 1.861× | ≥2.0× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.117× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.118× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.118× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.118× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.119× | ≥1.2× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.867× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.868× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.868× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.122× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.874× | ≥2.0× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.875× | ≥2.0× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.888× | ≥2.0× faster |
| divmod | 1,024 elements | 1.135× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.141× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.143× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.151× | ≥1.2× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.927× | ≥2.0× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.160× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.167× | ≥1.2× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.950× | ≥2.0× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.963× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.966× | ≥2.0× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.181× | ≥1.2× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 1.182× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.187× | ≥1.2× faster |
| asarray | 3 elements | 0.943× | small creation: ≤1.05× slower |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.189× | ≥1.2× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.987× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.988× | ≥2.0× faster |

# Benchmark target status

2162/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:24 Mountain Standard Time on **fred**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: log10 | 512 × 3, float64 | 0.962× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.975× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.999× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.007× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.012× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.019× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.032× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.037× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.039× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.041× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.061× | ≥2.0× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.065× | ≥2.0× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.153× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.274× | ≥2.0× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.324× | ≥2.0× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.326× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.328× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.337× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.372× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.373× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.384× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.394× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.402× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.430× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.431× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.437× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.450× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.455× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.464× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.466× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.502× | ≥2.0× faster |
| asarray | 1,024 elements | 0.947× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 0.955× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.597× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.960× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.612× | ≥2.0× faster |
| log10 | 1,024 elements | 0.969× | ≥1.2× faster |
| arcsinh | 1,024 elements | 0.983× | ≥1.2× faster |
| pow | 1,024 elements | 0.993× | ≥1.2× faster |
| power | 1,024 elements | 0.993× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.000× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.000× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.668× | ≥2.0× faster |
| sinh | 1,024 elements | 1.007× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.692× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.017× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.696× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.703× | ≥2.0× faster |
| log1p | 1,024 elements | 1.022× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.022× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.025× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.026× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.027× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.028× | ≥1.2× faster |
| arctan | 1,024 elements | 1.029× | ≥1.2× faster |
| Column-major output: sqrt | 128 × 256, float64, transposed | 1.030× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.030× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.719× | ≥2.0× faster |
| log2 | 1,024 elements | 1.032× | ≥1.2× faster |
| log | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.034× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.038× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.041× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.044× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.045× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.050× | ≥1.2× faster |
| exp | 1,024 elements | 1.053× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.056× | ≥1.2× faster |
| arccos | 1,024 elements | 1.060× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.767× | ≥2.0× faster |
| Output reuse: amax | 512 × 3, float64 | 1.769× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.773× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.776× | ≥2.0× faster |
| sin | 1,024 elements | 1.068× | ≥1.2× faster |
| tan | 1,024 elements | 1.070× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.789× | ≥2.0× faster |
| sin out | 512 elements | 1.082× | ≥1.2× faster |
| cos | 1,024 elements | 1.090× | ≥1.2× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.090× | ≥1.2× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.821× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.831× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.835× | ≥2.0× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.111× | ≥1.2× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.854× | ≥2.0× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.864× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.866× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.868× | ≥2.0× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 1.870× | ≥2.0× faster |
| Output reuse: amin | 512 × 3, float64 | 1.875× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.875× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.884× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.909× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.909× | ≥2.0× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.910× | ≥2.0× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.912× | ≥2.0× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 1.912× | ≥2.0× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.150× | ≥1.2× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.917× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.920× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.153× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.928× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.932× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.937× | ≥2.0× faster |
| Output reuse: greater | 512 × 3, float64 | 1.940× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.167× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.170× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.171× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 1.951× | ≥2.0× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.954× | ≥2.0× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.958× | ≥2.0× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 1.959× | ≥2.0× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.961× | ≥2.0× faster |
| Column-major output: add | 128 × 256, float64, transposed | 1.184× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.185× | ≥1.2× faster |
| asarray | 3 elements | 0.941× | small creation: ≤1.05× slower |
| Output reuse: trunc | 512 × 3, float64 | 1.981× | ≥2.0× faster |
| Output reuse: equal | 512 × 3, float64 | 1.982× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.985× | ≥2.0× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.987× | ≥2.0× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.193× | ≥1.2× faster |

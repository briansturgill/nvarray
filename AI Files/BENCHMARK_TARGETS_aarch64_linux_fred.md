# Benchmark target status

2182/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:27 MST on **fred**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 0.608× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.017× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.025× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.033× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.037× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.038× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.038× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.040× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.042× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.046× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.059× | ≥2.0× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 0.654× | ≥1.2× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 0.665× | ≥1.2× faster |
| Output reuse: tan | 512 × 3, float64 | 1.115× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.150× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.176× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.223× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.292× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.322× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.353× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.362× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.368× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.375× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.420× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.448× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 0.888× | ≥1.2× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.513× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.513× | ≥2.0× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 0.944× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.598× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.612× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.968× | ≥1.2× faster |
| asarray | 1,024 elements | 0.975× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.637× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.668× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.009× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.687× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.014× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.018× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.021× | ≥1.2× faster |
| log10 | 1,024 elements | 1.024× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.025× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.028× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.716× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.031× | ≥1.2× faster |
| sinh | 1,024 elements | 1.032× | ≥1.2× faster |
| arccos | 1,024 elements | 1.035× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.035× | ≥1.2× faster |
| sin | 1,024 elements | 1.039× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.042× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.042× | ≥1.2× faster |
| log1p | 1,024 elements | 1.045× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.743× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.745× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.048× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.049× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 1.050× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.752× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.052× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.056× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.060× | ≥1.2× faster |
| cos | 1,024 elements | 1.061× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| arctan | 1,024 elements | 1.072× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.072× | ≥1.2× faster |
| tan | 1,024 elements | 1.075× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.811× | ≥2.0× faster |
| sin out | 512 elements | 1.090× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.090× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.091× | ≥1.2× faster |
| Strided predicates: isfinite | 128 × 256, float64, transposed, column-major output | 1.091× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.091× | ≥1.2× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.829× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.107× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.108× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.112× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.112× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.112× | ≥1.2× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.856× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.860× | ≥2.0× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.865× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.876× | ≥2.0× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.126× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.883× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.895× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.899× | ≥2.0× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.900× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.905× | ≥2.0× faster |
| Array protocol: len | 1,024 int64 elements | 0.953× | parity |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.914× | ≥2.0× faster |
| power | 1,024 elements | 1.150× | ≥1.2× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.923× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.926× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.156× | ≥1.2× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.927× | ≥2.0× faster |
| pow | 1,024 elements | 1.156× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.166× | ≥1.2× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.945× | ≥2.0× faster |
| log2 | 1,024 elements | 1.167× | ≥1.2× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.947× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.172× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.177× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.961× | ≥2.0× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.180× | ≥1.2× faster |
| log | 1,024 elements | 1.182× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.189× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.985× | ≥2.0× faster |

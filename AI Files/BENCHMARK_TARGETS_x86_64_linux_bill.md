# Benchmark target status

2158/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:28 MST on **bill**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arccos | 512 × 3, float64 | 0.959× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 0.963× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 0.989× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.998× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.008× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.014× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.042× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.043× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.049× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.056× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.060× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.062× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.065× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.129× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.139× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.139× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.159× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.170× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.173× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.176× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.182× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.205× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.207× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.221× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.242× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.305× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.357× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.363× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.389× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.393× | ≥2.0× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.394× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.479× | ≥2.0× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.485× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.504× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.533× | ≥2.0× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.539× | ≥2.0× faster |
| asarray | 1,024 elements | 0.970× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.618× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.972× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.628× | ≥2.0× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 0.981× | ≥1.2× faster |
| divmod | 1,024 elements | 0.983× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.671× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.009× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.009× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.685× | ≥2.0× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.012× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.016× | ≥1.2× faster |
| sin out | 512 elements | 1.022× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.024× | ≥1.2× faster |
| exp | 1,024 elements | 1.025× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.032× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.033× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.034× | ≥1.2× faster |
| pow | 1,024 elements | 1.035× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.035× | ≥1.2× faster |
| power | 1,024 elements | 1.036× | ≥1.2× faster |
| Output reuse: negative | 512 × 3, float64 | 1.728× | ≥2.0× faster |
| log1p | 1,024 elements | 1.039× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.041× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.044× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.742× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.048× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.048× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.750× | ≥2.0× faster |
| arcsinh | 1,024 elements | 1.051× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.754× | ≥2.0× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.053× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.053× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.055× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.055× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.057× | ≥1.2× faster |
| Output reuse: remainder | 8 × 3, float64 | 1.765× | ≥2.0× faster |
| log10 | 1,024 elements | 1.060× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.061× | ≥1.2× faster |
| Output reuse: negative | 4 × 512 × 8, reversed float64 input and stepped output | 1.774× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.076× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.082× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.083× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.086× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.088× | ≥1.2× faster |
| arctan | 1,024 elements | 1.088× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.088× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.092× | ≥1.2× faster |
| sin | 1,024 elements | 1.092× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.094× | ≥1.2× faster |
| arccos | 1,024 elements | 1.097× | ≥1.2× faster |
| sinh | 1,024 elements | 1.098× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.100× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.838× | ≥2.0× faster |
| Output reuse: add | 512 × 3, float64 | 1.841× | ≥2.0× faster |
| Arguments: array copy | 512 × 3, float64 | 1.105× | ≥1.2× faster |
| Output reuse: subtract | 512 × 3, float64 | 1.843× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.107× | ≥1.2× faster |
| cos | 1,024 elements | 1.107× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.113× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.116× | ≥1.2× faster |
| Output reuse: multiply | 512 × 3, float64 | 1.872× | ≥2.0× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.124× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.876× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.879× | ≥2.0× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.128× | ≥1.2× faster |
| tan | 1,024 elements | 1.128× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.883× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.884× | ≥2.0× faster |
| Arguments: astype copy | 8 × 3, float64 | 1.131× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.134× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.903× | ≥2.0× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.154× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| Column-major output: subtract | 16 × 8, float64, transposed | 1.159× | ≥1.2× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 1.160× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.163× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.941× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.955× | ≥2.0× faster |
| log2 | 1,024 elements | 1.174× | ≥1.2× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.960× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.970× | ≥2.0× faster |
| log | 1,024 elements | 1.184× | ≥1.2× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.978× | ≥2.0× faster |
| Array protocol: len | 1,024 int64 elements | 0.992× | parity |
| Output reuse: rint | 512 × 3, float64 | 1.985× | ≥2.0× faster |
| Array protocol: len | 3 int64 elements | 0.995× | parity |
| Output reuse: degrees | 8 × 3, float64 | 1.991× | ≥2.0× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.991× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.996× | ≥2.0× faster |

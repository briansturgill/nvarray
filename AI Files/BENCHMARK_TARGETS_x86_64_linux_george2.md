# Benchmark target status

2142/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 09:24 MST on **george2**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 0.396× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 0.431× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 0.462× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.007× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.009× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.010× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 0.610× | ≥1.2× faster |
| Output reuse: power | 512 × 3, float64 | 1.016× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.021× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.032× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.056× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.062× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.064× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.065× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.069× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.092× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.106× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.119× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.127× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.145× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.148× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.149× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.151× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.155× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.161× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.164× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.709× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 0.718× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.197× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.267× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.272× | ≥2.0× faster |
| Output reuse: floor | 512 × 3, float64 | 1.291× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.303× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.366× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.407× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.411× | ≥2.0× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.415× | ≥2.0× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 0.849× | ≥1.2× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.431× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.435× | ≥2.0× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.488× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.512× | ≥2.0× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 1.529× | ≥2.0× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 1.531× | ≥2.0× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.552× | ≥2.0× faster |
| Output reuse: subtract | 512 × 3, float64 | 1.564× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.575× | ≥2.0× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 1.578× | ≥2.0× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 1.582× | ≥2.0× faster |
| Order queries: argmin | 256 × 128 float64, reversed | 0.951× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.956× | ≥1.2× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1.596× | ≥2.0× faster |
| Output reuse: less | 128 × 256, float64, column-major input and output | 1.610× | ≥2.0× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 1.611× | ≥2.0× faster |
| tan | 1,024 elements | 0.967× | ≥1.2× faster |
| Output reuse: multiply | 512 × 3, float64 | 1.618× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.630× | ≥2.0× faster |
| Output reuse: sqrt | 4 × 512 × 8, stepped int64 input and float64 output | 1.642× | ≥2.0× faster |
| asarray | 1,024 elements | 0.988× | ≥1.2× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.665× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.678× | ≥2.0× faster |
| pow | 1,024 elements | 1.014× | ≥1.2× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.692× | ≥2.0× faster |
| power | 1,024 elements | 1.015× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.017× | ≥1.2× faster |
| sinh | 1,024 elements | 1.017× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.019× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.022× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.024× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.711× | ≥2.0× faster |
| Output reuse: abs | 512 × 3, float64 | 1.712× | ≥2.0× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.028× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.031× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.032× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.036× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.728× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.037× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.038× | ≥1.2× faster |
| log1p | 1,024 elements | 1.041× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.737× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.043× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.045× | ≥1.2× faster |
| arctan | 1,024 elements | 1.046× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.048× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.048× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.050× | ≥1.2× faster |
| sin | 1,024 elements | 1.050× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.051× | ≥1.2× faster |
| log | 1,024 elements | 1.053× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.057× | ≥1.2× faster |
| arccos | 1,024 elements | 1.058× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.061× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.062× | ≥1.2× faster |
| Output reuse: remainder | 8 × 3, float64 | 1.770× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.771× | ≥2.0× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.065× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.065× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.072× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.072× | ≥1.2× faster |
| Output reuse: right shift | 512 × 3, int64 | 1.789× | ≥2.0× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.797× | ≥2.0× faster |
| log2 | 1,024 elements | 1.081× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.083× | ≥1.2× faster |
| log10 | 1,024 elements | 1.089× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.090× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.091× | ≥1.2× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.092× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.092× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.095× | ≥1.2× faster |
| sin out | 512 elements | 1.095× | ≥1.2× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.828× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.098× | ≥1.2× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.832× | ≥2.0× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.102× | ≥1.2× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.838× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.841× | ≥2.0× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.107× | ≥1.2× faster |
| cos | 1,024 elements | 1.108× | ≥1.2× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.849× | ≥2.0× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.112× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.123× | ≥1.2× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.872× | ≥2.0× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.124× | ≥1.2× faster |
| Output reuse: rint | 512 × 3, float64 | 1.879× | ≥2.0× faster |
| Output reuse: add | 512 × 3, float64 | 1.880× | ≥2.0× faster |
| divmod | 1,024 elements | 1.129× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.130× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.132× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.886× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.143× | ≥1.2× faster |
| Strided predicates: isnan | 4 × 32 × 32, float64, reversed batches, stepped last axis | 1.151× | ≥1.2× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.924× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.157× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.159× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.160× | ≥1.2× faster |
| Column-major output: divide | 128 × 256, float64, transposed | 1.160× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.163× | ≥1.2× faster |
| exp | 1,024 elements | 1.164× | ≥1.2× faster |
| Strided predicates: isinf | 256 × 128, float64, fully reversed | 1.168× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.949× | ≥2.0× faster |
| Array protocol: reversed | 3 int64 elements | 1.171× | ≥1.2× faster |
| Strided predicates: signbit | 256 × 128, float64, fully reversed | 1.172× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.177× | ≥1.2× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.975× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.978× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.988× | ≥2.0× faster |

# Benchmark target status

2187/2291 comparisons meet their target in the current full run.

**Run started** 2026-12-18 08:22 MST on **fluffy**

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sinh | 512 × 3, float64 | 1.013× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.016× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.022× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.024× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.029× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.032× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.033× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.037× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.050× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.059× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.062× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.191× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.204× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.236× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.287× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.297× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.354× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.367× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.371× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.378× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.380× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.427× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.431× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.504× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.518× | ≥2.0× faster |
| Output reuse: tan | 8 × 3, float64 | 1.521× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.602× | ≥2.0× faster |
| log10 | 1,024 elements | 0.969× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.617× | ≥2.0× faster |
| asarray | 1,024 elements | 0.979× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.979× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.671× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.012× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.017× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.023× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.023× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.025× | ≥1.2× faster |
| sin | 1,024 elements | 1.027× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.028× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.716× | ≥2.0× faster |
| sinh | 1,024 elements | 1.030× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.719× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.032× | ≥1.2× faster |
| arccos | 1,024 elements | 1.033× | ≥1.2× faster |
| tan | 1,024 elements | 1.035× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.035× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.036× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.046× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.047× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.049× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.050× | ≥1.2× faster |
| log1p | 1,024 elements | 1.051× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.754× | ≥2.0× faster |
| arctan | 1,024 elements | 1.052× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.759× | ≥2.0× faster |
| cos | 1,024 elements | 1.057× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.061× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.062× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.072× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.076× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| sin out | 512 elements | 1.088× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.091× | ≥1.2× faster |
| pow | 1,024 elements | 1.094× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.833× | ≥2.0× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.109× | ≥1.2× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.849× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.850× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.855× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.117× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.874× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.874× | ≥2.0× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.881× | ≥2.0× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.885× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.894× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.138× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.904× | ≥2.0× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.905× | ≥2.0× faster |
| Output reuse: abs | 512 × 3, float64 | 1.907× | ≥2.0× faster |
| Array method: transpose | 1,024 elements | 1.151× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.922× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.923× | ≥2.0× faster |
| power | 1,024 elements | 1.161× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.170× | ≥1.2× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.964× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.974× | ≥2.0× faster |
| Array method: ravel | 3 elements | 1.188× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.987× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.988× | ≥2.0× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.193× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |

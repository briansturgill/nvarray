# Benchmark target status

2186/2291 comparisons meet their target across 3 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: sinh | 512 × 3, float64 | 0.982× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.004× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.022× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.027× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.029× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.032× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.033× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.035× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.037× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.049× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.049× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.148× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.189× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.206× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.245× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.284× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.299× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.313× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.362× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.362× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.413× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.424× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.452× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.454× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.505× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.581× | ≥2.0× faster |
| asarray | 1,024 elements | 0.965× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.612× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.976× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.636× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.636× | ≥2.0× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.012× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.015× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.019× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.701× | ≥2.0× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.022× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.023× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.706× | ≥2.0× faster |
| sinh | 1,024 elements | 1.028× | ≥1.2× faster |
| tan | 1,024 elements | 1.031× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.031× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.034× | ≥1.2× faster |
| log10 | 1,024 elements | 1.035× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.731× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.040× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.043× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.044× | ≥1.2× faster |
| log1p | 1,024 elements | 1.045× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.046× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.046× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.744× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.747× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.054× | ≥1.2× faster |
| arctan | 1,024 elements | 1.056× | ≥1.2× faster |
| arccos | 1,024 elements | 1.057× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.061× | ≥1.2× faster |
| cos | 1,024 elements | 1.067× | ≥1.2× faster |
| sin | 1,024 elements | 1.070× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.077× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.080× | ≥1.2× faster |
| sin out | 512 elements | 1.087× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.099× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.842× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| pow | 1,024 elements | 1.112× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.116× | ≥1.2× faster |
| power | 1,024 elements | 1.117× | ≥1.2× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.871× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.123× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.879× | ≥2.0× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.893× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.895× | ≥2.0× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.913× | ≥2.0× faster |
| Array protocol: reversed | 3 int64 elements | 1.148× | ≥1.2× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.915× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.920× | ≥2.0× faster |
| Array method: transpose | 1,024 elements | 1.153× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.154× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.925× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.942× | ≥2.0× faster |
| Array method: tolist | 3 elements | 0.971× | parity |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.944× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.173× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.974× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.975× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.976× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.981× | ≥2.0× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.193× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.196× | ≥1.2× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.993× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.995× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.996× | ≥2.0× faster |
| Array protocol: len | 3 int64 elements | 0.998× | parity |

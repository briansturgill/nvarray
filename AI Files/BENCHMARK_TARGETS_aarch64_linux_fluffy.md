# Benchmark target status

2192/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arctan2 | 512 × 3, float64 | 0.969× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.005× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.006× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.023× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.026× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.027× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.050× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.055× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.057× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.060× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.100× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.173× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.221× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.260× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.285× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.311× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.364× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.388× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.393× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.406× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.408× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.441× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.461× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.496× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.573× | ≥2.0× faster |
| asarray | 1,024 elements | 0.967× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.635× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.648× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.989× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.653× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.660× | ≥2.0× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.000× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.009× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.693× | ≥2.0× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.021× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.021× | ≥1.2× faster |
| log10 | 1,024 elements | 1.022× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.026× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.028× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.715× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.030× | ≥1.2× faster |
| sinh | 1,024 elements | 1.030× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.032× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.034× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.037× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.037× | ≥1.2× faster |
| log1p | 1,024 elements | 1.039× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.732× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.734× | ≥2.0× faster |
| arcsin | 1,024 elements | 1.041× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.042× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.042× | ≥1.2× faster |
| arctan | 1,024 elements | 1.052× | ≥1.2× faster |
| sin | 1,024 elements | 1.057× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.057× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.059× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.074× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.084× | ≥1.2× faster |
| sin out | 512 elements | 1.087× | ≥1.2× faster |
| arccos | 1,024 elements | 1.088× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.092× | ≥1.2× faster |
| cos | 1,024 elements | 1.096× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.097× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.844× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.848× | ≥2.0× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.848× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| tan | 1,024 elements | 1.112× | ≥1.2× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.862× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.872× | ≥2.0× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.2× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.882× | ≥2.0× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.883× | ≥2.0× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.885× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.136× | ≥1.2× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.895× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 1.141× | ≥1.2× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.144× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.911× | ≥2.0× faster |
| Array method: transpose | 1,024 elements | 1.150× | ≥1.2× faster |
| power | 1,024 elements | 1.150× | ≥1.2× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.919× | ≥2.0× faster |
| pow | 1,024 elements | 1.152× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.160× | ≥1.2× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.939× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.164× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.172× | ≥1.2× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.955× | ≥2.0× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.179× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.185× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.193× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.997× | ≥2.0× faster |

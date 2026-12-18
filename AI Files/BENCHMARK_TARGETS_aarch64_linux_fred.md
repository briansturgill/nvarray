# Benchmark target status

2180/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| sin | 3 elements | 0.592× | ≥1.2× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.006× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.019× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.022× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.033× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.047× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.047× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.048× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.048× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.070× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.148× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.185× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.210× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.287× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.312× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.328× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.368× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.373× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.374× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.410× | ≥2.0× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 0.857× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.448× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.473× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.503× | ≥2.0× faster |
| asarray | 1,024 elements | 0.939× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.583× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 0.963× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 0.965× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.632× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.982× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.639× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.648× | ≥2.0× faster |
| Output reuse: cos | 8 × 3, float64 | 1.670× | ≥2.0× faster |
| Output reuse: sin | 8 × 3, float64 | 1.682× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.013× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.015× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 1.019× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.023× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.024× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.026× | ≥1.2× faster |
| sinh | 1,024 elements | 1.030× | ≥1.2× faster |
| log1p | 1,024 elements | 1.033× | ≥1.2× faster |
| log10 | 1,024 elements | 1.035× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.036× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.036× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.038× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.042× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.044× | ≥1.2× faster |
| sin | 1,024 elements | 1.044× | ≥1.2× faster |
| arccos | 1,024 elements | 1.044× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.052× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 1.756× | ≥2.0× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.057× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.058× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.061× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.064× | ≥1.2× faster |
| tan | 1,024 elements | 1.066× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.783× | ≥2.0× faster |
| arctan | 1,024 elements | 1.070× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.071× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.072× | ≥1.2× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.788× | ≥2.0× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.076× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.083× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.083× | ≥1.2× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.807× | ≥2.0× faster |
| sin out | 512 elements | 1.085× | ≥1.2× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.103× | ≥1.2× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.845× | ≥2.0× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| cos | 1,024 elements | 1.114× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.115× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.132× | ≥1.2× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.893× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.894× | ≥2.0× faster |
| bitwise and | 1,024 elements | 1.137× | ≥1.2× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.897× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.140× | ≥1.2× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.908× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.908× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.911× | ≥2.0× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.917× | ≥2.0× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.920× | ≥2.0× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 1.159× | ≥1.2× faster |
| power | 1,024 elements | 1.160× | ≥1.2× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.161× | ≥1.2× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.935× | ≥2.0× faster |
| pow | 1,024 elements | 1.162× | ≥1.2× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.944× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.167× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.170× | ≥1.2× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 1.178× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.180× | ≥1.2× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.968× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.972× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.976× | ≥2.0× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.187× | ≥1.2× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.983× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.985× | ≥2.0× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.994× | ≥2.0× faster |
| Array protocol: len | 1,024 int64 elements | 0.998× | parity |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.996× | ≥2.0× faster |
| log2 | 1,024 elements | 1.198× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1.199× | ≥1.2× faster |

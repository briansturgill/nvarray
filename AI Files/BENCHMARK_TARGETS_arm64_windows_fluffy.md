# Benchmark target status

2137/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D sin finite-domain | 48 × 64, float64, reversed | 0.396× | ≥1.2× faster |
| argsort | 16 × 64, int64, wide range, strided axis 0 | 0.490× | ≥1.2× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 0.828× | ≥2.0× faster |
| sort | 16 × 64, finite float64, strided axis 0 | 0.549× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 0.961× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.965× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.969× | ≥2.0× faster |
| argsort | 16 × 64, finite float64, strided axis 0 | 0.586× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 0.997× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.008× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.009× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.011× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.014× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.028× | ≥2.0× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.031× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.034× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.035× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.037× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.038× | ≥2.0× faster |
| Output reuse: clip | 512 × 3, float64 | 1.045× | ≥2.0× faster |
| isclose | 128 × 128, strided int64, broadcast column | 0.659× | ≥1.2× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.118× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.190× | ≥2.0× faster |
| Output reuse: isfinite | 512 × 3, float64 | 1.211× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.230× | ≥2.0× faster |
| Output reuse: isinf | 512 × 3, float64 | 1.248× | ≥2.0× faster |
| Output reuse: isnan | 512 × 3, float64 | 1.251× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.263× | ≥2.0× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.273× | ≥2.0× faster |
| Output reuse: maximum | 512 × 3, float64 | 1.300× | ≥2.0× faster |
| Output reuse: minimum | 512 × 3, float64 | 1.302× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.305× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.313× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.327× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.347× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.364× | ≥2.0× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.367× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.374× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.375× | ≥2.0× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 0.842× | ≥1.2× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.406× | ≥2.0× faster |
| Output reuse: add | 16 × 8, float64, column-major input and output | 1.409× | ≥2.0× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.411× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.421× | ≥2.0× faster |
| Output reuse: log | 8 × 3, float64 | 1.432× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 1.446× | ≥2.0× faster |
| Output reuse: multiply | 16 × 8, float64, column-major input and output | 1.460× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.460× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.466× | ≥2.0× faster |
| asarray | 1,024 elements | 0.935× | ≥1.2× faster |
| Output reuse: greater equal | 128 × 256, float64, column-major input and output | 1.560× | ≥2.0× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.577× | ≥2.0× faster |
| Output reuse: subtract | 16 × 8, float64, column-major input and output | 1.588× | ≥2.0× faster |
| ascontiguousarray | 1,024 elements | 0.953× | ≥1.2× faster |
| log10 | 1,024 elements | 0.972× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 0.976× | ≥1.2× faster |
| arcsinh | 1,024 elements | 0.980× | ≥1.2× faster |
| power | 1,024 elements | 0.983× | ≥1.2× faster |
| Output reuse: sin | 8 × 3, float64 | 1.648× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.655× | ≥2.0× faster |
| Output reuse: add | 16 × 8, int64, column-major input and output | 1.660× | ≥2.0× faster |
| pow | 1,024 elements | 0.997× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 1.000× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.005× | ≥1.2× faster |
| sinh | 1,024 elements | 1.007× | ≥1.2× faster |
| arctan | 1,024 elements | 1.012× | ≥1.2× faster |
| Output reuse: tan | 8 × 3, float64 | 1.690× | ≥2.0× faster |
| Output reuse: power | 8 × 3, float64 | 1.694× | ≥2.0× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.695× | ≥2.0× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.019× | ≥1.2× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 1.019× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.019× | ≥1.2× faster |
| log1p | 1,024 elements | 1.020× | ≥1.2× faster |
| Output reuse: greater | 128 × 256, float64, column-major input and output | 1.704× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.023× | ≥1.2× faster |
| Slice assignment | 64 × 48 × 8, int64 to float64, reversed middle axis | 1.026× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.028× | ≥1.2× faster |
| log2 | 1,024 elements | 1.028× | ≥1.2× faster |
| log | 1,024 elements | 1.028× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.716× | ≥2.0× faster |
| expm1 | 1,024 elements | 1.034× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.034× | ≥1.2× faster |
| sin | 1,024 elements | 1.035× | ≥1.2× faster |
| Output reuse: not equal | 128 × 256, float64, column-major input and output | 1.725× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.036× | ≥1.2× faster |
| arccos | 1,024 elements | 1.038× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.047× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.050× | ≥1.2× faster |
| cos | 1,024 elements | 1.051× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.056× | ≥1.2× faster |
| Output reuse: signbit | 512 × 3, float64 | 1.760× | ≥2.0× faster |
| exp | 1,024 elements | 1.057× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.762× | ≥2.0× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.058× | ≥1.2× faster |
| Output reuse: divmod | 8 × 3, float64 | 1.764× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.768× | ≥2.0× faster |
| Output reuse: amax | 512 × 3, float64 | 1.769× | ≥2.0× faster |
| sin out | 512 elements | 1.065× | ≥1.2× faster |
| Order queries: argmax | 8 × 16 float64, axis 1 | 1.069× | ≥1.2× faster |
| Output reuse: floor | 16 × 8, float64, column-major input and output | 1.787× | ≥2.0× faster |
| Output reuse: divide | 16 × 8, float64, column-major input and output | 1.788× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.798× | ≥2.0× faster |
| tan | 1,024 elements | 1.083× | ≥1.2× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.805× | ≥2.0× faster |
| Arguments: array copy | 8 × 3, float64 | 1.085× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.821× | ≥2.0× faster |
| Output reuse: invert | 16 × 8, int64, column-major input and output | 1.822× | ≥2.0× faster |
| Output reuse: negative | 16 × 8, float64, column-major input and output | 1.823× | ≥2.0× faster |
| Output reuse: absolute | 16 × 8, float64, column-major input and output | 1.835× | ≥2.0× faster |
| Output reuse: ceil | 512 × 3, float64 | 1.846× | ≥2.0× faster |
| Array method: reshape | 1,024 elements | 1.108× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 1.847× | ≥2.0× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 1.850× | ≥2.0× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.111× | ≥1.2× faster |
| Output reuse: bitwise or | 16 × 8, int64, column-major input and output | 1.854× | ≥2.0× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.114× | ≥1.2× faster |
| Output reuse: bitwise and | 16 × 8, int64, column-major input and output | 1.866× | ≥2.0× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.120× | ≥1.2× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.867× | ≥2.0× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.871× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.874× | ≥2.0× faster |
| Output reuse: bitwise xor | 16 × 8, int64, column-major input and output | 1.876× | ≥2.0× faster |
| Output reuse: amin | 512 × 3, float64 | 1.876× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.881× | ≥2.0× faster |
| Output reuse: less | 512 × 3, float64 | 1.881× | ≥2.0× faster |
| Output reuse: less equal | 128 × 256, float64, column-major input and output | 1.890× | ≥2.0× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1.897× | ≥2.0× faster |
| Output reuse: square | 8 × 3, float64 | 1.898× | ≥2.0× faster |
| Output reuse: greater | 512 × 3, float64 | 1.902× | ≥2.0× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.143× | ≥1.2× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.906× | ≥2.0× faster |
| Output reuse: equal | 512 × 3, float64 | 1.906× | ≥2.0× faster |
| Output reuse: equal | 128 × 256, float64, column-major input and output | 1.909× | ≥2.0× faster |
| Output reuse: logical not | 16 × 8, float64, column-major input and output | 1.911× | ≥2.0× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.918× | ≥2.0× faster |
| Output reuse: logical and | 16 × 8, float64, column-major input and output | 1.918× | ≥2.0× faster |
| Array protocol: reversed | 3 int64 elements | 1.152× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.154× | ≥1.2× faster |
| Output reuse: negative | 512 × 3, float64 | 1.929× | ≥2.0× faster |
| Arguments: astype copy | 512 × 3, float64 | 1.158× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.159× | ≥1.2× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.167× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.949× | ≥2.0× faster |
| Array method: transpose | 3 elements | 1.175× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.176× | ≥1.2× faster |
| asarray | 3 elements | 0.936× | small creation: ≤1.05× slower |
| Array method: tobytes | 1,024 elements | 0.985× | parity |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.188× | ≥1.2× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.195× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.196× | ≥1.2× faster |
| Output reuse: logical or | 16 × 8, float64, column-major input and output | 1.997× | ≥2.0× faster |

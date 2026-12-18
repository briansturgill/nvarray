# Benchmark target status

2171/2291 comparisons meet their target across 2 supplied full runs.

Ratios use the median NumPy time divided by the median native time for each case. Use reports from the same unchanged build.

Normal target: at least 1.2× NumPy. Output reuse requires at least 2.0× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| Output reuse: arctan2 | 512 × 3, float64 | 1.007× | ≥2.0× faster |
| Output reuse: arcsin | 512 × 3, float64 | 1.012× | ≥2.0× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 1.015× | ≥2.0× faster |
| Output reuse: power | 512 × 3, float64 | 1.020× | ≥2.0× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.022× | ≥2.0× faster |
| Output reuse: arccos | 512 × 3, float64 | 1.029× | ≥2.0× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.038× | ≥2.0× faster |
| Output reuse: arctan | 512 × 3, float64 | 1.052× | ≥2.0× faster |
| Output reuse: exp | 512 × 3, float64 | 1.073× | ≥2.0× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.077× | ≥2.0× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.085× | ≥2.0× faster |
| Output reuse: log | 512 × 3, float64 | 1.086× | ≥2.0× faster |
| Output reuse: expm1 | 512 × 3, float64 | 1.089× | ≥2.0× faster |
| Output reuse: tan | 512 × 3, float64 | 1.103× | ≥2.0× faster |
| Output reuse: cos | 512 × 3, float64 | 1.123× | ≥2.0× faster |
| Output reuse: sin | 512 × 3, float64 | 1.206× | ≥2.0× faster |
| Output reuse: floor | 128 × 256, float64, column-major input and output | 1.241× | ≥2.0× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1.335× | ≥2.0× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 1.378× | ≥2.0× faster |
| Output reuse: sqrt | 128 × 256, float64, column-major input and output | 1.385× | ≥2.0× faster |
| Output reuse: invert | 128 × 256, int64, column-major input and output | 1.398× | ≥2.0× faster |
| Output reuse: absolute | 128 × 256, float64, column-major input and output | 1.411× | ≥2.0× faster |
| Output reuse: square | 128 × 256, float64, column-major input and output | 1.417× | ≥2.0× faster |
| Output reuse: negative | 128 × 256, float64, column-major input and output | 1.418× | ≥2.0× faster |
| Output reuse: subtract | 128 × 256, float64, column-major input and output | 1.422× | ≥2.0× faster |
| Output reuse: add | 128 × 256, float64, column-major input and output | 1.441× | ≥2.0× faster |
| Output reuse: bitwise xor | 128 × 256, int64, column-major input and output | 1.441× | ≥2.0× faster |
| Output reuse: add | 128 × 256, int64, column-major input and output | 1.442× | ≥2.0× faster |
| Output reuse: arcsin | 8 × 3, float64 | 1.450× | ≥2.0× faster |
| Output reuse: divide | 128 × 256, float64, column-major input and output | 1.454× | ≥2.0× faster |
| Output reuse: multiply | 128 × 256, float64, column-major input and output | 1.469× | ≥2.0× faster |
| Output reuse: bitwise or | 128 × 256, int64, column-major input and output | 1.471× | ≥2.0× faster |
| Output reuse: bitwise and | 128 × 256, int64, column-major input and output | 1.478× | ≥2.0× faster |
| Output reuse: log1p | 8 × 3, float64 | 1.480× | ≥2.0× faster |
| Output reuse: add | 32,768 elements, packed float64 | 1.481× | ≥2.0× faster |
| Output reuse: sinh | 8 × 3, float64 | 1.499× | ≥2.0× faster |
| Output reuse: arctan | 8 × 3, float64 | 1.567× | ≥2.0× faster |
| Output reuse: expm1 | 8 × 3, float64 | 1.570× | ≥2.0× faster |
| Output reuse: log10 | 8 × 3, float64 | 1.627× | ≥2.0× faster |
| Output reuse: exp | 8 × 3, float64 | 1.632× | ≥2.0× faster |
| asarray | 1,024 elements | 0.982× | ≥1.2× faster |
| power | 1,024 elements | 0.986× | ≥1.2× faster |
| pow | 1,024 elements | 0.986× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.993× | ≥1.2× faster |
| Output reuse: log | 8 × 3, float64 | 1.658× | ≥2.0× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 0.998× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 1.670× | ≥2.0× faster |
| Output reuse: sum Boolean rows | 512 × 64, bool | 1.670× | ≥2.0× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 1.010× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 1.011× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 1.012× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 1.013× | ≥1.2× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 1.019× | ≥1.2× faster |
| arctan2 | 1,024 elements | 1.019× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 1.019× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 1.019× | ≥1.2× faster |
| arcsinh | 1,024 elements | 1.025× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.028× | ≥1.2× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 1.029× | ≥1.2× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 1.031× | ≥1.2× faster |
| log1p | 1,024 elements | 1.038× | ≥1.2× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 1.039× | ≥1.2× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 1.040× | ≥1.2× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 1.043× | ≥1.2× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 1.046× | ≥1.2× faster |
| Output reuse: sin | 4 × 4 × 8, stepped int64 input and float64 output | 1.747× | ≥2.0× faster |
| arccos | 1,024 elements | 1.049× | ≥1.2× faster |
| Array method: reshape | 1,024 elements | 1.050× | ≥1.2× faster |
| tan | 1,024 elements | 1.055× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 1.058× | ≥1.2× faster |
| Output reuse: arccos | 8 × 3, float64 | 1.765× | ≥2.0× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 1.064× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.064× | ≥1.2× faster |
| Output reuse: power | 8 × 3, float64 | 1.777× | ≥2.0× faster |
| sinh | 1,024 elements | 1.068× | ≥1.2× faster |
| arctan | 1,024 elements | 1.071× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.074× | ≥1.2× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.089× | ≥1.2× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 1.093× | ≥1.2× faster |
| log10 | 1,024 elements | 1.094× | ≥1.2× faster |
| exp | 1,024 elements | 1.096× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.101× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 1.103× | ≥1.2× faster |
| log2 | 1,024 elements | 1.104× | ≥1.2× faster |
| log | 1,024 elements | 1.104× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.112× | ≥1.2× faster |
| Strided predicates: isnan | 128 × 256, float64, transposed, column-major output | 1.121× | ≥1.2× faster |
| Output reuse: floor | 512 × 3, float64 | 1.872× | ≥2.0× faster |
| vector norm: ord=3, axis=0 | 512 elements | 1.129× | ≥1.2× faster |
| Output reuse: invert | 512 × 3, int64 | 1.904× | ≥2.0× faster |
| sin | 1,024 elements | 1.145× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.148× | ≥1.2× faster |
| Output reuse: square | 512 × 3, float64 | 1.922× | ≥2.0× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.153× | ≥1.2× faster |
| Output reuse: trunc | 512 × 3, float64 | 1.925× | ≥2.0× faster |
| sin out | 512 elements | 1.156× | ≥1.2× faster |
| cos | 1,024 elements | 1.158× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.160× | ≥1.2× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 1.161× | ≥1.2× faster |
| Output reuse: abs | 512 × 3, float64 | 1.937× | ≥2.0× faster |
| Output reuse: sin | 8 × 3, float64 | 1.938× | ≥2.0× faster |
| Output reuse: divide | 512 × 3, float64 | 1.942× | ≥2.0× faster |
| Output reuse: negative | 512 × 3, float64 | 1.945× | ≥2.0× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.173× | ≥1.2× faster |
| Output reuse: sqrt | 16 × 8, float64, column-major input and output | 1.957× | ≥2.0× faster |
| Output reuse: square | 16 × 8, float64, column-major input and output | 1.959× | ≥2.0× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1.181× | ≥1.2× faster |
| Array method: transpose | 1,024 elements | 1.181× | ≥1.2× faster |
| Output reuse: add | 1,024 elements, packed float64 | 1.969× | ≥2.0× faster |
| Output reuse: rint | 512 × 3, float64 | 1.972× | ≥2.0× faster |
| Output reuse: fmin | 512 × 3, float64 | 1.979× | ≥2.0× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.188× | ≥1.2× faster |
| linalg.norm | 32 × 64, float64, ord=2.5 | 1.189× | ≥1.2× faster |
| Array method: transpose | 3 elements | 1.190× | ≥1.2× faster |
| Output reuse: fmax | 512 × 3, float64 | 1.984× | ≥2.0× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1.191× | ≥1.2× faster |
| Output reuse: cos | 8 × 3, float64 | 1.988× | ≥2.0× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.195× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1.199× | ≥1.2× faster |

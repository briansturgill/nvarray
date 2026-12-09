# Benchmark target status

1818/2009 comparisons meet their target in the current full run.

Normal target: at least 1.2× NumPy. On Windows, trigonometric, hyperbolic, exponential, logarithmic, and floating-point power operations must reach at least 1.25× NumPy. Byte/list exports and array len() target parity. Empty allocation calls and named array constructors with at most three elements may be up to 1.05× slower. Other small cases retain the normal target; no additional exceptions are inferred.

This is a per-case snapshot. Submicrosecond timings vary between runs; a NumPy win count alone does not show whether each target is met.

| Operation | Inputs | NumPy/native ratio | Target |
| --- | --- | ---: | --- |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 0.556× | ≥1.25× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.621× | ≥1.2× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 0.667× | ≥1.25× faster |
| Output reuse: logical xor | 512 × 3, float64 | 0.641× | ≥1.2× faster |
| Output reuse: greater | 512 × 3, float64 | 0.676× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 0.691× | ≥1.2× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 0.698× | ≥1.2× faster |
| Output reuse: argmin | 512 × 3, float64 | 0.699× | ≥1.2× faster |
| Output reuse: greater equal | 512 × 3, float64 | 0.717× | ≥1.2× faster |
| Output reuse: log2 | 8 × 3, float64 | 0.747× | ≥1.25× faster |
| Output reuse: arcsin | 8 × 3, float64 | 0.759× | ≥1.25× faster |
| Output reuse: expm1 | 512 × 3, float64 | 0.759× | ≥1.25× faster |
| Arguments: bincount weights | 512 elements | 0.743× | ≥1.2× faster |
| Output reuse: logical not | 512 × 3, float64 | 0.744× | ≥1.2× faster |
| Arguments: fromiter count | 8 Python integers | 0.755× | ≥1.2× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 0.756× | ≥1.2× faster |
| Output reuse: log1p | 8 × 3, float64 | 0.789× | ≥1.25× faster |
| isfinite | 1,024 elements | 0.772× | ≥1.2× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 0.773× | ≥1.2× faster |
| Output reuse: less equal | 512 × 3, float64 | 0.779× | ≥1.2× faster |
| Output reuse: expm1 | 8 × 3, float64 | 0.812× | ≥1.25× faster |
| Output reuse: sinh | 8 × 3, float64 | 0.815× | ≥1.25× faster |
| add | 3 elements | 0.788× | ≥1.2× faster |
| Output reuse: exp | 8 × 3, float64 | 0.829× | ≥1.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 0.801× | ≥1.2× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 0.802× | ≥1.2× faster |
| float64 | scalar 1,024 | 0.811× | ≥1.2× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 0.816× | ≥1.2× faster |
| Arguments: fromiter count | 512 Python integers | 0.824× | ≥1.2× faster |
| Output reuse: arctan | 8 × 3, float64 | 0.865× | ≥1.25× faster |
| operator.xor | 1,024 elements | 0.831× | ≥1.2× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 0.874× | ≥1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 0.842× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 0.852× | ≥1.2× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 0.853× | ≥1.2× faster |
| Output reuse: cos | 512 × 3, float64 | 0.891× | ≥1.25× faster |
| Output reuse: divmod | 512 × 3, float64 | 0.860× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 0.862× | ≥1.2× faster |
| Output reuse: log10 | 8 × 3, float64 | 0.903× | ≥1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 0.868× | ≥1.2× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 0.888× | ≥1.2× faster |
| integer less equal | 1,024 elements, int64 | 0.892× | ≥1.2× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 0.895× | ≥1.2× faster |
| Arguments: take wrap | 8 × 3, float64 | 0.904× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 0.942× | ≥1.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 0.907× | ≥1.2× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 0.909× | ≥1.2× faster |
| not equal | 1,024 elements | 0.911× | ≥1.2× faster |
| Output reuse: log | 512 × 3, float64 | 0.950× | ≥1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.915× | ≥1.2× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 0.918× | ≥1.2× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 0.926× | ≥1.2× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 0.971× | ≥1.25× faster |
| divide | 1,024 elements | 0.934× | ≥1.2× faster |
| Output reuse: arccos | 512 × 3, float64 | 0.975× | ≥1.25× faster |
| Output reuse: arctan | 512 × 3, float64 | 0.979× | ≥1.25× faster |
| divmod | 1,024 elements | 0.940× | ≥1.2× faster |
| true divide | 1,024 elements | 0.940× | ≥1.2× faster |
| Output reuse: arcsin | 512 × 3, float64 | 0.979× | ≥1.25× faster |
| less equal | 1,024 elements | 0.942× | ≥1.2× faster |
| greater | 1,024 elements | 0.944× | ≥1.2× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 0.983× | ≥1.25× faster |
| Output reuse: tan | 512 × 3, float64 | 0.984× | ≥1.25× faster |
| less | 1,024 elements | 0.945× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 0.946× | ≥1.2× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 0.991× | ≥1.25× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 0.992× | ≥1.25× faster |
| arctan | 1,024 elements | 0.995× | ≥1.25× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 0.957× | ≥1.2× faster |
| arcsinh | 1,024 elements | 0.998× | ≥1.25× faster |
| integer less | 1,024 elements, int64 | 0.960× | ≥1.2× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 0.961× | ≥1.2× faster |
| Arguments: transpose axes | 8 × 3, float64 | 0.961× | ≥1.2× faster |
| power | 1,024 elements | 1.003× | ≥1.25× faster |
| sin out | 512 elements | 1.004× | ≥1.25× faster |
| sinh | 1,024 elements | 1.006× | ≥1.25× faster |
| Output reuse: power | 512 × 3, float64 | 1.010× | ≥1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 0.970× | ≥1.2× faster |
| Output reuse: argmax | 512 × 3, float64 | 0.971× | ≥1.2× faster |
| random.rand | 1,024 elements | 0.973× | ≥1.2× faster |
| Output reuse: sinh | 512 × 3, float64 | 1.017× | ≥1.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 0.976× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 0.979× | ≥1.2× faster |
| asarray | 1,024 elements | 0.980× | ≥1.2× faster |
| Output reuse: less | 512 × 3, float64 | 0.981× | ≥1.2× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 0.982× | ≥1.2× faster |
| equal | 1,024 elements | 0.984× | ≥1.2× faster |
| ascontiguousarray | 1,024 elements | 0.985× | ≥1.2× faster |
| pow | 1,024 elements | 1.026× | ≥1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 1.027× | ≥1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 0.987× | ≥1.2× faster |
| arcsin | 1,024 elements | 1.030× | ≥1.25× faster |
| exp | 1,024 elements | 1.035× | ≥1.25× faster |
| arctan2 | 1,024 elements | 1.035× | ≥1.25× faster |
| log2 | 1,024 elements | 1.039× | ≥1.25× faster |
| vecdot | 1,024 elements | 0.998× | ≥1.2× faster |
| integer negative | 1,024 elements, int64 | 0.999× | ≥1.2× faster |
| greater equal | 1,024 elements | 1.000× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 1.000× | ≥1.2× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 1.000× | ≥1.2× faster |
| expm1 | 1,024 elements | 1.042× | ≥1.25× faster |
| Output reuse: log2 | 512 × 3, float64 | 1.042× | ≥1.25× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 1.048× | ≥1.25× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 1.049× | ≥1.25× faster |
| integer equal | 1,024 elements, int64 | 1.007× | ≥1.2× faster |
| logical not | 1,024 elements | 1.007× | ≥1.2× faster |
| Output reuse: equal | 512 × 3, float64 | 1.009× | ≥1.2× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1.053× | ≥1.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 1.011× | ≥1.2× faster |
| tan | 1,024 elements | 1.062× | ≥1.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1.062× | ≥1.25× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 1.064× | ≥1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 1.022× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 1.023× | ≥1.2× faster |
| arccos | 1,024 elements | 1.067× | ≥1.25× faster |
| Output reuse: sin | 512 × 3, float64 | 1.071× | ≥1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 1.028× | ≥1.2× faster |
| Output reuse: exp | 512 × 3, float64 | 1.077× | ≥1.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1.034× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 1.042× | ≥1.2× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1.045× | ≥1.2× faster |
| Output reuse: trunc | 8 × 3, float64 | 1.051× | ≥1.2× faster |
| bincount | 1,024 elements | 1.051× | ≥1.2× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1.053× | ≥1.2× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1.100× | ≥1.25× faster |
| Output reuse: not equal | 512 × 3, float64 | 1.057× | ≥1.2× faster |
| Output reuse: log10 | 512 × 3, float64 | 1.101× | ≥1.25× faster |
| Output reuse: radians | 8 × 3, float64 | 1.061× | ≥1.2× faster |
| integer divmod | 1,024 elements, int64 | 1.062× | ≥1.2× faster |
| Arguments: array copy | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| Arguments: asarray copy | 512 × 3, float64 | 1.062× | ≥1.2× faster |
| unique with inverse indices | 512 elements, float64, reversed | 1.063× | ≥1.2× faster |
| cos | 1,024 elements | 1.109× | ≥1.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 1.067× | ≥1.2× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 1.070× | ≥1.2× faster |
| Output reuse: degrees | 8 × 3, float64 | 1.071× | ≥1.2× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 1.116× | ≥1.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 1.073× | ≥1.2× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1.075× | ≥1.2× faster |
| integer greater | 1,024 elements, int64 | 1.077× | ≥1.2× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 1.077× | ≥1.2× faster |
| integer greater equal | 1,024 elements, int64 | 1.078× | ≥1.2× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 1.125× | ≥1.25× faster |
| operator.divmod | 1,024 elements | 1.081× | ≥1.2× faster |
| log10 | 1,024 elements | 1.127× | ≥1.25× faster |
| Output reuse: log1p | 512 × 3, float64 | 1.127× | ≥1.25× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 1.088× | ≥1.2× faster |
| integer operator.negative | 1,024 elements, int64 | 1.090× | ≥1.2× faster |
| left shift | 1,024 elements | 1.097× | ≥1.2× faster |
| Output reuse: hypot | 512 × 3, float64 | 1.098× | ≥1.2× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1.105× | ≥1.2× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1.105× | ≥1.2× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1.154× | ≥1.25× faster |
| sin | 1,024 elements | 1.155× | ≥1.25× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 1.110× | ≥1.2× faster |
| Output reuse: sign | 512 × 3, float64 | 1.110× | ≥1.2× faster |
| Array protocol: reversed | 3 int64 elements | 1.112× | ≥1.2× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 1.118× | ≥1.2× faster |
| isinf | 1,024 elements | 1.120× | ≥1.2× faster |
| logical and | 1,024 elements | 1.121× | ≥1.2× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.125× | ≥1.2× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1.174× | ≥1.25× faster |
| hypot | 3 elements | 1.127× | ≥1.2× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 1.127× | ≥1.2× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 1.129× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 1.130× | ≥1.2× faster |
| log | 1,024 elements | 1.180× | ≥1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 1.143× | ≥1.2× faster |
| Array method: tobytes | 3 elements | 0.953× | parity |
| integer operator.not equal | 1,024 elements, int64 | 1.145× | ≥1.2× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 1.151× | ≥1.2× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1.200× | ≥1.25× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 1.154× | ≥1.2× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 1.161× | ≥1.2× faster |
| log1p | 1,024 elements | 1.211× | ≥1.25× faster |
| Output reuse: rint | 8 × 3, float64 | 1.163× | ≥1.2× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 1.167× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 1.174× | ≥1.2× faster |
| operator.left shift | 1,024 elements | 1.175× | ≥1.2× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.178× | ≥1.2× faster |
| Array method: tobytes | 1,024 elements | 0.983× | parity |
| integer operator.equal | 1,024 elements, int64 | 1.181× | ≥1.2× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 1.184× | ≥1.2× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 1.187× | ≥1.2× faster |
| Arguments: array copy | 8 × 3, float64 | 1.188× | ≥1.2× faster |
| Arguments: asarray copy | 8 × 3, float64 | 1.188× | ≥1.2× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 1.189× | ≥1.2× faster |
| integer operator.less | 1,024 elements, int64 | 1.190× | ≥1.2× faster |
| Array protocol: len | 1,024 int64 elements | 0.996× | parity |
| minimum | 1,024 elements | 1.198× | ≥1.2× faster |

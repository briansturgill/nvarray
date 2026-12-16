# nvarray full benchmark (arm64, darwin)

**2026-12-16 02:48 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.02× faster** · Average nvarray vs NumPy: **4.67× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 60.6 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.4 | 2,835.6 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 59.2 | 60.8 | 1.03× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.6 | 4,027.1 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 308.3 | 312.5 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 3 elements | 59.0 | 58.8 | 1.00× faster |
| asarray | 1,024 elements | 58.8 | 58.3 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,037.5 | 9,933.3 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,098.0 | 11,854.2 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 214.7 | 206.5 | 1.04× faster |
| Array protocol: reversed | 3 int64 elements | 202.0 | 191.2 | 1.06× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,396.0 | 6,708.0 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,788.7 | 10,611.2 | 1.11× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,645.5 | 6,854.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,562.9 | 46,750.8 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,535.2 | 58,762.3 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,576.5 | 51,208.1 | 1.14× faster |
| Array method: transpose | 3 elements | 147.7 | 128.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 791.0 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,885.4 | 38,449.2 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 6,437.5 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,255.1 | 1,072.4 | 1.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 6,583.5 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: transpose | 1,024 elements | 151.9 | 128.3 | 1.18× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 18,792.0 | 1.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,104.5 | 18,604.5 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 345.8 | 1.19× faster |
| Array method: ravel | 3 elements | 97.2 | 80.8 | 1.20× faster |
| Array method: ravel | 1,024 elements | 97.2 | 80.8 | 1.20× faster |
| Arguments: asarray copy | 512 × 3, float64 | 106.3 | 87.5 | 1.21× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,670.8 | 8,741.7 | 1.22× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 375.0 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,281.3 | 5,139.5 | 1.22× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 375.0 | 1.22× faster |
| Arguments: array copy | 8 × 3, float64 | 112.5 | 91.6 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| arcsinh | 1,024 elements | 7,139.4 | 5,747.1 | 1.24× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,739.6 | 5,364.6 | 1.26× faster |
| concatenate | 3 elements | 380.4 | 300.4 | 1.27× faster |
| arctan2 | 1,024 elements | 6,889.6 | 5,313.1 | 1.30× faster |
| Array method: tolist.rows | 3 × 3 float64 | 171.7 | 132.3 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 762.5 | 587.5 | 1.30× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 7,395.5 | 1.30× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 416.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 114.5 | 87.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 142.8 | 108.4 | 1.32× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 133.1 | 101.0 | 1.32× faster |
| vecdot | 1,024 elements | 618.1 | 469.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,312.5 | 1,750.0 | 1.32× faster |
| squeeze | 1 × 3 | 190.0 | 143.1 | 1.33× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 329.2 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,356.2 | 11,543.7 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 1,750.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 4,125.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,377.1 | 11,514.6 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,416.0 | 1,791.0 | 1.35× faster |
| Output reuse: cos | 512 × 3, float64 | 3,770.8 | 2,789.6 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,716.6 | 11,602.1 | 1.35× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,175.0 | 866.7 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 1,750.0 | 1.36× faster |
| zeros | 1,024 elements | 239.4 | 176.0 | 1.36× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.5 | 1,250.0 | 1.37× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 6,666.5 | 1.37× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 3,125.0 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.6 | 1,075.9 | 1.38× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 6,792.0 | 1.38× faster |
| Output reuse: log | 8 × 3, float64 | 316.7 | 229.1 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 6,959.0 | 1.38× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,395.5 | 6,792.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| concatenate | 1,024 elements | 683.7 | 492.5 | 1.39× faster |
| Output reuse: log2 | 8 × 3, float64 | 318.7 | 229.1 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,104.5 | 7,250.0 | 1.39× faster |
| left shift | 1,024 elements | 462.4 | 331.6 | 1.39× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 7,417.0 | 1.40× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 191.7 | 1.40× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 416.0 | 1.40× faster |
| right shift | 1,024 elements | 492.4 | 350.3 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.9 | 2,675.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 183.3 | 1.41× faster |
| Output reuse: logical not | 512 × 3, float64 | 797.9 | 564.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 229.1 | 1.42× faster |
| integer maximum | 1,024 elements, int64 | 507.4 | 355.6 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,071.6 | 1,449.4 | 1.43× faster |
| integer minimum | 1,024 elements, int64 | 508.5 | 354.9 | 1.43× faster |
| float64 | scalar 1,024 | 87.9 | 61.0 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,208.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| float64 | scalar 3 | 88.3 | 61.0 | 1.45× faster |
| divide | 1,024 elements | 484.4 | 334.3 | 1.45× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 6,167.0 | 1.45× faster |
| operator.left shift | 1,024 elements | 475.3 | 326.9 | 1.45× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 229.2 | 1.45× faster |
| true divide | 1,024 elements | 486.3 | 334.4 | 1.45× faster |
| operator.right shift | 1,024 elements | 505.1 | 347.3 | 1.45× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,166.0 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 4,710.4 | 3,222.9 | 1.46× faster |
| Output reuse: square | 8 × 3, float64 | 256.2 | 175.0 | 1.46× faster |
| Output reuse: log1p | 8 × 3, float64 | 341.7 | 233.3 | 1.46× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 6,125.0 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 820.8 | 558.3 | 1.47× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 212.5 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 220.9 | 1.47× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 792.0 | 1.47× faster |
| frombuffer.writable | 3 elements | 139.6 | 94.8 | 1.47× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 6,354.5 | 1.48× faster |
| frombuffer.writable | 1,024 elements | 139.6 | 94.4 | 1.48× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 208.3 | 1.48× faster |
| integer floor divide | 1,024 elements, int64 | 1,599.3 | 1,079.5 | 1.48× faster |
| log | 1,024 elements | 3,186.5 | 2,142.1 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 554.2 | 1.49× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 417.0 | 1.50× faster |
| in-place mod | 1,024 elements | 2,000.0 | 1,333.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 325.0 | 216.6 | 1.50× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 8,187.5 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,729.1 | 2,483.3 | 1.50× faster |
| atleast 1d | 3 elements | 159.2 | 106.0 | 1.50× faster |
| logical xor | 1,024 elements | 966.9 | 643.4 | 1.50× faster |
| atleast 1d | 1,024 elements | 159.0 | 105.8 | 1.50× faster |
| Array method: reshape | 3 elements | 142.7 | 94.7 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,345.8 | 891.6 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,625.6 | 1,075.1 | 1.51× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 291.7 | 1.51× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 225.0 | 1.52× faster |
| flip | 1,024 elements | 265.0 | 174.4 | 1.52× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 3,125.0 | 1.52× faster |
| cos | 1,024 elements | 2,851.2 | 1,872.1 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 1,750.0 | 1.52× faster |
| sqrt | 1,024 elements | 599.2 | 393.0 | 1.52× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,791.0 | 8,375.0 | 1.53× faster |
| nvarray | 1,024 elements | 244.7 | 160.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 325.0 | 212.5 | 1.53× faster |
| flip | 3 elements | 266.5 | 174.2 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 1,770.5 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 2,250.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 327.0 | 212.5 | 1.54× faster |
| sin | 1,024 elements | 2,770.1 | 1,797.2 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 1,750.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.5 | 1,750.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 7,792.0 | 1.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 7,625.0 | 1.55× faster |
| repeat | 1,024 elements | 1,254.4 | 806.7 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 2,250.0 | 1.56× faster |
| iterable | 3 elements | 89.8 | 57.7 | 1.56× faster |
| log2 | 1,024 elements | 3,300.8 | 2,118.5 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| maximum | 1,024 elements | 498.6 | 318.6 | 1.56× faster |
| iterable | 1,024 elements | 91.2 | 58.1 | 1.57× faster |
| Output reuse: tan | 8 × 3, float64 | 327.0 | 208.3 | 1.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,084.0 | 1.58× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 658.4 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 6,208.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,104.5 | 1,333.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,104.5 | 1,333.0 | 1.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 6,166.0 | 1.59× faster |
| minimum | 1,024 elements | 499.2 | 313.5 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 216.7 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 1,958.0 | 1.60× faster |
| empty | 1,024 elements | 141.9 | 88.9 | 1.60× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 3,225.0 | 1.61× faster |
| isinf | 1,024 elements | 379.2 | 234.8 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,166.0 | 1,958.5 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.1 | 558.3 | 1.62× faster |
| isnan | 1,024 elements | 379.4 | 232.9 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 8,333.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,417.0 | 2,708.0 | 1.63× faster |
| log10 | 1,024 elements | 3,505.6 | 2,145.2 | 1.63× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,770.8 | 1.63× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 6,333.5 | 1.63× faster |
| Output reuse: invert | 512 × 3, int64 | 437.5 | 266.7 | 1.64× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 8,125.0 | 1.64× faster |
| Output reuse: abs | 512 × 3, float64 | 445.8 | 270.9 | 1.65× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 270.9 | 1.65× faster |
| sinh | 1,024 elements | 3,431.0 | 2,084.2 | 1.65× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.1 | 2,854.1 | 1.65× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 3,334.0 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,934.7 | 1,170.0 | 1.65× faster |
| pow | 3 elements | 273.9 | 165.3 | 1.66× faster |
| power | 3 elements | 274.1 | 165.4 | 1.66× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,110.4 | 1,272.9 | 1.66× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,709.0 | 1.66× faster |
| nvarray | 3 elements | 123.4 | 74.2 | 1.66× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 260.5 | 1.66× faster |
| Arguments: argsort descending | 512 × 3, float64 | 9,995.9 | 6,002.0 | 1.67× faster |
| var | 1,024 elements | 5,079.0 | 3,049.6 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| zeros | 3 elements | 123.7 | 74.2 | 1.67× faster |
| array | 3 elements | 221.6 | 132.9 | 1.67× faster |
| empty | 3 elements | 117.6 | 70.4 | 1.67× faster |
| expm1 | 1,024 elements | 3,231.9 | 1,933.8 | 1.67× faster |
| frombuffer | 1,024 elements | 157.1 | 93.7 | 1.68× faster |
| square | 3 elements | 231.5 | 137.7 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,458.5 | 6,208.0 | 1.68× faster |
| sqrt out | 512 elements | 435.4 | 258.3 | 1.69× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 160.5 | 1.69× faster |
| square | 1,024 elements | 397.9 | 235.8 | 1.69× faster |
| frombuffer | 3 elements | 156.2 | 92.5 | 1.69× faster |
| Array method: flatten | 1,024 elements | 338.5 | 200.0 | 1.69× faster |
| var | 3 elements | 4,345.8 | 2,564.2 | 1.69× faster |
| Output reuse: ceil | 512 × 3, float64 | 439.6 | 258.4 | 1.70× faster |
| ndim | 3 elements | 117.9 | 69.0 | 1.71× faster |
| ndim | 1,024 elements | 118.1 | 69.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,625.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 579.2 | 337.5 | 1.72× faster |
| Array method: copy | 1,024 elements | 339.5 | 197.7 | 1.72× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 216.7 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,541.5 | 2,625.0 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.1 | 377.0 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 441.7 | 254.1 | 1.74× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 645.9 | 370.9 | 1.74× faster |
| trunc | 1,024 elements | 406.5 | 232.9 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,227.1 | 3,564.6 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 166.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 875.0 | 500.0 | 1.75× faster |
| arccos | 1,024 elements | 4,176.8 | 2,385.1 | 1.75× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 387.5 | 1.75× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 370.8 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 166.0 | 1.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.5 | 166.0 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.8 | 154.2 | 1.76× faster |
| trunc | 3 elements | 236.9 | 134.4 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,075.7 | 1,736.1 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 729.2 | 410.4 | 1.78× faster |
| linalg.norm | 1,024 elements | 806.6 | 453.2 | 1.78× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 3,077.1 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 959.0 | 1.78× faster |
| sin out | 512 elements | 1,775.0 | 995.8 | 1.78× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.8 | 404.2 | 1.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,020.5 | 6,145.5 | 1.79× faster |
| round.decimals | 1,024 elements | 1,950.4 | 1,084.6 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| isfinite | 1,024 elements | 367.3 | 204.2 | 1.80× faster |
| logical not | 1,024 elements | 630.5 | 349.8 | 1.80× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 3,241.6 | 1.80× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| Arguments: bincount weights | 8 elements | 345.9 | 191.7 | 1.80× faster |
| arctan | 1,024 elements | 3,908.5 | 2,156.7 | 1.81× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 458.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 258.4 | 141.7 | 1.82× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 237.5 | 1.82× faster |
| around.decimals | 1,024 elements | 1,982.9 | 1,085.6 | 1.83× faster |
| Array method: copy | 3 elements | 170.1 | 92.9 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 687.5 | 375.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,145.5 | 1,167.0 | 1.84× faster |
| Array method: flatten | 3 elements | 175.0 | 95.1 | 1.84× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 441.6 | 1.85× faster |
| integer add | 1,024 elements, int64 | 451.5 | 244.0 | 1.85× faster |
| add | 1,024 elements | 457.8 | 247.4 | 1.85× faster |
| fmax | 1,024 elements | 496.5 | 267.7 | 1.85× faster |
| subtract | 1,024 elements | 456.7 | 246.0 | 1.86× faster |
| fmin | 1,024 elements | 506.0 | 272.5 | 1.86× faster |
| multiply | 1,024 elements | 457.4 | 246.2 | 1.86× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 441.7 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 341.6 | 183.4 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.2 | 137.5 | 1.86× faster |
| arange | 1,024 elements | 427.0 | 228.5 | 1.87× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,917.0 | 1.87× faster |
| integer subtract | 1,024 elements, int64 | 450.6 | 240.9 | 1.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,187.5 | 1,167.0 | 1.87× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| diagonal | 32 × 32 | 397.1 | 210.8 | 1.88× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 375.0 | 1.89× faster |
| diagonal | 1 × 3 | 395.0 | 209.2 | 1.89× faster |
| mod | 3 elements | 271.1 | 143.5 | 1.89× faster |
| remainder | 3 elements | 271.2 | 143.3 | 1.89× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 7,083.5 | 1.90× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,541.7 | 810.5 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 416.0 | 1.90× faster |
| rint | 1,024 elements | 394.6 | 207.1 | 1.91× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,662.5 | 3,495.8 | 1.91× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 310.4 | 162.5 | 1.91× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 458.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 1,875.0 | 1.91× faster |
| tan | 1,024 elements | 3,561.7 | 1,861.9 | 1.91× faster |
| atleast 2d | 3 elements | 303.3 | 158.1 | 1.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.0 | 6,875.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 537.5 | 279.1 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 2,334.0 | 1.93× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,791.0 | 1.93× faster |
| fromiter | 3 elements | 347.1 | 179.6 | 1.93× faster |
| atleast 2d | 1,024 elements | 302.3 | 156.3 | 1.93× faster |
| fmin.different | 1,024 elements | 481.7 | 248.5 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.2 | 208.3 | 1.94× faster |
| integer operator.matmul | 1,024 elements, int64 | 843.6 | 434.5 | 1.94× faster |
| log1p | 1,024 elements | 4,581.7 | 2,359.6 | 1.94× faster |
| normalize | 1,024 elements | 1,453.1 | 747.5 | 1.94× faster |
| Output reuse: floor divide | 8 × 3, float64 | 527.1 | 270.8 | 1.95× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 316.7 | 162.5 | 1.95× faster |
| bitwise xor | 1,024 elements | 451.5 | 231.2 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 443.7 | 227.0 | 1.95× faster |
| bincount | 3 elements | 230.2 | 117.5 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.5 | 1,042.0 | 1.96× faster |
| bitwise and | 1,024 elements | 453.4 | 231.4 | 1.96× faster |
| bitwise or | 1,024 elements | 450.9 | 230.1 | 1.96× faster |
| integer operator.add | 1,024 elements, int64 | 467.2 | 238.4 | 1.96× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 212.5 | 1.96× faster |
| empty like | 3 elements | 177.1 | 90.2 | 1.96× faster |
| integer operator.subtract | 1,024 elements, int64 | 463.8 | 236.2 | 1.96× faster |
| size | 3 elements | 142.1 | 72.3 | 1.97× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.1 | 383.3 | 1.97× faster |
| Output reuse: negative | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| rad2deg | 3 elements | 228.0 | 115.7 | 1.97× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,917.0 | 1,479.5 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 308.3 | 156.2 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 1,583.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 1,625.0 | 1.97× faster |
| copysign | 3 elements | 256.7 | 129.6 | 1.98× faster |
| degrees | 3 elements | 229.4 | 115.8 | 1.98× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,041.0 | 1.98× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 237.5 | 1.98× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.9 | 237.5 | 1.98× faster |
| size | 1,024 elements | 144.2 | 72.3 | 1.99× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 129.2 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,583.5 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 1,479.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,625.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 333.0 | 2.00× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 417.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,583.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 834.0 | 417.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 145.5 | 2.00× faster |
| in-place mod | 3 elements | 500.0 | 250.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 258.4 | 129.2 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 2,333.0 | 2.00× faster |
| integer multiply | 1,024 elements, int64 | 731.7 | 365.4 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 333.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,708.0 | 5,833.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,250.0 | 5,604.5 | 2.01× faster |
| fmin | 3 elements | 261.0 | 130.0 | 2.01× faster |
| abs | 1,024 elements | 406.0 | 202.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,729.5 | 5,833.0 | 2.01× faster |
| arcsinh | 3 elements | 250.6 | 124.6 | 2.01× faster |
| fmax | 3 elements | 260.8 | 129.6 | 2.01× faster |
| fabs | 3 elements | 230.8 | 114.6 | 2.01× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.8 | 283.3 | 2.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 235.4 | 2.02× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,625.0 | 2,291.5 | 2.02× faster |
| Output reuse: add | 512 × 3, float64 | 602.1 | 297.9 | 2.02× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,208.0 | 1,584.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 5,625.0 | 2.03× faster |
| operator.divmod | 1,024 elements | 2,244.0 | 1,106.7 | 2.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 1,458.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 5,791.5 | 2.03× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 279.2 | 2.03× faster |
| negative | 1,024 elements | 408.3 | 200.9 | 2.03× faster |
| absolute | 1,024 elements | 409.8 | 201.4 | 2.03× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 1,167.0 | 2.04× faster |
| integer divmod | 1,024 elements, int64 | 2,231.0 | 1,095.6 | 2.04× faster |
| nanmax | 1,024 elements, finite/NaN | 1,582.7 | 775.8 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 293.8 | 2.04× faster |
| copy | 1,024 elements | 434.8 | 212.9 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,334.0 | 5,541.0 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 464.6 | 227.1 | 2.05× faster |
| operator.xor | 1,024 elements | 467.1 | 227.7 | 2.05× faster |
| deg2rad | 3 elements | 229.7 | 111.9 | 2.05× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,771.0 | 5,729.5 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,459.0 | 2.06× faster |
| radians | 3 elements | 228.4 | 111.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.0 | 5,541.5 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 429.8 | 208.6 | 2.06× faster |
| signbit | 1,024 elements | 349.2 | 169.4 | 2.06× faster |
| integer absolute | 1,024 elements, int64 | 404.1 | 196.0 | 2.06× faster |
| integer equal | 1,024 elements, int64 | 430.1 | 208.6 | 2.06× faster |
| integer less | 1,024 elements, int64 | 430.2 | 208.5 | 2.06× faster |
| integer operator.multiply | 1,024 elements, int64 | 744.1 | 360.2 | 2.07× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 467.7 | 226.4 | 2.07× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.1 | 291.7 | 2.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,750.0 | 2.07× faster |
| integer negative | 1,024 elements, int64 | 403.1 | 194.2 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.5 | 2.08× faster |
| pow | 1,024 elements | 7,678.1 | 3,696.7 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| power | 1,024 elements | 7,677.0 | 3,693.4 | 2.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,167.0 | 1,041.0 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,799.0 | 1,344.1 | 2.08× faster |
| integer positive | 1,024 elements, int64 | 402.5 | 193.2 | 2.08× faster |
| integer greater | 1,024 elements, int64 | 434.5 | 208.4 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| nanmin | 1,024 elements, finite/NaN | 1,618.5 | 774.8 | 2.09× faster |
| Output reuse: remainder | 8 × 3, float64 | 539.6 | 258.3 | 2.09× faster |
| sqrt out | 8 elements | 243.8 | 116.7 | 2.09× faster |
| floor divide | 3 elements | 268.5 | 128.4 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.5 | 2,250.0 | 2.09× faster |
| integer greater equal | 1,024 elements, int64 | 436.4 | 208.5 | 2.09× faster |
| divmod | 1,024 elements | 5,252.4 | 2,504.2 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 417.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 439.7 | 209.5 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 416.5 | 2.10× faster |
| arcsin | 3 elements | 240.4 | 114.4 | 2.10× faster |
| arange | 3 elements | 260.6 | 123.9 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,645.5 | 2,208.0 | 2.10× faster |
| subtract | 3 elements | 259.0 | 123.1 | 2.10× faster |
| Output reuse: sqrt | 8 × 3, float64 | 254.2 | 120.8 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 395.5 | 2.11× faster |
| add | 3 elements | 260.8 | 123.7 | 2.11× faster |
| ceil | 1,024 elements | 414.0 | 196.2 | 2.11× faster |
| where(condition): 2d | 512 × 2 | 4,450.0 | 2,108.3 | 2.11× faster |
| integer abs | 1,024 elements, int64 | 403.6 | 191.1 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 258.5 | 122.3 | 2.11× faster |
| Output reuse: ceil | 8 × 3, float64 | 256.3 | 120.9 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.8 | 1,979.2 | 2.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.0 | 1,041.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,667.0 | 5,500.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,375.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 333.5 | 2.12× faster |
| Arguments: index range | 512 × 3, float64 | 16,812.5 | 7,912.5 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 709.0 | 333.5 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.5 | 333.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 959.0 | 2.13× faster |
| multiply | 3 elements | 260.5 | 122.4 | 2.13× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,520.5 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,312.5 | 5,312.5 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,687.5 | 791.0 | 2.13× faster |
| Array method: astype | 3 elements | 214.0 | 100.2 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,333.5 | 5,292.0 | 2.14× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 116.7 | 2.14× faster |
| rint | 3 elements | 226.9 | 105.8 | 2.14× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 608.3 | 283.3 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 231.6 | 107.8 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 447.6 | 208.2 | 2.15× faster |
| integer operator.equal | 1,024 elements, int64 | 447.8 | 208.2 | 2.15× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.5 | 208.2 | 2.15× faster |
| log1p | 3 elements | 240.2 | 111.5 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| logical or | 3 elements | 261.4 | 120.9 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,354.5 | 5,250.0 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 541.5 | 250.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.8 | 208.2 | 2.17× faster |
| Array method: max | 1,024 elements | 465.7 | 214.1 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 362.5 | 166.6 | 2.18× faster |
| integer operator.greater | 1,024 elements, int64 | 453.5 | 208.3 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| log2 | 3 elements | 238.5 | 109.4 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 345.8 | 2.18× faster |
| bitwise not | 1,024 elements | 408.8 | 187.4 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,729.5 | 4,458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| bitwise invert | 1,024 elements | 409.6 | 187.5 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,750.0 | 4,458.0 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,841.7 | 841.6 | 2.19× faster |
| sign | 1,024 elements | 978.0 | 446.9 | 2.19× faster |
| Array method: min | 1,024 elements | 466.6 | 212.8 | 2.19× faster |
| random.rand | 1,024 elements | 3,698.8 | 1,685.6 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,437.5 | 5,209.0 | 2.20× faster |
| integer operator.negative | 1,024 elements, int64 | 415.9 | 189.2 | 2.20× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.2 | 208.8 | 2.20× faster |
| sinh | 3 elements | 237.1 | 107.7 | 2.20× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 208.0 | 2.20× faster |
| fmin.different | 3 elements | 242.3 | 110.0 | 2.20× faster |
| floor | 1,024 elements | 412.9 | 187.2 | 2.21× faster |
| arctan | 3 elements | 236.7 | 107.3 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.1 | 454.2 | 2.21× faster |
| invert | 1,024 elements | 414.1 | 187.4 | 2.21× faster |
| log10 | 3 elements | 234.4 | 106.0 | 2.21× faster |
| expm1 | 3 elements | 238.3 | 107.7 | 2.21× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| log | 3 elements | 237.5 | 107.3 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,437.5 | 4,250.0 | 2.22× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 750.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 283.3 | 127.3 | 2.23× faster |
| unique | 1,024 elements | 13,581.7 | 6,102.5 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,479.5 | 4,708.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,396.0 | 4,208.5 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 197.5 | 88.3 | 2.24× faster |
| exp | 3 elements | 236.9 | 105.8 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,875.0 | 3,959.0 | 2.24× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,604.0 | 3,833.0 | 2.24× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 334.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 334.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,000.0 | 4,000.0 | 2.25× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 19,943.8 | 8,860.4 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 333.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 166.5 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,062.0 | 4,458.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 1,292.0 | 2.26× faster |
| divide | 3 elements | 253.0 | 111.7 | 2.26× faster |
| true divide | 3 elements | 253.0 | 111.7 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 4,459.0 | 2.27× faster |
| logical and | 1,024 elements | 1,052.8 | 464.2 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,500.0 | 4,625.0 | 2.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,270.5 | 1,000.0 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,937.5 | 5,691.7 | 2.27× faster |
| empty like | 1,024 elements | 205.2 | 90.2 | 2.27× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 1,208.0 | 2.28× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 3,750.0 | 2.28× faster |
| 3D vector subtraction | pre-existing rows | 273.8 | 120.2 | 2.28× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 292.0 | 2.28× faster |
| Array method: all | 1,024 elements | 1,071.9 | 468.7 | 2.29× faster |
| integer operator.positive | 1,024 elements, int64 | 419.5 | 183.4 | 2.29× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| 2D vector subtraction | pre-existing rows | 272.6 | 119.1 | 2.29× faster |
| in-place power | 1,024 elements | 666.5 | 291.0 | 2.29× faster |
| shape | 3 elements | 133.1 | 58.1 | 2.29× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.0 | 2.29× faster |
| arcsin | 1,024 elements | 4,513.5 | 1,968.1 | 2.29× faster |
| shape | 1,024 elements | 133.3 | 58.1 | 2.29× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 112.5 | 2.30× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 417.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,791.5 | 2.30× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.5 | 119.7 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,792.0 | 2.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 333.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 333.0 | 2.31× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 1,042.0 | 2.32× faster |
| signbit | 3 elements | 226.5 | 97.5 | 2.32× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.1 | 2,904.2 | 2.33× faster |
| integer divide | 1,024 elements, int64 | 1,583.3 | 680.8 | 2.33× faster |
| integer true divide | 1,024 elements, int64 | 1,582.4 | 680.4 | 2.33× faster |
| integer operator.absolute | 1,024 elements, int64 | 421.7 | 181.3 | 2.33× faster |
| 2D vector addition | pre-existing rows | 276.1 | 118.7 | 2.33× faster |
| 3D vector addition | pre-existing rows | 276.6 | 118.9 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 1,791.0 | 2.33× faster |
| in-place power | 3 elements | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 3D vector component-wise multiplication | pre-existing rows | 278.6 | 119.3 | 2.34× faster |
| integer add | 3 elements, int64 | 257.2 | 110.1 | 2.34× faster |
| isinf | 3 elements | 234.2 | 100.2 | 2.34× faster |
| vstack | 1,024 elements | 1,454.6 | 622.1 | 2.34× faster |
| Arguments: var correction | 512 × 3, float64 | 13,029.2 | 5,558.3 | 2.34× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,104.5 | 1,750.0 | 2.35× faster |
| integer operator.invert | 1,024 elements, int64 | 422.8 | 180.1 | 2.35× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,104.2 | 5,579.2 | 2.35× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.0 | 1,187.5 | 2.35× faster |
| isnan | 3 elements | 233.7 | 99.4 | 2.35× faster |
| isfinite | 3 elements | 234.2 | 99.6 | 2.35× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 116.7 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.0 | 229.5 | 2.36× faster |
| integer pow | 3 elements, int64 | 256.5 | 108.8 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,585.0 | 672.3 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,977.0 | 5,500.0 | 2.36× faster |
| Output reuse: std | 512 × 3, float64 | 13,489.6 | 5,712.5 | 2.36× faster |
| integer power | 3 elements, int64 | 256.9 | 108.7 | 2.36× faster |
| integer subtract | 3 elements, int64 | 255.7 | 108.1 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 791.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 875.0 | 2.38× faster |
| integer multiply | 3 elements, int64 | 259.6 | 109.0 | 2.38× faster |
| Output reuse: vecdot | 8 × 3, float64 | 595.8 | 250.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,083.5 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| operator.divmod | 3 elements | 616.5 | 258.1 | 2.39× faster |
| copy | 3 elements | 276.2 | 115.6 | 2.39× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,917.0 | 3,729.0 | 2.39× faster |
| arctan2 | 3 elements | 268.2 | 111.9 | 2.40× faster |
| interp.periodic | 1,024 elements | 21,752.1 | 9,067.5 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.0 | 3,729.5 | 2.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 416.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 208.0 | 2.40× faster |
| in-place floor divide | 3 elements | 500.0 | 208.0 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,262.5 | 525.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 1,167.0 | 2.41× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.8 | 433.3 | 2.41× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 1,000.0 | 2.42× faster |
| tan | 3 elements | 234.3 | 96.7 | 2.42× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.5 | 2.43× faster |
| integer divmod | 3 elements, int64 | 601.2 | 247.4 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| maximum | 3 elements | 262.3 | 107.7 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,514.6 | 5,547.9 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,222.9 | 912.5 | 2.44× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 589.6 | 241.7 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,591.7 | 5,570.9 | 2.44× faster |
| integer mod | 3 elements, int64 | 255.8 | 104.8 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 916.0 | 375.0 | 2.44× faster |
| minimum | 3 elements | 261.7 | 107.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,462.5 | 5,504.1 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,542.0 | 1,854.5 | 2.45× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,408.3 | 575.0 | 2.45× faster |
| integer remainder | 3 elements, int64 | 256.3 | 104.5 | 2.45× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,833.0 | 2.45× faster |
| count nonzero | 3 elements | 165.4 | 67.1 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,646.0 | 3,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,416.0 | 2.47× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 262.5 | 2.48× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,667.0 | 3,500.0 | 2.48× faster |
| transpose | 16 × 64 | 237.3 | 95.6 | 2.48× faster |
| unravel index | 3 elements | 461.2 | 185.4 | 2.49× faster |
| arccos | 3 elements | 236.1 | 94.8 | 2.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,916.5 | 2,375.0 | 2.49× faster |
| transpose | 1 × 3 | 238.5 | 95.6 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,483.4 | 3,795.9 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 1,208.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,479.5 | 1,791.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| sin | 3 elements | 234.4 | 93.7 | 2.50× faster |
| hypot | 3 elements | 258.6 | 103.0 | 2.51× faster |
| logical and | 3 elements | 260.6 | 103.7 | 2.51× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 404.2 | 160.5 | 2.52× faster |
| cos | 3 elements | 237.1 | 94.1 | 2.52× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,208.0 | 875.0 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| column stack | 1,024 elements | 1,828.5 | 724.4 | 2.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 652.0 | 258.3 | 2.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,900.0 | 2,731.2 | 2.53× faster |
| squared distance | 1,024 elements | 968.6 | 383.1 | 2.53× faster |
| integer positive | 3 elements, int64 | 231.5 | 91.5 | 2.53× faster |
| integer negative | 3 elements, int64 | 228.5 | 90.3 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 312.5 | 2.53× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 312.5 | 2.53× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 1,167.0 | 2.54× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,542.0 | 1,791.0 | 2.54× faster |
| Arguments: reshape copy | 512 × 3, float64 | 931.3 | 366.7 | 2.54× faster |
| integer floor divide | 3 elements, int64 | 256.0 | 100.7 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,229.5 | 875.0 | 2.55× faster |
| unique: return counts | 512 elements | 7,583.3 | 2,975.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 627.1 | 245.8 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.4 | 2.55× faster |
| left shift | 3 elements | 258.4 | 101.2 | 2.55× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| nonzero | 3 elements | 331.0 | 129.6 | 2.55× faster |
| integer operator.power | 3 elements, int64 | 269.6 | 105.5 | 2.56× faster |
| sign | 3 elements | 234.4 | 91.6 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,437.5 | 5,250.0 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 575.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,247.9 | 875.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 5,250.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| positive | 3 elements | 232.7 | 90.4 | 2.57× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 104.5 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| bitwise xor | 3 elements | 256.3 | 99.4 | 2.58× faster |
| right shift | 3 elements | 256.3 | 99.4 | 2.58× faster |
| bitwise and | 3 elements | 255.6 | 99.0 | 2.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 420.9 | 2.58× faster |
| integer absolute | 3 elements, int64 | 231.8 | 89.7 | 2.58× faster |
| Arguments: astype dtype | 8 × 3, float64 | 248.0 | 95.9 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,083.0 | 5,042.0 | 2.59× faster |
| integer abs | 3 elements, int64 | 231.5 | 89.1 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,125.0 | 5,042.0 | 2.60× faster |
| integer operator.add | 3 elements, int64 | 273.4 | 105.0 | 2.60× faster |
| 3D vector component-wise division | pre-existing rows | 267.7 | 102.7 | 2.61× faster |
| bitwise or | 3 elements | 256.5 | 98.4 | 2.61× faster |
| integer operator.multiply | 3 elements, int64 | 275.8 | 105.4 | 2.62× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 334.0 | 2.62× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 334.0 | 2.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.0 | 1,208.0 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| isscalar | 1,024 elements | 469.0 | 178.8 | 2.62× faster |
| Output reuse: divide | 8 × 3, float64 | 393.8 | 150.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 875.0 | 333.0 | 2.63× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 333.0 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| 2D vector component-wise division | pre-existing rows | 266.5 | 101.4 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| Output reuse: mean | 512 × 3, float64 | 5,214.5 | 1,979.2 | 2.63× faster |
| logical not | 3 elements | 233.0 | 88.4 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 917.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| count nonzero | 1,024 elements | 502.5 | 189.8 | 2.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 366.7 | 2.65× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 291.0 | 2.65× faster |
| integer not equal | 3 elements, int64 | 257.7 | 97.2 | 2.65× faster |
| unravel index | 1,024 elements | 1,847.3 | 694.0 | 2.66× faster |
| isscalar | 3 elements | 469.2 | 176.2 | 2.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 250.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 1,000.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| integer equal | 3 elements, int64 | 256.5 | 96.1 | 2.67× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 99.9 | 2.67× faster |
| searchsorted | 1,024 elements | 7,949.4 | 2,976.0 | 2.67× faster |
| integer less | 3 elements, int64 | 257.9 | 96.4 | 2.68× faster |
| integer greater | 3 elements, int64 | 258.2 | 96.5 | 2.68× faster |
| Output reuse: maximum | 512 × 3, float64 | 970.9 | 362.5 | 2.68× faster |
| integer mod | 1,024 elements, int64 | 1,822.0 | 680.0 | 2.68× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 979.5 | 2.68× faster |
| reshape | 1,024 elements | 396.0 | 147.7 | 2.68× faster |
| integer less equal | 3 elements, int64 | 257.5 | 96.0 | 2.68× faster |
| invert | 3 elements | 237.5 | 88.5 | 2.68× faster |
| integer maximum | 3 elements, int64 | 255.1 | 94.8 | 2.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,083.0 | 2.69× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,808.1 | 669.5 | 2.70× faster |
| integer remainder | 1,024 elements, int64 | 1,823.3 | 674.1 | 2.70× faster |
| bitwise not | 3 elements | 239.6 | 88.5 | 2.71× faster |
| ceil | 3 elements | 235.3 | 86.9 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 4,937.5 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| bitwise invert | 3 elements | 239.9 | 88.5 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,750.0 | 4,333.5 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| copysign | 1,024 elements | 702.7 | 259.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.5 | 4,958.0 | 2.71× faster |
| integer minimum | 3 elements, int64 | 256.3 | 94.4 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.5 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 291.5 | 2.72× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 1,042.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,729.5 | 4,312.5 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 291.0 | 2.72× faster |
| Array method: sum | 1,024 elements | 574.6 | 211.1 | 2.72× faster |
| integer greater equal | 3 elements, int64 | 259.1 | 95.1 | 2.72× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 1,167.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.0 | 4,833.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 937.5 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.0 | 792.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,000.0 | 4,750.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.5 | 791.0 | 2.74× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 791.0 | 2.74× faster |
| diag | 32 elements | 890.8 | 324.6 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.0 | 834.0 | 2.75× faster |
| not equal | 3 elements | 263.8 | 96.0 | 2.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 916.0 | 333.0 | 2.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 333.0 | 2.75× faster |
| negative | 3 elements | 234.0 | 84.9 | 2.76× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 770.5 | 2.76× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 341.7 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,208.5 | 4,770.5 | 2.77× faster |
| sqrt | 3 elements | 226.9 | 81.9 | 2.77× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.1 | 145.8 | 2.77× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 917.0 | 2.77× faster |
| integer pow | 1,024 elements, int64 | 1,814.1 | 654.4 | 2.77× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 145.8 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| integer power | 1,024 elements, int64 | 1,815.6 | 654.8 | 2.77× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,187.5 | 4,750.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 375.0 | 2.78× faster |
| Arguments: tobytes order | 512 × 3, float64 | 875.0 | 314.6 | 2.78× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| equal | 3 elements | 264.5 | 95.0 | 2.78× faster |
| operator.floordiv | 3 elements | 274.9 | 98.7 | 2.79× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 813.0 | 291.5 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| greater equal | 3 elements | 265.6 | 95.1 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,917.0 | 4,625.0 | 2.79× faster |
| less | 3 elements | 268.0 | 95.9 | 2.79× faster |
| less equal | 3 elements | 265.1 | 94.8 | 2.80× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 916.0 | 2.80× faster |
| vstack | 3 elements | 1,125.6 | 402.1 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.0 | 1,041.5 | 2.80× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 145.8 | 2.80× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,979.5 | 1,062.5 | 2.80× faster |
| column stack | 3 elements | 1,049.0 | 374.0 | 2.80× faster |
| greater | 3 elements | 265.4 | 94.6 | 2.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,104.5 | 750.0 | 2.81× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 584.0 | 208.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,875.0 | 4,583.0 | 2.81× faster |
| integer operator.power | 1,024 elements, int64 | 1,828.3 | 650.2 | 2.81× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,229.5 | 792.0 | 2.82× faster |
| absolute | 3 elements | 235.7 | 83.7 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 235.2 | 83.5 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| abs | 3 elements | 235.8 | 83.7 | 2.82× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 137.5 | 2.82× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,864.5 | 2.83× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 145.8 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,735.4 | 612.5 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,833.5 | 1,000.0 | 2.83× faster |
| integer operator.less | 3 elements, int64 | 273.6 | 96.5 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,079.2 | 733.3 | 2.84× faster |
| integer operator.greater | 3 elements, int64 | 274.5 | 96.8 | 2.84× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 1,042.0 | 2.84× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,504.2 | 529.2 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 238.5 | 83.9 | 2.84× faster |
| integer operator.equal | 3 elements, int64 | 273.6 | 96.2 | 2.84× faster |
| operator.right shift | 3 elements | 272.6 | 95.8 | 2.85× faster |
| integer operator.bitwise or | 3 elements, int64 | 273.8 | 96.2 | 2.85× faster |
| operator.left shift | 3 elements | 273.8 | 96.1 | 2.85× faster |
| Arguments: bincount weights | 512 elements | 1,627.1 | 570.9 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 833.0 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 274.4 | 96.2 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.9 | 95.6 | 2.85× faster |
| bool | scalar 3 | 158.8 | 55.6 | 2.86× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 995.8 | 348.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 291.0 | 2.86× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,741.6 | 608.4 | 2.86× faster |
| integer operator.less equal | 3 elements, int64 | 275.1 | 96.1 | 2.86× faster |
| bool | scalar 1,024 | 159.2 | 55.6 | 2.86× faster |
| floor divide | 1,024 elements | 5,138.2 | 1,793.2 | 2.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,270.5 | 792.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,292.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,395.5 | 833.0 | 2.88× faster |
| matmul | 1,024 elements | 654.4 | 227.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 274.5 | 95.2 | 2.88× faster |
| operator.xor | 3 elements | 276.1 | 95.6 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 242.6 | 84.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,167.0 | 4,541.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 4,541.5 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| integer operator.negative | 3 elements, int64 | 241.1 | 83.1 | 2.90× faster |
| Array method: astype | 1,024 elements | 650.1 | 223.9 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.6 | 487.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 917.0 | 2.91× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.5 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.5 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| stack | 1,024 elements | 1,565.3 | 536.9 | 2.92× faster |
| around.decimals | 3 elements | 1,435.8 | 491.5 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 270.5 | 2.92× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 354.1 | 2.93× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 241.2 | 82.3 | 2.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| round.decimals | 3 elements | 1,437.3 | 490.4 | 2.93× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 270.8 | 2.94× faster |
| Array method: max | 3 elements | 372.7 | 126.6 | 2.94× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 225.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,209.0 | 750.0 | 2.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,187.5 | 2.95× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 1,170.9 | 2.95× faster |
| random.uniform | 1,024 elements | 5,084.2 | 1,723.3 | 2.95× faster |
| 2D vector unary plus | pre-existing rows | 247.3 | 83.7 | 2.95× faster |
| take | 1,024 elements | 2,847.7 | 962.9 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,258.4 | 425.0 | 2.96× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,209.0 | 1,083.0 | 2.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,470.9 | 495.8 | 2.97× faster |
| 3D vector unary plus | pre-existing rows | 249.4 | 84.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,333.0 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,229.5 | 750.0 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,354.5 | 792.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,833.0 | 4,312.5 | 2.98× faster |
| fliplr | 1,024 elements | 224.4 | 75.4 | 2.98× faster |
| dot | 1,024 elements | 505.4 | 169.2 | 2.99× faster |
| fliplr | 3 elements | 224.8 | 75.2 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 791.0 | 3.00× faster |
| floor | 3 elements | 234.6 | 78.1 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 625.0 | 208.0 | 3.00× faster |
| array | 1,024 elements | 20,033.1 | 6,652.3 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| Array method: min | 3 elements | 373.9 | 124.1 | 3.01× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.5 | 3,041.0 | 3.01× faster |
| reshape | 3 elements | 409.2 | 135.6 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 244.6 | 81.0 | 3.02× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,167.0 | 3.03× faster |
| determinant | 32 × 32 | 4,873.7 | 1,608.2 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,558.4 | 3.03× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 604.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,979.5 | 3,291.0 | 3.03× faster |
| diff | 1,024 elements | 1,291.9 | 425.2 | 3.04× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 3,000.0 | 3.04× faster |
| linalg.det | 32 × 32 | 4,892.8 | 1,608.2 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,048.0 | 3,950.0 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,145.5 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| integer operator.invert | 3 elements, int64 | 251.2 | 82.1 | 3.06× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,825.0 | 595.8 | 3.06× faster |
| sort | 3 elements, non-monotonic | 507.5 | 165.6 | 3.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.5 | 625.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,637.5 | 533.4 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,250.0 | 3.07× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,208.0 | 1,042.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 209.0 | 3.09× faster |
| diag | 3 elements | 649.2 | 210.0 | 3.09× faster |
| Array method: prod | 3 elements | 427.1 | 138.1 | 3.09× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 1,104.5 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,584.0 | 833.0 | 3.10× faster |
| array equiv | 3 elements | 927.7 | 298.8 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,643.7 | 529.2 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 941.6 | 302.1 | 3.12× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 754.1 | 241.7 | 3.12× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,179.1 | 1,979.2 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,604.5 | 834.0 | 3.12× faster |
| broadcast arrays | 1,024 elements | 753.1 | 240.8 | 3.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 479.5 | 3.13× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 958.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| flatnonzero | 3 elements | 571.2 | 182.1 | 3.14× faster |
| distance | 1,024 elements | 1,299.2 | 413.9 | 3.14× faster |
| broadcast arrays | 3 elements | 755.8 | 240.6 | 3.14× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,167.0 | 3.14× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| Arguments: reshape copy | 8 × 3, float64 | 708.3 | 225.0 | 3.15× faster |
| random.rand | 3 elements | 340.6 | 107.9 | 3.16× faster |
| Arguments: full like shape | 512 × 3, float64 | 987.5 | 312.5 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 683.3 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,275.5 | 717.9 | 3.17× faster |
| inner | 1,024 elements | 601.2 | 189.4 | 3.17× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.0 | 583.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 937.5 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.5 | 3.18× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 995.8 | 312.5 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| not equal | 1,024 elements | 666.4 | 209.0 | 3.19× faster |
| positive | 1,024 elements | 631.7 | 198.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.8 | 304.1 | 3.19× faster |
| Arguments: unique equal nan | 512 elements | 7,550.0 | 2,362.5 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 695.8 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,208.0 | 3.21× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,025.0 | 3.21× faster |
| less equal | 1,024 elements | 667.9 | 207.9 | 3.21× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,167.0 | 3.21× faster |
| greater | 1,024 elements | 668.3 | 207.9 | 3.21× faster |
| equal | 1,024 elements | 668.3 | 207.8 | 3.22× faster |
| greater equal | 1,024 elements | 668.5 | 207.8 | 3.22× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 675.0 | 3.22× faster |
| less | 1,024 elements | 670.0 | 207.8 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 917.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 916.0 | 3.23× faster |
| frombuffer.offset | 1,024 elements | 319.2 | 98.7 | 3.23× faster |
| squared length | 1,024 elements | 518.6 | 160.2 | 3.24× faster |
| frombuffer.offset | 3 elements | 319.6 | 98.7 | 3.24× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 854.5 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.5 | 167.0 | 3.24× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.9 | 137.5 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.5 | 3.26× faster |
| 3D vector negation | pre-existing rows | 248.8 | 76.3 | 3.26× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,114.6 | 341.7 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| eye | 32 × 32 | 982.9 | 301.0 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,666.7 | 816.6 | 3.27× faster |
| 2D vector negation | pre-existing rows | 249.1 | 76.0 | 3.28× faster |
| Output reuse: less equal | 8 × 3, float64 | 410.5 | 125.0 | 3.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,062.5 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,062.5 | 625.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,170.8 | 1,566.7 | 3.30× faster |
| moveaxis | 16 × 64 | 1,561.2 | 472.7 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,095.8 | 4,263.3 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,791.0 | 541.0 | 3.31× faster |
| moveaxis | 1 × 3 | 1,561.7 | 471.5 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 917.0 | 3.32× faster |
| Output reuse: clip | 8 × 3, float64 | 1,216.6 | 366.7 | 3.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 979.5 | 3.32× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,187.5 | 959.0 | 3.32× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,187.5 | 958.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| all | 1,024 elements | 1,461.2 | 437.4 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.0 | 959.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 958.5 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,487.9 | 1,340.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,209.0 | 958.0 | 3.35× faster |
| array equal | 3 elements | 763.8 | 227.9 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,125.0 | 335.5 | 3.35× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 122.9 | 3.36× faster |
| hstack | 1,024 elements | 1,155.4 | 344.1 | 3.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.5 | 583.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 459.0 | 3.36× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,262.5 | 375.0 | 3.37× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,041.0 | 1,791.0 | 3.37× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,181.2 | 350.0 | 3.37× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,741.6 | 1,402.1 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 542.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.5 | 542.0 | 3.38× faster |
| array equiv | 1,024 elements | 1,382.1 | 407.9 | 3.39× faster |
| int64 | scalar 1,024 | 184.6 | 54.4 | 3.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.4 | 120.9 | 3.39× faster |
| full | 1,024 elements | 626.3 | 184.4 | 3.40× faster |
| intp | scalar 1,024 | 185.2 | 54.4 | 3.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 1,533.3 | 3.40× faster |
| rollaxis | 1 × 3 | 388.3 | 114.0 | 3.41× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 709.0 | 208.0 | 3.41× faster |
| Output reuse: equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 120.9 | 3.41× faster |
| intp | scalar 3 | 185.2 | 54.2 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,210.5 | 645.8 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,554.2 | 3.43× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,145.5 | 917.0 | 3.43× faster |
| rollaxis | 16 × 64 | 391.0 | 113.8 | 3.44× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 1,042.0 | 3.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,167.0 | 1,792.0 | 3.44× faster |
| int64 | scalar 3 | 186.0 | 54.0 | 3.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,229.5 | 937.5 | 3.44× faster |
| ix  | 1,024 elements | 1,296.5 | 376.3 | 3.45× faster |
| Arguments: index tuple | 512 × 3, float64 | 948.0 | 275.0 | 3.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.5 | 2,875.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,020.5 | 875.0 | 3.45× faster |
| logical or | 1,024 elements | 1,053.1 | 304.9 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 458.0 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,722.7 | 497.7 | 3.46× faster |
| Output reuse: stack | 8 × 3, float64 | 1,502.0 | 433.3 | 3.47× faster |
| operator.matmul | 1,024 elements | 656.0 | 189.0 | 3.47× faster |
| trace | 32 × 32 | 686.5 | 197.7 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,770.5 | 1,084.0 | 3.48× faster |
| Output reuse: argmax | 8 × 3, float64 | 623.0 | 179.1 | 3.48× faster |
| Arguments: index tuple | 8 × 3, float64 | 954.2 | 272.9 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,750.0 | 3.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,041.5 | 583.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,895.5 | 541.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 179.1 | 3.51× faster |
| Array method: any | 3 elements | 710.0 | 201.5 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,625.0 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 833.0 | 3.53× faster |
| eye | 2 × 2 | 683.5 | 193.5 | 3.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 833.0 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 424.7 | 119.2 | 3.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,854.5 | 520.5 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,625.0 | 3.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.8 | 279.2 | 3.57× faster |
| diff | 3 elements | 1,094.2 | 306.7 | 3.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,104.5 | 1,708.0 | 3.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 541.0 | 3.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,791.5 | 500.0 | 3.58× faster |
| ix  | 3 elements | 1,290.3 | 360.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 1,417.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.5 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,145.5 | 1,709.0 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| array equal | 1,024 elements | 1,222.3 | 338.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.8 | 1,306.2 | 3.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 1,083.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,143.8 | 1,975.0 | 3.62× faster |
| divmod | 3 elements | 611.9 | 168.7 | 3.63× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,625.0 | 2,375.0 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,583.0 | 3.63× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 422.9 | 3.64× faster |
| full like | 1,024 elements | 730.8 | 201.0 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,864.6 | 6,560.4 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,212.5 | 1,979.1 | 3.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 542.0 | 3.65× faster |
| where | 1,024 elements | 1,050.8 | 287.7 | 3.65× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,812.5 | 495.8 | 3.66× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 24,070.9 | 6,575.0 | 3.66× faster |
| Output reuse: amax | 512 × 3, float64 | 6,625.0 | 1,808.4 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,375.0 | 3.68× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,854.0 | 1,583.0 | 3.70× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 239.6 | 3.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,020.5 | 1,083.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,750.0 | 3.71× faster |
| trace | 1 × 3 | 682.9 | 183.8 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,875.0 | 1,042.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,187.5 | 3.72× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,020.8 | 1,887.5 | 3.72× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 806.2 | 216.7 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,354.5 | 1,708.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| meshgrid | two 32-element vectors | 6,264.8 | 1,679.2 | 3.73× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,445.8 | 6,550.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.0 | 1,708.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,687.5 | 1,520.5 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,566.7 | 6,556.2 | 3.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 833.5 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 216.6 | 3.75× faster |
| take | 3 elements | 579.2 | 154.4 | 3.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 833.0 | 3.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,791.5 | 1,542.0 | 3.76× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 256.2 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 709.0 | 3.76× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,770.5 | 1,520.5 | 3.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,854.5 | 1,542.0 | 3.80× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,187.5 | 6,622.9 | 3.80× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,062.5 | 541.0 | 3.81× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,333.5 | 1,395.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,416.5 | 1,417.0 | 3.82× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,229.5 | 583.0 | 3.82× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,708.3 | 445.8 | 3.83× faster |
| Output reuse: prod | 512 × 3, float64 | 3,816.7 | 995.9 | 3.83× faster |
| identity | 32 × 32 | 1,234.0 | 321.5 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,475.0 | 1,425.0 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,425.0 | 3.85× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,341.7 | 6,589.6 | 3.85× faster |
| Output reuse: greater | 512 × 3, float64 | 962.5 | 250.0 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,604.5 | 416.5 | 3.85× faster |
| Output reuse: equal | 512 × 3, float64 | 964.6 | 250.0 | 3.86× faster |
| ones | 1,024 elements | 703.0 | 181.8 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,460.4 | 6,583.4 | 3.87× faster |
| isneginf | 1,024 elements | 1,126.2 | 290.8 | 3.87× faster |
| around | 1,024 elements | 768.7 | 198.3 | 3.88× faster |
| stack | 3 elements | 1,237.5 | 318.7 | 3.88× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 120.9 | 3.89× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.9 | 120.8 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,643.8 | 6,577.1 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.0 | 1,395.5 | 3.91× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,270.5 | 2,875.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 519.8 | 132.4 | 3.93× faster |
| expand dims | 3 elements | 913.3 | 232.5 | 3.93× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| ravel multi index | 3 elements | 589.4 | 149.6 | 3.94× faster |
| round | 1,024 elements | 787.3 | 199.7 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,083.5 | 1,542.0 | 3.95× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,579.2 | 400.0 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 523.4 | 132.5 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,437.5 | 1,375.0 | 3.95× faster |
| 2D vector addition | indexed row, tuple as left operand | 524.5 | 132.6 | 3.96× faster |
| expand dims | 1,024 elements | 920.8 | 232.7 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,100.0 | 1,539.6 | 3.96× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.7 | 545.8 | 3.97× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 854.5 | 3.97× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,200.0 | 804.2 | 3.98× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 241.7 | 3.98× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.9 | 243.8 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 167.0 | 3.99× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,191.7 | 800.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| Output reuse: less | 512 × 3, float64 | 966.7 | 241.7 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place left shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,541.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,137.5 | 283.4 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 504.9 | 125.5 | 4.02× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 875.0 | 4.02× faster |
| Arguments: searchsorted right | 8 elements | 645.9 | 160.4 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,541.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 455.6 | 112.7 | 4.04× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,687.0 | 417.0 | 4.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 875.0 | 4.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,416.0 | 4.06× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 545.4 | 134.2 | 4.06× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,125.5 | 1,500.0 | 4.08× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 546.6 | 133.7 | 4.09× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.9 | 133.8 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,000.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,750.0 | 1,395.5 | 4.12× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,042.0 | 4.12× faster |
| broadcast shapes | 1,024 elements | 753.7 | 182.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.5 | 312.5 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.5 | 625.0 | 4.13× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 523.6 | 126.3 | 4.15× faster |
| argmax | 1,024 elements | 1,270.8 | 306.3 | 4.15× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,670.8 | 402.1 | 4.16× faster |
| fromiter | 1,024 elements | 11,786.2 | 2,832.9 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.0 | 127.3 | 4.16× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,666.7 | 400.0 | 4.17× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,377.0 | 808.4 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,916.0 | 458.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,376.7 | 1,045.2 | 4.19× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.0 | 122.2 | 4.19× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.3 | 125.3 | 4.19× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,635.4 | 4,683.6 | 4.19× faster |
| integer divide | 3 elements, int64 | 537.9 | 128.3 | 4.19× faster |
| broadcast shapes | 3 elements | 764.8 | 182.3 | 4.20× faster |
| Array method: sum | 3 elements | 379.9 | 90.5 | 4.20× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,125.0 | 1,459.0 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 333.4 | 4.20× faster |
| integer true divide | 3 elements, int64 | 538.0 | 128.1 | 4.20× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.7 | 123.8 | 4.21× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,141.7 | 270.9 | 4.21× faster |
| ptp | 1,024 elements | 1,477.1 | 349.2 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,148.0 | 270.9 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 333.0 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,417.0 | 333.0 | 4.26× faster |
| Arguments: take clip | 512 × 3, float64 | 4,466.7 | 1,047.9 | 4.26× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 183.4 | 4.27× faster |
| interp.unordered | 3 elements | 497.1 | 116.2 | 4.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.0 | 1,250.0 | 4.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| Array method: mean | 1,024 elements | 1,367.1 | 318.5 | 4.29× faster |
| in-place floor divide | 1,024 elements | 1,791.0 | 417.0 | 4.29× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,112.5 | 491.7 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,858.3 | 4,619.8 | 4.30× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.1 | 127.7 | 4.30× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 546.0 | 126.8 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 333.5 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.1 | 126.9 | 4.32× faster |
| Arguments: ones like shape | 8 × 3, float64 | 793.8 | 183.3 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 687.5 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 625.0 | 4.33× faster |
| Arguments: full like shape | 8 × 3, float64 | 804.1 | 185.4 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 537.5 | 123.9 | 4.34× faster |
| bincount | 1,024 elements | 1,519.8 | 350.2 | 4.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,542.0 | 583.5 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,542.0 | 583.0 | 4.36× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 917.0 | 4.36× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,542.0 | 2,187.5 | 4.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 475.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| interp | 3 elements | 498.1 | 113.7 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| array split | 1,024 elements | 3,456.2 | 788.3 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,152.0 | 945.8 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| identity | 2 × 2 | 909.6 | 206.9 | 4.40× faster |
| integer operator.true divide | 3 elements, int64 | 540.4 | 122.9 | 4.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,039.5 | 462.5 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 291.5 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.0 | 1,229.5 | 4.44× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 625.0 | 4.47× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,916.5 | 875.0 | 4.48× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,917.0 | 875.0 | 4.48× faster |
| split | 1,024 elements | 3,777.5 | 843.3 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 291.5 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 166.5 | 4.50× faster |
| broadcast to | 3 elements | 1,336.5 | 296.7 | 4.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,791.5 | 1,062.5 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,943.7 | 1,095.8 | 4.51× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 562.5 | 4.52× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,645.5 | 583.5 | 4.53× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,167.0 | 917.0 | 4.54× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 375.0 | 4.56× faster |
| broadcast to | 1,024 elements | 1,351.7 | 296.5 | 4.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,331.2 | 291.7 | 4.56× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| 2D vector addition | existing row, tuple as left operand | 454.4 | 99.3 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,334.0 | 291.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.0 | 291.0 | 4.58× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.1 | 98.9 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.5 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 145.5 | 4.58× faster |
| array split | 3 elements | 2,977.1 | 649.2 | 4.59× faster |
| prod | 1,024 elements | 2,116.9 | 461.3 | 4.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,021.0 | 875.0 | 4.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,129.2 | 462.5 | 4.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,687.5 | 583.5 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 542.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 541.5 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 458.0 | 4.64× faster |
| indices | 32 × 32 | 2,013.8 | 434.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 542.0 | 4.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.4 | 97.7 | 4.65× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 775.0 | 166.6 | 4.65× faster |
| ones like | 1,024 elements | 853.1 | 182.9 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,459.0 | 312.5 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,783.3 | 1,452.0 | 4.67× faster |
| full | 3 elements | 470.6 | 100.6 | 4.68× faster |
| matmul | 3 elements | 513.4 | 109.5 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 541.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 958.0 | 4.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,558.4 | 543.7 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,375.0 | 292.0 | 4.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 917.0 | 4.73× faster |
| split | 3 elements | 3,314.8 | 701.5 | 4.73× faster |
| meshgrid | two 3-element vectors | 5,723.5 | 1,211.0 | 4.73× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 791.0 | 166.5 | 4.75× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.4 | 95.0 | 4.75× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,266.6 | 477.0 | 4.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,102.0 | 441.7 | 4.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,527.1 | 320.8 | 4.76× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 440.0 | 92.4 | 4.76× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 542.0 | 4.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.0 | 270.5 | 4.77× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,187.5 | 458.0 | 4.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 291.5 | 4.79× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,775.0 | 6,810.4 | 4.81× faster |
| zeros like: dtype=float | 512 elements | 802.0 | 166.6 | 4.81× faster |
| where | 3 elements | 522.5 | 108.4 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,870.8 | 1,008.3 | 4.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.0 | 99.1 | 4.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 454.1 | 93.8 | 4.84× faster |
| 2D vector addition | existing row, tuple as right operand | 453.9 | 93.7 | 4.84× faster |
| 3D vector addition | existing row, tuple as left operand | 480.1 | 99.1 | 4.84× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 395.5 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 541.5 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 541.5 | 4.85× faster |
| full like | 3 elements | 574.6 | 118.5 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 833.0 | 4.85× faster |
| zeros like: dtype=int | 512 elements | 808.3 | 166.6 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| zeros like | 1,024 elements | 799.8 | 164.7 | 4.86× faster |
| 3D vector subtraction | existing row, tuple as left operand | 479.4 | 98.7 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,458.5 | 917.0 | 4.86× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 33,000.0 | 6,781.2 | 4.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 625.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,645.5 | 542.0 | 4.88× faster |
| flatnonzero | 1,024 elements | 2,582.1 | 528.3 | 4.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,854.5 | 584.0 | 4.89× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.1 | 587.5 | 4.90× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.1 | 587.5 | 4.90× faster |
| nonzero | 1,024 elements | 2,340.6 | 476.5 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.8 | 94.6 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 583.5 | 4.93× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.3 | 89.9 | 4.93× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.5 | 395.5 | 4.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 479.5 | 4.95× faster |
| sum | 1,024 elements | 1,059.1 | 213.4 | 4.96× faster |
| 3D vector subtraction | existing row, tuple as right operand | 477.0 | 95.7 | 4.98× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 478.5 | 95.8 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 291.5 | 5.01× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 541.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| std | 1,024 elements | 5,361.9 | 1,066.3 | 5.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,937.5 | 584.0 | 5.03× faster |
| mod | 1,024 elements | 5,228.1 | 1,037.9 | 5.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,916.5 | 2,167.0 | 5.04× faster |
| vecdot | 3 elements | 463.5 | 91.7 | 5.05× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| repeat | 3 elements | 559.6 | 110.4 | 5.07× faster |
| remainder | 1,024 elements | 5,261.1 | 1,037.9 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,672.9 | 5,845.9 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,837.5 | 558.4 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 875.0 | 5.09× faster |
| rad2deg | 1,024 elements | 1,271.5 | 249.2 | 5.10× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,200.0 | 5.11× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.4 | 91.4 | 5.11× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,709.0 | 334.0 | 5.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 875.0 | 5.12× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 520.5 | 5.12× faster |
| 3D vector addition | existing row, tuple as right operand | 477.7 | 93.2 | 5.13× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.5 | 917.0 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,354.0 | 458.0 | 5.14× faster |
| amax | 1,024 elements | 919.5 | 178.9 | 5.14× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 583.5 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| integer operator.matmul | 3 elements, int64 | 497.7 | 96.4 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,291.0 | 250.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| amin | 1,024 elements | 918.4 | 177.7 | 5.17× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,816.7 | 350.0 | 5.19× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 417.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,191.6 | 5,797.9 | 5.21× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,042.0 | 583.5 | 5.21× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,793.7 | 535.5 | 5.22× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,283.3 | 437.5 | 5.22× faster |
| degrees | 1,024 elements | 1,272.6 | 243.5 | 5.23× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,395.5 | 458.0 | 5.23× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,635.5 | 312.5 | 5.23× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,312.5 | 250.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D vector cross product | pre-existing rows | 301.5 | 57.2 | 5.27× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,104.5 | 1,916.5 | 5.27× faster |
| clip | 1,024 elements | 1,879.5 | 356.4 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 333.4 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.5 | 5.29× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,145.5 | 1,917.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.5 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 125.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| Array method: all | 3 elements | 653.4 | 122.4 | 5.34× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,791.0 | 5.35× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,416.0 | 1,000.0 | 5.42× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.5 | 250.0 | 5.42× faster |
| zeros like: dtype=float | 8 elements | 702.0 | 129.2 | 5.43× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,520.9 | 279.1 | 5.45× faster |
| zeros like: dtype=bool | 512 elements | 750.0 | 137.5 | 5.45× faster |
| zeros like: dtype=int | 8 elements | 704.2 | 129.1 | 5.45× faster |
| Array method: any | 1,024 elements | 1,103.5 | 202.1 | 5.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,404.1 | 439.6 | 5.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.0 | 791.0 | 5.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 791.0 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,533.3 | 279.1 | 5.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,604.2 | 1,016.7 | 5.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 458.5 | 5.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| random.randint | 1,024 elements | 8,335.2 | 1,501.9 | 5.55× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,395.5 | 250.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 417.0 | 5.59× faster |
| interp.unordered | 1,024 elements | 52,000.2 | 9,291.5 | 5.60× faster |
| linspace: dtype=float64 | 512 samples | 3,012.5 | 537.5 | 5.60× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,520.5 | 270.5 | 5.62× faster |
| ravel multi index | 1,024 elements | 3,581.2 | 636.7 | 5.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 562.5 | 5.63× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.6 | 206.3 | 5.65× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| deg2rad | 1,024 elements | 1,273.0 | 224.5 | 5.67× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,604.0 | 458.0 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,393.7 | 770.8 | 5.70× faster |
| Output reuse: amin | 512 × 3, float64 | 6,629.2 | 1,158.3 | 5.72× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 500.0 | 5.75× faster |
| Array method: mean | 3 elements | 1,145.4 | 199.2 | 5.75× faster |
| radians | 1,024 elements | 1,271.0 | 220.8 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 542.0 | 5.77× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,416.0 | 417.0 | 5.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,833.0 | 5.80× faster |
| tile | 1,024 elements | 1,834.8 | 316.0 | 5.81× faster |
| argmax | 3 elements | 603.8 | 103.8 | 5.82× faster |
| searchsorted | 3 elements | 556.3 | 95.4 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,125.0 | 535.5 | 5.84× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,216.7 | 208.4 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,416.0 | 584.0 | 5.85× faster |
| argmin | 3 elements | 605.2 | 103.3 | 5.86× faster |
| fabs | 1,024 elements | 1,261.2 | 214.8 | 5.87× faster |
| argwhere | 1,024 elements | 3,743.9 | 636.0 | 5.89× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 417.0 | 5.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 583.5 | 5.93× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,204.1 | 370.9 | 5.94× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,764.6 | 295.9 | 5.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,187.5 | 366.7 | 5.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,250.0 | 375.0 | 6.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 950.0 | 158.3 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,843.8 | 1,306.3 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 187.5 | 6.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,566.7 | 422.9 | 6.07× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| unique: return index | 512 elements | 13,641.7 | 2,241.7 | 6.09× faster |
| inner | 3 elements | 460.0 | 75.4 | 6.10× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,104.5 | 1,000.0 | 6.10× faster |
| operator.matmul | 3 elements | 506.2 | 82.9 | 6.11× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.5 | 375.0 | 6.11× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,414.5 | 391.7 | 6.16× faster |
| hstack | 3 elements | 823.9 | 133.4 | 6.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,834.0 | 458.0 | 6.19× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 520.5 | 6.20× faster |
| Output reuse: amax | 8 × 3, float64 | 1,216.6 | 195.9 | 6.21× faster |
| around | 3 elements | 604.6 | 97.3 | 6.21× faster |
| Output reuse: logical and | 8 × 3, float64 | 935.4 | 150.0 | 6.24× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.8 | 175.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 145.8 | 6.32× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,166.5 | 500.0 | 6.33× faster |
| mean | 1,024 elements | 1,547.9 | 243.3 | 6.36× faster |
| argsort | 3 elements, non-monotonic | 736.5 | 115.6 | 6.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,156.2 | 181.2 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 417.0 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,937.5 | 458.0 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,352.1 | 6.42× faster |
| Output reuse: logical or | 8 × 3, float64 | 939.5 | 145.8 | 6.44× faster |
| Output reuse: all | 8 × 3, float64 | 1,162.5 | 179.2 | 6.49× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.5 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 416.0 | 6.51× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,673.0 | 256.3 | 6.53× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 187.5 | 6.53× faster |
| linspace: dtype=int64 | 512 samples | 3,745.8 | 573.0 | 6.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 625.0 | 6.57× faster |
| dot | 3 elements | 363.1 | 55.0 | 6.60× faster |
| unique: return index | 8 elements | 2,668.7 | 404.1 | 6.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 363.7 | 55.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,166.5 | 625.0 | 6.67× faster |
| ones | 3 elements | 539.6 | 80.8 | 6.68× faster |
| 2D vector dot product | pre-existing rows | 362.6 | 54.2 | 6.69× faster |
| diagflat | 32 elements | 2,469.6 | 369.0 | 6.69× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.5 | 292.0 | 6.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 437.5 | 6.71× faster |
| Output reuse: all | 512 × 3, float64 | 4,483.3 | 666.6 | 6.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 262.5 | 6.73× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,084.0 | 458.0 | 6.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 416.0 | 6.76× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 1,979.0 | 292.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.5 | 6.79× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 417.0 | 6.89× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.0 | 458.0 | 6.91× faster |
| Arguments: unique options | 512 elements | 20,364.5 | 2,943.7 | 6.92× faster |
| ones like | 3 elements | 687.5 | 98.8 | 6.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 459.0 | 6.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 416.0 | 7.01× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,687.5 | 667.0 | 7.03× faster |
| 3D vector squared length | pre-existing rows | 380.8 | 53.9 | 7.06× faster |
| squared length | 3 elements | 381.0 | 53.9 | 7.07× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,604.0 | 792.0 | 7.08× faster |
| round | 3 elements | 604.0 | 85.2 | 7.09× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 208.0 | 7.11× faster |
| 2D vector squared length | pre-existing rows | 379.5 | 53.2 | 7.13× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.7 | 212.5 | 7.14× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,504.1 | 350.0 | 7.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,083.0 | 291.0 | 7.16× faster |
| argmin | 1,024 elements | 1,273.1 | 177.5 | 7.17× faster |
| Output reuse: take | 8 × 3, float64 | 1,016.7 | 141.7 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| isclose | 1,024 elements | 9,621.7 | 1,340.4 | 7.18× faster |
| linspace: dtype=bool | 512 samples | 3,383.3 | 470.9 | 7.18× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,639.6 | 1,758.4 | 7.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,708.5 | 792.0 | 7.21× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.7 | 112.5 | 7.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,770.5 | 792.0 | 7.29× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,352.1 | 1,687.5 | 7.32× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,356.2 | 1,687.5 | 7.32× faster |
| outer | 3 elements | 1,046.9 | 142.3 | 7.36× faster |
| ptp | 3 elements | 1,287.7 | 175.0 | 7.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,458.3 | 333.3 | 7.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,895.5 | 1,604.5 | 7.41× faster |
| linspace: dtype=int64 | 8 samples | 2,975.0 | 400.0 | 7.44× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,835.4 | 379.1 | 7.48× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,108.3 | 148.0 | 7.49× faster |
| isposinf | 1,024 elements | 1,429.8 | 190.6 | 7.50× faster |
| linspace: dtype=float64 | 8 samples | 2,560.5 | 339.6 | 7.54× faster |
| allclose | 1,024 elements | 10,544.0 | 1,396.9 | 7.55× faster |
| vector norm: ord=1, axis=0 | 8 elements | 950.0 | 125.0 | 7.60× faster |
| cumsum | 3 elements | 828.5 | 108.8 | 7.61× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,508.3 | 195.8 | 7.70× faster |
| Array protocol: contains | 1,024 int64 elements | 1,152.5 | 149.1 | 7.73× faster |
| Arguments: interp period | 8 elements | 5,533.3 | 712.5 | 7.77× faster |
| nansum | 1,024 elements, finite/NaN | 4,074.6 | 524.6 | 7.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,959.0 | 375.0 | 7.89× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,616.6 | 204.1 | 7.92× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,179.2 | 2,658.3 | 7.97× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,667.0 | 708.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 624.0 | 77.9 | 8.01× faster |
| squared distance | 3 elements | 621.9 | 77.6 | 8.01× faster |
| zeros like | 3 elements | 634.4 | 79.0 | 8.03× faster |
| isneginf | 3 elements | 779.0 | 96.7 | 8.06× faster |
| outer | 1,024 elements | 8,481.5 | 1,052.5 | 8.06× faster |
| prod | 3 elements | 831.5 | 102.5 | 8.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 150.0 | 8.14× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,633.3 | 200.0 | 8.17× faster |
| random.uniform | 3 elements | 1,078.3 | 131.5 | 8.20× faster |
| Output reuse: any | 512 × 3, float64 | 4,162.5 | 504.2 | 8.26× faster |
| 2D vector squared distance | pre-existing rows | 621.7 | 75.0 | 8.29× faster |
| diagflat | 3 elements | 2,180.6 | 262.7 | 8.30× faster |
| linspace: retstep=True | 512 samples | 2,841.7 | 341.7 | 8.32× faster |
| cross | 1,024 × 3 | 14,883.3 | 1,788.6 | 8.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| linspace: endpoint=False | 512 samples | 2,641.6 | 316.7 | 8.34× faster |
| Arguments: index memoryview | 8 × 3, float64 | 979.2 | 116.7 | 8.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,433.3 | 645.8 | 8.41× faster |
| cumprod | 3 elements | 805.5 | 95.7 | 8.42× faster |
| linspace: dtype=bool | 8 samples | 2,745.8 | 325.0 | 8.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,091.7 | 129.2 | 8.45× faster |
| indices | 2 × 2 | 1,456.7 | 171.9 | 8.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,813.0 | 1,375.0 | 8.59× faster |
| any | 3 elements | 1,078.7 | 124.0 | 8.70× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,112.5 | 354.1 | 8.79× faster |
| distance | 3 elements | 944.4 | 107.3 | 8.80× faster |
| linspace: retstep=True | 8 samples | 2,395.8 | 270.9 | 8.84× faster |
| 3D vector distance | pre-existing rows | 950.0 | 107.4 | 8.85× faster |
| amax | 3 elements | 820.2 | 91.4 | 8.97× faster |
| 2D vector distance | pre-existing rows | 948.7 | 105.3 | 9.01× faster |
| linspace: endpoint=False | 8 samples | 2,216.6 | 245.9 | 9.01× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,054.1 | 116.6 | 9.04× faster |
| Output reuse: take | 512 × 3, float64 | 3,910.5 | 429.2 | 9.11× faster |
| sum | 3 elements | 851.3 | 92.7 | 9.18× faster |
| amin | 3 elements | 819.6 | 88.9 | 9.22× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,191.7 | 129.2 | 9.22× faster |
| interp.periodic | 3 elements | 5,251.7 | 564.4 | 9.30× faster |
| linspace | 1,024 elements | 2,947.9 | 313.8 | 9.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 250.0 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,154.2 | 225.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,172.9 | 225.0 | 9.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.5 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,166.5 | 625.0 | 9.87× faster |
| clip | 3 elements | 1,154.0 | 116.8 | 9.88× faster |
| Output reuse: mean | 8 × 3, float64 | 2,060.5 | 208.3 | 9.89× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,104.5 | 604.5 | 10.10× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,812.5 | 179.2 | 10.11× faster |
| isposinf | 3 elements | 986.7 | 97.5 | 10.12× faster |
| roll | 1,024 elements | 3,472.5 | 341.5 | 10.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,063.0 | 584.0 | 10.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,658.3 | 154.2 | 10.75× faster |
| mean | 3 elements | 1,347.7 | 124.6 | 10.82× faster |
| linalg.norm | 3 elements | 669.5 | 61.7 | 10.85× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,256.3 | 666.6 | 10.89× faster |
| 3D vector length (norm) | pre-existing rows | 677.3 | 61.7 | 10.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.0 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,458.5 | 584.0 | 11.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 583.5 | 11.07× faster |
| 2D vector length (norm) | pre-existing rows | 677.4 | 60.7 | 11.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| nansum | 3 elements, finite/NaN | 2,088.8 | 183.8 | 11.36× faster |
| random.randint | 3 elements | 2,174.4 | 186.7 | 11.65× faster |
| interp | 1,024 elements | 4,855.8 | 416.7 | 11.65× faster |
| any | 1,024 elements | 1,466.5 | 123.7 | 11.86× faster |
| all | 3 elements | 1,049.9 | 88.2 | 11.90× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,625.0 | 1,208.3 | 12.10× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,491.7 | 120.8 | 12.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,729.5 | 458.0 | 12.51× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,558.3 | 204.2 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,792.0 | 458.0 | 12.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.5 | 458.0 | 12.74× faster |
| Output reuse: var | 8 × 3, float64 | 5,068.8 | 393.8 | 12.87× faster |
| unique: return counts | 8 elements | 4,491.7 | 345.9 | 12.99× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,691.7 | 2,320.9 | 13.22× faster |
| roll | 3 elements | 3,262.7 | 245.8 | 13.27× faster |
| determinant | 3 × 3 | 1,488.1 | 110.9 | 13.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,379.2 | 400.0 | 13.45× faster |
| linalg.det | 3 × 3 | 1,497.8 | 110.6 | 13.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,208.0 | 458.0 | 13.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,208.5 | 458.0 | 13.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,729.0 | 417.0 | 13.74× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,689.6 | 558.3 | 13.77× faster |
| argwhere | 3 elements | 1,261.7 | 91.5 | 13.79× faster |
| tile | 3 elements | 1,576.5 | 114.2 | 13.80× faster |
| normalize | 3 elements | 1,062.8 | 76.8 | 13.84× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,214.6 | 2,254.2 | 13.85× faster |
| linspace | 3 elements | 2,261.5 | 163.0 | 13.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,229.0 | 375.0 | 13.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,146.0 | 437.5 | 14.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,872.9 | 133.3 | 14.05× faster |
| 3D vector normalization | pre-existing rows | 1,098.3 | 76.8 | 14.30× faster |
| Arguments: unique equal nan | 8 elements | 4,445.8 | 308.4 | 14.42× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,781.3 | 2,325.0 | 14.53× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,084.0 | 417.0 | 14.59× faster |
| 2D vector normalization | pre-existing rows | 1,099.7 | 75.1 | 14.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,331.2 | 158.3 | 14.73× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,000.0 | 2,300.0 | 14.78× faster |
| Arguments: unique options | 8 elements | 7,612.5 | 512.5 | 14.85× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.5 | 334.0 | 14.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 375.0 | 15.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,791.5 | 375.0 | 15.44× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,166.0 | 333.0 | 15.51× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.7 | 820.8 | 15.55× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,843.8 | 433.4 | 15.79× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,218.8 | 329.2 | 15.85× faster |
| nanmax | 3 elements, finite/NaN | 1,486.7 | 93.1 | 15.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,333.5 | 333.0 | 16.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,660.4 | 1,708.3 | 16.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,416.5 | 333.0 | 16.27× faster |
| nanmin | 3 elements, finite/NaN | 1,512.1 | 92.7 | 16.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,286.7 | 1,667.9 | 16.36× faster |
| Arguments: var correction | 8 × 3, float64 | 5,187.5 | 314.6 | 16.49× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,243.8 | 1,712.5 | 16.49× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,954.2 | 1,687.5 | 16.57× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.5 | 334.0 | 16.78× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,533.3 | 1,683.4 | 16.95× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,529.2 | 325.0 | 17.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,127.1 | 300.0 | 17.09× faster |
| random.seed | seed value | 1,483.8 | 86.5 | 17.15× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,770.5 | 334.0 | 17.28× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,579.2 | 1,450.0 | 17.64× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,445.8 | 304.2 | 17.90× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,739.6 | 1,437.5 | 17.91× faster |
| Arguments: std correction | 8 × 3, float64 | 5,466.6 | 304.2 | 17.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,789.6 | 1,418.8 | 18.88× faster |
| Array protocol: contains | 3 int64 elements | 958.3 | 50.5 | 18.98× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,812.5 | 1,412.5 | 18.98× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,170.8 | 691.7 | 19.04× faster |
| unique | 3 elements | 3,959.0 | 190.9 | 20.74× faster |
| std | 3 elements | 4,601.5 | 175.0 | 26.29× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,010.4 | 587.5 | 27.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,175.8 | 1,298.8 | 28.62× faster |
| unique: axis=0, return index | 8 × 2 | 13,095.8 | 437.5 | 29.93× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,185.4 | 595.9 | 30.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,125.0 | 5,418.7 | 31.76× faster |
| unique: axis=0, return counts | 512 × 2 | 126,012.5 | 3,941.7 | 31.97× faster |
| unique: axis=0, return counts | 8 × 2 | 14,829.2 | 441.7 | 33.57× faster |
| isclose | 3 elements | 7,301.3 | 210.8 | 34.64× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 142,041.6 | 3,991.7 | 35.58× faster |
| unique: axis=0, return index | 512 × 2 | 134,489.6 | 3,416.7 | 39.36× faster |
| allclose | 3 elements | 8,163.5 | 120.6 | 67.69× faster |
| cross | 3 elements | 9,578.2 | 81.3 | 117.81× faster |
| 3D vector cross product | pre-existing rows | 9,642.6 | 81.3 | 118.61× faster |
| Array protocol: repr | 3 int64 elements | 9,973.1 | 81.8 | 121.92× faster |
| coplanar | 4 points | 11,558.5 | 48.1 | 240.30× faster |
| coplanar | 1,024 points | 682,280.0 | 1,067.3 | 639.26× faster |

**Inputs:** `rows` uses pre-existing vectors. `existing` uses a pre-existing
array row with a tuple; `indexed` includes retrieving that row during the
operation. Tuple left/right identifies its operand position.

Small-array cases use three elements; larger cases use 1,024 elements
(or the listed matrix or point dimensions). The 2D NumPy cross product
uses its scalar formula. NumPy distance, squared distance, squared length,
and normalization use equivalent expressions, not built-in functions.
Supplemental cases use medians of five 200-call timeit batches;
shape cases reorder or remove axes; sorts use non-monotonic input.
2D layout, reduction, masked-output, reflected-operator, assignment,
and CAD-style cases use 20 single-call benchmark rounds. The 2D
finite-domain sqrt cases instead use 20 rounds of 1,000 calls. Assignment
New option cases use 20 rounds of 10 calls, with inputs and output buffers
prepared outside timing; labels identify the options being exercised.
Protocol pickle rows time dumps; unpickle rows time loads of a prepared payload.
Argument cases use sizes 8 and 512 and 20 rounds of 10 calls; fixture
preparation is outside timing. fromiter includes a fresh iterator per call.
destination copies are prepared outside timing; some operations include
view creation. Short operations can be sensitive to timer resolution.
The added integer operator and function cases are marked `int64`; the original
`add`, `subtract`, and `multiply` cases use float64 inputs. Existing
bitwise, shift, `operator.floordiv`, and `operator.divmod` cases use int64.
`fromiter` includes iterator creation. Random streams differ between libraries.
`tolistoftuples` compares with `struct.iter_unpack` directly on NumPy's
contiguous buffer, using three float64 or int64 values per row.
`nvarray` construction is compared with NumPy `zeros`. The tested `empty` arrays
are uninitialized in both libraries. The NumPy coplanarity expression
and nvarray use an absolute tolerance of `1e-12`.
Tests use ordinary nonzero inputs; edge-case behavior can differ. Timings
include benchmark invocation overhead and vary between runs.

# nvarray full benchmark (arm64, darwin)

**2026-12-16 07:00 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1987/1997**
Median nvarray vs NumPy: **3.30× faster** · Average nvarray vs NumPy: **4.96× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,765.0 | 2,799.8 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.3 | 58.8 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,966.7 | 3,983.3 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 38.0 | 38.1 | 1.00× slower |
| asarray **NumPy wins** | 3 elements | 58.7 | 58.8 | 1.00× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.1 | 304.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.8 | 58.8 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,025.0 | 9,925.0 | 1.01× faster |
| Array method: reshape | 1,024 elements | 141.6 | 140.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 209.2 | 204.7 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,108.3 | 11,837.5 | 1.02× faster |
| Array protocol: reversed | 3 int64 elements | 205.9 | 192.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 100.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,777.1 | 10,643.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,362.5 | 46,590.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,681.0 | 51,332.9 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,957.9 | 58,240.8 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,731.7 | 38,292.7 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,263.5 | 1,077.3 | 1.17× faster |
| Array method: transpose | 1,024 elements | 155.6 | 132.1 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Array method: reshape | 3 elements | 141.5 | 118.9 | 1.19× faster |
| Array method: transpose | 3 elements | 157.3 | 131.2 | 1.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,341.7 | 5,133.3 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.4 | 136.9 | 1.24× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,316.7 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,804.2 | 5,279.1 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.3 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,125.0 | 17,000.0 | 1.30× faster |
| Array method: ravel | 3 elements | 96.5 | 74.0 | 1.30× faster |
| arcsinh | 1,024 elements | 7,285.6 | 5,583.5 | 1.30× faster |
| Array method: ravel | 1,024 elements | 96.6 | 74.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.5 | 575.0 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.5 | 16,812.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 240.4 | 179.1 | 1.34× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 958.0 | 709.0 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,385.4 | 11,291.7 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,404.2 | 11,287.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,483.1 | 1,080.5 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,658.4 | 11,362.5 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 459.0 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,417.0 | 5,333.0 | 1.39× faster |
| float64 | scalar 3 | 86.9 | 61.5 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 500.0 | 1.42× faster |
| float64 | scalar 1,024 | 86.7 | 61.2 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 375.0 | 1.45× faster |
| Output reuse: log | 8 × 3, float64 | 314.6 | 216.7 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,395.5 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 318.7 | 216.6 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,014.1 | 1,364.2 | 1.48× faster |
| nvarray | 1,024 elements | 240.5 | 162.3 | 1.48× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,666.0 | 5,167.0 | 1.48× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,541.5 | 5,042.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,334.0 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,166.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 220.8 | 1.51× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 3,125.0 | 1.52× faster |
| sqrt | 1,024 elements | 600.4 | 394.0 | 1.52× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 354.5 | 1.53× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,833.0 | 3,166.0 | 1.53× faster |
| iterable | 3 elements | 91.7 | 59.2 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,167.0 | 750.0 | 1.56× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,604.5 | 6,167.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 318.8 | 204.2 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 222.9 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,379.2 | 875.0 | 1.58× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| iterable | 1,024 elements | 93.1 | 59.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,104.5 | 1,333.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,791.5 | 1,125.0 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.0 | 4,875.0 | 1.60× faster |
| Output reuse: sinh | 8 × 3, float64 | 333.3 | 208.4 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,768.8 | 2,354.1 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,937.5 | 1.60× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 1,292.0 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.0 | 1.62× faster |
| isnan | 1,024 elements | 387.3 | 239.0 | 1.62× faster |
| maximum | 1,024 elements | 503.6 | 310.4 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,083.5 | 666.0 | 1.63× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 542.0 | 333.0 | 1.63× faster |
| log | 1,024 elements | 3,260.6 | 2,000.4 | 1.63× faster |
| empty | 1,024 elements | 150.2 | 92.0 | 1.63× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,197.9 | 733.4 | 1.63× faster |
| isinf | 1,024 elements | 388.1 | 237.1 | 1.64× faster |
| sqrt out | 512 elements | 425.0 | 258.3 | 1.65× faster |
| var | 1,024 elements | 5,236.9 | 3,177.1 | 1.65× faster |
| minimum | 1,024 elements | 504.0 | 305.3 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 2,875.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,841.7 | 1.67× faster |
| zeros | 3 elements | 128.1 | 76.6 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,812.5 | 2,875.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 346.7 | 205.9 | 1.68× faster |
| nvarray | 3 elements | 128.3 | 76.1 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,895.0 | 1,122.6 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.3 | 1.69× faster |
| array | 3 elements | 228.9 | 135.3 | 1.69× faster |
| var | 3 elements | 4,415.2 | 2,605.8 | 1.69× faster |
| Output reuse: invert | 512 × 3, int64 | 433.4 | 254.2 | 1.70× faster |
| Output reuse: abs | 512 × 3, float64 | 447.9 | 262.5 | 1.71× faster |
| empty | 3 elements | 124.1 | 72.7 | 1.71× faster |
| log2 | 1,024 elements | 3,315.4 | 1,936.0 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.0 | 1.72× faster |
| ndim | 1,024 elements | 120.4 | 70.0 | 1.72× faster |
| Array method: copy | 1,024 elements | 342.7 | 199.1 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 258.4 | 1.73× faster |
| frombuffer.writable | 3 elements | 141.3 | 81.7 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,166.5 | 5,291.5 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 141.5 | 81.5 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 433.3 | 245.9 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,667.0 | 2,645.5 | 1.76× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 250.0 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,197.9 | 2,941.7 | 1.77× faster |
| trunc | 3 elements | 238.3 | 134.6 | 1.77× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 666.0 | 375.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,709.0 | 2,645.5 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 152.1 | 1.78× faster |
| logical not | 1,024 elements | 646.6 | 361.4 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,792.0 | 1.79× faster |
| cos | 1,024 elements | 2,854.1 | 1,592.2 | 1.79× faster |
| log10 | 1,024 elements | 3,587.3 | 2,000.4 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,166.0 | 5,667.0 | 1.79× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.6 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,090.0 | 1,711.5 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 325.0 | 1.81× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,087.5 | 5,575.0 | 1.81× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 241.6 | 1.81× faster |
| add | 1,024 elements | 463.8 | 255.6 | 1.81× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,166.0 | 1.81× faster |
| concatenate | 1,024 elements | 694.6 | 379.8 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 150.0 | 1.83× faster |
| Output reuse: divide | 512 × 3, float64 | 687.5 | 375.0 | 1.83× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 1,250.0 | 1.83× faster |
| multiply | 1,024 elements | 462.1 | 251.7 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| sin | 1,024 elements | 2,776.0 | 1,511.4 | 1.84× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.3 | 154.2 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,125.0 | 1.84× faster |
| subtract | 1,024 elements | 461.9 | 251.1 | 1.84× faster |
| integer subtract | 1,024 elements, int64 | 455.7 | 247.6 | 1.84× faster |
| fmax | 1,024 elements | 506.2 | 274.8 | 1.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,312.5 | 1,250.0 | 1.85× faster |
| isfinite | 1,024 elements | 384.0 | 207.3 | 1.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,167.0 | 1,167.0 | 1.86× faster |
| fmin | 1,024 elements | 507.1 | 272.5 | 1.86× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 750.0 | 402.0 | 1.87× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,583.0 | 1.87× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,354.5 | 5,542.0 | 1.87× faster |
| Array method: flatten | 3 elements | 184.5 | 98.2 | 1.88× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 604.1 | 320.9 | 1.88× faster |
| Array method: copy | 3 elements | 178.3 | 94.7 | 1.88× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,167.0 | 1.89× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 505.6 | 266.5 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| square | 1,024 elements | 411.9 | 216.0 | 1.91× faster |
| right shift | 1,024 elements | 498.1 | 260.6 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 829.2 | 433.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 958.0 | 500.0 | 1.92× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 958.0 | 500.0 | 1.92× faster |
| remainder | 3 elements | 277.9 | 144.9 | 1.92× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 831.2 | 433.3 | 1.92× faster |
| Output reuse: fmax | 512 × 3, float64 | 829.2 | 431.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,527.1 | 2,354.1 | 1.92× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 833.3 | 433.3 | 1.92× faster |
| fmin.different | 1,024 elements | 481.0 | 250.0 | 1.92× faster |
| mod | 3 elements | 277.7 | 144.1 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,666.0 | 2,416.0 | 1.93× faster |
| fromiter | 3 elements | 346.9 | 179.6 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,979.5 | 1.93× faster |
| Arguments: bincount weights | 8 elements | 362.5 | 187.5 | 1.93× faster |
| true divide | 1,024 elements | 492.6 | 254.3 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,511.2 | 1,805.6 | 1.94× faster |
| operator.left shift | 1,024 elements | 478.4 | 246.0 | 1.94× faster |
| integer operator.subtract | 1,024 elements, int64 | 469.0 | 241.1 | 1.95× faster |
| rint | 1,024 elements | 401.9 | 206.5 | 1.95× faster |
| divide | 1,024 elements | 493.8 | 253.7 | 1.95× faster |
| left shift | 1,024 elements | 465.9 | 239.3 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,625.0 | 2,375.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 849.5 | 435.9 | 1.95× faster |
| trunc | 1,024 elements | 411.7 | 211.2 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,702.1 | 2,410.4 | 1.95× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 579.2 | 295.9 | 1.96× faster |
| size | 3 elements | 145.0 | 74.0 | 1.96× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 529.2 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| bitwise or | 1,024 elements | 455.6 | 232.1 | 1.96× faster |
| bitwise and | 1,024 elements | 455.8 | 232.1 | 1.96× faster |
| bitwise xor | 1,024 elements | 455.7 | 231.8 | 1.97× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| size | 1,024 elements | 146.0 | 74.0 | 1.97× faster |
| expm1 | 1,024 elements | 3,246.3 | 1,644.4 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,875.0 | 6,000.0 | 1.98× faster |
| integer multiply | 1,024 elements, int64 | 734.3 | 370.8 | 1.98× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,125.0 | 1.98× faster |
| bincount | 3 elements | 236.3 | 119.2 | 1.98× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,750.0 | 6,416.5 | 1.99× faster |
| arccos | 1,024 elements | 4,178.9 | 2,098.6 | 1.99× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 209.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 417.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 666.0 | 333.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 417.0 | 208.5 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,112.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 417.0 | 208.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 456.3 | 227.0 | 2.01× faster |
| arcsinh | 3 elements | 252.1 | 125.4 | 2.01× faster |
| empty like | 3 elements | 179.8 | 89.2 | 2.02× faster |
| Arguments: empty like shape | 512 × 3, float64 | 312.5 | 154.2 | 2.03× faster |
| fmax | 3 elements | 269.2 | 132.7 | 2.03× faster |
| fabs | 3 elements | 236.5 | 116.0 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.6 | 204.1 | 2.04× faster |
| fmin | 3 elements | 267.5 | 131.0 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 579.2 | 283.3 | 2.04× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,584.0 | 1,750.0 | 2.05× faster |
| integer operator.multiply | 1,024 elements, int64 | 747.8 | 365.1 | 2.05× faster |
| signbit | 1,024 elements | 355.6 | 173.5 | 2.05× faster |
| operator.xor | 1,024 elements | 469.3 | 228.7 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 470.8 | 229.2 | 2.05× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 395.5 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 308.3 | 150.0 | 2.06× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.3 | 150.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,625.0 | 790.4 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,622.5 | 789.0 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 343.8 | 166.7 | 2.06× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.2 | 195.9 | 2.06× faster |
| reshape | 1,024 elements | 405.6 | 196.5 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,375.0 | 6,479.0 | 2.06× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 472.2 | 228.6 | 2.07× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 912.5 | 441.6 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,843.8 | 2,825.0 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,250.0 | 5,917.0 | 2.07× faster |
| sin out | 512 elements | 1,773.0 | 854.2 | 2.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 2,641.7 | 2.08× faster |
| abs | 1,024 elements | 412.2 | 198.4 | 2.08× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 554.2 | 266.7 | 2.08× faster |
| arctan | 1,024 elements | 3,996.9 | 1,921.9 | 2.08× faster |
| power | 1,024 elements | 7,687.5 | 3,693.5 | 2.08× faster |
| arcsin | 3 elements | 242.1 | 116.3 | 2.08× faster |
| pow | 1,024 elements | 7,690.5 | 3,694.1 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,084.0 | 1,000.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.5 | 459.0 | 2.09× faster |
| frombuffer | 1,024 elements | 160.6 | 76.9 | 2.09× faster |
| sqrt out | 8 elements | 243.8 | 116.7 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| frombuffer | 3 elements | 160.6 | 76.7 | 2.09× faster |
| integer less | 1,024 elements, int64 | 439.9 | 209.8 | 2.10× faster |
| absolute | 1,024 elements | 419.4 | 200.0 | 2.10× faster |
| divmod | 1,024 elements | 5,264.6 | 2,510.3 | 2.10× faster |
| integer less equal | 1,024 elements, int64 | 439.8 | 209.7 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| Output reuse: floor divide | 8 × 3, float64 | 533.4 | 254.2 | 2.10× faster |
| arctan2 | 1,024 elements | 6,834.2 | 3,255.7 | 2.10× faster |
| negative | 1,024 elements | 414.5 | 197.4 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.5 | 2.10× faster |
| integer equal | 1,024 elements, int64 | 440.3 | 209.4 | 2.10× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 416.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 791.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,083.0 | 2.12× faster |
| floor divide | 3 elements | 272.7 | 128.6 | 2.12× faster |
| integer greater | 1,024 elements, int64 | 443.8 | 209.2 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,187.5 | 1,973.0 | 2.12× faster |
| copy | 1,024 elements | 459.8 | 216.5 | 2.12× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 333.0 | 2.13× faster |
| where(condition): 2d | 512 × 2 | 4,447.9 | 2,091.6 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 979.5 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,891.6 | 7,929.1 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 2,926.8 | 1,373.3 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 1,250.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,250.0 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 416.1 | 194.9 | 2.13× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 383.3 | 179.2 | 2.14× faster |
| integer not equal | 1,024 elements, int64 | 449.6 | 209.8 | 2.14× faster |
| integer abs | 1,024 elements, int64 | 411.8 | 192.1 | 2.14× faster |
| integer maximum | 1,024 elements, int64 | 515.1 | 240.1 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 514.5 | 239.6 | 2.15× faster |
| integer negative | 1,024 elements, int64 | 416.1 | 193.7 | 2.15× faster |
| log1p | 3 elements | 241.9 | 112.5 | 2.15× faster |
| arange | 1,024 elements | 431.8 | 200.8 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,375.0 | 2.15× faster |
| deg2rad | 3 elements | 234.6 | 109.0 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 472.1 | 218.8 | 2.16× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,820.8 | 843.8 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 270.5 | 2.16× faster |
| integer add | 1,024 elements, int64 | 458.4 | 212.3 | 2.16× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 154.2 | 2.16× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 154.2 | 2.16× faster |
| integer operator.less | 1,024 elements, int64 | 454.7 | 210.2 | 2.16× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 270.5 | 125.0 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 454.7 | 210.1 | 2.16× faster |
| square | 3 elements | 238.1 | 110.0 | 2.16× faster |
| sinh | 3 elements | 242.3 | 111.9 | 2.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,270.5 | 2.17× faster |
| logical xor | 3 elements | 265.3 | 122.4 | 2.17× faster |
| integer operator.equal | 1,024 elements, int64 | 455.4 | 210.1 | 2.17× faster |
| Output reuse: remainder | 8 × 3, float64 | 533.3 | 245.8 | 2.17× faster |
| floor | 1,024 elements | 407.9 | 187.8 | 2.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,041.5 | 479.5 | 2.17× faster |
| integer absolute | 1,024 elements, int64 | 418.0 | 192.3 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 118.8 | 2.17× faster |
| radians | 3 elements | 234.4 | 107.7 | 2.18× faster |
| Array method: astype | 3 elements | 220.1 | 101.1 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 608.4 | 279.2 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.4 | 3,054.2 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 754.1 | 345.9 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 459.3 | 210.1 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,333.0 | 2.19× faster |
| true divide | 3 elements | 260.1 | 118.8 | 2.19× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 729.5 | 333.0 | 2.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 239.4 | 109.2 | 2.19× faster |
| integer operator.greater | 1,024 elements, int64 | 460.9 | 210.1 | 2.19× faster |
| integer greater equal | 1,024 elements, int64 | 459.3 | 209.3 | 2.19× faster |
| divide | 3 elements | 260.8 | 118.8 | 2.20× faster |
| bitwise invert | 1,024 elements | 412.0 | 187.5 | 2.20× faster |
| invert | 1,024 elements | 412.7 | 187.4 | 2.20× faster |
| bitwise not | 1,024 elements | 412.5 | 187.2 | 2.20× faster |
| logical or | 3 elements | 268.7 | 121.9 | 2.20× faster |
| ceil | 1,024 elements | 408.3 | 185.2 | 2.20× faster |
| integer add | 3 elements, int64 | 263.0 | 119.2 | 2.21× faster |
| rint | 3 elements | 231.9 | 105.0 | 2.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 792.0 | 2.21× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.4 | 954.2 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.3 | 275.0 | 2.21× faster |
| Output reuse: multiply | 512 × 3, float64 | 608.3 | 275.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,958.0 | 4,500.0 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 465.4 | 210.3 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,917.0 | 4,479.5 | 2.21× faster |
| log1p | 1,024 elements | 4,598.1 | 2,076.9 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 422.3 | 190.5 | 2.22× faster |
| copysign | 3 elements | 258.5 | 116.5 | 2.22× faster |
| arctan | 3 elements | 241.2 | 108.7 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 375.0 | 2.22× faster |
| where(condition): 2d | 8 × 2 | 445.8 | 200.0 | 2.23× faster |
| integer operator.positive | 1,024 elements, int64 | 425.1 | 190.5 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,625.0 | 4,312.5 | 2.23× faster |
| expm1 | 3 elements | 240.4 | 107.7 | 2.23× faster |
| log10 | 3 elements | 240.0 | 107.5 | 2.23× faster |
| random.rand | 1,024 elements | 3,763.3 | 1,684.6 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,604.5 | 4,291.5 | 2.24× faster |
| tan | 1,024 elements | 3,565.7 | 1,592.5 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 284.6 | 127.1 | 2.24× faster |
| concatenate | 3 elements | 395.8 | 176.7 | 2.24× faster |
| log | 3 elements | 239.2 | 106.7 | 2.24× faster |
| where(condition): 1d | 8 elements | 266.7 | 118.8 | 2.24× faster |
| log2 | 3 elements | 239.6 | 106.7 | 2.25× faster |
| exp | 3 elements | 238.1 | 106.0 | 2.25× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 370.8 | 2.25× faster |
| squeeze | 1 × 16 × 64 | 202.3 | 90.0 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,004.2 | 445.9 | 2.25× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 366.7 | 162.5 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 1,292.0 | 2.26× faster |
| fmin.different | 3 elements | 244.6 | 108.3 | 2.26× faster |
| Array method: all | 1,024 elements | 1,064.5 | 471.0 | 2.26× faster |
| Arguments: reshape copy | 512 × 3, float64 | 922.9 | 408.3 | 2.26× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| integer operator.negative | 1,024 elements, int64 | 426.9 | 188.1 | 2.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,042.0 | 458.0 | 2.28× faster |
| logical and | 1,024 elements | 1,068.7 | 468.7 | 2.28× faster |
| shape | 1,024 elements | 135.8 | 59.4 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,958.5 | 5,229.0 | 2.29× faster |
| atleast 1d | 3 elements | 158.3 | 69.2 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 291.5 | 2.29× faster |
| Output reuse: var | 512 × 3, float64 | 13,122.9 | 5,729.1 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 114.6 | 2.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,959.0 | 1,291.0 | 2.29× faster |
| empty like | 1,024 elements | 208.3 | 90.6 | 2.30× faster |
| atleast 1d | 1,024 elements | 161.7 | 70.2 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,937.5 | 5,166.5 | 2.31× faster |
| integer multiply | 3 elements, int64 | 265.3 | 114.8 | 2.31× faster |
| Array method: max | 1,024 elements | 485.7 | 210.1 | 2.31× faster |
| integer subtract | 3 elements, int64 | 262.9 | 113.7 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 770.5 | 333.0 | 2.31× faster |
| operator.divmod | 1,024 elements | 2,256.3 | 974.6 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,750.0 | 5,937.5 | 2.32× faster |
| shape | 3 elements | 136.7 | 59.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 4,958.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,604.5 | 5,000.0 | 2.32× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 291.0 | 125.0 | 2.33× faster |
| Array method: min | 1,024 elements | 486.3 | 208.6 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,792.0 | 5,916.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 750.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| operator.divmod | 3 elements | 626.0 | 268.1 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 2,249.3 | 962.5 | 2.34× faster |
| integer operator.invert | 1,024 elements, int64 | 426.4 | 182.2 | 2.34× faster |
| degrees | 3 elements | 235.0 | 100.4 | 2.34× faster |
| integer floor divide | 1,024 elements, int64 | 1,616.1 | 688.0 | 2.35× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 354.5 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,520.5 | 5,750.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,479.5 | 5,729.5 | 2.35× faster |
| isnan | 3 elements | 239.8 | 101.9 | 2.35× faster |
| integer true divide | 1,024 elements, int64 | 1,617.5 | 686.5 | 2.36× faster |
| signbit | 3 elements | 232.1 | 98.5 | 2.36× faster |
| integer divide | 1,024 elements, int64 | 1,617.3 | 686.3 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 687.5 | 291.5 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 600.0 | 254.1 | 2.36× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| vstack | 1,024 elements | 1,504.6 | 636.3 | 2.36× faster |
| rad2deg | 3 elements | 235.8 | 99.6 | 2.37× faster |
| operator.floordiv | 1,024 elements | 1,618.3 | 682.7 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,792.0 | 2.37× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 537.5 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,302.1 | 5,604.2 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,243.8 | 5,579.2 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.5 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,625.0 | 1,104.5 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| reshape | 3 elements | 414.2 | 174.0 | 2.38× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 875.0 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,997.1 | 9,230.0 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,916.5 | 5,000.0 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.7 | 583.3 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,645.8 | 5,716.7 | 2.39× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,129.2 | 5,500.0 | 2.39× faster |
| copy | 3 elements | 281.7 | 117.9 | 2.39× faster |
| isinf | 3 elements | 240.0 | 100.2 | 2.40× faster |
| isfinite | 3 elements | 241.0 | 100.6 | 2.40× faster |
| arctan2 | 3 elements | 273.2 | 114.0 | 2.40× faster |
| integer divmod | 3 elements, int64 | 615.7 | 256.9 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,630.0 | 678.7 | 2.40× faster |
| integer power | 3 elements, int64 | 263.1 | 109.5 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,041.6 | 433.3 | 2.40× faster |
| integer pow | 3 elements, int64 | 263.8 | 109.4 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,479.0 | 4,750.0 | 2.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 604.5 | 250.0 | 2.42× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,250.0 | 1,750.0 | 2.43× faster |
| copysign | 1,024 elements | 702.3 | 289.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,562.5 | 4,750.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 333.5 | 2.44× faster |
| right shift | 3 elements | 260.7 | 107.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,187.5 | 3,770.5 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,896.0 | 4,875.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,166.5 | 3,750.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| integer maximum | 3 elements, int64 | 262.3 | 107.2 | 2.45× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 187.5 | 2.45× faster |
| integer operator.add | 3 elements, int64 | 278.8 | 113.6 | 2.45× faster |
| Output reuse: trunc | 8 × 3, float64 | 256.3 | 104.2 | 2.46× faster |
| normalize | 1,024 elements | 1,487.0 | 604.3 | 2.46× faster |
| transpose | 16 × 64 | 238.5 | 96.9 | 2.46× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 108.3 | 2.46× faster |
| transpose | 1 × 3 | 239.2 | 97.1 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,258.3 | 916.6 | 2.46× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,833.0 | 3,583.0 | 2.47× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 270.5 | 2.47× faster |
| unravel index | 3 elements | 467.1 | 189.2 | 2.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,766.7 | 5,575.0 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,720.9 | 5,554.1 | 2.47× faster |
| left shift | 3 elements | 263.4 | 106.3 | 2.48× faster |
| Output reuse: floor | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,750.0 | 5,542.0 | 2.48× faster |
| 3D vector component-wise division | pre-existing rows | 272.2 | 109.6 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| integer minimum | 3 elements, int64 | 264.0 | 106.2 | 2.49× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,683.4 | 5,504.2 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,812.0 | 3,542.0 | 2.49× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 334.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,292.0 | 2.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 417.0 | 167.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 334.0 | 2.50× faster |
| 2D vector component-wise division | pre-existing rows | 270.7 | 108.4 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 260.4 | 104.2 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.5 | 833.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.5 | 333.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 333.0 | 2.50× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,396.0 | 5,333.5 | 2.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,042.0 | 812.5 | 2.51× faster |
| count nonzero | 3 elements | 167.3 | 66.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,750.0 | 5,458.5 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 958.0 | 2.52× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 354.5 | 2.53× faster |
| hypot | 3 elements | 263.2 | 104.1 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,395.5 | 5,291.0 | 2.53× faster |
| column stack | 1,024 elements | 1,891.5 | 746.7 | 2.53× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 312.5 | 2.53× faster |
| Arguments: interp period | 512 elements | 9,629.2 | 3,795.8 | 2.54× faster |
| sin | 3 elements | 241.4 | 95.1 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| arccos | 3 elements | 241.6 | 95.1 | 2.54× faster |
| round.decimals | 1,024 elements | 1,998.5 | 785.2 | 2.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 687.5 | 2.55× faster |
| around.decimals | 1,024 elements | 1,984.2 | 779.2 | 2.55× faster |
| logical not | 3 elements | 242.0 | 95.0 | 2.55× faster |
| nonzero | 3 elements | 337.7 | 132.5 | 2.55× faster |
| cos | 3 elements | 240.4 | 94.3 | 2.55× faster |
| integer operator.subtract | 3 elements, int64 | 275.6 | 108.1 | 2.55× faster |
| logical and | 3 elements | 268.5 | 105.3 | 2.55× faster |
| integer floor divide | 3 elements, int64 | 264.4 | 103.5 | 2.55× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 854.5 | 334.0 | 2.56× faster |
| maximum | 3 elements | 267.2 | 104.3 | 2.56× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,000.0 | 2,334.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| tan | 3 elements | 242.1 | 94.1 | 2.57× faster |
| Output reuse: clip | 512 × 3, float64 | 2,245.8 | 872.9 | 2.57× faster |
| integer operator.multiply | 3 elements, int64 | 280.8 | 109.1 | 2.57× faster |
| squared distance | 1,024 elements | 988.7 | 384.0 | 2.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| integer operator.power | 3 elements, int64 | 273.6 | 106.0 | 2.58× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 422.9 | 2.58× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,791.5 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| Output reuse: invert | 8 × 3, int64 | 258.3 | 100.0 | 2.58× faster |
| atleast 2d | 3 elements | 312.1 | 120.8 | 2.58× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,475.0 | 570.8 | 2.58× faster |
| unique: return counts | 512 elements | 7,689.6 | 2,975.0 | 2.58× faster |
| minimum | 3 elements | 268.4 | 103.7 | 2.59× faster |
| integer remainder | 3 elements, int64 | 264.2 | 101.9 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Arguments: reshape copy | 8 × 3, float64 | 691.7 | 266.6 | 2.59× faster |
| integer mod | 3 elements, int64 | 263.9 | 101.7 | 2.59× faster |
| isscalar | 3 elements | 467.9 | 180.2 | 2.60× faster |
| positive | 3 elements | 239.6 | 92.2 | 2.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.5 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| atleast 2d | 1,024 elements | 315.0 | 121.0 | 2.60× faster |
| Output reuse: right shift | 512 × 3, int64 | 662.5 | 254.2 | 2.61× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 662.5 | 254.1 | 2.61× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 95.8 | 2.61× faster |
| bitwise xor | 3 elements | 261.3 | 100.1 | 2.61× faster |
| bitwise or | 3 elements | 261.2 | 99.9 | 2.61× faster |
| sign | 1,024 elements | 984.2 | 376.1 | 2.62× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.0 | 875.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,583.0 | 4,416.5 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| bitwise and | 3 elements | 262.4 | 100.0 | 2.62× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 5,125.0 | 2.63× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 875.0 | 333.0 | 2.63× faster |
| result type | 3 elements | 134.4 | 51.1 | 2.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,583.0 | 4,395.5 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 917.0 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| sign | 3 elements | 243.3 | 92.2 | 2.64× faster |
| result type | 1,024 elements | 134.9 | 51.1 | 2.64× faster |
| integer positive | 3 elements, int64 | 243.0 | 92.0 | 2.64× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 660.5 | 250.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,750.0 | 1,792.0 | 2.65× faster |
| operator.right shift | 3 elements | 272.3 | 102.5 | 2.66× faster |
| isscalar | 1,024 elements | 470.0 | 176.7 | 2.66× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.1 | 227.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,604.0 | 4,354.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,666.5 | 625.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,667.0 | 4,000.0 | 2.67× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 366.7 | 137.5 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,229.5 | 3,833.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,687.5 | 4,000.0 | 2.67× faster |
| Output reuse: mean | 512 × 3, float64 | 5,283.4 | 1,977.1 | 2.67× faster |
| unravel index | 1,024 elements | 1,892.7 | 707.9 | 2.67× faster |
| Output reuse: fmax | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 668.8 | 250.0 | 2.68× faster |
| integer abs | 3 elements, int64 | 238.1 | 89.0 | 2.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,541.5 | 4,312.5 | 2.68× faster |
| linalg.norm | 1,024 elements | 830.1 | 310.1 | 2.68× faster |
| arcsin | 1,024 elements | 4,535.6 | 1,692.3 | 2.68× faster |
| searchsorted | 1,024 elements | 8,136.7 | 3,033.3 | 2.68× faster |
| integer negative | 3 elements, int64 | 241.2 | 89.9 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 792.0 | 2.68× faster |
| invert | 3 elements | 240.2 | 89.3 | 2.69× faster |
| operator.left shift | 3 elements | 274.0 | 101.8 | 2.69× faster |
| bitwise invert | 3 elements | 240.9 | 89.3 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 834.0 | 2.70× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 416.6 | 154.2 | 2.70× faster |
| integer absolute | 3 elements, int64 | 238.7 | 88.1 | 2.71× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 666.6 | 245.9 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,291.5 | 3,792.0 | 2.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,834.0 | 4,354.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,895.5 | 4,375.0 | 2.72× faster |
| bitwise not | 3 elements | 243.1 | 89.4 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| integer not equal | 3 elements, int64 | 263.9 | 96.9 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,823.4 | 669.3 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,479.1 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 264.3 | 96.9 | 2.73× faster |
| operator.floordiv | 3 elements | 274.4 | 100.6 | 2.73× faster |
| integer mod | 1,024 elements, int64 | 1,845.7 | 675.8 | 2.73× faster |
| integer remainder | 1,024 elements, int64 | 1,845.5 | 675.1 | 2.73× faster |
| integer less equal | 3 elements, int64 | 265.4 | 97.0 | 2.74× faster |
| integer less | 3 elements, int64 | 266.0 | 97.2 | 2.74× faster |
| flip | 3 elements | 270.2 | 98.7 | 2.74× faster |
| integer power | 1,024 elements, int64 | 1,823.1 | 665.9 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,834.5 | 668.9 | 2.74× faster |
| flip | 1,024 elements | 270.2 | 98.3 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| Output reuse: fmin | 8 × 3, float64 | 412.5 | 150.0 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,856.2 | 674.5 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,291.0 | 3,375.0 | 2.75× faster |
| integer equal | 3 elements, int64 | 266.4 | 96.7 | 2.75× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,187.5 | 3,333.0 | 2.76× faster |
| arange | 3 elements | 264.2 | 95.8 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,187.5 | 792.0 | 2.76× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,292.0 | 2.77× faster |
| integer greater | 3 elements, int64 | 266.3 | 96.2 | 2.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,041.0 | 375.0 | 2.78× faster |
| Output reuse: minimum | 512 × 3, float64 | 983.3 | 354.2 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,917.0 | 4,292.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,792.0 | 3,166.5 | 2.78× faster |
| integer operator.remainder | 3 elements, int64 | 271.3 | 97.7 | 2.78× faster |
| less | 3 elements | 270.3 | 97.2 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 812.5 | 292.0 | 2.78× faster |
| sqrt | 3 elements | 233.8 | 84.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,667.0 | 958.0 | 2.78× faster |
| in-place power | 3 elements | 291.0 | 104.5 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,718.8 | 616.7 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| ix  | 1,024 elements | 1,292.1 | 463.2 | 2.79× faster |
| diagonal | 1 × 3 | 401.7 | 143.8 | 2.79× faster |
| less equal | 3 elements | 271.0 | 97.0 | 2.79× faster |
| equal | 3 elements | 270.3 | 96.7 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 612.5 | 2.80× faster |
| diag | 32 elements | 902.9 | 322.1 | 2.80× faster |
| not equal | 3 elements | 271.4 | 96.8 | 2.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,687.5 | 958.5 | 2.80× faster |
| Array method: sum | 1,024 elements | 589.5 | 210.0 | 2.81× faster |
| greater equal | 3 elements | 272.1 | 96.9 | 2.81× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,833.0 | 3,145.5 | 2.81× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 645.5 | 229.5 | 2.81× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.2 | 312.5 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 917.0 | 2.82× faster |
| power | 3 elements | 280.9 | 99.7 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| column stack | 3 elements | 1,099.8 | 390.0 | 2.82× faster |
| round.decimals | 3 elements | 1,432.9 | 508.1 | 2.82× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,487.4 | 527.1 | 2.82× faster |
| diagonal | 32 × 32 | 405.0 | 143.5 | 2.82× faster |
| greater | 3 elements | 271.7 | 96.2 | 2.82× faster |
| vstack | 3 elements | 1,169.0 | 413.7 | 2.83× faster |
| pow | 3 elements | 280.8 | 99.3 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,631.2 | 575.0 | 2.84× faster |
| Output reuse: copysign | 8 × 3, float64 | 408.3 | 143.8 | 2.84× faster |
| around.decimals | 3 elements | 1,442.1 | 506.7 | 2.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,229.5 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 292.0 | 2.86× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 292.0 | 2.86× faster |
| operator.xor | 3 elements | 275.8 | 96.5 | 2.86× faster |
| integer operator.greater equal | 3 elements, int64 | 280.4 | 98.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 833.0 | 291.0 | 2.86× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,562.5 | 545.8 | 2.86× faster |
| integer operator.equal | 3 elements, int64 | 278.9 | 97.4 | 2.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,625.0 | 916.0 | 2.87× faster |
| Array method: astype | 1,024 elements | 659.1 | 229.9 | 2.87× faster |
| floor divide | 1,024 elements | 5,144.4 | 1,794.0 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,709.0 | 1,291.5 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 281.3 | 97.9 | 2.87× faster |
| integer operator.less equal | 3 elements, int64 | 280.8 | 97.7 | 2.87× faster |
| abs | 3 elements | 240.6 | 83.7 | 2.87× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,583.0 | 3,333.0 | 2.88× faster |
| bool | scalar 3 | 163.1 | 56.7 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 280.3 | 97.4 | 2.88× faster |
| absolute | 3 elements | 240.4 | 83.5 | 2.88× faster |
| Output reuse: add | 8 × 3, float64 | 408.3 | 141.6 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 278.0 | 96.4 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,166.0 | 750.0 | 2.89× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 604.5 | 209.0 | 2.89× faster |
| negative | 3 elements | 240.2 | 83.0 | 2.89× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 358.3 | 2.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,208.5 | 2.90× faster |
| 2D vector absolute value | pre-existing rows | 244.2 | 84.3 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,417.0 | 833.0 | 2.90× faster |
| 2D vector unary plus | pre-existing rows | 251.5 | 86.6 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 243.8 | 83.9 | 2.91× faster |
| bool | scalar 1,024 | 164.2 | 56.5 | 2.91× faster |
| take | 1,024 elements | 2,895.2 | 996.2 | 2.91× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 229.5 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 282.5 | 97.2 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 280.3 | 96.4 | 2.91× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,937.5 | 3,417.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 3D vector unary plus | pre-existing rows | 252.2 | 86.6 | 2.91× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,008.3 | 345.9 | 2.92× faster |
| stack | 1,024 elements | 1,576.0 | 540.6 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.5 | 250.0 | 2.92× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 729.5 | 250.0 | 2.92× faster |
| ix  | 3 elements | 1,293.0 | 442.3 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,291.0 | 2.92× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 240.8 | 82.3 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 664.6 | 227.1 | 2.93× faster |
| integer operator.positive | 3 elements, int64 | 253.2 | 86.5 | 2.93× faster |
| squeeze | 1 × 3 | 193.3 | 66.0 | 2.93× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,416.6 | 483.4 | 2.93× faster |
| integer operator.negative | 3 elements, int64 | 251.4 | 85.7 | 2.93× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 916.0 | 2.93× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,166.7 | 737.5 | 2.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,116.6 | 2,762.5 | 2.94× faster |
| Output reuse: divide | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,454.2 | 1,172.9 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,187.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 791.5 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 945.9 | 320.8 | 2.95× faster |
| fliplr | 3 elements | 228.1 | 77.3 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,459.0 | 833.0 | 2.95× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| random.uniform | 1,024 elements | 5,080.4 | 1,720.0 | 2.95× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,417.0 | 4,542.0 | 2.95× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 916.0 | 2.96× faster |
| Output reuse: multiply | 8 × 3, float64 | 408.3 | 137.5 | 2.97× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,979.5 | 3,354.5 | 2.97× faster |
| integer operator.absolute | 3 elements, int64 | 251.0 | 84.3 | 2.98× faster |
| fliplr | 1,024 elements | 229.0 | 76.9 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,167.0 | 4,416.5 | 2.98× faster |
| matmul | 1,024 elements | 664.4 | 222.6 | 2.98× faster |
| Output reuse: subtract | 8 × 3, float64 | 410.4 | 137.5 | 2.98× faster |
| Arguments: index range | 8 × 3, float64 | 1,275.0 | 427.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,583.0 | 4,542.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,841.7 | 614.5 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 250.0 | 3.00× faster |
| dot | 1,024 elements | 509.3 | 169.6 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| ceil | 3 elements | 238.6 | 79.4 | 3.01× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 291.0 | 3.01× faster |
| floor | 3 elements | 239.0 | 79.4 | 3.01× faster |
| array | 1,024 elements | 20,040.4 | 6,654.8 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| determinant | 32 × 32 | 4,803.7 | 1,592.8 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,208.0 | 4,375.0 | 3.02× faster |
| linalg.det | 32 × 32 | 4,817.6 | 1,592.7 | 3.02× faster |
| integer operator.invert | 3 elements, int64 | 255.0 | 84.3 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,710.4 | 1,554.1 | 3.03× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 262.5 | 3.03× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,647.9 | 541.7 | 3.04× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,041.7 | 3,958.3 | 3.04× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,916.5 | 958.0 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,667.0 | 875.0 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 792.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,708.0 | 1,542.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,654.2 | 541.7 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.0 | 3.06× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.5 | 1,500.0 | 3.06× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 750.0 | 3.06× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,542.0 | 1,812.5 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.8 | 137.5 | 3.06× faster |
| Output reuse: round | 512 × 3, float64 | 808.4 | 262.5 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.3 | 3.08× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 834.0 | 270.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 834.0 | 270.5 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 771.0 | 250.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,958.0 | 959.0 | 3.08× faster |
| array equiv | 3 elements | 925.2 | 299.6 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 458.5 | 3.09× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 991.7 | 320.8 | 3.09× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,542.0 | 1,792.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.5 | 875.0 | 3.10× faster |
| diag | 3 elements | 657.1 | 212.1 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,333.0 | 750.0 | 3.11× faster |
| broadcast arrays | 1,024 elements | 756.5 | 242.9 | 3.11× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 766.6 | 245.8 | 3.12× faster |
| Output reuse: maximum | 8 × 3, float64 | 416.7 | 133.3 | 3.13× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,120.8 | 358.3 | 3.13× faster |
| Array method: max | 3 elements | 380.5 | 121.6 | 3.13× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,042.0 | 333.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 316.3 | 101.0 | 3.13× faster |
| broadcast arrays | 3 elements | 761.3 | 242.9 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| add | 3 elements | 266.5 | 85.0 | 3.14× faster |
| frombuffer.offset | 1,024 elements | 315.6 | 100.6 | 3.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,437.5 | 458.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 917.0 | 292.0 | 3.14× faster |
| variable-count repeat | 8 elements, int64, reversed | 916.0 | 291.5 | 3.14× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,254.1 | 716.7 | 3.15× faster |
| diff | 1,024 elements | 1,359.4 | 431.9 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 937.5 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,185.4 | 691.6 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,237.5 | 1,970.9 | 3.16× faster |
| hypot | 1,024 elements | 2,280.5 | 720.5 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,041.0 | 958.0 | 3.17× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 681.2 | 3.18× faster |
| distance | 1,024 elements | 1,322.0 | 415.6 | 3.18× faster |
| Array method: prod | 3 elements | 446.0 | 140.2 | 3.18× faster |
| random.rand | 3 elements | 348.1 | 109.4 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 667.0 | 209.0 | 3.19× faster |
| in-place right shift | 1,024 elements | 667.0 | 209.0 | 3.19× faster |
| inner | 1,024 elements | 613.8 | 192.3 | 3.19× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,300.0 | 1,033.3 | 3.19× faster |
| positive | 1,024 elements | 637.9 | 199.7 | 3.19× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 833.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 7,577.0 | 2,366.7 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,500.0 | 4,208.0 | 3.21× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 229.1 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.5 | 3.22× faster |
| flatnonzero | 3 elements | 582.5 | 180.8 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 541.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 985.4 | 304.1 | 3.24× faster |
| less | 1,024 elements | 680.1 | 209.8 | 3.24× faster |
| sort | 3 elements, non-monotonic | 537.3 | 165.6 | 3.24× faster |
| not equal | 1,024 elements | 680.8 | 209.8 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 167.0 | 3.25× faster |
| eye | 32 × 32 | 960.8 | 295.8 | 3.25× faster |
| less equal | 1,024 elements | 681.0 | 209.6 | 3.25× faster |
| greater equal | 1,024 elements | 682.7 | 210.1 | 3.25× faster |
| logical xor | 1,024 elements | 983.1 | 302.5 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 812.5 | 250.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 812.5 | 250.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.5 | 3.26× faster |
| equal | 1,024 elements | 681.9 | 209.3 | 3.26× faster |
| 3D vector negation | pre-existing rows | 254.2 | 78.0 | 3.26× faster |
| Arguments: ones like shape | 512 × 3, float64 | 991.7 | 304.1 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 166.0 | 3.27× faster |
| Array method: min | 3 elements | 392.5 | 120.2 | 3.27× faster |
| greater | 1,024 elements | 683.6 | 209.3 | 3.27× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,252.1 | 383.3 | 3.27× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,668.7 | 816.7 | 3.27× faster |
| cumprod | 1,024 elements | 4,472.3 | 1,367.2 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| moveaxis | 1 × 3 | 1,558.5 | 476.2 | 3.27× faster |
| subtract | 3 elements | 263.2 | 80.3 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 583.0 | 3.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,500.0 | 4,104.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,292.0 | 1,000.0 | 3.29× faster |
| 2D vector negation | pre-existing rows | 253.9 | 77.1 | 3.29× faster |
| hstack | 1,024 elements | 1,142.9 | 347.0 | 3.29× faster |
| moveaxis | 16 × 64 | 1,568.8 | 476.2 | 3.29× faster |
| multiply | 3 elements | 265.6 | 80.6 | 3.30× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| intp | scalar 3 | 187.7 | 56.9 | 3.30× faster |
| squared length | 1,024 elements | 529.3 | 160.4 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 479.5 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,177.1 | 1,566.7 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,709.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,708.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,208.5 | 3,979.5 | 3.32× faster |
| Array protocol: repr | 1,024 int64 elements | 14,154.2 | 4,261.7 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,709.0 | 3.32× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 125.0 | 3.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 833.0 | 250.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| intp | scalar 1,024 | 189.0 | 56.7 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,209.0 | 3,958.5 | 3.34× faster |
| Output reuse: clip | 8 × 3, float64 | 1,225.0 | 366.6 | 3.34× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,270.5 | 1,875.0 | 3.34× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 834.0 | 3.35× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,020.8 | 304.2 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 459.0 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 458.0 | 3.36× faster |
| count nonzero | 1,024 elements | 517.1 | 153.5 | 3.37× faster |
| 3D vector addition | pre-existing rows | 281.0 | 83.3 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,375.0 | 1,000.0 | 3.38× faster |
| eye | 2 × 2 | 661.0 | 195.6 | 3.38× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,710.4 | 1,391.6 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 209.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 541.0 | 3.39× faster |
| int64 | scalar 3 | 187.5 | 55.2 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| all | 1,024 elements | 1,475.0 | 434.2 | 3.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,125.0 | 625.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 208.0 | 3.40× faster |
| in-place bitwise or | 1,024 elements | 708.0 | 208.0 | 3.40× faster |
| rollaxis | 1 × 3 | 388.1 | 114.0 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,250.0 | 1,834.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,708.0 | 3.42× faster |
| rollaxis | 16 × 64 | 389.8 | 114.0 | 3.42× faster |
| 2D vector addition | pre-existing rows | 280.4 | 82.0 | 3.42× faster |
| array equiv | 1,024 elements | 1,402.7 | 409.8 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 583.0 | 3.43× faster |
| Arguments: take wrap | 8 × 3, float64 | 758.3 | 220.8 | 3.43× faster |
| int64 | scalar 1,024 | 188.3 | 54.8 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,875.0 | 1,709.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,760.4 | 2,541.6 | 3.45× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,193.7 | 345.8 | 3.45× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 458.5 | 3.45× faster |
| array equal | 3 elements | 787.9 | 228.1 | 3.45× faster |
| full | 1,024 elements | 636.3 | 184.2 | 3.45× faster |
| trace | 32 × 32 | 695.0 | 201.0 | 3.46× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 650.0 | 3.46× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,154.2 | 333.4 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 541.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,771.0 | 1,666.0 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,291.5 | 1,812.5 | 3.47× faster |
| vecdot | 1,024 elements | 628.3 | 180.8 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,760.0 | 506.2 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,334.0 | 958.0 | 3.48× faster |
| Output reuse: stack | 8 × 3, float64 | 1,518.7 | 435.4 | 3.49× faster |
| logical or | 1,024 elements | 1,069.2 | 306.4 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,916.0 | 2,834.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,792.0 | 1,083.5 | 3.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,895.5 | 541.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,020.5 | 291.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,209.0 | 1,770.5 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 729.5 | 208.0 | 3.51× faster |
| Arguments: astype dtype | 512 × 3, float64 | 879.1 | 250.0 | 3.52× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,312.5 | 1,792.0 | 3.52× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,834.0 | 520.5 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,875.0 | 1,666.5 | 3.53× faster |
| operator.matmul | 1,024 elements | 680.8 | 192.9 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,895.5 | 1,666.5 | 3.54× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,896.0 | 1,666.5 | 3.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,541.5 | 1,000.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,420.2 | 1,808.7 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 964.6 | 270.9 | 3.56× faster |
| diff | 3 elements | 1,142.5 | 320.8 | 3.56× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,041.0 | 292.0 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 428.5 | 120.0 | 3.57× faster |
| Output reuse: argmax | 8 × 3, float64 | 625.0 | 175.0 | 3.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,000.0 | 279.2 | 3.58× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 209.0 | 3.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,292.0 | 917.0 | 3.59× faster |
| 3D vector subtraction | pre-existing rows | 277.2 | 77.2 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 916.5 | 3.59× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,716.7 | 1,312.5 | 3.59× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 833.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 416.5 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,854.5 | 791.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,625.0 | 1,834.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,625.0 | 1,834.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,542.0 | 979.5 | 3.62× faster |
| 3D vector component-wise multiplication | pre-existing rows | 280.6 | 77.5 | 3.62× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,562.5 | 1,812.5 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| divmod | 3 elements | 623.9 | 172.1 | 3.63× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,906.2 | 6,593.8 | 3.63× faster |
| full like | 1,024 elements | 740.4 | 204.0 | 3.63× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,333.0 | 917.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,945.8 | 6,587.4 | 3.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,125.0 | 584.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,459.0 | 1,500.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,916.5 | 1,625.0 | 3.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,917.0 | 1,625.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,125.0 | 583.5 | 3.64× faster |
| where | 1,024 elements | 1,052.7 | 288.8 | 3.65× faster |
| Array method: any | 3 elements | 742.7 | 203.7 | 3.65× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,189.6 | 1,970.8 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.0 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,667.0 | 2,375.0 | 3.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,334.0 | 1,187.5 | 3.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,562.5 | 1,250.0 | 3.65× faster |
| 2D vector subtraction | pre-existing rows | 276.0 | 75.6 | 3.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 833.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.5 | 3.65× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,193.7 | 1,966.7 | 3.66× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,525.0 | 416.7 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 500.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,854.2 | 504.2 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,520.5 | 1,500.0 | 3.68× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.4 | 75.9 | 3.68× faster |
| Output reuse: argmin | 8 × 3, float64 | 629.2 | 170.9 | 3.68× faster |
| array equal | 1,024 elements | 1,254.8 | 340.4 | 3.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 770.5 | 209.0 | 3.69× faster |
| trace | 1 × 3 | 692.1 | 187.7 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,802.1 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 542.0 | 3.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,685.5 | 456.3 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,542.0 | 1,500.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 417.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 970.8 | 262.5 | 3.70× faster |
| Output reuse: equal | 8 × 3, float64 | 416.7 | 112.5 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 770.5 | 208.0 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,563.0 | 1,500.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,645.5 | 1,791.5 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,479.1 | 6,550.0 | 3.74× faster |
| Output reuse: hypot | 8 × 3, float64 | 452.1 | 120.9 | 3.74× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,566.6 | 6,550.1 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 812.5 | 216.6 | 3.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,604.5 | 958.0 | 3.76× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 816.7 | 216.7 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| identity | 32 × 32 | 1,210.0 | 320.6 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,854.5 | 2,875.0 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,292.0 | 1,666.5 | 3.78× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,292.0 | 1,666.0 | 3.78× faster |
| repeat | 1,024 elements | 1,276.7 | 337.9 | 3.78× faster |
| take | 3 elements | 590.4 | 156.2 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 583.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,291.0 | 604.5 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 916.0 | 3.80× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 208.0 | 3.80× faster |
| Output reuse: greater | 8 × 3, float64 | 420.8 | 110.5 | 3.81× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,875.0 | 1,541.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,179.2 | 6,602.1 | 3.81× faster |
| Output reuse: greater equal | 8 × 3, float64 | 429.1 | 112.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 916.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 708.5 | 3.82× faster |
| Output reuse: less | 8 × 3, float64 | 414.6 | 108.3 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,833.0 | 1,520.5 | 3.84× faster |
| stack | 3 elements | 1,233.5 | 321.5 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,083.0 | 542.0 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,477.1 | 1,425.0 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 108.4 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 108.3 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,333.0 | 1,645.5 | 3.85× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,250.0 | 583.0 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,339.6 | 6,562.5 | 3.86× faster |
| round | 1,024 elements | 764.7 | 198.0 | 3.86× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,493.7 | 1,420.8 | 3.87× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 987.5 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,502.0 | 6,577.1 | 3.88× faster |
| around | 1,024 elements | 787.1 | 202.7 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,312.0 | 1,625.0 | 3.88× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,083.0 | 792.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,677.1 | 6,564.5 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 500.0 | 3.92× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 583.0 | 3.93× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,591.7 | 404.2 | 3.94× faster |
| ones | 1,024 elements | 737.5 | 187.2 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 792.0 | 3.95× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.8 | 131.3 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,541.6 | 3.97× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,646.0 | 666.0 | 3.97× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 854.5 | 3.97× faster |
| expand dims | 3 elements | 920.8 | 231.7 | 3.97× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 532.3 | 133.5 | 3.99× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 461.5 | 115.7 | 3.99× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 459.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,333.5 | 834.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.0 | 333.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 666.0 | 4.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 833.0 | 208.0 | 4.00× faster |
| ravel multi index | 3 elements | 600.0 | 149.6 | 4.01× faster |
| expand dims | 1,024 elements | 930.2 | 231.9 | 4.01× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 539.7 | 134.1 | 4.02× faster |
| Output reuse: not equal | 512 × 3, float64 | 972.9 | 241.7 | 4.03× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,020.5 | 750.0 | 4.03× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,187.5 | 791.0 | 4.03× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,270.5 | 562.5 | 4.04× faster |
| broadcast shapes | 1,024 elements | 753.1 | 186.5 | 4.04× faster |
| broadcast shapes | 3 elements | 755.0 | 186.0 | 4.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 687.5 | 4.06× faster |
| 2D vector addition | indexed row, tuple as left operand | 541.6 | 133.3 | 4.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,333.5 | 4.07× faster |
| in-place mod | 1,024 elements | 2,041.0 | 500.0 | 4.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,645.5 | 645.5 | 4.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 833.0 | 4.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.0 | 2,000.0 | 4.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 687.5 | 167.0 | 4.12× faster |
| isneginf | 1,024 elements | 1,219.6 | 295.6 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,333.0 | 4.13× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 556.4 | 134.6 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 312.5 | 4.13× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 544.4 | 131.6 | 4.14× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,672.9 | 404.2 | 4.14× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,521.0 | 1,333.5 | 4.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 854.5 | 4.14× faster |
| fromiter | 1,024 elements | 11,788.7 | 2,836.9 | 4.16× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 562.3 | 135.1 | 4.16× faster |
| in-place bitwise and | 3 elements | 520.5 | 125.0 | 4.16× faster |
| integer true divide | 3 elements, int64 | 554.7 | 133.1 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,084.0 | 500.0 | 4.17× faster |
| argmax | 1,024 elements | 1,294.0 | 310.2 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,148.0 | 275.0 | 4.17× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 233.4 | 4.18× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,622.1 | 4,691.2 | 4.18× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,675.0 | 400.0 | 4.19× faster |
| integer divide | 3 elements, int64 | 557.8 | 133.2 | 4.19× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,625.0 | 625.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D vector addition | indexed row, tuple as right operand | 542.1 | 129.0 | 4.20× faster |
| 3D vector addition | indexed row, tuple as left operand | 563.9 | 134.0 | 4.21× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 528.9 | 125.6 | 4.21× faster |
| cumsum | 1,024 elements | 4,488.3 | 1,065.8 | 4.21× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 540.9 | 128.2 | 4.22× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 536.4 | 126.9 | 4.23× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,458.0 | 2,000.0 | 4.23× faster |
| identity | 2 × 2 | 888.3 | 210.0 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,129.2 | 266.7 | 4.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 229.1 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 708.0 | 167.0 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,237.5 | 762.5 | 4.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,541.5 | 834.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,150.0 | 270.8 | 4.25× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 708.0 | 166.5 | 4.25× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,387.5 | 795.8 | 4.26× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 875.0 | 4.26× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,666.0 | 625.0 | 4.27× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,262.5 | 762.5 | 4.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,250.0 | 1,458.0 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.5 | 4.29× faster |
| Output reuse: greater equal | 512 × 3, float64 | 983.3 | 229.2 | 4.29× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 483.4 | 112.5 | 4.30× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 483.4 | 112.5 | 4.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,687.5 | 625.0 | 4.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,150.0 | 500.0 | 4.30× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,079.2 | 483.3 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,867.9 | 4,614.0 | 4.31× faster |
| 3D vector addition | indexed row, tuple as right operand | 564.0 | 130.9 | 4.31× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 557.9 | 129.4 | 4.31× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,410.5 | 327.1 | 4.31× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 800.0 | 185.4 | 4.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 485.5 | 112.5 | 4.32× faster |
| ptp | 1,024 elements | 1,527.3 | 352.5 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 375.0 | 4.33× faster |
| Output reuse: right shift | 8 × 3, int64 | 487.5 | 112.5 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 125.0 | 4.34× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 553.0 | 127.5 | 4.34× faster |
| Array method: mean | 1,024 elements | 1,399.2 | 322.3 | 4.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 563.1 | 129.6 | 4.34× faster |
| meshgrid | two 3-element vectors | 5,823.1 | 1,339.8 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| bincount | 1,024 elements | 1,551.5 | 356.5 | 4.35× faster |
| array split | 1,024 elements | 3,527.3 | 810.4 | 4.35× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,156.2 | 954.1 | 4.36× faster |
| Arguments: searchsorted right | 8 elements | 654.2 | 150.0 | 4.36× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,917.0 | 2,500.0 | 4.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 472.9 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 916.0 | 208.5 | 4.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| interp.unordered | 3 elements | 509.4 | 115.6 | 4.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.5 | 917.0 | 4.41× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 11,125.0 | 2,520.5 | 4.41× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| Arguments: ones like shape | 8 × 3, float64 | 812.5 | 183.3 | 4.43× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| Array method: sum | 3 elements | 397.4 | 89.4 | 4.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 542.0 | 4.46× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 583.0 | 4.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,417.0 | 541.0 | 4.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,417.0 | 541.0 | 4.47× faster |
| Arguments: full like shape | 8 × 3, float64 | 841.6 | 187.5 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,625.0 | 584.0 | 4.49× faster |
| integer operator.true divide | 3 elements, int64 | 563.7 | 125.4 | 4.50× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 487.5 | 108.4 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 618.8 | 137.5 | 4.50× faster |
| split | 1,024 elements | 3,885.2 | 863.3 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 937.5 | 208.0 | 4.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,291.5 | 729.5 | 4.51× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,966.6 | 1,100.0 | 4.52× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,770.5 | 834.0 | 4.52× faster |
| interp | 3 elements | 512.5 | 112.5 | 4.56× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,770.5 | 1,041.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.5 | 500.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,334.0 | 291.0 | 4.58× faster |
| broadcast to | 3 elements | 1,388.1 | 302.5 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,687.5 | 584.0 | 4.60× faster |
| array split | 3 elements | 3,085.2 | 670.2 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,688.0 | 583.5 | 4.61× faster |
| broadcast to | 1,024 elements | 1,391.7 | 302.1 | 4.61× faster |
| prod | 1,024 elements | 2,155.2 | 466.7 | 4.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 875.0 | 4.62× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,270.5 | 708.0 | 4.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,709.0 | 583.0 | 4.65× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 291.5 | 4.65× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 312.5 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,895.5 | 2,333.0 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.0 | 875.0 | 4.69× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,104.5 | 875.0 | 4.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,564.6 | 333.3 | 4.69× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,156.3 | 458.3 | 4.70× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,864.6 | 1,456.2 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| indices | 32 × 32 | 2,110.0 | 445.8 | 4.73× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,146.0 | 875.0 | 4.74× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 917.0 | 4.75× faster |
| split | 3 elements | 3,427.1 | 721.2 | 4.75× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,584.0 | 333.0 | 4.76× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,262.5 | 475.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as right operand | 468.4 | 98.3 | 4.77× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,604.2 | 545.9 | 4.77× faster |
| zeros like | 1,024 elements | 823.7 | 172.2 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 583.0 | 4.79× faster |
| ones like | 1,024 elements | 874.0 | 182.5 | 4.79× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 779.1 | 162.5 | 4.79× faster |
| 2D vector subtraction | existing row, tuple as left operand | 464.3 | 96.8 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 625.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,806.2 | 6,814.5 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,364.6 | 283.4 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 333.0 | 4.82× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,152.1 | 445.8 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 455.7 | 94.1 | 4.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 469.3 | 96.8 | 4.85× faster |
| matmul | 3 elements | 522.9 | 107.8 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,416.5 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,885.4 | 1,006.3 | 4.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 583.5 | 4.86× faster |
| full like | 3 elements | 574.8 | 118.3 | 4.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 750.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,458.5 | 916.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,041.0 | 625.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D vector subtraction | existing row, tuple as right operand | 463.4 | 95.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 333.0 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 465.9 | 95.4 | 4.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,459.0 | 708.0 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.5 | 584.0 | 4.89× faster |
| where | 3 elements | 532.1 | 108.8 | 4.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,854.5 | 583.5 | 4.89× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 812.5 | 166.0 | 4.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,062.5 | 625.0 | 4.90× faster |
| 2D vector addition | existing row, tuple as left operand | 470.7 | 96.0 | 4.90× faster |
| full | 3 elements | 487.5 | 99.4 | 4.90× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 457.0 | 93.0 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,458.0 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 500.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector addition | existing row, tuple as right operand | 492.1 | 99.9 | 4.93× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,437.5 | 291.5 | 4.93× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 709.0 | 4.94× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 291.0 | 4.94× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,895.8 | 583.3 | 4.96× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 812.5 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 479.2 | 96.2 | 4.98× faster |
| 3D vector subtraction | existing row, tuple as left operand | 488.9 | 98.0 | 4.99× faster |
| repeat | 3 elements | 563.5 | 112.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 583.5 | 5.00× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,895.8 | 579.2 | 5.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,125.0 | 625.0 | 5.00× faster |
| mod | 1,024 elements | 5,198.7 | 1,039.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 583.0 | 5.00× faster |
| remainder | 1,024 elements | 5,200.5 | 1,039.2 | 5.00× faster |
| 3D vector subtraction | existing row, tuple as right operand | 487.0 | 97.3 | 5.01× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.5 | 541.0 | 5.01× faster |
| sum | 1,024 elements | 1,051.1 | 209.9 | 5.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 490.3 | 97.9 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 291.0 | 5.01× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,604.5 | 917.0 | 5.02× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,395.5 | 875.0 | 5.02× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,729.5 | 542.0 | 5.04× faster |
| zeros like: dtype=float | 512 elements | 841.7 | 166.7 | 5.05× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,743.7 | 5,875.0 | 5.06× faster |
| vecdot | 3 elements | 473.5 | 93.5 | 5.06× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,645.5 | 917.0 | 5.07× faster |
| 3D vector addition | existing row, tuple as left operand | 495.0 | 97.7 | 5.07× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| std | 1,024 elements | 5,503.5 | 1,086.0 | 5.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 494.1 | 97.5 | 5.07× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 481.1 | 94.9 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 583.0 | 5.07× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 325.0 | 5.08× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,879.2 | 566.6 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| zeros like: dtype=int | 512 elements | 850.0 | 166.7 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 1,958.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 520.5 | 5.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,708.0 | 917.0 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 584.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 542.0 | 5.15× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,825.0 | 354.2 | 5.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,792.0 | 541.0 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,329.1 | 5,841.6 | 5.19× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.4 | 858.3 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,167.0 | 417.0 | 5.20× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,297.9 | 441.7 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,334.0 | 833.0 | 5.20× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,520.5 | 292.0 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 501.0 | 96.1 | 5.21× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,042.0 | 583.5 | 5.21× faster |
| amax | 1,024 elements | 918.6 | 175.4 | 5.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,583.0 | 875.0 | 5.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,833.0 | 5.25× faster |
| Output reuse: stack | 512 × 3, float64 | 6,154.1 | 1,170.8 | 5.26× faster |
| amin | 1,024 elements | 918.1 | 174.4 | 5.26× faster |
| Array method: all | 3 elements | 647.0 | 122.7 | 5.27× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,541.5 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 584.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 520.5 | 5.28× faster |
| clip | 1,024 elements | 1,900.5 | 359.3 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 291.5 | 5.29× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,542.0 | 291.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D vector cross product | pre-existing rows | 303.0 | 57.1 | 5.31× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 270.5 | 5.31× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.0 | 1,895.5 | 5.32× faster |
| zeros like: dtype=int | 8 elements | 720.9 | 135.4 | 5.32× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,000.0 | 750.0 | 5.33× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 375.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,333.5 | 250.0 | 5.33× faster |
| flatnonzero | 1,024 elements | 2,645.2 | 495.8 | 5.34× faster |
| nonzero | 1,024 elements | 2,394.2 | 448.7 | 5.34× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 458.0 | 5.37× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,458.0 | 458.0 | 5.37× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 542.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,531.3 | 283.3 | 5.41× faster |
| zeros like: dtype=float | 8 elements | 720.8 | 133.3 | 5.41× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.0 | 291.5 | 5.43× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 275.0 | 5.45× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,458.0 | 1,000.0 | 5.46× faster |
| random.randint | 1,024 elements | 8,402.5 | 1,534.6 | 5.48× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,333.5 | 791.0 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,834.0 | 1,792.0 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| zeros like: dtype=bool | 8 elements | 722.9 | 131.3 | 5.51× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 541.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,614.2 | 650.2 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,045.6 | 9,356.3 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,959.0 | 708.0 | 5.59× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,667.0 | 833.5 | 5.60× faster |
| Array method: any | 1,024 elements | 1,133.5 | 202.3 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,541.6 | 275.0 | 5.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 542.0 | 5.61× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,433.3 | 431.3 | 5.64× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| linspace: dtype=float64 | 512 samples | 3,075.0 | 541.7 | 5.68× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,741.6 | 658.4 | 5.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,375.0 | 416.0 | 5.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.0 | 667.0 | 5.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,408.3 | 770.8 | 5.72× faster |
| zeros like: dtype=bool | 512 elements | 787.5 | 137.5 | 5.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| rad2deg | 1,024 elements | 1,277.4 | 221.7 | 5.76× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,881.3 | 500.0 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,150.0 | 5.78× faster |
| radians | 1,024 elements | 1,277.5 | 221.0 | 5.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.0 | 1,833.0 | 5.79× faster |
| deg2rad | 1,024 elements | 1,276.6 | 220.5 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| degrees | 1,024 elements | 1,277.4 | 220.0 | 5.81× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,146.0 | 541.0 | 5.82× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| Output reuse: sum | 8 × 3, float64 | 1,166.7 | 200.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| tile | 1,024 elements | 1,888.3 | 323.5 | 5.84× faster |
| argmax | 3 elements | 612.5 | 104.6 | 5.86× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,104.5 | 1,041.0 | 5.86× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,145.9 | 1,216.6 | 5.87× faster |
| fabs | 1,024 elements | 1,295.4 | 220.0 | 5.89× faster |
| argwhere | 1,024 elements | 3,780.7 | 641.9 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,458.0 | 417.0 | 5.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 542.0 | 5.92× faster |
| searchsorted | 3 elements | 575.6 | 97.1 | 5.93× faster |
| argmin | 3 elements | 613.1 | 103.3 | 5.94× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,214.6 | 370.8 | 5.97× faster |
| Array method: mean | 3 elements | 1,201.9 | 201.2 | 5.97× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,422.9 | 404.2 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 583.5 | 6.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 250.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 250.0 | 6.08× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,216.6 | 200.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.5 | 500.0 | 6.08× faster |
| inner | 3 elements | 468.7 | 76.7 | 6.11× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,095.8 | 179.1 | 6.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,125.0 | 1,000.0 | 6.13× faster |
| around | 3 elements | 611.5 | 99.8 | 6.13× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,239.5 | 364.6 | 6.14× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,459.0 | 562.5 | 6.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 250.0 | 6.17× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 285.5 | 6.19× faster |
| unique: return index | 512 elements | 13,983.3 | 2,258.3 | 6.19× faster |
| in-place bitwise or | 3 elements | 520.5 | 84.0 | 6.20× faster |
| hstack | 3 elements | 844.2 | 136.1 | 6.20× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,368.7 | 541.6 | 6.22× faster |
| argsort | 3 elements, non-monotonic | 710.8 | 114.0 | 6.24× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 283.3 | 6.24× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 962.5 | 154.2 | 6.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,616.7 | 416.7 | 6.28× faster |
| operator.matmul | 3 elements | 533.1 | 84.8 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 416.0 | 6.31× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 209.0 | 6.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,143.7 | 179.2 | 6.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,666.5 | 416.5 | 6.40× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 258.3 | 6.44× faster |
| in-place floor divide | 3 elements | 541.5 | 84.0 | 6.45× faster |
| in-place left shift | 3 elements | 542.0 | 84.0 | 6.45× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.6 | 6.46× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,691.6 | 1,339.5 | 6.49× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,145.5 | 792.0 | 6.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,542.0 | 541.0 | 6.55× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 458.0 | 6.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.9 | 850.0 | 6.58× faster |
| linspace: dtype=int64 | 512 samples | 3,833.3 | 581.3 | 6.59× faster |
| mean | 1,024 elements | 1,602.7 | 242.5 | 6.61× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,208.3 | 779.2 | 6.68× faster |
| diagflat | 32 elements | 2,477.3 | 369.8 | 6.70× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,854.2 | 1,170.9 | 6.71× faster |
| dot | 3 elements | 371.5 | 55.2 | 6.73× faster |
| 3D vector dot product | pre-existing rows | 372.2 | 55.3 | 6.73× faster |
| ones | 3 elements | 559.4 | 83.0 | 6.74× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.0 | 395.5 | 6.74× faster |
| unique: return index | 8 elements | 2,670.9 | 395.9 | 6.75× faster |
| Output reuse: all | 8 × 3, float64 | 1,154.1 | 170.8 | 6.76× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 209.0 | 6.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 687.5 | 6.79× faster |
| round | 3 elements | 594.4 | 87.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.5 | 6.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| 2D vector dot product | pre-existing rows | 371.5 | 54.5 | 6.82× faster |
| Output reuse: all | 512 × 3, float64 | 4,491.6 | 658.3 | 6.82× faster |
| Output reuse: logical xor | 8 × 3, float64 | 939.6 | 137.5 | 6.83× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 179.2 | 6.84× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| Output reuse: any | 8 × 3, float64 | 1,145.8 | 166.7 | 6.87× faster |
| Arguments: unique options | 512 elements | 20,322.9 | 2,952.1 | 6.88× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 208.5 | 6.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,556.2 | 1,808.4 | 6.94× faster |
| Output reuse: take | 8 × 3, float64 | 1,043.7 | 150.0 | 6.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.5 | 458.0 | 6.96× faster |
| Output reuse: logical and | 8 × 3, float64 | 958.4 | 137.5 | 6.97× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,521.0 | 792.0 | 6.97× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 417.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.6 | 252.1 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.0 | 416.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 208.0 | 7.01× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,459.0 | 208.0 | 7.01× faster |
| isclose | 1,024 elements | 9,618.5 | 1,362.5 | 7.06× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,364.6 | 1,748.0 | 7.07× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,062.5 | 291.5 | 7.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,508.3 | 354.2 | 7.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,541.0 | 500.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| ones like | 3 elements | 696.0 | 97.7 | 7.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,406.2 | 1,737.5 | 7.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| linspace: dtype=bool | 512 samples | 3,470.8 | 483.3 | 7.18× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| argmin | 1,024 elements | 1,297.1 | 179.4 | 7.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 708.0 | 7.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,493.8 | 341.7 | 7.30× faster |
| squared length | 3 elements | 391.2 | 53.6 | 7.30× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,189.6 | 300.0 | 7.30× faster |
| 3D vector squared length | pre-existing rows | 392.0 | 53.6 | 7.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 945.9 | 129.2 | 7.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 375.0 | 7.33× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,833.5 | 792.0 | 7.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,150.0 | 6,789.6 | 7.39× faster |
| 2D vector squared length | pre-existing rows | 392.9 | 53.0 | 7.41× faster |
| linspace: dtype=float64 | 8 samples | 2,614.6 | 352.0 | 7.43× faster |
| allclose | 1,024 elements | 10,651.9 | 1,426.2 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,833.5 | 1,584.0 | 7.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,687.5 | 625.0 | 7.50× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,868.7 | 379.2 | 7.57× faster |
| linspace: dtype=int64 | 8 samples | 3,039.6 | 400.0 | 7.60× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 459.0 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,529.1 | 200.0 | 7.65× faster |
| vector norm: ord=1, axis=0 | 8 elements | 958.4 | 125.0 | 7.67× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,209.0 | 417.0 | 7.70× faster |
| cumsum | 3 elements | 854.2 | 111.0 | 7.70× faster |
| ptp | 3 elements | 1,324.6 | 172.1 | 7.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 500.0 | 7.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 375.0 | 7.72× faster |
| outer | 3 elements | 1,110.6 | 143.1 | 7.76× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,091.7 | 2,702.1 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 416.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,125.0 | 270.5 | 7.86× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,291.5 | 416.0 | 7.91× faster |
| nansum | 1,024 elements, finite/NaN | 4,212.9 | 532.3 | 7.91× faster |
| Array protocol: contains | 1,024 int64 elements | 1,189.6 | 149.1 | 7.98× faster |
| isposinf | 1,024 elements | 1,546.3 | 193.5 | 7.99× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,570.8 | 195.8 | 8.02× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 375.0 | 8.05× faster |
| Arguments: interp period | 8 elements | 5,608.3 | 691.7 | 8.11× faster |
| outer | 1,024 elements | 8,675.6 | 1,069.6 | 8.11× faster |
| zeros like | 3 elements | 650.1 | 80.1 | 8.12× faster |
| Arguments: index memoryview | 8 × 3, float64 | 983.3 | 120.9 | 8.13× faster |
| random.uniform | 3 elements | 1,072.1 | 131.3 | 8.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,042.0 | 250.0 | 8.17× faster |
| prod | 3 elements | 830.2 | 101.3 | 8.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 822.9 | 100.0 | 8.23× faster |
| isneginf | 3 elements | 802.1 | 97.3 | 8.24× faster |
| linspace: endpoint=False | 512 samples | 2,660.4 | 320.8 | 8.29× faster |
| squared distance | 3 elements | 640.2 | 77.1 | 8.30× faster |
| linspace: dtype=bool | 8 samples | 2,808.3 | 337.5 | 8.32× faster |
| linspace: retstep=True | 512 samples | 2,881.2 | 345.9 | 8.33× faster |
| Output reuse: any | 512 × 3, float64 | 4,175.0 | 500.0 | 8.35× faster |
| indices | 2 × 2 | 1,495.6 | 179.0 | 8.36× faster |
| cumprod | 3 elements | 810.5 | 97.0 | 8.36× faster |
| 3D vector squared distance | pre-existing rows | 646.0 | 77.3 | 8.36× faster |
| cross | 1,024 × 3 | 15,029.8 | 1,797.3 | 8.36× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,477.1 | 652.1 | 8.40× faster |
| diagflat | 3 elements | 2,209.0 | 262.3 | 8.42× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,625.0 | 667.0 | 8.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,167.0 | 375.0 | 8.45× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,654.2 | 195.8 | 8.45× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,237.5 | 145.8 | 8.49× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,917.0 | 459.0 | 8.53× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.0 | 375.0 | 8.55× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,679.1 | 195.9 | 8.57× faster |
| 2D vector squared distance | pre-existing rows | 642.2 | 74.8 | 8.59× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,833.0 | 1,375.0 | 8.61× faster |
| any | 3 elements | 1,087.5 | 125.0 | 8.70× faster |
| linspace: retstep=True | 8 samples | 2,466.6 | 283.3 | 8.71× faster |
| in-place floor divide | 1,024 elements | 1,812.5 | 208.0 | 8.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,175.0 | 133.3 | 8.81× faster |
| Output reuse: take | 512 × 3, float64 | 3,920.8 | 441.7 | 8.88× faster |
| linspace: endpoint=False | 8 samples | 2,252.1 | 252.1 | 8.93× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,116.7 | 125.0 | 8.93× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,167.0 | 459.0 | 9.08× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 458.0 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,268.8 | 2,218.8 | 9.14× faster |
| interp.periodic | 3 elements | 5,210.0 | 569.4 | 9.15× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| distance | 3 elements | 972.2 | 104.2 | 9.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 250.0 | 9.33× faster |
| 3D vector distance | pre-existing rows | 974.6 | 104.2 | 9.35× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,368.7 | 358.3 | 9.40× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,223.0 | 129.2 | 9.47× faster |
| amax | 3 elements | 829.0 | 87.3 | 9.50× faster |
| sum | 3 elements | 851.9 | 89.2 | 9.55× faster |
| 2D vector distance | pre-existing rows | 970.6 | 101.0 | 9.61× faster |
| linspace | 1,024 elements | 3,028.9 | 313.5 | 9.66× faster |
| amin | 3 elements | 825.2 | 85.2 | 9.69× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,212.5 | 225.0 | 9.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,583.5 | 667.0 | 9.87× faster |
| roll | 1,024 elements | 3,536.3 | 357.1 | 9.90× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,229.2 | 225.0 | 9.91× faster |
| clip | 3 elements | 1,179.1 | 118.8 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,208.5 | 625.0 | 9.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,271.0 | 625.0 | 10.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,291.5 | 625.0 | 10.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,375.0 | 625.0 | 10.20× faster |
| Output reuse: mean | 8 × 3, float64 | 2,100.0 | 204.1 | 10.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.5 | 167.0 | 10.36× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.9 | 102.1 | 10.49× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,583.0 | 625.0 | 10.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,583.0 | 625.0 | 10.53× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,677.0 | 158.3 | 10.59× faster |
| isposinf | 3 elements | 1,033.1 | 97.5 | 10.60× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 170.9 | 10.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,646.0 | 625.0 | 10.63× faster |
| linalg.norm | 3 elements | 683.0 | 61.8 | 11.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,435.4 | 670.8 | 11.08× faster |
| 3D vector length (norm) | pre-existing rows | 690.5 | 62.0 | 11.14× faster |
| mean | 3 elements | 1,370.2 | 122.3 | 11.20× faster |
| 2D vector length (norm) | pre-existing rows | 687.7 | 60.7 | 11.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.56× faster |
| random.randint | 3 elements | 2,162.9 | 183.7 | 11.77× faster |
| nansum | 3 elements, finite/NaN | 2,149.2 | 182.3 | 11.79× faster |
| any | 1,024 elements | 1,482.9 | 124.8 | 11.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,043.8 | 1,262.5 | 11.92× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,000.0 | 500.0 | 12.00× faster |
| interp | 1,024 elements | 4,865.0 | 402.1 | 12.10× faster |
| all | 3 elements | 1,074.4 | 85.5 | 12.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,333.5 | 500.0 | 12.67× faster |
| Output reuse: var | 8 × 3, float64 | 5,208.3 | 408.3 | 12.76× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,545.8 | 120.8 | 12.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,417.0 | 500.0 | 12.83× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,572.9 | 200.0 | 12.86× faster |
| linalg.det | 3 × 3 | 1,432.6 | 110.5 | 12.96× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,958.0 | 458.5 | 12.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,958.0 | 458.0 | 13.01× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,000.0 | 459.0 | 13.07× faster |
| determinant | 3 × 3 | 1,446.0 | 110.4 | 13.10× faster |
| roll | 3 elements | 3,328.8 | 253.1 | 13.15× faster |
| unique: return counts | 8 elements | 4,552.1 | 345.9 | 13.16× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,716.6 | 2,325.0 | 13.21× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,287.5 | 2,300.0 | 13.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,270.5 | 459.0 | 13.66× faster |
| argwhere | 3 elements | 1,286.0 | 94.0 | 13.68× faster |
| Output reuse: std | 8 × 3, float64 | 5,508.3 | 400.0 | 13.77× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,875.0 | 570.8 | 13.80× faster |
| tile | 3 elements | 1,623.5 | 116.0 | 14.00× faster |
| normalize | 3 elements | 1,104.2 | 78.5 | 14.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 133.3 | 14.25× faster |
| linspace | 3 elements | 2,311.0 | 162.1 | 14.26× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,979.5 | 208.0 | 14.32× faster |
| Arguments: unique equal nan | 8 elements | 4,502.1 | 312.5 | 14.41× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,739.6 | 2,329.1 | 14.49× faster |
| 3D vector normalization | pre-existing rows | 1,140.9 | 78.6 | 14.52× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,479.5 | 375.0 | 14.61× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,493.8 | 1,877.1 | 14.65× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,600.0 | 1,877.1 | 14.70× faster |
| 2D vector normalization | pre-existing rows | 1,138.9 | 77.2 | 14.75× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,325.0 | 354.1 | 15.04× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,083.0 | 333.0 | 15.26× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,429.2 | 1,858.3 | 15.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,125.0 | 333.0 | 15.39× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,545.8 | 1,854.2 | 15.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,458.5 | 354.5 | 15.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 375.0 | 15.45× faster |
| Arguments: unique options | 8 elements | 7,870.8 | 508.3 | 15.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,839.6 | 437.5 | 15.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,791.7 | 812.5 | 15.74× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,997.9 | 441.6 | 15.85× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,647.9 | 1,610.5 | 15.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,268.7 | 325.0 | 16.21× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,366.6 | 145.9 | 16.22× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,350.1 | 1,608.4 | 16.38× faster |
| nanmin | 3 elements, finite/NaN | 1,525.6 | 92.5 | 16.49× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,198.1 | 1,640.4 | 16.58× faster |
| nanmax | 3 elements, finite/NaN | 1,531.2 | 92.1 | 16.63× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,358.3 | 1,579.2 | 16.69× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,604.5 | 333.0 | 16.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,808.3 | 1,585.4 | 16.91× faster |
| random.seed | seed value | 1,511.7 | 88.1 | 17.16× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,225.0 | 304.2 | 17.18× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,792.0 | 334.0 | 17.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,792.0 | 333.0 | 17.39× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,654.2 | 318.8 | 17.74× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,527.1 | 304.1 | 18.18× faster |
| Arguments: std correction | 8 × 3, float64 | 5,570.9 | 304.1 | 18.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.0 | 187.5 | 18.44× faster |
| Array protocol: contains | 3 int64 elements | 986.3 | 50.5 | 19.53× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,554.2 | 691.7 | 19.60× faster |
| unique | 3 elements | 3,834.0 | 185.0 | 20.72× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,481.2 | 2,304.1 | 22.34× faster |
| unique | 1,024 elements | 13,688.7 | 523.9 | 26.13× faster |
| std | 3 elements | 4,710.0 | 174.6 | 26.98× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,235.4 | 600.0 | 27.06× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,206.7 | 1,304.4 | 28.52× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,231.3 | 610.4 | 29.87× faster |
| unique: axis=0, return index | 8 × 2 | 13,129.2 | 437.5 | 30.01× faster |
| unique: axis=0, return counts | 8 × 2 | 14,991.7 | 445.9 | 33.62× faster |
| isclose | 3 elements | 7,373.7 | 215.6 | 34.20× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,710.5 | 5,408.4 | 35.82× faster |
| unique: axis=0, return counts | 512 × 2 | 144,175.0 | 3,931.3 | 36.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 162,354.1 | 4,006.2 | 40.53× faster |
| unique: axis=0, return index | 512 × 2 | 155,089.6 | 3,391.6 | 45.73× faster |
| allclose | 3 elements | 8,252.1 | 124.0 | 66.55× faster |
| 3D vector cross product | pre-existing rows | 9,495.6 | 82.3 | 115.38× faster |
| cross | 3 elements | 9,503.4 | 82.3 | 115.47× faster |
| Array protocol: repr | 3 int64 elements | 9,970.8 | 81.5 | 122.34× faster |
| coplanar | 4 points | 11,862.3 | 49.2 | 241.10× faster |
| coplanar | 1,024 points | 696,671.5 | 1,083.5 | 642.98× faster |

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

# nvarray full benchmark (arm64, darwin)

**2026-12-16 07:20 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.26× faster** · Average nvarray vs NumPy: **4.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,964.6 | 4,045.8 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,751.0 | 2,801.5 | 1.02× slower |
| Output reuse: exp **NumPy wins** | 8 × 3, float64 | 304.2 | 308.3 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.0 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.8 | 59.2 | 1.01× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 59.0 | 59.0 | same speed |
| asarray | 3 elements | 59.0 | 58.5 | 1.01× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,025.0 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,108.3 | 11,845.8 | 1.02× faster |
| Array method: reshape | 1,024 elements | 141.1 | 137.4 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 216.9 | 209.7 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 205.9 | 193.3 | 1.07× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.3 | 101.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,957.1 | 10,786.2 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,422.3 | 46,677.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,621.7 | 58,271.7 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,696.9 | 51,325.2 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,251.5 | 1,075.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,889.0 | 38,504.2 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.7 | 129.4 | 1.17× faster |
| Array method: transpose | 3 elements | 151.0 | 128.3 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 104.2 | 87.5 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 106.3 | 87.5 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,264.6 | 5,137.5 | 1.22× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Array method: reshape | 3 elements | 141.1 | 115.2 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.6 | 136.9 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,745.8 | 5,279.2 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,666.7 | 8,316.6 | 1.28× faster |
| arcsinh | 1,024 elements | 7,264.8 | 5,584.6 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.6 | 103.1 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 16,895.5 | 1.31× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 542.0 | 1.31× faster |
| zeros | 1,024 elements | 236.0 | 180.1 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 760.4 | 575.0 | 1.32× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,250.0 | 16,770.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| Array method: ravel | 3 elements | 96.2 | 71.5 | 1.35× faster |
| Array method: ravel | 1,024 elements | 96.2 | 71.5 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,287.5 | 11,341.7 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,366.6 | 11,333.4 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,558.4 | 11,366.6 | 1.37× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,479.2 | 1,074.7 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 5,291.0 | 1.40× faster |
| float64 | scalar 1,024 | 86.3 | 61.7 | 1.40× faster |
| float64 | scalar 3 | 86.7 | 61.5 | 1.41× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 479.5 | 333.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,041.4 | 1,415.6 | 1.44× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.5 | 375.0 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 314.6 | 216.7 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 314.6 | 216.7 | 1.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,166.5 | 1.46× faster |
| nvarray | 1,024 elements | 237.6 | 161.7 | 1.47× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,167.0 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 329.2 | 220.8 | 1.49× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,500.0 | 4,979.5 | 1.51× faster |
| Output reuse: arctan | 8 × 3, float64 | 333.3 | 220.9 | 1.51× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 206.3 | 1.51× faster |
| sqrt | 1,024 elements | 596.5 | 393.3 | 1.52× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 225.0 | 1.54× faster |
| Output reuse: sin | 8 × 3, float64 | 308.4 | 200.0 | 1.54× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,352.0 | 870.9 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.5 | 375.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 331.2 | 212.5 | 1.56× faster |
| Output reuse: sign | 512 × 3, float64 | 1,033.4 | 662.5 | 1.56× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.5 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 292.0 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 337.5 | 214.6 | 1.57× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 6,083.0 | 1.58× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,709.0 | 1,084.0 | 1.58× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,170.8 | 737.5 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,875.0 | 1.59× faster |
| empty | 1,024 elements | 141.8 | 88.9 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.6 | 2,350.0 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,937.5 | 1.60× faster |
| maximum | 1,024 elements | 497.1 | 309.8 | 1.60× faster |
| isinf | 1,024 elements | 386.0 | 239.0 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,792.0 | 1.62× faster |
| isnan | 1,024 elements | 387.1 | 239.0 | 1.62× faster |
| log | 1,024 elements | 3,245.0 | 2,003.3 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.5 | 334.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| minimum | 1,024 elements | 497.8 | 304.7 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 341.7 | 208.4 | 1.64× faster |
| iterable | 3 elements | 97.7 | 59.4 | 1.64× faster |
| sqrt out | 512 elements | 425.0 | 258.3 | 1.65× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 354.5 | 1.65× faster |
| nvarray | 3 elements | 123.3 | 74.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 262.5 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,743.8 | 2,841.6 | 1.67× faster |
| Array protocol: unpickle | 3 int64 elements | 1,916.2 | 1,145.1 | 1.67× faster |
| empty | 3 elements | 116.7 | 69.7 | 1.67× faster |
| Output reuse: invert | 512 × 3, int64 | 429.1 | 256.2 | 1.67× faster |
| iterable | 1,024 elements | 99.2 | 59.2 | 1.68× faster |
| Array method: copy | 1,024 elements | 333.6 | 199.0 | 1.68× faster |
| zeros | 3 elements | 123.4 | 73.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,766.7 | 2,229.2 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 437.5 | 258.4 | 1.69× faster |
| trunc | 3 elements | 236.5 | 139.6 | 1.69× faster |
| ndim | 3 elements | 120.0 | 70.6 | 1.70× faster |
| Array method: flatten | 1,024 elements | 338.6 | 199.1 | 1.70× faster |
| Output reuse: rint | 512 × 3, float64 | 429.2 | 252.1 | 1.70× faster |
| log2 | 1,024 elements | 3,300.2 | 1,936.5 | 1.70× faster |
| ndim | 1,024 elements | 119.8 | 70.2 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 441.6 | 258.3 | 1.71× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,334.0 | 1.71× faster |
| array | 3 elements | 228.2 | 132.9 | 1.72× faster |
| Array protocol: pickle | 1,024 int64 elements | 2,984.3 | 1,728.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 142.3 | 82.1 | 1.73× faster |
| frombuffer.writable | 1,024 elements | 142.3 | 81.5 | 1.75× faster |
| Output reuse: trunc | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 158.3 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,542.0 | 2,583.0 | 1.76× faster |
| logical not | 1,024 elements | 633.3 | 359.5 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,195.9 | 2,937.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,583.0 | 2,583.0 | 1.77× faster |
| Array method: flatten | 3 elements | 170.8 | 96.1 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,333.5 | 5,791.0 | 1.78× faster |
| log10 | 1,024 elements | 3,574.0 | 2,001.7 | 1.79× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,667.0 | 1.79× faster |
| isfinite | 1,024 elements | 374.4 | 209.4 | 1.79× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,083.4 | 5,637.5 | 1.79× faster |
| cos | 1,024 elements | 2,848.4 | 1,590.8 | 1.79× faster |
| concatenate | 1,024 elements | 694.6 | 387.7 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.5 | 1,208.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,208.0 | 1.79× faster |
| add | 1,024 elements | 455.3 | 253.4 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 1,250.0 | 1.80× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 729.1 | 404.2 | 1.80× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,146.0 | 1.82× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 375.0 | 1.82× faster |
| subtract | 1,024 elements | 454.5 | 249.0 | 1.83× faster |
| Output reuse: signbit | 512 × 3, float64 | 372.9 | 204.2 | 1.83× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 241.7 | 1.83× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 241.6 | 1.83× faster |
| integer subtract | 1,024 elements, int64 | 450.2 | 246.0 | 1.83× faster |
| Output reuse: power | 8 × 3, float64 | 587.5 | 320.9 | 1.83× faster |
| Array method: copy | 3 elements | 168.4 | 91.9 | 1.83× faster |
| multiply | 1,024 elements | 456.6 | 249.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,772.2 | 1,509.6 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,125.0 | 1.84× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 597.9 | 325.0 | 1.84× faster |
| fmax | 1,024 elements | 506.7 | 274.2 | 1.85× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 145.9 | 1.86× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 145.9 | 1.86× faster |
| fmin | 1,024 elements | 507.1 | 272.7 | 1.86× faster |
| mod | 3 elements | 268.2 | 143.4 | 1.87× faster |
| remainder | 3 elements | 268.6 | 143.4 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 5,500.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 6,541.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,125.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,208.0 | 1,166.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,375.0 | 1.89× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 503.5 | 265.1 | 1.90× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 416.0 | 1.90× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| Output reuse: fmin | 512 × 3, float64 | 825.0 | 433.3 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,833.5 | 1.91× faster |
| right shift | 1,024 elements | 491.4 | 257.4 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 358.3 | 187.5 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 479.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,375.0 | 1.91× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.9 | 429.2 | 1.91× faster |
| true divide | 1,024 elements | 483.8 | 252.9 | 1.91× faster |
| divide | 1,024 elements | 483.9 | 252.9 | 1.91× faster |
| rint | 1,024 elements | 399.4 | 208.1 | 1.92× faster |
| trunc | 1,024 elements | 407.1 | 211.9 | 1.92× faster |
| operator.left shift | 1,024 elements | 471.5 | 244.8 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 827.1 | 429.2 | 1.93× faster |
| fmin.different | 1,024 elements | 481.0 | 249.6 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.7 | 240.1 | 1.93× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,350.0 | 1.93× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,604.5 | 4,958.0 | 1.94× faster |
| sinh | 1,024 elements | 3,496.0 | 1,803.1 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 566.7 | 291.7 | 1.94× faster |
| left shift | 1,024 elements | 461.9 | 237.3 | 1.95× faster |
| bitwise or | 1,024 elements | 448.5 | 230.3 | 1.95× faster |
| bitwise and | 1,024 elements | 448.7 | 230.3 | 1.95× faster |
| size | 1,024 elements | 144.6 | 74.2 | 1.95× faster |
| bitwise xor | 1,024 elements | 449.4 | 230.5 | 1.95× faster |
| fromiter | 3 elements | 351.2 | 180.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,792.0 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,406.3 | 1.95× faster |
| integer multiply | 1,024 elements, int64 | 725.7 | 370.2 | 1.96× faster |
| integer operator.matmul | 1,024 elements, int64 | 846.7 | 431.9 | 1.96× faster |
| expm1 | 1,024 elements | 3,231.5 | 1,645.8 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| size | 3 elements | 145.4 | 74.0 | 1.96× faster |
| Array method: max | 1,024 elements | 461.2 | 234.6 | 1.97× faster |
| empty like | 3 elements | 177.5 | 90.2 | 1.97× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 154.2 | 1.97× faster |
| bincount | 3 elements | 234.4 | 118.8 | 1.97× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.5 | 6,417.0 | 1.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,937.5 | 6,020.5 | 1.98× faster |
| fmax | 3 elements | 266.7 | 134.0 | 1.99× faster |
| arccos | 1,024 elements | 4,174.7 | 2,097.0 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,220.8 | 3,116.6 | 2.00× faster |
| fabs | 3 elements | 234.8 | 117.5 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.7 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| negative | 1,024 elements | 405.6 | 202.8 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 416.5 | 208.0 | 2.00× faster |
| fmin | 3 elements | 267.5 | 133.5 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| arcsinh | 3 elements | 251.0 | 125.0 | 2.01× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,191.7 | 2.02× faster |
| copy | 1,024 elements | 443.1 | 218.5 | 2.03× faster |
| signbit | 1,024 elements | 353.5 | 174.2 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 740.9 | 363.9 | 2.04× faster |
| Arguments: fromiter count | 8 Python integers | 458.3 | 225.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 405.4 | 198.8 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.9 | 279.2 | 2.04× faster |
| operator.xor | 1,024 elements | 465.9 | 227.6 | 2.05× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 465.7 | 227.5 | 2.05× faster |
| square | 1,024 elements | 406.9 | 198.5 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,616.9 | 788.1 | 2.05× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 465.1 | 226.6 | 2.05× faster |
| nanmin | 1,024 elements, finite/NaN | 1,621.7 | 788.3 | 2.06× faster |
| abs | 1,024 elements | 406.2 | 197.3 | 2.06× faster |
| absolute | 1,024 elements | 404.7 | 196.5 | 2.06× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 550.0 | 266.7 | 2.06× faster |
| arcsin | 3 elements | 240.0 | 116.2 | 2.07× faster |
| arctan | 1,024 elements | 3,982.5 | 1,923.3 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.1 | 2,645.8 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,852.0 | 2,825.0 | 2.07× faster |
| sqrt out | 8 elements | 241.7 | 116.6 | 2.07× faster |
| sin out | 512 elements | 1,770.8 | 854.2 | 2.07× faster |
| pow | 1,024 elements | 7,681.1 | 3,704.1 | 2.07× faster |
| power | 1,024 elements | 7,680.7 | 3,703.9 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,083.0 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.0 | 6,417.0 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 254.2 | 2.08× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 254.2 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| frombuffer | 1,024 elements | 159.4 | 76.5 | 2.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 479.5 | 2.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.5 | 5,792.0 | 2.09× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 433.3 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.0 | 459.0 | 2.09× faster |
| divmod | 1,024 elements | 5,287.8 | 2,531.6 | 2.09× faster |
| reshape | 1,024 elements | 410.4 | 196.3 | 2.09× faster |
| arange | 1,024 elements | 430.3 | 205.8 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| frombuffer | 3 elements | 159.2 | 76.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 2,897.6 | 1,382.9 | 2.10× faster |
| arctan2 | 1,024 elements | 6,823.7 | 3,254.0 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| deg2rad | 3 elements | 228.1 | 108.6 | 2.10× faster |
| radians | 3 elements | 228.4 | 108.7 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,979.5 | 1,417.0 | 2.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,646.0 | 2,209.0 | 2.10× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 416.0 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 792.0 | 2.10× faster |
| integer absolute | 1,024 elements, int64 | 412.5 | 195.8 | 2.11× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 312.5 | 148.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 375.0 | 2.11× faster |
| true divide | 3 elements | 250.3 | 118.5 | 2.11× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,667.0 | 2,208.5 | 2.11× faster |
| divide | 3 elements | 250.8 | 118.4 | 2.12× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 354.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.5 | 1,375.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 709.0 | 334.0 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.8 | 1,975.0 | 2.12× faster |
| integer less | 1,024 elements, int64 | 441.2 | 207.6 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,879.1 | 7,941.6 | 2.13× faster |
| logical xor | 3 elements | 257.1 | 120.9 | 2.13× faster |
| integer minimum | 1,024 elements, int64 | 509.0 | 239.3 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 406.0 | 190.8 | 2.13× faster |
| integer equal | 1,024 elements, int64 | 442.4 | 207.9 | 2.13× faster |
| integer less equal | 1,024 elements, int64 | 442.6 | 207.7 | 2.13× faster |
| integer maximum | 1,024 elements, int64 | 509.5 | 238.9 | 2.13× faster |
| floor divide | 3 elements | 273.2 | 128.1 | 2.13× faster |
| Array method: astype | 3 elements | 213.3 | 100.0 | 2.13× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 1,250.0 | 2.13× faster |
| ceil | 1,024 elements | 402.6 | 188.6 | 2.13× faster |
| integer not equal | 1,024 elements, int64 | 444.4 | 208.1 | 2.14× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 154.1 | 2.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 979.5 | 458.5 | 2.14× faster |
| sign | 1,024 elements | 979.6 | 458.2 | 2.14× faster |
| integer operator.add | 1,024 elements, int64 | 466.3 | 217.3 | 2.15× faster |
| integer add | 1,024 elements, int64 | 451.7 | 210.4 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.4 | 107.3 | 2.15× faster |
| floor | 1,024 elements | 403.2 | 187.7 | 2.15× faster |
| log1p | 3 elements | 240.6 | 111.9 | 2.15× faster |
| integer greater | 1,024 elements, int64 | 446.8 | 207.7 | 2.15× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,542.0 | 6,291.0 | 2.15× faster |
| integer add | 3 elements, int64 | 256.8 | 119.1 | 2.16× faster |
| Array method: min | 1,024 elements | 462.0 | 214.2 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,709.0 | 4,500.0 | 2.16× faster |
| integer greater equal | 1,024 elements, int64 | 448.4 | 207.6 | 2.16× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,750.0 | 4,500.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,625.0 | 750.0 | 2.17× faster |
| integer abs | 1,024 elements, int64 | 412.1 | 190.2 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| where(condition): 1d | 8 elements | 262.5 | 120.8 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,417.0 | 4,333.5 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,333.5 | 4,291.5 | 2.17× faster |
| logical or | 3 elements | 260.9 | 119.8 | 2.18× faster |
| Output reuse: abs | 8 × 3, float64 | 254.2 | 116.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,054.2 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 318.7 | 145.9 | 2.18× faster |
| log | 3 elements | 239.6 | 109.6 | 2.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,827.1 | 833.4 | 2.19× faster |
| rint | 3 elements | 230.8 | 105.2 | 2.19× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 150.0 | 2.19× faster |
| Output reuse: negative | 8 × 3, float64 | 256.3 | 116.7 | 2.20× faster |
| arctan | 3 elements | 240.8 | 109.6 | 2.20× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| Output reuse: multiply | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| concatenate | 3 elements | 390.0 | 177.5 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,108.3 | 958.4 | 2.20× faster |
| expm1 | 3 elements | 237.9 | 108.1 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 162.5 | 2.20× faster |
| log1p | 1,024 elements | 4,581.0 | 2,076.7 | 2.21× faster |
| copysign | 3 elements | 257.1 | 116.5 | 2.21× faster |
| integer operator.less | 1,024 elements, int64 | 458.5 | 207.4 | 2.21× faster |
| integer operator.not equal | 1,024 elements, int64 | 459.6 | 207.8 | 2.21× faster |
| Output reuse: subtract | 512 × 3, float64 | 608.3 | 275.0 | 2.21× faster |
| sinh | 3 elements | 239.6 | 108.3 | 2.21× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 195.8 | 2.21× faster |
| integer operator.negative | 1,024 elements, int64 | 421.5 | 190.3 | 2.21× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 770.8 | 348.0 | 2.21× faster |
| integer operator.less equal | 1,024 elements, int64 | 459.2 | 207.3 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 258.3 | 116.6 | 2.22× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.0 | 2.22× faster |
| integer operator.equal | 1,024 elements, int64 | 460.6 | 207.4 | 2.22× faster |
| log2 | 3 elements | 237.9 | 107.1 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| bitwise not | 1,024 elements | 415.5 | 186.5 | 2.23× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 179.2 | 2.23× faster |
| integer multiply | 3 elements, int64 | 255.6 | 114.5 | 2.23× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 354.5 | 2.23× faster |
| integer operator.greater | 1,024 elements, int64 | 463.4 | 207.4 | 2.23× faster |
| random.rand | 1,024 elements | 3,772.5 | 1,687.9 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.3 | 450.0 | 2.24× faster |
| integer operator.greater equal | 1,024 elements, int64 | 464.1 | 207.3 | 2.24× faster |
| tan | 1,024 elements | 3,562.2 | 1,591.1 | 2.24× faster |
| log10 | 3 elements | 239.8 | 107.1 | 2.24× faster |
| exp | 3 elements | 237.1 | 105.8 | 2.24× faster |
| fmin.different | 3 elements | 242.5 | 108.1 | 2.24× faster |
| integer subtract | 3 elements, int64 | 254.9 | 113.6 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 334.0 | 2.25× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.0 | 185.5 | 2.25× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 750.0 | 333.0 | 2.25× faster |
| Output reuse: var | 512 × 3, float64 | 12,914.6 | 5,733.3 | 2.25× faster |
| empty like | 1,024 elements | 204.4 | 90.6 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 112.5 | 2.26× faster |
| integer floor divide | 1,024 elements, int64 | 1,605.5 | 710.3 | 2.26× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 708.0 | 312.5 | 2.27× faster |
| Array method: all | 1,024 elements | 1,068.3 | 471.5 | 2.27× faster |
| shape | 3 elements | 134.6 | 59.4 | 2.27× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 312.5 | 2.27× faster |
| logical and | 1,024 elements | 1,054.7 | 464.6 | 2.27× faster |
| rad2deg | 3 elements | 228.2 | 100.5 | 2.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 833.3 | 366.7 | 2.27× faster |
| integer operator.positive | 1,024 elements, int64 | 416.2 | 183.1 | 2.27× faster |
| invert | 1,024 elements | 423.9 | 186.4 | 2.27× faster |
| Arguments: reshape copy | 512 × 3, float64 | 929.1 | 408.4 | 2.27× faster |
| bitwise invert | 1,024 elements | 423.9 | 186.3 | 2.28× faster |
| shape | 1,024 elements | 135.0 | 59.2 | 2.28× faster |
| operator.floordiv | 1,024 elements | 1,594.0 | 697.5 | 2.29× faster |
| operator.divmod | 3 elements | 612.5 | 268.0 | 2.29× faster |
| degrees | 3 elements | 228.1 | 99.7 | 2.29× faster |
| Output reuse: logical not | 8 × 3, float64 | 262.5 | 114.6 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,833.5 | 5,166.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,291.5 | 1,000.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 667.0 | 291.0 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 291.9 | 127.3 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,833.0 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,244.0 | 974.6 | 2.30× faster |
| atleast 1d | 3 elements | 161.7 | 70.2 | 2.30× faster |
| atleast 1d | 1,024 elements | 161.9 | 70.2 | 2.31× faster |
| integer divide | 1,024 elements, int64 | 1,580.3 | 684.5 | 2.31× faster |
| integer divmod | 3 elements, int64 | 599.2 | 259.2 | 2.31× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 254.1 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,584.9 | 684.5 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,791.0 | 5,084.0 | 2.32× faster |
| integer divmod | 1,024 elements, int64 | 2,234.3 | 962.2 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,375.0 | 4,895.5 | 2.32× faster |
| integer power | 3 elements, int64 | 255.4 | 109.9 | 2.32× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,167.0 | 1,792.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.5 | 4,937.5 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,056.2 | 5,600.0 | 2.33× faster |
| isfinite | 3 elements | 240.4 | 103.1 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 13,035.4 | 5,587.5 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| signbit | 3 elements | 231.2 | 99.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 292.0 | 125.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 292.0 | 125.0 | 2.34× faster |
| integer pow | 3 elements, int64 | 255.9 | 109.5 | 2.34× faster |
| vstack | 1,024 elements | 1,471.2 | 629.2 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,412.5 | 5,725.0 | 2.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,935.5 | 5,508.3 | 2.35× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 291.0 | 2.36× faster |
| isnan | 3 elements | 239.8 | 101.5 | 2.36× faster |
| copy | 3 elements | 280.2 | 118.5 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,595.7 | 674.2 | 2.37× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 395.5 | 167.0 | 2.37× faster |
| isinf | 3 elements | 239.4 | 101.0 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,708.5 | 4,937.5 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,917.0 | 3,750.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| arctan2 | 3 elements | 265.3 | 111.5 | 2.38× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.5 | 4,917.0 | 2.39× faster |
| interp.periodic | 1,024 elements | 22,000.6 | 9,207.9 | 2.39× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 106.3 | 2.39× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 417.0 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 312.5 | 2.40× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,270.8 | 529.2 | 2.40× faster |
| integer operator.invert | 1,024 elements, int64 | 432.0 | 179.8 | 2.40× faster |
| integer maximum | 3 elements, int64 | 255.2 | 106.0 | 2.41× faster |
| right shift | 3 elements | 252.8 | 105.0 | 2.41× faster |
| integer minimum | 3 elements, int64 | 256.0 | 106.3 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,210.5 | 916.7 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,958.5 | 3,709.0 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,375.0 | 4,708.5 | 2.42× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 4,708.0 | 2.42× faster |
| left shift | 3 elements | 255.9 | 105.9 | 2.42× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,562.5 | 3,542.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,584.0 | 1,895.5 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 263.0 | 108.6 | 2.42× faster |
| normalize | 1,024 elements | 1,466.9 | 605.3 | 2.42× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.0 | 292.0 | 2.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 687.5 | 2.42× faster |
| Arguments: std correction | 512 × 3, float64 | 13,508.4 | 5,566.6 | 2.43× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,395.8 | 575.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.5 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,667.0 | 1,917.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,566.7 | 5,568.7 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,045.8 | 429.2 | 2.44× faster |
| integer operator.add | 3 elements, int64 | 272.7 | 111.9 | 2.44× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,604.5 | 3,521.0 | 2.44× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,452.0 | 5,502.1 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 834.0 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.5 | 2.45× faster |
| reshape | 3 elements | 423.1 | 172.7 | 2.45× faster |
| copysign | 1,024 elements | 700.6 | 285.8 | 2.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| 3D vector component-wise division | pre-existing rows | 264.7 | 107.8 | 2.46× faster |
| transpose | 16 × 64 | 237.3 | 96.5 | 2.46× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 270.5 | 2.47× faster |
| transpose | 1 × 3 | 237.7 | 96.3 | 2.47× faster |
| arccos | 3 elements | 234.1 | 94.8 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| cos | 3 elements | 232.3 | 93.7 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 102.1 | 2.49× faster |
| square | 3 elements | 235.6 | 94.4 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,541.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 625.0 | 250.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 100.0 | 2.50× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 100.0 | 2.50× faster |
| unravel index | 3 elements | 467.3 | 186.9 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,395.5 | 958.0 | 2.50× faster |
| integer floor divide | 3 elements, int64 | 255.9 | 102.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| column stack | 1,024 elements | 1,868.1 | 746.5 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| hypot | 3 elements | 257.5 | 102.8 | 2.50× faster |
| Arguments: interp period | 512 elements | 9,477.1 | 3,783.3 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,270.5 | 2.51× faster |
| minimum | 3 elements | 259.9 | 103.6 | 2.51× faster |
| Arguments: tobytes order | 8 × 3, float64 | 266.7 | 106.3 | 2.51× faster |
| integer mod | 3 elements, int64 | 255.8 | 101.9 | 2.51× faster |
| integer remainder | 3 elements, int64 | 256.0 | 101.9 | 2.51× faster |
| tan | 3 elements | 235.0 | 93.5 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 268.8 | 106.8 | 2.52× faster |
| maximum | 3 elements | 260.5 | 103.5 | 2.52× faster |
| sin | 3 elements | 233.7 | 92.7 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,209.0 | 875.0 | 2.52× faster |
| logical not | 3 elements | 234.6 | 92.8 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 273.0 | 107.8 | 2.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,250.0 | 2.53× faster |
| squared distance | 1,024 elements | 970.8 | 382.7 | 2.54× faster |
| around.decimals | 1,024 elements | 1,967.9 | 775.6 | 2.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 229.5 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 2,333.0 | 2.55× faster |
| logical and | 3 elements | 260.1 | 102.2 | 2.55× faster |
| round.decimals | 1,024 elements | 1,979.4 | 777.1 | 2.55× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,229.5 | 875.0 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.0 | 2.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 256.3 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,225.0 | 870.8 | 2.56× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 425.0 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 265.8 | 103.8 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| integer negative | 3 elements, int64 | 228.6 | 89.2 | 2.56× faster |
| nonzero | 3 elements | 334.8 | 130.6 | 2.56× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| count nonzero | 3 elements | 168.5 | 65.6 | 2.57× faster |
| unique: return counts | 512 elements | 7,650.0 | 2,977.1 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,604.0 | 1,791.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,750.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| atleast 2d | 1,024 elements | 308.7 | 120.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 792.0 | 2.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 645.5 | 250.0 | 2.58× faster |
| integer positive | 3 elements, int64 | 230.4 | 89.2 | 2.58× faster |
| atleast 2d | 3 elements | 308.5 | 119.4 | 2.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,375.0 | 4,395.5 | 2.59× faster |
| bitwise and | 3 elements | 254.7 | 98.4 | 2.59× faster |
| bitwise invert | 3 elements | 228.0 | 88.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 654.1 | 252.1 | 2.59× faster |
| sign | 3 elements | 235.8 | 90.8 | 2.60× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.9 | 104.2 | 2.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,375.0 | 4,375.0 | 2.60× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,145.5 | 1,209.0 | 2.60× faster |
| bitwise or | 3 elements | 255.5 | 98.2 | 2.60× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.4 | 570.9 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,459.0 | 5,166.0 | 2.61× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 208.0 | 2.61× faster |
| positive | 3 elements | 233.0 | 89.2 | 2.61× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 916.0 | 2.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 654.2 | 250.0 | 2.62× faster |
| bitwise xor | 3 elements | 255.4 | 97.6 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,208.5 | 2.62× faster |
| Arguments: astype dtype | 8 × 3, float64 | 245.8 | 93.7 | 2.62× faster |
| linalg.norm | 1,024 elements | 813.8 | 310.2 | 2.62× faster |
| invert | 3 elements | 231.0 | 88.0 | 2.62× faster |
| bitwise not | 3 elements | 231.3 | 88.1 | 2.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,396.0 | 3,959.0 | 2.63× faster |
| result type | 1,024 elements | 134.3 | 51.1 | 2.63× faster |
| result type | 3 elements | 134.7 | 51.1 | 2.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,417.0 | 916.0 | 2.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 770.5 | 292.0 | 2.64× faster |
| Arguments: reshape copy | 8 × 3, float64 | 704.2 | 266.7 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,458.5 | 4,334.0 | 2.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,458.0 | 4,333.0 | 2.64× faster |
| isscalar | 1,024 elements | 469.0 | 177.3 | 2.65× faster |
| integer absolute | 3 elements, int64 | 231.6 | 87.5 | 2.65× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 225.0 | 2.65× faster |
| isscalar | 3 elements | 469.0 | 177.1 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,375.0 | 3,917.0 | 2.65× faster |
| integer abs | 3 elements, int64 | 231.0 | 87.2 | 2.65× faster |
| Output reuse: fmax | 8 × 3, float64 | 408.4 | 154.1 | 2.65× faster |
| operator.right shift | 3 elements | 267.0 | 100.6 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,062.5 | 3,791.0 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,254.2 | 1,979.1 | 2.65× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 139.6 | 2.66× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 4,417.0 | 2.66× faster |
| arcsin | 1,024 elements | 4,505.2 | 1,693.5 | 2.66× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 654.2 | 245.9 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| unravel index | 1,024 elements | 1,887.1 | 708.3 | 2.66× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.5 | 154.2 | 2.68× faster |
| searchsorted | 1,024 elements | 8,114.6 | 3,033.3 | 2.68× faster |
| operator.left shift | 3 elements | 268.4 | 100.3 | 2.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,729.0 | 4,375.0 | 2.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 792.0 | 2.68× faster |
| around.decimals | 3 elements | 1,425.2 | 530.2 | 2.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,083.5 | 3,750.0 | 2.69× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,459.0 | 5,000.0 | 2.69× faster |
| diag | 32 elements | 895.8 | 332.3 | 2.70× faster |
| integer power | 1,024 elements, int64 | 1,817.9 | 673.3 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,458.0 | 4,979.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.0 | 3,312.5 | 2.70× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 791.5 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,167.0 | 2.71× faster |
| flip | 3 elements | 269.4 | 99.2 | 2.72× faster |
| flip | 1,024 elements | 270.0 | 99.4 | 2.72× faster |
| integer equal | 3 elements, int64 | 257.3 | 94.7 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,041.0 | 4,792.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 150.0 | 2.72× faster |
| integer remainder | 1,024 elements, int64 | 1,836.4 | 674.4 | 2.72× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 625.0 | 229.5 | 2.72× faster |
| integer mod | 1,024 elements, int64 | 1,837.5 | 674.5 | 2.72× faster |
| integer pow | 1,024 elements, int64 | 1,817.7 | 667.1 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.3 | 2,479.1 | 2.73× faster |
| integer less | 3 elements, int64 | 257.9 | 94.6 | 2.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,917.0 | 3,270.5 | 2.73× faster |
| integer greater equal | 3 elements, int64 | 258.1 | 94.6 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 264.9 | 96.9 | 2.73× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.2 | 668.2 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.4 | 208.9 | 2.74× faster |
| integer not equal | 3 elements, int64 | 258.0 | 94.3 | 2.74× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 410.4 | 150.0 | 2.74× faster |
| column stack | 3 elements | 1,064.6 | 389.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.5 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 791.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,125.0 | 4,792.0 | 2.74× faster |
| integer less equal | 3 elements, int64 | 258.3 | 94.3 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 354.2 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,848.9 | 674.0 | 2.74× faster |
| pow | 3 elements | 272.2 | 99.2 | 2.74× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| power | 3 elements | 272.3 | 99.0 | 2.75× faster |
| integer greater | 3 elements, int64 | 258.9 | 94.1 | 2.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,812.5 | 4,292.0 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| sqrt | 3 elements | 226.0 | 82.0 | 2.76× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,625.0 | 3,125.0 | 2.76× faster |
| operator.floordiv | 3 elements | 268.3 | 97.1 | 2.76× faster |
| round.decimals | 3 elements | 1,440.0 | 520.8 | 2.76× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,470.8 | 531.3 | 2.77× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 270.5 | 2.77× faster |
| greater equal | 3 elements | 262.1 | 94.5 | 2.77× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,542.0 | 916.0 | 2.78× faster |
| less | 3 elements | 262.7 | 94.6 | 2.78× faster |
| equal | 3 elements | 262.7 | 94.5 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,714.5 | 616.7 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.6 | 616.7 | 2.78× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,833.0 | 4,250.0 | 2.78× faster |
| negative | 3 elements | 233.5 | 83.8 | 2.79× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 291.0 | 2.79× faster |
| less equal | 3 elements | 263.1 | 94.2 | 2.79× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,562.5 | 917.0 | 2.79× faster |
| bool | scalar 1,024 | 158.5 | 56.7 | 2.80× faster |
| greater | 3 elements | 263.1 | 94.0 | 2.80× faster |
| bool | scalar 3 | 158.7 | 56.7 | 2.80× faster |
| not equal | 3 elements | 264.0 | 94.3 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,250.0 | 2.80× faster |
| abs | 3 elements | 234.6 | 83.7 | 2.80× faster |
| ix  | 1,024 elements | 1,290.1 | 460.1 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,646.0 | 3,083.5 | 2.80× faster |
| vstack | 3 elements | 1,147.1 | 408.8 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 235.3 | 83.6 | 2.81× faster |
| absolute | 3 elements | 234.5 | 83.3 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 141.7 | 2.82× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 141.6 | 2.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,708.5 | 604.5 | 2.83× faster |
| Arguments: tobytes order | 512 × 3, float64 | 883.4 | 312.5 | 2.83× faster |
| 3D vector absolute value | pre-existing rows | 236.1 | 83.5 | 2.83× faster |
| Array method: max | 3 elements | 367.9 | 130.1 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.5 | 737.5 | 2.83× faster |
| diagonal | 1 × 3 | 403.5 | 142.5 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,406.3 | 495.8 | 2.84× faster |
| diagonal | 32 × 32 | 405.6 | 142.9 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 792.0 | 2.84× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 542.0 | 2.85× faster |
| Array method: astype | 1,024 elements | 653.6 | 229.6 | 2.85× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.2 | 545.8 | 2.85× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 541.0 | 2.85× faster |
| arange | 3 elements | 260.3 | 91.3 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,020.5 | 708.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.5 | 2.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,270.5 | 791.5 | 2.87× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,208.0 | 4,604.0 | 2.87× faster |
| integer operator.less | 3 elements, int64 | 271.7 | 94.6 | 2.87× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| floor divide | 1,024 elements | 5,159.1 | 1,792.4 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 666.0 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 272.3 | 94.6 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 709.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.8 | 94.7 | 2.88× faster |
| Arguments: bincount weights | 512 elements | 1,633.3 | 566.7 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 708.0 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.1 | 94.3 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 272.2 | 94.3 | 2.89× faster |
| operator.xor | 3 elements | 271.4 | 94.0 | 2.89× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,035.4 | 358.3 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 272.6 | 94.3 | 2.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 345.9 | 2.89× faster |
| integer operator.less equal | 3 elements, int64 | 273.0 | 94.4 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,292.0 | 792.0 | 2.89× faster |
| integer operator.greater | 3 elements, int64 | 272.4 | 94.0 | 2.90× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 833.0 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.7 | 81.9 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| integer operator.positive | 3 elements, int64 | 242.1 | 83.3 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 916.0 | 2.91× faster |
| take | 1,024 elements | 2,891.3 | 992.7 | 2.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,917.0 | 1,000.0 | 2.92× faster |
| stack | 1,024 elements | 1,587.8 | 544.2 | 2.92× faster |
| integer operator.negative | 3 elements, int64 | 240.2 | 82.3 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,500.0 | 4,625.0 | 2.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 812.5 | 2.92× faster |
| matmul | 1,024 elements | 653.1 | 223.3 | 2.92× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 541.5 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,437.5 | 833.0 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 243.9 | 83.3 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,521.0 | 2.93× faster |
| 3D vector unary plus | pre-existing rows | 245.9 | 83.9 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,833.0 | 4,375.0 | 2.93× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,106.2 | 2,762.5 | 2.93× faster |
| squeeze | 1 × 3 | 193.7 | 66.0 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,450.0 | 1,175.0 | 2.94× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 618.7 | 2.94× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 291.0 | 2.94× faster |
| Output reuse: add | 8 × 3, float64 | 404.1 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 792.0 | 2.95× faster |
| ix  | 3 elements | 1,291.3 | 438.2 | 2.95× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,334.0 | 792.0 | 2.95× faster |
| Array method: min | 3 elements | 368.9 | 125.1 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.5 | 875.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,875.0 | 4,354.5 | 2.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 950.0 | 320.8 | 2.96× faster |
| ceil | 3 elements | 230.1 | 77.7 | 2.96× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 520.5 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,458.0 | 4,542.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,121.9 | 1,723.5 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,125.0 | 4,416.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,125.0 | 4,416.0 | 2.97× faster |
| integer operator.invert | 3 elements, int64 | 242.4 | 81.2 | 2.99× faster |
| diag | 3 elements | 642.7 | 215.2 | 2.99× faster |
| fliplr | 1,024 elements | 228.7 | 76.5 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 625.0 | 209.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| floor | 3 elements | 232.7 | 77.7 | 2.99× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 667.0 | 3.00× faster |
| fliplr | 3 elements | 230.0 | 76.7 | 3.00× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,833.5 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| Arguments: index range | 8 × 3, float64 | 1,283.3 | 427.1 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 625.0 | 208.0 | 3.00× faster |
| diff | 1,024 elements | 1,315.0 | 436.9 | 3.01× faster |
| array | 1,024 elements | 20,038.5 | 6,655.8 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| dot | 1,024 elements | 509.7 | 169.1 | 3.01× faster |
| integer operator.absolute | 3 elements, int64 | 241.8 | 80.2 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 666.6 | 220.8 | 3.02× faster |
| determinant | 32 × 32 | 4,821.8 | 1,592.8 | 3.03× faster |
| linalg.det | 32 × 32 | 4,824.0 | 1,592.5 | 3.03× faster |
| add | 3 elements | 257.8 | 85.0 | 3.03× faster |
| array equiv | 3 elements | 911.2 | 300.4 | 3.03× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 745.8 | 245.8 | 3.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,716.7 | 1,554.1 | 3.04× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,770.5 | 583.0 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 545.8 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,647.9 | 541.7 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,056.2 | 3,943.7 | 3.06× faster |
| Output reuse: maximum | 8 × 3, float64 | 414.6 | 135.4 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 625.0 | 3.07× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,604.5 | 3,125.0 | 3.07× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 583.0 | 3.07× faster |
| Output reuse: round | 512 × 3, float64 | 808.3 | 262.5 | 3.08× faster |
| random.rand | 3 elements | 344.0 | 111.7 | 3.08× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| broadcast arrays | 1,024 elements | 751.3 | 243.5 | 3.09× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 1,458.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 958.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 958.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 412.5 | 133.4 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.3 | 3.10× faster |
| eye | 32 × 32 | 984.4 | 317.3 | 3.10× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,958.0 | 3,208.0 | 3.10× faster |
| broadcast arrays | 3 elements | 752.9 | 242.5 | 3.10× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 256.2 | 3.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,395.5 | 770.5 | 3.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 997.9 | 320.8 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,084.0 | 667.0 | 3.12× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,604.5 | 833.5 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 916.5 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.0 | 583.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 712.5 | 3.15× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 291.0 | 3.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,895.5 | 917.0 | 3.16× faster |
| Arguments: ones like shape | 512 × 3, float64 | 987.5 | 312.5 | 3.16× faster |
| inner | 1,024 elements | 608.8 | 192.5 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 250.0 | 3.16× faster |
| in-place power | 1,024 elements | 791.0 | 250.0 | 3.16× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,162.5 | 683.3 | 3.16× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 875.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,177.0 | 687.5 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,274.6 | 717.5 | 3.17× faster |
| distance | 1,024 elements | 1,303.8 | 411.2 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,258.3 | 1,970.8 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,979.5 | 937.5 | 3.18× faster |
| sort | 3 elements, non-monotonic | 517.5 | 162.7 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 917.0 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 322.3 | 101.3 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.0 | 458.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 667.0 | 3.19× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 956.3 | 300.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,166.0 | 2,875.0 | 3.19× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| frombuffer.offset | 3 elements | 322.7 | 101.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 7,566.7 | 2,364.6 | 3.20× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 937.5 | 3.20× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 625.0 | 3.20× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 312.5 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,270.5 | 4,145.5 | 3.20× faster |
| Array method: prod | 3 elements | 446.9 | 139.6 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,285.4 | 1,025.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise or | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise xor | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| equal | 1,024 elements | 667.5 | 207.9 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 583.0 | 3.22× faster |
| less | 1,024 elements | 667.7 | 207.6 | 3.22× faster |
| greater | 1,024 elements | 667.5 | 207.5 | 3.22× faster |
| not equal | 1,024 elements | 668.5 | 207.8 | 3.22× faster |
| greater equal | 1,024 elements | 667.6 | 207.5 | 3.22× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 854.5 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,834.0 | 3.22× faster |
| less equal | 1,024 elements | 668.2 | 207.5 | 3.22× faster |
| subtract | 3 elements | 255.3 | 79.2 | 3.22× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.5 | 4,084.0 | 3.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,131.3 | 350.0 | 3.23× faster |
| logical xor | 1,024 elements | 970.0 | 299.9 | 3.23× faster |
| 3D vector negation | pre-existing rows | 246.2 | 76.0 | 3.24× faster |
| multiply | 3 elements | 258.3 | 79.6 | 3.24× faster |
| 2D vector negation | pre-existing rows | 246.6 | 75.9 | 3.25× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 812.5 | 250.0 | 3.25× faster |
| squared length | 1,024 elements | 521.6 | 160.4 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 3,958.0 | 3.25× faster |
| flatnonzero | 3 elements | 580.0 | 178.1 | 3.26× faster |
| positive | 1,024 elements | 633.9 | 194.6 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 562.5 | 3.26× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 225.0 | 3.26× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,662.5 | 816.7 | 3.26× faster |
| moveaxis | 1 × 3 | 1,550.6 | 475.6 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,916.0 | 3,958.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 625.0 | 3.27× faster |
| moveaxis | 16 × 64 | 1,559.6 | 476.7 | 3.27× faster |
| cumprod | 1,024 elements | 4,475.4 | 1,365.3 | 3.28× faster |
| hstack | 1,024 elements | 1,153.8 | 351.7 | 3.28× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,012.5 | 308.4 | 3.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,916.0 | 2,708.0 | 3.29× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,262.5 | 383.4 | 3.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,162.5 | 1,562.5 | 3.30× faster |
| int64 | scalar 1,024 | 181.9 | 55.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| int64 | scalar 3 | 182.7 | 55.2 | 3.31× faster |
| count nonzero | 1,024 elements | 513.1 | 155.0 | 3.31× faster |
| Output reuse: clip | 8 × 3, float64 | 1,214.6 | 366.6 | 3.31× faster |
| intp | scalar 3 | 182.5 | 55.0 | 3.32× faster |
| intp | scalar 1,024 | 182.5 | 55.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| array equiv | 1,024 elements | 1,371.3 | 411.9 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 250.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.5 | 125.0 | 3.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 125.0 | 3.34× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 125.0 | 3.34× faster |
| all | 1,024 elements | 1,461.6 | 437.2 | 3.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,208.5 | 959.0 | 3.35× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,209.0 | 959.0 | 3.35× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| Array protocol: repr | 1,024 int64 elements | 14,267.3 | 4,261.0 | 3.35× faster |
| 3D vector addition | pre-existing rows | 274.3 | 81.9 | 3.35× faster |
| full | 1,024 elements | 625.6 | 186.7 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,133.4 | 337.5 | 3.36× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,229.5 | 958.5 | 3.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,229.5 | 958.0 | 3.37× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 542.0 | 3.38× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,833.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,834.0 | 542.0 | 3.38× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| array equal | 3 elements | 779.2 | 229.8 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 958.0 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,722.9 | 1,391.6 | 3.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 583.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 208.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,083.5 | 1,791.5 | 3.40× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 208.5 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 709.0 | 208.5 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,104.5 | 1,791.0 | 3.41× faster |
| rollaxis | 1 × 3 | 387.9 | 113.8 | 3.41× faster |
| rollaxis | 16 × 64 | 386.9 | 113.5 | 3.41× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,181.2 | 345.8 | 3.42× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.9 | 650.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| eye | 2 × 2 | 675.0 | 196.9 | 3.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 875.0 | 3.43× faster |
| 2D vector addition | pre-existing rows | 275.0 | 80.2 | 3.43× faster |
| Array method: prod | 1,024 elements | 1,752.7 | 509.6 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,537.5 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,042.0 | 1,750.0 | 3.45× faster |
| diff | 3 elements | 1,115.2 | 322.1 | 3.46× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,062.5 | 1,750.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,895.5 | 2,854.5 | 3.47× faster |
| vecdot | 1,024 elements | 636.9 | 183.7 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,791.5 | 1,666.5 | 3.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.2 | 216.7 | 3.48× faster |
| logical or | 1,024 elements | 1,055.7 | 303.3 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,729.5 | 1,645.5 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| trace | 32 × 32 | 695.0 | 199.0 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,895.5 | 542.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 583.5 | 3.50× faster |
| operator.matmul | 1,024 elements | 677.9 | 193.5 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| 3D vector subtraction | pre-existing rows | 270.2 | 77.0 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 1,525.0 | 433.4 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,979.5 | 562.5 | 3.52× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,729.5 | 1,625.0 | 3.53× faster |
| full like | 1,024 elements | 746.5 | 211.7 | 3.53× faster |
| Array protocol: iter | 3 int64 elements | 421.4 | 119.5 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.5 | 1,250.0 | 3.53× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.8 | 281.2 | 3.53× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,917.0 | 542.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,417.9 | 1,813.3 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 887.5 | 250.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 833.0 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 187.5 | 3.55× faster |
| 2D vector subtraction | pre-existing rows | 268.2 | 75.4 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,354.5 | 1,500.0 | 3.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,979.5 | 833.0 | 3.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,834.0 | 791.0 | 3.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,208.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,291.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,687.5 | 1,584.0 | 3.59× faster |
| divmod | 3 elements | 615.1 | 171.1 | 3.59× faster |
| Array method: any | 3 elements | 732.9 | 203.8 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.5 | 3.60× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.7 | 76.5 | 3.60× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,479.5 | 1,791.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,864.6 | 6,595.8 | 3.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,727.0 | 1,306.3 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| array equal | 1,024 elements | 1,242.1 | 342.9 | 3.62× faster |
| where | 1,024 elements | 1,054.4 | 290.9 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,143.8 | 1,970.8 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,750.0 | 1,583.5 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,141.7 | 1,966.7 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 635.5 | 175.0 | 3.63× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,816.6 | 500.0 | 3.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.0 | 1,770.5 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 709.0 | 3.64× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.4 | 75.3 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,941.7 | 6,568.7 | 3.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 834.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,537.5 | 420.8 | 3.65× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 2,375.0 | 3.66× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 125.0 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.5 | 1,000.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,708.0 | 2,375.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 262.5 | 3.67× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,812.5 | 1,584.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,437.5 | 1,750.0 | 3.68× faster |
| Output reuse: hypot | 8 × 3, float64 | 452.1 | 122.9 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,645.8 | 1,804.2 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,691.6 | 458.3 | 3.69× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,771.0 | 1,562.5 | 3.69× faster |
| trace | 1 × 3 | 680.4 | 184.2 | 3.69× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.0 | 2,875.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,854.0 | 1,583.0 | 3.70× faster |
| Arguments: index tuple | 8 × 3, float64 | 975.0 | 262.5 | 3.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,416.0 | 1,458.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,402.1 | 6,560.4 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 541.5 | 145.5 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 916.0 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,452.1 | 6,539.5 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,583.0 | 958.0 | 3.74× faster |
| Output reuse: less | 8 × 3, float64 | 420.9 | 112.5 | 3.74× faster |
| Output reuse: greater | 8 × 3, float64 | 420.9 | 112.5 | 3.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 833.0 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,417.0 | 1,709.0 | 3.75× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 806.3 | 214.6 | 3.76× faster |
| Output reuse: equal | 8 × 3, float64 | 422.9 | 112.5 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 709.0 | 3.76× faster |
| identity | 32 × 32 | 1,235.2 | 327.7 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.5 | 3.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 584.0 | 3.78× faster |
| repeat | 1,024 elements | 1,279.6 | 338.3 | 3.78× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 583.0 | 3.79× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 583.0 | 3.79× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.0 | 583.0 | 3.79× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 208.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 417.0 | 3.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 834.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,072.9 | 6,593.7 | 3.80× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 808.3 | 212.5 | 3.80× faster |
| Output reuse: not equal | 8 × 3, float64 | 420.9 | 110.4 | 3.81× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 508.2 | 133.2 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,468.8 | 1,433.3 | 3.82× faster |
| stack | 3 elements | 1,227.1 | 321.5 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,458.3 | 1,429.2 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 458.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,417.0 | 1,417.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,229.0 | 583.0 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,252.1 | 6,600.0 | 3.83× faster |
| take | 3 elements | 590.0 | 154.0 | 3.83× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 812.5 | 3.85× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,604.5 | 416.0 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.7 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,429.2 | 6,591.6 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.5 | 916.5 | 3.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,125.0 | 1,583.0 | 3.87× faster |
| isneginf | 1,024 elements | 1,147.9 | 296.0 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,292.0 | 333.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,145.5 | 1,583.0 | 3.88× faster |
| Output reuse: less equal | 8 × 3, float64 | 420.9 | 108.4 | 3.88× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.9 | 108.4 | 3.88× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,708.0 | 2,500.0 | 3.88× faster |
| ones | 1,024 elements | 713.9 | 183.8 | 3.88× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,614.6 | 6,566.7 | 3.90× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,625.0 | 416.5 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 2,500.0 | 3.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,708.0 | 1,458.0 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 523.4 | 133.6 | 3.92× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.5 | 404.2 | 3.93× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.2 | 135.5 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 528.8 | 134.4 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,750.0 | 1,458.5 | 3.94× faster |
| expand dims | 1,024 elements | 917.7 | 232.7 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,458.5 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,041.0 | 3.96× faster |
| Output reuse: not equal | 512 × 3, float64 | 975.0 | 245.8 | 3.97× faster |
| Arguments: searchsorted right | 8 elements | 645.8 | 162.5 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,112.5 | 1,537.5 | 3.98× faster |
| round | 1,024 elements | 770.1 | 193.7 | 3.98× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,658.4 | 416.7 | 3.98× faster |
| expand dims | 3 elements | 923.8 | 232.1 | 3.98× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,145.5 | 1,542.0 | 3.99× faster |
| broadcast shapes | 1,024 elements | 749.6 | 187.9 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 167.0 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.5 | 542.0 | 4.00× faster |
| integer true divide | 3 elements, int64 | 534.5 | 133.7 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 125.0 | 4.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise or | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| around | 1,024 elements | 807.3 | 201.7 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.5 | 166.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,334.0 | 333.0 | 4.01× faster |
| broadcast shapes | 3 elements | 749.6 | 186.9 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 666.5 | 166.0 | 4.02× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,208.5 | 2,041.0 | 4.02× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.8 | 112.5 | 4.02× faster |
| ravel multi index | 3 elements | 600.6 | 149.2 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,208.0 | 1,542.0 | 4.03× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.9 | 135.7 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 551.5 | 136.6 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.4 | 200.0 | 4.04× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 523.4 | 129.3 | 4.05× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,542.0 | 875.0 | 4.05× faster |
| integer divide | 3 elements, int64 | 540.9 | 133.6 | 4.05× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.4 | 131.6 | 4.05× faster |
| 3D vector addition | indexed row, tuple as left operand | 553.4 | 136.5 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 708.0 | 4.06× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,541.5 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| 2D vector addition | indexed row, tuple as right operand | 531.0 | 129.9 | 4.09× faster |
| ptp | 1,024 elements | 1,515.4 | 370.6 | 4.09× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 517.6 | 126.3 | 4.10× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 530.0 | 129.0 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,662.5 | 404.1 | 4.11× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,150.0 | 279.2 | 4.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,334.0 | 1,292.0 | 4.13× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 687.5 | 166.0 | 4.14× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.4 | 133.5 | 4.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,375.0 | 2,500.0 | 4.15× faster |
| argmax | 1,024 elements | 1,300.8 | 313.3 | 4.15× faster |
| fromiter | 1,024 elements | 11,810.6 | 2,834.4 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,636.2 | 4,709.3 | 4.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,395.5 | 1,292.0 | 4.18× faster |
| cumsum | 1,024 elements | 4,460.0 | 1,064.8 | 4.19× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.2 | 197.9 | 4.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.2 | 130.5 | 4.19× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 541.8 | 128.9 | 4.20× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 472.9 | 112.5 | 4.20× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,687.5 | 875.0 | 4.21× faster |
| Array method: sum | 3 elements | 372.5 | 88.3 | 4.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| interp.unordered | 3 elements | 496.9 | 117.5 | 4.23× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,708.0 | 875.0 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,404.2 | 331.2 | 4.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 334.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.5 | 167.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,239.5 | 762.5 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,385.4 | 795.9 | 4.25× faster |
| Output reuse: equal | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| Output reuse: greater | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.0 | 130.2 | 4.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,458.0 | 4.26× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 483.4 | 4.26× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 479.2 | 112.5 | 4.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.5 | 459.0 | 4.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,116.7 | 495.9 | 4.27× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,256.2 | 762.5 | 4.27× faster |
| Output reuse: greater equal | 512 × 3, float64 | 979.1 | 229.2 | 4.27× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 481.3 | 112.5 | 4.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 584.0 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 793.8 | 185.4 | 4.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 875.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 583.0 | 4.29× faster |
| array split | 1,024 elements | 3,500.2 | 816.0 | 4.29× faster |
| Array protocol: iter | 1,024 int64 elements | 19,853.7 | 4,627.4 | 4.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 895.5 | 208.0 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 541.5 | 4.31× faster |
| identity | 2 × 2 | 914.2 | 211.9 | 4.31× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| Array method: mean | 1,024 elements | 1,391.3 | 321.5 | 4.33× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,154.2 | 266.7 | 4.33× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 125.0 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,625.5 | 834.0 | 4.35× faster |
| bincount | 1,024 elements | 1,548.5 | 356.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,542.0 | 584.0 | 4.35× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,542.0 | 583.0 | 4.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,162.5 | 266.6 | 4.36× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,058.3 | 470.9 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 548.4 | 125.4 | 4.37× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 541.0 | 4.39× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 137.5 | 4.39× faster |
| interp | 3 elements | 496.2 | 112.9 | 4.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| meshgrid | two 3-element vectors | 5,863.1 | 1,331.9 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,177.0 | 947.9 | 4.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,125.0 | 709.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| split | 1,024 elements | 3,849.2 | 871.2 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 334.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,291.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 562.5 | 4.44× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,709.0 | 834.0 | 4.45× faster |
| 2D vector addition | existing row, tuple as right operand | 457.3 | 102.5 | 4.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 708.0 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,943.7 | 1,104.1 | 4.48× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 604.5 | 4.48× faster |
| 2D vector subtraction | existing row, tuple as right operand | 451.2 | 100.5 | 4.49× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 334.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,312.5 | 292.0 | 4.49× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,312.5 | 292.0 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 667.0 | 4.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 666.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,312.5 | 291.0 | 4.51× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,542.0 | 562.5 | 4.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,709.0 | 1,042.0 | 4.52× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.5 | 708.0 | 4.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.5 | 625.0 | 4.53× faster |
| array split | 3 elements | 3,042.7 | 667.9 | 4.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,042.0 | 4.56× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,333.0 | 292.0 | 4.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 459.3 | 100.6 | 4.57× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 584.0 | 4.57× faster |
| broadcast to | 3 elements | 1,384.4 | 302.7 | 4.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 583.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,388.7 | 303.5 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.0 | 500.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 500.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 145.5 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 145.5 | 4.58× faster |
| prod | 1,024 elements | 2,155.2 | 469.6 | 4.59× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 312.5 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,500.0 | 542.0 | 4.61× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,083.0 | 667.0 | 4.62× faster |
| 2D vector addition | existing row, tuple as left operand | 460.3 | 99.5 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,083.5 | 666.5 | 4.63× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,125.0 | 459.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,084.0 | 666.0 | 4.63× faster |
| indices | 32 × 32 | 2,057.3 | 443.8 | 4.64× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,708.5 | 584.0 | 4.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,354.5 | 292.0 | 4.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D vector subtraction | existing row, tuple as left operand | 454.5 | 97.8 | 4.65× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.8 | 95.8 | 4.65× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,354.5 | 291.0 | 4.65× faster |
| full | 3 elements | 469.8 | 100.8 | 4.66× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 312.5 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 444.3 | 95.2 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 312.5 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,125.0 | 2,167.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,795.8 | 1,454.1 | 4.67× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 583.0 | 4.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,127.1 | 454.2 | 4.68× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,125.0 | 667.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,541.0 | 542.0 | 4.69× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 455.9 | 97.2 | 4.69× faster |
| split | 3 elements | 3,375.0 | 719.4 | 4.69× faster |
| 3D vector addition | existing row, tuple as right operand | 481.3 | 102.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,750.0 | 583.5 | 4.71× faster |
| ones like | 1,024 elements | 855.4 | 181.5 | 4.71× faster |
| where | 3 elements | 524.8 | 111.3 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 583.0 | 4.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,114.6 | 448.0 | 4.72× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,579.2 | 545.9 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,250.0 | 475.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| full like | 3 elements | 576.9 | 121.5 | 4.75× faster |
| 3D vector subtraction | existing row, tuple as right operand | 476.0 | 100.1 | 4.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,566.7 | 329.2 | 4.76× faster |
| matmul | 3 elements | 515.3 | 107.9 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,716.6 | 6,850.0 | 4.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 750.0 | 4.78× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,395.5 | 292.0 | 4.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 584.0 | 4.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,396.0 | 917.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,396.0 | 291.0 | 4.80× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 3D vector subtraction | existing row, tuple as left operand | 478.9 | 99.6 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,345.8 | 279.2 | 4.82× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 471.0 | 97.6 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,417.0 | 292.0 | 4.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 708.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 3D vector addition | existing row, tuple as left operand | 484.4 | 99.7 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,833.0 | 583.0 | 4.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 750.0 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 481.1 | 98.9 | 4.86× faster |
| sum | 1,024 elements | 1,044.9 | 214.6 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.9 | 99.3 | 4.87× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,893.7 | 1,004.2 | 4.87× faster |
| vecdot | 3 elements | 472.7 | 96.7 | 4.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 583.0 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 166.7 | 4.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,354.5 | 479.5 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,875.0 | 583.4 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 468.0 | 94.8 | 4.94× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| zeros like: dtype=int | 512 elements | 825.0 | 166.7 | 4.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,166.0 | 437.5 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,879.2 | 581.3 | 4.95× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,687.5 | 541.5 | 4.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,800.0 | 362.5 | 4.97× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,818.7 | 566.7 | 4.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,562.5 | 917.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 583.5 | 5.00× faster |
| zeros like | 1,024 elements | 822.0 | 164.4 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 541.5 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 541.5 | 5.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 583.0 | 5.00× faster |
| mod | 1,024 elements | 5,224.3 | 1,041.8 | 5.01× faster |
| amax | 1,024 elements | 908.0 | 180.4 | 5.03× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 542.0 | 5.04× faster |
| remainder | 1,024 elements | 5,248.6 | 1,041.7 | 5.04× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,416.0 | 479.5 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,693.7 | 5,889.6 | 5.04× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 584.0 | 5.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,646.0 | 917.0 | 5.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,479.5 | 292.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 625.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,542.0 | 895.5 | 5.07× faster |
| repeat | 3 elements | 574.8 | 113.3 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 614.5 | 120.9 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,459.0 | 875.0 | 5.10× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 792.0 | 5.10× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,000.0 | 1,958.0 | 5.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 375.0 | 5.11× faster |
| amin | 1,024 elements | 919.1 | 179.5 | 5.12× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,268.8 | 441.7 | 5.14× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,708.0 | 916.5 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,650.0 | 320.9 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,146.0 | 417.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,292.0 | 250.0 | 5.17× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 917.0 | 5.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,310.5 | 5,845.8 | 5.19× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,542.0 | 875.0 | 5.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,458.0 | 666.0 | 5.19× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,041.5 | 584.0 | 5.21× faster |
| Arguments: take clip | 512 × 3, float64 | 4,454.1 | 854.2 | 5.21× faster |
| integer operator.matmul | 3 elements, int64 | 497.5 | 95.4 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 375.0 | 5.22× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 291.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 270.5 | 5.23× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 785.5 | 150.0 | 5.24× faster |
| Output reuse: stack | 512 × 3, float64 | 6,133.3 | 1,170.8 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 300.9 | 57.4 | 5.24× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,062.5 | 584.0 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,083.5 | 1,917.0 | 5.26× faster |
| clip | 1,024 elements | 1,882.9 | 357.3 | 5.27× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 291.0 | 5.30× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 542.0 | 5.30× faster |
| flatnonzero | 1,024 elements | 2,630.8 | 494.4 | 5.32× faster |
| Array method: all | 3 elements | 656.2 | 123.2 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,334.0 | 437.5 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,520.9 | 283.3 | 5.37× faster |
| nonzero | 1,024 elements | 2,399.0 | 446.7 | 5.37× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,625.0 | 1,791.0 | 5.37× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,292.0 | 604.5 | 5.45× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,417.0 | 625.0 | 5.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 625.0 | 5.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,792.0 | 1,791.0 | 5.47× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,506.3 | 275.0 | 5.48× faster |
| zeros like: dtype=bool | 8 elements | 708.4 | 129.2 | 5.48× faster |
| random.randint | 1,024 elements | 8,412.1 | 1,532.3 | 5.49× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,292.0 | 417.0 | 5.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 792.0 | 5.50× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,429.2 | 441.7 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.4 | 137.5 | 5.52× faster |
| Array method: any | 1,024 elements | 1,123.3 | 203.5 | 5.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 129.1 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,527.1 | 275.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,614.0 | 648.8 | 5.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,020.5 | 541.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,958.5 | 708.0 | 5.59× faster |
| linspace: dtype=float64 | 512 samples | 3,008.4 | 537.5 | 5.60× faster |
| zeros like: dtype=int | 8 elements | 725.0 | 129.1 | 5.62× faster |
| interp.unordered | 1,024 elements | 52,078.5 | 9,267.7 | 5.62× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,520.5 | 270.5 | 5.62× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,416.0 | 250.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,375.0 | 417.0 | 5.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,391.6 | 766.7 | 5.73× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,845.8 | 495.8 | 5.74× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,437.5 | 250.0 | 5.75× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,437.5 | 250.0 | 5.75× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,743.7 | 650.0 | 5.76× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,562.5 | 1,833.0 | 5.76× faster |
| degrees | 1,024 elements | 1,272.4 | 220.7 | 5.77× faster |
| Output reuse: amin | 512 × 3, float64 | 6,635.4 | 1,150.0 | 5.77× faster |
| fabs | 1,024 elements | 1,284.6 | 222.5 | 5.77× faster |
| rad2deg | 1,024 elements | 1,272.6 | 220.1 | 5.78× faster |
| radians | 1,024 elements | 1,272.3 | 220.0 | 5.78× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.5 | 200.0 | 5.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,068.7 | 1,212.5 | 5.83× faster |
| tile | 1,024 elements | 1,891.5 | 323.7 | 5.84× faster |
| deg2rad | 1,024 elements | 1,272.5 | 216.7 | 5.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 667.0 | 5.87× faster |
| argmax | 3 elements | 615.6 | 104.8 | 5.87× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| argmin | 3 elements | 616.0 | 104.4 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,360.5 | 400.0 | 5.90× faster |
| searchsorted | 3 elements | 569.2 | 96.3 | 5.91× faster |
| argwhere | 1,024 elements | 3,745.4 | 633.5 | 5.91× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.5 | 500.0 | 5.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,209.0 | 541.0 | 5.93× faster |
| Array method: mean | 3 elements | 1,190.2 | 200.2 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 229.5 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 417.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,204.1 | 200.0 | 6.02× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,185.4 | 362.5 | 6.03× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 366.7 | 6.03× faster |
| unique: return index | 512 elements | 13,666.7 | 2,262.5 | 6.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,521.0 | 417.0 | 6.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,791.5 | 792.0 | 6.05× faster |
| inner | 3 elements | 466.5 | 76.9 | 6.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,558.3 | 420.8 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| around | 3 elements | 616.5 | 100.6 | 6.13× faster |
| operator.matmul | 3 elements | 518.5 | 84.6 | 6.13× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,764.6 | 287.5 | 6.14× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 952.0 | 154.2 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.5 | 417.0 | 6.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 208.5 | 6.20× faster |
| Output reuse: radians | 512 × 3, float64 | 1,762.5 | 283.3 | 6.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,102.1 | 177.1 | 6.22× faster |
| Output reuse: prod | 8 × 3, float64 | 1,141.7 | 183.3 | 6.23× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,329.2 | 533.4 | 6.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 479.5 | 6.26× faster |
| hstack | 3 elements | 838.8 | 134.0 | 6.26× faster |
| argsort | 3 elements, non-monotonic | 713.3 | 113.7 | 6.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,167.0 | 500.0 | 6.33× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,916.0 | 458.0 | 6.37× faster |
| Output reuse: amax | 8 × 3, float64 | 1,225.0 | 191.7 | 6.39× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 417.0 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,666.5 | 416.0 | 6.41× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,083.0 | 792.0 | 6.42× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,352.1 | 6.42× faster |
| mean | 1,024 elements | 1,579.0 | 244.8 | 6.45× faster |
| linspace: dtype=int64 | 512 samples | 3,750.0 | 581.3 | 6.45× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 458.0 | 6.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 500.0 | 6.46× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 625.0 | 6.47× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,125.0 | 792.0 | 6.47× faster |
| diagflat | 32 elements | 2,457.3 | 378.1 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 254.2 | 6.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,729.0 | 416.0 | 6.56× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 209.0 | 6.58× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,591.7 | 845.9 | 6.61× faster |
| 3D vector dot product | pre-existing rows | 365.4 | 55.2 | 6.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 458.0 | 6.64× faster |
| unique: return index | 8 elements | 2,641.7 | 395.8 | 6.67× faster |
| dot | 3 elements | 367.1 | 55.0 | 6.67× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,854.1 | 1,175.0 | 6.68× faster |
| 2D vector dot product | pre-existing rows | 365.0 | 54.6 | 6.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 458.0 | 6.69× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.0 | 6.71× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,223.0 | 777.1 | 6.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,154.2 | 170.8 | 6.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 933.3 | 137.5 | 6.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,495.8 | 658.3 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 170.8 | 6.83× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 179.2 | 6.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,854.5 | 417.0 | 6.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 941.7 | 137.5 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: take | 8 × 3, float64 | 1,029.2 | 150.0 | 6.86× faster |
| ones | 3 elements | 551.0 | 80.2 | 6.87× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,437.5 | 209.0 | 6.88× faster |
| Arguments: unique options | 512 elements | 20,279.1 | 2,945.9 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 417.0 | 6.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,527.1 | 1,816.7 | 6.90× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,167.0 | 458.5 | 6.91× faster |
| round | 3 elements | 588.3 | 84.4 | 6.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,459.0 | 209.0 | 6.98× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 667.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,243.8 | 1,748.0 | 7.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.0 | 7.01× faster |
| ones like | 3 elements | 687.7 | 98.1 | 7.01× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,489.6 | 354.2 | 7.03× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,762.5 | 250.0 | 7.05× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,316.7 | 1,745.8 | 7.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 459.0 | 7.08× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,668.8 | 1,362.5 | 7.10× faster |
| squared length | 3 elements | 383.5 | 53.6 | 7.15× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,583.0 | 500.0 | 7.17× faster |
| linspace: dtype=bool | 512 samples | 3,379.2 | 470.8 | 7.18× faster |
| 3D vector squared length | pre-existing rows | 384.8 | 53.6 | 7.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,083.0 | 708.0 | 7.18× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,456.3 | 341.7 | 7.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,104.5 | 708.0 | 7.21× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| argmin | 1,024 elements | 1,302.9 | 180.4 | 7.22× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.2 | 300.0 | 7.26× faster |
| 2D vector squared length | pre-existing rows | 385.7 | 53.0 | 7.28× faster |
| outer | 3 elements | 1,081.2 | 147.5 | 7.33× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 129.2 | 7.35× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,039.6 | 6,795.8 | 7.36× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,541.0 | 208.0 | 7.41× faster |
| linspace: dtype=float64 | 8 samples | 2,564.6 | 345.8 | 7.42× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,792.0 | 1,584.0 | 7.44× faster |
| ptp | 3 elements | 1,298.3 | 174.0 | 7.46× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,835.4 | 379.2 | 7.48× faster |
| isposinf | 1,024 elements | 1,461.7 | 195.4 | 7.48× faster |
| allclose | 1,024 elements | 10,667.7 | 1,424.4 | 7.49× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.1 | 200.0 | 7.52× faster |
| linspace: dtype=int64 | 8 samples | 2,979.1 | 395.8 | 7.53× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 458.0 | 7.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,520.8 | 200.0 | 7.60× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.2 | 125.0 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 458.0 | 7.64× faster |
| cumsum | 3 elements | 844.8 | 109.8 | 7.69× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,292.0 | 687.5 | 7.70× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,209.0 | 416.0 | 7.71× faster |
| Array protocol: contains | 1,024 int64 elements | 1,151.5 | 149.1 | 7.72× faster |
| nansum | 1,024 elements, finite/NaN | 4,129.4 | 532.3 | 7.76× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 416.0 | 7.81× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 250.0 | 7.83× faster |
| Arguments: interp period | 8 elements | 5,564.6 | 704.2 | 7.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 458.0 | 7.91× faster |
| unique: return index, return counts, return inverse | 512 elements | 21,304.2 | 2,683.3 | 7.94× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,979.5 | 375.0 | 7.95× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 250.0 | 8.00× faster |
| isneginf | 3 elements | 787.7 | 97.9 | 8.05× faster |
| squared distance | 3 elements | 618.0 | 76.8 | 8.05× faster |
| prod | 3 elements | 838.3 | 104.0 | 8.06× faster |
| outer | 1,024 elements | 8,663.8 | 1,070.0 | 8.10× faster |
| linspace: endpoint=False | 512 samples | 2,639.6 | 325.0 | 8.12× faster |
| Output reuse: isneginf | 8 × 3, float64 | 816.6 | 100.0 | 8.17× faster |
| diagflat | 3 elements | 2,148.1 | 262.7 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 631.2 | 76.9 | 8.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,084.0 | 375.0 | 8.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 977.1 | 118.8 | 8.22× faster |
| random.uniform | 3 elements | 1,084.6 | 131.5 | 8.25× faster |
| linspace: retstep=True | 512 samples | 2,845.8 | 343.8 | 8.28× faster |
| var | 1,024 elements | 5,196.9 | 627.5 | 8.28× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,622.9 | 195.8 | 8.29× faster |
| cross | 1,024 × 3 | 14,824.8 | 1,787.8 | 8.29× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,625.0 | 195.8 | 8.30× faster |
| linspace: dtype=bool | 8 samples | 2,739.5 | 329.2 | 8.32× faster |
| Output reuse: any | 512 × 3, float64 | 4,166.6 | 500.0 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 375.0 | 8.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,220.8 | 145.9 | 8.37× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,450.0 | 650.0 | 8.38× faster |
| std | 1,024 elements | 5,480.0 | 653.1 | 8.39× faster |
| zeros like | 3 elements | 651.7 | 77.1 | 8.45× faster |
| 2D vector squared distance | pre-existing rows | 626.6 | 74.1 | 8.46× faster |
| indices | 2 × 2 | 1,500.6 | 176.7 | 8.49× faster |
| cumprod | 3 elements | 801.8 | 93.6 | 8.57× faster |
| any | 3 elements | 1,093.3 | 127.5 | 8.57× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,812.5 | 1,375.0 | 8.59× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,156.3 | 133.4 | 8.67× faster |
| linspace: retstep=True | 8 samples | 2,402.1 | 275.0 | 8.73× faster |
| amax | 3 elements | 814.2 | 92.7 | 8.78× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 125.0 | 8.80× faster |
| Output reuse: take | 512 × 3, float64 | 3,893.7 | 441.7 | 8.82× faster |
| linspace: endpoint=False | 8 samples | 2,216.7 | 250.0 | 8.87× faster |
| sum | 3 elements | 845.0 | 93.9 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.0 | 9.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 458.0 | 9.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,118.7 | 2,225.0 | 9.04× faster |
| amin | 3 elements | 815.5 | 90.1 | 9.05× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 3D vector distance | pre-existing rows | 953.3 | 104.0 | 9.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,329.1 | 362.5 | 9.18× faster |
| distance | 3 elements | 950.1 | 102.9 | 9.23× faster |
| interp.periodic | 3 elements | 5,219.6 | 556.7 | 9.38× faster |
| linspace | 1,024 elements | 2,957.6 | 312.0 | 9.48× faster |
| 2D vector distance | pre-existing rows | 957.0 | 100.6 | 9.51× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,166.6 | 225.0 | 9.63× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,175.0 | 225.0 | 9.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,062.5 | 625.0 | 9.70× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,212.5 | 125.0 | 9.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,084.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 625.0 | 9.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,125.0 | 625.0 | 9.80× faster |
| clip | 3 elements | 1,156.0 | 117.6 | 9.83× faster |
| roll | 1,024 elements | 3,476.3 | 347.5 | 10.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 167.0 | 10.10× faster |
| isposinf | 3 elements | 1,014.8 | 100.2 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,089.5 | 204.1 | 10.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,417.0 | 625.0 | 10.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,437.5 | 625.0 | 10.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,458.0 | 625.0 | 10.33× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.0 | 625.0 | 10.33× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,037.5 | 100.0 | 10.38× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,650.0 | 158.3 | 10.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,218.8 | 683.3 | 10.56× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.7 | 170.9 | 10.63× faster |
| linalg.norm | 3 elements | 672.1 | 62.0 | 10.84× faster |
| 3D vector length (norm) | pre-existing rows | 681.2 | 61.9 | 11.00× faster |
| mean | 3 elements | 1,374.6 | 124.0 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 683.0 | 61.0 | 11.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,333.0 | 208.0 | 11.22× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,375.0 | 209.0 | 11.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 208.0 | 11.42× faster |
| nansum | 3 elements, finite/NaN | 2,123.3 | 183.5 | 11.57× faster |
| random.randint | 3 elements | 2,158.7 | 185.2 | 11.66× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,166.7 | 1,287.5 | 11.78× faster |
| all | 3 elements | 1,054.0 | 89.1 | 11.83× faster |
| any | 1,024 elements | 1,490.2 | 125.4 | 11.88× faster |
| interp | 1,024 elements | 4,850.2 | 407.1 | 11.91× faster |
| Output reuse: var | 8 × 3, float64 | 5,062.5 | 412.5 | 12.27× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,493.8 | 120.9 | 12.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,750.0 | 458.0 | 12.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,791.5 | 459.0 | 12.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,812.5 | 458.0 | 12.69× faster |
| linalg.det | 3 × 3 | 1,430.6 | 110.5 | 12.95× faster |
| roll | 3 elements | 3,254.8 | 251.0 | 12.97× faster |
| determinant | 3 × 3 | 1,436.3 | 110.6 | 12.99× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,568.7 | 195.9 | 13.11× faster |
| unique: return counts | 8 elements | 4,539.5 | 345.8 | 13.13× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,727.1 | 2,333.3 | 13.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,084.0 | 459.0 | 13.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,083.5 | 458.0 | 13.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| Output reuse: std | 8 × 3, float64 | 5,366.6 | 400.0 | 13.42× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,187.5 | 458.0 | 13.51× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,295.9 | 2,306.3 | 13.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,752.1 | 558.4 | 13.88× faster |
| normalize | 3 elements | 1,073.8 | 77.1 | 13.93× faster |
| argwhere | 3 elements | 1,270.2 | 91.1 | 13.94× faster |
| linspace | 3 elements | 2,271.2 | 162.4 | 13.99× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,870.8 | 133.3 | 14.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,291.5 | 375.0 | 14.11× faster |
| tile | 3 elements | 1,616.5 | 114.2 | 14.15× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 208.0 | 14.23× faster |
| Arguments: unique equal nan | 8 elements | 4,389.5 | 306.3 | 14.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,395.5 | 375.0 | 14.39× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,725.0 | 2,331.2 | 14.47× faster |
| 3D vector normalization | pre-existing rows | 1,119.1 | 76.9 | 14.55× faster |
| 2D vector normalization | pre-existing rows | 1,123.1 | 75.7 | 14.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,206.2 | 345.8 | 15.06× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,787.5 | 450.0 | 15.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,687.5 | 375.0 | 15.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 354.0 | 15.30× faster |
| Arguments: unique options | 8 elements | 7,727.1 | 500.0 | 15.45× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,766.7 | 812.5 | 15.71× faster |
| Arguments: var correction | 8 × 3, float64 | 5,137.5 | 325.0 | 15.81× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,856.3 | 433.3 | 15.82× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,362.5 | 1,720.8 | 15.90× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,337.5 | 145.8 | 16.03× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,062.5 | 312.5 | 16.20× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,822.9 | 1,714.6 | 16.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,437.5 | 333.0 | 16.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,333.3 | 1,667.5 | 16.39× faster |
| nanmax | 3 elements, finite/NaN | 1,517.3 | 91.0 | 16.67× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,485.4 | 1,695.8 | 16.80× faster |
| nanmin | 3 elements, finite/NaN | 1,519.2 | 90.4 | 16.81× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,564.6 | 1,695.9 | 16.84× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,123.0 | 304.1 | 16.85× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,547.9 | 329.1 | 16.86× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.5 | 334.0 | 17.09× faster |
| random.seed | seed value | 1,511.5 | 87.9 | 17.20× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.5 | 208.0 | 17.33× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,104.0 | 292.0 | 17.48× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,935.4 | 1,450.0 | 17.89× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,231.3 | 1,454.2 | 18.04× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,412.5 | 300.0 | 18.04× faster |
| Arguments: std correction | 8 × 3, float64 | 5,468.7 | 300.0 | 18.23× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,504.2 | 1,425.0 | 18.60× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,795.9 | 1,425.0 | 18.80× faster |
| Array protocol: contains | 3 int64 elements | 965.4 | 50.5 | 19.12× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,408.3 | 697.9 | 19.21× faster |
| unique | 3 elements | 3,875.0 | 182.6 | 21.22× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,437.5 | 2,312.5 | 22.24× faster |
| unique | 1,024 elements | 13,597.5 | 526.1 | 25.85× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,904.1 | 602.0 | 26.42× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,222.9 | 1,300.6 | 28.62× faster |
| unique: axis=0, return index | 8 × 2 | 13,010.5 | 433.3 | 30.03× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,025.0 | 600.0 | 30.04× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 174,316.7 | 5,402.1 | 32.27× faster |
| unique: axis=0, return counts | 512 × 2 | 128,662.5 | 3,970.8 | 32.40× faster |
| unique: axis=0, return counts | 8 × 2 | 14,797.9 | 443.8 | 33.34× faster |
| isclose | 3 elements | 7,432.9 | 216.0 | 34.41× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 143,920.8 | 4,035.5 | 35.66× faster |
| std | 3 elements | 4,704.2 | 121.2 | 38.81× faster |
| unique: axis=0, return index | 512 × 2 | 136,798.0 | 3,437.5 | 39.80× faster |
| var | 3 elements | 4,439.2 | 94.8 | 46.83× faster |
| allclose | 3 elements | 8,321.5 | 122.3 | 68.04× faster |
| 3D vector cross product | pre-existing rows | 9,517.5 | 81.3 | 117.07× faster |
| cross | 3 elements | 9,529.4 | 80.8 | 117.94× faster |
| Array protocol: repr | 3 int64 elements | 9,987.7 | 81.8 | 122.10× faster |
| coplanar | 4 points | 11,683.8 | 49.4 | 236.51× faster |
| coplanar | 1,024 points | 695,116.9 | 1,081.7 | 642.62× faster |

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

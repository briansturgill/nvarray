# nvarray full benchmark (arm64, darwin)

**2026-12-16 06:05 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.27× faster** · Average nvarray vs NumPy: **4.94× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| exp **NumPy wins** | 1,024 elements | 2,754.4 | 2,802.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.8 | 59.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.7 | 59.0 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,985.5 | 1.00× slower |
| asarray **NumPy wins** | 1,024 elements | 58.7 | 58.8 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.2 | 38.2 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.2 | 38.2 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.1 | 304.1 | same speed |
| asarray | 3 elements | 59.0 | 58.8 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.6 | 9,925.0 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,097.9 | 11,839.6 | 1.02× faster |
| Array method: reshape | 1,024 elements | 143.3 | 137.1 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 220.8 | 211.2 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 208.7 | 191.9 | 1.09× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 101.1 | 1.09× faster |
| Array method: tolist | 1,024 elements | 11,887.1 | 10,734.6 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,829.4 | 47,057.3 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,888.5 | 51,560.0 | 1.14× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,270.6 | 58,883.5 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,252.7 | 1,076.3 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,790.6 | 38,412.5 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| Array method: transpose | 3 elements | 153.3 | 128.3 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 337.5 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,277.1 | 5,133.3 | 1.22× faster |
| Array method: transpose | 1,024 elements | 158.1 | 128.7 | 1.23× faster |
| Array method: reshape | 3 elements | 143.2 | 115.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.8 | 136.9 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.2 | 5,277.1 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,314.5 | 1.28× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 708.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 103.5 | 1.30× faster |
| arcsinh | 1,024 elements | 7,268.3 | 5,584.4 | 1.30× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.0 | 541.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.4 | 579.2 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,083.0 | 16,834.0 | 1.31× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,333.0 | 16,791.5 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.7 | 87.5 | 1.33× faster |
| zeros | 1,024 elements | 239.4 | 177.7 | 1.35× faster |
| Array method: ravel | 3 elements | 97.2 | 71.5 | 1.36× faster |
| Array method: ravel | 1,024 elements | 97.2 | 71.5 | 1.36× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,460.4 | 11,343.7 | 1.36× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,462.5 | 11,331.2 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,475.2 | 1,079.8 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.5 | 333.0 | 1.38× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,704.2 | 11,372.9 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,395.5 | 5,291.0 | 1.40× faster |
| float64 | scalar 3 | 86.5 | 61.7 | 1.40× faster |
| float64 | scalar 1,024 | 86.9 | 61.9 | 1.40× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 541.0 | 375.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,057.9 | 1,424.8 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 320.8 | 220.8 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 216.6 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,166.0 | 1.48× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| nvarray | 1,024 elements | 241.7 | 160.8 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,725.0 | 2,475.0 | 1.51× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| sqrt | 1,024 elements | 594.4 | 393.1 | 1.51× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.9 | 587.5 | 1.52× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,791.0 | 1,167.0 | 1.53× faster |
| Output reuse: log10 | 8 × 3, float64 | 333.3 | 216.7 | 1.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,583.5 | 6,187.5 | 1.55× faster |
| Output reuse: log1p | 8 × 3, float64 | 345.9 | 222.9 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,750.0 | 1,125.0 | 1.56× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 584.0 | 375.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,366.6 | 875.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 666.0 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 210.4 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 437.5 | 279.2 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.6 | 216.7 | 1.58× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.7 | 279.1 | 1.58× faster |
| Output reuse: arctan | 8 × 3, float64 | 350.0 | 220.8 | 1.59× faster |
| var | 1,024 elements | 5,078.5 | 3,190.8 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,035.5 | 650.0 | 1.59× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,770.5 | 4,875.0 | 1.59× faster |
| Output reuse: cos | 512 × 3, float64 | 3,773.0 | 2,354.1 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.4 | 2,937.5 | 1.60× faster |
| iterable | 3 elements | 95.4 | 59.4 | 1.61× faster |
| maximum | 1,024 elements | 497.9 | 309.2 | 1.61× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 604.5 | 375.0 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,185.4 | 733.3 | 1.62× faster |
| iterable | 1,024 elements | 95.2 | 58.8 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| log | 1,024 elements | 3,248.1 | 2,000.6 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| empty | 1,024 elements | 144.9 | 88.9 | 1.63× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,750.0 | 1.63× faster |
| isinf | 1,024 elements | 387.7 | 237.7 | 1.63× faster |
| minimum | 1,024 elements | 498.5 | 303.8 | 1.64× faster |
| isnan | 1,024 elements | 387.9 | 234.6 | 1.65× faster |
| Array protocol: unpickle | 3 int64 elements | 1,896.0 | 1,143.0 | 1.66× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 208.3 | 1.66× faster |
| sqrt out | 512 elements | 429.2 | 258.4 | 1.66× faster |
| array | 3 elements | 224.1 | 134.9 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 341.0 | 204.0 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,752.0 | 2,841.7 | 1.67× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,127.1 | 1,270.9 | 1.67× faster |
| var | 3 elements | 4,366.0 | 2,598.7 | 1.68× faster |
| Output reuse: abs | 512 × 3, float64 | 441.7 | 262.5 | 1.68× faster |
| Output reuse: sin | 512 × 3, float64 | 3,775.0 | 2,233.3 | 1.69× faster |
| Array method: copy | 1,024 elements | 337.8 | 199.7 | 1.69× faster |
| log2 | 1,024 elements | 3,304.0 | 1,939.2 | 1.70× faster |
| ndim | 1,024 elements | 120.2 | 70.4 | 1.71× faster |
| empty | 3 elements | 120.1 | 69.8 | 1.72× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 731.3 | 425.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 441.7 | 256.3 | 1.72× faster |
| Output reuse: invert | 512 × 3, int64 | 445.9 | 258.3 | 1.73× faster |
| around.decimals | 1,024 elements | 1,913.7 | 1,106.9 | 1.73× faster |
| frombuffer.writable | 3 elements | 139.2 | 80.2 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 435.5 | 250.0 | 1.74× faster |
| zeros | 3 elements | 128.4 | 73.7 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 268.7 | 154.2 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 138.8 | 79.6 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,038.1 | 1,740.6 | 1.75× faster |
| ndim | 3 elements | 122.7 | 70.2 | 1.75× faster |
| where(condition): 2d | 8 × 2 | 433.4 | 247.9 | 1.75× faster |
| trunc | 1,024 elements | 412.7 | 236.0 | 1.75× faster |
| Output reuse: radians | 8 × 3, float64 | 270.9 | 154.1 | 1.76× faster |
| nvarray | 3 elements | 129.8 | 73.7 | 1.76× faster |
| round.decimals | 1,024 elements | 1,925.2 | 1,091.7 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 575.0 | 325.0 | 1.77× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.1 | 2,937.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,583.5 | 2,584.0 | 1.77× faster |
| logical not | 1,024 elements | 638.3 | 359.5 | 1.78× faster |
| log10 | 1,024 elements | 3,575.6 | 2,000.6 | 1.79× faster |
| cos | 1,024 elements | 2,850.0 | 1,591.0 | 1.79× faster |
| trunc | 3 elements | 241.2 | 134.4 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 277.1 | 154.2 | 1.80× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,771.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,625.0 | 1.80× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,054.2 | 5,583.4 | 1.80× faster |
| concatenate | 1,024 elements | 686.5 | 380.6 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,666.0 | 2,584.0 | 1.81× faster |
| Output reuse: divide | 512 × 3, float64 | 679.2 | 375.0 | 1.81× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 243.8 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 448.2 | 247.3 | 1.81× faster |
| add | 1,024 elements | 462.3 | 253.9 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,333.0 | 5,125.0 | 1.82× faster |
| subtract | 1,024 elements | 455.1 | 249.2 | 1.83× faster |
| Output reuse: floor | 512 × 3, float64 | 441.6 | 241.7 | 1.83× faster |
| Array method: flatten | 3 elements | 173.7 | 94.9 | 1.83× faster |
| multiply | 1,024 elements | 456.5 | 249.4 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 500.0 | 1.83× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 500.0 | 1.83× faster |
| sin | 1,024 elements | 2,773.0 | 1,510.0 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,125.0 | 1.84× faster |
| where(condition): 1d | 8 elements | 260.4 | 141.7 | 1.84× faster |
| Array method: copy | 3 elements | 169.0 | 91.9 | 1.84× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 770.5 | 417.0 | 1.85× faster |
| isfinite | 1,024 elements | 379.6 | 204.4 | 1.86× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,542.0 | 1.86× faster |
| fmin | 1,024 elements | 508.7 | 272.5 | 1.87× faster |
| fmax | 1,024 elements | 507.3 | 271.3 | 1.87× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 320.8 | 1.87× faster |
| mod | 3 elements | 270.5 | 144.4 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.5 | 6,541.5 | 1.88× faster |
| remainder | 3 elements | 272.0 | 144.4 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 435.5 | 1.88× faster |
| square | 1,024 elements | 406.3 | 214.8 | 1.89× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,167.0 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| Output reuse: fmax | 512 × 3, float64 | 820.9 | 433.3 | 1.89× faster |
| operator.right shift | 1,024 elements | 503.1 | 265.3 | 1.90× faster |
| divide | 1,024 elements | 482.0 | 253.9 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 459.2 | 241.2 | 1.90× faster |
| right shift | 1,024 elements | 490.5 | 257.6 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 254.2 | 133.3 | 1.91× faster |
| true divide | 1,024 elements | 484.8 | 253.9 | 1.91× faster |
| Arguments: bincount weights | 8 elements | 354.1 | 185.4 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 500.0 | 1.92× faster |
| rint | 1,024 elements | 402.3 | 209.4 | 1.92× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 308.4 | 160.5 | 1.92× faster |
| Arguments: empty like shape | 512 × 3, float64 | 304.2 | 158.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,356.3 | 1.92× faster |
| fromiter | 3 elements | 347.1 | 180.4 | 1.92× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 320.9 | 166.7 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,167.0 | 1.93× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 562.5 | 291.7 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,375.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,583.5 | 2,375.0 | 1.93× faster |
| fmin.different | 1,024 elements | 484.0 | 249.6 | 1.94× faster |
| sin out | 8 elements | 266.7 | 137.5 | 1.94× faster |
| sinh | 1,024 elements | 3,500.4 | 1,804.0 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,958.0 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 721.8 | 371.7 | 1.94× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 729.5 | 375.0 | 1.95× faster |
| operator.left shift | 1,024 elements | 476.8 | 244.9 | 1.95× faster |
| bitwise or | 1,024 elements | 449.3 | 230.3 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,704.2 | 2,408.3 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 842.8 | 431.2 | 1.95× faster |
| left shift | 1,024 elements | 463.5 | 237.1 | 1.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 937.5 | 479.5 | 1.96× faster |
| size | 3 elements | 144.8 | 74.0 | 1.96× faster |
| bitwise and | 1,024 elements | 450.4 | 230.1 | 1.96× faster |
| bitwise xor | 1,024 elements | 451.3 | 230.5 | 1.96× faster |
| size | 1,024 elements | 145.0 | 74.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,041.0 | 1.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,208.0 | 1,125.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,233.3 | 1,644.8 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,541.0 | 1,791.0 | 1.98× faster |
| bincount | 3 elements | 236.2 | 119.2 | 1.98× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.0 | 5,958.0 | 1.99× faster |
| arccos | 1,024 elements | 4,176.9 | 2,097.5 | 1.99× faster |
| empty like | 3 elements | 179.8 | 90.2 | 1.99× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,375.0 | 1.99× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 460.4 | 230.8 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,222.9 | 3,116.7 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.0 | 1,792.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,250.0 | 1,125.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,125.0 | 2.00× faster |
| in-place power | 3 elements | 250.0 | 125.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 450.0 | 225.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| sqrt out | 8 elements | 241.7 | 120.8 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 1,020.5 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 395.5 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.5 | 291.0 | 2.01× faster |
| integer operator.multiply | 1,024 elements, int64 | 736.7 | 367.4 | 2.01× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 584.0 | 291.0 | 2.01× faster |
| fabs | 3 elements | 236.7 | 117.7 | 2.01× faster |
| integer absolute | 1,024 elements, int64 | 406.0 | 201.1 | 2.02× faster |
| copy | 1,024 elements | 449.0 | 222.3 | 2.02× faster |
| integer negative | 1,024 elements, int64 | 404.8 | 200.4 | 2.02× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 462.9 | 229.1 | 2.02× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 539.6 | 266.6 | 2.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,083.0 | 5,959.0 | 2.03× faster |
| where(condition): 2d | 512 × 2 | 4,437.5 | 2,187.5 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 283.3 | 2.03× faster |
| operator.xor | 1,024 elements | 467.5 | 230.0 | 2.03× faster |
| arcsinh | 3 elements | 252.5 | 124.0 | 2.04× faster |
| Output reuse: isfinite | 512 × 3, float64 | 400.0 | 195.9 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 428.6 | 209.0 | 2.05× faster |
| arange | 1,024 elements | 425.5 | 206.8 | 2.06× faster |
| nanmax | 1,024 elements, finite/NaN | 1,626.0 | 790.0 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,816.7 | 2,825.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 2,837.6 | 1,375.3 | 2.06× faster |
| fmin | 3 elements | 267.9 | 129.8 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,630.6 | 790.0 | 2.06× faster |
| integer abs | 1,024 elements, int64 | 401.3 | 194.4 | 2.06× faster |
| signbit | 1,024 elements | 357.1 | 172.9 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 434.9 | 210.3 | 2.07× faster |
| arctan | 1,024 elements | 3,982.9 | 1,925.4 | 2.07× faster |
| fmax | 3 elements | 269.0 | 130.0 | 2.07× faster |
| integer less | 1,024 elements, int64 | 432.5 | 209.0 | 2.07× faster |
| pow | 1,024 elements | 7,677.8 | 3,708.9 | 2.07× faster |
| divmod | 1,024 elements | 5,245.7 | 2,533.1 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,479.2 | 2,645.8 | 2.07× faster |
| deg2rad | 3 elements | 227.6 | 109.8 | 2.07× faster |
| power | 1,024 elements | 7,678.0 | 3,701.4 | 2.07× faster |
| absolute | 1,024 elements | 413.8 | 199.4 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 434.4 | 209.1 | 2.08× faster |
| integer less equal | 1,024 elements, int64 | 434.2 | 209.0 | 2.08× faster |
| sin out | 512 elements | 1,775.0 | 854.2 | 2.08× faster |
| floor divide | 3 elements | 268.7 | 129.1 | 2.08× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 254.2 | 2.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 200.0 | 2.08× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 6,375.0 | 2.09× faster |
| arctan2 | 1,024 elements | 6,824.5 | 3,254.0 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 439.8 | 209.5 | 2.10× faster |
| integer add | 1,024 elements, int64 | 447.1 | 212.8 | 2.10× faster |
| reshape | 1,024 elements | 409.8 | 195.0 | 2.10× faster |
| frombuffer | 3 elements | 157.3 | 74.8 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,020.5 | 959.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 395.5 | 187.5 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 375.0 | 2.11× faster |
| frombuffer | 1,024 elements | 157.5 | 74.6 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| arcsin | 3 elements | 241.9 | 114.4 | 2.11× faster |
| Output reuse: remainder | 8 × 3, float64 | 537.5 | 254.1 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,291.0 | 1,083.0 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 461.8 | 218.2 | 2.12× faster |
| logical xor | 3 elements | 257.6 | 121.6 | 2.12× faster |
| integer positive | 1,024 elements, int64 | 414.6 | 195.7 | 2.12× faster |
| negative | 1,024 elements | 420.7 | 198.5 | 2.12× faster |
| radians | 3 elements | 229.8 | 108.2 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,854.2 | 7,925.0 | 2.13× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.5 | 1,625.0 | 2.13× faster |
| abs | 1,024 elements | 420.2 | 197.4 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,250.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.7 | 108.3 | 2.13× faster |
| Output reuse: sum | 512 × 3, float64 | 4,208.3 | 1,975.0 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.5 | 958.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,709.0 | 2,209.0 | 2.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,800.0 | 843.7 | 2.13× faster |
| integer operator.negative | 1,024 elements, int64 | 413.1 | 193.6 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 444.7 | 208.3 | 2.13× faster |
| divide | 3 elements | 250.6 | 117.1 | 2.14× faster |
| integer add | 3 elements, int64 | 254.4 | 118.8 | 2.14× faster |
| Array method: astype | 3 elements | 212.4 | 99.1 | 2.14× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,333.5 | 2.14× faster |
| bitwise not | 1,024 elements | 401.1 | 186.6 | 2.15× faster |
| bitwise invert | 1,024 elements | 401.3 | 186.6 | 2.15× faster |
| square | 3 elements | 237.7 | 110.4 | 2.15× faster |
| integer operator.less | 1,024 elements, int64 | 449.4 | 208.4 | 2.16× faster |
| integer operator.less equal | 1,024 elements, int64 | 449.5 | 208.4 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,417.0 | 1,583.5 | 2.16× faster |
| true divide | 3 elements | 252.4 | 116.9 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,709.0 | 791.5 | 2.16× faster |
| logical or | 3 elements | 261.5 | 121.0 | 2.16× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 770.5 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 387.5 | 179.1 | 2.16× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 250.0 | 2.16× faster |
| Output reuse: subtract | 512 × 3, float64 | 600.0 | 277.1 | 2.17× faster |
| integer maximum | 1,024 elements, int64 | 504.3 | 232.7 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 542.0 | 250.0 | 2.17× faster |
| rint | 3 elements | 231.9 | 106.9 | 2.17× faster |
| integer operator.greater | 1,024 elements, int64 | 452.1 | 208.4 | 2.17× faster |
| integer minimum | 1,024 elements, int64 | 505.1 | 232.6 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 118.8 | 2.17× faster |
| integer operator.positive | 1,024 elements, int64 | 408.1 | 187.6 | 2.18× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 762.5 | 350.0 | 2.18× faster |
| integer operator.greater equal | 1,024 elements, int64 | 454.2 | 208.4 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,604.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,670.8 | 3,054.2 | 2.18× faster |
| Output reuse: vecdot | 8 × 3, float64 | 591.7 | 270.8 | 2.19× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,459.0 | 1,583.0 | 2.19× faster |
| invert | 1,024 elements | 408.5 | 186.7 | 2.19× faster |
| log1p | 3 elements | 242.7 | 110.8 | 2.19× faster |
| integer operator.not equal | 1,024 elements, int64 | 457.6 | 208.8 | 2.19× faster |
| sign | 1,024 elements | 979.0 | 446.6 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 275.0 | 2.20× faster |
| Array method: max | 1,024 elements | 466.5 | 212.2 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 358.3 | 162.5 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,834.0 | 4,458.0 | 2.21× faster |
| log1p | 1,024 elements | 4,583.5 | 2,075.4 | 2.21× faster |
| ceil | 1,024 elements | 412.5 | 186.7 | 2.21× faster |
| sinh | 3 elements | 241.9 | 109.4 | 2.21× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 395.5 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| Array method: min | 1,024 elements | 467.1 | 210.9 | 2.21× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.8 | 189.4 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,333.5 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,958.0 | 1,333.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 375.0 | 2.22× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.3 | 150.0 | 2.22× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.3 | 150.0 | 2.22× faster |
| Output reuse: sqrt | 8 × 3, float64 | 250.0 | 112.5 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,020.5 | 459.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,458.0 | 4,250.0 | 2.23× faster |
| floor | 1,024 elements | 415.5 | 186.7 | 2.23× faster |
| arctan | 3 elements | 243.5 | 109.4 | 2.23× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,833.5 | 4,417.0 | 2.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,002.1 | 450.0 | 2.23× faster |
| squeeze | 1 × 16 × 64 | 200.6 | 90.0 | 2.23× faster |
| Arguments: reshape copy | 512 × 3, float64 | 910.4 | 408.3 | 2.23× faster |
| integer multiply | 3 elements, int64 | 254.0 | 113.9 | 2.23× faster |
| Output reuse: positive | 8 × 3, float64 | 260.4 | 116.7 | 2.23× faster |
| log10 | 3 elements | 240.8 | 107.9 | 2.23× faster |
| concatenate | 3 elements | 391.2 | 175.2 | 2.23× faster |
| Output reuse: multiply | 512 × 3, float64 | 614.6 | 275.0 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,500.0 | 4,250.0 | 2.24× faster |
| tan | 1,024 elements | 3,562.2 | 1,591.8 | 2.24× faster |
| log2 | 3 elements | 241.2 | 107.7 | 2.24× faster |
| expm1 | 3 elements | 241.7 | 107.9 | 2.24× faster |
| operator.divmod | 3 elements | 607.8 | 271.1 | 2.24× faster |
| log | 3 elements | 240.6 | 107.3 | 2.24× faster |
| random.rand | 1,024 elements | 3,776.7 | 1,683.3 | 2.24× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 562.5 | 250.0 | 2.25× faster |
| operator.floordiv | 1,024 elements | 1,605.5 | 713.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| integer floor divide | 1,024 elements, int64 | 1,591.4 | 706.0 | 2.25× faster |
| fmin.different | 3 elements | 244.6 | 108.5 | 2.25× faster |
| exp | 3 elements | 238.1 | 105.6 | 2.25× faster |
| integer subtract | 3 elements, int64 | 254.8 | 112.9 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,916.0 | 1,292.0 | 2.26× faster |
| Array method: all | 1,024 elements | 1,062.4 | 470.2 | 2.26× faster |
| copysign | 3 elements | 259.8 | 114.8 | 2.26× faster |
| degrees | 3 elements | 227.3 | 100.4 | 2.26× faster |
| Output reuse: sign | 8 × 3, float64 | 264.6 | 116.7 | 2.27× faster |
| empty like | 1,024 elements | 205.0 | 90.4 | 2.27× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 291.5 | 128.5 | 2.27× faster |
| Output reuse: divmod | 8 × 3, float64 | 816.7 | 358.3 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.0 | 292.0 | 2.28× faster |
| logical and | 1,024 elements | 1,062.0 | 465.4 | 2.28× faster |
| rad2deg | 3 elements | 229.9 | 100.7 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| signbit | 3 elements | 227.9 | 99.6 | 2.29× faster |
| operator.divmod | 1,024 elements | 2,232.8 | 975.0 | 2.29× faster |
| shape | 3 elements | 135.4 | 59.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,583.0 | 1,125.0 | 2.30× faster |
| Output reuse: var | 512 × 3, float64 | 13,014.6 | 5,662.5 | 2.30× faster |
| integer divmod | 1,024 elements, int64 | 2,223.8 | 965.8 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,791.5 | 5,104.5 | 2.31× faster |
| integer operator.invert | 1,024 elements, int64 | 416.9 | 180.4 | 2.31× faster |
| shape | 1,024 elements | 136.9 | 59.2 | 2.31× faster |
| isinf | 3 elements | 236.0 | 101.9 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 395.5 | 2.32× faster |
| integer divmod | 3 elements, int64 | 603.7 | 260.6 | 2.32× faster |
| integer divide | 1,024 elements, int64 | 1,591.2 | 686.7 | 2.32× faster |
| integer true divide | 1,024 elements, int64 | 1,592.4 | 686.9 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,792.0 | 5,083.5 | 2.32× faster |
| atleast 1d | 1,024 elements | 159.8 | 68.8 | 2.32× faster |
| integer power | 3 elements, int64 | 253.8 | 109.1 | 2.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.5 | 1,791.0 | 2.33× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,437.0 | 4,916.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 291.0 | 125.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| integer pow | 3 elements, int64 | 249.6 | 107.0 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 875.0 | 375.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 875.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| isfinite | 3 elements | 235.0 | 100.2 | 2.35× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.1 | 108.3 | 2.35× faster |
| vstack | 1,024 elements | 1,506.2 | 641.0 | 2.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 354.5 | 2.35× faster |
| atleast 1d | 3 elements | 161.5 | 68.5 | 2.36× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 4,875.0 | 2.36× faster |
| isnan | 3 elements | 236.0 | 100.0 | 2.36× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,268.8 | 537.5 | 2.36× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 791.0 | 334.0 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,601.3 | 675.7 | 2.37× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,250.0 | 1,791.0 | 2.37× faster |
| Arguments: var correction | 512 × 3, float64 | 13,106.2 | 5,522.9 | 2.37× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,060.5 | 5,500.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| arctan2 | 3 elements | 268.5 | 112.9 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,195.9 | 5,531.2 | 2.39× faster |
| copy | 3 elements | 281.5 | 117.9 | 2.39× faster |
| interp.periodic | 1,024 elements | 21,592.7 | 9,039.2 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,750.0 | 4,916.0 | 2.39× faster |
| Output reuse: std | 512 × 3, float64 | 13,512.5 | 5,650.0 | 2.39× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,791.5 | 1,167.0 | 2.39× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 104.5 | 2.39× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: invert | 8 × 3, int64 | 250.0 | 104.2 | 2.40× faster |
| Output reuse: signbit | 8 × 3, float64 | 250.0 | 104.1 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 269.7 | 112.2 | 2.40× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,033.4 | 429.2 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,813.0 | 1,167.0 | 2.41× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,375.0 | 4,708.0 | 2.42× faster |
| left shift | 3 elements | 255.9 | 105.8 | 2.42× faster |
| right shift | 3 elements | 254.7 | 105.3 | 2.42× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,391.7 | 575.0 | 2.42× faster |
| Arguments: tobytes order | 8 × 3, float64 | 262.5 | 108.4 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,084.0 | 3,750.0 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 1,958.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 292.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,834.0 | 1,167.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,395.5 | 4,687.5 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 291.0 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,771.0 | 4,833.0 | 2.44× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 812.5 | 333.5 | 2.44× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 917.0 | 375.0 | 2.45× faster |
| copysign | 1,024 elements | 704.6 | 286.7 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,125.0 | 3,708.0 | 2.46× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,229.5 | 5,375.0 | 2.46× faster |
| reshape | 3 elements | 419.6 | 170.2 | 2.47× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,729.5 | 1,917.0 | 2.47× faster |
| normalize | 1,024 elements | 1,497.5 | 606.5 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,254.2 | 912.5 | 2.47× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,583.3 | 5,495.8 | 2.47× faster |
| unravel index | 3 elements | 465.4 | 188.3 | 2.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 708.0 | 2.47× faster |
| Arguments: std correction | 512 × 3, float64 | 13,618.7 | 5,504.2 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 265.2 | 107.1 | 2.48× faster |
| 2D vector component-wise division | pre-existing rows | 264.8 | 106.9 | 2.48× faster |
| integer operator.multiply | 3 elements, int64 | 271.3 | 109.5 | 2.48× faster |
| transpose | 1 × 3 | 238.7 | 96.3 | 2.48× faster |
| Output reuse: isinf | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.4 | 104.2 | 2.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,895.5 | 1,167.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| integer floor divide | 3 elements, int64 | 253.2 | 101.9 | 2.48× faster |
| transpose | 16 × 64 | 239.8 | 96.3 | 2.49× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,714.6 | 5,506.2 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 416.0 | 167.0 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 167.0 | 2.49× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,770.5 | 3,520.5 | 2.49× faster |
| column stack | 1,024 elements | 1,877.5 | 752.1 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.5 | 834.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,542.0 | 1,417.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 333.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| arccos | 3 elements | 236.2 | 94.4 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 269.1 | 107.3 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| Arguments: interp period | 512 elements | 9,500.0 | 3,779.2 | 2.51× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,441.7 | 573.0 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 958.0 | 2.52× faster |
| logical not | 3 elements | 233.9 | 92.7 | 2.52× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,208.0 | 875.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,833.0 | 3,500.0 | 2.52× faster |
| tan | 3 elements | 236.8 | 93.8 | 2.52× faster |
| integer minimum | 3 elements, int64 | 253.3 | 100.1 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 312.5 | 2.53× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 312.5 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 312.5 | 2.53× faster |
| cos | 3 elements | 236.1 | 93.1 | 2.54× faster |
| sin | 3 elements | 235.5 | 92.8 | 2.54× faster |
| integer remainder | 3 elements, int64 | 253.9 | 99.9 | 2.54× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 687.5 | 270.5 | 2.54× faster |
| unique: return counts | 512 elements | 7,545.8 | 2,968.7 | 2.54× faster |
| integer mod | 3 elements, int64 | 253.8 | 99.7 | 2.55× faster |
| hypot | 3 elements | 259.3 | 101.8 | 2.55× faster |
| integer maximum | 3 elements, int64 | 252.8 | 99.1 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,237.5 | 877.1 | 2.55× faster |
| logical and | 3 elements | 261.1 | 102.3 | 2.55× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 158.3 | 2.55× faster |
| integer negative | 3 elements, int64 | 226.0 | 88.5 | 2.55× faster |
| where(condition): 1d | 512 elements | 1,085.4 | 425.0 | 2.55× faster |
| count nonzero | 3 elements | 167.1 | 65.4 | 2.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,020.5 | 2,354.5 | 2.56× faster |
| nonzero | 3 elements | 338.7 | 132.1 | 2.56× faster |
| squared distance | 1,024 elements | 983.5 | 383.4 | 2.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,437.5 | 4,458.5 | 2.57× faster |
| integer operator.power | 3 elements, int64 | 266.7 | 103.9 | 2.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 595.8 | 231.2 | 2.58× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| result type | 3 elements | 134.6 | 52.2 | 2.58× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 408.3 | 158.3 | 2.58× faster |
| Output reuse: prod | 512 × 3, float64 | 3,820.9 | 1,479.2 | 2.58× faster |
| integer positive | 3 elements, int64 | 227.9 | 88.2 | 2.58× faster |
| integer abs | 3 elements, int64 | 227.8 | 88.1 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,479.5 | 5,208.0 | 2.59× faster |
| result type | 1,024 elements | 134.6 | 52.0 | 2.59× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 917.0 | 2.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 648.0 | 250.0 | 2.59× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 270.8 | 104.2 | 2.60× faster |
| bitwise and | 3 elements | 255.4 | 98.1 | 2.60× faster |
| atleast 2d | 3 elements | 305.0 | 117.1 | 2.60× faster |
| atleast 2d | 1,024 elements | 305.6 | 117.3 | 2.61× faster |
| integer absolute | 3 elements, int64 | 228.6 | 87.7 | 2.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 658.3 | 252.1 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,625.0 | 1,770.5 | 2.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,437.5 | 4,375.0 | 2.61× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 270.5 | 2.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 370.8 | 141.6 | 2.62× faster |
| bitwise or | 3 elements | 256.9 | 98.1 | 2.62× faster |
| positive | 3 elements | 233.6 | 89.2 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| bitwise xor | 3 elements | 256.2 | 97.8 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 334.0 | 2.62× faster |
| bitwise not | 3 elements | 230.2 | 87.8 | 2.62× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 154.1 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,479.5 | 4,375.0 | 2.62× faster |
| sign | 3 elements | 237.8 | 90.6 | 2.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.0 | 833.0 | 2.63× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 658.4 | 250.0 | 2.63× faster |
| isscalar | 3 elements | 465.2 | 176.5 | 2.64× faster |
| invert | 3 elements | 232.1 | 87.9 | 2.64× faster |
| isscalar | 1,024 elements | 465.0 | 175.8 | 2.65× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,688.0 | 4,416.0 | 2.65× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 662.5 | 250.0 | 2.65× faster |
| count nonzero | 1,024 elements | 511.7 | 192.7 | 2.66× faster |
| linalg.norm | 1,024 elements | 824.0 | 310.3 | 2.66× faster |
| bitwise invert | 3 elements | 232.9 | 87.7 | 2.66× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,437.5 | 917.0 | 2.66× faster |
| Arguments: reshape copy | 8 × 3, float64 | 697.9 | 262.5 | 2.66× faster |
| unravel index | 1,024 elements | 1,881.9 | 707.5 | 2.66× faster |
| arcsin | 1,024 elements | 4,507.3 | 1,691.5 | 2.66× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| Output reuse: right shift | 512 × 3, int64 | 666.6 | 250.0 | 2.67× faster |
| arange | 3 elements | 257.6 | 96.6 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 834.0 | 312.5 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 834.0 | 312.5 | 2.67× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,791.0 | 4,416.5 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,521.0 | 4,312.5 | 2.67× faster |
| operator.right shift | 3 elements | 269.5 | 100.8 | 2.67× faster |
| searchsorted | 1,024 elements | 8,116.0 | 3,032.7 | 2.68× faster |
| integer not equal | 3 elements, int64 | 253.8 | 94.8 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,125.0 | 792.0 | 2.68× faster |
| Output reuse: mean | 512 × 3, float64 | 5,312.5 | 1,979.1 | 2.68× faster |
| integer greater | 3 elements, int64 | 256.4 | 95.5 | 2.68× faster |
| integer power | 1,024 elements, int64 | 1,782.4 | 663.5 | 2.69× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,875.0 | 4,416.0 | 2.69× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 333.0 | 2.69× faster |
| integer equal | 3 elements, int64 | 254.2 | 94.5 | 2.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,708.5 | 1,750.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,542.0 | 3,916.0 | 2.69× faster |
| integer greater equal | 3 elements, int64 | 256.6 | 94.8 | 2.71× faster |
| operator.left shift | 3 elements | 272.3 | 100.6 | 2.71× faster |
| maximum | 3 elements | 261.9 | 96.7 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 292.0 | 2.71× faster |
| minimum | 3 elements | 261.8 | 96.6 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 292.0 | 2.71× faster |
| diag | 32 elements | 896.2 | 330.6 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.5 | 2.71× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,520.5 | 3,875.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| integer less | 3 elements, int64 | 258.3 | 94.8 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,104.5 | 3,708.0 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,758.4 | 2,479.1 | 2.73× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 91.7 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,583.5 | 4,979.5 | 2.73× faster |
| Array method: sum | 1,024 elements | 571.7 | 209.2 | 2.73× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 792.0 | 2.73× faster |
| integer pow | 1,024 elements, int64 | 1,812.6 | 662.4 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 4,292.0 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,836.3 | 670.0 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.9 | 354.1 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| Output reuse: copysign | 8 × 3, float64 | 400.0 | 145.8 | 2.74× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.6 | 666.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,667.0 | 4,979.5 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 459.0 | 167.0 | 2.75× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,695.8 | 616.7 | 2.75× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| integer less equal | 3 elements, int64 | 259.9 | 94.5 | 2.75× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.5 | 98.3 | 2.75× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 354.2 | 2.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,208.5 | 3,708.0 | 2.75× faster |
| equal | 3 elements | 263.4 | 95.6 | 2.76× faster |
| greater | 3 elements | 263.3 | 95.5 | 2.76× faster |
| integer remainder | 1,024 elements, int64 | 1,826.3 | 661.8 | 2.76× faster |
| integer mod | 1,024 elements, int64 | 1,820.9 | 659.7 | 2.76× faster |
| power | 3 elements | 273.8 | 99.0 | 2.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,250.0 | 2.77× faster |
| pow | 3 elements | 273.9 | 99.0 | 2.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 270.5 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 879.1 | 316.6 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,312.5 | 4,792.0 | 2.78× faster |
| greater equal | 3 elements | 263.1 | 94.7 | 2.78× faster |
| less equal | 3 elements | 262.5 | 94.4 | 2.78× faster |
| operator.floordiv | 3 elements | 271.8 | 97.7 | 2.78× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,333.0 | 4,791.5 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 616.7 | 2.78× faster |
| diagonal | 1 × 3 | 405.4 | 145.6 | 2.78× faster |
| flip | 1,024 elements | 269.0 | 96.5 | 2.79× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,125.0 | 3,271.0 | 2.79× faster |
| sqrt | 3 elements | 227.4 | 81.5 | 2.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.8 | 98.0 | 2.79× faster |
| integer operator.remainder | 3 elements, int64 | 266.2 | 95.2 | 2.80× faster |
| 2D vector absolute value | pre-existing rows | 235.3 | 84.1 | 2.80× faster |
| not equal | 3 elements | 264.2 | 94.4 | 2.80× faster |
| operator.xor | 3 elements | 274.6 | 98.1 | 2.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 875.0 | 312.5 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,916.5 | 1,041.5 | 2.80× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,104.5 | 3,250.0 | 2.80× faster |
| diagonal | 32 × 32 | 408.1 | 145.6 | 2.80× faster |
| column stack | 3 elements | 1,088.3 | 388.1 | 2.80× faster |
| less | 3 elements | 266.7 | 95.1 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.5 | 208.0 | 2.81× faster |
| flip | 3 elements | 270.2 | 96.3 | 2.81× faster |
| 3D vector absolute value | pre-existing rows | 235.9 | 84.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| negative | 3 elements | 235.3 | 83.3 | 2.82× faster |
| abs | 3 elements | 236.1 | 83.4 | 2.83× faster |
| around.decimals | 3 elements | 1,422.1 | 502.3 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,729.5 | 3,083.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,091.7 | 737.5 | 2.84× faster |
| absolute | 3 elements | 235.7 | 83.1 | 2.84× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.5 | 917.0 | 2.84× faster |
| ix  | 1,024 elements | 1,298.7 | 457.2 | 2.84× faster |
| Array method: astype | 1,024 elements | 649.9 | 228.6 | 2.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,229.5 | 2.85× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.5 | 2.85× faster |
| integer operator.not equal | 3 elements, int64 | 270.3 | 94.8 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 833.0 | 292.0 | 2.85× faster |
| integer operator.equal | 3 elements, int64 | 269.1 | 94.3 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 834.0 | 292.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,458.0 | 1,208.5 | 2.86× faster |
| Arguments: bincount weights | 512 elements | 1,635.4 | 570.8 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 139.5 | 2.87× faster |
| vstack | 3 elements | 1,177.9 | 410.6 | 2.87× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,554.2 | 541.7 | 2.87× faster |
| floor divide | 1,024 elements | 5,155.8 | 1,792.6 | 2.88× faster |
| bool | scalar 1,024 | 162.7 | 56.5 | 2.88× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,008.4 | 350.0 | 2.88× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,458.3 | 1,200.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,770.5 | 3,042.0 | 2.88× faster |
| round.decimals | 3 elements | 1,425.8 | 494.4 | 2.88× faster |
| integer operator.greater equal | 3 elements, int64 | 273.3 | 94.6 | 2.89× faster |
| integer operator.positive | 3 elements, int64 | 241.1 | 83.4 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.5 | 792.0 | 2.89× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,418.8 | 489.6 | 2.90× faster |
| bool | scalar 3 | 162.9 | 56.2 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 274.5 | 94.7 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,292.0 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 94.1 | 2.91× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| integer operator.negative | 3 elements, int64 | 239.5 | 82.4 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| take | 1,024 elements | 2,891.2 | 994.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: divide | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| stack | 1,024 elements | 1,565.2 | 537.7 | 2.91× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 729.0 | 250.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,375.0 | 4,583.0 | 2.92× faster |
| integer operator.less equal | 3 elements, int64 | 275.3 | 94.3 | 2.92× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 270.5 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 270.5 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,437.5 | 833.0 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 854.5 | 292.0 | 2.93× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 854.5 | 292.0 | 2.93× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,816.7 | 620.8 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 354.2 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,687.5 | 917.0 | 2.93× faster |
| matmul | 1,024 elements | 654.9 | 223.4 | 2.93× faster |
| 2D vector unary plus | pre-existing rows | 244.5 | 83.3 | 2.94× faster |
| 3D vector unary plus | pre-existing rows | 245.8 | 83.7 | 2.94× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 943.7 | 320.8 | 2.94× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,104.2 | 2,754.1 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,209.0 | 750.0 | 2.95× faster |
| squeeze | 1 × 3 | 196.5 | 66.7 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.5 | 792.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,458.0 | 833.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.0 | 1,000.0 | 2.96× faster |
| ix  | 3 elements | 1,292.2 | 436.5 | 2.96× faster |
| random.uniform | 1,024 elements | 5,102.3 | 1,720.2 | 2.97× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| Arguments: index range | 8 × 3, float64 | 1,262.5 | 425.0 | 2.97× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,229.5 | 750.0 | 2.97× faster |
| dot | 1,024 elements | 503.3 | 169.3 | 2.97× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,479.5 | 833.0 | 2.98× faster |
| floor | 3 elements | 231.0 | 77.5 | 2.98× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,417.0 | 4,500.0 | 2.98× faster |
| integer operator.invert | 3 elements, int64 | 243.2 | 81.4 | 2.99× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,483.4 | 495.8 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 792.0 | 3.00× faster |
| Arguments: searchsorted right | 512 elements | 662.5 | 220.9 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,334.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,625.0 | 875.0 | 3.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 791.0 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.5 | 3.00× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 245.8 | 81.7 | 3.01× faster |
| ceil | 3 elements | 233.3 | 77.5 | 3.01× faster |
| array | 1,024 elements | 20,036.2 | 6,654.0 | 3.01× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,687.5 | 4,541.5 | 3.01× faster |
| Array method: max | 3 elements | 373.5 | 123.9 | 3.01× faster |
| fliplr | 3 elements | 229.8 | 76.2 | 3.02× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,083.5 | 4,334.0 | 3.02× faster |
| integer operator.absolute | 3 elements, int64 | 242.7 | 80.3 | 3.02× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,270.5 | 750.0 | 3.03× faster |
| determinant | 32 × 32 | 4,837.7 | 1,592.8 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,725.0 | 1,554.2 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,687.5 | 4,500.0 | 3.04× faster |
| fliplr | 1,024 elements | 232.7 | 76.5 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,647.9 | 541.7 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,662.5 | 545.8 | 3.05× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 266.6 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| linalg.det | 32 × 32 | 4,863.5 | 1,593.5 | 3.05× faster |
| array equiv | 3 elements | 915.0 | 299.6 | 3.05× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,292.0 | 750.0 | 3.06× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,250.0 | 4,333.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| diff | 1,024 elements | 1,327.5 | 433.7 | 3.06× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,060.5 | 3,939.6 | 3.06× faster |
| diag | 3 elements | 650.6 | 212.5 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 133.3 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,959.0 | 3,250.0 | 3.06× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,792.0 | 3.07× faster |
| broadcast arrays | 1,024 elements | 743.5 | 241.7 | 3.08× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 987.5 | 320.8 | 3.08× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,125.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.9 | 258.4 | 3.08× faster |
| Output reuse: logical not | 512 × 3, float64 | 795.9 | 258.3 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 770.5 | 250.0 | 3.08× faster |
| Array method: min | 3 elements | 374.1 | 121.3 | 3.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 459.0 | 3.09× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 958.0 | 3.09× faster |
| broadcast arrays | 3 elements | 747.3 | 241.9 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 875.0 | 3.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,416.5 | 4,333.0 | 3.10× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 756.2 | 243.8 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 691.7 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,333.5 | 750.0 | 3.11× faster |
| hstack | 1,024 elements | 1,139.6 | 366.0 | 3.11× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.1 | 306.3 | 3.11× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,209.0 | 3.12× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| variable-count repeat | 8 elements, float64, reversed | 916.0 | 292.0 | 3.14× faster |
| add | 3 elements | 263.9 | 84.1 | 3.14× faster |
| Array method: prod | 3 elements | 436.5 | 139.0 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,459.0 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,231.3 | 708.3 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 937.5 | 3.16× faster |
| positive | 1,024 elements | 634.3 | 200.5 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| frombuffer.offset | 3 elements | 313.3 | 99.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| hypot | 1,024 elements | 2,276.6 | 718.0 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,258.3 | 1,973.0 | 3.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.5 | 350.0 | 3.17× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,295.8 | 1,037.5 | 3.18× faster |
| inner | 1,024 elements | 612.9 | 192.7 | 3.18× faster |
| sort | 3 elements, non-monotonic | 521.5 | 163.8 | 3.18× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,645.5 | 1,459.0 | 3.18× faster |
| in-place right shift | 1,024 elements | 666.0 | 209.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,875.0 | 3.19× faster |
| random.rand | 3 elements | 350.2 | 109.8 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| eye | 32 × 32 | 963.5 | 301.9 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.0 | 208.5 | 3.19× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.5 | 3.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,666.0 | 833.0 | 3.20× faster |
| Arguments: unique equal nan | 512 elements | 7,575.0 | 2,366.6 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.5 | 208.0 | 3.20× faster |
| Arguments: ones like shape | 512 × 3, float64 | 975.0 | 304.2 | 3.21× faster |
| distance | 1,024 elements | 1,318.1 | 411.1 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place bitwise and | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,166.7 | 675.0 | 3.21× faster |
| flatnonzero | 3 elements | 585.4 | 182.3 | 3.21× faster |
| Output reuse: clip | 8 × 3, float64 | 1,204.2 | 375.0 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,125.0 | 2,833.0 | 3.22× faster |
| variable-count repeat | 8 elements, int64, reversed | 937.5 | 291.0 | 3.22× faster |
| greater | 1,024 elements | 673.4 | 208.9 | 3.22× faster |
| logical xor | 1,024 elements | 974.7 | 302.3 | 3.22× faster |
| 2D vector negation | pre-existing rows | 244.5 | 75.7 | 3.23× faster |
| 3D vector negation | pre-existing rows | 246.0 | 76.1 | 3.23× faster |
| not equal | 1,024 elements | 672.5 | 207.9 | 3.23× faster |
| less equal | 1,024 elements | 671.6 | 207.6 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 320.4 | 99.0 | 3.24× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| greater equal | 1,024 elements | 673.4 | 207.7 | 3.24× faster |
| equal | 1,024 elements | 674.6 | 207.7 | 3.25× faster |
| less | 1,024 elements | 675.2 | 207.7 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 625.0 | 3.27× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 854.5 | 3.27× faster |
| multiply | 3 elements | 259.5 | 79.4 | 3.27× faster |
| subtract | 3 elements | 258.2 | 79.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 917.0 | 3.27× faster |
| Arguments: take clip | 8 × 3, float64 | 737.5 | 225.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,395.5 | 4,084.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,395.5 | 4,083.0 | 3.28× faster |
| squared length | 1,024 elements | 526.6 | 160.5 | 3.28× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.8 | 379.2 | 3.29× faster |
| cumprod | 1,024 elements | 4,485.4 | 1,365.1 | 3.29× faster |
| moveaxis | 1 × 3 | 1,559.0 | 474.4 | 3.29× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,670.9 | 812.5 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,292.0 | 1,000.0 | 3.29× faster |
| moveaxis | 16 × 64 | 1,565.8 | 474.8 | 3.30× faster |
| Arguments: full like shape | 512 × 3, float64 | 989.5 | 300.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,168.8 | 1,566.7 | 3.30× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 125.0 | 3.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 479.5 | 3.30× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 208.0 | 3.31× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 208.0 | 3.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,791.0 | 541.5 | 3.31× faster |
| Array protocol: repr | 1,024 int64 elements | 14,108.3 | 4,262.1 | 3.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,312.5 | 1,000.0 | 3.31× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 833.5 | 3.32× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,187.5 | 958.0 | 3.33× faster |
| array equiv | 1,024 elements | 1,381.5 | 415.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,187.5 | 356.2 | 3.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 834.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 584.0 | 3.35× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,958.0 | 583.0 | 3.36× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 2,666.5 | 3.36× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,104.0 | 3,875.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,959.0 | 2,645.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 541.5 | 3.39× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,062.5 | 3,854.5 | 3.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 479.5 | 3.39× faster |
| all | 1,024 elements | 1,471.3 | 434.1 | 3.39× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,716.7 | 1,391.6 | 3.39× faster |
| array equal | 3 elements | 779.8 | 230.0 | 3.39× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| intp | scalar 1,024 | 189.4 | 55.8 | 3.39× faster |
| Output reuse: not equal | 8 × 3, float64 | 410.4 | 120.9 | 3.39× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,917.0 | 2,625.0 | 3.40× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 120.8 | 3.40× faster |
| 3D vector addition | pre-existing rows | 276.5 | 81.2 | 3.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.5 | 208.0 | 3.41× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,062.5 | 604.5 | 3.41× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,145.9 | 335.5 | 3.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,687.5 | 2,541.0 | 3.42× faster |
| rollaxis | 16 × 64 | 389.0 | 113.7 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,709.0 | 2,542.0 | 3.43× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,241.7 | 654.2 | 3.43× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,625.0 | 3.43× faster |
| intp | scalar 3 | 190.8 | 55.6 | 3.43× faster |
| int64 | scalar 1,024 | 190.2 | 55.4 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,875.0 | 2,875.0 | 3.43× faster |
| int64 | scalar 3 | 189.0 | 55.0 | 3.44× faster |
| 2D vector addition | pre-existing rows | 274.8 | 79.9 | 3.44× faster |
| rollaxis | 1 × 3 | 390.0 | 113.3 | 3.44× faster |
| Array method: prod | 1,024 elements | 1,742.1 | 505.4 | 3.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,747.9 | 2,533.4 | 3.45× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 541.0 | 3.47× faster |
| vecdot | 1,024 elements | 627.7 | 180.8 | 3.47× faster |
| operator.matmul | 1,024 elements | 669.2 | 192.7 | 3.47× faster |
| trace | 32 × 32 | 696.2 | 200.4 | 3.47× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,792.0 | 1,666.0 | 3.48× faster |
| logical or | 1,024 elements | 1,062.0 | 305.3 | 3.48× faster |
| Arguments: take wrap | 8 × 3, float64 | 754.1 | 216.7 | 3.48× faster |
| eye | 2 × 2 | 668.3 | 191.9 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,291.0 | 3.49× faster |
| diff | 3 elements | 1,117.5 | 320.4 | 3.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,896.0 | 542.0 | 3.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 408.4 | 116.7 | 3.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,041.0 | 583.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,208.5 | 1,770.5 | 3.51× faster |
| Output reuse: copysign | 512 × 3, float64 | 993.7 | 283.3 | 3.51× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 583.0 | 166.0 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,229.5 | 1,770.5 | 3.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,520.5 | 1,000.0 | 3.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,083.0 | 875.0 | 3.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 881.3 | 250.0 | 3.53× faster |
| full | 1,024 elements | 644.6 | 182.7 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,416.0 | 1,250.0 | 3.53× faster |
| Output reuse: hypot | 8 × 3, float64 | 441.7 | 125.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 6,349.6 | 1,796.9 | 3.53× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 116.7 | 3.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,333.0 | 1,791.5 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,750.0 | 1,625.0 | 3.54× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 729.5 | 3.54× faster |
| Output reuse: stack | 8 × 3, float64 | 1,550.0 | 437.5 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 458.5 | 3.54× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| 3D vector component-wise multiplication | pre-existing rows | 275.7 | 77.7 | 3.55× faster |
| Array protocol: iter | 3 int64 elements | 427.7 | 120.5 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| Output reuse: greater | 8 × 3, float64 | 414.6 | 116.7 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,333.5 | 937.5 | 3.56× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,042.0 | 854.5 | 3.56× faster |
| Arguments: index tuple | 8 × 3, float64 | 950.0 | 266.6 | 3.56× faster |
| divmod | 3 elements | 605.8 | 169.9 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 583.0 | 3.57× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,812.5 | 1,625.0 | 3.58× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,937.5 | 541.5 | 3.58× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 291.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| array equal | 1,024 elements | 1,251.5 | 348.7 | 3.59× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,208.0 | 1,729.5 | 3.59× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 917.0 | 3.59× faster |
| 3D vector subtraction | pre-existing rows | 273.3 | 76.1 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 208.5 | 3.60× faster |
| where | 1,024 elements | 1,046.7 | 290.9 | 3.60× faster |
| 2D vector component-wise multiplication | pre-existing rows | 273.5 | 76.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,729.1 | 1,308.3 | 3.61× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,958.0 | 541.5 | 3.62× faster |
| Output reuse: argmin | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 175.0 | 3.62× faster |
| Array method: any | 3 elements | 732.1 | 202.3 | 3.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,188.0 | 1,709.0 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 1,000.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,883.3 | 6,587.6 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,158.3 | 1,970.8 | 3.63× faster |
| 2D vector subtraction | pre-existing rows | 271.4 | 74.7 | 3.63× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,170.8 | 1,970.8 | 3.64× faster |
| Arguments: index tuple | 512 × 3, float64 | 956.3 | 262.5 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,935.4 | 6,566.7 | 3.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,041.0 | 833.5 | 3.65× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 833.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.0 | 3.65× faster |
| full like | 1,024 elements | 735.2 | 201.0 | 3.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,145.5 | 584.0 | 3.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 833.0 | 3.68× faster |
| Output reuse: amax | 512 × 3, float64 | 6,637.5 | 1,804.1 | 3.68× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,550.0 | 420.8 | 3.68× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,833.0 | 1,583.0 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 770.5 | 209.0 | 3.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 542.0 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,541.0 | 959.0 | 3.69× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,679.2 | 454.1 | 3.70× faster |
| trace | 1 × 3 | 686.2 | 185.4 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 416.5 | 3.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,416.0 | 1,458.0 | 3.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,333.0 | 1,166.0 | 3.72× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,431.3 | 6,566.7 | 3.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,896.0 | 1,583.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 145.5 | 3.73× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,883.3 | 504.1 | 3.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,541.0 | 1,750.0 | 3.74× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 917.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 833.0 | 3.75× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,514.6 | 6,531.2 | 3.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,583.5 | 1,750.0 | 3.76× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 708.5 | 3.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,812.5 | 1,542.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 750.0 | 3.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,208.0 | 584.0 | 3.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,833.5 | 1,542.0 | 3.78× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,541.0 | 1,458.0 | 3.80× faster |
| repeat | 1,024 elements | 1,280.8 | 336.9 | 3.80× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,709.0 | 3.80× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,937.5 | 2,875.0 | 3.80× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,162.5 | 6,585.4 | 3.82× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 812.5 | 212.5 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,437.5 | 3.83× faster |
| identity | 32 × 32 | 1,223.8 | 319.8 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,916.0 | 500.0 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,917.0 | 500.0 | 3.83× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,562.5 | 1,708.5 | 3.84× faster |
| take | 3 elements | 595.6 | 155.0 | 3.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 816.6 | 212.5 | 3.84× faster |
| Output reuse: not equal | 512 × 3, float64 | 962.5 | 250.0 | 3.85× faster |
| ones | 1,024 elements | 698.9 | 181.5 | 3.85× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,375.0 | 875.0 | 3.86× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,312.5 | 6,560.5 | 3.86× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,541.0 | 916.0 | 3.87× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,495.8 | 1,420.8 | 3.87× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 506.7 | 130.9 | 3.87× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,466.7 | 6,577.1 | 3.87× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,508.4 | 1,420.9 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,417.0 | 3.88× faster |
| stack | 3 elements | 1,235.7 | 317.8 | 3.89× faster |
| around | 1,024 elements | 775.4 | 199.4 | 3.89× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,084.0 | 792.0 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,500.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,164.0 | 298.1 | 3.90× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,417.0 | 875.0 | 3.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 875.0 | 3.91× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,639.6 | 6,554.2 | 3.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 500.0 | 3.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,500.0 | 3.92× faster |
| round | 1,024 elements | 776.1 | 197.7 | 3.93× faster |
| Output reuse: greater | 512 × 3, float64 | 966.6 | 245.8 | 3.93× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 526.3 | 133.7 | 3.94× faster |
| integer true divide | 3 elements, int64 | 526.4 | 133.7 | 3.94× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,591.6 | 404.1 | 3.94× faster |
| expand dims | 1,024 elements | 913.7 | 231.9 | 3.94× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 708.0 | 3.94× faster |
| ravel multi index | 3 elements | 600.8 | 152.3 | 3.94× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.5 | 133.4 | 3.95× faster |
| expand dims | 3 elements | 912.5 | 231.2 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 522.5 | 132.2 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 875.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,270.5 | 1,583.0 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,791.5 | 1,458.5 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,125.0 | 1,542.0 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,127.1 | 1,541.6 | 3.97× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,479.5 | 875.0 | 3.98× faster |
| broadcast shapes | 3 elements | 747.5 | 187.9 | 3.98× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 167.0 | 3.99× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,666.0 | 417.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,666.5 | 417.0 | 4.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,833.0 | 1,458.5 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,500.0 | 875.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place right shift | 3 elements | 500.0 | 125.0 | 4.00× faster |
| integer divide | 3 elements, int64 | 536.2 | 133.9 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.5 | 4.01× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.4 | 112.9 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.6 | 132.5 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| broadcast shapes | 1,024 elements | 756.5 | 188.1 | 4.02× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.2 | 135.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,229.5 | 1,542.0 | 4.04× faster |
| in-place mod | 1,024 elements | 2,020.5 | 500.0 | 4.04× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,541.0 | 875.0 | 4.05× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.1 | 135.5 | 4.05× faster |
| Output reuse: less equal | 512 × 3, float64 | 962.5 | 237.5 | 4.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,250.0 | 1,542.0 | 4.05× faster |
| Output reuse: equal | 512 × 3, float64 | 966.6 | 237.5 | 4.07× faster |
| Output reuse: greater equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.8 | 135.0 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 542.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,437.5 | 1,333.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 527.0 | 129.1 | 4.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,042.0 | 500.0 | 4.08× faster |
| Output reuse: less | 512 × 3, float64 | 970.8 | 237.5 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,645.8 | 402.1 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| 2D vector addition | indexed row, tuple as right operand | 528.5 | 128.6 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.6 | 125.4 | 4.11× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.0 | 127.8 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,672.9 | 404.2 | 4.14× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 687.5 | 166.0 | 4.14× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,125.0 | 270.9 | 4.15× faster |
| fromiter | 1,024 elements | 11,804.6 | 2,835.2 | 4.16× faster |
| in-place left shift | 3 elements | 520.5 | 125.0 | 4.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,035.5 | 487.5 | 4.18× faster |
| Array method: mean | 1,024 elements | 1,372.5 | 328.7 | 4.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,625.5 | 2,541.0 | 4.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,916.5 | 458.0 | 4.18× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: right shift | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 470.9 | 112.5 | 4.19× faster |
| argmax | 1,024 elements | 1,301.9 | 310.0 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.8 | 504.2 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.0 | 130.8 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.8 | 130.0 | 4.21× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,841.2 | 4,704.8 | 4.22× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,604.0 | 854.5 | 4.22× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| Output reuse: left shift | 8 × 3, int64 | 475.0 | 112.5 | 4.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 750.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 542.0 | 4.23× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 539.1 | 127.4 | 4.23× faster |
| 3D vector addition | indexed row, tuple as right operand | 551.3 | 130.2 | 4.23× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,254.2 | 766.6 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 709.0 | 167.0 | 4.25× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.8 | 4.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 604.2 | 141.7 | 4.26× faster |
| Array method: sum | 3 elements | 377.8 | 88.6 | 4.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,667.0 | 625.0 | 4.27× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 709.0 | 166.0 | 4.27× faster |
| ptp | 1,024 elements | 1,504.6 | 352.1 | 4.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,425.0 | 333.3 | 4.28× faster |
| cumsum | 1,024 elements | 4,472.3 | 1,045.0 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 540.8 | 126.3 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 785.5 | 183.4 | 4.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.0 | 834.0 | 4.30× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,277.1 | 762.5 | 4.30× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,687.5 | 625.0 | 4.30× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,166.7 | 270.9 | 4.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,770.5 | 2,500.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,291.5 | 1,458.0 | 4.32× faster |
| interp.unordered | 3 elements | 498.1 | 115.4 | 4.32× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,083.0 | 250.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| Arguments: searchsorted right | 8 elements | 650.0 | 150.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 125.0 | 4.34× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 854.5 | 4.34× faster |
| meshgrid | two 3-element vectors | 5,756.5 | 1,326.0 | 4.34× faster |
| Array protocol: iter | 1,024 int64 elements | 20,115.4 | 4,627.5 | 4.35× faster |
| Arguments: ones like shape | 8 × 3, float64 | 808.4 | 185.4 | 4.36× faster |
| bincount | 1,024 elements | 1,549.6 | 355.0 | 4.37× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 458.0 | 4.37× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,166.7 | 266.7 | 4.37× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 2,167.0 | 4.38× faster |
| array split | 1,024 elements | 3,504.4 | 798.5 | 4.39× faster |
| identity | 2 × 2 | 906.5 | 206.5 | 4.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 541.0 | 4.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 1,250.0 | 4.40× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,750.0 | 625.0 | 4.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,162.5 | 945.8 | 4.40× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,854.0 | 875.0 | 4.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,041.0 | 917.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| interp | 3 elements | 498.1 | 112.9 | 4.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 4,791.5 | 1,083.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.8 | 466.7 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,708.5 | 834.0 | 4.45× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,604.5 | 583.5 | 4.46× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,750.0 | 1,062.5 | 4.47× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,945.9 | 1,104.1 | 4.48× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 937.5 | 209.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,625.0 | 583.5 | 4.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 825.0 | 183.3 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,437.5 | 541.0 | 4.51× faster |
| split | 1,024 elements | 3,836.9 | 849.8 | 4.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,959.0 | 875.0 | 4.52× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,270.5 | 500.0 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,458.5 | 541.0 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,375.0 | 520.5 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,520.5 | 333.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.5 | 292.0 | 4.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,667.0 | 583.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,667.0 | 583.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.5 | 500.0 | 4.58× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,334.0 | 291.0 | 4.58× faster |
| broadcast to | 1,024 elements | 1,396.5 | 304.0 | 4.59× faster |
| 2D vector addition | existing row, tuple as left operand | 454.5 | 98.9 | 4.60× faster |
| array split | 3 elements | 3,032.7 | 659.6 | 4.60× faster |
| broadcast to | 3 elements | 1,396.7 | 303.3 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 958.0 | 208.0 | 4.61× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,645.5 | 791.0 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.3 | 97.7 | 4.61× faster |
| prod | 1,024 elements | 2,160.2 | 467.7 | 4.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,542.0 | 333.0 | 4.63× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,354.5 | 292.0 | 4.64× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.9 | 97.8 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,708.0 | 583.0 | 4.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,292.0 | 708.0 | 4.65× faster |
| indices | 32 × 32 | 2,069.2 | 444.2 | 4.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 583.0 | 125.0 | 4.66× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.0 | 875.0 | 4.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 750.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,333.5 | 500.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,822.9 | 1,460.4 | 4.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 458.3 | 4.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,542.0 | 542.0 | 4.69× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,350.0 | 287.5 | 4.70× faster |
| 2D vector addition | existing row, tuple as right operand | 454.6 | 96.8 | 4.70× faster |
| where | 3 elements | 519.0 | 110.5 | 4.70× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,233.4 | 475.0 | 4.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 770.5 | 4.70× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| full | 3 elements | 470.2 | 99.8 | 4.71× faster |
| split | 3 elements | 3,367.5 | 714.6 | 4.71× faster |
| matmul | 3 elements | 514.2 | 109.1 | 4.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,593.7 | 550.0 | 4.72× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 291.5 | 4.72× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.0 | 93.0 | 4.72× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| ones like | 1,024 elements | 859.8 | 181.9 | 4.73× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,437.5 | 2,208.0 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.0 | 625.0 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.9 | 95.4 | 4.74× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 792.0 | 167.0 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 3D vector subtraction | existing row, tuple as left operand | 475.4 | 100.2 | 4.74× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,354.0 | 917.0 | 4.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,770.5 | 583.0 | 4.75× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,583.0 | 333.0 | 4.75× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 445.8 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,584.0 | 542.0 | 4.77× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.3 | 94.1 | 4.77× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,395.5 | 292.0 | 4.78× faster |
| zeros like: dtype=float | 512 elements | 816.7 | 170.8 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,777.1 | 6,854.2 | 4.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 312.5 | 4.80× faster |
| 3D vector addition | existing row, tuple as left operand | 478.1 | 99.5 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 479.1 | 99.6 | 4.81× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,417.0 | 917.0 | 4.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 441.9 | 91.6 | 4.82× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,879.2 | 1,008.3 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| zeros like | 1,024 elements | 803.0 | 165.8 | 4.84× faster |
| full like | 3 elements | 575.0 | 118.7 | 4.84× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,041.0 | 833.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.5 | 291.0 | 4.87× faster |
| flatnonzero | 1,024 elements | 2,628.1 | 539.8 | 4.87× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| zeros like: dtype=int | 512 elements | 812.5 | 166.6 | 4.88× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 333.0 | 4.88× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,645.5 | 542.0 | 4.88× faster |
| nonzero | 1,024 elements | 2,385.8 | 487.7 | 4.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.0 | 94.6 | 4.89× faster |
| 3D vector addition | existing row, tuple as right operand | 477.7 | 97.6 | 4.89× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,616.6 | 329.2 | 4.91× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,458.5 | 500.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,666.0 | 542.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,437.5 | 292.0 | 4.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 270.5 | 4.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,312.5 | 875.0 | 4.93× faster |
| std | 1,024 elements | 5,378.7 | 1,091.0 | 4.93× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,521.0 | 917.0 | 4.93× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.5 | 96.6 | 4.93× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,542.0 | 312.5 | 4.93× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,291.5 | 667.0 | 4.93× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,883.3 | 583.4 | 4.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.4 | 583.3 | 4.94× faster |
| 3D vector subtraction | existing row, tuple as right operand | 474.4 | 95.8 | 4.95× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,541.5 | 917.0 | 4.95× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,875.0 | 577.1 | 4.98× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.1 | 93.3 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,666.0 | 334.0 | 4.99× faster |
| sum | 1,024 elements | 1,052.4 | 210.9 | 4.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,584.0 | 917.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 291.5 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.5 | 291.5 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,459.0 | 291.0 | 5.01× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,459.0 | 291.0 | 5.01× faster |
| remainder | 1,024 elements | 5,228.2 | 1,040.7 | 5.02× faster |
| Output reuse: stack | 512 × 3, float64 | 6,143.8 | 1,220.9 | 5.03× faster |
| mod | 1,024 elements | 5,241.4 | 1,040.5 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,716.6 | 5,879.2 | 5.05× faster |
| vecdot | 3 elements | 474.4 | 93.7 | 5.06× faster |
| repeat | 3 elements | 570.6 | 112.7 | 5.06× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,479.0 | 292.0 | 5.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 584.0 | 5.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,750.0 | 542.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,959.0 | 583.0 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,750.0 | 541.0 | 5.08× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,479.5 | 291.0 | 5.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 687.5 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,791.0 | 1,917.0 | 5.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,770.5 | 541.0 | 5.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,858.4 | 362.5 | 5.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 583.5 | 5.14× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 583.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,275.0 | 441.7 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| Output reuse: round | 8 × 3, float64 | 623.0 | 120.8 | 5.16× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,520.5 | 875.0 | 5.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 250.0 | 5.17× faster |
| amax | 1,024 elements | 910.7 | 175.9 | 5.18× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,377.0 | 5,862.5 | 5.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 458.0 | 5.19× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,270.5 | 437.5 | 5.19× faster |
| amin | 1,024 elements | 912.3 | 175.7 | 5.19× faster |
| integer operator.matmul | 3 elements, int64 | 494.1 | 95.0 | 5.20× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 791.6 | 152.1 | 5.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,520.5 | 292.0 | 5.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,562.5 | 875.0 | 5.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 375.0 | 5.22× faster |
| Arguments: take clip | 512 × 3, float64 | 4,460.4 | 854.2 | 5.22× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,021.0 | 1,917.0 | 5.23× faster |
| clip | 1,024 elements | 1,874.0 | 357.3 | 5.24× faster |
| Array method: all | 3 elements | 633.8 | 120.7 | 5.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,062.5 | 583.0 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 583.0 | 5.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,083.0 | 584.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 875.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 291.5 | 5.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,541.0 | 291.0 | 5.30× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,541.0 | 291.0 | 5.30× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,702.1 | 320.8 | 5.31× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 250.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 250.0 | 5.33× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 500.0 | 5.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 125.0 | 5.34× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,512.5 | 283.3 | 5.34× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D vector cross product | pre-existing rows | 306.3 | 57.2 | 5.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,791.5 | 708.0 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 291.5 | 5.36× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,562.5 | 291.5 | 5.36× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,791.5 | 5.36× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,459.0 | 458.5 | 5.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,792.0 | 520.5 | 5.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 542.0 | 5.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,020.5 | 375.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 270.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 270.5 | 5.39× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,709.0 | 500.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,583.0 | 292.0 | 5.42× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 584.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,437.5 | 1,000.0 | 5.44× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,583.0 | 291.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 291.0 | 5.44× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,583.5 | 291.0 | 5.44× faster |
| random.randint | 1,024 elements | 8,396.0 | 1,536.0 | 5.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 625.0 | 5.47× faster |
| zeros like: dtype=int | 8 elements | 708.3 | 129.2 | 5.48× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,792.0 | 5.49× faster |
| Array method: any | 1,024 elements | 1,111.9 | 202.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 458.0 | 5.50× faster |
| interp.unordered | 1,024 elements | 52,001.9 | 9,448.5 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,604.5 | 291.5 | 5.50× faster |
| zeros like: dtype=bool | 512 elements | 758.3 | 137.5 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| ravel multi index | 1,024 elements | 3,610.6 | 651.3 | 5.54× faster |
| zeros like: dtype=float | 8 elements | 716.6 | 129.2 | 5.55× faster |
| zeros like: dtype=bool | 8 elements | 716.7 | 129.2 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,527.0 | 275.0 | 5.55× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,529.2 | 275.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,625.0 | 292.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,625.0 | 292.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,437.5 | 437.5 | 5.57× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,396.0 | 250.0 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.5 | 417.0 | 5.60× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,000.0 | 708.0 | 5.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,416.0 | 250.0 | 5.66× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 708.0 | 125.0 | 5.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| rad2deg | 1,024 elements | 1,273.5 | 224.2 | 5.68× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,841.7 | 500.0 | 5.68× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,083.0 | 542.0 | 5.69× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,083.5 | 542.0 | 5.69× faster |
| linspace: dtype=float64 | 512 samples | 3,058.3 | 537.5 | 5.69× faster |
| radians | 1,024 elements | 1,272.9 | 223.7 | 5.69× faster |
| Array method: mean | 3 elements | 1,180.0 | 207.3 | 5.69× faster |
| deg2rad | 1,024 elements | 1,269.5 | 223.0 | 5.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,456.2 | 431.3 | 5.69× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,420.9 | 775.0 | 5.70× faster |
| degrees | 1,024 elements | 1,269.8 | 222.5 | 5.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,042.0 | 708.0 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 6,629.2 | 1,154.1 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,395.5 | 417.0 | 5.74× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,562.5 | 1,833.5 | 5.76× faster |
| fabs | 1,024 elements | 1,286.9 | 223.3 | 5.76× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,070.8 | 1,220.8 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,416.5 | 417.0 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,417.0 | 417.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,917.0 | 500.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 250.0 | 5.83× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,459.0 | 250.0 | 5.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 542.0 | 5.84× faster |
| tile | 1,024 elements | 1,887.7 | 322.9 | 5.85× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 270.5 | 5.85× faster |
| Output reuse: sum | 8 × 3, float64 | 1,170.8 | 200.0 | 5.85× faster |
| argmin | 3 elements | 614.6 | 104.8 | 5.86× faster |
| argmax | 3 elements | 614.4 | 104.2 | 5.90× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 500.0 | 5.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,479.5 | 250.0 | 5.92× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,208.5 | 542.0 | 5.92× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,458.5 | 583.0 | 5.93× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,379.2 | 400.0 | 5.95× faster |
| in-place floor divide | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place mod | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise and | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place bitwise xor | 3 elements | 500.0 | 84.0 | 5.95× faster |
| argwhere | 1,024 elements | 3,773.5 | 633.9 | 5.95× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,212.5 | 370.8 | 5.97× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,833.3 | 1,312.5 | 5.97× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,500.0 | 584.0 | 5.99× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 417.0 | 6.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,500.0 | 250.0 | 6.00× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,202.1 | 200.0 | 6.01× faster |
| searchsorted | 3 elements | 574.2 | 95.4 | 6.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 954.1 | 158.3 | 6.03× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,189.6 | 362.5 | 6.04× faster |
| unique: return index | 512 elements | 13,677.1 | 2,260.4 | 6.05× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,766.7 | 291.6 | 6.06× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 187.5 | 6.07× faster |
| inner | 3 elements | 467.5 | 76.9 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,041.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,042.0 | 500.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| around | 3 elements | 596.9 | 98.1 | 6.08× faster |
| hstack | 3 elements | 832.6 | 136.6 | 6.10× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,370.8 | 550.0 | 6.13× faster |
| operator.matmul | 3 elements | 518.5 | 84.4 | 6.14× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.7 | 287.5 | 6.15× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,562.5 | 416.7 | 6.15× faster |
| argsort | 3 elements, non-monotonic | 717.7 | 114.6 | 6.26× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,625.0 | 416.0 | 6.31× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,112.5 | 175.0 | 6.36× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,666.5 | 416.5 | 6.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,667.0 | 416.0 | 6.41× faster |
| mean | 1,024 elements | 1,565.6 | 244.2 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.4 | 191.7 | 6.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 541.0 | 6.47× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.3 | 1,337.5 | 6.49× faster |
| linspace: dtype=int64 | 512 samples | 3,789.6 | 583.4 | 6.50× faster |
| unique: return index | 8 elements | 2,587.5 | 395.8 | 6.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,662.5 | 254.2 | 6.54× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,208.0 | 792.0 | 6.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,667.0 | 708.0 | 6.59× faster |
| 3D vector dot product | pre-existing rows | 363.4 | 55.0 | 6.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,595.8 | 845.9 | 6.62× faster |
| dot | 3 elements | 363.9 | 55.0 | 6.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,042.0 | 458.0 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,216.6 | 783.3 | 6.66× faster |
| 2D vector dot product | pre-existing rows | 362.8 | 54.3 | 6.68× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,395.5 | 208.5 | 6.69× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,792.0 | 417.0 | 6.70× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 137.5 | 6.70× faster |
| diagflat | 32 elements | 2,520.0 | 375.4 | 6.71× faster |
| ones | 3 elements | 539.9 | 80.0 | 6.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,041.7 | 154.2 | 6.76× faster |
| Output reuse: logical and | 8 × 3, float64 | 931.3 | 137.5 | 6.77× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,104.5 | 458.0 | 6.78× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.0 | 208.0 | 6.81× faster |
| Output reuse: any | 8 × 3, float64 | 1,166.6 | 170.9 | 6.83× faster |
| Output reuse: all | 8 × 3, float64 | 1,166.7 | 170.8 | 6.83× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,709.0 | 395.5 | 6.85× faster |
| Output reuse: amin | 8 × 3, float64 | 1,229.2 | 179.2 | 6.86× faster |
| Arguments: unique options | 512 elements | 20,295.8 | 2,958.3 | 6.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,291.5 | 625.0 | 6.87× faster |
| Output reuse: all | 512 × 3, float64 | 4,504.2 | 654.2 | 6.89× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,458.0 | 500.0 | 6.92× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 791.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 208.5 | 6.99× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,541.5 | 792.0 | 7.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,750.0 | 250.0 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,722.9 | 1,812.5 | 7.02× faster |
| Output reuse: logical or | 8 × 3, float64 | 937.5 | 133.3 | 7.03× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.0 | 417.0 | 7.04× faster |
| ones like | 3 elements | 695.8 | 98.5 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| round | 3 elements | 590.8 | 83.6 | 7.07× faster |
| isclose | 1,024 elements | 9,634.6 | 1,360.2 | 7.08× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,445.8 | 1,754.2 | 7.09× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,418.7 | 1,750.0 | 7.10× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 416.0 | 7.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,812.5 | 395.5 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,166.6 | 304.1 | 7.12× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,493.7 | 350.0 | 7.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,084.0 | 292.0 | 7.14× faster |
| squared length | 3 elements | 383.4 | 53.7 | 7.14× faster |
| 3D vector squared length | pre-existing rows | 383.6 | 53.7 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,084.0 | 291.0 | 7.16× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 209.0 | 7.18× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,292.0 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 382.7 | 53.1 | 7.21× faster |
| argmin | 1,024 elements | 1,300.4 | 180.4 | 7.21× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,500.0 | 208.0 | 7.21× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,125.0 | 709.0 | 7.23× faster |
| linspace: dtype=bool | 512 samples | 3,475.0 | 479.2 | 7.25× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.0 | 1,604.5 | 7.30× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 337.5 | 7.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,375.0 | 458.0 | 7.37× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,175.0 | 6,798.0 | 7.38× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.5 | 7.40× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,542.0 | 208.5 | 7.40× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,104.5 | 417.0 | 7.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,125.0 | 417.0 | 7.49× faster |
| allclose | 1,024 elements | 10,671.7 | 1,424.0 | 7.49× faster |
| linspace: dtype=float64 | 8 samples | 2,627.1 | 350.0 | 7.51× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,879.1 | 383.4 | 7.51× faster |
| linspace: dtype=int64 | 8 samples | 3,012.5 | 400.0 | 7.53× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,506.3 | 200.0 | 7.53× faster |
| ptp | 3 elements | 1,315.6 | 174.6 | 7.53× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,583.0 | 209.0 | 7.57× faster |
| outer | 3 elements | 1,098.3 | 144.0 | 7.63× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.2 | 125.0 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| isposinf | 1,024 elements | 1,490.4 | 195.0 | 7.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,854.5 | 500.0 | 7.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 375.0 | 7.72× faster |
| Arguments: interp period | 8 elements | 5,408.3 | 700.0 | 7.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,950.0 | 2,708.3 | 7.74× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,518.7 | 195.8 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,180.8 | 537.3 | 7.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,106.2 | 141.7 | 7.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,583.5 | 459.0 | 7.81× faster |
| Array protocol: contains | 1,024 int64 elements | 1,165.0 | 149.1 | 7.81× faster |
| cumsum | 3 elements | 863.1 | 110.2 | 7.83× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,291.0 | 417.0 | 7.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,333.0 | 417.0 | 7.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,000.0 | 250.0 | 8.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.5 | 708.0 | 8.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,333.0 | 416.0 | 8.01× faster |
| outer | 1,024 elements | 8,589.8 | 1,070.4 | 8.02× faster |
| isneginf | 3 elements | 785.2 | 97.7 | 8.04× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,187.5 | 395.5 | 8.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 975.0 | 120.8 | 8.07× faster |
| random.uniform | 3 elements | 1,060.4 | 131.0 | 8.09× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,042.0 | 375.0 | 8.11× faster |
| Output reuse: isneginf | 8 × 3, float64 | 812.5 | 100.0 | 8.12× faster |
| squared distance | 3 elements | 627.3 | 76.7 | 8.18× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,583.5 | 1,416.0 | 8.18× faster |
| 3D vector squared distance | pre-existing rows | 632.3 | 76.9 | 8.22× faster |
| prod | 3 elements | 846.5 | 102.9 | 8.23× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,652.1 | 200.0 | 8.26× faster |
| linspace: dtype=bool | 8 samples | 2,789.6 | 337.5 | 8.27× faster |
| zeros like | 3 elements | 641.5 | 77.4 | 8.29× faster |
| linspace: endpoint=False | 512 samples | 2,639.6 | 316.7 | 8.33× faster |
| linspace: retstep=True | 512 samples | 2,850.0 | 341.7 | 8.34× faster |
| cross | 1,024 × 3 | 14,981.9 | 1,795.3 | 8.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,637.5 | 195.9 | 8.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,181.3 | 500.0 | 8.36× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,225.0 | 145.9 | 8.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,166.5 | 375.0 | 8.44× faster |
| 2D vector squared distance | pre-existing rows | 628.2 | 74.3 | 8.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| indices | 2 × 2 | 1,499.4 | 177.1 | 8.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,477.1 | 645.9 | 8.48× faster |
| diagflat | 3 elements | 2,216.3 | 260.0 | 8.52× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,792.0 | 209.0 | 8.57× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| cumprod | 3 elements | 810.5 | 93.5 | 8.67× faster |
| any | 3 elements | 1,094.8 | 125.6 | 8.72× faster |
| linspace: retstep=True | 8 samples | 2,445.8 | 279.1 | 8.76× faster |
| Output reuse: take | 512 × 3, float64 | 3,897.9 | 441.7 | 8.82× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,114.6 | 125.0 | 8.92× faster |
| linspace: endpoint=False | 8 samples | 2,233.3 | 250.0 | 8.93× faster |
| interp.periodic | 3 elements | 5,186.5 | 573.3 | 9.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,166.0 | 458.0 | 9.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,241.7 | 2,216.7 | 9.13× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 458.0 | 9.19× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,729.5 | 187.5 | 9.22× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,312.5 | 250.0 | 9.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,195.8 | 129.2 | 9.26× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,333.0 | 250.0 | 9.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,229.5 | 666.0 | 9.35× faster |
| amax | 3 elements | 820.5 | 87.7 | 9.36× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,375.0 | 358.4 | 9.42× faster |
| distance | 3 elements | 971.2 | 102.8 | 9.45× faster |
| 3D vector distance | pre-existing rows | 972.4 | 102.9 | 9.45× faster |
| amin | 3 elements | 820.6 | 86.8 | 9.45× faster |
| sum | 3 elements | 856.2 | 90.2 | 9.49× faster |
| linspace | 1,024 elements | 2,991.6 | 312.9 | 9.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,188.0 | 645.5 | 9.59× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,162.5 | 225.0 | 9.61× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,179.2 | 225.0 | 9.69× faster |
| 2D vector distance | pre-existing rows | 972.2 | 99.9 | 9.73× faster |
| clip | 3 elements | 1,151.3 | 118.0 | 9.76× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,562.0 | 666.0 | 9.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,187.5 | 625.0 | 9.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,208.5 | 625.0 | 9.93× faster |
| roll | 1,024 elements | 3,496.0 | 346.7 | 10.08× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,810.5 | 175.0 | 10.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,521.0 | 625.0 | 10.43× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.8 | 100.0 | 10.46× faster |
| isposinf | 3 elements | 1,022.5 | 97.7 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,542.0 | 625.0 | 10.47× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,542.0 | 625.0 | 10.47× faster |
| Output reuse: mean | 8 × 3, float64 | 2,133.4 | 200.0 | 10.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,700.0 | 156.3 | 10.88× faster |
| linalg.norm | 3 elements | 681.4 | 62.0 | 10.99× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,408.4 | 673.0 | 11.01× faster |
| 3D vector length (norm) | pre-existing rows | 685.7 | 62.0 | 11.06× faster |
| mean | 3 elements | 1,363.5 | 122.9 | 11.09× faster |
| 2D vector length (norm) | pre-existing rows | 683.1 | 61.1 | 11.18× faster |
| nansum | 3 elements, finite/NaN | 2,126.7 | 188.5 | 11.28× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 208.0 | 11.42× faster |
| random.randint | 3 elements | 2,138.3 | 185.6 | 11.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 208.0 | 11.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,459.0 | 209.0 | 11.77× faster |
| any | 1,024 elements | 1,475.0 | 125.2 | 11.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 15,158.3 | 1,272.9 | 11.91× faster |
| interp | 1,024 elements | 4,866.0 | 399.6 | 12.18× faster |
| all | 3 elements | 1,047.0 | 85.7 | 12.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,937.5 | 479.5 | 12.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,504.2 | 120.9 | 12.44× faster |
| Output reuse: var | 8 × 3, float64 | 5,118.7 | 410.4 | 12.47× faster |
| unique: return counts | 8 elements | 4,406.2 | 350.0 | 12.59× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,552.1 | 200.0 | 12.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,875.0 | 458.5 | 12.81× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.5 | 12.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,895.5 | 458.0 | 12.87× faster |
| determinant | 3 × 3 | 1,457.5 | 110.8 | 13.15× faster |
| roll | 3 elements | 3,278.5 | 249.0 | 13.17× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,691.7 | 2,325.0 | 13.20× faster |
| linalg.det | 3 × 3 | 1,465.4 | 110.9 | 13.21× faster |
| Output reuse: std | 8 × 3, float64 | 5,404.2 | 404.2 | 13.37× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,672.9 | 570.8 | 13.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,208.0 | 459.0 | 13.53× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,337.5 | 2,308.3 | 13.58× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,250.0 | 458.5 | 13.63× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 458.0 | 13.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,291.0 | 459.0 | 13.71× faster |
| argwhere | 3 elements | 1,270.7 | 91.1 | 13.95× faster |
| tile | 3 elements | 1,613.7 | 114.6 | 14.08× faster |
| Arguments: unique equal nan | 8 elements | 4,356.3 | 308.3 | 14.13× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,333.0 | 375.0 | 14.22× faster |
| linspace | 3 elements | 2,280.0 | 160.1 | 14.24× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,900.0 | 133.3 | 14.25× faster |
| normalize | 3 elements | 1,091.3 | 76.3 | 14.30× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 3,000.0 | 208.0 | 14.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,417.0 | 375.0 | 14.45× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,770.8 | 2,329.2 | 14.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,437.5 | 375.0 | 14.50× faster |
| 3D vector normalization | pre-existing rows | 1,129.3 | 76.5 | 14.76× faster |
| 2D vector normalization | pre-existing rows | 1,121.9 | 75.2 | 14.92× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,979.5 | 333.0 | 14.95× faster |
| Arguments: unique options | 8 elements | 7,660.5 | 508.4 | 15.07× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,893.8 | 454.1 | 15.18× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,279.1 | 345.8 | 15.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,792.0 | 375.0 | 15.45× faster |
| Arguments: var correction | 8 × 3, float64 | 5,210.4 | 333.3 | 15.63× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,781.2 | 816.6 | 15.65× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 312.5 | 16.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,539.6 | 1,716.7 | 16.04× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,964.6 | 433.3 | 16.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,664.5 | 1,716.7 | 16.11× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,350.0 | 145.8 | 16.12× faster |
| nanmax | 3 elements, finite/NaN | 1,510.4 | 92.7 | 16.29× faster |
| nanmin | 3 elements, finite/NaN | 1,516.0 | 92.9 | 16.32× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,458.5 | 334.0 | 16.34× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,317.1 | 1,641.9 | 16.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,456.2 | 1,695.8 | 16.78× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,481.2 | 1,691.7 | 16.84× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,687.5 | 333.0 | 17.08× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,139.6 | 300.0 | 17.13× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,570.8 | 325.0 | 17.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,750.5 | 333.0 | 17.27× faster |
| random.seed | seed value | 1,513.5 | 87.5 | 17.30× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,627.0 | 1,452.1 | 17.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,441.7 | 308.3 | 17.65× faster |
| Arguments: std correction | 8 × 3, float64 | 5,456.3 | 308.4 | 17.69× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,991.7 | 1,445.9 | 17.98× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 208.0 | 18.33× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,383.3 | 1,425.0 | 18.51× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,527.0 | 1,425.0 | 18.62× faster |
| Array protocol: contains | 3 int64 elements | 963.6 | 50.6 | 19.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,816.7 | 704.2 | 19.62× faster |
| unique | 3 elements | 3,917.0 | 183.4 | 21.36× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,487.5 | 2,304.2 | 22.35× faster |
| unique | 1,024 elements | 13,596.2 | 525.8 | 25.86× faster |
| std | 3 elements | 4,656.7 | 180.0 | 25.87× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,002.1 | 602.1 | 26.58× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,184.0 | 1,293.7 | 28.74× faster |
| unique: axis=0, return index | 8 × 2 | 13,143.8 | 441.6 | 29.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,247.9 | 608.3 | 30.00× faster |
| unique: axis=0, return counts | 512 × 2 | 126,508.3 | 3,977.1 | 31.81× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,720.8 | 5,422.9 | 31.85× faster |
| unique: axis=0, return counts | 8 × 2 | 14,860.4 | 445.8 | 33.33× faster |
| isclose | 3 elements | 7,361.5 | 212.9 | 34.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,506.3 | 4,072.9 | 34.74× faster |
| unique: axis=0, return index | 512 × 2 | 134,264.6 | 3,447.9 | 38.94× faster |
| allclose | 3 elements | 8,266.3 | 122.5 | 67.48× faster |
| 3D vector cross product | pre-existing rows | 9,531.9 | 81.1 | 117.53× faster |
| cross | 3 elements | 9,564.1 | 80.8 | 118.37× faster |
| Array protocol: repr | 3 int64 elements | 10,027.7 | 81.5 | 123.04× faster |
| coplanar | 4 points | 11,725.8 | 49.4 | 237.36× faster |
| coplanar | 1,024 points | 694,648.3 | 1,082.3 | 641.83× faster |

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

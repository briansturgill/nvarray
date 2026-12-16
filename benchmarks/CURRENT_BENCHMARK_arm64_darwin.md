# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **4.83× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: reshape **NumPy wins** | 1,024 elements | 146.0 | 152.3 | 1.04× slower |
| exp **NumPy wins** | 1,024 elements | 2,750.0 | 2,801.7 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.3 | 59.2 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.7 | 59.4 | 1.01× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,970.8 | 3,987.5 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 38.0 | 38.0 | same speed |
| asarray | 1,024 elements | 58.5 | 58.5 | same speed |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,929.2 | 1.01× faster |
| Output reuse: exp | 8 × 3, float64 | 308.3 | 304.2 | 1.01× faster |
| asarray | 3 elements | 59.0 | 58.1 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,837.5 | 1.02× faster |
| Array method: ravel | 3 elements | 99.7 | 95.0 | 1.05× faster |
| Array method: ravel | 1,024 elements | 99.7 | 95.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 226.9 | 213.0 | 1.07× faster |
| Array protocol: reversed | 3 int64 elements | 207.8 | 194.5 | 1.07× faster |
| Array method: tolist | 3 elements | 113.2 | 103.7 | 1.09× faster |
| Array method: tobytes | 3 elements | 86.1 | 78.5 | 1.10× faster |
| Array method: tolist | 1,024 elements | 12,067.9 | 10,913.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,425.6 | 46,731.3 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 66,042.3 | 58,495.4 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 58,637.3 | 51,351.5 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,807.3 | 38,504.6 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,248.3 | 1,071.6 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 112.5 | 95.9 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 116.6 | 98.0 | 1.19× faster |
| Array method: reshape | 3 elements | 145.9 | 121.9 | 1.20× faster |
| Array method: transpose | 3 elements | 154.0 | 128.5 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 116.6 | 95.9 | 1.22× faster |
| Arguments: array copy | 512 × 3, float64 | 116.6 | 95.8 | 1.22× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,270.8 | 5,137.5 | 1.22× faster |
| Array method: transpose | 1,024 elements | 156.9 | 128.5 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 167.1 | 134.8 | 1.24× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 420.8 | 337.5 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,754.1 | 5,360.4 | 1.26× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,320.8 | 1.28× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.4 | 104.0 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 709.0 | 1.29× faster |
| arcsinh | 1,024 elements | 7,263.1 | 5,584.0 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,084.0 | 16,917.0 | 1.31× faster |
| Output reuse: sqrt | 512 × 3, float64 | 766.7 | 583.4 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 120.9 | 91.7 | 1.32× faster |
| Arguments: astype copy | 512 × 3, float64 | 120.9 | 91.7 | 1.32× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 500.0 | 375.0 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,354.5 | 16,750.0 | 1.33× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 15,268.8 | 11,304.2 | 1.35× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 15,314.6 | 11,300.0 | 1.36× faster |
| zeros | 1,024 elements | 242.3 | 177.1 | 1.37× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,614.5 | 11,366.7 | 1.37× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| Array protocol: unpickle | 1,024 int64 elements | 1,994.1 | 1,448.6 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,486.9 | 1,074.8 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,396.0 | 5,312.5 | 1.39× faster |
| float64 | scalar 1,024 | 86.5 | 61.7 | 1.40× faster |
| float64 | scalar 3 | 86.9 | 61.7 | 1.41× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 708.5 | 500.0 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,167.0 | 1.46× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,209.0 | 1.46× faster |
| Output reuse: divmod | 8 × 3, float64 | 845.9 | 570.8 | 1.48× faster |
| nvarray | 1,024 elements | 239.4 | 161.4 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 325.0 | 216.7 | 1.50× faster |
| Output reuse: log10 | 8 × 3, float64 | 331.2 | 220.8 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,741.6 | 2,487.5 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,542.0 | 5,000.0 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 333.4 | 220.8 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 333.4 | 220.8 | 1.51× faster |
| Output reuse: log2 | 8 × 3, float64 | 320.9 | 212.5 | 1.51× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,358.3 | 895.8 | 1.52× faster |
| sqrt | 1,024 elements | 596.1 | 392.7 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,125.0 | 1.52× faster |
| flip | 3 elements | 271.0 | 177.5 | 1.53× faster |
| flip | 1,024 elements | 272.1 | 177.9 | 1.53× faster |
| Output reuse: sinh | 8 × 3, float64 | 329.2 | 212.5 | 1.55× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 6,208.0 | 1.55× faster |
| repeat | 1,024 elements | 1,274.8 | 820.6 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 375.0 | 1.56× faster |
| Output reuse: trunc | 512 × 3, float64 | 441.6 | 283.4 | 1.56× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 283.4 | 1.56× faster |
| iterable | 3 elements | 92.7 | 59.4 | 1.56× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.5 | 1.56× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,042.0 | 667.0 | 1.56× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 520.5 | 333.0 | 1.56× faster |
| iterable | 1,024 elements | 92.7 | 59.2 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 345.9 | 220.8 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 222.9 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 320.8 | 204.2 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,791.5 | 4,937.5 | 1.58× faster |
| Output reuse: sin | 8 × 3, float64 | 316.7 | 200.0 | 1.58× faster |
| Output reuse: sign | 512 × 3, float64 | 1,041.7 | 654.2 | 1.59× faster |
| Output reuse: arccos | 8 × 3, float64 | 345.8 | 216.7 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,772.9 | 2,362.5 | 1.60× faster |
| Output reuse: log | 512 × 3, float64 | 4,714.6 | 2,945.8 | 1.60× faster |
| Output reuse: cos | 8 × 3, float64 | 320.9 | 200.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,179.1 | 733.3 | 1.61× faster |
| maximum | 1,024 elements | 497.8 | 309.1 | 1.61× faster |
| var | 1,024 elements | 5,109.0 | 3,162.5 | 1.62× faster |
| Array method: flatten | 1,024 elements | 344.9 | 213.3 | 1.62× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.0 | 1.62× faster |
| log | 1,024 elements | 3,246.5 | 2,005.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 334.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 345.1 | 212.5 | 1.62× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 541.0 | 333.0 | 1.62× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,095.8 | 1,281.2 | 1.64× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 920.8 | 562.5 | 1.64× faster |
| minimum | 1,024 elements | 498.0 | 304.2 | 1.64× faster |
| Output reuse: arcsin | 8 × 3, float64 | 348.0 | 212.5 | 1.64× faster |
| isnan | 1,024 elements | 383.5 | 233.7 | 1.64× faster |
| sqrt out | 512 elements | 431.3 | 262.5 | 1.64× faster |
| Output reuse: tan | 8 × 3, float64 | 329.2 | 200.0 | 1.65× faster |
| isinf | 1,024 elements | 386.5 | 234.4 | 1.65× faster |
| empty | 1,024 elements | 149.4 | 90.1 | 1.66× faster |
| Output reuse: abs | 512 × 3, float64 | 450.0 | 270.8 | 1.66× faster |
| Output reuse: invert | 512 × 3, int64 | 433.3 | 260.5 | 1.66× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| nvarray | 3 elements | 127.1 | 76.2 | 1.67× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,758.3 | 2,847.9 | 1.67× faster |
| array | 3 elements | 224.2 | 134.1 | 1.67× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 266.6 | 1.67× faster |
| Output reuse: sin | 512 × 3, float64 | 3,777.1 | 2,237.5 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 1,908.8 | 1,127.6 | 1.69× faster |
| zeros | 3 elements | 127.2 | 75.1 | 1.69× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 258.3 | 1.69× faster |
| ndim | 1,024 elements | 119.8 | 70.6 | 1.70× faster |
| Array method: flatten | 3 elements | 176.9 | 104.1 | 1.70× faster |
| empty | 3 elements | 120.6 | 70.9 | 1.70× faster |
| log2 | 1,024 elements | 3,300.8 | 1,938.1 | 1.70× faster |
| var | 3 elements | 4,381.3 | 2,563.5 | 1.71× faster |
| ndim | 3 elements | 120.4 | 70.4 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,625.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,542.0 | 2,625.0 | 1.73× faster |
| Array method: copy | 3 elements | 172.2 | 99.4 | 1.73× faster |
| trunc | 1,024 elements | 406.0 | 233.5 | 1.74× faster |
| Output reuse: floor | 512 × 3, float64 | 445.8 | 256.2 | 1.74× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,145.5 | 5,250.0 | 1.74× faster |
| trunc | 3 elements | 237.5 | 135.6 | 1.75× faster |
| frombuffer.writable | 1,024 elements | 139.8 | 79.8 | 1.75× faster |
| frombuffer.writable | 3 elements | 139.6 | 79.6 | 1.75× faster |
| Output reuse: ceil | 512 × 3, float64 | 445.9 | 254.1 | 1.75× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,208.0 | 1.76× faster |
| logical not | 1,024 elements | 634.9 | 360.6 | 1.76× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 917.0 | 520.5 | 1.76× faster |
| round.decimals | 1,024 elements | 1,983.1 | 1,125.0 | 1.76× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,771.0 | 1.76× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,204.2 | 2,941.7 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,031.2 | 5,660.4 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,063.1 | 1,728.3 | 1.77× faster |
| integer subtract | 1,024 elements, int64 | 448.2 | 252.3 | 1.78× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 383.3 | 1.78× faster |
| around.decimals | 1,024 elements | 1,978.3 | 1,109.6 | 1.78× faster |
| Output reuse: radians | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 275.0 | 154.2 | 1.78× faster |
| Output reuse: signbit | 512 × 3, float64 | 379.1 | 212.5 | 1.78× faster |
| log10 | 1,024 elements | 3,573.5 | 2,002.1 | 1.78× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,354.5 | 5,791.0 | 1.79× faster |
| Arguments: empty like shape | 8 × 3, float64 | 283.3 | 158.4 | 1.79× faster |
| cos | 1,024 elements | 2,850.2 | 1,592.1 | 1.79× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,208.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 583.3 | 325.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 441.6 | 245.8 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,125.0 | 5,625.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 416.0 | 1.80× faster |
| concatenate | 1,024 elements | 681.5 | 376.3 | 1.81× faster |
| add | 1,024 elements | 459.0 | 253.3 | 1.81× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 741.7 | 408.3 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,145.5 | 1.82× faster |
| multiply | 1,024 elements | 456.4 | 250.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,417.0 | 2,416.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 170.8 | 1.83× faster |
| subtract | 1,024 elements | 456.2 | 249.2 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.5 | 333.3 | 1.83× faster |
| sin | 1,024 elements | 2,772.3 | 1,509.9 | 1.84× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,417.0 | 5,125.0 | 1.84× faster |
| fmax | 1,024 elements | 504.8 | 274.4 | 1.84× faster |
| fmin | 1,024 elements | 505.8 | 273.7 | 1.85× faster |
| where(condition): 1d | 8 elements | 262.5 | 141.7 | 1.85× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.9 | 441.6 | 1.86× faster |
| isfinite | 1,024 elements | 378.7 | 203.7 | 1.86× faster |
| mod | 3 elements | 269.8 | 145.1 | 1.86× faster |
| Arguments: bincount weights | 8 elements | 358.3 | 191.7 | 1.87× faster |
| remainder | 3 elements | 271.7 | 144.9 | 1.88× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 437.5 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,292.0 | 6,542.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,542.0 | 2,417.0 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 825.0 | 437.5 | 1.89× faster |
| integer operator.subtract | 1,024 elements, int64 | 462.3 | 244.8 | 1.89× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 827.0 | 437.5 | 1.89× faster |
| square | 1,024 elements | 405.8 | 214.4 | 1.89× faster |
| integer multiply | 1,024 elements, int64 | 724.6 | 382.2 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 791.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 505.6 | 266.3 | 1.90× faster |
| divide | 1,024 elements | 484.2 | 254.6 | 1.90× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,334.0 | 5,417.0 | 1.91× faster |
| Output reuse: square | 8 × 3, float64 | 262.5 | 137.5 | 1.91× faster |
| true divide | 1,024 elements | 486.2 | 254.6 | 1.91× faster |
| rint | 1,024 elements | 391.5 | 205.0 | 1.91× faster |
| right shift | 1,024 elements | 492.2 | 257.7 | 1.91× faster |
| fmin.different | 1,024 elements | 480.8 | 251.5 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 318.8 | 166.6 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 959.0 | 500.0 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,545.8 | 2,362.5 | 1.92× faster |
| operator.left shift | 1,024 elements | 474.2 | 246.4 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,166.0 | 1,125.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,167.0 | 1,125.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,458.0 | 1,791.5 | 1.93× faster |
| fromiter | 3 elements | 348.3 | 179.8 | 1.94× faster |
| sinh | 1,024 elements | 3,496.0 | 1,803.7 | 1.94× faster |
| sin out | 8 elements | 275.0 | 141.7 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,625.0 | 4,958.0 | 1.94× faster |
| size | 3 elements | 144.6 | 74.4 | 1.94× faster |
| bincount | 3 elements | 232.9 | 119.8 | 1.94× faster |
| bitwise xor | 1,024 elements | 451.1 | 231.9 | 1.95× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,556.3 | 800.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,084.0 | 1,584.0 | 1.95× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,166.0 | 1,625.0 | 1.95× faster |
| bitwise or | 1,024 elements | 453.0 | 232.3 | 1.95× faster |
| left shift | 1,024 elements | 462.6 | 237.2 | 1.95× faster |
| size | 1,024 elements | 144.4 | 74.0 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,708.4 | 2,412.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,792.0 | 1.95× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 416.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 845.3 | 431.6 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 310.4 | 158.4 | 1.96× faster |
| expm1 | 1,024 elements | 3,231.3 | 1,646.7 | 1.96× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,209.0 | 1,125.0 | 1.96× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 573.0 | 291.7 | 1.96× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,437.5 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,854.5 | 6,000.0 | 1.98× faster |
| integer operator.multiply | 1,024 elements, int64 | 741.5 | 374.6 | 1.98× faster |
| Output reuse: isfinite | 512 × 3, float64 | 404.2 | 204.1 | 1.98× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 343.8 | 173.0 | 1.99× faster |
| empty like | 3 elements | 177.1 | 89.0 | 1.99× faster |
| arccos | 1,024 elements | 4,174.0 | 2,097.4 | 1.99× faster |
| operator.xor | 1,024 elements | 465.5 | 233.7 | 1.99× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,231.2 | 3,120.8 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 917.0 | 459.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,083.0 | 1,042.0 | 2.00× faster |
| integer positive | 1,024 elements, int64 | 400.1 | 200.1 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,166.5 | 1,583.0 | 2.00× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 466.5 | 233.2 | 2.00× faster |
| integer less | 1,024 elements, int64 | 430.6 | 215.1 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 416.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 417.0 | 208.0 | 2.00× faster |
| integer less equal | 1,024 elements, int64 | 431.5 | 215.1 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 543.8 | 270.8 | 2.01× faster |
| bitwise and | 1,024 elements | 467.1 | 232.6 | 2.01× faster |
| Output reuse: add | 512 × 3, float64 | 604.2 | 300.0 | 2.01× faster |
| fmax | 3 elements | 266.5 | 132.3 | 2.01× faster |
| arcsinh | 3 elements | 250.8 | 124.4 | 2.02× faster |
| Arguments: fromiter count | 8 Python integers | 462.5 | 229.2 | 2.02× faster |
| Output reuse: isinf | 512 × 3, float64 | 420.9 | 208.4 | 2.02× faster |
| Output reuse: concatenate | 8 × 3, float64 | 577.1 | 285.5 | 2.02× faster |
| Array method: astype | 3 elements | 213.9 | 105.8 | 2.02× faster |
| integer greater | 1,024 elements, int64 | 435.1 | 215.1 | 2.02× faster |
| fabs | 3 elements | 234.8 | 116.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,441.7 | 2,191.6 | 2.03× faster |
| copy | 1,024 elements | 444.4 | 219.2 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 2,837.3 | 1,399.0 | 2.03× faster |
| Output reuse: trunc | 8 × 3, float64 | 262.5 | 129.2 | 2.03× faster |
| fmin | 3 elements | 267.3 | 131.5 | 2.03× faster |
| integer greater equal | 1,024 elements, int64 | 437.9 | 215.1 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 425.0 | 208.4 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 1,000.0 | 2.04× faster |
| integer not equal | 1,024 elements, int64 | 442.7 | 216.8 | 2.04× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| integer equal | 1,024 elements, int64 | 438.6 | 214.7 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,604.5 | 2,250.0 | 2.05× faster |
| Output reuse: floor divide | 8 × 3, float64 | 529.2 | 258.4 | 2.05× faster |
| integer abs | 1,024 elements, int64 | 405.6 | 198.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,621.7 | 789.0 | 2.06× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 5,875.0 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,354.5 | 6,479.5 | 2.06× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,062.5 | 1,000.0 | 2.06× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,837.5 | 2,829.2 | 2.06× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 687.5 | 333.0 | 2.06× faster |
| nanmin | 1,024 elements, finite/NaN | 1,629.6 | 789.0 | 2.07× faster |
| arctan | 1,024 elements | 3,982.7 | 1,926.9 | 2.07× faster |
| signbit | 1,024 elements | 354.2 | 171.2 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 2,650.0 | 2.07× faster |
| reshape | 1,024 elements | 405.6 | 196.0 | 2.07× faster |
| sqrt out | 8 elements | 250.0 | 120.8 | 2.07× faster |
| divmod | 1,024 elements | 5,215.9 | 2,518.8 | 2.07× faster |
| deg2rad | 3 elements | 228.1 | 110.1 | 2.07× faster |
| sin out | 512 elements | 1,783.3 | 860.5 | 2.07× faster |
| power | 1,024 elements | 7,680.5 | 3,701.6 | 2.07× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| pow | 1,024 elements | 7,681.5 | 3,700.7 | 2.08× faster |
| arange | 1,024 elements | 428.2 | 205.7 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 959.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 479.5 | 2.09× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.1 | 232.9 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 958.5 | 459.0 | 2.09× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.6 | 187.5 | 2.09× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 958.0 | 458.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,708.0 | 2,250.0 | 2.09× faster |
| integer negative | 1,024 elements, int64 | 404.1 | 193.1 | 2.09× faster |
| frombuffer | 3 elements | 157.1 | 75.0 | 2.09× faster |
| divide | 3 elements | 252.2 | 120.3 | 2.10× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 875.0 | 417.0 | 2.10× faster |
| radians | 3 elements | 231.2 | 110.1 | 2.10× faster |
| Output reuse: negative | 8 × 3, float64 | 262.5 | 125.0 | 2.10× faster |
| integer add | 1,024 elements, int64 | 449.7 | 214.1 | 2.10× faster |
| frombuffer | 1,024 elements | 156.7 | 74.6 | 2.10× faster |
| Output reuse: subtract | 512 × 3, float64 | 604.2 | 287.5 | 2.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 416.0 | 2.10× faster |
| floor divide | 3 elements | 269.7 | 128.2 | 2.10× faster |
| integer operator.less | 1,024 elements, int64 | 449.4 | 213.4 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.5 | 2.11× faster |
| true divide | 3 elements | 253.7 | 120.4 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.0 | 2.11× faster |
| arcsin | 3 elements | 241.2 | 114.4 | 2.11× faster |
| integer operator.less equal | 1,024 elements, int64 | 450.0 | 213.4 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,709.0 | 4,604.0 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,667.0 | 4,583.0 | 2.11× faster |
| arctan2 | 1,024 elements | 6,869.6 | 3,256.6 | 2.11× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 375.0 | 2.11× faster |
| logical xor | 3 elements | 259.6 | 122.9 | 2.11× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.2 | 213.3 | 2.12× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 362.5 | 170.9 | 2.12× faster |
| abs | 1,024 elements | 409.5 | 193.0 | 2.12× faster |
| absolute | 1,024 elements | 408.3 | 192.4 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 333.5 | 2.12× faster |
| integer operator.greater | 1,024 elements, int64 | 452.9 | 213.3 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,204.1 | 1,979.2 | 2.12× faster |
| Output reuse: multiply | 512 × 3, float64 | 602.1 | 283.4 | 2.12× faster |
| integer operator.add | 1,024 elements, int64 | 467.0 | 219.8 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.9 | 107.7 | 2.13× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 708.5 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 708.5 | 333.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 453.7 | 213.2 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 959.0 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,845.9 | 7,908.3 | 2.13× faster |
| negative | 1,024 elements | 416.9 | 195.1 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,312.5 | 5,292.0 | 2.14× faster |
| square | 3 elements | 235.2 | 110.0 | 2.14× faster |
| integer add | 3 elements, int64 | 256.5 | 119.9 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,375.0 | 4,375.0 | 2.14× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 4,375.0 | 2.14× faster |
| integer absolute | 1,024 elements, int64 | 404.9 | 188.8 | 2.14× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.7 | 213.8 | 2.15× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 760.4 | 354.2 | 2.15× faster |
| integer minimum | 1,024 elements, int64 | 508.1 | 236.6 | 2.15× faster |
| logical or | 3 elements | 261.9 | 121.9 | 2.15× faster |
| integer maximum | 1,024 elements, int64 | 507.8 | 236.1 | 2.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,958.0 | 1,375.0 | 2.15× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 895.5 | 416.0 | 2.15× faster |
| Output reuse: remainder | 8 × 3, float64 | 529.2 | 245.8 | 2.15× faster |
| invert | 1,024 elements | 403.7 | 187.4 | 2.15× faster |
| floor | 1,024 elements | 403.3 | 187.2 | 2.15× faster |
| integer operator.negative | 1,024 elements, int64 | 417.1 | 193.4 | 2.16× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,333.0 | 2.16× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,584.0 | 6,292.0 | 2.16× faster |
| Array method: max | 1,024 elements | 469.6 | 217.3 | 2.16× faster |
| log1p | 3 elements | 240.6 | 111.3 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,375.0 | 5,250.0 | 2.17× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 812.5 | 375.0 | 2.17× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 812.5 | 375.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 542.0 | 250.0 | 2.17× faster |
| Output reuse: abs | 8 × 3, float64 | 262.5 | 120.9 | 2.17× faster |
| bitwise not | 1,024 elements | 404.2 | 186.1 | 2.17× faster |
| bitwise invert | 1,024 elements | 405.2 | 186.4 | 2.17× faster |
| integer floor divide | 1,024 elements, int64 | 1,603.4 | 736.7 | 2.18× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,666.7 | 3,058.4 | 2.18× faster |
| Array method: min | 1,024 elements | 470.0 | 215.3 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| ceil | 1,024 elements | 404.1 | 185.0 | 2.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,847.9 | 845.9 | 2.18× faster |
| rint | 3 elements | 227.5 | 104.0 | 2.19× faster |
| integer operator.positive | 1,024 elements, int64 | 415.4 | 189.4 | 2.19× faster |
| sign | 1,024 elements | 979.7 | 446.6 | 2.19× faster |
| log | 3 elements | 238.5 | 108.7 | 2.19× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.5 | 208.0 | 2.20× faster |
| log1p | 1,024 elements | 4,581.2 | 2,077.1 | 2.21× faster |
| log2 | 3 elements | 237.7 | 107.7 | 2.21× faster |
| Output reuse: positive | 8 × 3, float64 | 266.7 | 120.8 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 266.7 | 120.8 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,012.5 | 458.3 | 2.21× faster |
| log10 | 3 elements | 238.1 | 107.7 | 2.21× faster |
| arctan | 3 elements | 241.7 | 109.2 | 2.21× faster |
| concatenate | 3 elements | 386.0 | 174.2 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,271.0 | 5,083.0 | 2.22× faster |
| expm1 | 3 elements | 237.7 | 107.1 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 833.0 | 375.0 | 2.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 833.0 | 375.0 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| integer operator.absolute | 1,024 elements, int64 | 419.2 | 188.7 | 2.22× faster |
| operator.floordiv | 1,024 elements | 1,613.5 | 726.1 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,667.0 | 5,250.0 | 2.22× faster |
| fmin.different | 3 elements | 242.9 | 109.2 | 2.22× faster |
| sinh | 3 elements | 239.2 | 107.5 | 2.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 1,292.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,312.0 | 5,083.5 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,687.5 | 5,250.0 | 2.23× faster |
| random.rand | 1,024 elements | 3,756.2 | 1,683.8 | 2.23× faster |
| integer multiply | 3 elements, int64 | 256.0 | 114.4 | 2.24× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 285.6 | 127.5 | 2.24× faster |
| squeeze | 1 × 16 × 64 | 202.5 | 90.4 | 2.24× faster |
| tan | 1,024 elements | 3,568.1 | 1,591.6 | 2.24× faster |
| Output reuse: sign | 8 × 3, float64 | 270.9 | 120.8 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.0 | 5,229.5 | 2.25× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 562.5 | 250.0 | 2.25× faster |
| exp | 3 elements | 236.3 | 105.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 333.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 255.2 | 113.3 | 2.25× faster |
| Arguments: reshape copy | 512 × 3, float64 | 920.8 | 408.4 | 2.25× faster |
| copysign | 3 elements | 259.4 | 115.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,292.0 | 2.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,125.0 | 2.26× faster |
| logical and | 1,024 elements | 1,054.6 | 466.6 | 2.26× faster |
| empty like | 1,024 elements | 204.8 | 90.6 | 2.26× faster |
| shape | 1,024 elements | 134.4 | 59.4 | 2.26× faster |
| degrees | 3 elements | 228.2 | 100.7 | 2.27× faster |
| Array method: all | 1,024 elements | 1,071.4 | 472.5 | 2.27× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,729.5 | 5,167.0 | 2.27× faster |
| Output reuse: var | 512 × 3, float64 | 12,929.2 | 5,679.2 | 2.28× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,183.4 | 8,854.2 | 2.28× faster |
| shape | 3 elements | 135.0 | 59.2 | 2.28× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 666.5 | 292.0 | 2.28× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,354.5 | 4,958.0 | 2.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 291.0 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 258.3 | 112.5 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,587.5 | 691.4 | 2.30× faster |
| rad2deg | 3 elements | 231.7 | 100.9 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,245.0 | 976.7 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,937.0 | 3,875.0 | 2.31× faster |
| integer true divide | 1,024 elements, int64 | 1,592.0 | 689.4 | 2.31× faster |
| atleast 1d | 3 elements | 159.4 | 69.0 | 2.31× faster |
| atleast 1d | 1,024 elements | 159.4 | 69.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,791.5 | 1,208.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,208.0 | 2.31× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,417.0 | 4,937.5 | 2.31× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,145.5 | 1,792.0 | 2.31× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 770.5 | 333.0 | 2.31× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,875.0 | 3,833.5 | 2.32× faster |
| Output reuse: floor | 8 × 3, float64 | 260.5 | 112.5 | 2.32× faster |
| integer operator.invert | 1,024 elements, int64 | 419.3 | 180.9 | 2.32× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 917.0 | 395.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 1,167.0 | 2.32× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 291.0 | 125.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.0 | 125.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,542.0 | 3,666.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 291.5 | 125.0 | 2.33× faster |
| in-place power | 3 elements | 291.5 | 125.0 | 2.33× faster |
| operator.divmod | 3 elements | 618.8 | 265.3 | 2.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,333.0 | 1,000.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.5 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 584.0 | 250.0 | 2.34× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 584.0 | 250.0 | 2.34× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 292.0 | 125.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,729.5 | 1,167.0 | 2.34× faster |
| integer divmod | 1,024 elements, int64 | 2,236.0 | 955.3 | 2.34× faster |
| integer power | 3 elements, int64 | 256.9 | 109.7 | 2.34× faster |
| Output reuse: std | 512 × 3, float64 | 13,425.0 | 5,731.3 | 2.34× faster |
| integer pow | 3 elements, int64 | 256.8 | 109.6 | 2.34× faster |
| Output reuse: rint | 8 × 3, float64 | 254.2 | 108.4 | 2.35× faster |
| vstack | 1,024 elements | 1,457.3 | 621.0 | 2.35× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,208.5 | 1,792.0 | 2.35× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,275.0 | 541.7 | 2.35× faster |
| arctan2 | 3 elements | 269.2 | 114.3 | 2.36× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.0 | 229.5 | 2.36× faster |
| Arguments: var correction | 512 × 3, float64 | 13,089.6 | 5,552.1 | 2.36× faster |
| signbit | 3 elements | 229.0 | 97.1 | 2.36× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,708.5 | 4,958.5 | 2.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 13,014.6 | 5,508.3 | 2.36× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,379.2 | 583.4 | 2.36× faster |
| normalize | 1,024 elements | 1,467.5 | 620.2 | 2.37× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,583.5 | 3,625.0 | 2.37× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 334.0 | 2.37× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.5 | 2.37× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,139.6 | 5,539.6 | 2.37× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,613.1 | 680.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.5 | 2.37× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,625.0 | 4,895.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.5 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 333.0 | 2.38× faster |
| isnan | 3 elements | 233.1 | 98.1 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| isfinite | 3 elements | 234.2 | 98.3 | 2.38× faster |
| isinf | 3 elements | 234.4 | 98.3 | 2.38× faster |
| interp.periodic | 1,024 elements | 21,725.0 | 9,099.8 | 2.39× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 895.5 | 375.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,312.5 | 4,729.5 | 2.39× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,687.5 | 1,958.5 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,270.5 | 4,708.0 | 2.39× faster |
| copy | 3 elements | 281.0 | 117.1 | 2.40× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 750.0 | 312.5 | 2.40× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,604.5 | 1,917.0 | 2.40× faster |
| copysign | 1,024 elements | 703.5 | 292.7 | 2.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 208.0 | 2.40× faster |
| right shift | 3 elements | 255.3 | 106.2 | 2.40× faster |
| Arguments: tobytes order | 8 × 3, float64 | 270.8 | 112.5 | 2.41× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 708.5 | 2.41× faster |
| reshape | 3 elements | 417.3 | 173.1 | 2.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 604.5 | 250.0 | 2.42× faster |
| Output reuse: isinf | 8 × 3, float64 | 262.5 | 108.4 | 2.42× faster |
| Output reuse: invert | 8 × 3, int64 | 262.5 | 108.4 | 2.42× faster |
| left shift | 3 elements | 256.6 | 105.9 | 2.42× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 273.0 | 112.5 | 2.43× faster |
| Output reuse: vecdot | 8 × 3, float64 | 612.5 | 252.1 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,237.5 | 920.9 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 291.0 | 2.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,052.0 | 431.3 | 2.44× faster |
| Output reuse: isnan | 8 × 3, float64 | 264.6 | 108.4 | 2.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 916.0 | 375.0 | 2.44× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 916.0 | 375.0 | 2.44× faster |
| Arguments: std correction | 512 × 3, float64 | 13,595.8 | 5,562.5 | 2.44× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,658.3 | 5,581.2 | 2.45× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,041.0 | 833.5 | 2.45× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 833.0 | 2.45× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,516.7 | 5,504.1 | 2.46× faster |
| Output reuse: isfinite | 8 × 3, float64 | 266.6 | 108.4 | 2.46× faster |
| integer divmod | 3 elements, int64 | 612.2 | 248.3 | 2.47× faster |
| 2D vector component-wise division | pre-existing rows | 265.3 | 107.6 | 2.47× faster |
| Arguments: interp period | 512 elements | 9,366.7 | 3,795.8 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| 3D vector component-wise division | pre-existing rows | 267.1 | 107.9 | 2.48× faster |
| Output reuse: fabs | 8 × 3, float64 | 279.2 | 112.5 | 2.48× faster |
| transpose | 16 × 64 | 239.6 | 96.5 | 2.48× faster |
| integer positive | 3 elements, int64 | 231.3 | 93.1 | 2.48× faster |
| transpose | 1 × 3 | 239.4 | 96.3 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,459.0 | 1,791.0 | 2.49× faster |
| unravel index | 3 elements | 457.5 | 183.7 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 268.3 | 107.5 | 2.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,208.5 | 5,291.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 417.0 | 167.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 417.0 | 167.0 | 2.50× faster |
| hypot | 3 elements | 260.4 | 104.2 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,083.0 | 833.0 | 2.50× faster |
| integer floor divide | 3 elements, int64 | 255.9 | 102.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.0 | 333.0 | 2.50× faster |
| positive | 3 elements | 234.4 | 93.7 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,885.4 | 2,752.1 | 2.50× faster |
| squared distance | 1,024 elements | 976.8 | 390.3 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.5 | 333.0 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.5 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 895.5 | 2.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 650.0 | 258.3 | 2.52× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 959.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 274.0 | 108.7 | 2.52× faster |
| logical not | 3 elements | 236.1 | 93.6 | 2.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 652.1 | 258.4 | 2.52× faster |
| logical and | 3 elements | 261.9 | 103.7 | 2.53× faster |
| linalg.norm | 1,024 elements | 817.4 | 323.6 | 2.53× faster |
| column stack | 1,024 elements | 1,836.7 | 726.9 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,375.0 | 4,104.0 | 2.53× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,959.0 | 2,354.5 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 675.0 | 266.7 | 2.53× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 258.3 | 2.53× faster |
| integer mod | 3 elements, int64 | 255.2 | 100.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,541.5 | 1,792.0 | 2.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 256.3 | 2.54× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 412.5 | 162.5 | 2.54× faster |
| nonzero | 3 elements | 334.6 | 131.7 | 2.54× faster |
| integer remainder | 3 elements, int64 | 256.1 | 100.8 | 2.54× faster |
| unique: return counts | 512 elements | 7,587.5 | 2,983.4 | 2.54× faster |
| Output reuse: clip | 512 × 3, float64 | 2,247.9 | 883.4 | 2.54× faster |
| atleast 2d | 1,024 elements | 306.0 | 120.2 | 2.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,125.0 | 833.0 | 2.55× faster |
| arccos | 3 elements | 236.6 | 92.7 | 2.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 650.0 | 254.2 | 2.56× faster |
| integer negative | 3 elements, int64 | 229.7 | 89.8 | 2.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 667.0 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 267.4 | 104.3 | 2.56× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| where(condition): 1d | 512 elements | 1,091.7 | 425.0 | 2.57× faster |
| atleast 2d | 3 elements | 307.9 | 119.8 | 2.57× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 375.0 | 145.9 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,250.0 | 875.0 | 2.57× faster |
| integer maximum | 3 elements, int64 | 256.0 | 99.5 | 2.57× faster |
| tan | 3 elements | 237.5 | 92.3 | 2.57× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,491.6 | 579.2 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,416.5 | 4,042.0 | 2.58× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 291.0 | 2.58× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 291.0 | 2.58× faster |
| count nonzero | 3 elements | 168.1 | 65.2 | 2.58× faster |
| Output reuse: fmin | 8 × 3, float64 | 408.4 | 158.3 | 2.58× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 645.5 | 250.0 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,125.0 | 1,209.0 | 2.58× faster |
| sin | 3 elements | 237.1 | 91.6 | 2.59× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 604.2 | 233.3 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,958.0 | 3,458.0 | 2.59× faster |
| Output reuse: fmax | 8 × 3, float64 | 410.4 | 158.4 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,042.0 | 3,875.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,104.5 | 3,896.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,916.0 | 3,437.5 | 2.59× faster |
| integer absolute | 3 elements, int64 | 231.7 | 89.3 | 2.59× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,458.0 | 5,166.5 | 2.60× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 412.5 | 158.3 | 2.61× faster |
| integer minimum | 3 elements, int64 | 256.6 | 98.4 | 2.61× faster |
| bitwise not | 3 elements | 230.6 | 88.4 | 2.61× faster |
| cos | 3 elements | 237.8 | 91.1 | 2.61× faster |
| integer abs | 3 elements, int64 | 232.0 | 88.7 | 2.62× faster |
| bitwise xor | 3 elements | 257.3 | 98.3 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,291.5 | 875.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 708.5 | 270.5 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| bitwise and | 3 elements | 258.0 | 98.4 | 2.62× faster |
| sign | 3 elements | 237.1 | 90.4 | 2.62× faster |
| invert | 3 elements | 233.4 | 88.9 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,542.0 | 3,250.0 | 2.63× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.5 | 917.0 | 2.64× faster |
| isscalar | 1,024 elements | 469.8 | 178.1 | 2.64× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 916.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 770.5 | 292.0 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| bitwise invert | 3 elements | 233.3 | 88.4 | 2.64× faster |
| isscalar | 3 elements | 470.2 | 178.1 | 2.64× faster |
| integer mod | 1,024 elements, int64 | 1,832.9 | 693.3 | 2.64× faster |
| bitwise or | 3 elements | 260.2 | 98.3 | 2.65× faster |
| Output reuse: mean | 512 × 3, float64 | 5,252.0 | 1,983.3 | 2.65× faster |
| integer remainder | 1,024 elements, int64 | 1,833.8 | 691.4 | 2.65× faster |
| unravel index | 1,024 elements | 1,846.3 | 695.6 | 2.65× faster |
| maximum | 3 elements | 260.8 | 98.2 | 2.66× faster |
| integer not equal | 3 elements, int64 | 259.0 | 97.5 | 2.66× faster |
| result type | 1,024 elements | 138.7 | 52.2 | 2.66× faster |
| integer pow | 1,024 elements, int64 | 1,816.0 | 683.3 | 2.66× faster |
| integer power | 1,024 elements, int64 | 1,815.5 | 682.9 | 2.66× faster |
| arcsin | 1,024 elements | 4,506.9 | 1,692.9 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| operator.right shift | 3 elements | 271.1 | 101.7 | 2.67× faster |
| count nonzero | 1,024 elements | 513.7 | 192.7 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 666.5 | 250.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| integer less | 3 elements, int64 | 256.9 | 96.1 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,375.0 | 5,000.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,583.5 | 3,208.0 | 2.68× faster |
| searchsorted | 1,024 elements | 8,114.4 | 3,030.8 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,000.0 | 4,854.5 | 2.68× faster |
| integer less equal | 3 elements, int64 | 256.6 | 95.8 | 2.68× faster |
| result type | 3 elements | 140.0 | 52.2 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,417.0 | 5,000.0 | 2.68× faster |
| integer greater equal | 3 elements, int64 | 258.2 | 96.1 | 2.69× faster |
| integer operator.power | 1,024 elements, int64 | 1,827.8 | 679.9 | 2.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 975.0 | 362.5 | 2.69× faster |
| minimum | 3 elements | 261.4 | 97.1 | 2.69× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,250.0 | 833.0 | 2.70× faster |
| Array method: sum | 1,024 elements | 572.3 | 211.8 | 2.70× faster |
| operator.left shift | 3 elements | 272.1 | 100.7 | 2.70× faster |
| integer greater | 3 elements, int64 | 258.4 | 95.6 | 2.70× faster |
| diag | 32 elements | 891.0 | 329.6 | 2.70× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,167.0 | 2.71× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,849.9 | 681.1 | 2.72× faster |
| Output reuse: minimum | 512 × 3, float64 | 979.2 | 360.5 | 2.72× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 291.0 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,762.5 | 2,485.5 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,042.0 | 4,792.0 | 2.72× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| not equal | 3 elements | 264.8 | 97.1 | 2.73× faster |
| less | 3 elements | 263.3 | 96.3 | 2.73× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,166.5 | 792.0 | 2.74× faster |
| sqrt | 3 elements | 229.0 | 83.7 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,688.0 | 4,270.5 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 959.0 | 2.74× faster |
| less equal | 3 elements | 263.5 | 96.2 | 2.74× faster |
| integer equal | 3 elements, int64 | 262.2 | 95.7 | 2.74× faster |
| operator.floordiv | 3 elements | 273.3 | 99.7 | 2.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,709.0 | 4,270.5 | 2.74× faster |
| greater equal | 3 elements | 263.8 | 96.2 | 2.74× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,292.0 | 833.0 | 2.75× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 937.5 | 2.76× faster |
| greater | 3 elements | 264.1 | 95.7 | 2.76× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,041.0 | 2.76× faster |
| integer operator.remainder | 3 elements, int64 | 266.7 | 96.5 | 2.76× faster |
| diagonal | 32 × 32 | 400.2 | 144.8 | 2.76× faster |
| power | 3 elements | 274.3 | 99.2 | 2.77× faster |
| equal | 3 elements | 265.0 | 95.8 | 2.77× faster |
| pow | 3 elements | 274.4 | 99.0 | 2.77× faster |
| Arguments: astype dtype | 8 × 3, float64 | 254.2 | 91.7 | 2.77× faster |
| Output reuse: copysign | 8 × 3, float64 | 404.2 | 145.8 | 2.77× faster |
| integer operator.positive | 3 elements, int64 | 242.9 | 87.6 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 625.0 | 2.77× faster |
| round.decimals | 3 elements | 1,440.2 | 517.9 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,667.0 | 959.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 812.5 | 292.0 | 2.78× faster |
| diagonal | 1 × 3 | 403.1 | 144.8 | 2.78× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 209.0 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 243.3 | 87.2 | 2.79× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,000.0 | 358.3 | 2.79× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,489.5 | 1,250.0 | 2.79× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 833.0 | 2.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,334.0 | 833.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| negative | 3 elements | 236.5 | 84.3 | 2.81× faster |
| ix  | 1,024 elements | 1,307.0 | 465.3 | 2.81× faster |
| stack | 1,024 elements | 1,572.3 | 559.7 | 2.81× faster |
| 2D vector absolute value | pre-existing rows | 235.5 | 83.8 | 2.81× faster |
| around.decimals | 3 elements | 1,462.1 | 520.0 | 2.81× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,127.1 | 2,885.4 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| integer operator.less | 3 elements, int64 | 271.9 | 96.5 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| abs | 3 elements | 237.0 | 84.0 | 2.82× faster |
| 2D vector unary plus | pre-existing rows | 245.5 | 86.9 | 2.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,754.2 | 620.8 | 2.83× faster |
| integer operator.greater equal | 3 elements, int64 | 272.5 | 96.4 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| column stack | 3 elements | 1,062.9 | 375.2 | 2.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,125.0 | 750.0 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,125.0 | 750.0 | 2.83× faster |
| integer operator.not equal | 3 elements, int64 | 273.7 | 96.6 | 2.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| integer operator.less equal | 3 elements, int64 | 272.6 | 96.1 | 2.84× faster |
| Arguments: tobytes order | 512 × 3, float64 | 904.1 | 318.7 | 2.84× faster |
| Arguments: bincount weights | 512 elements | 1,631.2 | 575.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,087.5 | 735.4 | 2.84× faster |
| 3D vector absolute value | pre-existing rows | 236.2 | 83.2 | 2.84× faster |
| arange | 3 elements | 263.5 | 92.8 | 2.84× faster |
| absolute | 3 elements | 237.5 | 83.6 | 2.84× faster |
| Array method: astype | 1,024 elements | 652.0 | 229.2 | 2.84× faster |
| operator.xor | 3 elements | 272.7 | 95.8 | 2.85× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 833.0 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 833.0 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 292.0 | 2.85× faster |
| integer operator.greater | 3 elements, int64 | 273.4 | 95.8 | 2.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,083.0 | 4,584.0 | 2.85× faster |
| vstack | 3 elements | 1,149.6 | 402.3 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 291.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,396.0 | 833.5 | 2.87× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,395.5 | 833.0 | 2.88× faster |
| integer operator.negative | 3 elements, int64 | 241.0 | 83.8 | 2.88× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,427.1 | 495.8 | 2.88× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,043.7 | 362.5 | 2.88× faster |
| bool | scalar 1,024 | 162.9 | 56.5 | 2.88× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,458.0 | 4,667.0 | 2.88× faster |
| take | 1,024 elements | 2,895.8 | 1,003.1 | 2.89× faster |
| floor divide | 1,024 elements | 5,182.5 | 1,794.6 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,167.0 | 750.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,167.0 | 750.0 | 2.89× faster |
| Output reuse: divide | 8 × 3, float64 | 397.9 | 137.5 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,500.0 | 1,209.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 278.3 | 96.1 | 2.90× faster |
| Output reuse: add | 8 × 3, float64 | 404.2 | 139.5 | 2.90× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,167.0 | 4,542.0 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 931.2 | 320.9 | 2.90× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 229.5 | 2.90× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,291.5 | 2.90× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 229.5 | 2.90× faster |
| matmul | 1,024 elements | 674.2 | 232.1 | 2.90× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 917.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| bool | scalar 3 | 162.9 | 56.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,395.5 | 4,604.5 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 916.0 | 2.91× faster |
| integer operator.bitwise or | 3 elements, int64 | 275.5 | 94.6 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,750.0 | 4,375.0 | 2.91× faster |
| integer operator.bitwise and | 3 elements, int64 | 275.4 | 94.5 | 2.91× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,187.0 | 750.0 | 2.92× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,916.5 | 1,000.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.5 | 270.5 | 2.93× faster |
| Arguments: searchsorted right | 512 elements | 670.9 | 229.2 | 2.93× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 270.5 | 2.93× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,500.0 | 1,875.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,791.5 | 4,354.0 | 2.94× faster |
| Output reuse: subtract | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| Output reuse: multiply | 8 × 3, float64 | 404.2 | 137.5 | 2.94× faster |
| floor | 3 elements | 231.8 | 78.8 | 2.94× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.0 | 750.0 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 243.8 | 82.8 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,208.5 | 750.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,541.0 | 1,541.0 | 2.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 325.0 | 2.95× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,583.0 | 875.0 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,820.8 | 616.7 | 2.95× faster |
| random.uniform | 1,024 elements | 5,087.1 | 1,720.2 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,062.5 | 4,417.0 | 2.96× faster |
| Array method: max | 3 elements | 377.1 | 127.5 | 2.96× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 242.5 | 81.9 | 2.96× faster |
| squeeze | 1 × 3 | 195.0 | 65.8 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,279.2 | 431.3 | 2.97× faster |
| Output reuse: round | 512 × 3, float64 | 816.7 | 275.0 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,458.5 | 1,500.0 | 2.97× faster |
| fliplr | 1,024 elements | 229.2 | 77.1 | 2.97× faster |
| fliplr | 3 elements | 230.4 | 77.3 | 2.98× faster |
| dot | 1,024 elements | 505.4 | 169.5 | 2.98× faster |
| ix  | 3 elements | 1,301.5 | 436.3 | 2.98× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,504.2 | 504.2 | 2.98× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,062.5 | 4,375.0 | 2.99× faster |
| Arguments: ones like shape | 512 × 3, float64 | 970.9 | 325.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| variable-count repeat | 8 elements, float64, reversed | 875.0 | 292.0 | 3.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 292.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 875.0 | 292.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 800.0 | 266.7 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 250.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 412.5 | 137.5 | 3.00× faster |
| integer operator.absolute | 3 elements, int64 | 243.5 | 81.1 | 3.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 333.0 | 3.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.5 | 3.00× faster |
| Output reuse: logical not | 512 × 3, float64 | 802.1 | 266.7 | 3.01× faster |
| ceil | 3 elements | 234.5 | 77.9 | 3.01× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 166.0 | 3.01× faster |
| array | 1,024 elements | 20,062.7 | 6,660.6 | 3.01× faster |
| determinant | 32 × 32 | 4,828.8 | 1,603.0 | 3.01× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,645.8 | 545.9 | 3.01× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,316.6 | 1,100.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 741.7 | 245.8 | 3.02× faster |
| diag | 3 elements | 642.3 | 212.5 | 3.02× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,729.2 | 1,562.5 | 3.03× faster |
| linalg.det | 32 × 32 | 4,853.7 | 1,603.0 | 3.03× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,333.5 | 770.5 | 3.03× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,625.0 | 3,167.0 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,660.4 | 545.8 | 3.04× faster |
| add | 3 elements | 259.4 | 85.2 | 3.04× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.0 | 875.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,062.5 | 3,958.3 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,666.5 | 875.0 | 3.05× faster |
| diff | 1,024 elements | 1,327.7 | 435.6 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| distance | 1,024 elements | 1,303.2 | 427.2 | 3.05× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,417.0 | 791.5 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,625.0 | 3,145.5 | 3.06× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.8 | 137.5 | 3.06× faster |
| broadcast arrays | 1,024 elements | 750.4 | 244.8 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Array method: min | 3 elements | 378.0 | 123.2 | 3.07× faster |
| array equiv | 3 elements | 921.9 | 300.4 | 3.07× faster |
| flatnonzero | 3 elements | 580.8 | 189.2 | 3.07× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,000.0 | 3,250.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 270.5 | 3.08× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| Arguments: full like shape | 512 × 3, float64 | 995.8 | 322.9 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,542.0 | 500.0 | 3.08× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 958.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,959.0 | 958.0 | 3.09× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 958.0 | 3.09× faster |
| broadcast arrays | 3 elements | 757.7 | 245.2 | 3.09× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 720.8 | 3.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,417.0 | 458.0 | 3.09× faster |
| sort | 3 elements, non-monotonic | 513.1 | 165.8 | 3.09× faster |
| random.rand | 3 elements | 342.9 | 110.6 | 3.10× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,172.9 | 697.9 | 3.11× faster |
| squared length | 1,024 elements | 526.2 | 168.8 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,167.0 | 4,208.0 | 3.13× faster |
| hypot | 1,024 elements | 2,278.4 | 727.4 | 3.13× faster |
| hstack | 1,024 elements | 1,161.0 | 370.5 | 3.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 917.0 | 3.14× faster |
| Array method: prod | 3 elements | 435.8 | 139.0 | 3.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 875.0 | 3.14× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,500.0 | 1,750.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,456.3 | 2,370.9 | 3.14× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,833.5 | 583.0 | 3.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 834.0 | 3.15× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,958.0 | 937.5 | 3.16× faster |
| frombuffer.offset | 1,024 elements | 312.7 | 99.0 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,583.0 | 500.0 | 3.17× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,167.0 | 1,000.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,004.2 | 316.6 | 3.17× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,281.3 | 1,979.2 | 3.17× faster |
| not equal | 1,024 elements | 668.4 | 210.5 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,042.0 | 958.0 | 3.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,458.5 | 459.0 | 3.18× faster |
| less equal | 1,024 elements | 667.3 | 210.0 | 3.18× faster |
| positive | 1,024 elements | 633.8 | 199.4 | 3.18× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,187.5 | 687.5 | 3.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,141.7 | 358.4 | 3.19× faster |
| less | 1,024 elements | 666.2 | 209.0 | 3.19× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 666.5 | 209.0 | 3.19× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,104.5 | 2,854.0 | 3.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 875.0 | 3.19× faster |
| frombuffer.offset | 3 elements | 316.5 | 99.2 | 3.19× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 875.0 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,166.0 | 4,125.0 | 3.19× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.5 | 3.19× faster |
| inner | 1,024 elements | 606.9 | 189.8 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| greater equal | 1,024 elements | 669.2 | 209.0 | 3.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| greater | 1,024 elements | 668.9 | 208.9 | 3.20× faster |
| equal | 1,024 elements | 670.2 | 209.1 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 208.0 | 3.21× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| in-place left shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| in-place right shift | 1,024 elements | 667.0 | 208.0 | 3.21× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,208.0 | 1,000.0 | 3.21× faster |
| logical xor | 1,024 elements | 968.3 | 301.7 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,771.0 | 3,958.0 | 3.23× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 542.0 | 3.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,229.5 | 1,000.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,167.0 | 2,834.0 | 3.23× faster |
| moveaxis | 1 × 3 | 1,548.7 | 478.5 | 3.24× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 854.5 | 3.24× faster |
| Output reuse: clip | 8 × 3, float64 | 1,229.2 | 379.1 | 3.24× faster |
| eye | 32 × 32 | 960.4 | 296.0 | 3.24× faster |
| moveaxis | 16 × 64 | 1,555.0 | 479.2 | 3.24× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 542.0 | 167.0 | 3.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 167.0 | 3.25× faster |
| subtract | 3 elements | 258.0 | 79.4 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| multiply | 3 elements | 258.4 | 79.5 | 3.25× faster |
| 3D vector negation | pre-existing rows | 246.7 | 75.9 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,875.0 | 3,958.0 | 3.25× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,262.5 | 387.5 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 541.5 | 166.0 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 542.0 | 166.0 | 3.27× faster |
| Arguments: take wrap | 8 × 3, float64 | 762.5 | 233.4 | 3.27× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,133.4 | 345.8 | 3.28× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,677.1 | 816.7 | 3.28× faster |
| 2D vector negation | pre-existing rows | 246.6 | 75.2 | 3.28× faster |
| cumprod | 1,024 elements | 4,493.5 | 1,366.4 | 3.29× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,812.5 | 854.5 | 3.29× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.0 | 562.5 | 3.30× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 833.0 | 3.30× faster |
| Array protocol: repr | 1,024 int64 elements | 14,103.5 | 4,271.4 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,179.2 | 1,566.7 | 3.31× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,792.0 | 542.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.5 | 2,708.5 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,708.0 | 3.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,792.0 | 541.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,084.0 | 1,833.0 | 3.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 834.0 | 3.32× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,709.0 | 3.32× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 583.0 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,179.2 | 354.1 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,104.5 | 1,833.0 | 3.33× faster |
| array equiv | 1,024 elements | 1,376.3 | 412.5 | 3.34× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.5 | 541.5 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,208.0 | 958.0 | 3.35× faster |
| full | 1,024 elements | 625.2 | 186.7 | 3.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,718.8 | 1,404.1 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,167.0 | 1,833.0 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,229.2 | 662.5 | 3.36× faster |
| eye | 2 × 2 | 656.5 | 195.0 | 3.37× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,791.5 | 1,125.0 | 3.37× faster |
| all | 1,024 elements | 1,471.9 | 435.2 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 541.0 | 3.39× faster |
| rollaxis | 16 × 64 | 389.8 | 114.8 | 3.40× faster |
| rollaxis | 1 × 3 | 389.2 | 114.4 | 3.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,792.0 | 2,875.0 | 3.41× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,270.5 | 958.0 | 3.41× faster |
| intp | scalar 3 | 187.9 | 55.0 | 3.42× faster |
| vecdot | 1,024 elements | 627.1 | 183.3 | 3.42× faster |
| int64 | scalar 3 | 189.0 | 55.2 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 584.0 | 3.42× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 292.0 | 3.42× faster |
| Arguments: index tuple | 512 × 3, float64 | 956.3 | 279.1 | 3.43× faster |
| intp | scalar 1,024 | 188.5 | 55.0 | 3.43× faster |
| array equal | 3 elements | 778.1 | 226.9 | 3.43× faster |
| Output reuse: stack | 8 × 3, float64 | 1,525.0 | 443.8 | 3.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,292.0 | 958.0 | 3.44× faster |
| int64 | scalar 1,024 | 189.0 | 55.0 | 3.44× faster |
| Output reuse: copysign | 512 × 3, float64 | 995.9 | 289.6 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,166.5 | 1,792.0 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,750.0 | 2,541.7 | 3.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,750.0 | 1,667.0 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,667.0 | 3.45× faster |
| trace | 32 × 32 | 688.1 | 199.2 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,791.0 | 2,834.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,746.5 | 505.0 | 3.46× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,875.0 | 542.0 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,771.0 | 1,667.0 | 3.46× faster |
| logical or | 1,024 elements | 1,055.5 | 304.7 | 3.46× faster |
| operator.matmul | 1,024 elements | 668.3 | 192.9 | 3.46× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,875.0 | 541.0 | 3.47× faster |
| 3D vector addition | pre-existing rows | 276.6 | 79.6 | 3.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 562.5 | 3.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,500.0 | 1,292.0 | 3.48× faster |
| Output reuse: hypot | 8 × 3, float64 | 450.0 | 129.2 | 3.48× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,750.0 | 1,645.5 | 3.49× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,042.0 | 584.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,917.0 | 2,834.0 | 3.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,042.0 | 583.5 | 3.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 500.0 | 3.50× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 875.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,816.6 | 518.8 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 854.5 | 3.51× faster |
| Output reuse: argmax | 8 × 3, float64 | 629.2 | 179.2 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,708.5 | 1,625.0 | 3.51× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,791.5 | 1,645.5 | 3.52× faster |
| 2D vector addition | pre-existing rows | 275.3 | 78.2 | 3.52× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,833.0 | 3.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,770.5 | 500.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 834.0 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 834.0 | 3.55× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 834.0 | 3.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,625.0 | 458.0 | 3.55× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,770.5 | 1,625.0 | 3.55× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,292.0 | 1,208.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 637.5 | 179.2 | 3.56× faster |
| meshgrid | two 32-element vectors | 6,399.8 | 1,798.5 | 3.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 854.5 | 3.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 416.7 | 116.7 | 3.57× faster |
| Output reuse: less | 8 × 3, float64 | 416.7 | 116.7 | 3.57× faster |
| Output reuse: greater | 8 × 3, float64 | 416.7 | 116.7 | 3.57× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 818.7 | 229.2 | 3.57× faster |
| Output reuse: less equal | 8 × 3, float64 | 416.7 | 116.6 | 3.57× faster |
| Array protocol: iter | 3 int64 elements | 431.6 | 120.3 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 209.0 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 750.0 | 209.0 | 3.59× faster |
| Array method: any | 3 elements | 722.5 | 201.2 | 3.59× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.5 | 3.60× faster |
| 3D vector subtraction | pre-existing rows | 272.4 | 75.7 | 3.60× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 825.0 | 229.2 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,458.5 | 1,792.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,458.5 | 1,792.0 | 3.60× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,733.4 | 1,312.5 | 3.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 420.9 | 116.7 | 3.61× faster |
| Output reuse: equal | 8 × 3, float64 | 420.8 | 116.6 | 3.61× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,479.5 | 1,792.0 | 3.62× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,181.2 | 1,983.3 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,812.5 | 500.0 | 3.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,896.0 | 1,625.0 | 3.63× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,939.6 | 6,589.6 | 3.63× faster |
| full like | 1,024 elements | 733.5 | 201.9 | 3.63× faster |
| 2D vector subtraction | pre-existing rows | 270.1 | 74.3 | 3.64× faster |
| array equal | 1,024 elements | 1,242.1 | 341.3 | 3.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 276.0 | 75.8 | 3.64× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,998.0 | 6,585.4 | 3.64× faster |
| where | 1,024 elements | 1,054.2 | 289.1 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 708.0 | 3.65× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 958.5 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,552.1 | 425.0 | 3.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 729.5 | 3.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,417.0 | 1,208.0 | 3.66× faster |
| diff | 3 elements | 1,152.1 | 314.8 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,666.0 | 1,000.0 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,708.0 | 2,375.0 | 3.67× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,833.5 | 500.0 | 3.67× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,254.1 | 1,977.1 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 6,641.7 | 1,808.4 | 3.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,729.5 | 2,375.0 | 3.68× faster |
| divmod | 3 elements | 617.9 | 168.0 | 3.68× faster |
| take | 3 elements | 591.5 | 160.6 | 3.68× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,695.8 | 460.4 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,375.0 | 1,459.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,375.0 | 1,459.0 | 3.68× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 770.5 | 209.0 | 3.69× faster |
| identity | 32 × 32 | 1,198.3 | 325.0 | 3.69× faster |
| Arguments: astype dtype | 512 × 3, float64 | 891.7 | 241.6 | 3.69× faster |
| trace | 1 × 3 | 684.4 | 185.2 | 3.70× faster |
| 2D vector component-wise multiplication | pre-existing rows | 275.0 | 74.4 | 3.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,083.5 | 833.0 | 3.70× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 770.5 | 208.0 | 3.70× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 24,518.8 | 6,579.2 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,708.0 | 458.0 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,584.0 | 958.0 | 3.74× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,516.6 | 6,547.9 | 3.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,167.0 | 1,645.5 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,875.0 | 500.0 | 3.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,791.0 | 2,875.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 520.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,459.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,458.5 | 917.0 | 3.77× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,458.5 | 917.0 | 3.77× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 791.0 | 209.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 583.0 | 3.79× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 209.0 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,583.0 | 417.0 | 3.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 208.0 | 3.81× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 792.0 | 208.0 | 3.81× faster |
| isneginf | 1,024 elements | 1,129.4 | 296.5 | 3.81× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,500.0 | 917.0 | 3.82× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 917.0 | 3.82× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,542.0 | 666.0 | 3.82× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,979.0 | 2,875.0 | 3.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,729.5 | 1,500.0 | 3.82× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,204.2 | 6,589.6 | 3.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 750.0 | 3.83× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,466.6 | 1,425.0 | 3.84× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,337.4 | 6,604.2 | 3.84× faster |
| Output reuse: prod | 512 × 3, float64 | 3,839.6 | 1,000.0 | 3.84× faster |
| in-place mod | 1,024 elements | 2,000.0 | 520.5 | 3.84× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,120.9 | 291.6 | 3.84× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,479.2 | 1,425.0 | 3.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,104.0 | 1,584.0 | 3.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,937.5 | 2,833.0 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,416.7 | 6,583.3 | 3.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.6 | 250.0 | 3.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,208.0 | 1,604.5 | 3.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,646.0 | 1,458.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.0 | 666.0 | 3.88× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 875.0 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,587.5 | 408.3 | 3.89× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,166.5 | 1,584.0 | 3.89× faster |
| ones | 1,024 elements | 707.8 | 181.8 | 3.89× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.9 | 129.9 | 3.89× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,625.0 | 417.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,625.0 | 417.0 | 3.90× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,568.8 | 6,560.5 | 3.90× faster |
| Output reuse: left shift | 8 × 3, int64 | 470.9 | 120.8 | 3.90× faster |
| stack | 3 elements | 1,262.2 | 323.3 | 3.90× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,770.5 | 708.0 | 3.91× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 518.4 | 132.2 | 3.92× faster |
| expand dims | 1,024 elements | 913.3 | 232.3 | 3.93× faster |
| Output reuse: right shift | 8 × 3, int64 | 475.0 | 120.8 | 3.93× faster |
| expand dims | 3 elements | 914.2 | 232.3 | 3.94× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,125.0 | 792.0 | 3.95× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,645.5 | 417.0 | 3.95× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 525.0 | 133.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,459.0 | 875.0 | 3.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,125.0 | 1,042.0 | 3.96× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 1,541.6 | 3.96× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.2 | 132.3 | 3.98× faster |
| ravel multi index | 3 elements | 590.6 | 148.3 | 3.98× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 243.7 | 3.98× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,166.0 | 542.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 625.0 | 4.00× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 750.0 | 4.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place bitwise xor | 3 elements | 500.0 | 125.0 | 4.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,167.0 | 791.5 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,333.0 | 333.0 | 4.00× faster |
| round | 1,024 elements | 792.5 | 197.8 | 4.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,856.7 | 4,943.4 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 166.0 | 4.02× faster |
| around | 1,024 elements | 796.0 | 197.9 | 4.02× faster |
| Arguments: searchsorted right | 8 elements | 654.2 | 162.5 | 4.03× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,375.0 | 1,333.0 | 4.03× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,520.5 | 625.0 | 4.03× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,521.0 | 625.0 | 4.03× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 479.2 | 118.8 | 4.03× faster |
| broadcast shapes | 1,024 elements | 753.5 | 186.7 | 4.04× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,854.5 | 459.0 | 4.04× faster |
| broadcast shapes | 3 elements | 753.5 | 186.2 | 4.05× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.9 | 129.9 | 4.05× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,020.5 | 4.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,542.0 | 625.0 | 4.07× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,354.5 | 333.0 | 4.07× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 475.0 | 116.7 | 4.07× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 475.0 | 116.7 | 4.07× faster |
| Output reuse: less equal | 512 × 3, float64 | 966.7 | 237.5 | 4.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,396.0 | 834.0 | 4.07× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 531.2 | 130.4 | 4.07× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 515.5 | 126.5 | 4.08× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.7 | 127.7 | 4.08× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 462.1 | 113.3 | 4.08× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 542.3 | 132.7 | 4.09× faster |
| Output reuse: equal | 512 × 3, float64 | 970.9 | 237.5 | 4.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 545.8 | 133.3 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 525.9 | 128.4 | 4.10× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,683.4 | 410.4 | 4.10× faster |
| argmax | 1,024 elements | 1,297.1 | 315.8 | 4.11× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,660.4 | 404.2 | 4.11× faster |
| integer true divide | 3 elements, int64 | 548.0 | 133.4 | 4.11× faster |
| integer divide | 3 elements, int64 | 548.9 | 133.4 | 4.11× faster |
| Array method: sum | 3 elements | 384.1 | 93.3 | 4.12× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,520.5 | 854.5 | 4.12× faster |
| Output reuse: greater | 512 × 3, float64 | 979.2 | 237.5 | 4.12× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 333.0 | 4.13× faster |
| Array protocol: iter | 1,024 int64 elements | 20,100.8 | 4,864.2 | 4.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,583.0 | 625.0 | 4.13× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 775.0 | 187.5 | 4.13× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,354.5 | 1,291.0 | 4.15× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 337.5 | 4.15× faster |
| Output reuse: less | 512 × 3, float64 | 968.8 | 233.4 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,141.7 | 275.0 | 4.15× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,202.1 | 770.8 | 4.15× faster |
| fromiter | 1,024 elements | 11,790.8 | 2,834.4 | 4.16× faster |
| Arguments: ones like shape | 8 × 3, float64 | 797.9 | 191.7 | 4.16× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,020.5 | 4.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,083.0 | 500.0 | 4.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,125.0 | 750.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,520.5 | 604.5 | 4.17× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.6 | 131.8 | 4.17× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 834.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,106.3 | 504.2 | 4.18× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.6 | 128.9 | 4.18× faster |
| 3D vector addition | indexed row, tuple as right operand | 548.7 | 131.3 | 4.18× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,210.4 | 766.7 | 4.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,667.0 | 875.0 | 4.19× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 612.5 | 145.9 | 4.20× faster |
| ptp | 1,024 elements | 1,472.3 | 350.0 | 4.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,060.5 | 489.5 | 4.21× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,385.4 | 804.2 | 4.21× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.5 | 129.3 | 4.21× faster |
| identity | 2 × 2 | 885.6 | 210.2 | 4.21× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 547.7 | 129.9 | 4.22× faster |
| interp.unordered | 3 elements | 497.5 | 117.9 | 4.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 750.0 | 4.22× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,167.0 | 1,458.0 | 4.23× faster |
| Array method: mean | 1,024 elements | 1,390.2 | 328.1 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,417.0 | 334.0 | 4.24× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,166.7 | 275.0 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 709.0 | 167.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,062.5 | 250.0 | 4.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| cumsum | 1,024 elements | 4,469.6 | 1,048.3 | 4.26× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,667.0 | 625.0 | 4.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 584.0 | 4.28× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,854.0 | 666.0 | 4.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.5 | 541.5 | 4.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 541.5 | 4.31× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.5 | 4.31× faster |
| integer operator.true divide | 3 elements, int64 | 541.6 | 125.5 | 4.32× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 333.0 | 4.32× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,520.5 | 583.0 | 4.32× faster |
| Arguments: full like shape | 8 × 3, float64 | 829.1 | 191.7 | 4.32× faster |
| in-place left shift | 3 elements | 541.0 | 125.0 | 4.33× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,708.0 | 625.0 | 4.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 875.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,541.0 | 583.0 | 4.36× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 583.0 | 4.36× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 334.0 | 4.37× faster |
| interp | 3 elements | 497.7 | 114.0 | 4.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,075.0 | 475.0 | 4.37× faster |
| array split | 1,024 elements | 3,547.9 | 812.1 | 4.37× faster |
| bincount | 1,024 elements | 1,551.0 | 355.0 | 4.37× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,020.5 | 917.0 | 4.38× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,166.7 | 950.0 | 4.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,021.0 | 916.0 | 4.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 916.0 | 208.5 | 4.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,520.5 | 2,167.0 | 4.39× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 4,770.5 | 1,083.5 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 917.0 | 208.0 | 4.41× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 916.5 | 4.41× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,209.0 | 500.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,583.0 | 584.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,291.5 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,292.0 | 292.0 | 4.42× faster |
| meshgrid | two 3-element vectors | 5,862.1 | 1,324.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,583.0 | 583.0 | 4.43× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,583.5 | 583.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,292.0 | 291.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,479.0 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 333.0 | 4.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,167.0 | 708.0 | 4.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,709.0 | 604.5 | 4.48× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| split | 1,024 elements | 3,886.7 | 864.8 | 4.49× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.5 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,952.1 | 1,100.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,625.0 | 583.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,958.5 | 875.0 | 4.52× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,208.5 | 708.0 | 4.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,417.0 | 312.5 | 4.53× faster |
| array split | 3 elements | 3,044.0 | 669.4 | 4.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,558.4 | 341.6 | 4.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,333.0 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,333.5 | 292.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,334.0 | 292.0 | 4.57× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,141.7 | 468.7 | 4.57× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,333.0 | 291.5 | 4.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,343.7 | 293.8 | 4.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,333.0 | 291.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,291.0 | 500.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,291.5 | 500.0 | 4.58× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,959.0 | 645.5 | 4.58× faster |
| 2D vector addition | existing row, tuple as right operand | 453.5 | 98.8 | 4.59× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.8 | 98.0 | 4.60× faster |
| prod | 1,024 elements | 2,112.7 | 459.0 | 4.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 958.0 | 208.0 | 4.61× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,541.0 | 333.5 | 4.62× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,541.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,541.5 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,354.5 | 292.0 | 4.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,354.5 | 291.5 | 4.65× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,458.0 | 958.0 | 4.65× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,937.5 | 416.0 | 4.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 312.5 | 4.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,083.5 | 875.0 | 4.67× faster |
| broadcast to | 3 elements | 1,419.0 | 303.5 | 4.68× faster |
| broadcast to | 1,024 elements | 1,422.7 | 304.2 | 4.68× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.5 | 97.1 | 4.68× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,729.5 | 583.0 | 4.68× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,108.3 | 450.0 | 4.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,245.8 | 479.1 | 4.69× faster |
| split | 3 elements | 3,399.2 | 725.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,562.5 | 333.0 | 4.69× faster |
| ones like | 1,024 elements | 857.1 | 182.5 | 4.70× faster |
| indices | 32 × 32 | 2,086.2 | 444.2 | 4.70× faster |
| 2D vector subtraction | existing row, tuple as right operand | 448.7 | 95.4 | 4.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,958.0 | 416.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,375.0 | 292.0 | 4.71× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,591.7 | 550.0 | 4.71× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 451.8 | 95.8 | 4.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,818.7 | 1,445.8 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 291.0 | 4.73× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,167.0 | 458.5 | 4.73× faster |
| 2D vector addition | existing row, tuple as left operand | 455.3 | 96.3 | 4.73× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,167.0 | 458.0 | 4.73× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.5 | 625.0 | 4.73× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 791.0 | 167.0 | 4.74× faster |
| full | 3 elements | 471.0 | 99.4 | 4.74× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 792.0 | 167.0 | 4.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 500.0 | 4.75× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.0 | 92.8 | 4.75× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,584.0 | 333.0 | 4.76× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,166.5 | 875.0 | 4.76× faster |
| 3D vector addition | existing row, tuple as right operand | 476.4 | 100.0 | 4.76× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,188.0 | 458.0 | 4.78× faster |
| zeros like: dtype=int | 512 elements | 816.6 | 170.9 | 4.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,187.5 | 667.0 | 4.78× faster |
| zeros like: dtype=float | 512 elements | 816.6 | 170.8 | 4.78× faster |
| in-place floor divide | 3 elements | 500.0 | 104.5 | 4.78× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,683.4 | 6,825.0 | 4.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,395.5 | 500.0 | 4.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,416.0 | 2,167.0 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.1 | 99.2 | 4.81× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.5 | 92.1 | 4.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 783.4 | 162.5 | 4.82× faster |
| 3D vector subtraction | existing row, tuple as left operand | 476.0 | 98.6 | 4.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,625.0 | 750.0 | 4.83× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,875.0 | 1,008.3 | 4.83× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.5 | 292.0 | 4.85× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,042.0 | 833.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| flatnonzero | 1,024 elements | 2,627.3 | 541.3 | 4.85× faster |
| full like | 3 elements | 574.2 | 118.3 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.0 | 4.87× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,806.2 | 575.0 | 4.88× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,887.5 | 591.6 | 4.88× faster |
| nonzero | 1,024 elements | 2,381.0 | 487.5 | 4.88× faster |
| sum | 1,024 elements | 1,049.7 | 214.6 | 4.89× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 476.8 | 97.3 | 4.90× faster |
| zeros like | 1,024 elements | 806.0 | 164.4 | 4.90× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 917.0 | 4.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 473.4 | 96.4 | 4.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,500.0 | 916.0 | 4.91× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,887.5 | 587.5 | 4.91× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,667.0 | 542.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,437.5 | 292.0 | 4.92× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 584.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,437.5 | 292.0 | 4.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,437.5 | 292.0 | 4.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 465.5 | 94.5 | 4.93× faster |
| 3D vector addition | existing row, tuple as left operand | 479.0 | 97.2 | 4.93× faster |
| where | 3 elements | 534.5 | 108.4 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,083.0 | 625.0 | 4.93× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,437.5 | 291.0 | 4.94× faster |
| matmul | 3 elements | 529.2 | 107.1 | 4.94× faster |
| std | 1,024 elements | 5,385.2 | 1,089.4 | 4.94× faster |
| vecdot | 3 elements | 471.2 | 95.2 | 4.95× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,687.5 | 542.0 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,584.0 | 520.5 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,687.5 | 541.0 | 4.97× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 467.7 | 93.9 | 4.98× faster |
| remainder | 1,024 elements | 5,225.9 | 1,049.1 | 4.98× faster |
| mod | 1,024 elements | 5,226.2 | 1,049.1 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,917.0 | 584.0 | 4.99× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 584.0 | 4.99× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| repeat | 3 elements | 562.3 | 112.5 | 5.00× faster |
| Output reuse: round | 8 × 3, float64 | 625.0 | 125.0 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,916.5 | 583.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,458.0 | 291.0 | 5.01× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,812.5 | 360.5 | 5.03× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,937.5 | 583.0 | 5.04× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,268.7 | 450.0 | 5.04× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,645.9 | 5,870.8 | 5.05× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,664.6 | 329.2 | 5.06× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,479.0 | 292.0 | 5.07× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,166.0 | 625.0 | 5.07× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,958.5 | 584.0 | 5.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,958.0 | 583.0 | 5.07× faster |
| zeros like: dtype=bool | 8 elements | 720.8 | 141.7 | 5.09× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,333.0 | 458.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,458.0 | 875.0 | 5.09× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,833.0 | 1,917.0 | 5.13× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| Arguments: take clip | 512 × 3, float64 | 4,458.3 | 866.6 | 5.14× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 291.0 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,521.0 | 875.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,375.0 | 459.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,375.0 | 458.0 | 5.19× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,770.5 | 917.0 | 5.20× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 520.5 | 5.20× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,771.0 | 917.0 | 5.20× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 30,281.2 | 5,810.4 | 5.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,395.5 | 459.0 | 5.22× faster |
| amin | 1,024 elements | 914.4 | 175.0 | 5.23× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,481.3 | 283.4 | 5.23× faster |
| amax | 1,024 elements | 915.8 | 174.8 | 5.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,604.5 | 1,833.0 | 5.24× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,062.5 | 1,917.0 | 5.25× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,487.5 | 283.3 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 833.0 | 5.25× faster |
| 2D vector cross product | pre-existing rows | 301.7 | 57.3 | 5.27× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,516.7 | 287.5 | 5.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,417.0 | 458.0 | 5.28× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| zeros like: dtype=bool | 512 elements | 760.4 | 143.8 | 5.29× faster |
| clip | 1,024 elements | 1,888.7 | 357.0 | 5.29× faster |
| integer operator.matmul | 3 elements, int64 | 502.6 | 95.0 | 5.29× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,833.0 | 1,833.0 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,458.5 | 458.0 | 5.37× faster |
| zeros like: dtype=int | 8 elements | 716.7 | 133.4 | 5.37× faster |
| zeros like: dtype=float | 8 elements | 716.7 | 133.4 | 5.37× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 541.0 | 5.39× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 500.0 | 5.42× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,417.0 | 1,000.0 | 5.42× faster |
| Array method: all | 3 elements | 659.0 | 121.6 | 5.42× faster |
| Output reuse: stack | 512 × 3, float64 | 6,143.7 | 1,122.9 | 5.47× faster |
| ravel multi index | 1,024 elements | 3,556.0 | 649.8 | 5.47× faster |
| linspace: dtype=float64 | 512 samples | 3,010.4 | 550.0 | 5.47× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,420.8 | 441.7 | 5.48× faster |
| interp.unordered | 1,024 elements | 51,998.7 | 9,486.2 | 5.48× faster |
| random.randint | 1,024 elements | 8,430.2 | 1,532.5 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,375.0 | 792.0 | 5.52× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 270.5 | 5.55× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 541.0 | 5.55× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,820.8 | 508.3 | 5.55× faster |
| argmax | 3 elements | 607.9 | 109.2 | 5.57× faster |
| Array method: any | 1,024 elements | 1,121.3 | 201.0 | 5.58× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,395.5 | 250.0 | 5.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 708.5 | 5.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,042.0 | 541.5 | 5.62× faster |
| degrees | 1,024 elements | 1,269.6 | 224.5 | 5.66× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,395.9 | 775.0 | 5.67× faster |
| rad2deg | 1,024 elements | 1,271.8 | 223.5 | 5.69× faster |
| deg2rad | 1,024 elements | 1,269.2 | 222.8 | 5.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,104.5 | 542.0 | 5.73× faster |
| Output reuse: amin | 512 × 3, float64 | 6,641.6 | 1,158.3 | 5.73× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 500.0 | 5.75× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 520.5 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,125.0 | 542.0 | 5.77× faster |
| tile | 1,024 elements | 1,871.9 | 324.6 | 5.77× faster |
| radians | 1,024 elements | 1,272.0 | 220.3 | 5.77× faster |
| Output reuse: sum | 8 × 3, float64 | 1,179.2 | 204.2 | 5.77× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,604.5 | 1,833.0 | 5.79× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,375.0 | 583.0 | 5.79× faster |
| fabs | 1,024 elements | 1,284.4 | 221.5 | 5.80× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,175.0 | 375.0 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,058.3 | 1,216.7 | 5.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,333.0 | 229.5 | 5.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.8 | 304.1 | 5.82× faster |
| argwhere | 1,024 elements | 3,754.5 | 644.0 | 5.83× faster |
| Array method: mean | 3 elements | 1,207.7 | 207.1 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,459.0 | 250.0 | 5.84× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,417.0 | 584.0 | 5.85× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,146.0 | 708.0 | 5.86× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,937.5 | 500.0 | 5.88× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,917.0 | 666.5 | 5.88× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,254.2 | 383.3 | 5.88× faster |
| argmin | 3 elements | 612.1 | 103.8 | 5.90× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,208.3 | 204.2 | 5.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,208.0 | 542.0 | 5.92× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| searchsorted | 3 elements | 569.2 | 95.4 | 5.97× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,856.2 | 1,316.7 | 5.97× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 250.0 | 6.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,650.0 | 275.0 | 6.00× faster |
| unique: return index | 512 elements | 13,672.9 | 2,268.8 | 6.03× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.8 | 293.8 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,395.9 | 395.8 | 6.05× faster |
| inner | 3 elements | 459.8 | 75.8 | 6.07× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 416.7 | 6.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.3 | 548.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,083.0 | 1,000.0 | 6.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,084.0 | 1,000.0 | 6.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 417.0 | 6.09× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 458.0 | 6.10× faster |
| operator.matmul | 3 elements | 516.3 | 84.4 | 6.12× faster |
| Output reuse: prod | 8 × 3, float64 | 1,150.0 | 187.5 | 6.13× faster |
| hstack | 3 elements | 840.6 | 136.2 | 6.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 229.5 | 6.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 417.0 | 6.19× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,112.5 | 179.2 | 6.21× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 958.3 | 154.2 | 6.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,250.0 | 520.5 | 6.24× faster |
| around | 3 elements | 612.7 | 97.7 | 6.27× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,625.0 | 417.0 | 6.29× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 417.0 | 6.29× faster |
| Output reuse: amax | 8 × 3, float64 | 1,233.3 | 195.9 | 6.30× faster |
| argsort | 3 elements, non-monotonic | 722.9 | 114.6 | 6.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 458.0 | 6.37× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 209.0 | 6.38× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,685.4 | 1,352.1 | 6.42× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,229.5 | 812.5 | 6.44× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,958.0 | 459.0 | 6.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,229.5 | 500.0 | 6.46× faster |
| linspace: dtype=int64 | 512 samples | 3,808.4 | 589.6 | 6.46× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,958.5 | 458.0 | 6.46× faster |
| Output reuse: take | 8 × 3, float64 | 1,022.9 | 158.3 | 6.46× faster |
| mean | 1,024 elements | 1,549.4 | 239.2 | 6.48× faster |
| diagflat | 32 elements | 2,476.2 | 380.8 | 6.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.5 | 416.0 | 6.51× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 145.9 | 6.51× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,354.5 | 208.0 | 6.51× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,608.3 | 860.4 | 6.52× faster |
| Output reuse: amin | 8 × 3, float64 | 1,225.0 | 187.5 | 6.53× faster |
| unique: return index | 8 elements | 2,654.2 | 404.2 | 6.57× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,750.0 | 416.0 | 6.61× faster |
| Output reuse: logical xor | 8 × 3, float64 | 937.5 | 141.7 | 6.62× faster |
| 3D vector dot product | pre-existing rows | 366.1 | 55.3 | 6.62× faster |
| dot | 3 elements | 366.4 | 55.2 | 6.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 779.2 | 6.70× faster |
| ones | 3 elements | 544.4 | 81.2 | 6.70× faster |
| 2D vector dot product | pre-existing rows | 365.8 | 54.5 | 6.71× faster |
| Output reuse: all | 8 × 3, float64 | 1,175.0 | 175.0 | 6.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 291.5 | 6.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,333.5 | 792.0 | 6.73× faster |
| Output reuse: all | 512 × 3, float64 | 4,500.0 | 666.6 | 6.75× faster |
| Output reuse: any | 8 × 3, float64 | 1,183.3 | 175.0 | 6.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 209.0 | 6.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 209.0 | 6.78× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.0 | 687.5 | 6.79× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.5 | 6.80× faster |
| Arguments: unique options | 512 elements | 20,143.8 | 2,962.5 | 6.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,417.0 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,417.0 | 208.0 | 6.81× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,709.0 | 250.0 | 6.84× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 292.0 | 6.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,000.0 | 292.0 | 6.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,770.8 | 258.3 | 6.86× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,166.5 | 459.0 | 6.90× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 137.5 | 6.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,875.0 | 416.0 | 6.91× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,564.6 | 1,812.5 | 6.93× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,895.5 | 417.0 | 6.94× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 209.0 | 6.98× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,218.7 | 1,750.0 | 6.98× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 500.0 | 7.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 12,235.4 | 1,745.8 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.5 | 208.0 | 7.01× faster |
| linspace: dtype=bool | 512 samples | 3,406.3 | 485.5 | 7.02× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,491.7 | 354.2 | 7.03× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,175.0 | 308.4 | 7.05× faster |
| ones like | 3 elements | 690.6 | 97.9 | 7.05× faster |
| isclose | 1,024 elements | 9,662.5 | 1,362.5 | 7.09× faster |
| 3D vector squared length | pre-existing rows | 382.6 | 53.9 | 7.10× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,812.5 | 395.8 | 7.11× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,475.0 | 348.0 | 7.11× faster |
| round | 3 elements | 601.3 | 84.5 | 7.12× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,562.5 | 500.0 | 7.12× faster |
| squared length | 3 elements | 383.8 | 53.8 | 7.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,270.5 | 458.0 | 7.14× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,084.0 | 709.0 | 7.17× faster |
| argmin | 1,024 elements | 1,296.7 | 180.8 | 7.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,083.0 | 708.5 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,291.5 | 458.0 | 7.19× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,291.5 | 458.0 | 7.19× faster |
| 2D vector squared length | pre-existing rows | 381.9 | 53.1 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,708.0 | 1,625.0 | 7.20× faster |
| linspace: dtype=float64 | 8 samples | 2,587.5 | 358.4 | 7.22× faster |
| linspace: dtype=int64 | 8 samples | 2,991.7 | 412.5 | 7.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,020.5 | 416.0 | 7.26× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,792.0 | 792.0 | 7.31× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,033.3 | 6,775.0 | 7.38× faster |
| vector norm: ord=1, axis=0 | 8 elements | 954.1 | 129.1 | 7.39× faster |
| ptp | 3 elements | 1,284.0 | 173.5 | 7.40× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,516.7 | 204.2 | 7.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,516.7 | 204.1 | 7.43× faster |
| outer | 3 elements | 1,072.9 | 143.3 | 7.49× faster |
| allclose | 1,024 elements | 10,684.6 | 1,425.0 | 7.50× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,125.0 | 416.0 | 7.51× faster |
| isposinf | 1,024 elements | 1,477.9 | 196.0 | 7.54× faster |
| cumsum | 3 elements | 842.7 | 111.7 | 7.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 818.7 | 108.3 | 7.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,479.5 | 458.0 | 7.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 229.0 | 7.64× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,937.5 | 2,729.2 | 7.67× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,208.5 | 417.0 | 7.69× faster |
| nansum | 1,024 elements, finite/NaN | 4,075.8 | 526.0 | 7.75× faster |
| Arguments: interp period | 8 elements | 5,441.7 | 702.1 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,159.2 | 149.2 | 7.77× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 417.0 | 7.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,625.0 | 458.5 | 7.91× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,667.0 | 584.0 | 7.99× faster |
| linspace: dtype=bool | 8 samples | 2,754.2 | 343.8 | 8.01× faster |
| random.uniform | 3 elements | 1,060.4 | 132.3 | 8.02× faster |
| 3D vector squared distance | pre-existing rows | 626.0 | 77.7 | 8.06× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,645.9 | 204.2 | 8.06× faster |
| outer | 1,024 elements | 8,596.7 | 1,066.3 | 8.06× faster |
| squared distance | 3 elements | 626.3 | 77.4 | 8.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,656.2 | 204.2 | 8.11× faster |
| linspace: retstep=True | 512 samples | 2,856.2 | 350.0 | 8.16× faster |
| zeros like | 3 elements | 645.2 | 78.9 | 8.18× faster |
| linspace: endpoint=False | 512 samples | 2,658.4 | 325.0 | 8.18× faster |
| Output reuse: any | 512 × 3, float64 | 4,168.8 | 508.3 | 8.20× faster |
| Arguments: index memoryview | 8 × 3, float64 | 991.7 | 120.8 | 8.21× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,083.0 | 375.0 | 8.22× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,100.0 | 133.4 | 8.25× faster |
| isneginf | 3 elements | 782.3 | 94.8 | 8.25× faster |
| diagflat | 3 elements | 2,195.4 | 265.6 | 8.27× faster |
| prod | 3 elements | 827.5 | 99.8 | 8.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,429.1 | 654.2 | 8.30× faster |
| cross | 1,024 × 3 | 14,920.2 | 1,789.0 | 8.34× faster |
| 2D vector squared distance | pre-existing rows | 624.8 | 74.9 | 8.34× faster |
| indices | 2 × 2 | 1,475.8 | 176.5 | 8.36× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,189.6 | 141.7 | 8.40× faster |
| linspace: retstep=True | 8 samples | 2,427.1 | 287.5 | 8.44× faster |
| cumprod | 3 elements | 815.3 | 96.3 | 8.47× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,666.0 | 667.0 | 8.49× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,729.5 | 1,375.0 | 8.53× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 145.9 | 8.57× faster |
| any | 3 elements | 1,086.9 | 125.4 | 8.67× faster |
| linspace: endpoint=False | 8 samples | 2,243.7 | 258.3 | 8.69× faster |
| Output reuse: take | 512 × 3, float64 | 3,912.5 | 450.0 | 8.69× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 479.5 | 8.78× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,646.0 | 187.5 | 8.78× faster |
| in-place floor divide | 1,024 elements | 1,833.0 | 208.0 | 8.81× faster |
| distance | 3 elements | 951.6 | 105.9 | 8.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 458.5 | 9.00× faster |
| 3D vector distance | pre-existing rows | 954.0 | 105.8 | 9.02× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,337.5 | 366.7 | 9.10× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,291.0 | 250.0 | 9.16× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,292.0 | 250.0 | 9.17× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,189.5 | 129.2 | 9.21× faster |
| interp.periodic | 3 elements | 5,234.6 | 567.3 | 9.23× faster |
| 2D vector distance | pre-existing rows | 952.9 | 103.1 | 9.24× faster |
| linspace | 1,024 elements | 2,965.7 | 312.4 | 9.49× faster |
| amax | 3 elements | 824.1 | 86.7 | 9.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,167.0 | 645.5 | 9.55× faster |
| sum | 3 elements | 854.3 | 89.3 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,166.6 | 225.0 | 9.63× faster |
| amin | 3 elements | 824.7 | 85.5 | 9.65× faster |
| roll | 1,024 elements | 3,397.3 | 350.8 | 9.68× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,160.4 | 223.0 | 9.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,083.5 | 625.0 | 9.73× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,058.4 | 108.4 | 9.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,145.5 | 625.0 | 9.83× faster |
| clip | 3 elements | 1,160.1 | 117.8 | 9.85× faster |
| Output reuse: mean | 8 × 3, float64 | 2,083.3 | 208.3 | 10.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,650.0 | 162.5 | 10.15× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,835.5 | 179.2 | 10.24× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,458.5 | 625.0 | 10.33× faster |
| isposinf | 3 elements | 1,018.1 | 98.1 | 10.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,395.5 | 229.5 | 10.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,125.0 | 584.0 | 10.49× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,335.4 | 693.8 | 10.57× faster |
| linalg.norm | 3 elements | 679.7 | 64.2 | 10.59× faster |
| 3D vector length (norm) | pre-existing rows | 679.8 | 64.2 | 10.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,479.0 | 604.5 | 10.72× faster |
| 2D vector length (norm) | pre-existing rows | 683.5 | 63.2 | 10.81× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,437.5 | 584.0 | 11.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,458.5 | 584.0 | 11.06× faster |
| mean | 3 elements | 1,356.3 | 120.0 | 11.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,375.0 | 209.0 | 11.36× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,589.6 | 1,283.3 | 11.37× faster |
| nansum | 3 elements, finite/NaN | 2,122.1 | 183.1 | 11.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,416.0 | 208.0 | 11.62× faster |
| any | 1,024 elements | 1,469.6 | 125.2 | 11.74× faster |
| random.randint | 3 elements | 2,160.0 | 184.0 | 11.74× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,487.5 | 125.0 | 11.90× faster |
| interp | 1,024 elements | 4,862.1 | 402.1 | 12.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,667.0 | 458.0 | 12.37× faster |
| all | 3 elements | 1,063.3 | 85.8 | 12.39× faster |
| determinant | 3 × 3 | 1,461.4 | 117.4 | 12.45× faster |
| linalg.det | 3 × 3 | 1,461.5 | 117.4 | 12.45× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,558.3 | 204.2 | 12.53× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,770.5 | 458.0 | 12.60× faster |
| unique: return counts | 8 elements | 4,531.2 | 354.2 | 12.79× faster |
| roll | 3 elements | 3,177.1 | 248.3 | 12.80× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,875.0 | 458.5 | 12.81× faster |
| Output reuse: var | 8 × 3, float64 | 5,073.0 | 395.8 | 12.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,916.5 | 458.0 | 12.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,329.1 | 406.3 | 13.12× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,654.2 | 2,333.3 | 13.14× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,727.0 | 581.3 | 13.29× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,125.0 | 458.0 | 13.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,146.0 | 458.0 | 13.42× faster |
| argwhere | 3 elements | 1,267.8 | 92.8 | 13.66× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,883.4 | 137.5 | 13.70× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,266.6 | 2,270.8 | 13.77× faster |
| normalize | 3 elements | 1,078.1 | 77.2 | 13.97× faster |
| Arguments: unique equal nan | 8 elements | 4,424.9 | 316.6 | 13.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,250.0 | 375.0 | 14.00× faster |
| tile | 3 elements | 1,616.9 | 115.0 | 14.06× faster |
| linspace | 3 elements | 2,270.8 | 160.6 | 14.14× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,958.0 | 208.5 | 14.19× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,279.2 | 1,891.6 | 14.42× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,191.7 | 1,883.3 | 14.44× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,758.4 | 2,337.5 | 14.44× faster |
| 3D vector normalization | pre-existing rows | 1,112.2 | 77.0 | 14.44× faster |
| Arguments: unique options | 8 elements | 7,587.5 | 525.0 | 14.45× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,852.1 | 468.7 | 14.62× faster |
| 2D vector normalization | pre-existing rows | 1,112.9 | 75.5 | 14.74× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,708.3 | 1,854.1 | 14.94× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,002.1 | 1,862.5 | 15.03× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 5,021.0 | 333.0 | 15.08× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,341.7 | 154.1 | 15.20× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,229.2 | 337.5 | 15.49× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,783.4 | 825.0 | 15.50× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,570.8 | 1,620.9 | 15.78× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,333.0 | 334.0 | 15.97× faster |
| Arguments: var correction | 8 × 3, float64 | 5,139.5 | 320.9 | 16.02× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,687.5 | 354.5 | 16.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,354.5 | 333.0 | 16.08× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,708.0 | 354.5 | 16.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,064.6 | 1,618.7 | 16.10× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,438.0 | 334.0 | 16.28× faster |
| nanmax | 3 elements, finite/NaN | 1,516.0 | 91.0 | 16.66× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,216.0 | 1,630.8 | 16.69× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,562.5 | 333.0 | 16.70× faster |
| nanmin | 3 elements, finite/NaN | 1,513.7 | 90.4 | 16.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,095.8 | 304.2 | 16.75× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,741.7 | 1,595.9 | 16.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,516.6 | 325.0 | 16.97× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,012.5 | 1,587.5 | 17.02× faster |
| unique with inverse indices | 8 elements, int64, reversed | 5,000.0 | 292.0 | 17.12× faster |
| random.seed | seed value | 1,511.3 | 87.9 | 17.19× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,583.5 | 208.0 | 17.23× faster |
| Arguments: std correction | 8 × 3, float64 | 5,431.2 | 304.2 | 17.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,437.5 | 304.1 | 17.88× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,514.6 | 720.8 | 18.75× faster |
| Array protocol: contains | 3 int64 elements | 966.4 | 50.5 | 19.14× faster |
| unique | 3 elements | 3,833.0 | 189.0 | 20.28× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,485.4 | 2,316.7 | 22.22× faster |
| unique | 1,024 elements | 13,543.7 | 534.9 | 25.32× faster |
| std | 3 elements | 4,671.7 | 180.2 | 25.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 16,106.3 | 608.4 | 26.47× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,184.2 | 1,289.6 | 28.83× faster |
| unique: axis=0, return index | 8 × 2 | 12,985.4 | 450.0 | 28.86× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,089.6 | 616.6 | 29.34× faster |
| unique: axis=0, return counts | 512 × 2 | 125,925.0 | 4,050.0 | 31.09× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 171,945.8 | 5,427.1 | 31.68× faster |
| unique: axis=0, return counts | 8 × 2 | 14,781.3 | 454.2 | 32.54× faster |
| isclose | 3 elements | 7,357.9 | 215.4 | 34.16× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 141,620.8 | 4,116.6 | 34.40× faster |
| unique: axis=0, return index | 512 × 2 | 134,141.6 | 3,510.4 | 38.21× faster |
| allclose | 3 elements | 8,336.9 | 123.5 | 67.51× faster |
| 3D vector cross product | pre-existing rows | 9,511.5 | 81.0 | 117.43× faster |
| cross | 3 elements | 9,518.8 | 81.0 | 117.52× faster |
| Array protocol: repr | 3 int64 elements | 10,002.7 | 84.0 | 119.08× faster |
| coplanar | 4 points | 11,780.6 | 49.4 | 238.47× faster |
| coplanar | 1,024 points | 695,032.5 | 1,083.1 | 641.71× faster |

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
